#!/usr/bin/env python3
"""m1152big: hand-written MXFP8 GEMM for M=1152 (hipBLASLt descriptor; PyTorch Y[N,1152] = X[N,K] @ W[1152,K].T),
N % 2048 == 0, K % 256 == 0, spliced into a generated TensileLite kernel's header/metadata (launch_bridge maps the
kernel arguments by name). Derived from round8/big8k emit8.py with the operand roles swapped.

usage: emitm.py TEMPLATE.s DST.s [KEY=VAL ...]

Tile 144 weight rows x 256 tokens (M=1152 = 8 row tiles; 8 x N/256 tiles = 256 per 8192 tokens: one tile per CU at
N=8192, the balanced decomposition), 4 waves, wave w owns tokens 64w..64w+63 and all 144 rows (9 row blocks x 4
token blocks = 36 v_mfma_scale_f32_16x16x128_f8f6f4 per K tile, accumulators a[0:143]).
  - tokens: row-major activations straight to VGPRs (8 buffer_load_dwordx4 per wave per K tile, D K tiles ahead in NW
    register buffers);
  - weights: preshuffled (16,16) weights by LDS-DMA into an S-stage ring (18 KB per stage), copied per K-tile pair (36
    1-KB pieces, 9 per wave), read with ds_read_b128 (linear, conflict free) R row blocks ahead into an NS-slot ring;
    one barrier per K-tile pair;
  - scales: hipBLASLt MX layout straight to VGPRs, per K-tile pair 5 weight-group dwords (32-row groups; odd row tiles
    start mid-group: v_perm_b32 with a per-tile selector realigns the row-block parity) and 2 token-group dwords;
  - workgroup map: XCD x = wg % 8 owns token tiles x*NT/8 .. (all 8 row tiles of them on one XCD), row tile fastest;
  - output: BF16 staged per wave in LDS (64 tokens x 288 bytes, ring space after the last K tile), stored with
    buffer_store_dwordx4 as contiguous 288-byte runs per token.
Every vmcnt / lgkmcnt comes from simulating each wave's VMEM and LDS issue order. One tile per workgroup (NTL=1).
Options: S (stages, even, >= 6), D, NW, R, NS, TPOL/WPOL (token / weight load cache policy), STPOL (stores).
"""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
opt = dict(a.split('=', 1) if '=' in a else (a, '1') for a in sys.argv[3:])
M, N, K = int(opt.get('M', 1152)), int(opt.get('N', 8192)), int(opt.get('K', 5120))
RB = 9                                       # row blocks per tile (144 rows)
assert M == 1152 and N % 2048 == 0 and K % 256 == 0
MT_N, NT_N, KT = M // 144, N // 256, K // 128
S = int(opt.get('S', 6 if opt.get('TOK', 'perm') == 'lds' else 8)); D = int(opt.get('D', 3)); NW = int(opt.get('NW', 4)); R = int(opt.get('R', 3)); NS = int(opt.get('NS', 6))
GRID = int(opt.get('GRID', 256)); NTL = MT_N * NT_N // GRID
assert NTL == 1 and GRID == MT_N * NT_N, 'one tile per workgroup only'
assert S % 2 == 0 and S >= 6 and NW >= D + 1 and NS >= R + 2 and R < RB - 1 and KT % 2 == 0
POL = lambda k, d: {'': '', 'nt': ' nt', 'sc0': ' sc0', 'sc1': ' sc1', 'sc01': ' sc0 sc1', 'ntsc1': ' nt sc1'}[opt.get(k, d)]
TPOL, WPOL, STPOL = POL('TPOL', ''), POL('WPOL', ''), POL('STPOL', '')
TOK = opt.get('TOK', 'perm')   # perm: whole-line token loads + in-register lane exchange; half: direct half-line loads
DG = set(x for x in ('DGNOMF', 'DGNOT', 'DGNOW', 'DGNOST', 'DGNOSC', 'DGWV', 'DGTFL', 'DGNOTX', 'DGNOWR') if x in opt)   # diagnostics (wrong output): no MFMAs / token loads / weight copies / stores / scale loads
STG = RB * 2048                              # bytes per ring stage (18 KB)
QS = S * STG                                 # token transpose scratch (TOK=lds): 8 KB per wave after the weight ring
LDS = QS + (4 * 8192 if TOK == 'lds' else 0)
assert LDS <= 163840 and 4 * 64 * 288 <= LDS, LDS
ATB = 160                                    # TOK=lds: MFMA-layout token buffers a[160 + 32b : +31], b = K tile % 2
# ------------------------------------------------------------------ registers
VTB = 16                                     # token buffers v[16 + 32b : +31], b < NW
VT = VTB + 32 * NW                           # weight read ring v[VT + 8s : +7]
VG = VT + 8 * NS                             # weight-scale dwords (as loaded): pair parity pp -> v[VG + 5pp + g]
VB = VG + 10                                 # token-scale dwords v[VB + 2pp + g]
VL = VB + 4                                  # realigned weight-scale dwords v[VL + 5pp + d]
VR = VL + 10                                 # LDS read bases v[VR + st]
assert VR + S <= (232 if TOK == 'lds' else 256), VR + S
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
SEQ = [(t, i) for t in range(KT) for i in range(RB)]
FIRST = {t: RB * t for t in range(KT)}


