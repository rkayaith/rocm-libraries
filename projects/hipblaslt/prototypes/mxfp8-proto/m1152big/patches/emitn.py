#!/usr/bin/env python3
"""m1152big emitn.py: hand-written MXFP8 GEMM for M=1152 (hipBLASLt descriptor; PyTorch Y[N,1152] = X[N,K] @ W[1152,K].T),
N % 2048 == 0, K % 512 == 0, spliced into a generated TensileLite kernel's header/metadata (launch_bridge maps the
kernel arguments by name). Successor of emitm.py (TOK=lds path), structure of round8/big8k emit8.py.

usage: emitn.py TEMPLATE.s DST.s [KEY=VAL ...]

Tile 144 weight rows x 256 tokens (8 x N/256 tiles), 4 waves, wave w = tokens 64w..64w+63 x all 144 rows (9 row blocks
x 4 token blocks = 36 v_mfma_scale_f32_16x16x128_f8f6f4 per K tile, accumulators a[0:143]).
  - weights: preshuffled (16,16) by LDS-DMA into an S-stage ring (18 KB per K tile: per wave 4 x 1 KB dwordx4 pieces and
    2 x 256 B dword chunks), ds_read_b128 R row blocks ahead into an NS-slot register ring; one barrier per K tile;
  - tokens: each buffer_load_dwordx4 reads 8 whole 128-byte rows (lane l: row l>>3, chunk l&7) into VGPRs, D K tiles
    ahead (NW buffers); during the previous K tile they are transposed through an 8 KB per-wave LDS scratch
    (ds_write_b128, 16-byte chunks XOR (row>>1)&7) into the MFMA layout (ds_read_b128 into a[160:223]);
  - scales: hipBLASLt MX layout straight to VGPRs per K-tile pair (5 weight-group + 2 token-group dwords); odd row tiles
    start mid 32-row group: v_perm_b32 with a per-tile selector realigns the row-block parity;
  - map: logical tile G = k * GRID + wg; XCD x = G % 8 owns token tiles x * NT/8 ..; row tile = (G/8) % 8;
  - persistent (NTL = tiles / GRID > 1): the K stream continues across tiles (next tile's loads switch SRD bases;
    num_records 0 past the last tile), tiles folded into a loop;
  - output: BF16 per token half (32 tokens x 288 bytes) staged in the wave's scratch, stored as contiguous 288-byte runs
    per token; TAILH > 0: the last TAILH K tiles run token half by token half and the half-0 store is interleaved with
    the half-1 MFMAs.
Every vmcnt / lgkmcnt comes from simulating each wave's VMEM and LDS issue order.
"""
import math, re, sys
src, dst = sys.argv[1], sys.argv[2]
opt = dict(a.split('=', 1) if '=' in a else (a, '1') for a in sys.argv[3:])
M, N, K = int(opt.get('M', 1152)), int(opt.get('N', 8192)), int(opt.get('K', 5120))
RB = 9
assert M == 1152 and N % 2048 == 0 and K % 512 == 0
MT_N, NT_N, KT = M // 144, N // 256, K // 128
S = int(opt.get('S', 4)); D = int(opt.get('D', 3)); NW = int(opt.get('NW', 4)); R = int(opt.get('R', 3)); NS = int(opt.get('NS', 6))
GRID = int(opt.get('GRID', 256)); NTL = MT_N * NT_N // GRID; assert NTL * GRID == MT_N * NT_N and GRID % 8 == 0
TAILH = int(opt.get('TAILH', 0)); TFB = int(opt.get('TFB', 1)); TRD = int(opt.get('TRD', 2))
assert S >= 3 and NW >= D + 1 and NS >= R + 2 and R < RB - 1 and TAILH <= 2
POL = lambda k, d: {'': '', 'nt': ' nt', 'sc0': ' sc0', 'sc1': ' sc1', 'sc01': ' sc0 sc1', 'ntsc1': ' nt sc1'}[opt.get(k, d)]
TPOL, WPOL, STPOL = POL('TPOL', ''), POL('WPOL', ''), POL('STPOL', '')
DG = set(x for x in ('DGNOMF', 'DGNOT', 'DGNOW', 'DGNOST', 'DGNOTX', 'DGNOWR') if x in opt)   # diagnostics (wrong output)
STG = RB * 2048                              # weight ring stage (18 KB)
SCRW = 8192 + 9216                           # per-wave scratch: token transposes (8 KB), then store staging (32 x 288 B)
QS = S * STG
LDS = QS + 4 * SCRW
assert LDS <= 163840, LDS
# ------------------------------------------------------------------ registers
VTB = 16                                     # raw token buffers v[16 + 32b : +31], b < NW
VT = VTB + 32 * NW                           # weight read ring v[VT + 8s : +7]
VG = VT + 8 * NS                             # weight-scale dwords (as loaded) v[VG + 5pp + g]
VB = VG + 10                                 # token-scale dwords v[VB + 2pp + g]
VL = VB + 4                                  # realigned weight-scale dwords v[VL + 5pp + d]
VR = VL + 10                                 # LDS read bases of the weight ring v[VR + st]
VX = 232                                     # scratch addresses: v232/233 transpose write (h), v234/235 read (h), v236 staging write, v237 staging read
ATB = 160                                    # MFMA-layout token buffers a[160 + 32b : +31], b = K tile % 2
assert VR + S <= VX, VR + S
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


