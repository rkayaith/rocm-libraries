#!/usr/bin/env python3
"""coverage copy of round8/l128 gen.py: M, N, K made options (M=, N=, K=; defaults 25600/128/6144 reproduce the original;
K % 1024 == 0 for the scale panels) and N > 128 handled as N/128 token tiles (power of two; workgroup -> weight tile
wg / (N/128), token tile wg % (N/128), TMAP=id only): activation, token-scale and output bases offset by the token tile.
Original docstring:
l128: hand-written MXFP8 kernel for one launch, M=25600 N=128 K=6144 (hipBLASLt descriptor; PyTorch
Y[128,25600] = X[128,6144] @ W[25600,6144].T), emitted whole (prologue, fully unrolled K loop, epilogue).

usage: gen.py PROD.s DST.s [KEY=VAL ...]
PROD.s supplies the kernel descriptor, metadata and kernel-argument layout (TensileLite MT128x128x128 production
kernel); its code is replaced. Launch-specific (no guards, no fallback): grid 200, one 128-row weight tile per
workgroup, ArgType 0, alpha 1, beta 0, no bias/scale vector/activation. Any other launch gives wrong results.

Decomposition (FlyDSL t128x128x128_w1x4): workgroup = 128 weight rows (A, M) x all 128 tokens (B, N); wave w owns
weight rows 32w..32w+31; K tile 128 (48 tiles); per tile and wave 16 MFMA 16x16x128 (2 weight halves i x 8 token
blocks j). Weights: preshuffled (16,16) layout straight to registers, D tiles ahead in D+1 buffers. Activations:
LDS-DMA ring of S stages (16 KB each; block (j, q) at 1024*(2j+q): lane l holds token 16j+l%16, K 64q+16(l/16)).
Scales (hipBLASLt shuffled 32x8 layout): SC=pre loads both whole-K panels into LDS once (FlyDSL scale_preload);
SC=tile loads them per K256 block from global (one weight dword + 4 token dwords per wave per 2 tiles).
Options:
  S=5 D=2         activation stages, weight lookahead
  LRP=0|1         lds-read-prefetch: reads of tile t+1 interleaved with the MFMAs of tile t (2 register sets)
  PRE=WRB         per-iteration order before the MFMAs (W weight loads, R LDS reads, B activation copies)
  INTER=          ops spread between the MFMAs (R: RPM reads after each MFMA; W/B: one after each MFMA from LSTART)
  RPM=2 LSTART=1  LGKM=zero|fine (LRP=0: wait for all reads, or per token block)
  PRO=WPB         prologue order (W weights before the kernel-argument wait, P panels, B stages)
  SC=pre|tile     STORE=stage|direct  NTD=0|1 (nt output stores)  WNT=1|0 (nt weight loads)
  NEG=1           negative control: weight scale bytes of the wrong K half
"""
import re, sys

