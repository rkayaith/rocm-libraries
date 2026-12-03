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
NTN = N // 128; assert N % 128 == 0 and NTN & (NTN - 1) == 0 and K % 256 == 0
KC = -(-K // 1024)                  # 1 KB scale-panel chunks per 32-row group (the last one partial if K % 1024)
KP = 1024 * KC                      # LDS pitch of a 32-row scale group (= K when K % 1024 == 0)
NT = K // 128                       # 48 K tiles
RW = int(opt.get('RW', 32))         # weight rows per wave (32: FlyDSL w1x4 tile 128; 64: tile 256, 100 workgroups)
I = RW // 16; GW = RW // 32; MT = 4 * RW; GRID = M // MT * NTN
G16 = 16 * K                        # bytes per 16-row group (preshuffled) = per 16 tokens (row-major X)
WPAIR = int(opt.get('WPAIR', 0))       # weights of two K tiles issued together every other iteration (4 KB per 16-row stream)
NW = D + 1 + WPAIR
assert not WPAIR or D % 2 == 0
TMAP = opt.get('TMAP', 'id')
assert 2 <= S and 1 <= D and NW <= 7
if LRP:
    assert 'R' not in PRE or 'R' not in INTER
STG = 16384
PA = S * STG; PB = PA + 4 * GW * KP  # scale panels (SC=pre): weights per wave GW x 6 KB, tokens 4 groups x 6 KB
LDS = PB + 4 * KP if SC == 'pre' else S * STG
P = 2 * MT + 16                     # staged output row pitch (bytes)
LDS = max(LDS, 128 * P)
assert SC == 'pre' or RW == 32
assert LDS <= 163840, LDS

# ---------------------------------------------------------------- registers
vA, vB, vSA, vSB, vW, vRd, vD = 1, 2, 4, 5, 14, 15, 16
BL = opt.get('BL', 'blk')          # activation LDS layout: blk (16 tokens x 64 B per DMA) | row (8 whole 128-B rows, XOR swizzle)
if BL == 'row':
    vR = [(6 + 2 * s, 7 + 2 * s) for s in range(S)]   # per-stage LDS read bases for chunk g and 4+g
    assert S <= 7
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
assert WB[-1] + 8 * I <= (160 if RW == 32 else 136), WB
RB = [0, 64]                        # a[0:63], a[64:127]: activation operands, per tile [j][q][4]
sA, sB, sSA, sSB, sD = 28, 32, 36, 40, 44   # SRDs
sW, sT, sG16, sMB, sTmp = 48, 49, 50, 53, 54
sN = 51                             # coverage: token tile (N > 128)
XBMAP = []
if TMAP == 'xb':   # coverage: gen64's per-XCD 2-D block: XCD x = wg % 8 runs XA weight tiles x XB token tiles
    a_, b_ = int(opt['XA']), int(opt['XB']); MTL_ = M // MT; mg_ = MTL_ // a_; lb_ = b_.bit_length() - 1
    assert NTN > 1 and a_ * b_ * 8 == GRID and b_ & (b_ - 1) == 0 and mg_ & (mg_ - 1) == 0 and mg_ * (NTN // b_) == 8, (a_, b_, mg_)
    XBMAP = [f's_and_b32 s{sTmp}, s13, 7', f's_lshr_b32 s{sTmp + 1}, s13, 3',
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
    ops[-1][2].extend([f's_add_u32 s{sA}, s{sA}, 2048', f's_addc_u32 s{sA + 1}, s{sA + 1}, 0'])
    return ops


def b_loads(t):
    """activations of K tile t -> stage t % S: wave w copies token blocks 2w, 2w+1, K halves q."""
    st = (t % S) * STG; ops = []
    if BL == 'row':   # wave w: tokens 32w+8k+l/8, 16-B chunk (l%8)^(l/8) of the 128-B row -> LDS row-major, XOR swizzle
        for k in range(4):
            ops.append(vm('B', t, [f's_add_u32 m0, s{sMB}, {st + 1024 * k}',
                                   f'buffer_load_dwordx4 v{vB}, s[{sB}:{sB + 3}], {"s%d" % (68 + k) if k else "0"} offen offset:0{BCP} lds   // B({t}) k{k}']))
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
        out += [f'ds_read_b32 v{SA[pp][gg]}, v{vSA} offset:{KP * gg + 256 * b}   // SA({b}) group {gg}' for gg in range(GW)]
        out += [f'ds_read_b32 v{SB[pp][q]}, v{vSB} offset:{KP * q + 256 * b}   // SB({b}) q{q}' for q in range(4)]
    for j in range(8):
        for q in range(2):
            r = RB[p] + 8 * j + 4 * q
            off = 2048 * j if BL == 'row' else 1024 * (2 * j + q)
            out.append(f'ds_read_b128 a[{r}:{r + 3}], v{vR[st][q]} offset:{off}   // B({t}) j{j} q{q}')
    return out


def mfmas(t):
    p, b = t % 2, t // 2; kh = t % 2; wb = WB[t % NW]; out = []
    if 'noM' in DBG and 0 < t < NT - 1:   # diagnostic: MFMAs of the first and last tile only
        return ['s_nop 0'] * 16
    pp = b % 3
    ka = (1 - kh) if NEG else kh
    for j in range(8):
        for i in range(I):
            a = ACC + (I * j + i) * 4
            c = '0' if t == 0 else f'{ACCK}[{a}:{a + 3}]'
            out.append(f'v_mfma_scale_f32_16x16x128_f8f6f4 {ACCK}[{a}:{a + 3}], v[{wb + 8 * i}:{wb + 8 * i + 7}], '
                       f'a[{RB[p] + 8 * j}:{RB[p] + 8 * j + 7}], {c}, v{SA[pp][i // 2]}, v{SB[pp][j // 2]} '
                       f'op_sel:[{i % 2},{j % 2}] op_sel_hi:[{ka},{kh}] cbsz:0 blgp:0')
    return out


def iter_loads(t):
    """VMEM ops of iteration t: activations S-1+LRP ahead of tile t, weights D ahead, scales (SC=tile)."""
    w, b, c = [], [], []
    tb = t + S - 1 + LRP
    if 0 <= tb < NT:
        b = b_loads(tb)
    if WPAIR:
        if t % 2 == 0:
            w = [x for tt in (t + D, t + D + 1) if tt < NT for x in w_loads(tt)]
    elif 0 <= t + D < NT:
        w = w_loads(t + D)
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
     *({'id': [f's_mov_b32 s{sT}, s13                            // tile = workgroup id'] if NTN == 1 else
              [f's_lshr_b32 s{sT}, s13, {NTN.bit_length() - 1}', f's_and_b32 s{sN}, s13, {NTN - 1}            // weight tile, token tile'],
        'xb': XBMAP,
        'x2': [f's_lshr_b32 s{sT}, s13, 1', f's_and_b32 s{sTmp}, s13, 1', f's_mul_i32 s{sTmp}, s{sTmp}, 100',
               f's_add_u32 s{sT}, s{sT}, s{sTmp}                 // tile = wg/2 + (wg%2)*100 (WGMXCC 2)'],
        'x8': [f's_lshr_b32 s{sT}, s13, 3', f's_and_b32 s{sTmp}, s13, 7', f's_mul_i32 s{sTmp}, s{sTmp}, 25',
               f's_add_u32 s{sT}, s{sT}, s{sTmp}                 // tile = wg/8 + (wg%8)*25: 25 consecutive tiles per XCD']}[TMAP]),
     f's_mov_b32 s{sG16}, {G16}',
     f'v_and_b32 v3, 63, v0', f'v_lshlrev_b32 v{vA}, 4, v3                 // 16*l',
     # SrdA = A + (MT/16*tile + I*w)*16K
     f's_lshl_b32 s{sTmp}, s{sT}, {(MT // 16).bit_length() - 1}', f's_lshl_b32 s{sTmp + 1}, s{sW}, {I.bit_length() - 1}', f's_add_u32 s{sTmp}, s{sTmp}, s{sTmp + 1}',
     *([f's_mov_b32 s72, {2 * G16}', f's_mov_b32 s73, {3 * G16}'] if I > 2 else []),
     f's_mul_hi_u32 s{sTmp + 1}, s{sTmp}, {G16}', f's_mul_i32 s{sTmp}, s{sTmp}, {G16}',
     f's_add_u32 s{sA}, s10, s{sTmp}', f's_addc_u32 s{sA + 1}, s11, s{sTmp + 1}',
     f's_mov_b32 s{sA + 2}, 0xffffffff', f's_mov_b32 s{sA + 3}, {SRD3}')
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
    f's_lshl_b32 s{sMB}, s{sW}, 12                   // B LDS-DMA wave base 4096*w')
if BL == 'row':
    emit('v_and_b32 v3, 7, v0', 'v_lshrrev_b32 v12, 3, v0', 'v_and_b32 v12, 7, v12          // l/8',
         'v_xor_b32 v3, v3, v12                       // chunk (l%8)^(l/8)', f's_lshl_b32 s{sTmp}, s{sW}, 5',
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
    emit(f's_mul_i32 s{sTmp}, s{sW}, {GW * KP}', f'v_add_u32 v{vSA}, {PA}, v3', f'v_add_u32 v{vSA}, s{sTmp}, v{vSA}',
         f'v_add_u32 v{vSB}, {PB}, v3')
else:
    emit(f'v_mov_b32 v{vSA}, v3', f'v_mov_b32 v{vSB}, v3', 's_mov_b32 s68, 4096')
    for q in range(4):
        emit(f's_mov_b32 s{60 + q}, {K * q}', f's_mov_b32 s{64 + q}, {K * q + 4096}')
emit('s_waitcnt lgkmcnt(0)')
if not PRO.startswith('W'):
    put(pro_w)
if NTN > 1:   # coverage: token tile sN: activation base + 128 sN K, token-scale base + 4 sN K
    emit(f's_mul_i32 s{sTmp}, s{sN}, {128 * K}', f's_add_u32 s18, s18, s{sTmp}', f's_addc_u32 s19, s19, 0',
         f's_mul_i32 s{sTmp}, s{sN}, {4 * K}', f's_add_u32 s20, s20, s{sTmp}', f's_addc_u32 s21, s21, 0')
emit(f's_mov_b32 s{sB}, s18', f's_mov_b32 s{sB + 1}, s19', f's_mov_b32 s{sB + 2}, {128 * K}', f's_mov_b32 s{sB + 3}, {SRD3}',
     # weight scales: group 4*tile + w (SC=tile: per wave; SC=pre: per wave its own group, 6 KB)
     f's_mul_i32 s{sTmp}, s{sT}, {MT // 32}', f's_mul_i32 s{sTmp + 1}, s{sW}, {GW}', f's_add_u32 s{sTmp}, s{sTmp}, s{sTmp + 1}', f's_mul_i32 s{sTmp}, s{sTmp}, {K}',
     f's_add_u32 s{sSA}, s16, s{sTmp}', f's_addc_u32 s{sSA + 1}, s17, 0', f's_mov_b32 s{sSA + 2}, {GW * K}', f's_mov_b32 s{sSA + 3}, {SRD3}',
     f's_mov_b32 s{sSB}, s20', f's_mov_b32 s{sSB + 1}, s21', f's_mov_b32 s{sSB + 2}, {4 * K}', f's_mov_b32 s{sSB + 3}, {SRD3}')
pro_p = []
if SC == 'pre':
    # weight panel: wave w loads its own 6 KB (6 x 1 KB); token panel: wave w loads group w (6 x 1 KB)
    emit(f's_mul_i32 s{sTmp + 2}, s{sW}, {K}', f's_lshl_b32 s{sTmp + 3}, s{sW}, 0', f's_mul_i32 s{sTmp + 1}, s{sW}, {GW * KP}')
    if KP != K:
        emit(f's_mul_i32 s{sTmp + 4}, s{sW}, {KP}')   # token panel LDS offset of wave w (pitch KP)
    emit(f's_add_u32 s{sSB}, s{sSB}, s{sTmp + 2}', f's_addc_u32 s{sSB + 1}, s{sSB + 1}, 0', f's_mov_b32 s{sSB + 2}, {K}')
    for k in range(KC * GW):
        pro_p.append(vm('P', -1, [f's_mov_b32 s{sTmp + 3}, {1024 * k}', f's_add_u32 m0, s{sTmp + 1}, {PA + 1024 * k}',
                                  f'buffer_load_dwordx4 v{vA}, s[{sSA}:{sSA + 3}], s{sTmp + 3} offen offset:0 lds   // SA panel {k}']))
        if k >= KC:
            continue
        pro_p.append(vm('P', -1, [f's_add_u32 m0, s{sTmp + 2 if KP == K else sTmp + 4}, {PB + 1024 * k}',
                                  f'buffer_load_dwordx4 v{vA}, s[{sSB}:{sSB + 3}], s{sTmp + 3} offen offset:0 lds   // SB panel {k}']))
pro_b = []
for t in range(S - 1 + LRP):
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
        n = sim.vmcnt(lambda k, tt: (k == 'B' and tt <= t + 1) or (k == 'P'))
        code.append(f's_waitcnt vmcnt({n}) lgkmcnt(0)')
        if t + 1 < NT:
            code.append('s_barrier')
    else:
        n = sim.vmcnt(lambda k, tt: (k == 'B' and tt <= t) or (k == 'P'))
        code.append(f's_waitcnt vmcnt({n})')
        code.append('s_barrier')
    groups = {'W': w + c, 'B': b}
    for ch in PRE:
        if ch == 'R':
            code.extend(rd)
        else:
            put(groups[ch])
    mf = mfmas(t)
    # weights of tile t (and SC=tile scales) before the first MFMA
    nw = sim.vmcnt(lambda k, tt: (k == 'W' and tt <= t) or (k == 'C' and tt <= t // 2) or k == 'P' or (k == 'B' and tt <= t))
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
if TS:
    emit('s_memrealtime s[84:85]  // tstamp last MFMA')
if RW != 32:
    assert STORE == 'stage'
    NCH, RPK, CPR = MT // 16, 2048 // MT, MT // 8   # chunks per lane, token rows per chunk round, chunks per row
    nt = ' nt' if NTD else ''
    emit('/* epilogue (RW > 32) */', 's_nop 7', 's_nop 7', 's_nop 7', 'v_lshrrev_b32 v13, 4, v0', 'v_and_b32 v13, 3, v13',
         *([f's_mul_i32 s{sTmp}, s{sN}, {256 * M}', f's_add_u32 s24, s24, s{sTmp}', f's_addc_u32 s25, s25, 0'] if NTN > 1 else []),
         f's_add_u32 s{sD}, s24, 0', f's_addc_u32 s{sD + 1}, s25, 0', f's_lshl_b32 s{sTmp}, s{sT}, {(2 * MT).bit_length() - 1}',
         f's_add_u32 s{sD}, s{sD}, s{sTmp}', f's_addc_u32 s{sD + 1}, s{sD + 1}, 0', f's_mov_b32 s{sD + 2}, 0xffffffff',
         f's_mov_b32 s{sD + 3}, {SRD3}')
    for j in range(8):
        for i in range(I):
            a_ = ACC + (I * j + i) * 4; cv = CV + (I * j + i) * 2
            emit(*[f'v_accvgpr_read_b32 v{200 + r}, a{a_ + r}' for r in range(4)],
                 f'v_cvt_pk_bf16_f32 v{cv}, v200, v201', f'v_cvt_pk_bf16_f32 v{cv + 1}, v202, v203')
    emit('s_barrier                                   // every wave done with the LDS stages',
         'v_and_b32 v3, 15, v0', f'v_mul_u32_u24 v{vW}, {P}, v3', f'v_lshl_add_u32 v{vW}, v13, 3, v{vW}',
         f's_mul_i32 s{sTmp}, s{sW}, {2 * RW}', f'v_add_u32 v{vW}, s{sTmp}, v{vW}            // n*P + 2*(RW*w + 4g)')
    for j in range(8):
        for i in range(I):
            cv = CV + (I * j + i) * 2
            emit(f'ds_write_b64 v{vW}, v[{cv}:{cv + 1}] offset:{16 * j * P + 32 * i}')
    sh = CPR.bit_length() - 1
    emit(f'v_lshrrev_b32 v3, {sh}, v0', f'v_and_b32 v12, {CPR - 1}, v0', f'v_mul_u32_u24 v{vRd}, {P}, v3', f'v_lshl_add_u32 v{vRd}, v12, 4, v{vRd}',
         f'v_mul_u32_u24 v{vD}, {M * 2}, v3', f'v_lshl_add_u32 v{vD}, v12, 4, v{vD}')
    for k in range(NCH):
        emit(f's_mov_b32 s{60 + k}, {RPK * k * M * 2}')
    emit('s_waitcnt lgkmcnt(0)', 's_barrier')
    for k in range(NCH):
        emit(f'ds_read_b128 v[{CV + 4 * k}:{CV + 4 * k + 3}], v{vRd} offset:{RPK * k * P}')
    for k in range(NCH):
        emit(f's_waitcnt lgkmcnt({min(15, NCH - 1 - k)})',
             f'buffer_store_dwordx4 v[{CV + 4 * k}:{CV + 4 * k + 3}], v{vD}, s[{sD}:{sD + 3}], s{60 + k} offen offset:0{nt}')
    emit('s_endpgm')
else:
    emit('/* epilogue */', 's_nop 7', 's_nop 7', 's_nop 7', 'v_lshrrev_b32 v13, 4, v0', 'v_and_b32 v13, 3, v13')
    if NTN > 1:
        emit(f's_mul_i32 s{sTmp}, s{sN}, {256 * M}', f's_add_u32 s24, s24, s{sTmp}', f's_addc_u32 s25, s25, 0')
    emit(f's_add_u32 s{sD}, s24, 0', f's_addc_u32 s{sD + 1}, s25, 0', f's_lshl_b32 s{sTmp}, s{sT}, 8',
         f's_add_u32 s{sD}, s{sD}, s{sTmp}', f's_addc_u32 s{sD + 1}, s{sD + 1}, 0', f's_mov_b32 s{sD + 2}, 0xffffffff',
         f's_mov_b32 s{sD + 3}, {SRD3}')
    nt = ' nt' if NTD else ''
    for j in range(8):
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
        for j in range(8):
            for i in range(2):
                cv = CV + (2 * j + i) * 2
                emit(f'ds_write_b64 v{vW}, v[{cv}:{cv + 1}] offset:{16 * j * P + 32 * i}')
        # chunk id c = k*256 + tid: n = c/16, mc = c%16
        emit('v_lshrrev_b32 v3, 4, v0', 'v_and_b32 v12, 15, v0', f'v_mul_u32_u24 v{vRd}, {P}, v3', f'v_lshl_add_u32 v{vRd}, v12, 4, v{vRd}',
             f'v_mul_u32_u24 v{vD}, {M * 2}, v3', f'v_lshl_add_u32 v{vD}, v12, 4, v{vD}')
        for k in range(8):
            emit(f's_mov_b32 s{60 + k}, {16 * k * M * 2}')
        emit('s_waitcnt lgkmcnt(0)', 's_barrier')
        for k in range(8):
            emit(f'ds_read_b128 v[{CV + 4 * k}:{CV + 4 * k + 3}], v{vRd} offset:{16 * k * P}')
        for k in range(8):
            emit(f's_waitcnt lgkmcnt({7 - k})',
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
h = re.sub(r'\.amdhsa_next_free_sgpr \d+', '.amdhsa_next_free_sgpr 100', h)
fixed = []
for k, x in enumerate(code):
    fixed.append(x)
    if x.startswith(('s_add_u32 m0', 's_mov_b32 m0')) and k + 1 < len(code) and ' lds' in code[k + 1]:
        fixed.append('s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state')
code = fixed
if TS:   # diagnostic per-wave records (n512c tstamp.py layout): lane 0 writes 8 dwords at token row 0, bytes tile*2*MT + 32w
    k = len(code) - 1 - code[::-1].index('s_endpgm')
    rec = ['s_waitcnt vmcnt(0)', 's_barrier                   // tstamp: every output store of the workgroup done',
           's_memrealtime s[88:89]', 's_getreg_b32 s90, hwreg(HW_REG_HW_ID)', 's_getreg_b32 s91, hwreg(HW_REG_XCC_ID)', 's_waitcnt lgkmcnt(0)',
           'v_mov_b32 v200, s86', 'v_mov_b32 v201, s87', 'v_mov_b32 v202, s88', 'v_mov_b32 v203, s89',
           'v_mov_b32 v204, s90', 'v_mov_b32 v205, s91', 'v_mov_b32 v206, s82', 'v_mov_b32 v207, s84',
           f's_lshl_b32 s92, s{sW}, 5', 'v_mov_b32 v208, s92', 's_mov_b64 exec, 1',
           f'buffer_store_dwordx4 v[200:203], v208, s[{sD}:{sD + 3}], 0 offen offset:0',
           f'buffer_store_dwordx4 v[204:207], v208, s[{sD}:{sD + 3}], 0 offen offset:16', 's_waitcnt vmcnt(0)']
    code[k:k] = rec
open(dst, 'w').write(h + '\n' + '\n'.join(code) + '\n')
nm = sum(1 for x in code if x.startswith('v_mfma'))
print(dst, dict(S=S, D=D, LRP=LRP, PRE=PRE, INTER=INTER, SC=SC, STORE=STORE, LDS=LDS), 'mfma', nm, 'lines', len(code))