def tile_seq(k):
    q = [(k, t, i, None) for t in range(KT - TAILH) for i in range(RB)]
    q += [(k, t, i, hf) for hf in range(2) for t in range(KT - TAILH, KT) for i in range(RB)]
    return q


SEQ = sum((tile_seq(k) for k in range(NTL + 1)), [])   # + a phantom tile NTL for the reads ahead
NP_REAL = NTL * len(tile_seq(0))
step = lambda b: b[0] * KT + b[1]
FIRST, POS = {}, {}
for p_, b_ in enumerate(SEQ):
    FIRST.setdefault(step(b_), p_); POS.setdefault((step(b_), b_[2]), p_)
JS = {None: (0, 1, 2, 3), 0: (0, 1), 1: (2, 3)}


def t_load(u, j, h):
    """rows 8h..8h+7 of token block j of K tile u (lane l: row l>>3, chunk l&7) -> v[VTB + 32(u%NW) + 8j + 4h]"""
    if u % KT == 0 and j == 0 and h == 0:
        e('s_mov_b64 s[8:9], s[70:71]               // tokens: next tile'); e('s_mov_b32 s10, s73')
    b = VTB + 32 * (u % NW) + 8 * j + 4 * h
    if 'DGNOT' not in DG:
        e(f'buffer_load_dwordx4 v[{b}:{b + 3}], v{15 if h else 2}, s[8:11], s{40 + j} offen offset:{128 * (u % KT % 32)}{TPOL}   // T({u}) j{j} h{h}')
        vm.issue(('T', u))
    if j == 3 and h == 1 and u % KT % 32 == 31:
        e('s_add_u32 s8, s8, 4096'); e('s_addc_u32 s9, s9, 0')


def w_copy(u, k):
    """weight copy k of this wave for K tile u: k < 4 dwordx4 piece 4k+w (block (4k+w)>>1, half (4k+w)&1);
    k = 4, 5: dword chunk 2w + k - 4 of block 8"""
    if u % KT == 0 and k == 0:
        e('s_mov_b64 s[12:13], s[74:75]             // weights: next tile'); e('s_mov_b32 s14, s73')
    if 'DGNOW' not in DG:
        e(f's_add_u32 m0, s{82 + k}, {(u % S) * STG}')
        e('s_nop 0                                    // SALU M0 write -> LDS DMA: 1 wait state')
        if k < 4:
            e(f'buffer_load_dwordx4 v3, s[12:15], s{49 + k} offen offset:0{WPOL} lds   // W({u}) piece {k}')
        else:
            e(f'buffer_load_dword v14, s[12:15], s{49 + k} offen offset:0{WPOL} lds   // W({u}) chunk {k}')
        vm.issue(('W', u))
    if k == 5:
        e('s_add_u32 s12, s12, 2048'); e('s_addc_u32 s13, s13, 0')


