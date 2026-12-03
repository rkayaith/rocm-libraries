#!/usr/bin/env python3
"""coverage copy of round8/m1792n512 gen64.py: M, N, K made options (M=, N=, K=; defaults 1792/512/5120 reproduce the
original), FlyDSL grid order (TMAP=lin) generalized to N/64 token tiles (power of two), and TMAP=xb: the x74-style 2-D
per-XCD block generalized (XCD x runs XA weight tiles x XB token tiles; M/64/XA * N/64/XB = 8 XCD groups).
Original docstring:
m1792n512: hand-written MXFP8 kernel for one launch, M=1792 N=512 K=5120 (hipBLASLt descriptor; PyTorch
Y[512,1792] = X[512,5120] @ W[1792,5120].T), emitted whole (prologue, fully unrolled K loop, epilogue).

usage: gen64.py HDR.s DST.s [KEY=VAL ...]
HDR.s supplies the kernel descriptor, metadata and kernel-argument layout of the TensileLite UserArgs MXFP8 kernels
(l128's regenerated production kernel; the argument layout is identical to this shape's production MT64x64x256 kernel,
checked by name/offset/size). Its code is replaced. Launch-specific (no guards): grid 224 = 28 weight tiles x 8 token
tiles, ArgType 0, beta 0, no bias/scale vector/activation, alpha read at run time.

Decomposition (FlyDSL t64x64x256_w1x4): workgroup = 64 weight rows (A, M) x 64 tokens (B, N); wave w owns weight
rows 16w..16w+15 and all 64 tokens; K tile 256 (20 tiles); per tile and wave 8 MFMA 16x16x128 (2 K halves kh x 4 token
blocks j). Weights: preshuffled (16,16) layout straight to registers (4 KB per wave per tile = 4 dwordx4), D tiles ahead
in D+1 buffers. Activations: LDS-DMA ring of S stages (16 KB: 64 token rows x 256 B, 16-B chunk c of row r at slot
c ^ (r % 16)), 4 whole-row copies per wave per tile. Scales: both whole-K panels (hipBLASLt shuffled 32x8 layout,
2 x 5 KB each) loaded into LDS once (scale_preload). Loop (n512c): one barrier per K tile, LDS reads of tile t+1 during
tile t into the second register set (lds-read-prefetch), copies of tile t+S into the stage tile t used.
Options:
  S=6 D=2            activation stages (<= 8), weight lookahead (buffers D+1)
  ORDER=BWL          per-iteration order after the barrier (B copies, W weight refill, L LDS reads of t+1), then MFMAs
  PRO=WPB            prologue order (W: first D weight tiles before the kernel-argument wait, P panels, B fill)
  TMAP=xcd|lin       tile map: xcd = 28 consecutive tiles (3.5 weight tiles x 8 token tiles) per XCD; lin = FlyDSL grid order
  NTD=0|1            nt output stores   EPO=0|1 store addresses under the last MFMAs   WNT=0|1 nt weight loads
  NEG=1              negative control: weight scale bytes of the wrong K half
  TS=1               diagnostic timestamps (s_memrealtime) instead of the tile's first token row of output
"""
import re, sys

src, dst = sys.argv[1], sys.argv[2]
opt = dict(a.split('=', 1) for a in sys.argv[3:])
S = int(opt.get('S', 6)); D = int(opt.get('D', 2)); ORDER = opt.get('ORDER', 'BWL'); PRO = opt.get('PRO', 'WPB')
INTER = opt.get('INTER', '')         # groups (B, W, L) spread evenly between the MFMAs of the tile (from MFMA LSTART on)
PRE = ''.join(c for c in ORDER if c not in INTER); LSTART = int(opt.get('LSTART', 0))
BARPOS = int(opt.get('BARPOS', 0))   # > 0: the K tile's barrier after its first BARPOS MFMAs (needs every refill after it: PRE empty)
MIX = int(opt.get('MIX', 0)); MIXOFF = float(opt.get('MIXOFF', 0.5))   # MIX=1: LDS reads and VMEM ops as two interleaved even streams
TMAP = opt.get('TMAP', 'xcd'); NTD = int(opt.get('NTD', 0)); EPO = int(opt.get('EPO', 0)); WNT = int(opt.get('WNT', 0))
NEG = int(opt.get('NEG', 0)); TS = int(opt.get('TS', 0)); ALPHA = int(opt.get('ALPHA', 1))
SAI = int(opt.get('SAI', 0))         # 1: aligned weight-scale reads, odd waves shift the dword right by 8 (v_lshrrev) instead of
                                     #    reading at byte offset 1 (SQ_LDS_UNALIGNED_STALL)
