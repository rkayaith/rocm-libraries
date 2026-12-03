#!/usr/bin/env python3
"""m1152big emitq.py: hand-written MXFP8 GEMM for M=1152 with 288x256 tiles (hipBLASLt descriptor; PyTorch
Y[N,1152] = X[N,K] @ W[1152,K].T), spliced into a generated TensileLite kernel's header/metadata.

usage: emitq.py TEMPLATE.s DST.s [KEY=VAL ...]

Tile 288 weight rows x 256 tokens (M=1152 = 4 row tiles; 4 x N/256 tiles = 256 at N=16384: one per CU), 4 waves in a
2 x 2 arrangement: wave w = (wr, wc) = (w >> 1, w & 1) owns rows 144 wr .. +143 (9 row blocks) and tokens 128 wc .. +127
(8 token blocks): 72 v_mfma_scale_f32_16x16x128_f8f6f4 per K tile, 288 accumulators (row blocks 0-7 in a[0:255], row
block 8 in VGPRs). Both operands are shared through LDS (each weight row block and each token row by 2 waves), so per
MFMA the kernel moves 32 % fewer bytes from L2 and 34 % fewer through LDS than emitn.py's 144x256 tile.
  - stage = one K tile: weights 36 KB (18 row blocks, preshuffled, 9 x 1 KB LDS-DMA pieces per wave) + tokens 32 KB
    (256 rows x 128 B, 8 whole-row LDS-DMA copies of 8 rows per wave, 16-byte chunks XOR (row>>1)&7); S = 2 stages;
  - per K tile u two barriers: B1 at its start (every wave finished reading K tile u-1: the copies of u+1 go into that
    stage), B2 at block 9-R (copies of u+1 landed: the token reads of u+1 into the second register buffer and the weight
    reads R blocks ahead cross into u+1);
  - weights: ds_read_b128 R row blocks ahead into an NS-slot ring; tokens: 16 ds_read_b128 per K tile into v[52:179]
    (2 buffers);
  - scales: hipBLASLt MX layout straight to VGPRs per K-tile pair (5 weight-group + 4 token-group dwords); waves with
    wr = 1 start mid 32-row group: v_perm_b32 (in place) with a per-wave selector;
  - map: XCD x = wg % 8 owns token tiles x * NT/8 .., row tile = (wg / 8) % 4;
  - output: BF16 per wave in rounds of 32 tokens staged in the (then free) ring, 288-byte runs per token.
Options: K split (KS=2: workgroup = tile x K half; diagnostic only, no reduction), R, NS, TPOL/WPOL/STPOL, DG*.
"""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
opt = dict(a.split('=', 1) if '=' in a else (a, '1') for a in sys.argv[3:])
M, N, K = int(opt.get('M', 1152)), int(opt.get('N', 16384)), int(opt.get('K', 5120))
TT = int(opt.get('TT', 256)); RB, JB, NQ = 9, TT // 32, TT // 32   # token tile, token blocks per wave, token copies per wave
assert M == 1152 and N % (8 * TT) == 0 and K % 256 == 0 and TT in (128, 256)
MT_N, NT_N, KT = M // 288, N // TT, K // 128
R = int(opt.get('R', 3)); NS = int(opt.get('NS', 5)); S = int(opt.get('S', 2 if TT == 256 else 3))
GRID = int(opt.get('GRID', MT_N * NT_N)); assert GRID == MT_N * NT_N, 'one tile per workgroup'
assert NS >= R + 2 and R <= 4 and KT % 2 == 0
POL = lambda k, d: {'': '', 'nt': ' nt', 'sc0': ' sc0', 'sc1': ' sc1', 'sc01': ' sc0 sc1', 'ntsc1': ' nt sc1'}[opt.get(k, d)]
TPOL, WPOL, STPOL = POL('TPOL', ''), POL('WPOL', ''), POL('STPOL', '')
DG = set(x for x in ('DGNOMF', 'DGNOW', 'DGNOST', 'DGNOWR', 'DGNOTR', 'DGNOSC', 'DGSAME', 'DGNOWC', 'DGNOTC', 'DGHC', 'DGWV', 'DGWV2') if x in opt)
WST, TST = 36864, TT * 128
STG = WST + TST                              # 68 KB (TT=256) / 52 KB (TT=128) per stage
LDS = S * STG
TP = int(opt.get('TP', 0))   # widerow wide-row-activation-copies without a second pair stage: weight stages st*WST (S = 2), ONE token pair region
# at TOKB = 2 WST holding K tiles (2k, 2k+1) as TT rows x 256 B (16-B chunk c of row r at slot c ^ (r % 16)); each copy = 4 token rows x 256 B.
# The tokens of a K tile are read into VGPRs at the previous tile's B2, so the region is free at B1 of tile 2k-1: the pair (2k, 2k+1) is
# issued there (16 copies per wave) and must land by B2 of tile 2k-1. Same LDS bytes as S = 2 single-tile stages.
if TP:
    assert S == 2 and KT % 2 == 0 and opt.get('TAILH', '0') == '0' and TT == 256
    STG = WST; TOKB = 2 * WST; LDS = TOKB + TT * 256