src, dst = sys.argv[1], sys.argv[2]
opt = dict(a.split('=', 1) for a in sys.argv[3:])
S = int(opt.get('S', 5)); D = int(opt.get('D', 2)); LRP = int(opt.get('LRP', 0))
PRE = opt.get('PRE', 'WB' if LRP else 'WRB'); INTER = opt.get('INTER', 'R' if LRP else '')
RPM = int(opt.get('RPM', 2)); LSTART = int(opt.get('LSTART', 1)); LEVERY = int(opt.get('LEVERY', 1)); LFIRST = int(opt.get('LFIRST', 1)); LGKM = opt.get('LGKM', 'zero')
PRO = opt.get('PRO', 'WPB'); SC = opt.get('SC', 'pre'); STORE = opt.get('STORE', 'stage')
NTD = int(opt.get('NTD', 0)); TS = int(opt.get('TS', 0)); WNT = int(opt.get('WNT', 1)); WCP = opt.get('WCP', '').replace('_', ' '); BCP = (' ' + opt['BCP'].replace('_', ' ')) if opt.get('BCP') else ''; NEG = int(opt.get('NEG', 0))
M, N, K = int(opt.get('M', 25600)), int(opt.get('N', 128)), int(opt.get('K', 6144))
TN = int(opt.get('TN', 128))       # m4096mid: tokens per workgroup tile (128, or 64 with BL=row)
J = TN // 16; TG = TN // 32        # 16-token blocks, 32-token scale groups per tile
NTN = N // TN; assert N % TN == 0 and NTN & (NTN - 1) == 0 and K % 256 == 0 and TN in (64, 128)
KS = int(opt.get('KS', 1))          # midgap: split-K factor; split s of a tile runs K tiles [s*NT, (s+1)*NT) (global pitches stay K)
KL = K // KS; assert K % KS == 0 and KL % 256 == 0 and KS & (KS - 1) == 0
KC = -(-KL // 1024)                 # 1 KB scale-panel chunks per 32-row group (the last one partial if K % 1024)
KP = 1024 * KC                      # LDS pitch of a 32-row scale group (= K when K % 1024 == 0)
NT = KL // 128                      # 48 K tiles (per split)
RW = int(opt.get('RW', 32))         # weight rows per wave (32: FlyDSL w1x4 tile 128; 64: tile 256, 100 workgroups)
I = RW // 16; GW = RW // 32; MT = 4 * RW; GRID = M // MT * NTN * KS
G16 = 16 * K                        # bytes per 16-row group (preshuffled) = per 16 tokens (row-major X)
WPAIR = int(opt.get('WPAIR', 0))       # weights of two K tiles issued together every other iteration (4 KB per 16-row stream)
NW = max(D + 1 + WPAIR, int(opt.get('NWB', 0)))   # m4096mid NWB: weight buffers beyond the lookahead (tail-overlap keeps TAIL tiles)
assert not WPAIR or D % 2 == 0
TMAP = opt.get('TMAP', 'id')
CS = int(opt.get('CS', 0))          # midgap: compact 32x32 weight scales (AIHPBLAS-5999; bind layout pc): one 256-B LDS row per wave, byte reads
PSTR = int(opt.get('PSTR', -1))     # midgap: >= 0: only scale-panel chunk 0 in the prologue; chunk k (K tiles 8k..) issued PSTR tiles before 8k
assert not CS or (RW == 32 and TN == 128)
assert 2 <= S and 1 <= D and NW <= 7
if LRP:
    assert 'R' not in PRE or 'R' not in INTER
STG = 128 * TN
PA = S * STG; PB = PA + (4 * 256 if CS else 4 * GW * KP)  # scale panels (SC=pre): weights per wave GW x 6 KB (CS: 256 B), tokens 4 groups x 6 KB
LDS = PB + TG * KP if SC == 'pre' else S * STG
P = 2 * MT + 16                     # staged output row pitch (bytes)
LDS = max(LDS, TN * P)
assert TN == 128 or RW == 32 and (BL_ := opt.get('BL', 'blk')) == 'row' and SC == 'pre' and STORE == 'stage' and (TG * KC) % 4 == 0
assert SC == 'pre' or RW == 32
assert LDS <= 163840, LDS

# ---------------------------------------------------------------- registers
vA, vB, vSA, vSB, vW, vRd, vD = 1, 2, 4, 5, 14, 15, 16
BL = opt.get('BL', 'blk')          # activation LDS layout: blk (16 tokens x 64 B per DMA) | row (8 whole 128-B rows, XOR swizzle)
R2 = BL == 'row2'   # midgap wide-row activation copies: one copy = 4 token rows x 256 B (2 K tiles), pair stages of 256-B rows
assert not R2 or (S % 2 == 0 and TN == 128 and int(opt.get('BPAIR', 1)) == 1 and not int(opt.get('ROT', 0)) and int(opt.get('TAIL', 0)) <= 2 and (K // KS // 128) % 2 == 0)
vB2 = [2, 18, 19, 37]               # row2: copy lane offsets for k % 4
if BL in ('row', 'row2'):
    VR0 = 6 if S <= 7 else int(opt.get('VR0', 40 + 8 * (RW // 16) * max(D + 1 + int(opt.get('WPAIR', 0)), int(opt.get('NWB', 0)))))   # m4096mid: S > 7 (whole K in LDS) puts the read bases at v[VR0:]
    vR = [(VR0 + 2 * s, VR0 + 1 + 2 * s) for s in range(S)]   # per-stage LDS read bases for chunk g and 4+g
else:
    vR = [(6 + s, 6 + s) for s in range(S)]
    assert 6 + S <= 14
if RW == 32:
    SA = [[20], [21], [22]]; SB = [[23 + 4 * p + q for q in range(4)] for p in range(3)]   # scale sets by block % 3
    ACC, ACCK, CV = 160, 'v', 224   # v[160:223] accumulators acc[(I*j+i)*4 + r]; v[224:255] epilogue BF16 pairs
else:
    SA = [[20 + 2 * p, 21 + 2 * p] for p in range(3)]; SB = [[26 + 4 * p + q for q in range(4)] for p in range(3)]
    ACC, ACCK, CV = 128, 'a', 136   # a[128:255] accumulators; v[136:199] epilogue BF16 pairs / store data
WB = [40 + 8 * I * b for b in range(NW)]
TMPV = 200                          # epilogue accumulator-read temporaries (RW > 32)
if RW != 32 and WB[-1] + 8 * I > CV:   # m4096mid: more than 3 weight buffers -> epilogue pairs at v[168:231], temporaries v[232:235]
    CV, TMPV = 168, 232
assert WB[-1] + 8 * I <= (160 if RW == 32 else CV), WB
RB = [0, 64]                        # a[0:63], a[64:127]: activation operands, per tile [j][q][4]
sA, sB, sSA, sSB, sD = 28, 32, 36, 40, 44   # SRDs
sW, sT, sG16, sMB, sTmp = 48, 49, 50, 53, 54
sN = 51                             # coverage: token tile (N > 128)
XBMAP = []
sWG = 's100' if KS > 1 else 's13'   # midgap: workgroup index of the tile map (KS > 1: wg' = (wg / 8 / KS) * 8 + wg % 8, split = wg / 8 % KS)
if TMAP == 'xb':   # coverage: gen64's per-XCD 2-D block: XCD x = wg % 8 runs XA weight tiles x XB token tiles
    a_, b_ = int(opt['XA']), int(opt['XB']); MTL_ = M // MT; mg_ = MTL_ // a_; lb_ = b_.bit_length() - 1
    assert NTN > 1 and a_ * b_ * 8 * KS == GRID and b_ & (b_ - 1) == 0 and mg_ & (mg_ - 1) == 0 and mg_ * (NTN // b_) == 8, (a_, b_, mg_)
    XBMAP = [f's_and_b32 s{sTmp}, {sWG}, 7', f's_lshr_b32 s{sTmp + 1}, {sWG}, 3',
             *([f's_and_b32 s{sTmp + 2}, s{sTmp}, {mg_ - 1}', f's_mul_i32 s{sTmp + 2}, s{sTmp + 2}, {a_}'] if mg_ > 1 else [f's_mov_b32 s{sTmp + 2}, 0']),
             f's_lshr_b32 s{sTmp + 3}, s{sTmp + 1}, {lb_}', f's_add_u32 s{sT}, s{sTmp + 2}, s{sTmp + 3}           // weight tile',
             f's_lshr_b32 s{sTmp + 2}, s{sTmp}, {mg_.bit_length() - 1}', f's_lshl_b32 s{sTmp + 2}, s{sTmp + 2}, {lb_}',
             f's_and_b32 s{sTmp + 3}, s{sTmp + 1}, {b_ - 1}', f's_add_u32 s{sN}, s{sTmp + 2}, s{sTmp + 3}           // token tile']
SRD3 = '0x20000'


class Sim:
    def __init__(self):
        self.seq = []
    def issue(self, kind, t):
        self.seq.append((kind, t))
    def vmcnt(self, need):
        last = max((k for k, o in enumerate(self.seq) if need(*o)), default=-1)
        return min(len(self.seq) - 1 - last, 63)


sim = Sim()
code = []


def emit(*ls):
    code.extend(ls)


def vm(kind, t, ls):
    """a VMEM op (its setup lines included); recorded in the issue simulation when emitted"""
    return (kind, t, ls)


DBG = opt.get('DBG', '')


def put(ops):
    for kind, t, ls in ops:
        if kind and ('no' + kind) in DBG:   # diagnostic: drop this VMEM class
            continue
        code.extend(ls)
        if kind is not None:
            sim.issue(kind, t)


# ---------------------------------------------------------------- VMEM ops
def w_loads(t):
    """weights of K tile t -> WB[t % NW]: 16-row half i, 1 KB half h (K 64h..64h+63 of the tile)."""
    b = WB[t % NW]; ops = []
    for i in range(I):
        for h in range(2):
            r = b + 8 * i + 4 * h
            so = ['0', f's{sG16}', 's72', 's73'][i]
            ops.append(vm('W', t, [f'buffer_load_dwordx4 v[{r}:{r + 3}], v{vA}, s[{sA}:{sA + 3}], {so} offen offset:{1024 * h}{(" " + WCP) if WCP else (" nt" if WNT else "")}   // W({t}) i{i} h{h}']))
    if ROT:   # K offset s80 (bytes within a 16-row group) advances one tile with wrap; SRD base = s[78:79] + s80
        ops[-1][2].extend(['s_add_u32 s80, s80, 2048', f's_sub_u32 s81, s80, {16 * K}', f's_cmp_ge_u32 s80, {16 * K}', 's_cselect_b32 s80, s81, s80',
                           f's_add_u32 s{sA}, s78, s80', f's_addc_u32 s{sA + 1}, s79, 0'])
        return ops
    ops[-1][2].extend([f's_add_u32 s{sA}, s{sA}, 2048', f's_addc_u32 s{sA + 1}, s{sA + 1}, 0'])
    return ops


def b_loads(t):
    """activations of K tile t -> stage t % S: wave w copies token blocks 2w, 2w+1, K halves q."""
    st = (t % S) * STG; ops = []
    if BL == 'row' and 'aseq' in DBG:   # midgap diagnostic (wrong output): same bytes per tile, but every copy reads 1 KB contiguous
        # of one token row (copy c = 16t + 4w + k of the tile: row c / (K/1024), 1 KB chunk c % (K/1024)) -> 1 page per instruction
        CPR_ = K // 1024
        for k in range(TN // 32):
            ops.append(vm('B', t, [f's_lshl_b32 s92, s{sW}, 2', f's_add_u32 s92, s92, {16 * t + k}', f's_mul_i32 s93, s92, {-(-65536 // CPR_)}', 's_lshr_b32 s93, s93, 16',
                                   f's_mul_i32 s94, s93, {CPR_}', 's_sub_u32 s94, s92, s94', 's_lshl_b32 s94, s94, 10', f's_mul_i32 s93, s93, {K}', 's_add_u32 s93, s93, s94',
                                   f's_add_u32 m0, s{sMB}, {st + 1024 * k}',
                                   f'buffer_load_dwordx4 v{vA}, s[88:91], s93 offen offset:0 lds   // diag aseq B({t}) k{k}']))
        return ops
    if R2:   # pair (t-1, t) at odd t: wave w rows 32w + 4k + l/16 (k < 8), 16-B chunk (l%16) ^ (row%16) of the 256-B row segment
        if t % 2 == 0:
            return ops
        sp = ((t - 1) // 2) % (S // 2) * 2 * STG
        for k in range(8):
            ops.append(vm('B', t - 1, [f's_add_u32 m0, s{sMB}, {sp + 1024 * k}',
                                       f'buffer_load_dwordx4 v{vB2[k % 4]}, s[{sB}:{sB + 3}], {"s70" if k >= 4 else "0"} offen offset:0{BCP} lds   // B({t - 1},{t}) k{k}']))
        ops[-1][2].extend([f's_add_u32 s{sB}, s{sB}, 256', f's_addc_u32 s{sB + 1}, s{sB + 1}, 0'])
        return ops
    if BL == 'row':   # wave w: tokens 32w+8k+l/8, 16-B chunk (l%8)^(l/8) of the 128-B row -> LDS row-major, XOR swizzle
        for k in range(TN // 32):
            ops.append(vm('B', t, [f's_add_u32 m0, s{sMB}, {st + 1024 * k}',
                                   f'buffer_load_dwordx4 v{vB}, s[{sB}:{sB + 3}], {"s%d" % (68 + k) if k else "0"} offen offset:0{BCP} lds   // B({t}) k{k}']))
        if ROT:   # K offset s96 (bytes within a token row) advances one tile with wrap; SRD base = s[94:95] + s96
            ops[-1][2].extend(['s_add_u32 s96, s96, 128', f's_sub_u32 s97, s96, {K}', f's_cmp_ge_u32 s96, {K}', 's_cselect_b32 s96, s97, s96',
                               f's_add_u32 s{sB}, s94, s96', f's_addc_u32 s{sB + 1}, s95, 0'])
            return ops
        ops[-1][2].extend([f's_add_u32 s{sB}, s{sB}, 128', f's_addc_u32 s{sB + 1}, s{sB + 1}, 0'])
        return ops
    for jj in range(2):
        for q in range(2):
            ops.append(vm('B', t, [f's_add_u32 m0, s{sMB}, {st + 1024 * (2 * jj + q) - 64 * q}',
                                   f'buffer_load_dwordx4 v{vB}, s[{sB}:{sB + 3}], {"s%d" % sG16 if jj else "0"} offen offset:{64 * q} lds   // B({t}) jj{jj} q{q}']))
    ops[-1][2].extend([f's_add_u32 s{sB}, s{sB}, 128', f's_addc_u32 s{sB + 1}, s{sB + 1}, 0'])
    return ops


def sc_loads(b):
    """SC=tile: scales of K256 block b straight to registers SA/SB[b % 2] (5 dword loads)."""
    p = b % 3
    ops = [vm('C', b, [f'buffer_load_dword v{SA[p][0]}, v{vSA}, s[{sSA}:{sSA + 3}], 0 offen offset:{256 * b % 4096}' if 256 * b < 4096 else
                       f'buffer_load_dword v{SA[p][0]}, v{vSA}, s[{sSA}:{sSA + 3}], s68 offen offset:{256 * b - 4096}   // SA({b})'])]
    for q in range(4):
        ops.append(vm('C', b, [f'buffer_load_dword v{SB[p][q]}, v{vSB}, s[{sSB}:{sSB + 3}], s{60 + q} offen offset:{256 * b % 4096}'
                               if 256 * b < 4096 else
                               f'buffer_load_dword v{SB[p][q]}, v{vSB}, s[{sSB}:{sSB + 3}], s{64 + q} offen offset:{256 * b - 4096}   // SB({b}) q{q}']))
    return ops


def reads(t):
    """LDS reads of K tile t into RB[t % 2] (+ the scales of block t//2 when t is even, SC=pre)."""
    p, st = t % 2, t % S; out = []
    if 'noR' in DBG and t > 1:   # diagnostic: activation operands of tiles 0/1 reused
        return out
    if t % 2 == 0 and SC == 'pre':
        b = t // 2; pp = b % 3
        if ROT:   # rotated scale block: LDS addresses v38/v39 = panel bases + s93 (256 * rotated block), then s93 advances with wrap
            out += ['v_add_u32 v38, s93, v%d' % vSA, 'v_add_u32 v39, s93, v%d' % vSB]
            out += [f'ds_read_b32 v{SA[pp][gg]}, v38 offset:{KP * gg}   // SA(rot {b}) group {gg}' for gg in range(GW)]
            out += [f'ds_read_b32 v{SB[pp][q]}, v39 offset:{KP * q}   // SB(rot {b}) q{q}' for q in range(TG)]
            out += ['s_add_u32 s93, s93, 256', f's_sub_u32 s99, s93, {128 * NT}', f's_cmp_ge_u32 s93, {128 * NT}', 's_cselect_b32 s93, s99, s93']
        else:
            out += [f'ds_read_b32 v{SA[pp][gg]}, v{vSA} offset:{KP * gg + 256 * b}   // SA({b}) group {gg}' for gg in range(GW)] if not CS else []
            out += [f'ds_read_b32 v{SB[pp][q]}, v{vSB} offset:{KP * q + 256 * b}   // SB({b}) q{q}' for q in range(TG)]
    if CS:   # compact weight scale of K tile t: byte 8 (t / 2) + 4 (t % 2) + l / 16 of the wave's row (NEG: the other K half)
        out.append(f'ds_read_u8 v{SA[t % 3][0]}, v{vSA} offset:{8 * (t // 2) + 4 * ((1 - t % 2) if NEG else t % 2)}   // SA compact tile {t}')
    for j in range(J):
        for q in range(2):
            r = RB[p] + 8 * j + 4 * q
            off = 4096 * j if R2 else 2048 * j if BL == 'row' else 1024 * (2 * j + q)
            out.append(f'ds_read_b128 a[{r}:{r + 3}], v{vR[st][q]} offset:{off}   // B({t}) j{j} q{q}')
    return out


ROT = int(opt.get('ROT', 0))        # m4096mid: per-workgroup K-order rotation by 2*((tokentile + 2*weighttile) % (NT/2)) tiles
assert not ROT or (SC == 'pre' and BL == 'row' and NT % 2 == 0)
TAIL = int(opt.get('TAIL', 0))      # m4096mid tail-overlap (big8k): last TAIL K tiles token half by token half
assert not TAIL or (LRP and 2 <= TAIL <= min(NW, S) and STORE == 'stage' and SC == 'pre' and BL in ('row', 'row2'))


def mfmas(t, js=None):
    p, b = t % 2, t // 2; kh = t % 2; wb = WB[t % NW]; out = []
    js = range(J) if js is None else js
    if 'noM' in DBG and 0 < t < NT - 1:   # diagnostic: MFMAs of the first and last tile only
        return ['s_nop 0'] * 16
    pp = b % 3
    ka = (1 - kh) if NEG else kh
    for j in js:
        for i in range(I):
            a = ACC + (I * j + i) * 4
            c = '0' if t == 0 else f'{ACCK}[{a}:{a + 3}]'
            out.append(f'v_mfma_scale_f32_16x16x128_f8f6f4 {ACCK}[{a}:{a + 3}], v[{wb + 8 * i}:{wb + 8 * i + 7}], '
                       f'a[{RB[p] + 8 * j}:{RB[p] + 8 * j + 7}], {c}, v{SA[t % 3][0] if CS else SA[pp][i // 2]}, v{SB[pp][j // 2]} '
                       f'op_sel:[{0 if CS else i % 2},{j % 2}] op_sel_hi:[{0 if CS else ka},{kh}] cbsz:0 blgp:0')
    return out


BPAIR = int(opt.get('BPAIR', 1)); nextb = S - 1 + LRP
DEFER = {}   # midgap PSTR: iteration -> VMEM ops (scale-panel chunks streamed into the loop)


def iter_loads(t):
    """VMEM ops of iteration t: activations S-1+LRP ahead of tile t, weights D ahead, scales (SC=tile)."""
    global nextb
    w, b, c = [], [], []
    tb = t + S - 1 + LRP
    if BPAIR == 1:
        if 0 <= tb < NT:
            b = b_loads(tb)
    else:   # midgap (rotgap grouped-activation-prefetch): copies issued in groups every BPAIR iterations, as late as the ring allows
        while (t % BPAIR == 0 or nextb <= t + 1) and nextb <= tb and nextb < NT:
            b += b_loads(nextb); nextb += 1
    if WPAIR:
        if t % 2 == 0:
            w = [x for tt in (t + D, t + D + 1) if tt < NT for x in w_loads(tt)]
    elif 0 <= t + D < NT:
        w = w_loads(t + D)
    w = w + DEFER.get(t, [])
    if SC == 'tile':   # scales of block (t+D)//2 with the first weight tile of the block
        tt = t + D
        if 0 <= tt < NT and tt % 2 == 0:
            c = sc_loads(tt // 2)
    return w, b, c


# ---------------------------------------------------------------- prologue
emit('/* l128 hand-written kernel: ' + ' '.join(f'{k}={v}' for k, v in sorted(opt.items())) + ' */')
# backward-compatibility entry (no kernarg preload): load the preloaded dwords, then the common entry
compat = ['s_load_dwordx2 s[2:3], s[0:1], 0', 's_load_dwordx8 s[4:11], s[0:1], 8', 's_load_dword s12, s[0:1], 40',
          's_waitcnt lgkmcnt(0)', 's_branch label_l128_entry']
emit(*compat)
emit(*(['s_nop 0'] * ((256 - (3 * 8 + 4 + 4)) // 4)))
emit('label_l128_preload:')   # offset 0x100: preloaded s[2:12] = kernarg dwords 0..10 (A = s[10:11], MXSA lo = s12)
emit('label_l128_entry:')
if TS:
    emit('s_memrealtime s[86:87]  // tstamp start')
emit(f's_load_dwordx8 s[16:23], s[0:1], 40              // MXSA, B, MXSB, strideA',
     's_load_dwordx2 s[24:25], s[0:1], 144             // D',
     f'v_readfirstlane_b32 s{sW}, v0', f's_lshr_b32 s{sW}, s{sW}, 6               // wave w (read from v0: a VALU-written VGPR read by readfirstlane right away can be stale)',
     *([f's_lshr_b32 s101, s13, 3', f's_lshr_b32 s100, s101, {KS.bit_length() - 1}', 's_lshl_b32 s100, s100, 3', f's_and_b32 s101, s101, {KS - 1}            // split s101',
        f's_and_b32 s{sTmp}, s13, 7', f's_add_u32 s100, s100, s{sTmp}                 // wg\''] if KS > 1 else []),
     *({'id': [f's_mov_b32 s{sT}, {sWG}                            // tile = workgroup id'] if NTN == 1 else
              [f's_lshr_b32 s{sT}, {sWG}, {NTN.bit_length() - 1}', f's_and_b32 s{sN}, {sWG}, {NTN - 1}            // weight tile, token tile'],
        'xb': XBMAP,
        'x2': [f's_lshr_b32 s{sT}, s13, 1', f's_and_b32 s{sTmp}, s13, 1', f's_mul_i32 s{sTmp}, s{sTmp}, 100',
               f's_add_u32 s{sT}, s{sT}, s{sTmp}                 // tile = wg/2 + (wg%2)*100 (WGMXCC 2)'],
        'x8': [f's_lshr_b32 s{sT}, s13, 3', f's_and_b32 s{sTmp}, s13, 7', f's_mul_i32 s{sTmp}, s{sTmp}, 25',
               f's_add_u32 s{sT}, s{sT}, s{sTmp}                 // tile = wg/8 + (wg%8)*25: 25 consecutive tiles per XCD']}[TMAP]),
     f's_mov_b32 s{sG16}, {G16}',
     *([f's_and_b32 s{sT}, s{sT}, ~{int(opt.get("XA", 4)) - 1}            // diagnostic wsame: one weight block per XCD block'] if 'wsame' in DBG else []),
     f'v_and_b32 v3, 63, v0', f'v_lshlrev_b32 v{vA}, 4, v3                 // 16*l',
     # SrdA = A + (MT/16*tile + I*w)*16K
     f's_lshl_b32 s{sTmp}, s{sT}, {(MT // 16).bit_length() - 1}', f's_lshl_b32 s{sTmp + 1}, s{sW}, {I.bit_length() - 1}', f's_add_u32 s{sTmp}, s{sTmp}, s{sTmp + 1}',
     *([f's_mov_b32 s72, {2 * G16}', f's_mov_b32 s73, {3 * G16}'] if I > 2 else []),
     f's_mul_hi_u32 s{sTmp + 1}, s{sTmp}, {G16}', f's_mul_i32 s{sTmp}, s{sTmp}, {G16}',
     f's_add_u32 s{sA}, s10, s{sTmp}', f's_addc_u32 s{sA + 1}, s11, s{sTmp + 1}',
     *([f's_mul_i32 s{sTmp}, s101, {16 * KL}', f's_add_u32 s{sA}, s{sA}, s{sTmp}', f's_addc_u32 s{sA + 1}, s{sA + 1}, 0            // split K offset'] if KS > 1 else []),
     f's_mov_b32 s{sA + 2}, 0xffffffff', f's_mov_b32 s{sA + 3}, {SRD3}')
if ROT:   # rotation rb = (token tile + 2 * weight tile) % (NT/2) K256 blocks (x % NB via a multiply-shift, exact for x < 3000)
    NB_ = NT // 2
    emit(f's_lshl_b32 s98, s{sT}, 1', *([f's_add_u32 s98, s98, s{sN}'] if NTN > 1 else []), f's_mul_i32 s99, s98, {-(-65536 // NB_)}', 's_lshr_b32 s99, s99, 16',
         f's_mul_i32 s99, s99, {NB_}', 's_sub_u32 s98, s98, s99                  // rb',
         's_mul_i32 s80, s98, 4096', 's_mul_i32 s96, s98, 256', 's_mul_i32 s93, s98, 256',
         f's_mov_b32 s78, s{sA}', f's_mov_b32 s79, s{sA + 1}', f's_add_u32 s{sA}, s78, s80', f's_addc_u32 s{sA + 1}, s79, 0')
pro_w = []
for t in range(D):
    pro_w += w_loads(t)
if PRO.startswith('W'):
    put(pro_w)                       # kernarg-preload-loads: weights before the kernel-argument wait
emit(  # lane/wave addressing (VALU, overlaps the s_load)
    'v_and_b32 v3, 15, v0', 'v_lshrrev_b32 v13, 4, v0', 'v_and_b32 v13, 3, v13          // g = l/16',
    f'v_lshlrev_b32 v{vB}, 5, v{vA}                  // placeholder', 
    f's_lshl_b32 s{sTmp}, s{sW}, 5', f'v_add_u32 v{vB}, s{sTmp}, v3                // token 32w + l%16',
    f'v_mul_u32_u24 v{vB}, {K}, v{vB}', f'v_lshl_add_u32 v{vB}, v13, 4, v{vB}           // + 16g',
    f's_lshl_b32 s{sMB}, s{sW}, {(32 * TN * (2 if R2 else 1)).bit_length() - 1}                   // B LDS-DMA wave base {32 * TN * (2 if R2 else 1)}*w')
if R2:   # copy lane offsets: row 32w + 4k + l/16 (k % 4), chunk (l%16) ^ (4k + l/16); read bases: pair stage ps, half h, chunk set q
    # temporaries v38 = g, v39 = l%16, v36 (the read bases v[6..6+2S) overlap v12/v13)
    emit('v_mov_b32 v38, v13                           // g', 'v_and_b32 v39, 15, v0                        // l%16', f's_lshl_b32 s{sTmp}, s{sW}, 5')
    for k4 in range(4):
        emit(f'v_add_u32 v3, {4 * k4}, v38                     // row_in = 4k + l/16', 'v_xor_b32 v36, v3, v39                       // chunk' if 'noswz' not in DBG else 'v_mov_b32 v36, v39',
             f'v_add_u32 v3, s{sTmp}, v3', f'v_mul_u32_u24 v{vB2[k4]}, {K}, v3', f'v_lshl_add_u32 v{vB2[k4]}, v36, 4, v{vB2[k4]}')
    emit(f's_mov_b32 s70, {16 * K}')
    for i_ in range(S):
        ps_, h_ = divmod(i_, 2)
        for q in range(2):
            emit(f'v_or_b32 v3, {8 * h_ + 4 * q}, v38', 'v_xor_b32 v3, v3, v39' if 'noswz' not in DBG else 's_nop 0', 'v_lshlrev_b32 v3, 4, v3', f'v_lshl_add_u32 v3, v39, 8, v3',
                 f'v_add_u32 v{vR[i_][q]}, {ps_ * 2 * STG}, v3')
elif BL == 'row':
    emit('v_and_b32 v3, 7, v0', 'v_lshrrev_b32 v12, 3, v0', 'v_and_b32 v12, 7, v12          // l/8',
         'v_xor_b32 v3, v3, v12                       // chunk (l%8)^(l/8)', f's_lshl_b32 s{sTmp}, s{sW}, {(TN // 4).bit_length() - 1}',
         f'v_add_u32 v12, s{sTmp}, v12', f'v_mul_u32_u24 v{vB}, {K}, v12', f'v_lshl_add_u32 v{vB}, v3, 4, v{vB}')
    for k in range(1, 4):
        emit(f's_mov_b32 s{68 + k}, {8 * K * k}')
    emit('v_and_b32 v3, 7, v0', 'v_xor_b32 v3, v3, v13                       // c0 = g ^ (l%8)',
         'v_and_b32 v12, 15, v0', 'v_lshlrev_b32 v12, 7, v12                    // 128*(l%16)', 'v_lshl_add_u32 v3, v3, 4, v12')
    for s_ in range(S):
        emit(f'v_add_u32 v{vR[s_][0]}, {s_ * STG}, v3', f'v_xor_b32 v{vR[s_][1]}, 64, v{vR[s_][0]}')
else:
    for s_ in range(S):
        emit(f'v_add_u32 v{vR[s_][0]}, {s_ * STG}, v{vA}')
emit('v_and_b32 v3, 63, v0', 'v_lshlrev_b32 v3, 2, v3                       // 4*l')
if SC == 'pre':
    emit(*([f's_lshl_b32 s{sTmp}, s{sW}, 8', 'v_bfe_u32 v36, v0, 4, 2', f'v_add_u32 v{vSA}, {PA}, v36           // compact: PA + 256 w + l/16'] if CS else
           [f's_mul_i32 s{sTmp}, s{sW}, {GW * KP}', f'v_add_u32 v{vSA}, {PA}, v3']), f'v_add_u32 v{vSA}, s{sTmp}, v{vSA}',
         f'v_add_u32 v{vSB}, {PB}, v3')
else:
    emit(f'v_mov_b32 v{vSA}, v3', f'v_mov_b32 v{vSB}, v3', 's_mov_b32 s68, 4096')
    for q in range(4):
        emit(f's_mov_b32 s{60 + q}, {K * q}', f's_mov_b32 s{64 + q}, {K * q + 4096}')
emit('s_waitcnt lgkmcnt(0)')
if not PRO.startswith('W'):
    put(pro_w)
if NTN > 1:   # coverage: token tile sN: activation base + 128 sN K, token-scale base + 4 sN K
    emit(f's_mul_i32 s{sTmp}, s{sN}, {TN * K}', f's_add_u32 s18, s18, s{sTmp}', f's_addc_u32 s19, s19, 0',
         f's_mul_i32 s{sTmp}, s{sN}, {TG * K}', f's_add_u32 s20, s20, s{sTmp}', f's_addc_u32 s21, s21, 0')
if ROT:
    emit('s_mov_b32 s94, s18', 's_mov_b32 s95, s19', 's_add_u32 s18, s94, s96', 's_addc_u32 s19, s95, 0')
if KS > 1:   # midgap: split K offset s*KL on the activation, weight-scale and token-scale bases (num_records reduced to match)
    emit(f's_mul_i32 s{sTmp}, s101, {KL}', f's_add_u32 s18, s18, s{sTmp}', f's_addc_u32 s19, s19, 0',
         *([f's_mul_i32 s{sTmp + 1}, s101, {KL // 32}', f's_add_u32 s16, s16, s{sTmp + 1}'] if CS else [f's_add_u32 s16, s16, s{sTmp}']), f's_addc_u32 s17, s17, 0', f's_add_u32 s20, s20, s{sTmp}', f's_addc_u32 s21, s21, 0')
if 'aseq' in DBG:
    emit('s_mov_b32 s88, s18', 's_mov_b32 s89, s19', f's_mov_b32 s90, {TN * K}', f's_mov_b32 s91, {SRD3}')
emit(f's_mov_b32 s{sB}, s18', f's_mov_b32 s{sB + 1}, s19', f's_mov_b32 s{sB + 2}, {TN * K}', f's_mov_b32 s{sB + 3}, {SRD3}',
     # weight scales: group 4*tile + w (SC=tile: per wave; SC=pre: per wave its own group, 6 KB)
     f's_mul_i32 s{sTmp}, s{sT}, {MT // 32}', f's_mul_i32 s{sTmp + 1}, s{sW}, {GW}', f's_add_u32 s{sTmp}, s{sTmp}, s{sTmp + 1}', f's_mul_i32 s{sTmp}, s{sTmp}, {K // 32 if CS else K}',
     f's_add_u32 s{sSA}, s16, s{sTmp}', f's_addc_u32 s{sSA + 1}, s17, 0', f's_mov_b32 s{sSA + 2}, {GW * K // 32 if CS else GW * K}', f's_mov_b32 s{sSA + 3}, {SRD3}',
     f's_mov_b32 s{sSB}, s20', f's_mov_b32 s{sSB + 1}, s21', f's_mov_b32 s{sSB + 2}, {TG * K}', f's_mov_b32 s{sSB + 3}, {SRD3}')
if KS > 1:
    emit(f's_mul_i32 s{sTmp + 3}, s101, {KL}', f's_sub_u32 s{sB + 2}, s{sB + 2}, s{sTmp + 3}', f's_sub_u32 s{sSB + 2}, s{sSB + 2}, s{sTmp + 3}',
         *([f's_mul_i32 s{sTmp + 3}, s101, {KL // 32}'] if CS else []), f's_sub_u32 s{sSA + 2}, s{sSA + 2}, s{sTmp + 3}')
pro_p = []
if SC == 'pre':
    # weight panel: wave w loads its own 6 KB (6 x 1 KB); token panel: wave w loads group w (6 x 1 KB)
    emit(f's_mul_i32 s{sTmp + 2}, s{sW}, {K}', f's_lshl_b32 s{sTmp + 3}, s{sW}, 0', f's_mul_i32 s{sTmp + 1}, s{sW}, {GW * KP}')
    if KP != K:
        emit(f's_mul_i32 s{sTmp + 4}, s{sW}, {KP}')   # token panel LDS offset of wave w (pitch KP)
    if TN == 128:
        emit(f's_add_u32 s{sSB}, s{sSB}, s{sTmp + 2}', f's_addc_u32 s{sSB + 1}, s{sSB + 1}, 0', f's_mov_b32 s{sSB + 2}, {K}')
        if KS > 1:
            emit(f's_mul_i32 s{sTmp + 3}, s101, {KL}', f's_sub_u32 s{sSB + 2}, s{sSB + 2}, s{sTmp + 3}')
    else:   # m4096mid TN=64: (group, 1 KB chunk) pairs p = w + 4i, group p // KC, chunk p % KC (SB SRD covers the tile's TG groups)
        assert KC & (KC - 1) == 0
        lk_ = KC.bit_length() - 1
    def pdst(kk_):   # midgap PSTR: chunk kk_ > 0 deferred into the loop (tag = first K tile that needs it)
        if PSTR < 0 or kk_ == 0:
            return pro_p, -1
        it_ = max(1, 8 * kk_ - PSTR); assert it_ < NT
        return DEFER.setdefault(it_, []), 8 * kk_
    if CS:   # compact weight scales: wave w's 32-row group row (K/32 bytes) -> LDS PA + 256 w, one dword LDS-DMA (4*lane)
        emit('v_and_b32 v35, 63, v0', 'v_lshlrev_b32 v35, 2, v35                    // 4*l (compact panel)', f's_lshl_b32 s{sTmp + 1}, s{sW}, 8')
        pro_p.append(vm('P', -1, [f's_add_u32 m0, s{sTmp + 1}, {PA}', f'buffer_load_dword v35, s[{sSA}:{sSA + 3}], 0 offen offset:0 lds   // SA compact row']))
    for k in range(KC * GW):
        # m4096mid fix: weight-scale group gg = k // KC of a wave starts at gg*K in global memory and at gg*KP in LDS
        # (the coverage copy used 1024*k for both, wrong for RW=64 when K % 1024 != 0)
        gg_, kk_ = divmod(k, KC)
        if not CS:
            dl_, tg_ = pdst(kk_)
            dl_.append(vm('P', tg_, [f's_mov_b32 s{sTmp + 3}, {gg_ * K + 1024 * kk_}', f's_add_u32 m0, s{sTmp + 1}, {PA + gg_ * KP + 1024 * kk_}',
                                     f'buffer_load_dwordx4 v{vA}, s[{sSA}:{sSA + 3}], s{sTmp + 3} offen offset:0 lds   // SA panel {k}']))
        if k >= KC or TN != 128:
            continue
        dl_, tg_ = pdst(k)
        dl_.append(vm('P', tg_, [*([f's_mov_b32 s{sTmp + 3}, {1024 * k}'] if (CS or PSTR >= 0) else []), f's_add_u32 m0, s{sTmp + 2 if KP == K else sTmp + 4}, {PB + 1024 * k}',
                                 f'buffer_load_dwordx4 v{vA}, s[{sSB}:{sSB + 3}], s{sTmp + 3} offen offset:0 lds   // SB panel {k}']))
    if TN != 128:
        for i_ in range(TG * KC // 4):
            pro_p.append(vm('P', -1, [f's_add_u32 s76, s{sW}, {4 * i_}', f's_lshr_b32 s74, s76, {lk_}', f's_and_b32 s75, s76, {KC - 1}',
                                      f's_mul_i32 s76, s74, {K}', f's_lshl_b32 s77, s75, 10', f's_add_u32 s76, s76, s77          // source g*K + 1024*kk',
                                      f's_mul_i32 s74, s74, {KP}', f's_add_u32 s74, s74, s77', f's_add_u32 m0, s74, {PB}          // LDS PB + g*KP + 1024*kk',
                                      f'buffer_load_dwordx4 v{vA}, s[{sSB}:{sSB + 3}], s76 offen offset:0 lds   // SB panel pair w+{4 * i_}']))
pro_b = []
for t in range(min(S - 1 + LRP, NT)):
    pro_b += b_loads(t)
pro_c = []
if SC == 'tile':
    for b in range((D - 1) // 2 + 1):
        pro_c += sc_loads(b)
for ch in PRO:
    if ch == 'P':
        put(pro_p + pro_c)
    elif ch == 'B':
        put(pro_b)
    elif ch == 'W' and not PRO.startswith('W'):
        pass
# MFMA tile 0 uses C = 0: no accumulator zeroing
if LRP:
    n0 = sim.vmcnt(lambda k, tt: (k == 'B' and tt <= 0) or k in 'PC' and tt <= 0)
    emit(f's_waitcnt vmcnt({n0})', 's_barrier')
    code.extend(reads(0))


# ---------------------------------------------------------------- K loop (fully unrolled)
def spread(ops, n_m, start, every):
    """slots: list per MFMA index of ops placed after it"""
    slots = [[] for _ in range(n_m)]
    for k, op in enumerate(ops):
        m = min(start + k * every, n_m - 1)
        slots[m].append(op)
    return slots


for t in range(NT):
    code.append(f'/* K tile {t} */')
    w, b, c = iter_loads(t)
    rt = t + 1 if LRP else t
    rd = reads(rt) if rt < NT else []
    if LRP:
        n = sim.vmcnt(lambda k, tt: (k == 'B' and tt <= t + 1) or (k == 'P' and tt <= t + 1))
        code.append(f's_waitcnt vmcnt({n}) lgkmcnt(0)')
        if t + 1 < NT:
            code.append('s_barrier')
    else:
        n = sim.vmcnt(lambda k, tt: (k == 'B' and tt <= t) or (k == 'P' and tt <= t))
        code.append(f's_waitcnt vmcnt({n})')
        code.append('s_barrier')
    groups = {'W': w + c, 'B': b}
    for ch in PRE:
        if ch == 'R':
            code.extend(rd)
        else:
            put(groups[ch])
    mf = mfmas(t, range(J // 2) if t >= NT - TAIL else None)   # TAIL: token half 0 only
    # weights of tile t (and SC=tile scales) before the first MFMA
    nw = sim.vmcnt(lambda k, tt: (k == 'W' and tt <= t) or (k == 'C' and tt <= t // 2) or (k == 'P' and tt <= t + 1) or (k == 'B' and tt <= t))
    code.append(f's_waitcnt vmcnt({nw})' + ('' if LRP or 'R' not in PRE or LGKM == 'fine' else ' lgkmcnt(0)'))
    slots = [[] for _ in mf]
    lds_ops = []
    for ch in INTER:
        if ch == 'R':
            for m in range(len(mf)):
                slots[m] += [(None, None, [x]) for x in rd[RPM * m:RPM * (m + 1)]]
            rest = rd[RPM * len(mf):]
            slots[-1] += [(None, None, [x]) for x in rest]
        else:
            lds_ops += groups[ch]
    sp = spread(lds_ops, len(mf), LSTART, LEVERY)
    for m in range(len(mf)):
        slots[m] = sp[m] + slots[m] if LFIRST else slots[m] + sp[m]
    nreads = len(rd) if (not LRP and 'R' in PRE) else 0
    if TS and t == 0:
        code.append('s_memrealtime s[82:83]  // tstamp first MFMA')
    for m, ins in enumerate(mf):
        if not LRP and LGKM == 'fine' and 'R' in PRE and m % 2 == 0:
            j = m // 2   # reads after token block j's two: 2*(7-j); scale reads come first
            code.append(f's_waitcnt lgkmcnt({min(15, 2 * (7 - j))})')
        code.append(ins)
        put(slots[m])
    for ch in 'WB':
        if ch not in PRE and ch not in INTER:
            put(groups[ch])
    if 'R' not in PRE and 'R' not in INTER:
        code.extend(rd)

# ---------------------------------------------------------------- epilogue
if TS and not TAIL:
    emit('s_memrealtime s[84:85]  // tstamp last MFMA')
if RW != 32 or TAIL or KS > 1:
    assert STORE == 'stage'
    NCH, RPK, CPR = TN * MT // 2048, 2048 // MT, MT // 8   # chunks per lane, token rows per chunk round, chunks per row
    nt = (' ' + opt['STP'].replace('_', ' ')) if opt.get('STP') else (' nt' if NTD else '')
    sh = CPR.bit_length() - 1
    EG, ET = (38, 39) if TAIL else (13, 12)   # m4096mid: tail mode keeps v12/v13 (stage read bases) intact for the re-reads
    setup = [f'v_lshrrev_b32 v{EG}, 4, v0', f'v_and_b32 v{EG}, 3, v{EG}',
             *([f's_mul_i32 s{sTmp}, s{sN}, {2 * TN * M}', f's_add_u32 s24, s24, s{sTmp}', f's_addc_u32 s25, s25, 0'] if NTN > 1 else []),
             f's_add_u32 s{sD}, s24, 0', f's_addc_u32 s{sD + 1}, s25, 0', f's_lshl_b32 s{sTmp}, s{sT}, {(2 * MT).bit_length() - 1}',
             f's_add_u32 s{sD}, s{sD}, s{sTmp}', f's_addc_u32 s{sD + 1}, s{sD + 1}, 0', f's_mov_b32 s{sD + 2}, 0xffffffff',
             f's_mov_b32 s{sD + 3}, {SRD3}']
    waddr = ['v_and_b32 v3, 15, v0', f'v_mul_u32_u24 v{vW}, {P}, v3', f'v_lshl_add_u32 v{vW}, v{EG}, 3, v{vW}',
             f's_mul_i32 s{sTmp}, s{sW}, {2 * RW}', f'v_add_u32 v{vW}, s{sTmp}, v{vW}            // n*P + 2*(RW*w + 4g)']
    raddr = [f'v_lshrrev_b32 v3, {sh}, v0', f'v_and_b32 v{ET}, {CPR - 1}, v0', f'v_mul_u32_u24 v{vRd}, {P}, v3', f'v_lshl_add_u32 v{vRd}, v{ET}, 4, v{vRd}',
             f'v_mul_u32_u24 v{vD}, {M * 2}, v3', f'v_lshl_add_u32 v{vD}, v{ET}, 4, v{vD}'] + [f's_mov_b32 s{60 + k}, {RPK * k * M * 2}' for k in range(NCH)]

    def conv(js):
        out = []
        for j in js:
            for i in range(I):
                a_ = ACC + (I * j + i) * 4; cv = CV + (I * j + i) * 2
                if ACCK == 'v':
                    out += [f'v_cvt_pk_bf16_f32 v{cv}, v{a_}, v{a_ + 1}', f'v_cvt_pk_bf16_f32 v{cv + 1}, v{a_ + 2}, v{a_ + 3}']
                    continue
                out += [*[f'v_accvgpr_read_b32 v{TMPV + r}, a{a_ + r}' for r in range(4)],
                        f'v_cvt_pk_bf16_f32 v{cv}, v{TMPV}, v{TMPV + 1}', f'v_cvt_pk_bf16_f32 v{cv + 1}, v{TMPV + 2}, v{TMPV + 3}']
        return out

    def writes(js, jo=0, va=vW):   # m4096mid: rows relative to token block jo, address register va
        return [f'ds_write_b64 v{va}, v[{CV + (I * j + i) * 2}:{CV + (I * j + i) * 2 + 1}] offset:{16 * (j - jo) * P + 32 * i}' for j in js for i in range(I)]

    def rdst(ks, ko=0, va=vRd):
        out = [f'ds_read_b128 v[{CV + 4 * k}:{CV + 4 * k + 3}], v{va} offset:{RPK * (k - ko) * P}' for k in ks]
        for n_, k in enumerate(ks):
            if 'noST' in DBG:   # m4096mid diagnostic (RW > 32): LDS staging kept, global stores dropped
                continue
            out += [f's_waitcnt lgkmcnt({min(15, len(ks) - 1 - n_)})',
                    f'buffer_store_dwordx4 v[{CV + 4 * k}:{CV + 4 * k + 3}], v{vD}, s[{sD}:{sD + 3}], s{60 + k} offen offset:0{nt}']
        return out

    if TAIL:
        # tail-overlap: half 0 (tokens 0..TN/2-1) of the last TAIL tiles was done in the loop; here the half-1 MFMAs of those
        # tiles run with the half-0 epilogue (conversion, LDS staging in a region after the scale panels, stores) spread over them.
        # Weights of the TAIL tiles are still in registers (NW >= TAIL); half-1 activation operands of tiles before NT-2 are
        # re-read from their (intact, TAIL <= S) LDS stages into the half-0 operand registers of RB[0] / RB[1] alternately.
        H0, H1 = range(J // 2), range(J // 2, J); KH = NCH // 2
        OFF0 = (PB + TG * KP + 15) // 16 * 16
        base0 = OFF0; base1 = OFF0 if OFF0 + TN * P <= 163840 else -(TN // 2) * P   # half 1 rows after half 0, or in region 0
        assert OFF0 + (TN // 2) * P <= 163840 and base1 + TN * P <= 163840
        LDS = max(LDS, base1 + TN * P, OFF0 + (TN // 2) * P)
        tiles = list(range(NT - TAIL, NT)); mB, rr, q = [], {}, 0
        for tt in tiles:
            if tt < NT - 2:   # re-read half-1 operands of tile tt into the half-0 slots of RB[q]
                st = tt % S
                assert not set(vR[st]) & {3, vW, vRd, vD, EG, ET}, ('epilogue registers alias a re-read stage base', tt, vR[st])
                rr[tt] = [f'ds_read_b128 a[{RB[q] + 8 * (j - J // 2) + 4 * qq}:{RB[q] + 8 * (j - J // 2) + 4 * qq + 3}], v{vR[st][qq]} offset:{2048 * j}   // re-read B({tt}) j{j} q{qq}'
                          for j in H1 for qq in range(2)]
                mfs = mfmas(tt, H1)
                fixed_ = []
                for x in mfs:
                    m_ = re.search(r', a\[(\d+):(\d+)\], ', x)
                    a0 = int(m_.group(1)); j_ = (a0 - RB[tt % 2]) // 8
                    na = RB[q] + 8 * (j_ - J // 2)
                    fixed_.append(x.replace(f', a[{a0}:{a0 + 7}], ', f', a[{na}:{na + 7}], '))
                mB.append(('R', tt, rr[tt])); mB.append(('M', tt, fixed_)); q ^= 1
            else:
                mB.append(('M', tt, mfmas(tt, H1)))
        ops = (['s_nop 7', 's_nop 7', 's_nop 7'] + setup + conv(H0) + waddr + [f'v_add_u32 v{vW}, {base0}, v{vW}'] + writes(H0) + raddr
               + [f'v_add_u32 v{vRd}, {base0}, v{vRd}', 's_waitcnt lgkmcnt(0)', 's_barrier'] + rdst(range(KH)))
        d1w = base1 - base0 + 16 * (J // 2) * P; d1r = base1 - base0 + RPK * KH * P   # register values stay >= 0 (row TN/2 of the half-1 staging)
        if 'midst' in DBG:   # diagnostic (wrong output): the half-0 epilogue (conversion, staging, stores) at the top of K tile NT//2
            k0 = code.index(f'/* K tile {NT // 2} */') + 1
            # the store offsets s60.. overlap the activation (s69..s71) and weight (s72, s73) load offsets: restore them
            rest_ = [f's_mov_b32 s{68 + k}, {8 * K * k}' for k in range(1, 4)] + ([f's_mov_b32 s72, {2 * G16}', f's_mov_b32 s73, {3 * G16}'] if I > 2 else [])
            code[k0:k0] = ops + ['s_waitcnt lgkmcnt(0)'] + rest_
            ops = []
        nmf = sum(len(x[2]) for x in mB if x[0] == 'M'); per = -(-len(ops) // nmf); k_ = 0
        emit('/* tail-overlap: half 1 MFMAs with the half-0 epilogue */')
        pend = []
        for n_, (kind, tt, xs) in enumerate(mB):
            if kind == 'R':
                if n_ == 0:
                    emit(*xs)          # first re-read tile: reads before any MFMA of phase B
                else:
                    pend = xs          # later re-read tiles: interleaved into the previous tile's MFMAs (below)
                continue
            if any(k_[0] == 'R' and k_[1] == tt for k_ in mB):
                emit('s_waitcnt lgkmcnt(0)')
            nxt = next((y for y in mB[n_ + 1:n_ + 2] if y[0] == 'R'), None)
            rdn = list(nxt[2]) if nxt else []
            if nxt:
                mB[n_ + 1] = ('R', nxt[1], [])   # issued here instead
            rpm = -(-len(rdn) // len(xs)) if rdn else 0
            for m, ins in enumerate(xs):
                emit(ins, *rdn[rpm * m: rpm * (m + 1)], *ops[per * k_: per * (k_ + 1)]); k_ += 1
        assert per * k_ >= len(ops)
        if TS:
            emit('s_memrealtime s[84:85]  // tstamp last MFMA')
        emit('/* epilogue half 1 */', 's_nop 7', 's_nop 7', 's_nop 7', *conv(H1),
             *(['s_barrier                                   // every wave done with the re-reads (half-1 staging in region 0)'] if base1 < OFF0 else []),
             f'v_add_u32 v17, {d1w}, v{vW}', f'v_add_u32 v18, {d1r}, v{vRd}',
             *writes(H1, J // 2, 17), 's_waitcnt lgkmcnt(0)', 's_barrier', *rdst(range(KH, NCH), KH, 18), 's_endpgm')
    elif KS > 1:
        # midgap split-exchange (data-flag split exchange, round8/m128c, for KS = 2): split s reduces token half s. It stores the
        # encoded FP32 partial (bits + 1, unsigned saturation: no stored word is 0) of the other half into its slot of the
        # zero-invariant workspace (AddressWS: (wg' * 2 + writer) * SLOT + wave * WAVEB + block * 1 KB + 16 * lane), polls the
        # peer's slot for its own half (TCP-bypassing sc0 sc1 loads) until every dword is non-zero, decodes, adds (own + peer;
        # FP32 addition is commutative, so both orders give the same bits), resets the slots it read to 0, and stages and stores
        # its own half of the BF16 tile.
        assert KS == 2 and TN == 128 and not ROT
        HB = I * J // 2; WAVEB = 1024 * HB; SLOT = 4 * WAVEB
        ENC, POLL, ZR = 40, 40 + 4 * HB, 204 if ACCK == 'a' else 156
        assert POLL + 4 * min(HB, 8) <= (136 if ACCK == 'a' else 156) and (ACCK == 'v' or ZR + 3 < 256)
        soff = ['0', 's26', 's27', 's83']
        XST = (' ' + opt.get('XST', 'sc0_sc1').replace('_', ' ')) if opt.get('XST', 'sc0_sc1') else ''   # partial-store cache bits
        XLD = (' ' + opt.get('XLD', 'sc0_sc1').replace('_', ' ')) if opt.get('XLD', 'sc0_sc1') else ''   # poll-load cache bits
        XRS = (' ' + opt.get('XRS', '').replace('_', ' ')) if opt.get('XRS', '') else ''          # reset-store cache bits
        exch_setup = ['s_load_dwordx2 s[76:77], s[0:1], 136             // AddressWS', 's_mov_b32 s26, 4096', 's_mov_b32 s27, 8192', 's_mov_b32 s83, 12288',
                      f's_lshl_b32 s{sTmp}, s100, 1', f's_add_u32 s{sTmp + 1}, s{sTmp}, s101', f's_mul_i32 s{sTmp + 1}, s{sTmp + 1}, {SLOT}',
                      f's_mul_i32 s{sTmp + 2}, s{sW}, {WAVEB}', f's_add_u32 s{sTmp + 1}, s{sTmp + 1}, s{sTmp + 2}          // own slot',
                      f's_sub_u32 s{sTmp + 3}, 1, s101', f's_add_u32 s{sTmp + 3}, s{sTmp}, s{sTmp + 3}', f's_mul_i32 s{sTmp + 3}, s{sTmp + 3}, {SLOT}',
                      f's_add_u32 s{sTmp + 3}, s{sTmp + 3}, s{sTmp + 2}          // peer slot', 's_waitcnt lgkmcnt(0)',
                      f's_add_u32 s96, s76, s{sTmp + 3}', 's_addc_u32 s97, s77, 0', f's_add_u32 s76, s76, s{sTmp + 1}', 's_addc_u32 s77, s77, 0',
                      f's_mov_b32 s78, {WAVEB}', f's_mov_b32 s79, {SRD3}', f's_mov_b32 s98, {WAVEB}', f's_mov_b32 s99, {SRD3}',
                      f'v_mov_b32 v{ZR}, 0', f'v_mov_b32 v{ZR + 1}, 0', f'v_mov_b32 v{ZR + 2}, 0', f'v_mov_b32 v{ZR + 3}, 0']
        XP = opt.get('XP', 'data')   # data: data-flag exchange (zero-invariant data slots); flag: plain partials + a per-wave ready flag
        FV, FL = (208, 209) if ACCK == 'a' else (152, 153)
        if XP == 'flag':   # flags: zero-invariant region at WS + 15 MiB, 64 B per (wg', writer, wave); s93 own, s94 peer flag offset
            k_ = exch_setup.index('s_waitcnt lgkmcnt(0)') + 1   # flag SRD from the unmodified WS base (before the slot offsets)
            exch_setup[k_:k_] = [f's_add_u32 s88, s76, {15 << 20}', 's_addc_u32 s89, s77, 0', f's_mov_b32 s90, {1 << 20}', f's_mov_b32 s91, {SRD3}']
            exch_setup[exch_setup.index('s_waitcnt lgkmcnt(0)'):exch_setup.index('s_waitcnt lgkmcnt(0)')] = [
                f's_add_u32 s93, s{sTmp}, s101', 's_lshl_b32 s93, s93, 2', f's_add_u32 s93, s93, s{sW}', 's_lshl_b32 s93, s93, 6          // own flag',
                f's_sub_u32 s94, 1, s101', f's_add_u32 s94, s{sTmp}, s94', 's_lshl_b32 s94, s94, 2', f's_add_u32 s94, s94, s{sW}', 's_lshl_b32 s94, s94, 6          // peer flag']
            assert (224 * 4 * 64) < (1 << 20)

        def accr(a_, r):
            return [f'v_accvgpr_read_b32 v{r + q}, a{a_ + q}' for q in range(4)] if ACCK == 'a' else [f'v_mov_b32 v{r + q}, v{a_ + q}' for q in range(4)]

        def path(sp):
            own = list(range(sp * J // 2, (sp + 1) * J // 2)); oth = list(range((1 - sp) * J // 2, (2 - sp) * J // 2))
            out = [f'/* split {sp}: store the encoded partial of token half {1 - sp}, reduce half {sp} */']
            for n, (j, i) in enumerate((j, i) for j in oth for i in range(I)):
                r = ENC + 4 * n; a_ = ACC + (I * j + i) * 4
                out += accr(a_, r) + ([f'v_add_u32_e64 v{r + q}, v{r + q}, 1 clamp' for q in range(4)] if XP == 'data' else [])
                out.append(f'buffer_store_dwordx4 v[{r}:{r + 3}], v{vA}, s[76:79], {soff[n // 4]} offen offset:{1024 * (n % 4)}{XST}   // partial block {n}')
            blk = [(j, i) for j in own for i in range(I)]
            if 'xack' in DBG:   # diagnostic timestamps: partial stores acknowledged (s80, record hw slot); poll rounds of batch 0 (s95, xcc slot)
                out += ['s_waitcnt vmcnt(0)', 's_memrealtime s[80:81]']
            if XP == 'flag' and 'nopoll' not in DBG:   # partials acknowledged -> ready flag; wait for the peer's flag
                XFL = (' ' + opt['XFL'].replace('_', ' ')) if opt.get('XFL') else ''
                out += ['s_waitcnt vmcnt(0)                          // partial stores acknowledged (in L2)', f'v_mov_b32 v{FV}, 1',
                        f'buffer_store_dword v{FV}, off, s[88:91], s93{XFL}   // ready flag',
                        f's_mov_b32 s{sTmp + 4}, 400000', f'label_f{sp}:', f'buffer_load_dword v{FL}, off, s[88:91], s94{XLD}   // poll peer flag',
                        's_waitcnt vmcnt(0)', f'v_cmp_eq_u32 vcc, 0, v{FL}', f's_sub_u32 s{sTmp + 4}, s{sTmp + 4}, 1', f's_cbranch_scc1 label_f{sp}_go',
                        f's_cbranch_vccnz label_f{sp}', f'label_f{sp}_go:']
            if 'nopoll' in DBG:   # diagnostic (wrong output, leaves the workspace dirty): partial stores, no poll/add/reset
                out += conv(own)
                blk = []
            for b0 in range(0, len(blk), 8):
                bb = blk[b0:b0 + 8]; lab = f'label_x{sp}_{b0}'
                out.append(f's_mov_b32 s{sTmp + 4}, 200000                  // poll bound (no hang on a protocol error)')
                out.append(f'{lab}:')
                if opt.get('XINV'):   # midgap: invalidate the CU's vector L1 before the poll loads (XINV=sc0), so plain loads read L2
                    out.append('buffer_inv ' + opt['XINV'].replace('_', ' '))
                for m, _ in enumerate(bb):
                    n = b0 + m
                    out.append(f'buffer_load_dwordx4 v[{POLL + 4 * m}:{POLL + 4 * m + 3}], v{vA}, s[96:99], {soff[n // 4]} offen offset:{1024 * (n % 4)}{XLD}   // poll block {n}')
                rr = [POLL + k for k in range(4 * len(bb))]
                if XP == 'flag':
                    out += ['s_waitcnt vmcnt(0)']
                else:
                  out += ['s_waitcnt vmcnt(0)', f'v_min_u32 v{ZR + 4 if ACCK == "a" else 152}, v{rr[0]}, v{rr[1]}'] + [f'v_min_u32 v{ZR + 4 if ACCK == "a" else 152}, v{ZR + 4 if ACCK == "a" else 152}, v{r}' for r in rr[2:]]
                  out += [f'v_cmp_eq_u32 vcc, 0, v{ZR + 4 if ACCK == "a" else 152}             // a dword not written yet?', f's_sub_u32 s{sTmp + 4}, s{sTmp + 4}, 1',
                          f's_cbranch_scc1 {lab}_go', f's_cbranch_vccnz {lab}', f'{lab}_go:']
                if 'xack' in DBG and b0 == 0:
                    out += [f's_sub_u32 s95, 200000, s{sTmp + 4}']
                for m, (j, i) in enumerate(bb):
                    n = b0 + m; a_ = ACC + (I * j + i) * 4; cv = CV + (I * j + i) * 2; pr = POLL + 4 * m
                    out += [f'v_add_u32 v{pr + q}, -1, v{pr + q}' for q in range(4)] if XP == 'data' else []
                    if ACCK == 'a':
                        out += accr(a_, TMPV) + [f'v_pk_add_f32 v[{TMPV}:{TMPV + 1}], v[{TMPV}:{TMPV + 1}], v[{pr}:{pr + 1}]',
                                                 f'v_pk_add_f32 v[{TMPV + 2}:{TMPV + 3}], v[{TMPV + 2}:{TMPV + 3}], v[{pr + 2}:{pr + 3}]',
                                                 f'v_cvt_pk_bf16_f32 v{cv}, v{TMPV}, v{TMPV + 1}', f'v_cvt_pk_bf16_f32 v{cv + 1}, v{TMPV + 2}, v{TMPV + 3}']
                    else:
                        out += [f'v_pk_add_f32 v[{a_}:{a_ + 1}], v[{a_}:{a_ + 1}], v[{pr}:{pr + 1}]', f'v_pk_add_f32 v[{a_ + 2}:{a_ + 3}], v[{a_ + 2}:{a_ + 3}], v[{pr + 2}:{pr + 3}]',
                                f'v_cvt_pk_bf16_f32 v{cv}, v{a_}, v{a_ + 1}', f'v_cvt_pk_bf16_f32 v{cv + 1}, v{a_ + 2}, v{a_ + 3}']
                    if XP == 'data':
                        out.append(f'buffer_store_dwordx4 v[{ZR}:{ZR + 3}], v{vA}, s[96:99], {soff[n // 4]} offen offset:{1024 * (n % 4)}{XRS}   // reset block {n}')
            if XP == 'flag' and blk:
                out.append(f'buffer_store_dword v{ZR}, off, s[88:91], s94   // reset the peer flag (data read)')
            KH = NCH // 2
            if TS and 'xack' not in DBG:
                out.append(('s_waitcnt vmcnt(0)\n' if 'xt2' in DBG else '') + 's_memrealtime s[80:81]  // tstamp exchange done')
            out += ['s_barrier                                   // every wave done with the LDS stages', *waddr, *writes(own, own[0]), *raddr,
                    's_waitcnt lgkmcnt(0)', 's_barrier', *(['s_memrealtime s[94:95]', 's_waitcnt lgkmcnt(0)', 's_sub_u32 s95, s94, s80'] if 'xt2' in DBG else []),
                    *rdst(range(sp * KH, (sp + 1) * KH), sp * KH), 's_endpgm']
            return out
        emit('/* epilogue: split exchange */', 's_nop 7', 's_nop 7', 's_nop 7', *setup, *exch_setup,
             's_cmp_eq_u32 s101, 0', 's_cbranch_scc0 label_split1', *path(0), 'label_split1:', *path(1))
    else:
        emit('/* epilogue (RW > 32) */', 's_nop 7', 's_nop 7', 's_nop 7', *setup, *conv(range(J)),
             's_barrier                                   // every wave done with the LDS stages', *waddr, *writes(range(J)), *raddr,
             's_waitcnt lgkmcnt(0)', 's_barrier', *rdst(range(NCH)), 's_endpgm')
else:
    emit('/* epilogue */', 's_nop 7', 's_nop 7', 's_nop 7', 'v_lshrrev_b32 v13, 4, v0', 'v_and_b32 v13, 3, v13')
    if NTN > 1:
        emit(f's_mul_i32 s{sTmp}, s{sN}, {2 * TN * M}', f's_add_u32 s24, s24, s{sTmp}', f's_addc_u32 s25, s25, 0')
    emit(f's_add_u32 s{sD}, s24, 0', f's_addc_u32 s{sD + 1}, s25, 0', f's_lshl_b32 s{sTmp}, s{sT}, 8',
         f's_add_u32 s{sD}, s{sD}, s{sTmp}', f's_addc_u32 s{sD + 1}, s{sD + 1}, 0', f's_mov_b32 s{sD + 2}, 0xffffffff',
         f's_mov_b32 s{sD + 3}, {SRD3}')
    nt = (' ' + opt['STP'].replace('_', ' ')) if opt.get('STP') else (' nt' if NTD else '')
    for j in range(J):
        for i in range(2):
            a = ACC + (2 * j + i) * 4; cv = CV + (2 * j + i) * 2
            emit(f'v_cvt_pk_bf16_f32 v{cv}, v{a}, v{a + 1}', f'v_cvt_pk_bf16_f32 v{cv + 1}, v{a + 2}, v{a + 3}')
    if 'noST' in DBG:
        pass
    elif STORE == 'direct':
        # (n, m) at (n*M + m)*2: n = 16j + l%16, m = 32w + 16i + 4g (+128*tile in the SRD base)
        emit('v_and_b32 v3, 15, v0', f'v_mul_u32_u24 v{vD}, {M}, v3', f's_lshl_b32 s{sTmp}, s{sW}, 5',
             f'v_add_u32 v{vD}, s{sTmp}, v{vD}', f'v_lshl_add_u32 v{vD}, v13, 2, v{vD}', f'v_lshlrev_b32 v{vD}, 1, v{vD}')
        for j in range(8):
            emit(f's_mov_b32 s{60 + j}, {16 * j * M * 2}')
        for j in range(8):
            for i in range(2):
                cv = CV + (2 * j + i) * 2
                emit(f'buffer_store_dwordx2 v[{cv}:{cv + 1}], v{vD}, s[{sD}:{sD + 3}], s{60 + j} offen offset:{32 * i}{nt}')
    else:
        # FlyDSL store_tile: LDS tile [token n][128 weights] BF16 (pitch P), every store instruction writes 4 whole rows
        emit('s_barrier                                   // every wave done with the LDS stages',
             'v_and_b32 v3, 15, v0', f'v_mul_u32_u24 v{vW}, {P}, v3', f'v_lshl_add_u32 v{vW}, v13, 3, v{vW}',
             f's_lshl_b32 s{sTmp}, s{sW}, 6', f'v_add_u32 v{vW}, s{sTmp}, v{vW}            // n*P + 2*(32w + 4g)')
        for j in range(J):
            for i in range(2):
                cv = CV + (2 * j + i) * 2
                emit(f'ds_write_b64 v{vW}, v[{cv}:{cv + 1}] offset:{16 * j * P + 32 * i}')
        # chunk id c = k*256 + tid: n = c/16, mc = c%16
        emit('v_lshrrev_b32 v3, 4, v0', 'v_and_b32 v12, 15, v0', f'v_mul_u32_u24 v{vRd}, {P}, v3', f'v_lshl_add_u32 v{vRd}, v12, 4, v{vRd}',
             f'v_mul_u32_u24 v{vD}, {M * 2}, v3', f'v_lshl_add_u32 v{vD}, v12, 4, v{vD}')
        for k in range(J):
            emit(f's_mov_b32 s{60 + k}, {16 * k * M * 2}')
        emit('s_waitcnt lgkmcnt(0)', 's_barrier')
        for k in range(J):
            emit(f'ds_read_b128 v[{CV + 4 * k}:{CV + 4 * k + 3}], v{vRd} offset:{16 * k * P}')
        for k in range(J):
            emit(f's_waitcnt lgkmcnt({J - 1 - k})',
                 f'buffer_store_dwordx4 v[{CV + 4 * k}:{CV + 4 * k + 3}], v{vD}, s[{sD}:{sD + 3}], s{60 + k} offen offset:0{nt}')
    emit('s_endpgm')

# ---------------------------------------------------------------- assemble the file
L = open(src).read().split('\n')
md_end = L.index('.end_amdgpu_metadata')
head = L[:md_end + 2]           # through the kernel label line
assert head[-1].endswith(':') and head[-1].startswith('Cijk_'), head[-1]
h = '\n'.join(head)
h = re.sub(r'\.amdhsa_group_segment_fixed_size \d+', f'.amdhsa_group_segment_fixed_size {LDS}', h)
h = re.sub(r'\.group_segment_fixed_size: +\d+', f'.group_segment_fixed_size:   {LDS}', h)
h = re.sub(r'\.amdhsa_next_free_vgpr \d+', f'.amdhsa_next_free_vgpr {256 + (128 if RW == 32 else 256)}', h)
h = re.sub(r'\.amdhsa_accum_offset \d+', '.amdhsa_accum_offset 256', h)
h = re.sub(r'\.vgpr_count: +\d+', f'.vgpr_count:                 {256 + (128 if RW == 32 else 256)}', h)
h = re.sub(r'\.amdhsa_next_free_sgpr \d+', f'.amdhsa_next_free_sgpr {102 if KS > 1 else 100}', h)
fixed = []
for k, x in enumerate(code):
    fixed.append(x)
    if x.startswith(('s_add_u32 m0', 's_mov_b32 m0')) and k + 1 < len(code) and ' lds' in code[k + 1]:
        fixed.append('s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state')
code = fixed
if 'empty' in DBG:   # m4096mid diagnostic: empty kernel (same descriptor, LDS and registers), ends at the entry
    code = code[:code.index('label_l128_entry:') + 1] + ['s_endpgm']
if TS:   # diagnostic per-wave records (n512c tstamp.py layout): lane 0 writes 8 dwords at token row 0, bytes tile*2*MT + 32w
  # midgap KS > 1: split s writes at token row TN/2*s, and the hw-id dword holds the exchange-done time (s80)
  kl = [k for k, x in enumerate(code) if x == 's_endpgm' and k > code.index('label_l128_entry:') + 1]
  for k in reversed(kl):
    rec = ['s_waitcnt vmcnt(0)', 's_barrier                   // tstamp: every output store of the workgroup done',
           's_memrealtime s[88:89]', 's_getreg_b32 s90, hwreg(HW_REG_HW_ID)', 's_getreg_b32 s91, hwreg(HW_REG_XCC_ID)' if 'xack' not in DBG and 'xt2' not in DBG else 's_mov_b32 s91, s95', 's_waitcnt lgkmcnt(0)',
           'v_mov_b32 v200, s86', 'v_mov_b32 v201, s87', 'v_mov_b32 v202, s88', 'v_mov_b32 v203, s89',
           f'v_mov_b32 v204, s{80 if KS > 1 else 90}', 'v_mov_b32 v205, s91', 'v_mov_b32 v206, s82', 'v_mov_b32 v207, s84',
           f's_lshl_b32 s92, s{sW}, 5', *([f's_mul_i32 s93, s101, {TN // 2 * 2 * M}', 's_add_u32 s92, s92, s93'] if KS > 1 else []), 'v_mov_b32 v208, s92', 's_mov_b64 exec, 1',
           f'buffer_store_dwordx4 v[200:203], v208, s[{sD}:{sD + 3}], 0 offen offset:0',
           f'buffer_store_dwordx4 v[204:207], v208, s[{sD}:{sD + 3}], 0 offen offset:16', 's_waitcnt vmcnt(0)']
    code[k:k] = rec
open(dst, 'w').write(h + '\n' + '\n'.join(code) + '\n')
nm = sum(1 for x in code if x.startswith('v_mfma'))
print(dst, dict(S=S, D=D, LRP=LRP, PRE=PRE, INTER=INTER, SC=SC, STORE=STORE, LDS=LDS), 'mfma', nm, 'lines', len(code))