SREG = int(opt.get('SREG', 0))       # 1: every scale dword of the K loop read from the panels into VGPRs once (after B(0))
LRP = int(opt.get('LRP', 1))         # 1: LDS reads of tile t+1 during tile t (lds-read-prefetch); 0: reads of tile t after its barrier
CS = int(opt.get('CS', 0))           # widerow AIHPBLAS-5999-compact-scales: weight scales from the compact 32x32 tensor (bind layout pc): the tile's
# two 160-B group rows by one dword LDS-DMA per wave (wave w: group w/2 -> PA + 256 (w/2)); per K tile two ds_read_u8 (K halves -> SA / SA2),
# A scale byte 0 (op_sel / op_sel_hi A = 0)
SA2 = [200, 201]
SC = opt.get('SC', 'pre')            # pre: scale panels in LDS (scale-preload); tile: 3 dword loads per wave per K tile, with the weights
STORE = opt.get('STORE', 'stage')    # stage: LDS-staged whole-line 16-byte stores; direct: 8-byte stores from the accumulators
LA = S - 1 + LRP                     # activation copies run LA tiles ahead of their MFMAs
F = int(opt.get('F', LA))            # activation stages filled before the loop; PANOV=1 puts the panels at stage F (and
PANOV = int(opt.get('PANOV', 0))     # above), copies B(F..S) are issued after the first loop barrier (needs SREG=1)
M, N, K = int(opt.get('M', 1792)), int(opt.get('N', 512)), int(opt.get('K', 5120))
MT, NTOK = 64, 64
NT = int(opt.get('NTK', K // 256))   # 20 K tiles (NTK < 20: diagnostic, wrong output)
DUP = int(opt.get('DUP', 0))         # diagnostic: grid 256, workgroups 224..255 recompute tiles 0..3 of their XCD
GRID = (M // MT) * (N // NTOK)       # 224
G16 = 16 * K                         # bytes per preshuffled 16-row weight group
STG = 16384
assert not CS or (SC == 'pre' and not SREG)
assert 2 <= S <= 10 and 1 <= D <= 6 and 1 <= F <= LA
assert not PANOV or SREG
assert LRP or ('L' not in INTER and not SREG and not BARPOS)
assert SC == 'pre' or not (SREG or PANOV)
NW = D + 1
NCH = -(-2 * K // 1024)              # coverage: 1 KB panel chunks per panel (10 at K=5120); panels 1 KB aligned
assert NCH <= 12
PA = (F if PANOV else S) * STG; PB = PA + 1024 * NCH   # scale panels: 2 weight groups / 2 token groups of 32, K bytes each
LDS = max(PB + 1024 * NCH, S * STG)
assert LDS <= 163840, LDS
P = 2 * MT + 16                      # staged output row pitch (bytes)
LDD = 2 * M                          # output row pitch (bytes)
SRD3 = '0x20000'

# ---------------------------------------------------------------- registers
vWO = 1                              # 16*lane: weight lane offset (and panel DMA lane offset)
vB = [2, 3, 4, 5]                    # activation DMA lane offsets, copy k
vR = 176                             # LDS read bases v[176 + 4*hb + 2*kh + q] (hb = 64 KB half of the ring, 0..2)
vSA, vSB = 14, 15
SA = [16, 17]; SB = [[18, 19], [20, 21]]
SAR, SBR = 192, 212                  # SREG: SA(t) in v[192 + t], SB(t) group q in v[212 + 2t + q]
SCR = 136                            # SC=tile: SA(t) in v[136 + 3 (t % NW)], SB(t) group q in the next two
vCO = 12                             # SC=tile: 4*lane
sCA, sCB, sK = 68, 72, 76
ACC = 32                             # v[32:47]: acc block j at 32 + 4j
WB = [48 + 16 * b for b in range(NW)]
assert WB[-1] + 16 <= 160
assert SC == 'pre' or (WB[-1] + 16 <= 136 and 136 + 3 * NW <= 160)
RB = [0, 64]                         # a[0:63], a[64:127]: activation operands [j][kh][q][4]
sA, sB, sSA, sSB, sD = 28, 32, 36, 40, 44
sW, sM, sN, sT = 48, 49, 50, 51
sMB = 56; sTmp = 60; sSh = 57


class Sim:
    def __init__(self):
        self.seq = []
    def issue(self, kind, t):
        self.seq.append((kind, t))
    def vmcnt(self, need):
        last = max((k for k, o in enumerate(self.seq) if need(*o)), default=-1)
        if last < 0 and opt.get('DBG'):   # diagnostic with a dropped VMEM class: nothing to wait for
            return 63
        assert last >= 0
        return min(len(self.seq) - 1 - last, 63)


sim = Sim()
code = []
sink = None                          # capture: list of items (kind or None, t, lines) instead of emitting


def emit(*ls):
    if sink is not None:
        sink.append((None, None, list(ls)))
    else:
        code.extend(ls)


DBG = opt.get('DBG', '')   # midgap diagnostics (wrong output): noW / noB / noP drop a VMEM class, noM MFMAs of tiles 1..NT-2, noST, empty


def vm(kind, t, line, pre=()):
    if kind and ('no' + kind) in DBG:
        return
    if sink is not None:
        sink.append((kind, t, list(pre) + [line]))
    else:
        code.extend(pre); code.append(line); sim.issue(kind, t)


def capture(fn, *args):
    global sink
    sink = []
    fn(*args)
    out, sink = sink, None
    return out


def put(items):
    for kind, t, ls in items:
        if kind and kind != 'PRE' and ('no' + kind) in DBG:
            continue
        code.extend(ls)
        if kind is not None and kind != 'PRE':
            sim.issue(kind, t)


def c_loads(t):
    r = SCR + 3 * (t % NW)
    vm('W', t, f'buffer_load_dword v{r}, v{vCO}, s[{sCA}:{sCA + 3}], 0 offen offset:0   // SA({t})')
    vm('W', t, f'buffer_load_dword v{r + 1}, v{vCO}, s[{sCB}:{sCB + 3}], 0 offen offset:0   // SB({t}) group 0')
    vm('W', t, f'buffer_load_dword v{r + 2}, v{vCO}, s[{sCB}:{sCB + 3}], s{sK} offen offset:0   // SB({t}) group 1')
    emit(f's_add_u32 s{sCA}, s{sCA}, 256', f's_addc_u32 s{sCA + 1}, s{sCA + 1}, 0', f's_add_u32 s{sCB}, s{sCB}, 256', f's_addc_u32 s{sCB + 1}, s{sCB + 1}, 0')


def w_loads(t, with_c=True):
    if SC == 'tile' and with_c:
        c_loads(t)
    b = WB[t % NW]
    for h in range(4):
        vm('W', t, f'buffer_load_dwordx4 v[{b + 4 * h}:{b + 4 * h + 3}], v{vWO}, s[{sA}:{sA + 3}], 0 offen offset:{1024 * h}{" nt" if WNT else ""}   // W({t}) part {h}')
    emit(f's_add_u32 s{sA}, s{sA}, 4096', f's_addc_u32 s{sA + 1}, s{sA + 1}, 0')


def b_loads(t):
    st = (t % S) * STG
    if 'aseq' in DBG:   # midgap diagnostic (wrong output): same bytes per tile, every copy reads 1 KB contiguous of one token row
        CPR_ = K // 1024
        for k in range(4):
            vm('B', t, f'buffer_load_dwordx4 v{vWO}, s[72:75], s93 offen offset:0 lds   // diag aseq B({t}) copy {k}',
               pre=(f's_lshl_b32 s92, s{sW}, 2', f's_add_u32 s92, s92, {16 * t + k}', f's_mul_i32 s93, s92, {-(-65536 // CPR_)}', 's_lshr_b32 s93, s93, 16',
                    f's_mul_i32 s94, s93, {CPR_}', 's_sub_u32 s94, s92, s94', 's_lshl_b32 s94, s94, 10', f's_mul_i32 s93, s93, {K}', 's_add_u32 s93, s93, s94',
                    f's_add_u32 m0, s{sMB}, {st + 1024 * k}', 's_nop 0'))
        return
    for k in range(4):
        vm('B', t, f'buffer_load_dwordx4 v{vB[k]}, s[{sB}:{sB + 3}], 0 offen offset:0 lds   // B({t}) copy {k} -> stage {t % S}',
           pre=(f's_add_u32 m0, s{sMB}, {st + 1024 * k}', 's_nop 0'))
    emit(f's_add_u32 s{sB}, s{sB}, 256', f's_addc_u32 s{sB + 1}, s{sB + 1}, 0')


def reads(t):
    st = (t % S) * STG; p = t % 2
    hb = st // 65536; base = st - 65536 * hb
    for j in range(4):
        for kh in range(2):
            for q in range(2):
                r = RB[p] + 16 * j + 8 * kh + 4 * q
                emit(f'ds_read_b128 a[{r}:{r + 3}], v{vR + 4 * hb + 2 * kh + q} offset:{base + 4096 * j}   // B({t}) j{j} kh{kh} q{q}')
    if not SREG and SC == 'pre':
        if SAI and t >= 1 and LRP and not CS:
            emit(f'v_lshrrev_b32 v{SA[1 - p]}, s{sSh}, v{SA[1 - p]}   // odd waves: 16-row half 1 to byte 0 (tile {t - 1})') if sink is None else \
                sink.append(('PRE', t, [f'v_lshrrev_b32 v{SA[1 - p]}, s{sSh}, v{SA[1 - p]}   // odd waves: 16-row half 1 to byte 0 (tile {t - 1})', 's_nop 2']))
        if CS:
            emit(f'ds_read_u8 v{SA[p]}, v{vSA} offset:{8 * t + (4 if NEG else 0)}   // SA({t}) K half 0 (compact)',
                 f'ds_read_u8 v{SA2[p]}, v{vSA} offset:{8 * t + (0 if NEG else 4)}   // SA({t}) K half 1 (compact)')
        emit(*([] if CS else [f'ds_read_b32 v{SA[p]}, v{vSA} offset:{256 * t}   // SA({t})']),
             f'ds_read_b32 v{SB[p][0]}, v{vSB} offset:{256 * t}   // SB({t}) group 0',
             f'ds_read_b32 v{SB[p][1]}, v{vSB} offset:{K + 256 * t}   // SB({t}) group 1')


def mfmas(t):
    p = t % 2; wb = WB[t % NW]
    if 'noM' in DBG and 0 < t < NT - 1:
        emit(*(['s_nop 0'] * 8)); return
    for kh in range(2):
        for j in range(4):
            a = ACC + 4 * j
            c = '0' if (t == 0 and kh == 0) else f'v[{a}:{a + 3}]'
            ka = (1 - kh) if NEG else kh
            r = RB[p] + 16 * j + 8 * kh
            sa, sb = (SAR + t, SBR + 2 * t + j // 2) if SREG else (SA[p], SB[p][j // 2])
            if CS: sa, ka = (SA[p], SA2[p])[kh], 0
            if SC == 'tile':
                sa, sb = SCR + 3 * (t % NW), SCR + 3 * (t % NW) + 1 + j // 2
            emit(f'v_mfma_scale_f32_16x16x128_f8f6f4 v[{a}:{a + 3}], v[{wb + 8 * kh}:{wb + 8 * kh + 7}], a[{r}:{r + 7}], {c}, '
                 f'v{sa}, v{sb} op_sel:[0,{j % 2}] op_sel_hi:[{ka},{kh}] cbsz:0 blgp:0   // tile {t} kh{kh} j{j}')


# ---------------------------------------------------------------- prologue
emit('/* m1792n512 hand-written kernel: ' + ' '.join(f'{k}={v}' for k, v in sorted(opt.items())) + ' */')
compat = ['s_load_dwordx2 s[2:3], s[0:1], 0', 's_load_dwordx8 s[4:11], s[0:1], 8', 's_load_dword s12, s[0:1], 40',
          's_waitcnt lgkmcnt(0)', 's_branch label_m1792_entry']
emit(*compat)
emit(*(['s_nop 0'] * ((256 - (3 * 8 + 4 + 4)) // 4)))
emit('label_m1792_preload:')     # offset 0x100: preloaded s[2:12] = kernarg dwords 0..10 (K = s9, A = s[10:11])
emit('label_m1792_entry:')
if TS:
    emit('s_memrealtime s[86:87]  // tstamp start')
emit('s_load_dwordx8 s[16:23], s[0:1], 40              // MXSA, B, MXSB, strideA',
     's_load_dwordx2 s[24:25], s[0:1], 144             // D',
     's_load_dword s26, s[0:1], 128                    // alpha',
     f'v_readfirstlane_b32 s{sW}, v0', f's_lshr_b32 s{sW}, s{sW}, 6               // wave w')
if TMAP == 'xcd':   # dispatch is round-robin over the 8 XCDs: XCD x = wg % 8 runs tiles 28x .. 28x+27
    emit(f's_and_b32 s{sTmp}, s13, 7', f's_lshr_b32 s{sTmp + 1}, s13, 3', f's_mul_i32 s{sTmp}, s{sTmp}, {GRID // 8}',
         f's_add_u32 s{sT}, s{sTmp}, s{sTmp + 1}            // tile serial')
else:
    emit(f's_mov_b32 s{sT}, s13')
MTL, NTL = M // MT, N // NTOK         # weight tiles, token tiles
assert NTL & (NTL - 1) == 0, 'token tile count must be a power of two'
if TMAP in ('x74', 'x142', 'x281', 'xb'):   # XCD x = wg % 8 runs a weight tiles x b token tiles (a*b = 28): local l = wg / 8,
    a, b = {'x74': (7, 4), 'x142': (14, 2), 'x281': (28, 1)}[TMAP] if TMAP != 'xb' else (int(opt['XA']), int(opt['XB']))   # m = a*(x % mg) + l / b, n = b*(x / mg) + l % b
    mg = MTL // a if TMAP == 'xb' else 28 // a; lb = b.bit_length() - 1
    assert a * b * 8 == GRID and b & (b - 1) == 0 and mg & (mg - 1) == 0 and mg * (NTL // b) == 8, (a, b, mg)
    emit(f's_and_b32 s{sTmp}, s13, 7', f's_lshr_b32 s{sTmp + 1}, s13, 3')
    if DUP:
        emit(f's_cmp_ge_u32 s{sTmp + 1}, 28', f's_cselect_b32 s{sTmp + 2}, 28, 0', f's_sub_u32 s{sTmp + 1}, s{sTmp + 1}, s{sTmp + 2}')
    if mg > 1:
        emit(f's_and_b32 s{sTmp + 2}, s{sTmp}, {mg - 1}', f's_mul_i32 s{sTmp + 2}, s{sTmp + 2}, {a}')
    else:
        emit(f's_mov_b32 s{sTmp + 2}, 0')
    emit(f's_lshr_b32 s{sTmp + 3}, s{sTmp + 1}, {lb}', f's_add_u32 s{sM}, s{sTmp + 2}, s{sTmp + 3}',
         f's_lshr_b32 s{sTmp + 2}, s{sTmp}, {mg.bit_length() - 1}', f's_lshl_b32 s{sTmp + 2}, s{sTmp + 2}, {lb}',
         f's_and_b32 s{sTmp + 3}, s{sTmp + 1}, {b - 1}', f's_add_u32 s{sN}, s{sTmp + 2}, s{sTmp + 3}')
else:
    emit(f's_lshr_b32 s{sM}, s{sT}, {NTL.bit_length() - 1}                      // weight tile m (token tile fastest, FlyDSL grid order)',
         f's_and_b32 s{sN}, s{sT}, {NTL - 1}                       // token tile n')
emit(
'v_and_b32 v22, 63, v0', f'v_lshlrev_b32 v{vWO}, 4, v22                 // 16*l',
     f's_lshl_b32 s{sTmp}, s{sM}, 2', f's_add_u32 s{sTmp}, s{sTmp}, s{sW}',
     f's_mul_i32 s{sTmp}, s{sTmp}, {G16}                // (4m + w) * 16K',
     f's_add_u32 s{sA}, s10, s{sTmp}', f's_addc_u32 s{sA + 1}, s11, 0', f's_mov_b32 s{sA + 2}, 0xffffffff', f's_mov_b32 s{sA + 3}, {SRD3}')
pro_w = lambda c=True: [w_loads(t, c) for t in range(D if int(opt.get('W1AT', -1)) < 0 else 1)]
if PRO.startswith('W'):
    pro_w(False)                     # kernarg-preload-loads: weights before the kernel-argument wait
# lane addressing (VALU, overlaps the s_loads)
emit('v_bfe_u32 v23, v0, 4, 2                       // g = (l / 16) % 4',
     'v_and_b32 v24, 15, v0                         // m16 = l % 16',
     'v_xor_b32 v25, v24, v23                       // m16 ^ g',
     f's_lshl_b32 s{sTmp}, s{sW}, 4', f'v_add_u32 v26, s{sTmp}, v23              // row 16w + g',
     f'v_mul_u32_u24 v26, {K}, v26')
for k in range(4):   # copy k: row 16w + 4k + g, 16-B slot m16 holds chunk m16 ^ (4k + g)
    emit(f'v_xor_b32 v27, {4 * k}, v25', 'v_lshlrev_b32 v27, 4, v27', f'v_add_u32 v{vB[k]}, v26, v27')
    if k:
        emit(f'v_add_u32 v{vB[k]}, {4 * k * K}, v{vB[k]}       // GFX9 VOP3 takes no literal')
emit(f's_lshl_b32 s{sMB}, s{sW}, 12                   // DMA wave base: rows 16w.. -> 4096 w')
for hb in range(((S - 1) * STG) // 65536 + 1):
    for kh in range(2):
        for q in range(2):
            r = vR + 4 * hb + 2 * kh + q
            emit(f'v_or_b32 v27, {8 * kh + 4 * q}, v23', 'v_xor_b32 v27, v27, v24', 'v_lshlrev_b32 v27, 4, v27',
                 f'v_lshl_add_u32 v{r}, v24, 8, v27        // 256 m16 + 16 ((8kh + 4q + g) ^ m16)')
            if hb:
                emit(f'v_add_u32 v{r}, {0x10000 * hb}, v{r}')
emit('v_lshlrev_b32 v27, 2, v22                     // 4*l',
     f's_and_b32 s{sTmp}, s{sW}, 1', f's_lshr_b32 s{sTmp + 1}, s{sW}, 1', f's_mul_i32 s{sTmp + 1}, s{sTmp + 1}, {K}',
     f's_add_u32 s{sTmp}, s{sTmp}, s{sTmp + 1}', f's_add_u32 s{sTmp}, s{sTmp}, {PA}',
     *([f's_and_b32 s{sSh}, s{sW}, 1', f's_lshl_b32 s{sSh}, s{sSh}, 3', f's_and_b32 s{sTmp + 1}, s{sW}, 1', f's_sub_u32 s{sTmp}, s{sTmp}, s{sTmp + 1}'] if SAI else []),
     f'v_add_u32 v{vSA}, s{sTmp}, v27                // PA + (w/2)*K + 4l (+ (w%2) without SAI: odd waves read the 16-row half at byte 1)',
     f'v_add_u32 v{vSB}, {PB}, v27', f'v_mov_b32 v{vCO}, v27')
if CS:   # SA read base PA + 256 (w/2) + l/16; panel DMA lane 160 (w/2) + 4 l, M0 base s58 = 256 (w/2)
    emit(f's_lshr_b32 s58, s{sW}, 1', 's_lshl_b32 s58, s58, 8', f'v_lshrrev_b32 v{vSA}, 4, v22', f'v_add_u32 v{vSA}, s58, v{vSA}', f'v_add_u32 v{vSA}, {PA}, v{vSA}',
         f's_lshr_b32 s59, s{sW}, 1', 's_mul_i32 s59, s59, 160', 'v_add_u32 v202, s59, v27')
if not SAI:
    emit(f's_and_b32 s{sSh}, s{sW}, 1', f's_lshl_b32 s{sSh}, s{sSh}, 3')
emit('s_waitcnt lgkmcnt(0)')
if SC == 'tile':   # weight scales of group 2m + w/2 (aligned; odd waves shift), token scales of groups 2n, 2n+1
    emit(f's_lshr_b32 s{sTmp}, s{sW}, 1', f's_lshl_b32 s{sTmp + 1}, s{sM}, 1', f's_add_u32 s{sTmp}, s{sTmp}, s{sTmp + 1}',
         f's_mul_i32 s{sTmp}, s{sTmp}, {K}', f's_add_u32 s{sCA}, s16, s{sTmp}', f's_addc_u32 s{sCA + 1}, s17, 0',
         f's_mov_b32 s{sCA + 2}, 0xffffffff', f's_mov_b32 s{sCA + 3}, {SRD3}',
         f's_mul_i32 s{sTmp}, s{sN}, {2 * K}', f's_add_u32 s{sCB}, s20, s{sTmp}', f's_addc_u32 s{sCB + 1}, s21, 0',
         f's_mov_b32 s{sCB + 2}, 0xffffffff', f's_mov_b32 s{sCB + 3}, {SRD3}', f's_mov_b32 s{sK}, {K}')
    if PRO.startswith('W'):
        for t in range(D):
            c_loads(t)
if not PRO.startswith('W'):
    pro_w()
emit(f's_mul_i32 s{sTmp}, s{sN}, {NTOK * K}', f's_add_u32 s{sB}, s18, s{sTmp}', f's_addc_u32 s{sB + 1}, s19, 0',
     f's_mov_b32 s{sB + 2}, 0xffffffff', f's_mov_b32 s{sB + 3}, {SRD3}',
     *([f's_mov_b32 s72, s{sB}', f's_mov_b32 s73, s{sB + 1}', f's_mov_b32 s74, {NTOK * K}', f's_mov_b32 s75, {SRD3}'] if 'aseq' in DBG else []),
     f's_mul_i32 s{sTmp}, s{sM}, {2 * K // 32 if CS else 2 * K}', f's_add_u32 s{sSA}, s16, s{sTmp}', f's_addc_u32 s{sSA + 1}, s17, 0',
     f's_mov_b32 s{sSA + 2}, {2 * K // 32 if CS else 2 * K}', f's_mov_b32 s{sSA + 3}, {SRD3}',
     f's_mul_i32 s{sTmp}, s{sN}, {2 * K}', f's_add_u32 s{sSB}, s20, s{sTmp}', f's_addc_u32 s{sSB + 1}, s21, 0',
     f's_mov_b32 s{sSB + 2}, {2 * K}', f's_mov_b32 s{sSB + 3}, {SRD3}',
     # panel chunks of wave w: w, w + 4, and w + 8 (w < 2) or w + 4 again (same bytes to the same LDS address)
     *([f's_lshl_b32 s{sTmp}, s{sW}, 10', f's_add_u32 s{sTmp + 1}, s{sTmp}, 4096',
        f's_cmp_lt_u32 s{sW}, 2', f's_mov_b32 s{sTmp + 2}, 4096', f's_cmov_b32 s{sTmp + 2}, 8192', f's_add_u32 s{sTmp + 2}, s{sTmp}, s{sTmp + 2}']
       if NCH == 10 else   # coverage: other K - chunk i of wave w = min(w + 4i, NCH - 1) (a duplicate rewrites the same bytes)
       [f's_lshl_b32 s{sTmp}, s{sW}, 10', f's_min_u32 s{sTmp}, s{sTmp}, {1024 * (NCH - 1)}',
        f's_lshl_b32 s{sTmp + 1}, s{sW}, 10', f's_add_u32 s{sTmp + 1}, s{sTmp + 1}, 4096', f's_min_u32 s{sTmp + 1}, s{sTmp + 1}, {1024 * (NCH - 1)}',
        f's_lshl_b32 s{sTmp + 2}, s{sW}, 10', f's_add_u32 s{sTmp + 2}, s{sTmp + 2}, 8192', f's_min_u32 s{sTmp + 2}, s{sTmp + 2}, {1024 * (NCH - 1)}']))


def pro_p():
    if CS:
        vm('P', -1, f'buffer_load_dword v202, s[{sSA}:{sSA + 3}], 0 offen offset:0 lds   // SA compact rows',
           pre=(f's_add_u32 m0, s58, {PA}', 's_nop 0'))
    for pan, srd, base in ((('SB', sSB, PB),) if CS else (('SA', sSA, PA), ('SB', sSB, PB))):
        for i in range(3):
            so = sTmp + i
            vm('P', -1, f'buffer_load_dwordx4 v{vWO}, s[{srd}:{srd + 3}], s{so} offen offset:0 lds   // {pan} panel chunk {i}',
               pre=(f's_add_u32 m0, s{so}, {base}', 's_nop 0'))


W1AT = int(opt.get('W1AT', -1))     # >= 0: weight tiles 1..D-1 issued after the fill's B(W1AT) (W(0) stays at kernel entry)


def pro_b():
    for t in range(F):
        b_loads(t)
        if t == W1AT:
            for u in range(1, D):
                w_loads(u)


for ch in PRO:
    if ch == 'P' and SC == 'pre':
        pro_p()
    elif ch == 'B':
        pro_b()
if LRP:
    emit(f's_waitcnt vmcnt({sim.vmcnt(lambda k, tt: k == "P" or (k == "B" and tt <= 0))})   // B(0), panels', 's_barrier')
if SREG:
    for t in range(NT):
        emit(f'ds_read_b32 v{SAR + t}, v{vSA} offset:{256 * t}   // SA({t})', f'ds_read_b32 v{SBR + 2 * t}, v{vSB} offset:{256 * t}',
             f'ds_read_b32 v{SBR + 2 * t + 1}, v{vSB} offset:{K + 256 * t}')
    if SAI:
        emit('s_waitcnt lgkmcnt(0)', *[f'v_lshrrev_b32 v{SAR + t}, s{sSh}, v{SAR + t}' for t in range(NT)])
if LRP:
    reads(0)
nextb = F

# ---------------------------------------------------------------- K loop (fully unrolled)
for t in range(NT):
    emit(f'/* K tile {t} */')
    if BARPOS and t + 1 < NT:   # barrier after MFMA BARPOS-1: W(t) waited first (in-order count also covers B(t+1) for S >= 3)
        assert S >= 3
        emit(f's_waitcnt lgkmcnt(0)   // RB({t}) read')
    elif not LRP:
        emit(f's_waitcnt vmcnt({sim.vmcnt(lambda k, tt: k == "P" or (k == "B" and tt <= t))})   // B({t}) landed', 's_barrier')
    elif t + 1 < NT:
        emit(f's_waitcnt vmcnt({sim.vmcnt(lambda k, tt: k == "P" or (k == "B" and tt <= t + 1))}) lgkmcnt(0)   // B({t + 1}) landed, RB({t}) read',
             's_barrier' if not int(opt.get('NOBAR', 0)) else '// diagnostic NOBAR: no barrier (races)')
    else:
        emit('s_waitcnt lgkmcnt(0)')
    if TS and t == 0:
        emit('s_memrealtime s[82:83]  // tstamp first MFMA')
    groups = {}
    for c in PRE + INTER:
        if c == 'B':
            groups['B'] = []
            BP = int(opt.get('BPAIR', 1))   # rotgap: activation copies in groups of BP K tiles every BP iterations
            while (BP == 1 or t % BP == 0 or nextb <= t + 1) and nextb <= t + LA and nextb < NT:
                groups['B'] += capture(b_loads, nextb); nextb += 1
        if c == 'W':
            groups['W'] = capture(w_loads, t + D) if t + D < NT else []
        if c == 'L':
            groups['L'] = capture(reads, t + 1) if t + 1 < NT else []
            if not LRP:
                groups['L'] = capture(reads, t)
    pre_items = [it for c in PRE for it in groups[c]]
    inter = [it for c in INTER for it in groups[c]]
    pre_items = [it for it in inter if it[0] == 'PRE'] + pre_items   # scale realign before the MFMAs that use it
    inter = [it for it in inter if it[0] != 'PRE']
    if MIX and groups.get('L'):   # merge the LDS reads and the VMEM groups proportionally (two even streams)
        rd = [it for it in inter if it in groups['L']]; ld = [it for it in inter if it not in groups['L']]
        inter = [z[3] for z in sorted([((k + 0.5) / len(rd), 0, k, it) for k, it in enumerate(rd)] +
                                      [((k + MIXOFF) / max(len(ld), 1), 1, k, it) for k, it in enumerate(ld)], key=lambda z: z[:3])]
    put(pre_items)
    if not LRP:
        emit(f's_waitcnt lgkmcnt(0)   // RB({t}) read')
        if SAI and SC == 'pre' and not CS:
            emit(f'v_lshrrev_b32 v{SA[t % 2]}, s{sSh}, v{SA[t % 2]}   // odd waves: 16-row half 1 to byte 0 (tile {t})', 's_nop 2')
    if SAI and not SREG and SC == 'pre' and LRP and t == NT - 1 and not CS:
        emit(f'v_lshrrev_b32 v{SA[t % 2]}, s{sSh}, v{SA[t % 2]}   // odd waves: 16-row half 1 to byte 0 (tile {t})', 's_nop 2')
    if BARPOS and t + 1 < NT:
        emit(f's_waitcnt vmcnt({sim.vmcnt(lambda k, tt: k == "P" or (k == "W" and tt <= t) or (k == "B" and tt <= t + 1))})   // W({t}), B({t + 1}) landed')
    else:
        emit(f's_waitcnt vmcnt({sim.vmcnt(lambda k, tt: k == "W" and tt <= t)})   // W({t}) landed')
    if SC == 'tile':
        emit(f'v_lshrrev_b32 v{SCR + 3 * (t % NW)}, s{sSh}, v{SCR + 3 * (t % NW)}   // odd waves: 16-row half 1 to byte 0', 's_nop 2')
    mf = capture(mfmas, t)
    n = len(inter); slots = [[] for _ in mf]
    ls = max(LSTART, BARPOS if t + 1 < NT else 0)
    for k, it in enumerate(inter):   # even spread after MFMA ls .. 7 (item k after MFMA ls + k*(8-ls)//n)
        slots[min(ls + k * (len(mf) - ls) // max(n, 1), len(mf) - 1)].append(it)
    for m, it in enumerate(mf):
        put([it])
        if BARPOS and t + 1 < NT and m == BARPOS - 1:
            emit('s_barrier')
        put(slots[m])

# ---------------------------------------------------------------- epilogue: LDS-staged whole-line stores
STG_OUT = ((NT - 2) % S) * STG       # every wave finished reading this stage before the last barrier
addr = [f's_lshl_b32 s{sTmp}, s{sN}, 6', f's_mul_i32 s{sTmp}, s{sTmp}, {LDD}', f's_lshl_b32 s{sTmp + 1}, s{sM}, 7',
        f's_add_u32 s{sTmp}, s{sTmp}, s{sTmp + 1}            // 64n * LDD + 128m',
        f's_add_u32 s{sD}, s24, s{sTmp}', f's_addc_u32 s{sD + 1}, s25, 0', f's_mov_b32 s{sD + 2}, 0xffffffff', f's_mov_b32 s{sD + 3}, {SRD3}',
        f's_mov_b32 s{sTmp + 2}, {32 * LDD}',
        f'v_mul_u32_u24 v28, {P}, v24', 'v_lshl_add_u32 v28, v23, 3, v28', f's_lshl_b32 s{sTmp}, s{sW}, 5',
        f'v_add_u32 v28, s{sTmp}, v28', f'v_add_u32 v28, {STG_OUT}, v28          // staging write: token m16, rows 16w + 4g',
        'v_lshrrev_b32 v29, 3, v0', 'v_and_b32 v30, 7, v0', f'v_mul_u32_u24 v31, {P}, v29', 'v_lshl_add_u32 v31, v30, 4, v31',
        f'v_add_u32 v31, {STG_OUT}, v31                // staging read: row tid/8, chunk tid%8',
        f'v_mul_u32_u24 v29, {LDD}, v29', 'v_lshl_add_u32 v29, v30, 4, v29       // D offset']
if STORE == 'direct':   # lane: token 64n + 16j + m16, weight rows 64m + 16w + 4g .. +3 -> 8 bytes
    addr = addr[:8] + [f'v_mul_u32_u24 v29, {LDD}, v24', 'v_lshl_add_u32 v29, v23, 3, v29', f's_lshl_b32 s{sTmp}, s{sW}, 5',
                       f'v_add_u32 v29, s{sTmp}, v29'] + [f's_mov_b32 s{64 + j}, {16 * j * LDD}' for j in range(4)]
if TS:
    emit('s_memrealtime s[84:85]  // tstamp last MFMA')
if EPO:
    emit('/* epilogue addresses under the last MFMAs */', *addr, 's_nop 15')
else:
    emit('s_nop 15', 's_nop 15', *addr)
CV = 160
for j in range(4):
    a = ACC + 4 * j
    if ALPHA:
        emit(f'v_pk_mul_f32 v[{a}:{a + 1}], s[26:27], v[{a}:{a + 1}] op_sel_hi:[0,1,1]',
             f'v_pk_mul_f32 v[{a + 2}:{a + 3}], s[26:27], v[{a + 2}:{a + 3}] op_sel_hi:[0,1,1]')
    emit(f'v_pk_add_f32 v[{a}:{a + 1}], v[{a}:{a + 1}], 0', f'v_pk_add_f32 v[{a + 2}:{a + 3}], v[{a + 2}:{a + 3}], 0',
         f'v_cvt_pk_bf16_f32 v{CV + 2 * j}, v{a}, v{a + 1}', f'v_cvt_pk_bf16_f32 v{CV + 2 * j + 1}, v{a + 2}, v{a + 3}')
nt = ' nt' if NTD else ''
if STORE == 'direct':
    for j in range(4):
        emit(f'buffer_store_dwordx2 v[{CV + 2 * j}:{CV + 2 * j + 1}], v29, s[{sD}:{sD + 3}], s{64 + j} offen offset:0{nt}')
else:
    for j in range(4):
        emit(f'ds_write_b64 v28, v[{CV + 2 * j}:{CV + 2 * j + 1}] offset:{16 * j * P}')
    emit('s_waitcnt lgkmcnt(0)', 's_barrier',
         f'ds_read_b128 v[{CV + 8}:{CV + 11}], v31', f'ds_read_b128 v[{CV + 12}:{CV + 15}], v31 offset:{32 * P}')
    emit('s_waitcnt lgkmcnt(1)', f'buffer_store_dwordx4 v[{CV + 8}:{CV + 11}], v29, s[{sD}:{sD + 3}], 0 offen offset:0{nt}',
         's_waitcnt lgkmcnt(0)', f'buffer_store_dwordx4 v[{CV + 12}:{CV + 15}], v29, s[{sD}:{sD + 3}], s{sTmp + 2} offen offset:0{nt}')
emit('s_endpgm')
if 'noST' in DBG:
    code = [x for x in code if not x.startswith('buffer_store')]
if 'empty' in DBG:
    code = code[:code.index('label_m1792_entry:') + 1] + ['s_endpgm']

# ---------------------------------------------------------------- assemble the file
L = open(src).read().split('\n')
md_end = L.index('.end_amdgpu_metadata')
head = L[:md_end + 2]
assert head[-1].endswith(':') and head[-1].startswith('Cijk_'), head[-1]
oldname = head[-1][:-1]
h = '\n'.join(head).replace(oldname, 'm1792n512_mxfp8_t64x64x256')
h = re.sub(r'\.amdhsa_group_segment_fixed_size \d+', f'.amdhsa_group_segment_fixed_size {LDS}', h)
h = re.sub(r'\.group_segment_fixed_size: +\d+', f'.group_segment_fixed_size:   {LDS}', h)
h = re.sub(r'\.amdhsa_next_free_vgpr \d+', '.amdhsa_next_free_vgpr 384', h)
h = re.sub(r'\.amdhsa_accum_offset \d+', '.amdhsa_accum_offset 256', h)
h = re.sub(r'\.vgpr_count: +\d+', '.vgpr_count:                 384', h)
h = re.sub(r'\.amdhsa_next_free_sgpr \d+', '.amdhsa_next_free_sgpr 100', h)
if TS:   # per-wave records (n512c tstamp.py layout): lane 0 writes 8 dwords at the tile's first token row, bytes 32w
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
print(dst, dict(S=S, D=D, ORDER=ORDER, PRO=PRO, TMAP=TMAP, LDS=LDS), 'mfma', nm, 'vmem', len(sim.seq), 'lines', len(code))