assert LDS <= 163840 and 4 * 9216 <= LDS
# ------------------------------------------------------------------ registers (VGPR)
VACC8 = 20                                   # TT=256: row block 8 accumulators v[20 + 4j : +3]
VRB = 14 + 2 * S                             # weight read bases v[VRB + st] (token read bases v[14 + 2st + h])
assert VRB + S <= (VACC8 if JB == 8 else 52)
VTB = 52                                     # token buffers v[52 + 8 JB b + 8j : +7]
VT = VTB + 16 * JB                           # weight ring v[VT + 8s : +7]
VG = VT + 8 * NS                             # weight-scale dwords v[VG + 5pp + g] (realigned in place)
VB = VG + 10                                 # token-scale dwords v[VB + (JB/2) pp + g]
VE = VB + JB                                 # epilogue data / addresses v[VE : VE + 18]
assert VE + 18 <= 256, VE
code = []
e = code.append


class Sim:
    def __init__(self):
        self.seq = []
    def issue(self, tag):
        self.seq.append(tag)
    def cnt(self, need):
        last = max((k for k, o in enumerate(self.seq) if need(o)), default=-1)
        if last < 0 and DG:
            return 63
        assert last >= 0, 'waiting for an op that was never issued'
        return len(self.seq) - 1 - last


vm, lg = Sim(), Sim()
TAILH = int(opt.get('TAILH', 0)); assert TAILH in (0, 1)
SEQ = [(t, i, None) for t in range(KT - TAILH) for i in range(RB)] + [(KT - 1, i, hf) for hf in range(2) for i in range(RB) if TAILH]
FIRST = {}
for p_, b_ in enumerate(SEQ):
    FIRST.setdefault(b_[0], p_)
