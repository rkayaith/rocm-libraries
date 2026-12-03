"""gen7.py OUT.s [key=value ...]: bandwidth-bound decode kernel (hand-written assembly, gfx950), small N, large M.

G workgroups of W waves (one wave per SIMD: W <= 4). Workgroup gidx (XCD-remapped) owns the TW = M/(R*G) row tiles
u*G + gidx (u = 0..TW-1; tile = R consecutive weight rows, hipBLASLt A rows), so at any moment every workgroup works
in the same window of rows. Wave w takes the full tiles u = f*W + w (f < F = TW // W) over the whole K; the L = TW % W
(0 or 1) leftover tile is split by K over the W waves (SPW = NST/W steps each) and reduced through LDS in wave order
(deterministic), so every wave streams exactly F*NST + SPW MFMA steps.
Row-slice packing (skinny): A rows of the 16x16x128 scaled MFMA are (row r, K slice q), i = S r + q; B columns are
(token t, slice q'); the diagonal q = q' is summed in the epilogue. R = S = 4: each weight load instruction covers whole
128-byte lines (4 rows x 256 contiguous bytes).
Weights: global -> AGPRs through a ring of D steps across tiles, non-temporal. Weight scales: FlyDSL's compact 32x32
tensor [M/32, K/32]; one scale row per tile LDS-DMA'd into a per-wave ring of NPR slots (issued before the weight
loads LA steps ahead of the tile), read with ds_read_u8 LA steps ahead. Activations, activation scales: LDS-DMA once
per workgroup, then resident in VGPRs (pre-shifted scales). No VALU in the step loop. Two-stage epilogue per tile.

Keys: M K NT R S G W D XP LA NPR nt xcd E1 E2 snop diag(ts,noepi,nost,nomfma) name.
"""
import sys
sys.path.insert(0, __import__('os').path.dirname(__file__))
import kd

out = sys.argv[1]
cfg = dict(M='25600', K='6144', NT='1', R='4', S='4', G='256', W='4', D='16', XP='4', LA='4', NPR='3', nt='1',
           xcd='1', E1='2', E2='5', diag='', name='dec_stream7', snop='7', zb='0', tord='s', csa='1', edpp='0', stmask='', pv='0', vmst='0')
for a_ in sys.argv[2:]:
    k_, v_ = a_.split('=', 1)
    cfg[k_] = v_
