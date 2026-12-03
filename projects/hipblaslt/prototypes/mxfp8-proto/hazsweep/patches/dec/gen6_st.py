"""gen6.py OUT.s [key=value ...]: bandwidth-bound decode kernel (hand-written assembly, gfx950), small N, large M.

Grid G workgroups of W waves; NW = G*W waves, each owning T row tiles of R weight rows (hipBLASLt A rows, M) over
the whole K for up to NT tokens (N). Tile t of wave gw is tile index gw*T + t (tord=c, contiguous rows per wave) or
t*NW + gw (tord=s, at any moment all waves work in one contiguous window of rows).
Row-slice packing (skinny gen3): A rows of the 16x16x128 scaled MFMA are (row r, K slice q), i = S r + q; B columns
(token t, slice q'); the diagonal q = q' is summed in the epilogue. R*S = 16 and S = 4: every weight load
instruction covers whole 128-byte lines (4 rows x 256 contiguous bytes).

Weights stream global -> AGPRs through a ring of D MFMA steps across tile boundaries (step j in slot j % D; the load
of step j + D is issued right after MFMA j), non-temporal. Weight scales: FlyDSL's compact 32x32-block tensor
[M/32, K/32]; one 192-byte scale row per tile (R | 32) is LDS-DMA'd into a per-wave ring of NPR slots, issued just
before the weight loads of the step LA steps ahead of the tile's first step, and read per step with ds_read_u8 LA
steps ahead. Activations and activation scales: LDS-DMA once per workgroup (split over the waves); activation scales
kept in VGPRs (pre-shifted); activation fragments resident in VGPRs (bres=1) or read from LDS one step ahead (bres=0).
No VALU in the step loop. Epilogue per tile in two stages (E1, E2 steps after the tile's last MFMA): accumulator to a
per-wave LDS tile and diagonal reads, then sum, bf16 convert and store.

Keys: M K NT R S G W D XP LA NPR nt xcd tord bres E1 E2 diag(noepi,nomfma) name.
"""
import sys

out = sys.argv[1]
cfg = dict(M='25600', K='6144', NT='1', R='4', S='4', G='256', W='5', D='12', XP='4', LA='4', NPR='3', nt='1',
           xcd='1', tord='s', bres='0', E1='2', E2='5', diag='', name='dec_stream6', snop='7', lb='0', acc2='0', dst='0', stf='')
for a_ in sys.argv[2:]:
    k_, v_ = a_.split('=', 1)
    cfg[k_] = v_