def t_load(u, j, h):
    """token block j (16 tokens) half h of K tile u -> v[VTB + 32(u%NW) + 8j + 4h]"""
    b = VTB + 32 * (u % NW) + 8 * j + 4 * h
    if 'DGNOT' in DG:
        return
    if TOK == 'lds':   # rows 8h..8h+7 of the block, lane l: row l>>3, chunk l&7 (8 whole rows per instruction)
        e(f'buffer_load_dwordx4 v[{b}:{b + 3}], v{15 if h else 2}, s[8:11], s{40 + j} offen offset:{128 * (u % 32)}{TPOL}   // T({u}) j{j} rows 8h ({h})')
    elif TOK == 'perm' and 'DGTFL' not in DG:   # rows 8h..8h+7, 8 whole 128-byte rows per instruction (lane fix-up in tfix)
        e(f'buffer_load_dwordx4 v[{b}:{b + 3}], v{15 if h else 2}, s[8:11], s{40 + j} offen offset:{128 * (u % 32)}{TPOL}   // T({u}) j{j} rows 8h ({h})')
    elif 'DGTFL' in DG:   # diagnostic: same token bytes per instruction pair, but every instruction reads 8 whole 128-byte rows
        e(f'buffer_load_dwordx4 v[{b}:{b + 3}], v{15 if h else 2}, s[8:11], s{40 + j} offen offset:{128 * (u % 32)}{TPOL}   // T({u}) j{j} h{h} (full lines)')
    else:
        e(f'buffer_load_dwordx4 v[{b}:{b + 3}], v2, s[8:11], s{40 + j} offen offset:{128 * (u % 32) + 64 * h}{TPOL}   // T({u}) j{j} h{h}')
    vm.issue(('T', u))
    if j == 3 and h == 1 and u % 32 == 31:
        e('s_add_u32 s8, s8, 4096'); e('s_addc_u32 s9, s9, 0')


def tfix(u):
    """in-register lane exchange of token K tile u (TOK=perm): load A (rows 0-7) lane (q,p) holds row p&7 chunk q+4(p>>3),
    load B (rows 8-15) row 8+(p&7) chunk q+4(1-(p>>3)); MFMA layout lane (q,p): h0 = row p chunk q, h1 = row p chunk q+4.
    h0 = p<8 ? A : B (in place), h1 = row_ror:8 (p>=8 ? A : B). 12 VALU per token block."""
    out = []
    for j in range(4):
        a = VTB + 32 * (u % NW) + 8 * j; b = a + 4
        out += [f'v_cndmask_b32_e64 v{4 + d}, v{b + d}, v{a + d}, s[94:95]   // T({u}) j{j} fix' for d in range(4)]
        out += [f'v_cndmask_b32_e64 v{a + d}, v{b + d}, v{a + d}, s[92:93]' for d in range(4)]
        out += [f'v_mov_b32_dpp v{b + d}, v{4 + d} row_ror:8 row_mask:0xf bank_mask:0xf' for d in range(4)]
    return out