NP = len(SEQ)
JS = {None: range(JB), 0: range(JB // 2), 1: range(JB // 2, JB)}


def wcopies(u):
    """weight LDS-DMA copies of this wave for K tile u: 9 pieces P = 4k + w (row block P>>1, half P&1)"""
    out = []
    st = u % S
    for k in range(9):
        if not ({'DGNOW', 'DGNOWC'} & DG) and not ('DGHC' in DG and k % 2):   # diagnostics: no / half the weight copies
            if 'DGWV2' in DG:   # diagnostic: every wave loads its own 9 row blocks (18 KB) into VGPRs (2 x 2 waves without LDS weights)
                out += [(f'buffer_load_dwordx4 v[{VE}:{VE + 3}], v4, s[12:15], s{48 + k} offen offset:{1024 * h}   // W({u}) own block {k} h{h}', 'vm', ('W', u)) for h in range(2)]
            elif 'DGWV' in DG:   # diagnostic: the same weight bytes from L2 into VGPRs (no LDS write); weight reads skipped
                out += [(f'buffer_load_dwordx4 v[{VE}:{VE + 3}], v4, s[12:15], s{48 + k} offen offset:0   // W({u}) piece {k} -> VGPR', 'vm', ('W', u))]
            else:
                out += [(f's_add_u32 m0, s{82 + k}, {st * STG}\ns_nop 0\n'   # one item: M0 and its LDS-DMA load stay together
                         f'buffer_load_dwordx4 v4, s[12:15], s{48 + k} offen offset:0{WPOL} lds   // W({u}) piece {k}', 'vm', ('W', u))]
    return out + [('s_add_u32 s12, s12, 2048', None, None), ('s_addc_u32 s13, s13, 0', None, None)]


def tcopies_pair(u):
    """TP: wave w copies rows 64w + 4q .. +3 (q < 16) x 256 B of K tiles (u, u+1): lane VGPR v[240 + q%4], soffset s[68 + q//4], M0 s91 + 1024 q"""
    out = []
    for q in range(16):
        out += [(f's_add_u32 m0, s91, {1024 * q}\ns_nop 0\n'
                 f'buffer_load_dwordx4 v{240 + q % 4}, s[8:11], s{68 + q // 4} offen offset:0{TPOL} lds   // T({u},{u + 1}) wide copy {q}', 'vm', ('T', u))]
    return out + [('s_add_u32 s8, s8, 256', None, None), ('s_addc_u32 s9, s9, 0', None, None)]


def tcopies_col(u, masked=False):
    """TP=2: copies of the window starting at K tile u for wave column c = u % 2 (column 0: pairs (2k, 2k+1); column 1: pairs (2k-1, 2k));
    wave w: rows 128 c + 32 w + 4 q' .. +3 (q' < 8) x 256 B; lane VGPR v[240 + q'%4] (masked: v[244 + q'%4], the half outside K re-reads
    in-range bytes), soffset s[68 + 2c + q'//4], M0 s91 + 32768 c + 1024 q'. The SRD base is at K tile u when called."""
    c = u % 2; out = []
    for q in range(8):
        out += [(f's_add_u32 m0, s91, {32768 * c + 1024 * q}\ns_nop 0\n'
                 f'buffer_load_dwordx4 v{(244 if masked else 240) + q % 4}, s[8:11], s{68 + 2 * c + q // 4} offen offset:0{TPOL} lds   // T({u - c},{u + 1 - c}) col {c} copy {q}', 'vm', ('T', u))]
    return out


def tcopies(u):
    """token LDS-DMA copies of this wave for K tile u: rows 64w + 8q .. +7 (the K offset is in the SRD base: LDS-DMA adds
    the instruction offset to the LDS address too)"""
    out = []
    st = u % S
    for q in range(NQ):
        if not ({'DGNOW', 'DGNOTC'} & DG) and not ('DGHC' in DG and q % 2):
            out += [(f's_add_u32 m0, s{91 + q}, {st * STG + WST}\ns_nop 0\n'
                     f'buffer_load_dwordx4 v{2 + (q & 1)}, s[8:11], s{40 + q} offen offset:0{TPOL} lds   // T({u}) copy {q}', 'vm', ('T', u))]
    return out + [(f's_add_u32 s8, s8, {1024 if "DGASEQ" in opt else 128}', None, None), ('s_addc_u32 s9, s9, 0', None, None)]


def sc_load(pr, k):
    pp = pr % 2
    if 'DGNOSC' in DG and pr > 0:
        return
    if k < 5:
        e(f'buffer_load_dword v{VG + 5 * pp + k}, v5, s[16:19], s{57 + k} offen offset:0   // SA pair {pr} g{k}')
    else:
        e(f'buffer_load_dword v{VB + (JB // 2) * pp + k - 5}, v5, s[20:23], s{57 + k - 5} offen offset:0   // SB pair {pr} g{k - 5}')
    vm.issue(('C', pr))
    if k == 4 + JB // 2:
        e('s_add_u32 s16, s16, 256'); e('s_addc_u32 s17, s17, 0')
        e('s_add_u32 s20, s20, 256'); e('s_addc_u32 s21, s21, 0')


def reads(p):
    t, i = SEQ[p][:2]; sl = VT + 8 * (p % NS)
    if {'DGNOWR', 'DGWV', 'DGWV2'} & DG:
        return
    for h in range(2):
        e(f'ds_read_b128 v[{sl + 4 * h}:{sl + 4 * h + 3}], v{VRB + t % S} offset:{2048 * i + 1024 * h}   // A({t},{i}) h{h}')
        lg.issue(('A', p))


def tok_reads(u):
    """the wave's 128 tokens of K tile u in MFMA layout -> v[VTB + 64(u%2) + 8j + 4h]"""
    if 'DGNOTR' in DG:
        return []
    if TP:   # row 128 wc + 16 j + p, chunk 8 (u%2) + 4 h + q: base v[14 + 2 (u%2) + h], offset 4096 j
        return [(f'ds_read_b128 v[{VTB + 8 * JB * (u % 2) + 8 * j + 4 * h}:{VTB + 8 * JB * (u % 2) + 8 * j + 4 * h + 3}], v{14 + 2 * (u % 2) + h} offset:{4096 * j}   // B({u}) j{j} h{h} (pair)', 'lg', ('B', u))
                for j in range(JB) for h in range(2)]
    return [(f'ds_read_b128 v[{VTB + 8 * JB * (u % 2) + 8 * j + 4 * h}:{VTB + 8 * JB * (u % 2) + 8 * j + 4 * h + 3}], v{14 + 2 * (u % S) + h} offset:{2048 * j}   // B({u}) j{j} h{h}', 'lg', ('B', u))
            for j in range(JB) for h in range(2)]


def acc(i, j):
    a = 4 * JB * i + 4 * j
    return f'a[{a}:{a + 3}]' if a < 256 else f'v[{VACC8 + 4 * j}:{VACC8 + 4 * j + 3}]'


def mfma(p, j):
    t, i = SEQ[p][:2]; pp = (t // 2) % 2
    sl = VT + 8 * (p % NS); tb = VTB + 8 * JB * (t % 2) + 8 * j
    c = '0' if t == 0 else acc(i, j)
    if 'DGNOMF' in DG:
        return
    e(f'v_mfma_scale_f32_16x16x128_f8f6f4 {acc(i, j)}, v[{sl}:{sl + 7}], v[{tb}:{tb + 7}], {c}, '
      f'v{VG + 5 * pp + (i >> 1)}, v{VB + (JB // 2) * pp + (j >> 1)} op_sel:[{i & 1},{j & 1}] op_sel_hi:[{t & 1},{t & 1}] cbsz:0 blgp:0')


def perms(pr):
    pp = pr % 2
    for d in range(5):   # in place, ascending: G[d] <- perm(G[d+1], G[d])
        e(f'v_perm_b32 v{VG + 5 * pp + d}, v{VG + 5 * pp + min(d + 1, 4)}, v{VG + 5 * pp + d}, s67   // scale realign pair {pr}')


def emit_items(items):
    for x, kind, tag in items:
        e(x)
        if kind == 'vm':
            vm.issue(tag)
        elif kind == 'lg':
            lg.issue(tag)


# ------------------------------------------------------------------ prologue
e('s_load_dwordx8 s[28:35], s[0:1], 32               // A, MXSA, B, MXSB')
e('s_load_dwordx2 s[36:37], s[0:1], 144              // D')
e('v_readfirstlane_b32 s5, v0')
e('s_lshr_b32 s5, s5, 6                               // wave w')
e('s_lshr_b32 s6, s5, 1                               // wr'); e('s_and_b32 s7, s5, 1                                // wc')
e('v_and_b32 v1, 63, v0                               // l')
e(f's_mov_b32 s39, {K}')
e('v_lshlrev_b32 v4, 4, v1                            // weight copy lane: 16l')
e('v_lshlrev_b32 v5, 2, v1                            // scale lane: 4l')
# token copies: lane l: row (l>>3) of the 8-row group, LDS chunk slot l&7 holds chunk (l&7) ^ (((8 par + (l>>3)) >> 1) & 7)
e('v_lshrrev_b32 v22, 3, v1'); e('v_and_b32 v23, 7, v1'); e('v_mul_u32_u24 v24, s39, v22')
for par in range(2):
    e(f'v_add_u32 v25, {8 * par}, v22'); e('v_lshrrev_b32 v25, 1, v25'); e('v_and_b32 v25, 7, v25'); e('v_xor_b32 v25, v25, v23')
    e(f'v_lshl_add_u32 v{2 + par}, v25, 4, v24')
if 'DGASEQ' in opt:   # widerow diagnostic (wrong output): copy (g, u) reads 1 KB piece u of the contiguous 8-row block g (same unique bytes, 1 KB contiguous per copy)
    e('v_lshlrev_b32 v2, 4, v1'); e('v_mov_b32 v3, v2')
# token reads (st, h): st*STG + WST + 64 TT wc + 128 p + 16 ((4h + q) ^ ((p>>1)&7)), p = l&15, q = l>>4
e('v_lshrrev_b32 v20, 4, v1'); e('v_and_b32 v21, 15, v1')
e(f's_lshl_b32 s64, s7, {(64 * TT).bit_length() - 1}')
for st in range(S):
    for h in range(2):
        e('v_lshrrev_b32 v24, 1, v21'); e('v_and_b32 v24, 7, v24'); e(f'v_add_u32 v25, {4 * h}, v20'); e('v_xor_b32 v24, v24, v25')
        e('v_lshlrev_b32 v25, 7, v21'); e(f'v_lshl_add_u32 v{14 + 2 * st + h}, v24, 4, v25'); e(f'v_add_u32 v{14 + 2 * st + h}, s64, v{14 + 2 * st + h}')
        e(f'v_add_u32 v{14 + 2 * st + h}, {st * STG + WST}, v{14 + 2 * st + h}')
if TP == 2:   # read bases v[14 + 2 par + h] (par = u % 2): slot half (par ^ wc); copy lanes (plain / masked) and offsets
    e('v_lshrrev_b32 v20, 4, v1'); e('v_and_b32 v21, 15, v1'); e('s_lshl_b32 s64, s7, 15'); e('v_lshlrev_b32 v25, 8, v21')
    for par in range(2):
        for h in range(2):
            e(f's_xor_b32 s63, s7, {par}'); e('s_lshl_b32 s63, s63, 3'); e(f's_add_u32 s63, s63, {4 * h}')
            e('v_add_u32 v24, s63, v20'); e('v_xor_b32 v24, v24, v21'); e(f'v_lshl_add_u32 v{14 + 2 * par + h}, v24, 4, v25')
            e(f'v_add_u32 v{14 + 2 * par + h}, s64, v{14 + 2 * par + h}'); e(f'v_add_u32 v{14 + 2 * par + h}, {TOKB}, v{14 + 2 * par + h}')
    for m in range(4):   # row 4m + l/16 of a 16-row group, slot l%16 holds chunk (l%16) ^ (4m + l/16); masked: chunk & 7
        e(f'v_add_u32 v24, {4 * m}, v20'); e('v_xor_b32 v25, v24, v21'); e('v_mul_u32_u24 v24, s39, v24'); e(f'v_lshl_add_u32 v{240 + m}, v25, 4, v24')
        e('v_and_b32 v25, 7, v25'); e(f'v_lshl_add_u32 v{244 + m}, v25, 4, v24')
    for c in range(2):
        for n in range(2):   # rows 128 c + 32 w + 16 n
            e('s_lshl_b32 s63, s5, 5'); e(f's_add_u32 s63, s63, {128 * c + 16 * n}'); e(f's_mul_i32 s{68 + 2 * c + n}, s63, {K}')
    e('s_lshl_b32 s91, s5, 13'); e(f's_add_u32 s91, s91, {TOKB}')
elif TP:   # pair read bases v[14 + 2 par + h] = TOKB + 32768 wc + 256 p + 16 ((8 par + 4 h + q) ^ p); copy lanes and offsets
    e('v_lshrrev_b32 v20, 4, v1'); e('v_and_b32 v21, 15, v1'); e('s_lshl_b32 s64, s7, 15'); e('v_lshlrev_b32 v25, 8, v21')
    for par in range(2):
        for h in range(2):
            e(f'v_add_u32 v24, {8 * par + 4 * h}, v20'); e('v_xor_b32 v24, v24, v21'); e(f'v_lshl_add_u32 v{14 + 2 * par + h}, v24, 4, v25')
            e(f'v_add_u32 v{14 + 2 * par + h}, s64, v{14 + 2 * par + h}'); e(f'v_add_u32 v{14 + 2 * par + h}, {TOKB}, v{14 + 2 * par + h}')
    for m in range(4):   # lane VGPR of copies q = 4n + m: row 4m + l/16 of the 16-row group, slot l%16 holds chunk (l%16) ^ (4m + l/16)
        e(f'v_add_u32 v24, {4 * m}, v20'); e('v_xor_b32 v25, v24, v21'); e('v_mul_u32_u24 v24, s39, v24'); e(f'v_lshl_add_u32 v{240 + m}, v25, 4, v24')
    for n in range(4):   # soffset of copies q = 4n + m: rows 64 w + 16 n
        e(f's_lshl_b32 s63, s5, 6'); e(f's_add_u32 s63, s63, {16 * n}'); e(f's_mul_i32 s{68 + n}, s63, {K}')
    e('s_lshl_b32 s91, s5, 14'); e(f's_add_u32 s91, s91, {TOKB}')
# weight reads (st): st*STG + 18432 wr + 16 l
e('s_mul_i32 s64, s6, 18432')
for st in range(S):
    e(f'v_add_u32 v{VRB + st}, s64, v4'); e(f'v_add_u32 v{VRB + st}, {st * STG}, v{VRB + st}')
for q in ([] if TP else range(NQ)):   # token copy soffsets: 8-row group g = NQ w + q: rows 8g, global 8g K, LDS WST + 1024 g
    e(f's_mul_i32 s63, s5, {NQ}'); e(f's_add_u32 s63, s63, {q}'); e(f's_lshl_b32 s{91 + q}, s63, 10'); e(f's_mul_i32 s{40 + q}, s63, {8 * K}')
for k in range(9):   # weight pieces P = 4k + w: global (P>>1) 16K + 1024 (P&1), LDS 1024 P
    e(f's_add_u32 s63, s5, {4 * k}'); e(f's_lshl_b32 s{82 + k}, s63, 10')
    e('s_lshr_b32 s65, s63, 1'); e(f's_mul_i32 s65, s65, {16 * K}'); e('s_and_b32 s66, s63, 1'); e('s_lshl_b32 s66, s66, 10')
    e(f's_add_u32 s{48 + k}, s65, s66')
for g in range(5):
    e(f's_mov_b32 s{57 + g}, {g * K}')
if 'DGWV2' in DG:   # own blocks: (9 wr + k) 16 K
    for k in range(9):
        e(f's_mul_i32 s{48 + k}, s6, {9 * 16 * K}'); e(f's_add_u32 s{48 + k}, s{48 + k}, {k * 16 * K}')
e('s_cmp_eq_u32 s6, 0'); e('s_mov_b32 s64, 0x06030401'); e('s_cselect_b32 s67, 0x03020100, s64   // scale selector (wr = 1: mid group)')
# tile: XCD x = wg % 8, r = wg / 8: row tile i = r % 4, token tile n = x NT/8 + r / 4
e('s_and_b32 s65, s2, 7'); e('s_lshr_b32 s64, s2, 3'); e('s_and_b32 s62, s64, 3                  // i')
e('s_lshr_b32 s64, s64, 2'); e(f's_mul_i32 s65, s65, {NT_N // 8}'); e('s_add_u32 s63, s64, s65              // n')
if opt.get('MAP', 'xcd') == 'lin':   # ablation: tile = workgroup id, row tile fastest (no XCD placement)
    e('s_and_b32 s62, s2, 3'); e('s_lshr_b32 s63, s2, 2')
if 'DGSAME' in DG:   # diagnostic: every workgroup reads token tile 0 and row tile 0 (all L2 hits after the first)
    e('s_mov_b32 s63, 0'); e('s_mov_b32 s62, 0')
e('s_waitcnt lgkmcnt(0)')
def base(dst, lo, terms):
    for k_, x in enumerate(terms):
        e(x if k_ == 0 else x.replace('s64', 's65', 1))
        if k_:
            e('s_add_u32 s64, s64, s65')
    e(f's_add_u32 s{dst}, s{lo}, s64'); e(f's_addc_u32 s{dst + 1}, s{lo + 1}, 0')
base(8, 32, [f's_mul_i32 s64, s63, {TT * K}'])                                               # tokens
base(12, 28, [f's_mul_i32 s64, s62, {288 * K}'])                                              # weights
base(16, 30, [f's_mul_i32 s64, s62, {9 * K}', f's_mul_i32 s64, s6, {4 * K}'])                  # weight scales: group 9i + 4wr
base(20, 34, [f's_mul_i32 s64, s63, {TT // 32 * K}', f's_mul_i32 s64, s7, {TT // 64 * K}'])                  # token scales
base(24, 36, [f's_mul_i32 s64, s63, {TT * 2 * M}', f's_mul_i32 s64, s7, {TT // 2 * 2 * M}', 's_mul_i32 s64, s62, 576', 's_mul_i32 s64, s6, 288'])   # D
for b in (8, 12, 16, 20, 24):
    e(f's_mov_b32 s{b + 3}, 0x20000'); e(f's_mov_b32 s{b + 2}, -1')
for k_ in range(5 + JB // 2):
    sc_load(0, k_)
if TP == 2:
    emit_items(wcopies(0) + tcopies_col(0) + [(x.replace('col 1 copy', 'col 1 (prologue, K tiles -1, 0) copy').replace('T(-1,0)', 'T(-1,0)'), k_, ('T', 0)) for x, k_, _ in tcopies_col(1, masked=True)]
               + [('s_add_u32 s8, s8, 128', None, None), ('s_addc_u32 s9, s9, 0', None, None)])
else:
    emit_items(sum((wcopies(u) + (tcopies_pair(u) if TP else tcopies(u)) for u in range(S - 1)), []))
e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o: o[0] in "WT" and o[1] == 0))})'); e('s_barrier')
emit_items(tok_reads(0))
for b in range(R):
    reads(b)
