#!/usr/bin/env python3
"""big8k persistent kernel with spread output stores (emit8.py + round8/big16k emitq.py store-spread; from big16k emitp.py): M=8192 N=8192 K=1280 (hipBLASLt descriptor dims), hand-written MXFP8 GEMM spliced into a
generated TensileLite kernel's header/metadata (launch_bridge maps the kernel arguments by name). From emit16.py.

usage: emitp.py TEMPLATE.s DST.s [KEY=VAL ...]

PyTorch Y[8192,8192] = X[8192,1280] @ W[8192,1280].T; A = weights (M=8192, preshuffled shuffle_weight(16,16)),
B = tokens (N=8192, row-major), BF16 D[m + 8192 n]. Tile MT256x256 (256 weight rows x 256 tokens), 4 waves, wave w owns
weight rows 64w..64w+63 and all 256 tokens (as emit16.py). GRID workgroups each run NTL = 1024 / GRID tiles in a loop:
tile k of workgroup wg is the logical workgroup G = k * GRID + wg of emit16.py's mapping (XCD-contiguous, groups of GM
token tiles x 32 weight tiles). The K stream is continuous across tiles: the next tile's first weight K tiles, token
stages and scales are loaded during the current tile's last K tiles (the load SRDs switch to the next tile's bases;
for the last tile they get num_records 0, so the body is identical for every tile). The first K tile of a tile uses
C = 0 (no accumulator clear). Output: whole 128-byte lines through a wave-private LDS staging area outside the token
ring (QRB bytes per wave per round); TAILH > 0 computes the last TAILH K tiles token half by token half and interleaves
the half-0 store with the half-1 MFMAs; the half-1 store follows the tile's last MFMA.
Every vmcnt / lgkmcnt comes from simulating the issue order of each wave's VMEM ops (loads and stores) and LDS reads.
"""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
opt = dict(a.split('=', 1) if '=' in a else (a, '1') for a in sys.argv[3:])
M, N, K = 8192, 8192, 1280
MT_N, NT_N, KT = M // 256, N // 256, K // 128
S = int(opt.get('S', 3)); D = int(opt.get('D', 2)); R = int(opt.get('R', 3)); NS = int(opt.get('NS', 8))
NW = int(opt.get('NW', 4)); JB = 16 - R
GRID = int(opt.get('GRID', 256)); NTL = MT_N * NT_N // GRID; assert NTL * GRID == MT_N * NT_N and GRID % 8 == 0
GM = int(opt.get('GM', 8)); assert GM & (GM - 1) == 0 and NT_N % GM == 0
TAILH = int(opt.get('TAILH', 2))
HA0 = int(opt.get('HA0', 32)); HB0 = int(opt.get('HB0', 28))     # MFMA slots: half-0 conversion / stores (inside the tail)
HA1 = int(opt.get('HA1', 32)); HB1 = int(opt.get('HB1', 400))    # MFMA slots of the next tile: half-1 conversion (before its
                                                                 # block 8 overwrites those accumulators) / half-1 stores