def tx_write(u):
    """TOK=lds: raw token rows of K tile u -> wave scratch (row-major 128-byte rows, 16-byte chunks XOR (row>>1)&7)"""
    out = []
    for j in range(4):
        for h in range(2):
            b = VTB + 32 * (u % NW) + 8 * j + 4 * h
            out.append((f'ds_write_b128 v{232 + h}, v[{b}:{b + 3}] offset:{2048 * j}   // T({u}) j{j} h{h} -> scratch', ('X', u)))
    return out


def tx_read(u):
    """TOK=lds: scratch -> MFMA-layout token buffer a[ATB + 32(u%2) + 8j + 4h] (lane (q,p): row p, chunk 4h+q)"""
    out = []
    for j in range(4):
        for h in range(2):
            a = ATB + 32 * (u % 2) + 8 * j + 4 * h
            out.append((f'ds_read_b128 a[{a}:{a + 3}], v{234 + h} offset:{2048 * j}   // T({u}) j{j} h{h} <- scratch', ('B', u)))
    return out


def emit_lds(items):
    if 'DGNOTX' in DG:   # diagnostic: no token transpose LDS ops
        return
    for x, tag in items:
        e(x); lg.issue(tag)


def w_copy(pr, k):
    """piece k of this wave for K-tile pair pr (steps 2pr, 2pr+1)"""
    if 'DGNOW' in DG:
        return
    e(f's_add_u32 m0, s{82 + k}, {((2 * pr) % S) * STG}')
    e('s_nop 0                                    // SALU M0 write -> LDS DMA: 1 wait state')
    if 'DGWV' in DG:   # diagnostic: the same global reads into VGPRs v[4:7] (no LDS write)
        e(f'buffer_load_dwordx4 v[4:7], v3, s[12:15], s{49 + k} offen offset:0{WPOL}   // W(pair {pr}) piece {k} (to VGPRs)')
    else:
        e(f'buffer_load_dwordx4 v3, s[12:15], s{49 + k} offen offset:0{WPOL} lds   // W(pair {pr}) piece {k}')
    vm.issue(('W', pr))
    if k == 8:
        e('s_add_u32 s12, s12, 4096'); e('s_addc_u32 s13, s13, 0')


def sc_load(pr, k):
    pp = pr % 2
    if 'DGNOSC' in DG and pr > 0:
        return
    if k < 5:
        e(f'buffer_load_dword v{VG + 5 * pp + k}, v14, s[16:19], s{44 + k} offen offset:0   // SA pair {pr} g{k}')
    else:
        e(f'buffer_load_dword v{VB + 2 * pp + k - 5}, v14, s[20:23], s{44 + k - 5} offen offset:0   // SB pair {pr} g{k - 5}')
    vm.issue(('C', pr))
    if k == 6:
        e('s_add_u32 s16, s16, 256'); e('s_addc_u32 s17, s17, 0')
        e('s_add_u32 s20, s20, 256'); e('s_addc_u32 s21, s21, 0')


def reads(p):
    t, i = SEQ[p]; st = t % S; sl = VT + 8 * (p % NS)
    if 'DGNOWR' in DG:   # diagnostic: no weight LDS reads
        return
    for h in range(2):
        e(f'ds_read_b128 v[{sl + 4 * h}:{sl + 4 * h + 3}], v{VR + st} offset:{2048 * i + 1024 * h}   // A({t},{i}) h{h}')
        lg.issue(('A', p))