NXR = R                                       # next weight block to read

# ------------------------------------------------------------------ main loop (unrolled)
B2 = int(opt.get('B2', RB - R))               # block of the second barrier (> RB - R: the reads that cross into the next K tile wait for it)
pend = []
# staging addresses (store rounds): write 288 (l&15) + 8 (l>>4) + 9216 w, read 16 l + 9216 w
e('v_lshrrev_b32 v6, 4, v1'); e('v_and_b32 v7, 15, v1')
e('s_mul_i32 s64, s5, 9216'); e('v_mov_b32 v12, 288'); e('v_mul_u32_u24 v12, v12, v7'); e('v_lshl_add_u32 v12, v6, 3, v12'); e('v_add_u32 v12, s64, v12')
e('v_add_u32 v13, s64, v4                              // staging read: wave base + 16 l')
TA = 6


def store_round(rnd, vw, vr):
    """items of one 32-token store round (token blocks 2 rnd, 2 rnd + 1) through the staging area at v{vw} / v{vr}"""
    out = [('s_nop 7', None, None)]
    for i in range(RB):
        for jj in range(2):
            j = 2 * rnd + jj
            if 4 * JB * i + 4 * j < 256:
                out += [(f'v_accvgpr_read_b32 v{TA + r}, a{4 * JB * i + 4 * j + r}', None, None) for r in range(4)]
                src_ = TA
            else:
                src_ = VACC8 + 4 * j
            out += [(f'v_cvt_pk_bf16_f32 v{TA + 4}, v{src_}, v{src_ + 1}', None, None), (f'v_cvt_pk_bf16_f32 v{TA + 5}, v{src_ + 2}, v{src_ + 3}', None, None),
                    (f'ds_write_b64 v{vw}, v[{TA + 4}:{TA + 5}] offset:{4608 * jj + 32 * i}', 'lg', ('E',))]
    out.append(('s_waitcnt lgkmcnt(0)', None, None))
    for r0 in range(0, 9, 3):
        out += [(f'ds_read_b128 v[{VE + 4 * (s - r0)}:{VE + 4 * (s - r0) + 3}], v{vr} offset:{1024 * s}', 'lg', ('E',)) for s in range(r0, r0 + 3)]
        for s in range(r0, r0 + 3):
            o = VE + 12 + 2 * (s - r0)
            out += [(f'v_add_u32 v{o}, {10 * s}, v1', None, None), (f'v_mul_u32_u24 v{o + 1}, 3641, v{o}', None, None), (f'v_lshrrev_b32 v{o + 1}, 16, v{o + 1}', None, None),
                    (f'v_lshlrev_b32 v{o}, 4, v{o}', None, None), (f's_mov_b32 s65, {2 * M - 288}', None, None), (f'v_mad_u32_u24 v{o}, v{o + 1}, s65, v{o}', None, None)]
        out.append(('s_waitcnt lgkmcnt(0)', None, None))
        for s in range(r0, r0 + 3):
            out.append((f's_mov_b32 s65, {(32 * rnd + 3 * s) * 2 * M}', None, None))
            if 'DGNOST' not in DG:
                out.append((f'buffer_store_dwordx4 v[{VE + 4 * (s - r0)}:{VE + 4 * (s - r0) + 3}], v{VE + 12 + 2 * (s - r0)}, s[24:27], s65 offen offset:0{STPOL}', 'vm', ('S',)))
    return out


