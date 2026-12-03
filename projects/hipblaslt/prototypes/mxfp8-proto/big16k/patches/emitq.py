#!/usr/bin/env python3
"""big16k persistent kernel (emitq: emitp with the output store spread over MFMA slots, 3-stage ring + 16 KB staging per wave, peeled last tile): M=5120 N=16384 K=2048 (hipBLASLt descriptor dims), hand-written MXFP8 GEMM spliced into a
generated TensileLite kernel's header/metadata (launch_bridge maps the kernel arguments by name). From emit16.py.

usage: emitp.py TEMPLATE.s DST.s [KEY=VAL ...]

PyTorch Y[16384,5120] = X[16384,2048] @ W[5120,2048].T; A = weights (M=5120, preshuffled shuffle_weight(16,16)),
B = tokens (N=16384, row-major), BF16 D[m + 5120 n]. Tile MT256x256 (256 weight rows x 256 tokens), 4 waves, wave w owns
weight rows 64w..64w+63 and all 256 tokens (as emit16.py). GRID workgroups each run NTL = 1280 / GRID tiles in a loop:
tile k of workgroup wg is the logical workgroup G = k * GRID + wg of emit16.py's mapping (XCD-contiguous, groups of GM
token tiles x 20 weight tiles). The K stream is continuous across tiles: the next tile's first weight K tiles, token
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
M, N, K = 5120, 16384, 2048
MT_N, NT_N, KT = M // 256, N // 256, K // 128
S = int(opt.get('S', 3)); D = int(opt.get('D', 2)); R = int(opt.get('R', 3)); NS = int(opt.get('NS', 8))
NW = int(opt.get('NW', 4)); JB = 16 - R
GRID = int(opt.get('GRID', 256)); NTL = MT_N * NT_N // GRID; assert NTL * GRID == MT_N * NT_N and GRID % 8 == 0
GM = int(opt.get('GM', 8)); assert GM & (GM - 1) == 0 and NT_N % GM == 0
TAILH = int(opt.get('TAILH', 2))
HOVL = int(opt.get('HOVL', 0))   # half-1 store interleaved with the next tile's first HOVL blocks (they write half-0 accumulators)
assert HOVL in (0, 8) and (not HOVL or TAILH)
QRB = int(opt.get('QRB', 16384)); NBR = QRB // 2048           # staging bytes per wave per round, token blocks per round
WPOL = {'': '', 'nt': ' nt'}[opt.get('WPOL', 'nt')]
NTS = ' nt' if opt.get('STNT', '1') == '1' else ''
assert NW >= D + 1 and NS >= R + 2 and NW <= 4 and S >= 3 and NS * 8 <= 64 and TAILH <= min(S - 1, NW - 1)
# ------------------------------------------------------------------ registers
VW = 16                                     # weight buffers v[16 + 32b : +31]
VT = 144                                    # token ring v[144 + 8s : +7]
VS = 208                                    # scale buffers: pair p -> v[208 + 10(p%2)]
VR = 228                                    # LDS read bases v[VR + 2st + h]
TA = 6                                      # epilogue: acc-read / cvt temporaries v6..v11
TQ0, KQ0 = 236, 1                           # half-0 store (during the tail): ds_read buffer v[236:239]
TQ1, KQ1 = 80, 8                            # half-1 store (after the tile): weight buffers 2-3 are free, v[80:111]
assert VT + 8 * NS <= VS and VR + 2 * S <= 240 and 256 % NS == 0
SW_OFF, SQ_OFF, SG_OFF = 40, 44, 52
# half-1 store buffer v[80:111] = weight buffers 2-3: free only if the tile's last two K steps use buffers 2-3 and the
# next tile's first two prefetched K steps land in buffers 0-1 (KT % 4 == 0 with NW = 4)
assert NW == 4 and KT % 4 == 0 and TQ1 == VW + 64 and TQ1 + 4 * KQ1 <= VW + 128
QB = S * 32768                              # staging area (outside the token ring)
LDS = QB + 4 * QRB
assert LDS <= 163840, LDS


LASTQ = opt.get('LASTQ', '0') == '1'   # last tile: tail steps per token quarter, quarters 0-2 stored under later MFMAs


def tile_seq(k):
    q = [(k, t, j) for t in range(KT - TAILH) for j in range(16)]
    if LASTQ and k == NTL - 1:
        return q + [(k, t, j) for qt in range(4) for t in range(KT - TAILH, KT) for j in range(4 * qt, 4 * qt + 4)]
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
# S not dividing KT (S = 3): stage of step u is addressed through rotated registers so every loop body is identical.
# Logical stage x = (u - KT * kb) % S in code segment kb (prologue kb = -1, loop body / tail k = kb); registers
# SB[x] = s89 + x (LDS-DMA M0 base) and v[VR + 2x + h] (ds_read base) hold physical stage (x + KT * kb) % S; they are
# rotated at the start of every body.
ROT = KT % S != 0; CUR = [-1]; SB0 = 89
slot = lambda u: (u - KT * CUR[0]) % S if ROT else u % S


class Sim:
    def __init__(self):
        self.seq = []
    def issue(self, tag):
        self.seq.append(tag)
    def cnt(self, need):
        last = max((k for k, o in enumerate(self.seq) if need(o)), default=-1)
        assert last >= 0, 'waiting for an op that was never issued'
        return len(self.seq) - 1 - last


vm, lg = Sim(), Sim()


def w_load(u, i, h):
    if u % KT == 0 and i == 0 and h == 0:
        e('s_mov_b64 s[8:9], s[70:71]               // weights: next tile'); e('s_mov_b32 s10, s73')
    b = VW + 32 * (u % NW) + 8 * i + 4 * h
    e(f'buffer_load_dwordx4 v[{b}:{b + 3}], v2, s[8:11], s{SW_OFF + i} offen offset:{2048 * (u % 2) + 1024 * h}{WPOL}   // W({u}) i{i} h{h}')
    vm.issue(('W', u))
    if i == 3 and h == 1 and u % 2 == 1:
        e('s_add_u32 s8, s8, 4096'); e('s_addc_u32 s9, s9, 0')


def b_load(u, q):
    if u % KT == 0 and q == 0:
        e('s_mov_b64 s[12:13], s[74:75]             // tokens: next tile'); e('s_mov_b32 s14, s73')
    if not IOFF or q % 4 == 0:
        o = 4096 * (q // 4) if IOFF else 1024 * q
        e(f's_add_u32 m0, s{SB0 + slot(u)}, {o}' if ROT else f's_add_u32 m0, s60, {(u % S) * 32768 + o}')
        e('s_nop 0                                         // M0 write -> LDS-DMA hazard (1 wait state)')
    io = 1024 * (q % 4) if IOFF else 0   # IOFF: the instruction offset adds to both the LDS and the global address
    e(f'buffer_load_dwordx4 v{3 + (q & 1)}, s[12:15], s{SQ_OFF + q} offen offset:{io} lds   // B({u}) q{q}')
    vm.issue(('B', u))
    if q == 7:
        e('s_add_u32 s12, s12, 128'); e('s_addc_u32 s13, s13, 0')


def sc_load(p, k):
    if 'DGNOSB' in opt and k >= 2 and p > 0:   # diagnostic (wrong output): token scales of pair 0 reused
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
    k, t, j = SEQ[p]; st = slot(step(SEQ[p])); sl = VT + 8 * (p % NS)
    for h in range(2):
        e(f'ds_read_b128 v[{sl + 4 * h}:{sl + 4 * h + 3}], v{VR + 2 * st + h} offset:{2048 * j}   // T({k},{t},{j}) h{h}')
        lg.issue(('T', p))


def mfma(p, i):
    k, t, j = SEQ[p]; u = step(SEQ[p])
    a = 16 * j + 4 * i; w = VW + 32 * (u % NW) + 8 * i; sl = VT + 8 * (p % NS); sc = VS + 10 * ((u // 2) % 2)
    c = '0' if t == 0 else f'a[{a}:{a + 3}]'
    e(f'v_mfma_scale_f32_16x16x128_f8f6f4 a[{a}:{a + 3}], v[{w}:{w + 7}], v[{sl}:{sl + 7}], {c}, '
      f'v{sc + (i >> 1)}, v{sc + 2 + (j >> 1)} op_sel:[{i & 1},{j & 1}] op_sel_hi:[{u & 1},{u & 1}] cbsz:0 blgp:0')


def tile_bases(cnt):
    """SRD bases of logical workgroup G = s[cnt] * GRID + wg into s70..s81; s73 = num_records (0 past the last tile)."""
    GS = GM * MT_N; MAG = -(-(1 << 32) // GS); lg2 = GM.bit_length() - 1
    out = [f's_mul_i32 s64, s{cnt}, {GRID}', 's_add_u32 s64, s64, s2                 // G',
           's_and_b32 s65, s64, 7', 's_lshr_b32 s64, s64, 3', f's_mul_i32 s65, s65, {MT_N * NT_N // 8}', 's_add_u32 s64, s64, s65   // g',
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
    e(f'v_add_u32 v28, {4 * h}, v20'); e('v_xor_b32 v28, v28, v26'); e(f'v_lshl_add_u32 v{12 + h}, v28, 4, v27')
for st in range(S):
    ph = (st - KT) % S if ROT else st
    for h in range(2):
        e(f'v_add_u32 v{VR + 2 * st + h}, {ph * 32768}, v{12 + h}')
for i in range(4):
    e(f's_mov_b32 s{SW_OFF + i}, {i * 16 * K}')
IOFF = opt.get('IOFF', '0') == '1'   # one M0 write per 4 token copies (LDS-DMA instruction offset)
for q in range(8):
    e(f's_mov_b32 s{SQ_OFF + q}, {q * 8 * K - (1024 * (q % 4) if IOFF else 0)}')
for g in range(8):
    e(f's_mov_b32 s{SG_OFF + g}, {g * K}')
e('s_lshl_b32 s60, s5, 13                             // DTL LDS wave base 8192w')
if ROT:
    for st in range(S):
        e(f's_add_u32 s{SB0 + st}, s60, {((st - KT) % S) * 32768}')
# epilogue address registers: write v248..v251, read v252, global v253 (temporaries v240..v247)
for x in ['v_lshrrev_b32 v240, 4, v1', 'v_and_b32 v241, 15, v1', f's_lshl_b32 s64, s5, {QRB.bit_length() - 1}', f's_add_u32 s64, s64, {QB}',
          'v_lshlrev_b32 v242, 7, v241', 'v_add_u32 v242, s64, v242', 'v_and_b32 v243, 7, v241',
          'v_lshrrev_b32 v244, 1, v240', 'v_and_b32 v245, 1, v240', 'v_lshlrev_b32 v245, 3, v245'] + \
        sum([[f'v_add_u32 v246, {2 * i}, v244', 'v_xor_b32 v246, v246, v243',
              f'v_lshl_add_u32 v{248 + i}, v246, 4, v242', f'v_add_u32 v{248 + i}, v{248 + i}, v245'] for i in range(4)], []) + \
        ['v_lshrrev_b32 v246, 3, v1', 'v_and_b32 v247, 7, v1', 'v_xor_b32 v247, v247, v246',
         'v_lshlrev_b32 v252, 7, v246', 'v_lshl_add_u32 v252, v247, 4, v252', 'v_add_u32 v252, s64, v252',
         'v_and_b32 v247, 7, v1', 'v_lshlrev_b32 v247, 4, v247', f's_mov_b32 s39, {2 * M}', 'v_mad_u32_u24 v253, v246, s39, v247']:
    e(x)
e('s_waitcnt lgkmcnt(0)')
e('s_mov_b32 s61, 0                                  // tile counter k')
for x in tile_bases(61):
    e(x)
for b in (8, 12, 16, 20, 24, 84):
    e(f's_mov_b32 s{b + 3}, 0x20000'); e(f's_mov_b32 s{b + 2}, -1')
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
    LIM = NTL * KT   # emitq: no loads for steps past the last tile (only the peeled last tile would issue them)
    for i in range(4 if u < LIM else 0):
        for h in range(2):
            ops.append((2 * i + h, (lambda u=u, i=i, h=h: w_load(u, i, h))))
    if u0 % 2 == 0 and 2 * (u0 // 2 + 1) < LIM:
        for k_ in range(10):
            ops.append((8 + k_ // 2, (lambda p=u0 // 2 + 1, k_=k_: sc_load(p, k_))))
    u = u0 + S - 1
    for q in range(8 if u < LIM else 0):
        ops.append((JB + (q * R) // 8, (lambda u=u, q=q: b_load(u, q))))
    return ops


def store_half(hf, srd='s[24:27]', tq=None):
    """BF16 whole-line store of token half hf: list of (instruction, kind), kind 'vm' (store) / 'lg' (LDS op)."""
    TQ, KQ = tq or ((TQ0, KQ0) if hf == 0 and TAILH else (TQ1, KQ1))
    out = []
    for rnd in range(8 // NBR):
        for jb in range(NBR):
            j = 8 * hf + NBR * rnd + jb
            for i in range(4):
                a = 16 * j + 4 * i
                out += [(f'v_accvgpr_read_b32 v{TA + r}, a{a + r}', None) for r in range(4)]
                out += [('s_nop 1', None), (f'v_cvt_pk_bf16_f32 v{TA + 4}, v{TA}, v{TA + 1}', None),
                        (f'v_cvt_pk_bf16_f32 v{TA + 5}, v{TA + 2}, v{TA + 3}', None),
                        (f'ds_write_b64 v{248 + i}, v[{TA + 4}:{TA + 5}] offset:{2048 * jb}', 'lg')]
        out.append(('s_waitcnt lgkmcnt(0)', None))
        for s_ in range(2 * NBR):
            k_ = s_ % KQ
            out.append((f'ds_read_b128 v[{TQ + 4 * k_}:{TQ + 4 * k_ + 3}], v252 offset:{1024 * s_}', 'lg'))
            if k_ == KQ - 1:
                out.append(('s_waitcnt lgkmcnt(0)', None))
                for k2 in range(KQ):
                    ss = s_ - KQ + 1 + k2
                    out += [(f's_mov_b32 s65, {(128 * hf + 16 * NBR * rnd + 8 * ss) * 2 * M}', None),
                            (f'buffer_store_dwordx4 v[{TQ + 4 * k2}:{TQ + 4 * k2 + 3}], v253, {srd}, s65 offen offset:0{NTS}', 'vm')]
    return out


def emit_pending(items):
    for x, kind in items:
        e(x)
        if kind == 'vm':
            vm.issue(('S',))
        elif kind == 'lg':
            lg.issue(('E',))


# ------------------------------------------------------------------ store work spread over MFMA slots (emitq)
# Store of token half hf in one staging round (QRB = 16 KB per wave): A units (accumulators -> BF16 -> LDS staging,
# one per (block, i)) spread over NA MFMA slots, then B units (ds_read of 1 KB, wait, whole-line store) spread over
# NB slots; the store of a B unit is issued one slot after its ds_read.
from collections import defaultdict
assert NBR == 8, 'emitq: one staging round per half (QRB=16384, S<=3)'
HA0 = int(opt.get('HA0', 32)); HB0 = int(opt.get('HB0', 28)); HA1 = int(opt.get('HA1', 32)); HB1 = int(opt.get('HB1', 96))
BS = int(opt.get('BS', 8))                  # loop body starts at K tile BS of a tile
assert TAILH == 2 and HA0 + HB0 + 2 <= 64 and HA1 <= 32 and HA1 + HB1 + 2 <= BS * 64
sched = defaultdict(list)


def schedule(hf, srd, s0, na, nb, blocks=range(8)):
    units_a = []
    for jb in blocks:
        j = 8 * hf + jb
        for i in range(4):
            a = 16 * j + 4 * i
            units_a.append([(f'v_accvgpr_read_b32 v{TA + r}, a{a + r}', None) for r in range(4)] +
                           [('s_nop 1', None), (f'v_cvt_pk_bf16_f32 v{TA + 4}, v{TA}, v{TA + 1}', None),
                            (f'v_cvt_pk_bf16_f32 v{TA + 5}, v{TA + 2}, v{TA + 3}', None),
                            (f'ds_write_b64 v{248 + i}, v[{TA + 4}:{TA + 5}] offset:{2048 * jb}', 'lg')])
    units_a[0] = [('s_nop 7', None)] + units_a[0]
    for u_, it in enumerate(units_a):
        sched[s0 + (u_ * na) // len(units_a)] += it
    chunks = list(range(2 * blocks[0], 2 * blocks[-1] + 2))
    for c_, s_ in enumerate(chunks):
        x = s0 + na + (c_ * nb) // len(chunks)
        sched[x] += ([('s_waitcnt lgkmcnt(0)', None)] if c_ == 0 else []) + \
            [(f'ds_read_b128 v[{TQ0}:{TQ0 + 3}], v252 offset:{1024 * s_}', 'lg')]
        sched[x if nb == 0 else x + 1] += [('s_waitcnt lgkmcnt(0)', None), (f's_mov_b32 s65, {(128 * hf + 8 * s_) * 2 * M}', None),
                         (f'buffer_store_dwordx4 v[{TQ0}:{TQ0 + 3}], v253, {srd}, s65 offen offset:0{NTS}', 'vm')]
    return s0 + na + nb + 2


plans = {}
for u0 in range(NTL * KT):
    for blk, f in plan(u0):
        plans.setdefault(POS[(u0 // KT, u0 % KT, blk)], []).append(f)
tstart = []; gs = 0
for p in range(NP_REAL):
    k, t, j = SEQ[p]; u = step(SEQ[p]); last_tile = k == NTL - 1
    if (t, j) == (BS, 0):
        tstart.append(len(code))
        CUR[0] = k
        if ROT:   # new[x] = old[(x + KT) % S]: one cycle (gcd(KT, S) = 1), one temporary
            assert __import__('math').gcd(KT, S) == 1
            cyc = [0]
            while len(cyc) < S:
                cyc.append((cyc[-1] + KT) % S)
            e(f's_mov_b32 s92, s{SB0}')
            for a_, b_ in zip(cyc, cyc[1:]):
                e(f's_mov_b32 s{SB0 + a_}, s{SB0 + b_}')
            e(f's_mov_b32 s{SB0 + cyc[-1]}, s92')
            for h in range(2):
                e(f'v_mov_b32 v5, v{VR + h}')
                for a_, b_ in zip(cyc, cyc[1:]):
                    e(f'v_mov_b32 v{VR + 2 * a_ + h}, v{VR + 2 * b_ + h}')
                e(f'v_mov_b32 v{VR + 2 * cyc[-1] + h}, v5')
    if t == 0 and j == 0:
        e(f'/* tile {k} */')
        e('s_mov_b64 s[24:25], s[80:81]                 // D of this tile')
        e('s_add_u32 s61, s61, 1')
        for x in tile_bases(61):
            e(x)
    if p == FIRST[u]:
        e(f'/* K step {u} (tile {k} K tile {t}) */')
        e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, u=u: (o[0] == "W" and o[1] == u) or (o[0] == "C" and o[1] == u // 2)))})')
    rd = p + R < NP_REAL
    if rd:
        u2 = step(SEQ[p + R])
        if FIRST[u2] == p + R:
            e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o, u2=u2: o[0] == "B" and o[1] == u2))})'); e('s_barrier')
    e(f's_waitcnt lgkmcnt({min(15, lg.cnt(lambda o, p=p: o[0] == "T" and o[1] == p))})')
    mine = plans.get(p, [])
    per = -(-len(mine) // 3)
    for i in range(4):
        mfma(p, i)
        if i == 0 and rd:
            reads(p + R)
        if i >= 1:
            for f in mine[per * (i - 1):per * i]:
                f()
        emit_pending(sched.pop(gs, [])); gs += 1
    if LASTQ and last_tile and t == KT - 1 and j % 4 == 3:   # quarter j // 4 of the last tile done
        qt = j // 4
        schedule(qt // 2, 's[24:27]', gs, 16, 12, range(4 * (qt % 2), 4 * (qt % 2) + 4)) if qt < 3 else \
            schedule(1, 's[24:27]', gs, 0, 0, range(4, 8))
    elif (t, j) == (KT - 1, 7):
        end = schedule(0, 's[24:27]', gs, HA0, HB0)
        assert end <= gs + 64, end - gs
    if (t, j) == (KT - 1, 15) and not (LASTQ and last_tile):
        e('s_mov_b64 s[84:85], s[24:25]                 // D of this tile for the half-1 store')
        if not last_tile:
            schedule(1, 's[84:87]', gs, HA1, HB1)
        else:
            schedule(1, 's[84:87]', gs, 32, 32)
for x in sorted(sched):
    emit_pending(sched.pop(x))
assert len(tstart) == NTL

# ------------------------------------------------------------------ fold bodies 0..NTL-2 into a loop, peel the rest
norm = lambda x: re.sub(r'(vmcnt|lgkmcnt)\(\d+\)', r'\1(N)', re.sub(r'/\*.*\*/', '', x).split('//')[0]).strip()
body = lambda k: code[tstart[k]:tstart[k + 1]]
for k in range(1, NTL - 1):
    a_, b_ = body(0), body(k)
    assert len(a_) == len(b_) and all(norm(x) == norm(y) for x, y in zip(a_, b_)), f'body {k} differs'
loop = list(body(0))
for k in range(1, NTL - 1):
    for n_, (x, y) in enumerate(zip(body(k), loop)):
        mx = re.findall(r'(vmcnt|lgkmcnt)\((\d+)\)', x); my = re.findall(r'(vmcnt|lgkmcnt)\((\d+)\)', y)
        if mx and mx != my:
            z = y
            for (kx, vx), (ky, vy) in zip(mx, my):
                z = z.replace(f'{ky}({vy})', f'{ky}({min(int(vx), int(vy))})')
            loop[n_] = z
tail = code[tstart[NTL - 1]:]
del code[tstart[0]:]
e(f's_mov_b32 s88, {NTL - 1}                           // loop trips')
if 'ALIGN' in opt:
    e('.p2align 6')
e('label_P16_Tile:')
code.extend(loop)
e('s_sub_u32 s88, s88, 1'); e('s_cmp_lg_u32 s88, 0'); e('s_cbranch_scc1 label_P16_Tile')
code.extend(tail)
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
print(dst, dict(S=S, D=D, R=R, NS=NS, NW=NW, GRID=GRID, NTL=NTL, GM=GM, TAILH=TAILH, QRB=QRB),
      'instructions', sum(1 for c in code if not c.startswith('/*')), 'loop body', len(loop))