def sc_load(pr, k):
    """scales of K-tile pair pr (global): k < 5 weight 32-row groups, k = 5, 6 token groups"""
    if pr % (KT // 2) == 0 and k == 0:
        e('s_mov_b64 s[16:17], s[76:77]             // scales: next tile'); e('s_mov_b32 s18, s73')
        e('s_mov_b64 s[20:21], s[78:79]'); e('s_mov_b32 s22, s73')
    pp = pr % 2
    if k < 5:
        e(f'buffer_load_dword v{VG + 5 * pp + k}, v14, s[16:19], s{44 + k} offen offset:0   // SA pair {pr} g{k}')
    else:
        e(f'buffer_load_dword v{VB + 2 * pp + k - 5}, v14, s[20:23], s{44 + k - 5} offen offset:0   // SB pair {pr} g{k - 5}')
    vm.issue(('C', pr))
    if k == 6:
        e('s_add_u32 s16, s16, 256'); e('s_addc_u32 s17, s17, 0')
        e('s_add_u32 s20, s20, 256'); e('s_addc_u32 s21, s21, 0')


def reads(p):
    b = SEQ[p]; u = step(b); i = b[2]; sl = VT + 8 * (p % NS)
    if 'DGNOWR' in DG:
        return
    for h in range(2):
        e(f'ds_read_b128 v[{sl + 4 * h}:{sl + 4 * h + 3}], v{VR + u % S} offset:{2048 * i + 1024 * h}   // A({u},{i}) h{h}')
        lg.issue(('A', p))


def tx_write(u):
    if 'DGNOTX' in DG:
        return []
    return [(f'ds_write_b128 v{VX + h}, v[{VTB + 32 * (u % NW) + 8 * j + 4 * h}:{VTB + 32 * (u % NW) + 8 * j + 4 * h + 3}] offset:{2048 * j}   // T({u}) j{j} h{h} -> scratch', 'lg', ('X', u))
            for j in range(4) for h in range(2)]


def tx_read(u):
    if 'DGNOTX' in DG:
        return []
    return [(f'ds_read_b128 a[{ATB + 32 * (u % 2) + 8 * j + 4 * h}:{ATB + 32 * (u % 2) + 8 * j + 4 * h + 3}], v{VX + 2 + h} offset:{2048 * j}   // T({u}) j{j} h{h} <- scratch', 'lg', ('B', u))
            for j in range(4) for h in range(2)]


def mfma(p, j):
    b = SEQ[p]; u = step(b); t, i = b[1], b[2]; pp = (u // 2) % 2
    a = 16 * i + 4 * j; sl = VT + 8 * (p % NS); tb = ATB + 32 * (u % 2) + 8 * j
    c = '0' if t == 0 else f'a[{a}:{a + 3}]'
    if 'DGNOMF' in DG:
        return
    e(f'v_mfma_scale_f32_16x16x128_f8f6f4 a[{a}:{a + 3}], v[{sl}:{sl + 7}], a[{tb}:{tb + 7}], {c}, '
      f'v{VL + 5 * pp + (i >> 1)}, v{VB + 2 * pp + (j >> 1)} op_sel:[{i & 1},{j & 1}] op_sel_hi:[{u & 1},{u & 1}] cbsz:0 blgp:0')


def perms(pr):
    pp = pr % 2
    for d in range(5):
        e(f'v_perm_b32 v{VL + 5 * pp + d}, v{VG + 5 * pp + min(d + 1, 4)}, v{VG + 5 * pp + d}, s67   // scale realign pair {pr}')


def store_half(hf):
    """BF16 store of token half hf (32 tokens x 144 rows) through the wave's scratch: list of (instruction, kind, tag)"""
    TA = 4; out = [('s_nop 7', None, None)]
    for i in range(RB):
        for jj in range(2):
            a = 16 * i + 4 * (2 * hf + jj)
            out += [(f'v_accvgpr_read_b32 v{TA + r}, a{a + r}', None, None) for r in range(4)]
            out += [(f'v_cvt_pk_bf16_f32 v{TA + 4}, v{TA}, v{TA + 1}', None, None), (f'v_cvt_pk_bf16_f32 v{TA + 5}, v{TA + 2}, v{TA + 3}', None, None),
                    (f'ds_write_b64 v{VX + 4}, v[{TA + 4}:{TA + 5}] offset:{4608 * jj + 32 * i}', 'lg', ('E',))]
    out.append(('s_waitcnt lgkmcnt(0)', None, None))
    for r0 in range(0, 9, 3):   # 3 rounds of 3 chunks: data v[238:249], addresses v[250:255]
        for s in range(r0, r0 + 3):
            d_ = 238 + 4 * (s - r0)
            out.append((f'ds_read_b128 v[{d_}:{d_ + 3}], v{VX + 5} offset:{1024 * s}', 'lg', ('E',)))
        for s in range(r0, r0 + 3):   # chunk c = 64 s + l: token 3s + t', t' = (10 s + l) / 18, offset 16 (10 s + l) + t' (2M - 288)
            o = 250 + 2 * (s - r0)
            out += [(f'v_add_u32 v{o}, {10 * s}, v1', None, None), (f'v_mul_u32_u24 v{o + 1}, 3641, v{o}', None, None),
                    (f'v_lshrrev_b32 v{o + 1}, 16, v{o + 1}', None, None), (f'v_lshlrev_b32 v{o}, 4, v{o}', None, None),
                    (f's_mov_b32 s65, {2 * M - 288}', None, None), (f'v_mad_u32_u24 v{o}, v{o + 1}, s65, v{o}', None, None)]
        out.append(('s_waitcnt lgkmcnt(0)', None, None))
        for s in range(r0, r0 + 3):
            out.append((f's_mov_b32 s65, {(32 * hf + 3 * s) * 2 * M}', None, None))
            if 'DGNOST' not in DG:
                out.append((f'buffer_store_dwordx4 v[{238 + 4 * (s - r0)}:{238 + 4 * (s - r0) + 3}], v{250 + 2 * (s - r0)}, s[24:27], s65 offen offset:0{STPOL}', 'vm', ('S',)))
    return out


for x in range(144):
    assert (x * 3641) >> 16 == x // 18


def emit_items(items):
    for x, kind, tag in items:
        e(x)
        if kind == 'vm':
            vm.issue(tag)
        elif kind == 'lg':
            lg.issue(tag)


def tile_bases(cnt):
    """bases of logical tile G = s[cnt] * GRID + wg into s70..s81 (s72 scale selector, s73 num_records: 0 past the last tile)"""
    out = [f's_mul_i32 s64, s{cnt}, {GRID}', 's_add_u32 s64, s64, s2                 // G',
           's_and_b32 s65, s64, 7', 's_lshr_b32 s64, s64, 3', 's_and_b32 s62, s64, 7                  // i',
           's_lshr_b32 s64, s64, 3', f's_mul_i32 s65, s65, {NT_N // 8}', 's_add_u32 s63, s64, s65              // n',
           f's_cmp_lt_u32 s{cnt}, {NTL}', 's_cselect_b32 s73, -1, 0         // num_records (0: no such tile)',
           's_and_b32 s64, s62, 1', 's_cmp_eq_u32 s64, 0', 's_mov_b32 s64, 0x06030401', 's_cselect_b32 s72, 0x03020100, s64   // scale selector']
    def add64(dst, lo, terms):
        r = []
        for k_, x in enumerate(terms):
            r.append(x if k_ == 0 else x.replace('s64', 's65', 1))
            if k_:
                r.append('s_add_u32 s64, s64, s65')
        return r + [f's_add_u32 s{dst}, s{lo}, s64', f's_addc_u32 s{dst + 1}, s{lo + 1}, 0']
    out += add64(70, 32, [f's_mul_i32 s64, s63, {256 * K}', f's_mul_i32 s64, s5, {64 * K}'])          # tokens
    out += add64(74, 28, [f's_mul_i32 s64, s62, {144 * K}'])                                         # weights
    out += ['s_mul_i32 s64, s62, 9', 's_lshr_b32 s64, s64, 1', f's_mul_i32 s64, s64, {K}', 's_add_u32 s76, s30, s64', 's_addc_u32 s77, s31, 0']
    out += add64(78, 34, [f's_mul_i32 s64, s63, {8 * K}', f's_mul_i32 s64, s5, {2 * K}'])              # token scales
    out += add64(80, 36, [f's_mul_i32 s64, s63, {256 * 2 * M}', f's_mul_i32 s64, s5, {64 * 2 * M}', 's_mul_i32 s64, s62, 288'])   # D
    return out


# ------------------------------------------------------------------ prologue
e('s_load_dwordx8 s[28:35], s[0:1], 32               // A, MXSA, B, MXSB')
e('s_load_dwordx2 s[36:37], s[0:1], 144              // D')
e('v_readfirstlane_b32 s5, v0')
e('s_lshr_b32 s5, s5, 6                               // wave w')
e('v_and_b32 v1, 63, v0                               // l')
e('v_lshrrev_b32 v20, 4, v1'); e('v_and_b32 v21, 15, v1')
e(f's_mov_b32 s39, {K}')
e('v_lshlrev_b32 v3, 4, v1                            // copy lane: 16l')
e('v_lshlrev_b32 v14, 2, v1                           // scale / dword-copy lane: 4l')
e('v_lshrrev_b32 v22, 3, v1'); e('v_and_b32 v23, 7, v1'); e('v_mul_u32_u24 v2, s39, v22'); e('v_lshl_add_u32 v2, v23, 4, v2   // token lane: K(l>>3) + 16(l&7)')
e(f'v_add_u32 v15, {8 * K}, v2')
# scratch: transpose write 128 r + 16 (c ^ ((r>>1)&7)), r = (l>>3) + 8h; transpose read 128 p + 16 ((4h+q) ^ ((p>>1)&7));
# staging write 288 (l&15) + 8 (l>>4); staging read 16 l
e(f's_mul_i32 s64, s5, {SCRW}'); e(f's_add_u32 s64, s64, {QS}')
for h in range(2):
    e(f'v_add_u32 v24, {8 * h}, v22'); e('v_lshrrev_b32 v24, 1, v24'); e('v_and_b32 v24, 7, v24'); e('v_xor_b32 v24, v24, v23')
    e('v_lshlrev_b32 v25, 7, v22'); e(f'v_add_u32 v25, {1024 * h}, v25'); e(f'v_lshl_add_u32 v{VX + h}, v24, 4, v25'); e(f'v_add_u32 v{VX + h}, s64, v{VX + h}')
    e('v_lshrrev_b32 v24, 1, v21'); e('v_and_b32 v24, 7, v24'); e(f'v_add_u32 v25, {4 * h}, v20'); e('v_xor_b32 v24, v24, v25')
    e('v_lshlrev_b32 v25, 7, v21'); e(f'v_lshl_add_u32 v{VX + 2 + h}, v24, 4, v25'); e(f'v_add_u32 v{VX + 2 + h}, s64, v{VX + 2 + h}')
e(f's_add_u32 s64, s64, 8192')
e('v_mov_b32 v24, 288'); e('v_mul_u32_u24 v24, v24, v21'); e('v_lshl_add_u32 v24, v20, 3, v24'); e(f'v_add_u32 v{VX + 4}, s64, v24')
e(f'v_add_u32 v{VX + 5}, s64, v3')
for st in range(S):
    e(f'v_add_u32 v{VR + st}, {st * STG}, v3')
for j in range(4):
    e(f's_mov_b32 s{40 + j}, {16 * j * K}')
for g in range(5):
    e(f's_mov_b32 s{44 + g}, {g * K}')
# weight copies of wave w per K tile: k < 4: piece P = 4k + w: global (P>>1) 16K + 1024 (P&1), LDS 1024 P;
# k = 4, 5: chunk c = 2w + k - 4 of block 8: global 8*16K + 256 c, LDS 16384 + 256 c
for k in range(4):
    e(f's_add_u32 s63, s5, {4 * k}'); e(f's_lshl_b32 s{82 + k}, s63, 10   // LDS offset piece {k}')
    e('s_lshr_b32 s65, s63, 1'); e(f's_mul_i32 s65, s65, {16 * K}'); e('s_and_b32 s66, s63, 1'); e('s_lshl_b32 s66, s66, 10')
    e(f's_add_u32 s{49 + k}, s65, s66   // global offset piece {k}')
for k in (4, 5):
    e('s_lshl_b32 s63, s5, 1'); e(f's_add_u32 s63, s63, {k - 4}'); e('s_lshl_b32 s63, s63, 8')
    e(f's_add_u32 s{82 + k}, s63, 16384   // LDS offset chunk {k}'); e(f's_add_u32 s{49 + k}, s63, {8 * 16 * K}   // global offset chunk {k}')
e('s_mov_b32 s61, 0                                  // tile counter')
e('s_waitcnt lgkmcnt(0)')
for x in tile_bases(61):
    e(x)
e('s_mov_b32 s67, s72')
for b in (8, 12, 16, 20, 24):
    e(f's_mov_b32 s{b + 3}, 0x20000'); e(f's_mov_b32 s{b + 2}, -1')
for k_ in range(7):
    sc_load(0, k_)
for j in range(4):
    for h in range(2):
        t_load(0, j, h)
for k_ in range(6):
    w_copy(0, k_)
for u in range(1, D):
    for j in range(4):
        for h in range(2):
            t_load(u, j, h)
for u in range(1, S - 1):
    for k_ in range(6):
        w_copy(u, k_)
e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o: o == ("T", 0)))})')
emit_items(tx_write(0) + tx_read(0))
e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o: o == ("W", 0)))})'); e('s_barrier')
for b in range(R):
    reads(b)