EPQ = opt.get('EPQ', '0') == '1'   # bigload: lean final epilogue (batched conversion, no write->read wait, precomputed store addresses, 9 reads per wait)
VAD = VE + 18                       # EPQ: store address per staging read s (lane part), precomputed
if EPQ:
    assert not TAILH and VAD + 9 <= 256
    for s_ in range(9):
        e(f'v_add_u32 v{VAD + s_}, {10 * s_}, v1'); e(f'v_mul_u32_u24 v{VE}, 3641, v{VAD + s_}'); e(f'v_lshrrev_b32 v{VE}, 16, v{VE}')
        e(f'v_lshlrev_b32 v{VAD + s_}, 4, v{VAD + s_}'); e(f's_mov_b32 s65, {2 * M - 288}'); e(f'v_mad_u32_u24 v{VAD + s_}, v{VE}, s65, v{VAD + s_}')


def store_round_q(rnd, vw, vr, first):
    """EPQ round: 18 accumulator groups -> CVB-batched cvt + ds_write_b64, 9 staging reads into the (free) token buffers,
    one lgkmcnt wait, 9 stores; temporaries in the free token/weight buffers."""
    out = [('s_nop 7', None, None)] if first else []
    gs = [(i, 2 * rnd + jj, jj) for i in range(RB) for jj in range(2)]
    INS = [TA, VTB]; OUTS = [VTB + 4, VTB + 6, VTB + 8]; CB = len(OUTS)
    def src(g):
        i, j, _ = gs[g]; a = 4 * JB * i + 4 * j
        return a if a < 256 else None
    for k in range(len(gs) + 1):
        if k < len(gs) and src(k) is not None:
            out += [(f'v_accvgpr_read_b32 v{INS[k % 2] + r}, a{src(k) + r}', None, None) for r in range(4)]
        if 0 <= k - 1 < len(gs):
            g = k - 1; i_, j_, jj_ = gs[g]
            i0 = INS[g % 2] if src(g) is not None else VACC8 + 4 * j_
            o0 = OUTS[g % CB]
            out += [(f'v_cvt_pk_bf16_f32 v{o0}, v{i0}, v{i0 + 1}', None, None), (f'v_cvt_pk_bf16_f32 v{o0 + 1}, v{i0 + 2}, v{i0 + 3}', None, None)]
            if g % CB == CB - 1 or g == len(gs) - 1:
                for g2 in range(g - g % CB, g + 1):
                    i2, _, jj2 = gs[g2]; o2 = OUTS[g2 % CB]
                    out.append((f'ds_write_b64 v{vw}, v[{o2}:{o2 + 1}] offset:{4608 * jj2 + 32 * i2}', 'lg', ('E',)))
    DR = VTB + 16
    out += [(f'ds_read_b128 v[{DR + 4 * s_}:{DR + 4 * s_ + 3}], v{vr} offset:{1024 * s_}', 'lg', ('E',)) for s_ in range(9)]
    out.append(('s_waitcnt lgkmcnt(0)', None, None))
    for s_ in range(9):
        out.append((f's_mov_b32 s65, {(32 * rnd + 3 * s_) * 2 * M}', None, None))
        if 'DGNOST' not in DG:
            out.append((f'buffer_store_dwordx4 v[{DR + 4 * s_}:{DR + 4 * s_ + 3}], v{VAD + s_}, s[24:27], s65 offen offset:0{STPOL}', 'vm', ('S',)))
    return out