MB = 88                                                          # s[88 : 88+S): LDS-DMA M0 base of logical stage L
HEADH = int(opt.get('HEADH', 0))   # > 0: the previous tile's half-1 store runs under this tile's first HEADH K tiles, token half 0
EPI2 = opt.get('EPI2', '0') == '1'   # wave pairs share LDS staging: every store instruction writes 4 tokens x 256 bytes (2 lines)
DGSTLIN = 'DGSTLIN' in opt   # diagnostic: each store instruction writes 1 KB contiguous (wrong layout)
DGNOSC = 'DGNOSC' in opt; DGNOLD = 'DGNOLD' in opt; DGNOMFMA = 'DGNOMFMA' in opt; DGW2 = 'DGW2' in opt; DGNOST = 'DGNOST' in opt   # diagnostics (wrong output): no per-pair scale loads / no output stores
M0NOP = opt.get('M0NOP', '1') == '1'   # s_nop 0 between the M0 write and each LDS-DMA load (gfx9 hazard; big16k/l512 lack it)
QRB = int(opt.get('QRB', 16384)); NBR = QRB // 2048           # staging bytes per wave per round, token blocks per round
WPOL = {'': '', 'nt': ' nt'}[opt.get('WPOL', '')]
NTS = {'1': ' nt', '0': '', 'sc1': ' sc1', 'sc0': ' sc0', 'ntsc1': ' nt sc1', 'sc0sc1': ' sc0 sc1'}[opt.get('STNT', 'sc1')]   # output store cache policy
assert NW >= D + 1 and NS >= R + 2 and NW <= 4 and S >= 3 and NS * 8 <= 64 and TAILH <= min(S - 1, NW - D) and HEADH <= min(S - 1, NW - D)   # tail/head steps keep their buffers until both halves ran
# ------------------------------------------------------------------ registers
VW = 16                                     # weight buffers v[16 + 32b : +31]
VT = 144                                    # token ring v[144 + 8s : +7]
VS = 208                                    # scale buffers: pair p -> v[208 + 10(p%2)]
VR = 228                                    # LDS read bases v[VR + 2st + h]
TA = 6                                      # epilogue: acc-read / cvt temporaries v6..v11
TQ0, KQ0 = 236, 1                           # half-0 store (during the tail): ds_read buffer v[236:239]
KQ1 = 8                                     # half-1 store (after the tile): ds_read buffer = the weight buffer of the
                                            # tile's K step KT-2 (free after the last MFMA; big16k used v[80:111], which
                                            # holds the next tile's first weights when KT % NW != 0)