def mfma(p, j):
    t, i = SEQ[p]; pp = (t // 2) % 2
    a = 16 * i + 4 * j; sl = VT + 8 * (p % NS); tb = VTB + 32 * (t % NW) + 8 * j
    c = '0' if t == 0 else f'a[{a}:{a + 3}]'
    bop = f'a[{ATB + 32 * (t % 2) + 8 * j}:{ATB + 32 * (t % 2) + 8 * j + 7}]' if TOK == 'lds' else f'v[{tb}:{tb + 7}]'
    if 'DGNOMF' in DG:
        return
    e(f'v_mfma_scale_f32_16x16x128_f8f6f4 a[{a}:{a + 3}], v[{sl}:{sl + 7}], {bop}, {c}, '
      f'v{VL + 5 * pp + (i >> 1)}, v{VB + 2 * pp + (j >> 1)} op_sel:[{i & 1},{j & 1}] op_sel_hi:[{t & 1},{t & 1}] cbsz:0 blgp:0')


def perms(pr):
    pp = pr % 2
    for d in range(5):
        e(f'v_perm_b32 v{VL + 5 * pp + d}, v{VG + 5 * pp + min(d + 1, 4)}, v{VG + 5 * pp + d}, s67   // scale realign pair {pr}')


# ------------------------------------------------------------------ prologue
e('s_load_dwordx8 s[28:35], s[0:1], 32               // A, MXSA, B, MXSB')
e('s_load_dwordx2 s[36:37], s[0:1], 144              // D')
e('v_readfirstlane_b32 s5, v0')
e('s_lshr_b32 s5, s5, 6                               // wave w')
e('v_and_b32 v1, 63, v0                               // l')
e('v_lshrrev_b32 v20, 4, v1'); e('v_and_b32 v21, 15, v1')
e(f's_mov_b32 s39, {K}'); e('v_mul_u32_u24 v2, s39, v21'); e('v_lshl_add_u32 v2, v20, 4, v2   // token lane: K(l&15) + 16(l>>4)')
e('v_lshlrev_b32 v3, 4, v1                            // copy lane: 16l')
if TOK == 'perm' and 'DGTFL' not in DG:
    # A: lane (q,p): row p&7, chunk q + 4(p>>3); B: row 8 + (p&7), chunk q + 4 - 4(p>>3)
    e('v_and_b32 v22, 7, v21'); e('v_lshrrev_b32 v23, 3, v21'); e('v_lshlrev_b32 v23, 2, v23'); e('v_add_u32 v24, v20, v23')
    e('v_mul_u32_u24 v2, s39, v22'); e('v_lshl_add_u32 v2, v24, 4, v2')
    e('v_add_u32 v22, 8, v22'); e('v_sub_u32 v24, 4, v23'); e('v_add_u32 v24, v20, v24'); e('v_mul_u32_u24 v15, s39, v22'); e('v_lshl_add_u32 v15, v24, 4, v15')
    e('s_mov_b32 s92, 0x00ff00ff'); e('s_mov_b32 s93, 0x00ff00ff'); e('s_mov_b32 s94, 0xff00ff00'); e('s_mov_b32 s95, 0xff00ff00')
if TOK == 'lds':
    e('v_lshrrev_b32 v22, 3, v1'); e('v_and_b32 v23, 7, v1'); e('v_mul_u32_u24 v2, s39, v22'); e('v_lshl_add_u32 v2, v23, 4, v2')
    e(f'v_add_u32 v15, {8 * K}, v2')
    # scratch write: wave base + 128 r + 16 (c ^ ((r>>1)&7)), r = (l>>3) + 8h; read: 128 p + 16 ((4h+q) ^ ((p>>1)&7))
    e(f's_mul_i32 s64, s5, 8192'); e(f's_add_u32 s64, s64, {QS}')
    for h in range(2):
        e(f'v_add_u32 v24, {8 * h}, v22'); e('v_lshrrev_b32 v24, 1, v24'); e('v_and_b32 v24, 7, v24'); e('v_xor_b32 v24, v24, v23')
        e(f'v_lshlrev_b32 v25, 7, v22'); e(f'v_add_u32 v25, {1024 * h}, v25'); e(f'v_lshl_add_u32 v{232 + h}, v24, 4, v25'); e(f'v_add_u32 v{232 + h}, s64, v{232 + h}')
        e('v_lshrrev_b32 v24, 1, v21'); e('v_and_b32 v24, 7, v24'); e(f'v_add_u32 v25, {4 * h}, v20'); e('v_xor_b32 v24, v24, v25')
        e('v_lshlrev_b32 v25, 7, v21'); e(f'v_lshl_add_u32 v{234 + h}, v24, 4, v25'); e(f'v_add_u32 v{234 + h}, s64, v{234 + h}')
if 'DGTFL' in DG:
    e('v_lshrrev_b32 v22, 3, v1'); e('v_and_b32 v23, 7, v1'); e('v_mul_u32_u24 v2, s39, v22'); e('v_lshl_add_u32 v2, v23, 4, v2')
    e(f'v_add_u32 v15, {8 * K}, v2')
e('v_lshlrev_b32 v14, 2, v1                           // scale lane: 4l')
for st in range(S):
    e(f'v_add_u32 v{VR + st}, {st * STG}, v3')
for j in range(4):
    e(f's_mov_b32 s{40 + j}, {16 * j * K}')
for g in range(5):
    e(f's_mov_b32 s{44 + g}, {g * K}')
# copy pieces: P = 9w + k (k < 9) of the 36 pieces of a K-tile pair; tt = P >= 18, P' = P - 18 tt = 2i + h;
# global offset (from the pair's base) i*16K + 2048 tt + 1024 h, LDS offset tt*STG + 1024 P'
e('s_mul_i32 s62, s5, 9')
for k in range(9):
    e(f's_add_u32 s63, s62, {k}'); e('s_cmp_ge_u32 s63, 18'); e('s_cselect_b32 s64, 1, 0')
    e('s_mul_i32 s65, s64, 18'); e("s_sub_u32 s63, s63, s65                  // P'")
    e(f's_mul_i32 s65, s64, {STG}'); e('s_lshl_b32 s66, s63, 10'); e(f's_add_u32 s{82 + k}, s65, s66   // LDS offset piece {k}')
    e('s_lshr_b32 s65, s63, 1'); e(f's_mul_i32 s65, s65, {16 * K}'); e('s_and_b32 s66, s63, 1'); e('s_lshl_b32 s66, s66, 10')
    e('s_add_u32 s65, s65, s66'); e('s_lshl_b32 s66, s64, 11'); e(f's_add_u32 s{49 + k}, s65, s66   // global offset piece {k}')
# tile of this workgroup: XCD x = wg % 8, r = wg / 8; row tile i = r % 8, token tile n = x * NT_N/8 + r / 8
MAP = opt.get('MAP', 'tok')
if MAP == 'tok':
    e('s_and_b32 s64, s2, 7'); e('s_lshr_b32 s65, s2, 3'); e('s_and_b32 s62, s65, 7                  // i')
    e('s_lshr_b32 s65, s65, 3'); e(f's_mul_i32 s64, s64, {NT_N // 8}'); e('s_add_u32 s63, s64, s65              // n')
elif MAP == 'row':   # XCD x owns row tile x and all token tiles (diagnostic: weights XCD-local, tokens read by every XCD)
    e('s_and_b32 s62, s2, 7                  // i'); e('s_lshr_b32 s63, s2, 3              // n')
e('s_and_b32 s64, s62, 1'); e('s_cmp_eq_u32 s64, 0'); e('s_mov_b32 s64, 0x06030401'); e('s_cselect_b32 s67, 0x03020100, s64   // scale selector')
e('s_waitcnt lgkmcnt(0)')


def add64(dst, lo, terms):
    out = []
    for k_, x in enumerate(terms):
        out.append(x if k_ == 0 else x.replace('s64', 's65', 1))
        if k_:
            out.append('s_add_u32 s64, s64, s65')
    return out + [f's_add_u32 s{dst}, s{lo}, s64', f's_addc_u32 s{dst + 1}, s{lo + 1}, 0']


for x in add64(8, 32, [f's_mul_i32 s64, s63, {256 * K}', f's_mul_i32 s64, s5, {64 * K}']):   # tokens
    e(x)
for x in add64(12, 28, [f's_mul_i32 s64, s62, {144 * K}']):                                  # weights (preshuffled)
    e(x)
for x in ['s_mul_i32 s64, s62, 9', 's_lshr_b32 s64, s64, 1', f's_mul_i32 s64, s64, {K}', 's_add_u32 s16, s30, s64', 's_addc_u32 s17, s31, 0']:   # weight scales: group floor(9i/2)
    e(x)
for x in add64(20, 34, [f's_mul_i32 s64, s63, {8 * K}', f's_mul_i32 s64, s5, {2 * K}']):     # token scales
    e(x)
for x in add64(24, 36, [f's_mul_i32 s64, s63, {256 * 2 * M}', f's_mul_i32 s64, s5, {64 * 2 * M}', 's_mul_i32 s64, s62, 288']):   # D
    e(x)
for b in (8, 12, 16, 20, 24):
    e(f's_mov_b32 s{b + 3}, 0x20000'); e(f's_mov_b32 s{b + 2}, -1')
for k_ in range(7):
    sc_load(0, k_)
for u in range(D):
    for j in range(4):
        for h in range(2):
            t_load(u, j, h)
for pr in range(S // 2 - 1):
    for k_ in range(9):
        w_copy(pr, k_)
if TOK == 'lds':
    e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o: o == ("T", 0)))})')
    emit_lds(tx_write(0) + tx_read(0))