spend = []; EPK = 1
for p in range(NP):
    t, i, hf = SEQ[p]
    if TAILH and p == FIRST[t] and t == KT - 1:   # every wave finished K tile KT-2: its stage holds the half-0 staging
        e('s_barrier')
        tb = ((KT - 2) % S) * STG
        if tb:
            assert JB == 4 and VRB + S <= 24   # v24/v25 free when JB == 4 (no VGPR accumulators)
            e(f'v_add_u32 v24, {tb}, v12'); e(f'v_add_u32 v25, {tb}, v13')
        TW, TR = (24, 25) if tb else (12, 13)
    if p == FIRST[t]:
        e(f'/* K tile {t} */')
        e(f's_waitcnt lgkmcnt({min(15, lg.cnt(lambda o, t=t: o[0] == "B" and o[1] == t))})')
        if t + S - 1 < KT:                     # B1: K tile t-1 fully read -> copies of t+S-1 into its stage
            if t >= 1 or TP == 2:   # TP=2: column 1's region (tile 0) is rewritten at tile 0
                e('s_barrier')
            if TP == 2:   # window K tile t+1 for column (t+1) % 2 (masked at the last tile: K tile KT is out of range); base += 128
                pend += wcopies(t + 1) + tcopies_col(t + 1, masked=(t + 1 == KT - 1)) + [('s_add_u32 s8, s8, 128', None, None), ('s_addc_u32 s9, s9, 0', None, None)]
            else:
                pend += wcopies(t + S - 1) + ((tcopies_pair(t + 1) if (t + 1) % 2 == 0 else []) if TP else tcopies(t + S - 1))
        e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, t=t: o[0] == "C" and o[1] == t // 2))})')
        if t % 2 == 0:
            perms(t // 2)
    if i == B2 and t + 1 < KT:                 # B2: copies of t+1 landed
        assert not [x for x in pend if x[1] == 'vm'], 'copies not issued before B2'
        e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, t=t: o[0] in "WT" and o[1] == t + 1))})'); e('s_barrier')
        pend += tok_reads(t + 1)
    e(f's_waitcnt lgkmcnt({min(15, lg.cnt(lambda o, p=p: o[0] == "A" and o[1] == p))})')
    sc = [(lambda pr=t // 2 + 1, k_=k_: sc_load(pr, k_)) for k_ in range(5 + JB // 2)] if (t % 2 == 0 and i == 1 and t // 2 + 1 < KT // 2) else []
    CPS = int(opt.get('CPS', 1)); CPE = int(opt.get('CPE', 1))
    for n_j, j in enumerate(JS[hf]):
        mfma(p, j)
        if n_j == 0:
            tgt = min(p + R, NP - 1)
            if i < B2 and SEQ[tgt][0] != t:
                tgt = FIRST[t] + RB - 1
            while NXR <= tgt:
                reads(NXR); NXR += 1
        if sc and n_j >= 1:
            sc.pop(0)()
        if spend:
            emit_items(spend[:EPK]); del spend[:EPK]
        slot = i * JB + j
        if pend and (i >= B2 or slot % CPE == 0):
            n_ = CPS if i < B2 else max(2, 16 // JB)
            emit_items(pend[:n_]); del pend[:n_]
    for f in sc:
        f()
    if hf == 0 and i == RB - 1:   # half 0 done: its store over the half-1 MFMAs
        spend = sum((store_round(r_, TW, TR) for r_ in range(JB // 4)), [])
        EPK = -(-len(spend) // (RB * JB // 2 - 1))
assert not pend and not spend

# ------------------------------------------------------------------ epilogue: rounds of 32 tokens per wave through the ring
e('s_waitcnt vmcnt(0)'); e('s_barrier                                  // ring free')
for x in range(144):
    assert (x * 3641) >> 16 == x // 18
if opt.get('STO', 'stage') == 'direct':   # leave-one-out of whole-line-output-store: 8-byte stores straight from the accumulators
    assert not TAILH
    e('v_mov_b32 v12, ' + str(2 * M)); e('v_mul_u32_u24 v12, v12, v7'); e('v_lshl_add_u32 v12, v6, 3, v12   // (l&15) 2M + 8 (l>>4)')
    e('s_nop 7'); e('s_nop 7')
    for i in range(RB):
        for j in range(JB):
            if 4 * JB * i + 4 * j < 256:
                for r in range(4):
                    e(f'v_accvgpr_read_b32 v{TA + r}, a{4 * JB * i + 4 * j + r}')
                src_ = TA
            else:
                src_ = VACC8 + 4 * j
            e(f'v_cvt_pk_bf16_f32 v{TA + 4}, v{src_}, v{src_ + 1}'); e(f'v_cvt_pk_bf16_f32 v{TA + 5}, v{src_ + 2}, v{src_ + 3}')
            e(f's_mov_b32 s65, {16 * j * 2 * M + 32 * i}')
            e(f'buffer_store_dwordx2 v[{TA + 4}:{TA + 5}], v12, s[24:27], s65 offen offset:0')
elif EPQ:
    emit_items(sum((store_round_q(r_, 12, 13, r_ == 0) for r_ in range(JB // 2)), []))
else:
    emit_items(sum((store_round(r_, 12, 13) for r_ in range(JB // 4 if TAILH else 0, JB // 2)), []))
e('s_endpgm')

# ------------------------------------------------------------------ splice
T = open(src).read()
head = T[:T.index('.end_amdgpu_metadata')] + '.end_amdgpu_metadata\n'
name = re.search(r'\.amdhsa_kernel (\S+)', T).group(1)
head = re.sub(r'\.amdhsa_group_segment_fixed_size \d+', f'.amdhsa_group_segment_fixed_size {LDS}', head)
head = re.sub(r'\.group_segment_fixed_size: +\d+', f'.group_segment_fixed_size:   {LDS}', head)
head = re.sub(r'\.amdhsa_next_free_vgpr \d+', '.amdhsa_next_free_vgpr 512', head)
head = re.sub(r'\.amdhsa_accum_offset \d+', '.amdhsa_accum_offset 256', head)
head = re.sub(r'\.amdhsa_user_sgpr_count \d+', '.amdhsa_user_sgpr_count 2', head)
head = re.sub(r'\.amdhsa_user_sgpr_kernarg_preload_length \d+', '.amdhsa_user_sgpr_kernarg_preload_length 0', head)
out = head + f'{name}:\n' + '\n'.join(code) + '\n'
open(dst, 'w').write(out)
print(dst, dict(M=M, N=N, K=K, TT=TT, S=S, R=R, NS=NS, GRID=GRID, LDS=LDS), 'instructions', sum(1 for c in code if not c.startswith('/*')))