assert VT + 8 * NS <= VS and VR + 2 * S <= 240 and 256 % NS == 0
SW_OFF, SQ_OFF, SG_OFF = 40, 44, 52
QB = S * 32768                              # staging area (outside the token ring)
LDS = QB + 4 * QRB
assert LDS <= 163840, LDS
assert QRB == 16384 and TAILH == 2 and HEADH == 0 and not EPI2   # a whole token half per wave staged at once
import math
FT = int(opt.get('FT', next(f for f in range(1, NTL + 1) if NTL % f == 0 and (f * KT) % math.lcm(NW, 4, NS // math.gcd(NS, 16)) == 0)))
assert NTL % FT == 0
ROT = (FT * KT) % S                         # the stage of a K step moves by ROT between loop bodies: stage base registers rotate
CUR = [-FT * KT]                            # first K step of the loop body being emitted; logical stage L lives in physical
                                            # stage (L + CUR) % S, so stage(u) = (u - CUR) % S is always physical stage u % S
phys = lambda L: (L + CUR[0]) % S
stg = lambda u: (u - CUR[0]) % S


def tile_seq(k):
    q = [(k, t, j) for hf in range(2) for t in range(HEADH) for j in range(8 * hf, 8 * hf + 8)]
    q += [(k, t, j) for t in range(HEADH, KT - TAILH) for j in range(16)]
    q += [(k, t, j) for hf in range(2) for t in range(KT - TAILH, KT) for j in range(8 * hf, 8 * hf + 8)]
    return q


SEQ = sum((tile_seq(k) for k in range(NTL + 1)), [])   # + a phantom tile NTL for the reads ahead
POS = {b: p for p, b in enumerate(SEQ)}
NP_REAL = NTL * KT * 16
step = lambda b: b[0] * KT + b[1]
FIRST, LAST = {}, {}
for p_, b_ in enumerate(SEQ):
    FIRST.setdefault(step(b_), p_); LAST[step(b_)] = p_
code = []
e = code.append


class Sim:
    def __init__(self):
        self.seq = []
    def issue(self, tag):
        self.seq.append(tag)
    def cnt(self, need):
        last = max((k for k, o in enumerate(self.seq) if need(o)), default=-1)
        if last < 0 and (DGNOLD or 'DGNOW' in opt or 'DGNOB' in opt):
            return 63
        assert last >= 0, 'waiting for an op that was never issued'
        return len(self.seq) - 1 - last


vm, lg = Sim(), Sim()


def w_load(u, i, h):
    if DGNOLD or 'DGNOW' in opt:   # diagnostic: no loads
        return
    if u % KT == 0 and i == 0 and h == 0:
        e('s_mov_b64 s[8:9], s[70:71]               // weights: next tile'); e('s_mov_b32 s10, s73')
    b = VW + 32 * (u % NW) + 8 * i + 4 * h
    for _ in range(2 if DGW2 else 1):   # DGW2 (diagnostic, correct output): every weight load issued twice
        e(f'buffer_load_dwordx4 v[{b}:{b + 3}], v2, s[8:11], s{SW_OFF + i} offen offset:{2048 * (u % 2) + 1024 * h}{WPOL}   // W({u}) i{i} h{h}')
        vm.issue(('W', u))
    if i == 3 and h == 1 and u % 2 == 1:
        e('s_add_u32 s8, s8, 4096'); e('s_addc_u32 s9, s9, 0')


def b_load(u, q):
    if DGNOLD or 'DGNOB' in opt:   # diagnostic: no loads
        return
    if u % KT == 0 and q == 0:
        e('s_mov_b64 s[12:13], s[74:75]             // tokens: next tile'); e('s_mov_b32 s14, s73')
    e(f's_add_u32 m0, s{MB + stg(u)}, {1024 * q}')
    if M0NOP:
        e('s_nop 0                                    // SALU M0 write -> LDS DMA: 1 wait state (LLVM ReadM0LdsDma hazard)')
    e(f'buffer_load_dwordx4 v{3 + (q & 1)}, s[12:15], s{SQ_OFF + q} offen offset:0 lds   // B({u}) q{q}')
    vm.issue(('B', u))
    if q == 7:
        e('s_add_u32 s12, s12, 128'); e('s_addc_u32 s13, s13, 0')


def sc_load(p, k):
    if DGNOLD:   # diagnostic: no loads
        return
    if DGNOSC and p % (KT // 2) != 0:   # diagnostic: only each tile's first scale pair is loaded (wrong output)
        return
    if p % (KT // 2) == 0 and k == 0:
        e('s_mov_b64 s[16:17], s[76:77]             // scales: next tile'); e('s_mov_b32 s18, s73')
        e('s_mov_b64 s[20:21], s[78:79]'); e('s_mov_b32 s22, s73')
    b = VS + 10 * (p % 2) + k
    if k < 2:
        e(f'buffer_load_dword v{b}, v14, s[16:19], s{SG_OFF + k} offen offset:0   // SA pair {p} g{k}')
    else:
        e(f'buffer_load_dword v{b}, v14, s[20:23], s{SG_OFF + k - 2} offen offset:0   // SB pair {p} g{k - 2}')
    vm.issue(('C', p))
    if k == 9:
        e('s_add_u32 s16, s16, 256'); e('s_addc_u32 s17, s17, 0')
        e('s_add_u32 s20, s20, 256'); e('s_addc_u32 s21, s21, 0')


def reads(p):
    k, t, j = SEQ[p]; st = stg(step(SEQ[p])); sl = VT + 8 * (p % NS)
    for h in range(2):
        e(f'ds_read_b128 v[{sl + 4 * h}:{sl + 4 * h + 3}], v{VR + 2 * st + h} offset:{2048 * j}   // T({k},{t},{j}) h{h}')
        lg.issue(('T', p))


def mfma(p, i):
    k, t, j = SEQ[p]; u = step(SEQ[p])
    a = 16 * j + 4 * i; w = VW + 32 * (u % NW) + 8 * i; sl = VT + 8 * (p % NS); sc = VS + 10 * ((u // 2) % 2)
    c = '0' if t == 0 else f'a[{a}:{a + 3}]'
    if DGNOMFMA:   # diagnostic (wrong output): no MFMAs, data movement only
        return
    e(f'v_mfma_scale_f32_16x16x128_f8f6f4 a[{a}:{a + 3}], v[{w}:{w + 7}], v[{sl}:{sl + 7}], {c}, '
      f'v{sc + (i >> 1)}, v{sc + 2 + (j >> 1)} op_sel:[{i & 1},{j & 1}] op_sel_hi:[{u & 1},{u & 1}] cbsz:0 blgp:0')


def tile_bases(cnt):
    """SRD bases of logical workgroup G = s[cnt] * GRID + wg into s70..s81; s73 = num_records (0 past the last tile)."""
    GS = GM * MT_N; MAG = -(-(1 << 32) // GS); lg2 = GM.bit_length() - 1
    out = [f's_mul_i32 s64, s{cnt}, {GRID}', 's_add_u32 s64, s64, s2                 // G',
           *([] if 'NOXCD' in opt else ['s_and_b32 s65, s64, 7', 's_lshr_b32 s64, s64, 3', f's_mul_i32 s65, s65, {MT_N * NT_N // 8}', 's_add_u32 s64, s64, s65   // g']),
           f's_mov_b32 s65, {MAG}', 's_mul_hi_u32 s66, s64, s65                 // grp',
           f's_mul_i32 s65, s66, {GS}', 's_sub_u32 s64, s64, s65                    // r',
           f's_and_b32 s65, s64, {GM - 1}', f's_lshl_b32 s66, s66, {lg2}', 's_add_u32 s63, s66, s65   // nt',
           f's_lshr_b32 s62, s64, {lg2}                // mt',
           f's_cmp_lt_u32 s{cnt}, {NTL}', 's_cselect_b32 s73, -1, 0         // num_records (0: no such tile)']
    def add64(dst, lo, terms):
        r = []
        for k_, x in enumerate(terms):
            r.append(x if k_ == 0 else x.replace('s64', 's65', 1))
            if k_:
                r.append('s_add_u32 s64, s64, s65')
        return r + [f's_add_u32 s{dst}, s{lo}, s64', f's_addc_u32 s{dst + 1}, s{lo + 1}, 0']
    out += add64(70, 28, [f's_mul_i32 s64, s62, {16 * 16 * K}', f's_mul_i32 s64, s5, {4 * 16 * K}'])
    out += add64(74, 32, [f's_mul_i32 s64, s63, {256 * K}'])
    out += add64(76, 30, [f's_mul_i32 s64, s62, {8 * K}', f's_mul_i32 s64, s5, {2 * K}'])
    out += add64(78, 34, [f's_mul_i32 s64, s63, {8 * K}'])
    if EPI2:   # wave pair p = w >> 1 stores rows 128p..128p+127; the odd wave stores tokens 32..63 of each 64-token round
        out += ['s_lshr_b32 s67, s5, 1', 's_and_b32 s68, s5, 1']
        out += add64(80, 36, ['s_lshl_b32 s64, s62, 9', 's_lshl_b32 s64, s67, 8', f's_mul_i32 s64, s63, {256 * M * 2}', f's_mul_i32 s64, s68, {32 * M * 2}'])
    else:
        out += add64(80, 36, ['s_lshl_b32 s64, s62, 9', 's_lshl_b32 s64, s5, 7', f's_mul_i32 s64, s63, {256 * M * 2}'])
    return out


# ------------------------------------------------------------------ prologue
e('s_load_dwordx8 s[28:35], s[0:1], 32               // A, MXSA, B, MXSB')
e('s_load_dwordx2 s[36:37], s[0:1], 144              // D')
e('v_readfirstlane_b32 s5, v0')
e('s_lshr_b32 s5, s5, 6                               // wave w')
e('v_and_b32 v1, 63, v0                               // l')
e('v_lshrrev_b32 v20, 4, v1'); e('v_and_b32 v21, 15, v1')
e('v_lshlrev_b32 v2, 8, v20'); e('v_lshl_add_u32 v2, v21, 4, v2   // W lane: 256(l>>4) + 16(l&15)')
e('v_lshlrev_b32 v14, 2, v1                           // scale lane: 4l')
e('v_lshrrev_b32 v22, 3, v1'); e('s_lshl_b32 s38, s5, 6'); e('v_add_u32 v22, s38, v22')
e(f's_mov_b32 s39, {K}'); e('v_mul_lo_u32 v22, s39, v22'); e('v_and_b32 v23, 7, v1')
e('v_xor_b32 v24, v23, v20'); e('v_lshl_add_u32 v3, v24, 4, v22')
e('v_add_u32 v25, 4, v20'); e('v_xor_b32 v24, v23, v25'); e('v_lshl_add_u32 v4, v24, 4, v22')
e('v_lshrrev_b32 v26, 1, v1'); e('v_and_b32 v26, 7, v26'); e('v_lshlrev_b32 v27, 7, v21')
for h in range(2):
    e(f'v_add_u32 v28, {4 * h}, v20'); e('v_xor_b32 v28, v28, v26'); e(f'v_lshl_add_u32 v{VR + h}, v28, 4, v27')
for L in list(range(S - 1, 0, -1)) + [0]:   # logical stage L -> physical stage phys(L) (pre-rotated for the first body)
    for h in range(2):
        if phys(L) or L:
            e(f'v_add_u32 v{VR + 2 * L + h}, {phys(L) * 32768}, v{VR + h}')
for i in range(4):
    e(f's_mov_b32 s{SW_OFF + i}, {i * 16 * K}')
for q in range(8):
    e(f's_mov_b32 s{SQ_OFF + q}, {q * 8 * K}')
for g in range(8):
    e(f's_mov_b32 s{SG_OFF + g}, {g * K}')
e('s_lshl_b32 s60, s5, 13                             // DTL LDS wave base 8192w')
for L in range(S):
    e(f's_add_u32 s{MB + L}, s60, {phys(L) * 32768}')
# epilogue address registers: write v248..v251, read v252, global v253 (temporaries v240..v247)
for x in ['v_lshrrev_b32 v240, 4, v1', 'v_and_b32 v241, 15, v1', f's_lshl_b32 s64, s5, {QRB.bit_length() - 1}', f's_add_u32 s64, s64, {QB}',
          'v_lshlrev_b32 v242, 7, v241', 'v_add_u32 v242, s64, v242', 'v_and_b32 v243, 7, v241',
          'v_lshrrev_b32 v244, 1, v240', 'v_and_b32 v245, 1, v240', 'v_lshlrev_b32 v245, 3, v245'] + \
        sum([[f'v_add_u32 v246, {2 * i}, v244', 'v_xor_b32 v246, v246, v243',
              f'v_lshl_add_u32 v{248 + i}, v246, 4, v242', f'v_add_u32 v{248 + i}, v{248 + i}, v245'] for i in range(4)], []) + \
        ['v_lshrrev_b32 v246, 3, v1', 'v_and_b32 v247, 7, v1', 'v_xor_b32 v247, v247, v246',
         'v_lshlrev_b32 v252, 7, v246', 'v_lshl_add_u32 v252, v247, 4, v252', 'v_add_u32 v252, s64, v252',
         'v_and_b32 v247, 7, v1', 'v_lshlrev_b32 v247, 4, v247', f's_mov_b32 s39, {128 if DGSTLIN else 2 * M}', 'v_mad_u32_u24 v253, v246, s39, v247']:
    e(x)
if EPI2:   # pair staging base QB + (w>>1) 16 KB: token row 256 bytes = [wave 2p rows | wave 2p+1 rows], 16-byte chunks XOR (t & 7)
    for x in ['s_lshr_b32 s64, s5, 1', 's_lshl_b32 s64, s64, 14', f's_add_u32 s64, s64, {QB}', 's_and_b32 s65, s5, 1', 's_lshl_b32 s66, s65, 7',
              'v_lshlrev_b32 v242, 8, v241', 'v_add_u32 v242, s64, v242', 'v_add_u32 v242, s66, v242'] + \
            sum([[f'v_add_u32 v246, {2 * i}, v244', 'v_xor_b32 v246, v246, v243',
                  f'v_lshl_add_u32 v{248 + i}, v246, 4, v242', f'v_add_u32 v{248 + i}, v{248 + i}, v245'] for i in range(4)], []) + \
            ['s_lshl_b32 s66, s65, 13', 's_add_u32 s64, s64, s66                     // + 32 tokens x 256 B for the odd wave',
             'v_lshrrev_b32 v246, 4, v1', 'v_and_b32 v247, 15, v1', 'v_lshrrev_b32 v244, 3, v247', 'v_and_b32 v243, 7, v247',
             'v_lshlrev_b32 v240, 8, v246', 'v_lshl_add_u32 v240, v244, 7, v240', 'v_add_u32 v240, s64, v240',
             'v_xor_b32 v241, v243, v246', 'v_lshl_add_u32 v252, v241, 4, v240',
             'v_add_u32 v245, 4, v246', 'v_xor_b32 v241, v243, v245', 'v_lshl_add_u32 v254, v241, 4, v240',
             'v_lshlrev_b32 v247, 4, v247', f's_mov_b32 s39, {2 * M}', 'v_mad_u32_u24 v253, v246, s39, v247']:
        e(x)
DGSTPAT = int(opt.get('DGSTPAT', 0))   # diagnostic (wrong layout): store lanes cover DGSTPAT contiguous 128-byte lines per token
if DGSTPAT:
    sh = (8 * DGSTPAT).bit_length() - 1
    e(f'v_lshrrev_b32 v246, {sh}, v1'); e(f'v_and_b32 v247, {8 * DGSTPAT - 1}, v1'); e('v_lshlrev_b32 v247, 4, v247')
    e(f's_mov_b32 s39, {2 * M}'); e('v_mad_u32_u24 v253, v246, s39, v247')
e('s_waitcnt lgkmcnt(0)')
if 'DGHALF' in opt:   # diagnostic: workgroups on XCDs 4-7 exit at once (only half of the CUs work)
    e('s_and_b32 s64, s2, 4'); e('s_cmp_eq_u32 s64, 0'); e('s_cbranch_scc1 label_Work'); e('s_endpgm'); e('label_Work:')
DLY = int(opt.get('DLY', 0))   # diagnostic/desync: workgroups on XCDs 4-7 (wg % 8 >= 4) sleep DLY x 64 cycles before their first load
if DLY:
    e('s_and_b32 s64, s2, 4'); e('s_cmp_eq_u32 s64, 0'); e('s_cbranch_scc1 label_NoDelay')
    e(f's_mov_b32 s64, {-(-DLY // 64)}')
    e('label_DelayLoop:'); e('s_sleep 63'); e('s_sub_u32 s64, s64, 1'); e('s_cmp_eq_u32 s64, 0'); e('s_cbranch_scc0 label_DelayLoop')
    e('label_NoDelay:')
e('s_mov_b32 s61, 0                                  // tile counter k')
for x in tile_bases(61):
    e(x)
for b in (8, 12, 16, 20, 24):
    e(f's_mov_b32 s{b + 3}, 0x20000'); e(f's_mov_b32 s{b + 2}, -1')
e('s_mov_b32 s87, 0x20000'); e('s_mov_b32 s86, 0                                  // tile -1: no stores')
for k_ in range(10):
    sc_load(0, k_)
for u in range(D):
    for i in range(4):
        for h in range(2):
            w_load(u, i, h)
for u in range(S - 1):
    for q in range(8):
        b_load(u, q)
e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o: o == ("B", 0)))})'); e('s_barrier')
for b in range(R):
    reads(b)


# ------------------------------------------------------------------ load plan (by global step)
def plan(u0):
    """VMEM ops issued in step u0 at block j: W(u0+D) blocks 0..7, scales of pair u0/2+1 (u0 even) blocks 8..12,
    B(u0+S-1) after the barrier (blocks JB..15)."""
    ops = []
    u = u0 + D
    for i in range(4):
        for h in range(2):
            ops.append((2 * i + h, (lambda u=u, i=i, h=h: w_load(u, i, h))))
    if u0 % 2 == 0:
        for k_ in range(10):
            ops.append((8 + k_ // 2, (lambda p=u0 // 2 + 1, k_=k_: sc_load(p, k_))))
    u = u0 + S - 1
    for q in range(8):
        ops.append((JB + (q * R) // 8, (lambda u=u, q=q: b_load(u, q))))
    return ops


_eid = [0]
def conv_half(hf, k):
    """Token half hf of tile k: AGPRs -> BF16 -> this wave's 16 KB staging area (whole 128-byte lines per token)."""
    out = []
    for jb in range(8):
        j = 8 * hf + jb
        for i in range(4):
            a = 16 * j + 4 * i
            out += [(f'v_accvgpr_read_b32 v{TA + r}, a{a + r}', None) for r in range(4)]
            out += [('s_nop 1', None), (f'v_cvt_pk_bf16_f32 v{TA + 4}, v{TA}, v{TA + 1}', None),
                    (f'v_cvt_pk_bf16_f32 v{TA + 5}, v{TA + 2}, v{TA + 3}', None)]
            _eid[0] += 1
            out.append((f'ds_write_b64 v{248 + i}, v[{TA + 4}:{TA + 5}] offset:{2048 * jb}', ('E', _eid[0])))
    return out


def store_list(hf, srd):
    """Staged token half hf -> 16 whole-line stores (8 tokens x 128 bytes each) through s[srd:srd+3]; two 16-byte
    read buffers v[236:239] / v[240:243], the next read issued before the previous store's wait."""
    out = []; ids = []
    TB = (236, 240)
    for s_ in range(17):
        if s_ < 16:
            _eid[0] += 1; ids.append(_eid[0])
            out.append((f'ds_read_b128 v[{TB[s_ % 2]}:{TB[s_ % 2] + 3}], v252 offset:{1024 * s_}', ('E', _eid[0])))
        if s_ >= 1:
            q = s_ - 1
            out.append((None, ('W', ids[q])))
            if not DGNOST:
                out.append((f's_mov_b32 s65, {(128 * hf + 8 * q) * 2 * M}\n'
                            f'buffer_store_dwordx4 v[{TB[q % 2]}:{TB[q % 2] + 3}], v253, s[{srd}:{srd + 3}], s65 offen offset:0{NTS}', 'vm'))
    return out


def emit_items(items):
    for x, kind in items:
        if kind == 'vm':
            e(x); vm.issue(('S',))
        elif isinstance(kind, tuple) and kind[0] == 'E':
            e(x); lg.issue(kind)
        elif isinstance(kind, tuple) and kind[0] == 'W':
            e(f's_waitcnt lgkmcnt({min(15, lg.cnt(lambda o, k_=kind[1]: o == ("E", k_)))})')
        else:
            e(x)


jobs = []   # [items, MFMA slots left]: each MFMA slot emits ceil(len(items) / slots) items of the first job
def slot():
    if not jobs:
        return
    it, n = jobs[0]
    c = -(-len(it) // max(n, 1))
    emit_items(it[:c]); del it[:c]; jobs[0][1] -= 1
    if not it:
        jobs.pop(0)


def rotate():
    """Stage base registers of the next loop body: logical stage L <- old logical stage (L + ROT) % S."""
    for L in range(S):
        for h in range(2):
            e(f'v_mov_b32 v{240 + 2 * L + h}, v{VR + 2 * L + h}')
        e(f's_mov_b32 s{92 + L}, s{MB + L}')
    for L in range(S):
        for h in range(2):
            e(f'v_mov_b32 v{VR + 2 * L + h}, v{240 + 2 * ((L + ROT) % S) + h}')
        e(f's_mov_b32 s{MB + L}, s{92 + (L + ROT) % S}')


# ------------------------------------------------------------------ tiles (unrolled, then folded into a loop)
plans = {}
for u0 in range(NTL * KT):
    for blk, f in plan(u0):
        plans.setdefault(POS[(u0 // KT, u0 % KT, blk)], []).append(f)
tstart = []
for p in range(NP_REAL):
    k, t, j = SEQ[p]; u = step(SEQ[p])
    if t == 0 and j == 0:
        tstart.append(len(code))
        e(f'/* tile {k} */')
        assert not jobs
        if k % FT == 0:
            if ROT:
                rotate()
            CUR[0] += FT * KT
        e('s_mov_b64 s[24:25], s[80:81]                 // D of this tile')
        e('s_add_u32 s61, s61, 1')
        for x in tile_bases(61):
            e(x)
        # previous tile's half 1 (tile 0: s[84:87] has num_records 0, its stores are dropped)
        jobs = [[[('s_nop 7', None)] + conv_half(1, k - 1), HA1], [store_list(1, 84), HB1]]
    if (t, j) == (0, 8):
        assert len(jobs) <= 1, 'half-1 conversion did not finish before its accumulators are overwritten'
    if p == FIRST[u]:
        e(f'/* K step {u} (tile {k} K tile {t}) */')
        e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, u=u: (o[0] == "W" and o[1] == u) or (o[0] == "C" and o[1] == u // 2)))})')
    if p + R < len(SEQ):
        u2 = step(SEQ[p + R])
        if FIRST[u2] == p + R:      # first read of step u2: B(u2) in every wave's LDS
            e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, u2=u2: o[0] == "B" and o[1] == u2))})'); e('s_barrier')
    e(f's_waitcnt lgkmcnt({min(15, lg.cnt(lambda o, p=p: o[0] == "T" and o[1] == p))})')
    mine = plans.get(p, [])
    per = -(-len(mine) // 3)
    for i in range(4):
        mfma(p, i)
        if i == 0 and p + R < len(SEQ):
            reads(p + R)
        if i >= 1:
            for f in mine[per * (i - 1):per * i]:
                f()
        slot()
    if (t, j) == (KT - 1, 7):                     # last half-0 MFMA block: half 0 converted and stored under the tail
        assert not jobs, 'previous half-1 stores still pending at the tail'
        jobs = [[[('s_nop 7', None)] + conv_half(0, k), HA0], [store_list(0, 24), HB0]]
    if (t, j) == (KT - 1, 15):                    # last MFMA block of the tile
        assert not jobs, 'half-0 store did not fit in the tail'
        e('s_mov_b64 s[84:85], s[24:25]               // D of this tile for the half-1 store under the next tile'); e('s_mov_b32 s86, -1')
tstart.append(len(code))

# ------------------------------------------------------------------ fold the tiles into a loop
norm = lambda x: re.sub(r'(vmcnt|lgkmcnt)\(\d+\)', r'\1(N)', re.sub(r'/\*.*\*/', '', x).split('//')[0]).strip()
import math
body = lambda k: code[tstart[FT * k]:tstart[FT * k + FT]]
for k in range(1, NTL // FT):
    a_, b_ = body(0), body(k)
    assert len(a_) == len(b_) and all(norm(x) == norm(y) for x, y in zip(a_, b_)), f'loop body {k} differs'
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
if 'ALIGN' in opt:
    e('.p2align 6')
e('label_P16_Tile:')
code.extend(loop)
e(f's_cmp_lt_u32 s61, {NTL}'); e('s_cbranch_scc1 label_P16_Tile')
emit_items([('s_nop 7', None)] + conv_half(1, NTL - 1) + store_list(1, 84))   # last tile's half 1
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
print(dst, dict(S=S, D=D, R=R, NS=NS, NW=NW, GRID=GRID, NTL=NTL, FT=FT, GM=GM, TAILH=TAILH, HEADH=HEADH, QRB=QRB),
      'instructions', sum(1 for c in code if not c.startswith('/*')), 'loop body', len(loop))
