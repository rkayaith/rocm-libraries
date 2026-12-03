#!/usr/bin/env python3
"""big8k: persistent MXFP8 GEMM with double-buffered accumulators, M=8192 N=8192 K=1280 (hipBLASLt descriptor dims),
hand-written assembly spliced into a generated TensileLite kernel's header/metadata (launch_bridge maps the kernel
arguments by name). From emit8.py (round8/big16k emitp.py).

usage: emit8h.py TEMPLATE.s DST.s [KEY=VAL ...]

PyTorch Y[8192,8192] = X[8192,1280] @ W[8192,1280].T; A = weights (M=8192, preshuffled shuffle_weight(16,16)),
B = tokens (N=8192, row-major), BF16 D[m + 8192 n].

Why: with whole 256x256 tiles in all 256 AGPRs (emit8.py) every workgroup stores its 128 KB tile at the same time
(the persistent workgroups run in lock step), 32 MB per burst; the write burst backs up the memory pipeline and the
next tile's loads stall at issue (thread trace: +25k cycles of load-issue stalls per wave; without stores the kernel
is 21 us faster). Here each workgroup runs 2 * NTT sub-tiles of 256 weight rows x 128 tokens (the two token halves of
its 256x256 tiles, logical tile k of workgroup wg = emit8.py's G = k * GRID + wg). Sub-tile s accumulates into AGPR
bank s % 2 (a[128 (s%2) : +127]); its BF16 output is stored while sub-tile s + 1 runs, spread over s + 1's MFMAs, so
every CU writes continuously instead of in bursts. Cost: the weights of a tile are loaded twice (once per token
half; the second read hits L2).

Wave w owns weight rows 64w..64w+63 (4 blocks i of 16) and the sub-tile's 128 tokens (8 blocks j): 32 MFMA
16x16x128 per K tile of 128.
  weights: straight to VGPRs (8 dwordx4 per wave per K tile), D K tiles ahead in NW register buffers.
  tokens:  LDS-DMA (4 dwordx4 per wave per K tile, whole 128-byte rows) into an S-stage ring of 16 KB stages, 16-byte
           chunks XOR-swizzled so ds_read_b128 is conflict free; read R blocks ahead into an NS-slot register ring;
           one barrier per K tile.
  scales:  hipBLASLt MX scale layout; per K-tile pair 2 weight-group + 4 token-group dwords per lane, one pair ahead.
  output:  whole 128-byte lines through a wave-private LDS staging area (QRB bytes per wave per round).
Every vmcnt / lgkmcnt comes from simulating each wave's VMEM and LDS issue order. Launch-specific (M, N, K, alpha 1,
beta 0, no bias/activation); no argument guards.
"""
import math, re, sys
src, dst = sys.argv[1], sys.argv[2]
opt = dict(a.split('=', 1) if '=' in a else (a, '1') for a in sys.argv[3:])
M, N, K = 8192, 8192, 1280
MT_N, NT_N, KT = M // 256, N // 256, K // 128
S = int(opt.get('S', 4)); D = int(opt.get('D', 2)); R = int(opt.get('R', 3)); NS = int(opt.get('NS', 8))
NW = int(opt.get('NW', 4)); JB = 8 - R
GRID = int(opt.get('GRID', 256)); NTT = MT_N * NT_N // GRID; NTL = 2 * NTT   # tiles / sub-tiles per workgroup
assert NTT * GRID == MT_N * NT_N and GRID % 8 == 0
GM = int(opt.get('GM', 8)); assert GM & (GM - 1) == 0 and NT_N % GM == 0
QRB = int(opt.get('QRB', 8192)); NBR = QRB // 2048           # staging bytes per wave per round, token blocks per round
KQ = int(opt.get('KQ', 2))                                   # ds_read -> store register buffers (16 bytes each)
SPREAD = int(opt.get('SPREAD', KT - 1))                      # K tiles of sub-tile s + 1 that carry sub-tile s's store
WPOL = {'': '', 'nt': ' nt'}[opt.get('WPOL', '')]
NTS = {'1': ' nt', '0': '', 'sc1': ' sc1'}[opt.get('STNT', '0')]
M0NOP = opt.get('M0NOP', '1') == '1'   # s_nop 0 between the M0 write and each LDS-DMA load (gfx9 ReadM0 -> LDS DMA hazard)
DGNOST = 'DGNOST' in opt                # diagnostic (wrong output): no output stores
assert NW >= D + 1 and NS >= R + 2 and NW <= 4 and S >= 3 and NS * 8 <= 64 and 1 <= SPREAD <= KT - 1
# ------------------------------------------------------------------ registers
VW = 16                                     # weight buffers v[16 + 32b : +31]
VT = 144                                    # token ring v[144 + 8s : +7]
VS = 208                                    # scale buffers: pair p -> v[208 + 6(p%2)] (2 weight + 4 token groups)
VR = 220                                    # LDS read bases v[VR + 2st + h]
TQ = -(-(VR + 2 * S) // 4) * 4              # ds_read -> store buffers v[TQ : TQ + 4 KQ)
TA = 6                                      # epilogue: acc-read / cvt temporaries v6..v11
assert VT + 8 * NS <= VS and TQ + 4 * KQ <= 240 and (KT * 8) % NS == 0
SW_OFF, SQ_OFF, SG_OFF = 40, 44, 52
STG = 16384                                 # token stage: 128 rows x 128 bytes
QB = S * STG                                # staging area (outside the token ring)
LDS = QB + 4 * QRB
assert LDS <= 163840, LDS


def tile_seq(k):
    return [(k, t, j) for t in range(KT) for j in range(8)]


SEQ = sum((tile_seq(k) for k in range(NTL + 1)), [])   # + a phantom sub-tile NTL for the reads ahead
POS = {b: p for p, b in enumerate(SEQ)}
NP_REAL = NTL * KT * 8
step = lambda b: b[0] * KT + b[1]
FIRST = {}
for p_, b_ in enumerate(SEQ):
    FIRST.setdefault(step(b_), p_)
code = []
e = code.append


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
        e('s_mov_b64 s[8:9], s[70:71]               // weights: next sub-tile'); e('s_mov_b32 s10, s73')
    b = VW + 32 * (u % NW) + 8 * i + 4 * h
    e(f'buffer_load_dwordx4 v[{b}:{b + 3}], v2, s[8:11], s{SW_OFF + i} offen offset:{2048 * (u % 2) + 1024 * h}{WPOL}   // W({u}) i{i} h{h}')
    vm.issue(('W', u))
    if i == 3 and h == 1 and u % 2 == 1:
        e('s_add_u32 s8, s8, 4096'); e('s_addc_u32 s9, s9, 0')


def b_load(u, q):
    if u % KT == 0 and q == 0:
        e('s_mov_b64 s[12:13], s[74:75]             // tokens: next sub-tile'); e('s_mov_b32 s14, s73')
    e(f's_add_u32 m0, s60, {(u % S) * STG + 1024 * q}')
    if M0NOP:
        e('s_nop 0                                    // SALU M0 write -> LDS DMA: 1 wait state')
    e(f'buffer_load_dwordx4 v{3 + (q & 1)}, s[12:15], s{SQ_OFF + q} offen offset:0 lds   // B({u}) q{q}')
    vm.issue(('B', u))
    if q == 3:
        e('s_add_u32 s12, s12, 128'); e('s_addc_u32 s13, s13, 0')


def sc_load(p, k):
    if p % (KT // 2) == 0 and k == 0:
        e('s_mov_b64 s[16:17], s[76:77]             // scales: next sub-tile'); e('s_mov_b32 s18, s73')
        e('s_mov_b64 s[20:21], s[78:79]'); e('s_mov_b32 s22, s73')
    b = VS + 6 * (p % 2) + k
    if k < 2:
        e(f'buffer_load_dword v{b}, v14, s[16:19], s{SG_OFF + k} offen offset:0   // SA pair {p} g{k}')
    else:
        e(f'buffer_load_dword v{b}, v14, s[20:23], s{SG_OFF + k - 2} offen offset:0   // SB pair {p} g{k - 2}')
    vm.issue(('C', p))
    if k == 5:
        e('s_add_u32 s16, s16, 256'); e('s_addc_u32 s17, s17, 0')
        e('s_add_u32 s20, s20, 256'); e('s_addc_u32 s21, s21, 0')


def reads(p):
    k, t, j = SEQ[p]; st = step(SEQ[p]) % S; sl = VT + 8 * (p % NS)
    for h in range(2):
        e(f'ds_read_b128 v[{sl + 4 * h}:{sl + 4 * h + 3}], v{VR + 2 * st + h} offset:{2048 * j}   // T({k},{t},{j}) h{h}')
        lg.issue(('T', p))


def mfma(p, i):
    k, t, j = SEQ[p]; u = step(SEQ[p])
    a = 128 * (k % 2) + 16 * j + 4 * i; w = VW + 32 * (u % NW) + 8 * i; sl = VT + 8 * (p % NS); sc = VS + 6 * ((u // 2) % 2)
    c = '0' if t == 0 else f'a[{a}:{a + 3}]'
    e(f'v_mfma_scale_f32_16x16x128_f8f6f4 a[{a}:{a + 3}], v[{w}:{w + 7}], v[{sl}:{sl + 7}], {c}, '
      f'v{sc + (i >> 1)}, v{sc + 2 + (j >> 1)} op_sel:[{i & 1},{j & 1}] op_sel_hi:[{u & 1},{u & 1}] cbsz:0 blgp:0')


def tile_bases(cnt):
    """SRD bases of sub-tile s[cnt] (tile G = (s >> 1) * GRID + wg, token half s & 1) into s70..s81;
    s73 = num_records (0 past the last sub-tile)."""
    GS = GM * MT_N; MAG = -(-(1 << 32) // GS); lg2 = GM.bit_length() - 1
    out = [f's_lshr_b32 s64, s{cnt}, 1', f's_mul_i32 s64, s64, {GRID}', 's_add_u32 s64, s64, s2                 // G',
           f's_and_b32 s67, s{cnt}, 1                  // token half',
           's_and_b32 s65, s64, 7', 's_lshr_b32 s64, s64, 3', f's_mul_i32 s65, s65, {MT_N * NT_N // 8}', 's_add_u32 s64, s64, s65   // g',
           f's_mov_b32 s65, {MAG}', 's_mul_hi_u32 s66, s64, s65                 // grp',
           f's_mul_i32 s65, s66, {GS}', 's_sub_u32 s64, s64, s65                    // r',
           f's_and_b32 s65, s64, {GM - 1}', f's_lshl_b32 s66, s66, {lg2}', 's_add_u32 s63, s66, s65   // nt',
           f's_lshr_b32 s62, s64, {lg2}                // mt',
           f's_cmp_lt_u32 s{cnt}, {NTL}', 's_cselect_b32 s73, -1, 0         // num_records (0: no such sub-tile)']
    def add64(dst, lo, terms):
        r = []
        for k_, x in enumerate(terms):
            r.append(x if k_ == 0 else x.replace('s64', 's65', 1))
            if k_:
                r.append('s_add_u32 s64, s64, s65')
        return r + [f's_add_u32 s{dst}, s{lo}, s64', f's_addc_u32 s{dst + 1}, s{lo + 1}, 0']
    out += add64(70, 28, [f's_mul_i32 s64, s62, {16 * 16 * K}', f's_mul_i32 s64, s5, {4 * 16 * K}'])
    out += add64(74, 32, [f's_mul_i32 s64, s63, {256 * K}', f's_mul_i32 s64, s67, {128 * K}'])
    out += add64(76, 30, [f's_mul_i32 s64, s62, {8 * K}', f's_mul_i32 s64, s5, {2 * K}'])
    out += add64(78, 34, [f's_mul_i32 s64, s63, {8 * K}', f's_mul_i32 s64, s67, {4 * K}'])
    out += add64(80, 36, ['s_lshl_b32 s64, s62, 9', 's_lshl_b32 s64, s5, 7', f's_mul_i32 s64, s63, {256 * M * 2}',
                          f's_mul_i32 s64, s67, {128 * M * 2}'])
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
e('v_lshrrev_b32 v22, 3, v1'); e('s_lshl_b32 s38, s5, 5'); e('v_add_u32 v22, s38, v22   // token row 32w + l>>3')
e(f's_mov_b32 s39, {K}'); e('v_mul_lo_u32 v22, s39, v22'); e('v_and_b32 v23, 7, v1')
e('v_xor_b32 v24, v23, v20'); e('v_lshl_add_u32 v3, v24, 4, v22')
e('v_add_u32 v25, 4, v20'); e('v_xor_b32 v24, v23, v25'); e('v_lshl_add_u32 v4, v24, 4, v22')
e('v_lshrrev_b32 v26, 1, v1'); e('v_and_b32 v26, 7, v26'); e('v_lshlrev_b32 v27, 7, v21')
for h in range(2):
    e(f'v_add_u32 v28, {4 * h}, v20'); e('v_xor_b32 v28, v28, v26'); e(f'v_lshl_add_u32 v{VR + h}, v28, 4, v27')
for st in range(1, S):
    for h in range(2):
        e(f'v_add_u32 v{VR + 2 * st + h}, {st * STG}, v{VR + h}')
for i in range(4):
    e(f's_mov_b32 s{SW_OFF + i}, {i * 16 * K}')
for q in range(4):
    e(f's_mov_b32 s{SQ_OFF + q}, {q * 8 * K}')
for g in range(4):
    e(f's_mov_b32 s{SG_OFF + g}, {g * K}')
e('s_lshl_b32 s60, s5, 12                             // DTL LDS wave base 4096w')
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
e('s_mov_b32 s61, 0                                  // sub-tile counter s')
for x in tile_bases(61):
    e(x)
for b in (8, 12, 16, 20, 24):
    e(f's_mov_b32 s{b + 3}, 0x20000'); e(f's_mov_b32 s{b + 2}, -1')
e('s_mov_b32 s87, 0x20000'); e('s_mov_b32 s86, 0                                  // sub-tile -1: no stores')
for k_ in range(6):
    sc_load(0, k_)
for u in range(D):
    for i in range(4):
        for h in range(2):
            w_load(u, i, h)
for u in range(S - 1):
    for q in range(4):
        b_load(u, q)
e(f's_waitcnt vmcnt({min(63, vm.cnt(lambda o: o == ("B", 0)))})'); e('s_barrier')
for b in range(R):
    reads(b)


# ------------------------------------------------------------------ load plan (by global step)
def plan(u0):
    """VMEM ops issued in step u0 at block j: W(u0+D) blocks 0..3, scales of pair u0/2+1 (u0 even) blocks 4..5,
    B(u0+S-1) after the barrier (blocks JB..7)."""
    ops = []
    u = u0 + D
    for i in range(4):
        for h in range(2):
            ops.append(((2 * i + h) // 2, (lambda u=u, i=i, h=h: w_load(u, i, h))))
    if u0 % 2 == 0:
        for k_ in range(6):
            ops.append((4 + k_ // 3, (lambda p=u0 // 2 + 1, k_=k_: sc_load(p, k_))))
    u = u0 + S - 1
    for q in range(4):
        ops.append((JB + (q * R) // 4, (lambda u=u, q=q: b_load(u, q))))
    return ops


_eid = [0]
def store_sub(k):
    """BF16 whole-line store of sub-tile k (AGPR bank k % 2) through s[24:27]: list of (instruction, kind);
    kind 'vm' (store), ('E', id) (LDS op), ('W', id) (wait until LDS op id completed), None."""
    bank = k % 2; out = []
    for rnd in range(8 // NBR):
        for jb in range(NBR):
            j = NBR * rnd + jb
            for i in range(4):
                a = 128 * bank + 16 * j + 4 * i
                out += [(f'v_accvgpr_read_b32 v{TA + r}, a{a + r}', None) for r in range(4)]
                out += [('s_nop 1', None), (f'v_cvt_pk_bf16_f32 v{TA + 4}, v{TA}, v{TA + 1}', None),
                        (f'v_cvt_pk_bf16_f32 v{TA + 5}, v{TA + 2}, v{TA + 3}', None)]
                _eid[0] += 1
                out.append((f'ds_write_b64 v{248 + i}, v[{TA + 4}:{TA + 5}] offset:{2048 * jb}', ('E', _eid[0])))
        rids = []
        for s_ in range(2 * NBR):   # LDS ops of a wave execute in order: no wait between the writes and these reads
            b = s_ % KQ
            _eid[0] += 1; rids.append(_eid[0])
            out.append((f'ds_read_b128 v[{TQ + 4 * b}:{TQ + 4 * b + 3}], v252 offset:{1024 * s_}', ('E', _eid[0])))
            if s_ >= KQ - 1 or s_ == 2 * NBR - 1:
                for ss in ([s_ - KQ + 1] if s_ < 2 * NBR - 1 else range(max(0, s_ - KQ + 1), s_ + 1)):
                    if DGNOST:
                        continue
                    bb = ss % KQ
                    out += [(None, ('W', rids[ss])), (f's_mov_b32 s65, {(16 * NBR * rnd + 8 * ss) * 2 * M}', None),
                            (f'buffer_store_dwordx4 v[{TQ + 4 * bb}:{TQ + 4 * bb + 3}], v253, s[24:27], s65 offen offset:0{NTS}', 'vm')]
    return out


def emit_pending(items):
    for x, kind in items:
        if kind == 'vm':
            e(x); vm.issue(('S',))
        elif isinstance(kind, tuple) and kind[0] == 'E':
            e(x); lg.issue(kind)
        elif isinstance(kind, tuple) and kind[0] == 'W':
            e(f's_waitcnt lgkmcnt({min(15, lg.cnt(lambda o, k_=kind[1]: o == ("E", k_)))})')
        else:
            e(x)


# ------------------------------------------------------------------ sub-tiles (unrolled, then folded into a loop)
plans = {}
for u0 in range(NTL * KT):
    for blk, f in plan(u0):
        plans.setdefault(POS[(u0 // KT, u0 % KT, blk)], []).append(f)
tstart = []; pending = []; EPK = 1
for p in range(NP_REAL):
    k, t, j = SEQ[p]; u = step(SEQ[p])
    if t == 0 and j == 0:
        assert not pending, 'store of the previous sub-tile did not finish'
        tstart.append(len(code))
        e(f'/* sub-tile {k} */')
        e('s_mov_b64 s[24:25], s[84:85]                 // D of the previous sub-tile (stored under this one)'); e('s_mov_b32 s26, s86')
        e('s_mov_b64 s[84:85], s[80:81]                 // D of this sub-tile'); e('s_mov_b32 s86, -1')
        e('s_add_u32 s61, s61, 1')
        for x in tile_bases(61):
            e(x)
        pending = [('s_nop 7', None)] + store_sub(k - 1)
        EPK = -(-len(pending) // (4 * 8 * SPREAD))
    if p == FIRST[u]:
        e(f'/* K step {u} (sub-tile {k} K tile {t}) */')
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
        if pending:
            emit_pending(pending[:EPK]); del pending[:EPK]
assert not pending
tstart.append(len(code))

# ------------------------------------------------------------------ fold the sub-tiles into a loop
norm = lambda x: re.sub(r'(vmcnt|lgkmcnt)\(\d+\)', r'\1(N)', re.sub(r'/\*.*\*/', '', x).split('//')[0]).strip()
_per = math.lcm(NW, S, 4, 2 * KT, NS // math.gcd(NS, 8))   # K steps: buffers / stages / scales / AGPR bank / ring
FT = int(opt.get('FT', next(f for f in range(1, NTL + 1) if NTL % f == 0 and ((f * KT) % _per == 0 or f == NTL))))
assert NTL % FT == 0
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
e('label_P8H_Tile:')
code.extend(loop)
e(f's_cmp_lt_u32 s61, {NTL}'); e('s_cbranch_scc1 label_P8H_Tile')   # s61 counts sub-tiles (FT per trip)
e('s_mov_b64 s[24:25], s[84:85]                 // last sub-tile'); e('s_mov_b32 s26, s86')
emit_pending([('s_nop 7', None)] + store_sub(NTL - 1))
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
print(dst, dict(S=S, D=D, R=R, NS=NS, NW=NW, GRID=GRID, NTL=NTL, FT=FT, GM=GM, QRB=QRB, KQ=KQ, SPREAD=SPREAD),
      'instructions', sum(1 for c in code if not c.startswith('/*')), 'loop body', len(loop))