M, K, NT, R, S = (int(cfg[k]) for k in ('M', 'K', 'NT', 'R', 'S'))
G, W, D, XP, LA, NPR = (int(cfg[k]) for k in ('G', 'W', 'D', 'XP', 'LA', 'NPR'))
E1, E2 = int(cfg['E1']), int(cfg['E2'])
NAME = cfg['name']; DG = cfg['diag']; BRES = cfg['bres'] == '1'; STR = cfg['tord'] == 's'
NW = G * W
assert R * S <= 16 and NT * S <= 16 and K % 256 == 0 and 32 % R == 0
assert M % (NW * R) == 0, 'exact fit only'
T = M // (NW * R)
KB = K // 32
BPS = 4 * S
assert BPS % 8 == 0 and KB % BPS == 0
NST = KB // BPS
TOT = T * NST
D = min(D, TOT)
assert LA < NST and E1 < E2 < NST + E1
C8 = K // 256
DSTEP = BPS // 8 * 256              # SB (1x32 activation scales, preswizzled) address step per MFMA step
RP = 8 if R <= 8 else 16
assert NT <= 64 // RP
MAG, SH = next((m, 5) for m in range(1, 64) if all((i * m) >> 5 == i // S for i in range(16)))
NTX = ' nt' if cfg['nt'] == '1' else ''
FULLA = R * S == 16
LB = cfg['lb'] == '1'; ACC2 = cfg['acc2'] == '1'; DST = cfg['dst'] == '1'
STF = ''.join(' ' + x for x in cfg['stf'].split(',') if x)
DQ = D - 1 if LB else D            # steps issued ahead of the step being consumed
STRIDE = NW if STR else 1           # tile index step between a wave's tiles

# ---- LDS ----
NXL = -(-(NT * K) // 1024); NXLW = -(-NXL // W)
SBBYTES = NST * BPS // 8 * 256; NSBL = -(-SBBYTES // 1024); NSBW = -(-NSBL // W)
XLDS = 0
SBLDS = NXLW * W * 1024
CXLDS = SBLDS + NSBW * W * 1024
PANLDS = CXLDS + W * 1024
LDS = PANLDS + W * NPR * 256

# ---- VGPRs ----
vn = [1]
def V(n=1, al=1):
    vn[0] = (vn[0] + al - 1) // al * al; r = vn[0]; vn[0] += n; return r
vl, vg, vi, vr, vq, vko = (V() for _ in range(6))
vA = [V() for _ in range(T)]
vSAl = [V() for _ in range(NPR)]
vEW, vER, vOUT, vX, vBa = (V() for _ in range(5))
vT = V(8)
ACC = [V(4, 4), V(4, 4)]
ACCB = [V(4, 4), V(4, 4)] if ACC2 else None
TMP = V(4)
RES = V(T) if DST else None
vSA = V(LA + 1)
SBREG = V(NST)
BREG = V(8 * NST, 4) if BRES else V(16, 4)
NV = (vn[0] + 3) // 4 * 4
NA = 8 * D
assert NV + NA <= 512, (NV, NA)
if W > 4:
    assert NV + NA <= 256, ('two waves on one SIMD', NV, NA)
t0, t1, t2, t3, t4, t5, t6, t7 = (vT + k for k in range(8))

L = []
e = L.append
TSM = 'ts' in DG
if TSM:
    e('s_memrealtime s[80:81]')
e('s_load_dwordx2 s[20:21], s[0:1], 48')   # D
e('s_load_dword s22, s[0:1], 72')          # ldD
e('s_load_dword s23, s[0:1], 88')          # alpha
e(f'v_and_b32 v{vl}, 63, v0')
e(f'v_lshrrev_b32 v{t0}, 6, v0')
e(f'v_readfirstlane_b32 s14, v{t0}')       # wave
e(f'v_lshrrev_b32 v{vg}, 4, v{vl}')        # g
e(f'v_and_b32 v{vi}, 15, v{vl}')           # i
e(f'v_mul_u32_u24 v{vr}, {MAG}, v{vi}')
e(f'v_lshrrev_b32 v{vr}, {SH}, v{vr}')     # r = i / S (= token for B)
e(f'v_mul_u32_u24 v{vq}, {S}, v{vr}')
e(f'v_sub_u32 v{vq}, v{vi}, v{vq}')        # q
if cfg['xcd'] == '1':
    assert G % 8 == 0
    e('s_and_b32 s15, s13, 7'); e(f's_mul_i32 s15, s15, {G // 8}'); e('s_lshr_b32 s16, s13, 3'); e('s_add_u32 s15, s15, s16')
else:
    e('s_mov_b32 s15, s13')
e(f's_mul_i32 s16, s15, {W}'); e('s_add_u32 s16, s16, s14')     # gw
e(f's_mul_i32 s17, s16, {1 if STR else T}')                     # tile index of tile 0
e(f's_mul_i32 s19, s17, {R}')                                    # first row of tile 0
e(f's_mov_b32 s68, {K}')
e(f'v_lshrrev_b32 v{vko}, 1, v{vg}')
e(f'v_mul_u32_u24 v{vko}, {S * 32}, v{vko}')
e(f'v_and_b32 v{t0}, 1, v{vg}')
e(f'v_lshl_add_u32 v{vko}, v{t0}, 4, v{vko}')
e(f'v_lshl_add_u32 v{vko}, v{vq}, 5, v{vko}')   # K byte offset: q*32 + (g>>1)*S*32 + (g&1)*16
e(f'v_add_u32 v{t1}, s19, v{vr}')
e(f'v_mul_u32_u24 v{vA[0]}, s68, v{t1}')
e(f'v_add_u32 v{vA[0]}, v{vA[0]}, v{vko}')
for t in range(1, T):
    e(f'v_add_u32 v{vA[t]}, {t * STRIDE * R * K}, v{vA[0]}')
def srd(base, dst, rec):
    e(f's_mov_b32 s{dst}, s{base}')
    e(f's_and_b32 s{dst+1}, s{base+1}, 0xffff')
    e(f's_mov_b32 s{dst+2}, {rec}')
    e(f's_mov_b32 s{dst+3}, 0x20000')
e(f's_mul_i32 s48, s10, {K}'); srd(2, 28, 's48')
e('s_add_u32 s50, s10, 31'); e('s_lshr_b32 s50, s50, 5'); e(f's_mul_i32 s50, s50, {KB}'); srd(6, 36, 's50')
if not FULLA:
    e(f'v_cmp_gt_u32 s[60:61], {R * S}, v{vi}')
e('s_mov_b64 s[58:59], exec')
e('s_mov_b32 s55, 4096'); e('s_mov_b32 s54, 8192'); e('s_mov_b32 s53, 12288')
def off(o):
    return {0: '0', 1: 's55', 2: 's54', 3: 's53'}[o // 4096], o % 4096
e('s_lshl_b32 s18, s14, 10')               # wave*1024
e(f's_mul_i32 s24, s14, {NPR * 256}'); e(f's_add_u32 s24, s24, {PANLDS}')
e(f'v_mul_u32_u24 v{t2}, {S}, v{vg}')
e(f'v_add_u32 v{t2}, v{t2}, v{vq}')        # g*S + q (block within an MFMA step)
e(f'v_add_u32 v{t2}, s24, v{t2}')
for p in range(NPR):
    e(f'v_add_u32 v{vSAl[p]}, {p * 256}, v{t2}')
e(f'v_lshlrev_b32 v{t3}, 2, v{vl}')        # panel LDS-DMA voffset lane*4

issue = []                                 # vmcnt queue (in order)
lq = []                                    # LDS queue (lgkmcnt, in order)
def wait_v(idx):   # loads only: stores may retire out of order relative to loads, so they are not counted
    return min(len(issue) - 1 - idx, 63)   # hazsweep: stores counted (in-order model, pre-fix)
def wait_l(idx): return min(len(lq) - 1 - idx, 15)
def panel_load(t):                         # scale row of tile t -> slot t % NPR
    if 'nosc' in DG: return
    e(f's_add_u32 s25, s17, {t * STRIDE}'); e(f's_mul_i32 s25, s25, {R}'); e('s_lshr_b32 s25, s25, 5')
    e(f's_mul_i32 s25, s25, {KB}')
    e(f's_add_u32 m0, s24, {(t % NPR) * 256}'); e('s_nop 0')
    e(f'buffer_load_dword v{t3}, s[36:39], s25 offen offset:0 lds'); issue.append(('P', t))
def emit_load(j):
    t, s = divmod(j, NST); k = j % D
    if (j + LA) % NST == 0 and 0 < (j + LA) // NST < T:
        panel_load((j + LA) // NST)
    if not FULLA: e('s_mov_b64 exec, s[60:61]')
    for h in range(2):
        so, im = off(s * 128 * S + h * 64 * S)
        e(f'buffer_load_dwordx4 a[{8*k+4*h}:{8*k+4*h+3}], v{vA[t]}, s[28:31], {so} offen offset:{im}{NTX}')
        issue.append(('A', j))
    if not FULLA: e('s_mov_b64 exec, s[58:59]')
def sread(j):
    if 'nosc' in DG: return
    t, s = divmod(j, NST)
    e(f'ds_read_u8 v{vSA + j % (LA + 1)}, v{vSAl[t % NPR]} offset:{s * BPS}'); lq.append(('S', j))
def bread(j):
    if 'nob' in DG: return
    s = j % NST; b = BREG + 8 * (j % 2)
    for h in range(2):
        e(f'ds_read_b128 v[{b + 4*h}:{b + 4*h + 3}], v{vBa} offset:{XLDS + s * 128 * S + h * 64 * S}'); lq.append(('B', j))

panel_load(0)
for j in range(min(XP, DQ)):
    emit_load(j)
e(f's_mul_i32 s49, s11, {K}'); srd(4, 32, 's49')
e('s_add_u32 s51, s11, 31'); e('s_lshr_b32 s51, s51, 5'); e(f's_mul_i32 s51, s51, {K}'); srd(8, 40, 's51')
e(f'v_lshlrev_b32 v{vX}, 4, v{vl}')
for i in range(0 if 'nox' in DG else NXLW):
    e(f's_add_u32 m0, s18, {XLDS + i * W * 1024}'); e(f's_add_u32 s67, s18, {i * W * 1024}'); e('s_nop 0')
    e(f'buffer_load_dwordx4 v{vX}, s[32:35], s67 offen offset:0 lds'); issue.append(('X', i))
for i in range(0 if 'nox' in DG else NSBW):
    e(f's_add_u32 m0, s18, {SBLDS + i * W * 1024}'); e(f's_add_u32 s67, s18, {i * W * 1024}'); e('s_nop 0')
    e(f'buffer_load_dwordx4 v{vX}, s[40:43], s67 offen offset:0 lds'); issue.append(('SB', i))
last_lds = len(issue) - 1
for j in range(min(XP, DQ), DQ):
    emit_load(j)

# epilogue lanes: r = l % RP, token = l / RP
e(f'v_lshlrev_b32 v{vEW}, 6, v{vi}')
e(f'v_lshl_add_u32 v{vEW}, v{vg}, 4, v{vEW}')
e(f'v_add_u32 v{vEW}, s18, v{vEW}')
e(f'v_and_b32 v{t0}, {RP - 1}, v{vl}')
e(f'v_lshrrev_b32 v{t1}, {RP.bit_length() - 1}, v{vl}')
e(f'v_mul_u32_u24 v{vER}, {S * 16}, v{t1}')
e(f'v_mul_u32_u24 v{t2}, {S}, v{t0}')
e(f'v_add_u32 v{vER}, v{vER}, v{t2}')
e(f'v_lshlrev_b32 v{vER}, 2, v{vER}')
e(f'v_add_u32 v{vER}, s18, v{vER}')
e(f'v_cmp_gt_u32 s[56:57], {R}, v{t0}')
e(f'v_cmp_gt_u32 s[62:63], s11, v{t1}')
e('s_and_b64 s[56:57], s[56:57], s[62:63]')
e('s_waitcnt lgkmcnt(0)')
e(f'v_mul_lo_u32 v{vOUT}, v{t1}, s22')
e(f'v_add_u32 v{t2}, s19, v{t0}')
e(f'v_lshl_add_u32 v{vOUT}, v{t2}, 1, v{vOUT}')   # token*ldD + 2*row (tile 0)
e('s_add_u32 s71, s11, -1'); e('s_mul_i32 s71, s71, s22'); e('s_lshl_b32 s72, s10, 1'); e('s_add_u32 s71, s71, s72')
srd(20, 44, 's71')
# B LDS address: token*K + ko; SB: SBLDS + token*4 + d3*256 + d5*64 for b = g*S + q, byte 2*d4
e(f'v_mul_u32_u24 v{vBa}, s68, v{vr}')
e(f'v_add_u32 v{vBa}, v{vBa}, v{vko}')
e(f'v_mul_u32_u24 v{t2}, {S}, v{vg}')
e(f'v_add_u32 v{t2}, v{t2}, v{vq}')
e(f'v_lshrrev_b32 v{t4}, 3, v{t2}')
e(f'v_and_b32 v{t5}, 3, v{t2}')
e(f'v_lshl_add_u32 v{t4}, v{t4}, 2, v{t5}')
e(f'v_lshlrev_b32 v{t4}, 6, v{t4}')
e(f'v_bfe_u32 v{t5}, v{t2}, 2, 1')
e(f'v_lshlrev_b32 v{t5}, 4, v{t5}')        # shift 16*d4
e(f'v_lshlrev_b32 v{t6}, 2, v{vr}')
e(f'v_add_u32 v{t6}, {SBLDS}, v{t6}')
e(f'v_add_u32 v{t6}, v{t6}, v{t4}')        # SB address (step 0)
e(f's_waitcnt vmcnt({wait_v(last_lds)})')
if 'nox' not in DG: e('s_barrier')
for s in range(NST):
    e(f'ds_read_b32 v{SBREG + s}, v{t6} offset:{s * DSTEP}')
if BRES:
    for s in range(NST):
        for h in range(2):
            e(f'ds_read_b128 v[{BREG + 8*s + 4*h}:{BREG + 8*s + 4*h + 3}], v{vBa} offset:{XLDS + s * 128 * S + h * 64 * S}')
e('s_waitcnt lgkmcnt(0)')
for s in range(NST):
    e(f'v_lshrrev_b32 v{SBREG + s}, v{t5}, v{SBREG + s}')
for j in range(min(LA, TOT)):
    sread(j)
if not BRES:
    bread(0)

def epi_a(t):
    if 'noepi' in DG: return
    a0 = ACC[t % 2]
    e(f's_nop {cfg["snop"]}')
    if ACC2:
        b1 = ACCB[t % 2]
        e(f'v_pk_add_f32 v[{a0}:{a0+1}], v[{a0}:{a0+1}], v[{b1}:{b1+1}]')
        e(f'v_pk_add_f32 v[{a0+2}:{a0+3}], v[{a0+2}:{a0+3}], v[{b1+2}:{b1+3}]')
    e(f'ds_write_b128 v{vEW}, v[{a0}:{a0+3}] offset:{CXLDS}'); lq.append(('EW', t))
    for q in range(S):
        e(f'ds_read_b32 v{TMP + q}, v{vER} offset:{CXLDS + q * 68}'); lq.append(('ER', t))
def epi_b(t):
    if 'noepi' in DG: return
    idx = max(i for i, x in enumerate(lq) if x == ('ER', t))
    e(f's_waitcnt lgkmcnt({wait_l(idx)})')
    for q in range(1, S):
        e(f'v_add_f32 v{TMP}, v{TMP}, v{TMP + q}')
    e(f'v_mul_f32 v{TMP}, s23, v{TMP}')
    if DST:
        e(f'v_cvt_pk_bf16_f32 v{RES + t}, v{TMP}, v{TMP}')
        return
    e(f'v_cvt_pk_bf16_f32 v{TMP}, v{TMP}, v{TMP}')
    store(t, TMP)
def store(t, reg):
    if 'nost' in DG: return
    e('s_mov_b64 exec, s[56:57]')
    o = 2 * R * t * STRIDE
    if o < 4096:
        e(f'buffer_store_short v{reg}, v{vOUT}, s[44:47], 0 offen offset:{o}' + STF)
    else:
        e(f's_mov_b32 s65, {o}')
        e(f'buffer_store_short v{reg}, v{vOUT}, s[44:47], s65 offen offset:0' + STF)
    issue.append(('ST', t))
    e('s_mov_b64 exec, s[58:59]')

pending = []
for j in range(TOT):
    t, s = divmod(j, NST); k = j % D
    need = max(max(i for i, x in enumerate(issue) if x == ('A', j)), last_lds if last_lds >= 0 else 0)
    lneed = [i for i, x in enumerate(lq) if x in (('S', j), ('B', j))]
    w = f'vmcnt({wait_v(need)})'
    if lneed:
        w += f' lgkmcnt({wait_l(max(lneed))})'
    e(f's_waitcnt {w}')
    if LB and j + DQ < TOT:
        emit_load(j + DQ)
    a0 = ACC[t % 2] if not (ACC2 and s % 2) else ACCB[t % 2]
    b0 = BREG + 8 * (s if BRES else j % 2)
    src_c = '0' if s < (2 if ACC2 else 1) else f'v[{a0}:{a0+3}]'
    if TSM and j in (0, TOT - 1):
        e(f's_memrealtime s[{82 if j == 0 else 84}:{83 if j == 0 else 85}]')
    if 'nomfma' not in DG:
        e(f'v_mfma_scale_f32_16x16x128_f8f6f4 v[{a0}:{a0+3}], a[{8*k}:{8*k+7}], v[{b0}:{b0+7}], {src_c}, v{vSA + j % (LA + 1)}, v{SBREG + s} op_sel:[0,0,0] op_sel_hi:[0,0,0] cbsz:0 blgp:0')
    if not LB and j + D < TOT:
        emit_load(j + D)
    if not BRES and j + 1 < TOT:
        bread(j + 1)
    if j + LA < TOT:
        sread(j + LA)
    if s == NST - 1:
        pending += [(j + E1, 0, t), (j + E2, 1, t)]
        pending.sort()
    while pending and pending[0][0] <= j:
        _, st_, tt = pending.pop(0)
        (epi_a if st_ == 0 else epi_b)(tt)
e('s_nop 15')
for _, st_, tt in pending:
    (epi_a if st_ == 0 else epi_b)(tt)
if DST:
    for t in range(T):
        store(t, RES + t)
if TSM:   # record [start, first MFMA, last MFMA, last store issued, stores acked, hw_id, xcc_id, gw] at ws + gw*32
    e('s_memrealtime s[86:87]')
    e('s_waitcnt vmcnt(0)')
    e('s_memrealtime s[88:89]')
    e('s_load_dwordx2 s[76:77], s[0:1], 64')
    e('s_getreg_b32 s92, hwreg(HW_REG_HW_ID)')
    e('s_getreg_b32 s93, hwreg(HW_REG_XCC_ID)')
    e('s_waitcnt lgkmcnt(0)')
    e('s_mov_b64 exec, 1')
    for k_, r_ in enumerate((80, 82, 84, 86)):
        e(f'v_mov_b32 v{t0 + k_}, s{r_}')
    for k_, r_ in enumerate((88, 92, 93, 16)):
        e(f'v_mov_b32 v{t4 + k_}, s{r_}')
    e('s_lshl_b32 s94, s16, 5')
    e(f'v_mov_b32 v{vX}, s94')
    e('s_and_b32 s77, s77, 0xffff'); e('s_mov_b32 s78, 0x7fffffff'); e('s_mov_b32 s79, 0x20000')
    e(f'buffer_store_dwordx4 v[{t0}:{t0+3}], v{vX}, s[76:79], 0 offen offset:0')
    e(f'buffer_store_dwordx4 v[{t4}:{t4+3}], v{vX}, s[76:79], 0 offen offset:16')
e('s_endpgm')

pre = [f's_load_dwordx2 s[{2+2*i}:{3+2*i}], s[0:1], {8*i}' for i in range(5)] + [
    's_load_dword s12, s[0:1], 40', 's_waitcnt lgkmcnt(0)', 's_branch .Lmain', '.p2align 8', '.Lmain:']
body = '\n'.join(pre + L)
NTOT = NV + NA
src = f'''// relayout: v2 ; gen6 {' '.join(f'{k}={v}' for k, v in cfg.items())}
.amdgcn_target "amdgcn-amd-amdhsa--gfx950"
.amdhsa_code_object_version 4
.text
.protected {NAME}
.globl {NAME}
.p2align 8
.type {NAME},@function
{NAME}:
{body}
.L{NAME}_end:
.size {NAME}, .L{NAME}_end - {NAME}
.rodata
.p2align 6
.amdhsa_kernel {NAME}
  .amdhsa_user_sgpr_kernarg_segment_ptr 1
  .amdhsa_kernarg_size 96
  .amdhsa_accum_offset {NV}
  .amdhsa_next_free_vgpr {NTOT}
  .amdhsa_next_free_sgpr 96
  .amdhsa_group_segment_fixed_size {LDS}
  .amdhsa_private_segment_fixed_size 0
  .amdhsa_system_sgpr_workgroup_id_x 1
  .amdhsa_system_vgpr_workitem_id 0
  .amdhsa_float_denorm_mode_32 3
  .amdhsa_float_denorm_mode_16_64 3
  .amdhsa_user_sgpr_count 13
  .amdhsa_user_sgpr_kernarg_preload_length 11
  .amdhsa_user_sgpr_kernarg_preload_offset 0
.end_amdhsa_kernel
.amdgpu_metadata
---
amdhsa.version: [1, 1]
amdhsa.target: amdgcn-amd-amdhsa--gfx950
amdhsa.kernels:
  - .name: {NAME}
    .symbol: {NAME}.kd
    .kernarg_segment_size: 96
    .kernarg_segment_align: 8
    .group_segment_fixed_size: {LDS}
    .private_segment_fixed_size: 0
    .max_flat_workgroup_size: {64 * W}
    .wavefront_size: 64
    .sgpr_count: 96
    .vgpr_count: {NTOT}
    .agpr_count: {NA}
    .sgpr_spill_count: 0
    .vgpr_spill_count: 0
    .args:
'''
args = [('A', 8, 0, 'global_buffer'), ('B', 8, 8, 'global_buffer'), ('scalesA', 8, 16, 'global_buffer'),
        ('scalesB', 8, 24, 'global_buffer'), ('m_size', 4, 32, 'by_value'), ('n_size', 4, 36, 'by_value'),
        ('numWorkGroupsX', 4, 40, 'by_value'), ('k_size', 4, 44, 'by_value'), ('D', 8, 48, 'global_buffer'),
        ('C', 8, 56, 'global_buffer'), ('ws', 8, 64, 'global_buffer'), ('ldD', 4, 72, 'by_value'),
        ('ldA', 4, 76, 'by_value'), ('ldB', 4, 80, 'by_value'), ('ldC', 4, 84, 'by_value'),
        ('alpha', 4, 88, 'by_value'), ('beta', 4, 92, 'by_value')]
for n_, sz, o, kind in args:
    src += f'      - .name: {n_}\n        .size: {sz}\n        .offset: {o}\n        .value_kind: {kind}\n'
    if kind == 'global_buffer':
        src += '        .address_space: global\n'
src += '...\n.end_amdgpu_metadata\n'
open(out, 'w').write(src)
print(out, f'T={T} R={R} S={S} NT={NT} G={G} W={W} D={D} steps/tile={NST} total={TOT} vgpr={NV} agpr={NA} lds={LDS} vm={len(issue)}')