M, K, NT, R, S = (int(cfg[k]) for k in ('M', 'K', 'NT', 'R', 'S'))
G, W, D, XP, LA, NPR = (int(cfg[k]) for k in ('G', 'W', 'D', 'XP', 'LA', 'NPR'))
E1, E2 = int(cfg['E1']), int(cfg['E2'])
NAME = cfg['name']; DG = cfg['diag']; TSM = 'ts' in DG
CSA = cfg['csa'] == '1'            # 0: hipBLASLt's expanded 1x32 weight scales (HostPreSwizzle), one dword load per step
assert W <= 4 and R * S == 16 and NT * S <= 16 and K % 256 == 0 and 32 % R == 0
assert M % (R * G) == 0
TW = M // (R * G)
F, L = divmod(TW, W)
# global tile of workgroup-local tile u: TA*u + TB*gidx (tord=s: all workgroups in one row window; c: contiguous)
TA, TB = (G, 1) if cfg['tord'] == 's' else (1, TW)
KB = K // 32
BPS = 4 * S
assert BPS % 8 == 0 and KB % BPS == 0
NST = KB // BPS
assert L in (0, 1) and (L == 0 or NST % W == 0)
SPW = NST // W if L else 0
DSTEP = BPS // 8 * 256
C8 = K // 256
RP = 8
assert NT <= 8
MAG, SH = next((m, 5) for m in range(1, 64) if all((i * m) >> 5 == i // S for i in range(16)))
NTX = ' nt' if cfg['nt'] == '1' else ''
# step sequence: (segment, local step); segments 0..F-1 full tiles, F = split part
SEGS = [('f', f) for f in range(F)] + ([('x', 0)] if L else [])
STEPS = [(i, s) for i, sg in enumerate(SEGS) for s in range(NST if sg[0] == 'f' else SPW)]
TOT = len(STEPS)
FIRST = {}
for j, (i, s) in enumerate(STEPS):
    FIRST.setdefault(i, j)
LAST = {i: max(j for j, (i2, _) in enumerate(STEPS) if i2 == i) for i in range(len(SEGS))}
D = min(D, TOT)
assert NPR * NST - D > NST - 1, 'panel slot reuse before its last read'

# ---- LDS ----
NXL = -(-(NT * K) // 1024); NXLW = -(-NXL // W)
SBBYTES = NST * BPS // 8 * 256; NSBL = -(-SBBYTES // 1024); NSBW = -(-NSBL // W)
XLDS = 0
SBLDS = NXLW * W * 1024
CXLDS = SBLDS + NSBW * W * 1024
PANLDS = CXLDS + W * 1024
REDLDS = PANLDS + W * NPR * 256
LDS = REDLDS + W * 256

# ---- VGPRs ----
vn = [1]
def V(n=1, al=1):
    vn[0] = (vn[0] + al - 1) // al * al; r = vn[0]; vn[0] += n; return r
vl, vg, vi, vr, vq, vko = (V() for _ in range(6))
vA = [V() for _ in range(len(SEGS))]
vSAl = [V() for _ in range(NPR)]
vSAx = V()
PV = cfg['pv'] == '1'               # scale rows by regular dword loads to VGPRs + ds_write (no LDS-DMA ordering assumption)
vPV = [V(), V()]; vPW = V()
vEW, vER, vOUT, vX, vBa, vRED = (V() for _ in range(6))
vT = V(8)
ACC = [V(4, 4), V(4, 4)]
TMP = V(4)
vSA = V(LA + 1) if CSA else V(D)
if not CSA:
    vSAa = [V() for _ in SEGS]; vSAs = [V() for _ in SEGS]
SBREG = V(NST); SBX = V(max(SPW, 1))
BREG = V(8 * NST, 4); BX = V(8 * max(SPW, 1), 4)
NV = (vn[0] + 3) // 4 * 4
NA = 8 * D
assert NV + NA <= 512, (NV, NA)
t0, t1, t2, t3, t4, t5, t6, t7 = (vT + k for k in range(8))

L_ = []
e = L_.append
if 'empty' in DG:   # launch floor: every wave ends at once
    e('s_endpgm')
if TSM:
    e('s_memrealtime s[80:81]')
e('s_load_dwordx2 s[20:21], s[0:1], 48')   # D
e('s_load_dword s22, s[0:1], 72')          # ldD
e('s_load_dword s23, s[0:1], 88')          # alpha
e(f'v_and_b32 v{vl}, 63, v0')
e(f'v_lshrrev_b32 v{t0}, 6, v0')
e(f'v_readfirstlane_b32 s14, v{t0}')       # wave w
e(f'v_lshrrev_b32 v{vg}, 4, v{vl}')
e(f'v_and_b32 v{vi}, 15, v{vl}')
e(f'v_mul_u32_u24 v{vr}, {MAG}, v{vi}')
e(f'v_lshrrev_b32 v{vr}, {SH}, v{vr}')     # r (token for B)
e(f'v_mul_u32_u24 v{vq}, {S}, v{vr}')
e(f'v_sub_u32 v{vq}, v{vi}, v{vq}')        # q
if cfg['xcd'] == '1':
    assert G % 8 == 0
    e('s_and_b32 s15, s13, 7'); e(f's_mul_i32 s15, s15, {G // 8}'); e('s_lshr_b32 s16, s13, 3'); e('s_add_u32 s15, s15, s16')
else:
    e('s_mov_b32 s15, s13')
e(f's_mul_i32 s17, s14, {TA}'); e(f's_mul_i32 s16, s15, {TB}'); e('s_add_u32 s17, s17, s16')    # tile of full tile f=0: w*TA + gidx*TB
e(f's_mul_i32 s19, s17, {R}')                                    # its first row
e(f's_mov_b32 s68, {K}')
e(f'v_lshrrev_b32 v{vko}, 1, v{vg}')
e(f'v_mul_u32_u24 v{vko}, {S * 32}, v{vko}')
e(f'v_and_b32 v{t0}, 1, v{vg}')
e(f'v_lshl_add_u32 v{vko}, v{t0}, 4, v{vko}')
e(f'v_lshl_add_u32 v{vko}, v{vq}, 5, v{vko}')   # q*32 + (g>>1)*S*32 + (g&1)*16
e(f'v_add_u32 v{t1}, s19, v{vr}')
e(f'v_mul_u32_u24 v{vA[0]}, s68, v{t1}')
e(f'v_add_u32 v{vA[0]}, v{vA[0]}, v{vko}')
for f in range(1, F):
    e(f'v_add_u32 v{vA[f]}, {f * W * TA * R * K}, v{vA[0]}')
if L:   # split tile u = F*W (tile index F*W*G + gidx), this wave's K steps [w*SPW, (w+1)*SPW)
    e(f's_mul_i32 s26, s15, {TB * R * K}'); e(f's_add_u32 s26, s26, {F * W * TA * R * K}')
    e(f's_mul_i32 s27, s14, {SPW * 128 * S}'); e('s_add_u32 s26, s26, s27')
    e(f'v_mul_u32_u24 v{vA[F]}, s68, v{vr}')
    e(f'v_add_u32 v{vA[F]}, v{vA[F]}, v{vko}')
    e(f'v_add_u32 v{vA[F]}, s26, v{vA[F]}')
def srd(base, dst, rec):
    e(f's_mov_b32 s{dst}, s{base}')
    e(f's_and_b32 s{dst+1}, s{base+1}, 0xffff')
    e(f's_mov_b32 s{dst+2}, {rec}')
    e(f's_mov_b32 s{dst+3}, 0x20000')
e(f's_mul_i32 s48, s10, {K}'); srd(2, 28, 's48')
e('s_add_u32 s50, s10, 31'); e('s_lshr_b32 s50, s50, 5'); e(f's_mul_i32 s50, s50, {KB if CSA else K}'); srd(6, 36, 's50')
e('s_mov_b64 s[58:59], exec')
e('s_mov_b32 s55, 4096'); e('s_mov_b32 s54, 8192'); e('s_mov_b32 s53, 12288')
def off(o):
    return {0: '0', 1: 's55', 2: 's54', 3: 's53'}[o // 4096], o % 4096
e('s_lshl_b32 s18, s14, 10')               # w*1024
e(f's_mul_i32 s24, s14, {NPR * 256}'); e(f's_add_u32 s24, s24, {PANLDS}')
e(f'v_mul_u32_u24 v{t2}, {S}, v{vg}')
e(f'v_add_u32 v{t2}, v{t2}, v{vq}')        # g*S + q
e(f'v_add_u32 v{t2}, s24, v{t2}')
for p in range(NPR):
    e(f'v_add_u32 v{vSAl[p]}, {p * 256}, v{t2}')
if L:
    e(f's_mul_i32 s27, s14, {SPW * BPS}')
    e(f'v_add_u32 v{vSAx}, s27, v{vSAl[F % NPR]}')
e(f'v_lshlrev_b32 v{t3}, 2, v{vl}')
if not CSA:
    e(f'v_mul_u32_u24 v{t2}, {S}, v{vg}'); e(f'v_add_u32 v{t2}, v{t2}, v{vq}')
    e(f'v_lshrrev_b32 v{t4}, 3, v{t2}'); e(f'v_and_b32 v{t5}, 3, v{t2}'); e(f'v_lshl_add_u32 v{t4}, v{t4}, 2, v{t5}')
    e(f'v_lshlrev_b32 v{t4}, 6, v{t4}')                 # d3*256 + d5*64
    e(f'v_bfe_u32 v{t5}, v{t2}, 2, 1'); e(f'v_lshlrev_b32 v{t5}, 4, v{t5}')   # 16*d4
    for i, sg in enumerate(SEGS):
        if sg[0] == 'f':
            e(f's_add_u32 s25, s17, {sg[1] * W * TA}')
        else:
            e(f's_mul_i32 s25, s15, {TB}'); e(f's_add_u32 s25, s25, {F * W * TA}')
        e(f's_mul_i32 s25, s25, {R}')
        e(f'v_add_u32 v{t6}, s25, v{vr}')               # row
        e(f'v_lshrrev_b32 v{t7}, 5, v{t6}'); e(f'v_mul_u32_u24 v{t7}, {C8 * 256}, v{t7}')
        e(f'v_and_b32 v{t0}, 15, v{t6}'); e(f'v_lshl_add_u32 v{t7}, v{t0}, 2, v{t7}')
        e(f'v_add_u32 v{vSAa[i]}, v{t7}, v{t4}')
        if sg[0] == 'x':
            e(f's_mul_i32 s27, s14, {SPW * DSTEP}'); e(f'v_add_u32 v{vSAa[i]}, s27, v{vSAa[i]}')
        e(f'v_bfe_u32 v{t0}, v{t6}, 4, 1'); e(f'v_lshl_add_u32 v{vSAs[i]}, v{t0}, 3, v{t5}')

issue = []
lq = []
def wait_v(idx):   # loads only (vmst=1: the original count including stores, for the re-verification)
    return min(sum(1 for x in issue[idx + 1:] if cfg['vmst'] == '1' or x[0] != 'ST'), 63)
def wait_l(idx): return min(len(lq) - 1 - idx, 15)
def panel_load(i):                         # scale row of segment i's tile -> slot i % NPR
    if 'nosc' in DG or not CSA: return
    if SEGS[i][0] == 'f':
        e(f's_add_u32 s25, s17, {SEGS[i][1] * W * TA}')
    else:
        e(f's_mul_i32 s25, s15, {TB}'); e(f's_add_u32 s25, s25, {F * W * TA}')
    e(f's_mul_i32 s25, s25, {R}'); e('s_lshr_b32 s25, s25, 5'); e(f's_mul_i32 s25, s25, {KB}')
    if PV:
        e(f'buffer_load_dword v{vPV[i % 2]}, v{t3}, s[36:39], s25 offen offset:0'); issue.append(('P', i))
        return
    e(f's_add_u32 m0, s24, {(i % NPR) * 256}'); e('s_nop 0')
    e(f'buffer_load_dword v{t3}, s[36:39], s25 offen offset:0 lds'); issue.append(('P', i))
def panel_write(i):   # PV: after an in-order wait covering ('P', i)
    e(f'ds_write_b32 v{vPW}, v{vPV[i % 2]} offset:{(i % NPR) * 256}'); lq.append(('PW', i))
def emit_load(j):
    i, s = STEPS[j]; k = j % D
    for i2 in range(1, len(SEGS)):
        if FIRST[i2] - LA == j:
            panel_load(i2)
    for h in range(2):
        so, im = off(s * 128 * S + h * 64 * S)
        e(f'buffer_load_dwordx4 a[{8*k+4*h}:{8*k+4*h+3}], v{vA[i]}, s[28:31], {so} offen offset:{im}{NTX}')
        issue.append(('A', j))
    if not CSA:   # expanded scales: dword per lane per step (byte selected by shift at use)
        so, im = off(s * DSTEP)
        e(f'buffer_load_dword v{vSA + k}, v{vSAa[i]}, s[36:39], {so} offen offset:{im}')
        issue.append(('A', j))
def sread(j):
    if 'nosc' in DG or not CSA: return
    i, s = STEPS[j]
    a_ = vSAx if SEGS[i][0] == 'x' else vSAl[i % NPR]
    e(f'ds_read_u8 v{vSA + j % (LA + 1)}, v{a_} offset:{s * BPS}'); lq.append(('S', j))

panel_load(0)
for j in range(min(XP, D)):
    emit_load(j)
e(f's_mul_i32 s49, s11, {K}'); srd(4, 32, 's49')
e('s_add_u32 s51, s11, 31'); e('s_lshr_b32 s51, s51, 5'); e(f's_mul_i32 s51, s51, {K}'); srd(8, 40, 's51')
e(f'v_lshlrev_b32 v{vX}, 4, v{vl}')
for c in range(NXLW):
    e(f's_add_u32 m0, s18, {XLDS + c * W * 1024}'); e(f's_add_u32 s67, s18, {c * W * 1024}'); e('s_nop 0')
    e(f'buffer_load_dwordx4 v{vX}, s[32:35], s67 offen offset:0 lds'); issue.append(('X', c))
for c in range(NSBW):
    e(f's_add_u32 m0, s18, {SBLDS + c * W * 1024}'); e(f's_add_u32 s67, s18, {c * W * 1024}'); e('s_nop 0')
    e(f'buffer_load_dwordx4 v{vX}, s[40:43], s67 offen offset:0 lds'); issue.append(('SB', c))
last_lds = len(issue) - 1
for j in range(min(XP, D), D):
    emit_load(j)

# epilogue lanes: r = l % 8, token = l / 8
e(f'v_lshlrev_b32 v{vEW}, 6, v{vi}')
e(f'v_lshl_add_u32 v{vEW}, v{vg}, 4, v{vEW}')
e(f'v_add_u32 v{vEW}, s18, v{vEW}')
e(f'v_and_b32 v{t0}, 7, v{vl}')
e(f'v_lshrrev_b32 v{t1}, 3, v{vl}')
e(f'v_mul_u32_u24 v{vER}, {S * 16}, v{t1}')
e(f'v_mul_u32_u24 v{t2}, {S}, v{t0}')
e(f'v_add_u32 v{vER}, v{vER}, v{t2}')
e(f'v_lshlrev_b32 v{vER}, 2, v{vER}')
e(f'v_add_u32 v{vER}, s18, v{vER}')
e(f'v_lshlrev_b32 v{vRED}, 2, v{vl}')
e(f'v_add_u32 v{vRED}, {REDLDS}, v{vRED}')
e(f'v_cmp_gt_u32 s[56:57], {R}, v{t0}')
e(f'v_cmp_gt_u32 s[62:63], s11, v{t1}')
e('s_and_b64 s[56:57], s[56:57], s[62:63]')
e('s_waitcnt lgkmcnt(0)')
e(f'v_mul_lo_u32 v{vOUT}, v{t1}, s22')
e(f'v_add_u32 v{t2}, s19, v{t0}')
e(f'v_lshl_add_u32 v{vOUT}, v{t2}, 1, v{vOUT}')   # token*ldD + 2*row (full tile f=0 of this wave)
if cfg['edpp'] == '1':   # register epilogue lanes: q = l&3 selects acc[q]; quad sum; lane 4t (t = (l>>2)&3) of group g stores row g
    e(f'v_and_b32 v{t0}, 3, v{vl}')
    e(f'v_cmp_eq_u32 s[74:75], 1, v{t0}'); e(f'v_cmp_eq_u32 s[60:61], 2, v{t0}'); e(f'v_cmp_eq_u32 s[62:63], 3, v{t0}')
    e(f'v_cmp_eq_u32 s[56:57], 0, v{t0}')
    e(f'v_bfe_u32 v{t1}, v{vl}, 2, 2')
    e(f'v_cmp_gt_u32 vcc, s11, v{t1}')
    e('s_and_b64 s[56:57], s[56:57], vcc')
    e(f'v_mul_lo_u32 v{vOUT}, v{t1}, s22')
    e(f'v_add_u32 v{t2}, s19, v{vg}')
    e(f'v_lshl_add_u32 v{vOUT}, v{t2}, 1, v{vOUT}')
e('s_add_u32 s71, s11, -1'); e('s_mul_i32 s71, s71, s22'); e('s_lshl_b32 s72, s10, 1'); e('s_add_u32 s71, s71, s72')
srd(20, 44, 's71')
e(f'v_mul_u32_u24 v{vBa}, s68, v{vr}')
e(f'v_add_u32 v{vBa}, v{vBa}, v{vko}')
e(f'v_mul_u32_u24 v{t2}, {S}, v{vg}')
e(f'v_add_u32 v{t2}, v{t2}, v{vq}')
e(f'v_lshrrev_b32 v{t4}, 3, v{t2}')
e(f'v_and_b32 v{t5}, 3, v{t2}')
e(f'v_lshl_add_u32 v{t4}, v{t4}, 2, v{t5}')
e(f'v_lshlrev_b32 v{t4}, 6, v{t4}')
e(f'v_bfe_u32 v{t5}, v{t2}, 2, 1')
e(f'v_lshlrev_b32 v{t5}, 4, v{t5}')        # SB byte shift 16*d4
e(f'v_lshlrev_b32 v{t6}, 2, v{vr}')
e(f'v_add_u32 v{t6}, {SBLDS}, v{t6}')
e(f'v_add_u32 v{t6}, v{t6}, v{t4}')        # SB address of step 0
if L:
    e(f's_mul_i32 s27, s14, {SPW * DSTEP}'); e(f'v_add_u32 v{t7}, s27, v{t6}')
    e(f's_mul_i32 s27, s14, {SPW * 128 * S}'); e(f'v_add_u32 v{t3}, s27, v{vBa}')
e(f's_waitcnt vmcnt({wait_v(last_lds)})')
e('s_barrier')
for s in range(NST):
    e(f'ds_read_b32 v{SBREG + s}, v{t6} offset:{s * DSTEP}')
    for h in range(2):
        e(f'ds_read_b128 v[{BREG + 8*s + 4*h}:{BREG + 8*s + 4*h + 3}], v{vBa} offset:{XLDS + s * 128 * S + h * 64 * S}')
for s in range(SPW):
    e(f'ds_read_b32 v{SBX + s}, v{t7} offset:{s * DSTEP}')
    for h in range(2):
        e(f'ds_read_b128 v[{BX + 8*s + 4*h}:{BX + 8*s + 4*h + 3}], v{t3} offset:{XLDS + s * 128 * S + h * 64 * S}')
e('s_waitcnt lgkmcnt(0)')
for s in range(NST):
    e(f'v_lshrrev_b32 v{SBREG + s}, v{t5}, v{SBREG + s}')
for s in range(SPW):
    e(f'v_lshrrev_b32 v{SBX + s}, v{t5}, v{SBX + s}')
if cfg['zb'] == '1':   # B columns of absent tokens (token >= n) zeroed: less MFMA switching at the power cap
    e(f'v_cmp_gt_u32 vcc, s11, v{vr}')
    for r_ in list(range(BREG, BREG + 8 * NST)) + list(range(BX, BX + 8 * SPW)):
        e(f'v_cndmask_b32 v{r_}, 0, v{r_}, vcc')
e(f'v_lshlrev_b32 v{t3}, 2, v{vl}')        # panel LDS-DMA voffset again (t3 reused above)
if PV:
    assert all(FIRST[i + 1] - LA - D > FIRST[i - 1] - LA for i in range(1, len(SEGS) - 1)), 'PV ring of 2'
    e(f'v_add_u32 v{vPW}, s24, v{t3}')
    panel_write(0)
for j in range(min(LA, TOT)):
    sread(j)

def epi_a(i):
    if 'noepi' in DG: return
    a0 = ACC[i % 2]
    e(f's_nop {cfg["snop"]}')
    if cfg['edpp'] == '1':
        e(f'v_mov_b32 v{TMP}, v{a0}')
        e(f'v_cndmask_b32 v{TMP}, v{TMP}, v{a0+1}, s[74:75]')
        e(f'v_cndmask_b32 v{TMP}, v{TMP}, v{a0+2}, s[60:61]')
        e(f'v_cndmask_b32 v{TMP}, v{TMP}, v{a0+3}, s[62:63]')
        e('s_nop 1')
        e(f'v_add_f32_dpp v{TMP+1}, v{TMP}, v{TMP} quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf')
        e('s_nop 1')
        e(f'v_add_f32_dpp v{TMP}, v{TMP+1}, v{TMP+1} quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf')
        if SEGS[i][0] == 'x':
            e(f's_lshl_b32 s27, s14, 8'); e(f'v_add_u32 v{t0}, s27, v{vRED}')
            e(f'ds_write_b32 v{t0}, v{TMP}'); lq.append(('RW', i))
            return
        e(f'v_mul_f32 v{TMP}, s23, v{TMP}')
        e(f'v_cvt_pk_bf16_f32 v{TMP}, v{TMP}, v{TMP}')
        store(2 * R * SEGS[i][1] * W * TA, TMP, i)
        return
    e(f'ds_write_b128 v{vEW}, v[{a0}:{a0+3}] offset:{CXLDS}'); lq.append(('EW', i))
    for q in range(S):
        e(f'ds_read_b32 v{TMP + q}, v{vER} offset:{CXLDS + q * 68}'); lq.append(('ER', i))
def store(o, reg, seg=None):
    if 'nost' in DG: return
    if seg is not None and 'nostmid' in DG and seg < F - 1: return
    if seg is not None and 'nostend' in DG and seg >= F - 1: return
    if seg is not None and cfg['stmask'] and cfg['stmask'][seg] == '0': return
    e('s_mov_b64 exec, s[56:57]')
    if o < 4096:
        e(f'buffer_store_short v{reg}, v{vOUT}, s[44:47], 0 offen offset:{o}')
    else:
        e(f's_mov_b32 s65, {o}')
        e(f'buffer_store_short v{reg}, v{vOUT}, s[44:47], s65 offen offset:0')
    issue.append(('ST', o))
    e('s_mov_b64 exec, s[58:59]')
def epi_b(i):
    if 'noepi' in DG or cfg['edpp'] == '1': return
    idx = max(n for n, x in enumerate(lq) if x == ('ER', i))
    e(f's_waitcnt lgkmcnt({wait_l(idx)})')
    for q in range(1, S):
        e(f'v_add_f32 v{TMP}, v{TMP}, v{TMP + q}')
    if SEGS[i][0] == 'x':   # split part: partial diagonal sum to the reduction slot of this wave
        e(f's_lshl_b32 s27, s14, 8'); e(f'v_add_u32 v{t0}, s27, v{vRED}')
        e(f'ds_write_b32 v{t0}, v{TMP}'); lq.append(('RW', i))
        return
    e(f'v_mul_f32 v{TMP}, s23, v{TMP}')
    e(f'v_cvt_pk_bf16_f32 v{TMP}, v{TMP}, v{TMP}')
    store(2 * R * SEGS[i][1] * W * TA, TMP)

pending = []
def flush(p):   # stage A of a segment only after stage B of every earlier segment (shared TMP and LDS tile)
    _, ii, st_ = p
    if st_ == 0:
        for q_ in [x for x in pending if x[2] == 1 and x[1] < ii]:
            pending.remove(q_); epi_b(q_[1])
    (epi_a if st_ == 0 else epi_b)(ii)
for j in range(TOT):
    i, s = STEPS[j]; k = j % D
    need = max(max(n for n, x in enumerate(issue) if x == ('A', j)), last_lds)
    lneed = [n for n, x in enumerate(lq) if x == ('S', j)]
    w_ = f'vmcnt({wait_v(need)})' + (f' lgkmcnt({wait_l(max(lneed))})' if lneed else '')
    e(f's_waitcnt {w_}')
    if PV and 'nosc' not in DG and CSA:
        for i2 in range(1, len(SEGS)):
            if FIRST[i2] - LA == j:
                e(f's_waitcnt vmcnt({wait_v(issue.index(("P", i2)))})'); panel_write(i2)
    if not CSA:
        e(f'v_lshrrev_b32 v{vSA + k}, v{vSAs[i]}, v{vSA + k}'); e('s_nop 4')
    a0 = ACC[i % 2]
    b0 = (BX if SEGS[i][0] == 'x' else BREG) + 8 * s
    sb = (SBX if SEGS[i][0] == 'x' else SBREG) + s
    src_c = '0' if s == 0 else f'v[{a0}:{a0+3}]'
    if TSM and j in (0, TOT - 1):
        e(f's_memrealtime s[{82 if j == 0 else 84}:{83 if j == 0 else 85}]')
    if 'nomfma' not in DG:
        e(f'v_mfma_scale_f32_16x16x128_f8f6f4 v[{a0}:{a0+3}], a[{8*k}:{8*k+7}], v[{b0}:{b0+7}], {src_c}, v{vSA + (j % (LA + 1) if CSA else k)}, v{sb} op_sel:[0,0,0] op_sel_hi:[0,0,0] cbsz:0 blgp:0')
    if j + D < TOT:
        emit_load(j + D)
    if j + LA < TOT:
        sread(j + LA)
    if j == LAST[i]:
        pending += [(j + E1, i, 0), (j + E2, i, 1)]
        pending.sort()
    while pending and pending[0][0] <= j:
        flush(pending.pop(0))
e('s_nop 15')
while pending:
    flush(pending.pop(0))
if L and 'noepi' not in DG:   # combine the split tile: partials of waves 0..W-1 in order, by wave 0
    e('s_waitcnt lgkmcnt(0)')
    e('s_barrier')
    e('s_cmp_eq_u32 s14, 0')
    e('s_cbranch_scc0 .Lsplit_done')
    for w2 in range(W):
        e(f'ds_read_b32 v{TMP + w2}, v{vRED} offset:{w2 * 256}')
    e('s_waitcnt lgkmcnt(0)')
    for w2 in range(1, W):
        e(f'v_add_f32 v{TMP}, v{TMP}, v{TMP + w2}')
    e(f'v_mul_f32 v{TMP}, s23, v{TMP}')
    e(f'v_cvt_pk_bf16_f32 v{TMP}, v{TMP}, v{TMP}')
    # split tile rows: (F*W*G + gidx)*R; vOUT holds wave 0's tile f=0 row gidx*R
    store(2 * R * F * W * TA, TMP, F)
    e('.Lsplit_done:')
if TSM:   # record [start, first MFMA, last MFMA, end of work, stores acked, hw_id, xcc_id, gw] at ws + gw*32
    e('s_memrealtime s[86:87]')
    e('s_waitcnt vmcnt(0)')
    e('s_memrealtime s[88:89]')
    e('s_load_dwordx2 s[76:77], s[0:1], 64')
    e('s_getreg_b32 s92, hwreg(HW_REG_HW_ID)')
    e('s_getreg_b32 s93, hwreg(HW_REG_XCC_ID)')
    e(f's_mul_i32 s94, s15, {W}'); e('s_add_u32 s94, s94, s14')
    e('s_waitcnt lgkmcnt(0)')
    e('s_mov_b64 exec, 1')
    for k_, r_ in enumerate((80, 82, 84, 86)):
        e(f'v_mov_b32 v{t0 + k_}, s{r_}')
    for k_, r_ in enumerate((88, 92, 93, 94)):
        e(f'v_mov_b32 v{t4 + k_}, s{r_}')
    e('s_lshl_b32 s94, s94, 5')
    e(f'v_mov_b32 v{vX}, s94')
    e('s_and_b32 s77, s77, 0xffff'); e('s_mov_b32 s78, 0x7fffffff'); e('s_mov_b32 s79, 0x20000')
    e(f'buffer_store_dwordx4 v[{t0}:{t0+3}], v{vX}, s[76:79], 0 offen offset:0')
    e(f'buffer_store_dwordx4 v[{t4}:{t4+3}], v{vX}, s[76:79], 0 offen offset:16')
e('s_endpgm')

L_ = [x for x in L_ if x is not None]
kd.write(out, NAME, L_, NV, NA, LDS, W, 'gen7 ' + ' '.join(f'{k}={v}' for k, v in cfg.items()))
print(out, f'TW={TW} F={F} L={L} SPW={SPW} steps={TOT} NT={NT} G={G} W={W} D={D} vgpr={NV} agpr={NA} lds={LDS} vm={len(issue)}')