if TOK == 'perm':
    e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o: o == ("T", 0)))})')
    for x in tfix(0):
        e(x)
e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o: o == ("W", 0)))})'); e('s_barrier')
for b in range(R):
    reads(b)


# ------------------------------------------------------------------ load plan (by step)
def plan(u0):
    """(block, op): tokens of step u0+D over blocks 0..7; scales of pair u0/2+1 (u0 even) blocks 1..7;
    weight copies of pair (u0+1)/2 + S/2 - 2 after the barrier of step u0+1 (u0 odd), blocks RB-R..RB-1."""
    ops = []
    u = u0 + D
    if u < KT:
        for j in range(4):
            for h in range(2):
                ops.append((2 * j + h, (lambda u=u, j=j, h=h: t_load(u, j, h))))
    if u0 % 2 == 0 and u0 // 2 + 1 < KT // 2:
        for k_ in range(7):
            ops.append((1 + k_, (lambda p=u0 // 2 + 1, k_=k_: sc_load(p, k_))))
    if u0 % 2 == 1:
        pr = (u0 + 1) // 2 + S // 2 - 2
        if pr < KT // 2:
            for k_ in range(9):
                ops.append((RB - R + (k_ * R) // 9, (lambda pr=pr, k_=k_: w_copy(pr, k_))))
    return ops


plans = {}
for u0 in range(KT):
    for blk, f in plan(u0):
        plans.setdefault(RB * u0 + blk, []).append(f)
NP = len(SEQ)
TFB = int(opt.get('TFB', 1)); TRD = int(opt.get('TRD', 2)); tpend = []; tpl = []
for p in range(NP):
    t, i = SEQ[p]
    if p == FIRST[t]:
        e(f'/* K tile {t} */')
        e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, t=t: (o[0] == "T" and o[1] == t) or (o[0] == "C" and o[1] == t // 2)))})')
        if t % 2 == 0:
            perms(t // 2)
    if p + R < NP:
        t2, i2 = SEQ[p + R]
        if i2 == 0 and t2 % 2 == 0:       # first read of an even step: pair t2/2 in every wave's LDS
            e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, t2=t2: o[0] == "W" and o[1] == t2 // 2))})'); e('s_barrier')
    if TOK == 'lds' and i == TFB and t + 1 < KT:
        e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, t=t: o[0] == "T" and o[1] == t + 1))})')
        tpl = tx_write(t + 1)
    if TOK == 'lds' and i == TFB + TRD and t + 1 < KT:
        tpl += tx_read(t + 1)
    if TOK == 'lds' and p == FIRST[t] and t > 0:
        e(f's_waitcnt lgkmcnt({min(15, lg.cnt(lambda o, t=t: o[0] == "B" and o[1] == t))})')
    if TOK == 'perm' and i == TFB and t + 1 < KT:   # token K tile t+1: wait for its loads, lane fix-up spread over the rest of step t
        e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, t=t: o[0] == "T" and o[1] == t + 1))})')
        tpend = tfix(t + 1)
    e(f's_waitcnt lgkmcnt({min(15, lg.cnt(lambda o, p=p: o[0] == "A" and o[1] == p))})')
    mine = plans.get(p, [])
    per = -(-len(mine) // 3)
    for j in range(4):
        mfma(p, j)
        if j == 0 and p + R < NP:
            reads(p + R)
        if j >= 1:
            for f in mine[per * (j - 1):per * j]:
                f()
        if tpl and j < 3:
            emit_lds(tpl[:3]); del tpl[:3]
        if tpend:
            nfx = -(-len(tpend) // (4 * (RB - i)))
            for x in tpend[:nfx]:
                e(x)
            del tpend[:nfx]
    assert not ((tpend or tpl) and i == RB - 1)

# ------------------------------------------------------------------ epilogue: stage BF16 per wave in LDS, store 288-byte runs
TA = 4
e('s_waitcnt vmcnt(0)'); e('s_barrier                                  // ring free')
# staging write address: wave base 18432 w + 288 (l&15) + 8 (l>>4)
e('v_lshrrev_b32 v20, 4, v1'); e('v_and_b32 v21, 15, v1')
e('s_mul_i32 s64, s5, 18432'); e('v_mov_b32 v12, 288'); e('v_mul_u32_u24 v12, v12, v21'); e('v_lshl_add_u32 v12, v20, 3, v12'); e('v_add_u32 v12, s64, v12')
e('v_add_u32 v13, s64, v3                              // staging read: wave base + 16 l')
e('s_nop 7'); e('s_nop 7')
for i in range(RB):
    for j in range(4):
        a = 16 * i + 4 * j
        for r in range(4):
            e(f'v_accvgpr_read_b32 v{TA + r}, a{a + r}')
        e(f'v_cvt_pk_bf16_f32 v{TA + 4}, v{TA}, v{TA + 1}'); e(f'v_cvt_pk_bf16_f32 v{TA + 5}, v{TA + 2}, v{TA + 3}')
        e(f'ds_write_b64 v12, v[{TA + 4}:{TA + 5}] offset:{4608 * j + 32 * i}')
e('s_waitcnt lgkmcnt(0)')
# chunk c = 64 s + l of the wave's 64 x 18 chunks: token t = c / 18, piece q = c % 18; c = 18 * 3s + (10 s + l)
# -> token 3s + t', t' = (10 s + l) / 18 = ((10 s + l) * 3641) >> 16, global offset 6Ms + 16 (10 s + l) + t' (2M - 288)
for x in range(234):
    assert (x * 3641) >> 16 == x // 18
QV = VTB                                       # data / address temporaries (token buffers are free now)
for s0 in range(0, 18, 6):
    for s in range(s0, s0 + 6):
        e(f'ds_read_b128 v[{QV + 4 * (s - s0)}:{QV + 4 * (s - s0) + 3}], v13 offset:{1024 * s}')
    for s in range(s0, s0 + 6):
        o = QV + 24 + 2 * (s - s0)
        e(f'v_add_u32 v{o}, {10 * s}, v1'); e(f'v_mul_u32_u24 v{o + 1}, 3641, v{o}'); e(f'v_lshrrev_b32 v{o + 1}, 16, v{o + 1}')
        e(f'v_lshlrev_b32 v{o}, 4, v{o}'); e(f's_mov_b32 s65, {2 * M - 288}'); e(f'v_mad_u32_u24 v{o}, v{o + 1}, s65, v{o}')
    e('s_waitcnt lgkmcnt(0)')
    for s in range(s0, s0 + 6):
        o = QV + 24 + 2 * (s - s0)
        e(f's_mov_b32 s65, {6 * M * s}')
        if 'DGNOST' not in DG:
            e(f'buffer_store_dwordx4 v[{QV + 4 * (s - s0)}:{QV + 4 * (s - s0) + 3}], v{o}, s[24:27], s65 offen offset:0{STPOL}')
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
print(dst, dict(M=M, N=N, K=K, S=S, D=D, NW=NW, R=R, NS=NS, GRID=GRID), 'instructions', sum(1 for c in code if not c.startswith('/*')))