# ------------------------------------------------------------------ load plan (by global step)
BP = sorted(FIRST[u2] - R for u2 in FIRST if u2 > 0)   # barrier positions (the barrier at block q certifies reads of blocks < q)
LR = {}
for p_, b_ in enumerate(SEQ):
    LR[step(b_)] = p_


def plan(u0):
    """(position, op) for step u0: tokens of step u0+D over blocks 0..7; scales of pair u0/2+1 (u0 even) blocks 1..7;
    weight copies of step u0+S-1 (stage of step u0-1) right after the first barrier that follows the last read of
    step u0-1, spread over R blocks."""
    ops = []
    lim = NTL * KT if NTL == 1 else 10 ** 9   # one tile: no phantom-tile loads
    u = u0 + D
    for j in range(4 if u < lim else 0):
        for h in range(2):
            ops.append((POS[(u0, 2 * j + h)], (lambda u=u, j=j, h=h: t_load(u, j, h))))
    if u0 % 2 == 0 and u0 + 2 < lim:
        for k_ in range(7):
            ops.append((POS[(u0, 1 + k_)], (lambda p=u0 // 2 + 1, k_=k_: sc_load(p, k_))))
    u = u0 + S - 1
    if u >= lim:
        return ops
    q = next(x for x in BP if x - 1 >= LR.get(u - S, -1))
    for k_ in range(6):
        ops.append((q + (k_ * R) // 6, (lambda u=u, k_=k_: w_copy(u, k_))))
    return ops


plans = {}
for u0 in range(NTL * KT):
    for pos, f in plan(u0):
        plans.setdefault(pos, []).append(f)
tstart = []; pending = []; EPK = 1; tpl = []
for p in range(NP_REAL):
    b = SEQ[p]; k, t, i, hf = b; u = step(b)
    if t == 0 and i == 0 and hf is None:
        tstart.append(len(code))
        e(f'/* tile {k} */')
        e('s_mov_b64 s[24:25], s[80:81]                 // D of this tile'); e('s_mov_b32 s67, s72   // scale selector of this tile')
        e('s_add_u32 s61, s61, 1')
        for x in tile_bases(61):
            e(x)
    if p == FIRST[u]:
        e(f'/* K step {u} (tile {k} K tile {t}) */')
        e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, u=u: o[0] == "C" and o[1] == u // 2))})')
        if u % 2 == 0:
            perms(u // 2)
        if 'DGNOTX' not in DG:
            e(f's_waitcnt lgkmcnt({min(15, lg.cnt(lambda o, u=u: o[0] == "B" and o[1] == u))})')
    if p + R < len(SEQ):
        u2 = step(SEQ[p + R])
        if FIRST[u2] == p + R and not (NTL == 1 and u2 >= KT):      # first read of step u2: W(u2) in every wave's LDS
            e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, u2=u2: o[0] == "W" and o[1] == u2))})'); e('s_barrier')
    txp = (hf == 1) if (TAILH and t == KT - 1) else (hf in (None, 0))
    if txp and NTL == 1 and u + 1 >= NTL * KT:
        txp = False
    if txp and i == TFB:   # token K tile u+1: wait for its rows, scratch write now, MFMA-layout reads TRD blocks later
        e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, u=u: o[0] == "T" and o[1] == u + 1))})')
        tpl = tx_write(u + 1)
    if txp and i == TFB + TRD:
        tpl += tx_read(u + 1)
    e(f's_waitcnt lgkmcnt({min(15, lg.cnt(lambda o, p=p: o[0] == "A" and o[1] == p))})')
    mine = plans.get(p, [])
    js = JS[hf]
    per = -(-len(mine) // max(1, len(js) - 1))
    for n_, j in enumerate(js):
        mfma(p, j)
        if n_ == 0 and p + R < len(SEQ):
            reads(p + R)
        if n_ >= 1:
            for f in mine[per * (n_ - 1):per * n_]:
                f()
        if tpl and n_ < 3:
            emit_items(tpl[:3]); del tpl[:3]
        if pending:
            emit_items(pending[:EPK]); del pending[:EPK]
    if TAILH and (t, i, hf) == (KT - 1, RB - 1, 0):   # last half-0 block: half-0 store over the half-1 blocks
        pending = store_half(0); EPK = -(-len(pending) // (2 * RB * TAILH - 1))
    if (t, i) == (KT - 1, RB - 1) and hf in (None, 1):   # last MFMA block of the tile
        assert not pending and not tpl, 'store or transpose did not fit'
        emit_items(([] if TAILH else store_half(0)) + store_half(1))
tstart.append(len(code))

# ------------------------------------------------------------------ fold the tiles into a loop
norm = lambda x: re.sub(r'(vmcnt|lgkmcnt)\(\d+\)', r'\1(N)', re.sub(r'/\*.*\*/', '', x).split('//')[0]).strip()
FT = int(opt.get('FT', 1)); assert NTL % FT == 0
body = lambda k: code[tstart[FT * k]:tstart[FT * k + FT]]
for k in range(1, NTL // FT):
    a_, b_ = body(0), body(k)
    if not (len(a_) == len(b_) and all(norm(x) == norm(y) for x, y in zip(a_, b_))):
        bad = next((n_ for n_, (x, y) in enumerate(zip(a_, b_)) if norm(x) != norm(y)), None)
        print('DIFF at', bad, len(a_), len(b_), a_[bad - 2:bad + 3] if bad else '', b_[bad - 2:bad + 3] if bad else '')
        raise SystemExit(f'loop body {k} differs')
loop = list(body(0))
for k in range(1, NTL // FT):
    for n_, (x, y) in enumerate(zip(body(k), loop)):
        mx = re.findall(r'(vmcnt|lgkmcnt)\((\d+)\)', x); my = re.findall(r'(vmcnt|lgkmcnt)\((\d+)\)', y)
        if mx and mx != my:
            z = y
            for (kx, vx), (ky, vy) in zip(mx, my):
                z = z.replace(f'{ky}({vy})', f'{ky}({min(int(vx), int(vy))})')
            loop[n_] = z
del code[tstart[0]:]
e('label_M1152_Tile:')
code.extend(loop)
if NTL > FT:
    e(f's_cmp_lt_u32 s61, {NTL}'); e('s_cbranch_scc1 label_M1152_Tile')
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
print(dst, dict(M=M, N=N, K=K, S=S, D=D, NW=NW, R=R, NS=NS, GRID=GRID, NTL=NTL, TAILH=TAILH, LDS=LDS),
      'instructions', sum(1 for c in code if not c.startswith('/*')), 'loop body', len(loop))
