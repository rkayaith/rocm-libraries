"""gen5.py OUT.s [key=value ...]: bandwidth-bound decode kernel (hand-written assembly, gfx950) for small N, large M.

Grid G workgroups of W waves. Wave gw (= xcd-remapped workgroup * W + wave) owns the contiguous weight rows
[gw*R*T, (gw+1)*R*T) (hipBLASLt A rows, M), as T row tiles of R rows, over the whole K, for up to NT tokens (N).
Row-slice packing as gen3 (skinny): the 16 A rows of the 16x16x128 scaled MFMA are (row r, K slice q), i = S r + q;
the 16 B columns are (token t, slice q'), the wanted dot products are the diagonal q = q', summed in the epilogue.

Weights stream global -> AGPRs through a ring of D MFMA steps (step j of the wave's T*NST steps lives in slot j % D;
the load of step j + D is issued right after the MFMA of step j), so up to D steps (2 KB each) are in flight per
wave across tile boundaries. Weight scales: one dword per lane per step, issued with the step. Activations and
activation scales: loaded once per workgroup by LDS-DMA (split over the waves), then (bres=1) read once into VGPRs.
Epilogue per tile (deferred by epd MFMA steps): accumulator through a per-wave LDS tile, diagonal sum, bf16 store.

Keys: M, K, NT, R, S, G, W, D, XP (steps issued before the activation loads), nt (weight loads nt), xcd (XCD-local
row ranges), bres (B in VGPRs), diag (nomfma,nosa,noepi,nolds), name.
"""
import sys

out = sys.argv[1]
cfg = dict(M='25600', K='6144', NT='1', R='5', S='3', G='256', W='4', D='16', XP='4', nt='1', xcd='1', bres='1',
           name='dec_stream', diag='', epd='2', csa='0', LA='4', epi='sync', E1='2', E2='5', psh='0', tord='c')
for a_ in sys.argv[2:]:
    k_, v_ = a_.split('=', 1)
    cfg[k_] = v_
M, K, NT, R, S = (int(cfg[k]) for k in ('M', 'K', 'NT', 'R', 'S'))
G, W, D, XP = (int(cfg[k]) for k in ('G', 'W', 'D', 'XP'))
NAME = cfg['name']; DG = cfg['diag']; BRES = cfg['bres'] == '1'
assert R * S <= 16 and NT * S <= 16 and K % 256 == 0
assert M % (G * W * R) == 0, 'exact fit only'
T = M // (G * W * R)               # row tiles per wave
RW = R * T                         # rows per wave
KB = K // 32
BPS = 4 * S
assert KB % BPS == 0, 'no partial last step'
NST = KB // BPS                    # MFMA steps per tile
TOT = T * NST
D = min(D, TOT)
PER = 1 if BPS % 8 == 0 else 2
C8 = K // 256
DSTEP = BPS * PER // 8 * 256
RP = 8 if R <= 8 else 16
assert NT <= 64 // RP
MAG, SH = next((m, 5) for m in range(1, 64) if all((i * m) >> 5 == i // S for i in range(16)))
NTX = ' nt' if cfg['nt'] == '1' else ''
EPD = int(cfg['epd'])
PSH = cfg['psh'] == '1'            # preshuffled weights (shuffle_weight 16x16): a 16-row group's MFMA step is 2 KB contiguous
if PSH:
    assert R == 16 and S == 1
STRIDED = cfg['tord'] == 's'       # diagnostic: tile t of wave gw is tile t*NW + gw (rows far apart)
if STRIDED:
    assert 'noepi' in DG and 'nosa' in DG
CSA = cfg['csa'] == '1'            # compact 32x32 weight scales (FlyDSL's tensor): per-wave LDS panel + ds_read_u8
LA = int(cfg['LA'])                # compact: scale ds_read issued LA steps ahead
PIPE = cfg['epi'] == 'pipe'
E1, E2 = int(cfg['E1']), int(cfg['E2'])

L = []
e = L.append
# ---- LDS layout ----
NXL = -(-(NT * K) // 1024)
NXLW = -(-NXL // W)                # X chunks per wave
XLDS = 0
SBBYTES = NST * BPS // 8 * 256
NSBL = -(-SBBYTES // 1024)
NSBW = -(-NSBL // W)
SBLDS = NXLW * W * 1024
CXLDS = SBLDS + NSBW * W * 1024
PANLDS = CXLDS + W * 1024
NRB = (RW - 1 + 31) // 32 + 1      # 32-row blocks a wave's rows can touch
PANB = -(-(NRB * KB) // 256) * 256  # per-wave compact panel bytes
LDS = PANLDS + (W * PANB if CSA else 0)

# ---- register allocation ----
vn = [1]                           # v0 thread id
def V(n=1, al=1):
    vn[0] = (vn[0] + al - 1) // al * al; r = vn[0]; vn[0] += n; return r
vl, vg, vi, vr, vq = V(), V(), V(), V(), V()
vko = V()                          # K byte offset (A and B lanes)
vA = [V() for _ in range(T)]       # per-tile A voffset
if CSA:
    vSAl = [V() for _ in range(T)]                      # per-tile compact panel LDS address
else:
    vSAa = [[V() for _ in range(PER)] for _ in range(T)]   # per-tile SA address per period
    vSAs = [[V() for _ in range(PER)] for _ in range(T)]   # per-tile SA shift per period
vSBa = [V() for _ in range(PER)]; vSBs = [V() for _ in range(PER)]
vEW, vER, vOUT = V(), V(), V()
vT = V(8)                          # temporaries
vX = V()                           # LDS-DMA voffset (lane*16)
vBa = V()                          # B LDS address
ACC = [V(4, 4), V(4, 4)]
TMP = V(4)
NSR = LA + 1 if CSA else D
vSA = V(NSR)                       # SA ring
if BRES:
    BREG = V(8 * NST, 4); SBREG = V(NST)
else:
    BREG = V(16, 4); SBREG = V(2)
NV = (vn[0] + 3) // 4 * 4
NA = 8 * D
assert NV + NA <= 512, (NV, NA)
t0, t1, t2, t3, t4, t5, t6, t7 = (vT + k for k in range(8))

# SGPRs: s[0:1] kernarg; preloaded A s[2:3], B s[4:5], SA s[6:7], SB s[8:9], m s10, n s11, nwg s12; wg s13
e('s_load_dwordx2 s[20:21], s[0:1], 48')   # D
e('s_load_dword s22, s[0:1], 72')          # ldD
e('s_load_dword s23, s[0:1], 88')          # alpha
e(f'v_and_b32 v{vl}, 63, v0')
e(f'v_lshrrev_b32 v{t0}, 6, v0')
e(f'v_readfirstlane_b32 s14, v{t0}')       # wave
e(f'v_lshrrev_b32 v{vg}, 4, v{vl}')        # g
e(f'v_and_b32 v{vi}, 15, v{vl}')           # i
e(f'v_mul_u32_u24 v{vr}, {MAG}, v{vi}')
e(f'v_lshrrev_b32 v{vr}, {SH}, v{vr}')     # r = i / S (= t for B)
e(f'v_mul_u32_u24 v{vq}, {S}, v{vr}')
e(f'v_sub_u32 v{vq}, v{vi}, v{vq}')        # q
if cfg['xcd'] == '1':
    assert G % 8 == 0
    e('s_and_b32 s15, s13, 7'); e(f's_mul_i32 s15, s15, {G // 8}'); e('s_lshr_b32 s16, s13, 3'); e('s_add_u32 s15, s15, s16')
else:
    e('s_mov_b32 s15, s13')
e(f's_mul_i32 s16, s15, {W}'); e('s_add_u32 s16, s16, s14')     # gw
e(f's_mul_i32 s17, s16, {RW}')                                   # wave row base
e(f's_mov_b32 s68, {K}')
# lane K offset inside a row: q*32 + (g>>1)*S*32 + (g&1)*16
e(f'v_lshrrev_b32 v{vko}, 1, v{vg}')
e(f'v_mul_u32_u24 v{vko}, {S * 32}, v{vko}')
e(f'v_and_b32 v{t0}, 1, v{vg}')
e(f'v_lshl_add_u32 v{vko}, v{t0}, 4, v{vko}')
e(f'v_lshl_add_u32 v{vko}, v{vq}, 5, v{vko}')
# A row of tile 0: s17 + r ; vA[t] = (s17 + r)*K + ko + t*R*K
e(f'v_add_u32 v{t1}, s17, v{vr}')           # row (tile 0)
if PSH:   # group (s17/16 + t) * 16K + lane*16
    e(f's_lshr_b32 s26, s17, 4'); e(f's_mul_i32 s26, s26, {16 * K}')
    e(f'v_lshlrev_b32 v{vA[0]}, 4, v{vl}')
    e(f'v_add_u32 v{vA[0]}, s26, v{vA[0]}')
    for t in range(1, T):
        e(f'v_add_u32 v{vA[t]}, {t * 16 * K}, v{vA[0]}')
elif STRIDED:   # tile index t*NW + gw: rows (t*NW + gw)*R + r
    e(f's_mul_i32 s26, s16, {R}')
    for t in range(T):
        e(f'v_add_u32 v{t0}, s26, v{vr}')
        e(f'v_add_u32 v{t0}, {t * G * W * R}, v{t0}')
        e(f'v_mul_u32_u24 v{vA[t]}, s68, v{t0}')
        e(f'v_add_u32 v{vA[t]}, v{vA[t]}, v{vko}')
else:
    e(f'v_mul_u32_u24 v{vA[0]}, s68, v{t1}')
    e(f'v_add_u32 v{vA[0]}, v{vA[0]}, v{vko}')
    for t in range(1, T):
        e(f'v_add_u32 v{vA[t]}, {t * R * K}, v{vA[0]}')
def srd(base, dst, rec):
    e(f's_mov_b32 s{dst}, s{base}')
    e(f's_and_b32 s{dst+1}, s{base+1}, 0xffff')
    e(f's_mov_b32 s{dst+2}, {rec}')
    e(f's_mov_b32 s{dst+3}, 0x20000')
e(f's_mul_i32 s48, s10, {K}')
srd(2, 28, 's48')
e(f's_add_u32 s50, s10, 31'); e('s_lshr_b32 s50, s50, 5'); e(f's_mul_i32 s50, s50, {KB if CSA else K}')
srd(6, 36, 's50')
e(f'v_cmp_gt_u32 s[60:61], {R * S}, v{vi}')                     # A lanes (exact fit: rows always < m)
e('s_mov_b64 s[58:59], exec')
e('s_mov_b32 s55, 4096'); e('s_mov_b32 s54, 8192'); e('s_mov_b32 s53, 12288')
def off(o):
    so = {0: '0', 1: 's55', 2: 's54', 3: 's53'}[o // 4096]
    return so, o % 4096

# SA per tile/period: b = p*BPS + g*S + q ; addr = d0*C8*256 + d2*4 + d3*256 + d5*64 ; shift = 16*d4 + 8*d1
e(f'v_mul_u32_u24 v{t2}, {S}, v{vg}')
e(f'v_add_u32 v{t2}, v{t2}, v{vq}')        # g*S + q
for p in range(PER):
    e(f'v_add_u32 v{t3}, {p * BPS}, v{t2}')  # b
    e(f'v_lshrrev_b32 v{t4}, 3, v{t3}')
    e(f'v_and_b32 v{t5}, 3, v{t3}')
    e(f'v_lshl_add_u32 v{t4}, v{t4}, 2, v{t5}')
    e(f'v_lshlrev_b32 v{t4}, 6, v{t4}')      # d3*256 + d5*64
    e(f'v_bfe_u32 v{t5}, v{t3}, 2, 1')       # d4
    e(f'v_lshlrev_b32 v{t5}, 4, v{t5}')      # 16*d4
    for t in range(T if not CSA else 0):
        e(f'v_add_u32 v{t6}, {t * R}, v{t1}')  # row of tile t
        e(f'v_lshrrev_b32 v{t7}, 5, v{t6}')
        e(f'v_mul_u32_u24 v{t7}, {C8 * 256}, v{t7}')
        e(f'v_and_b32 v{t0}, 15, v{t6}')
        e(f'v_lshl_add_u32 v{t7}, v{t0}, 2, v{t7}')
        e(f'v_add_u32 v{vSAa[t][p]}, v{t7}, v{t4}')
        e(f'v_bfe_u32 v{t0}, v{t6}, 4, 1')    # d1
        e(f'v_lshl_add_u32 v{vSAs[t][p]}, v{t0}, 3, v{t5}')
    # SB (tokens t < 16: d0 = d1 = 0, d2 = t)
    e(f'v_lshlrev_b32 v{t6}, 2, v{vr}')
    e(f'v_add_u32 v{t6}, {SBLDS}, v{t6}')
    e(f'v_add_u32 v{vSBa[p]}, v{t6}, v{t4}')
    e(f'v_mov_b32 v{vSBs[p]}, v{t5}')
e('s_lshl_b32 s18, s14, 10')               # wave*1024
if CSA:
    # panel of 32-row blocks rb0 .. rb0+NRB-1 (rb0 = rowbase >> 5) at PANLDS + wave*PANB; lane address for tile t:
    # PANLDS + wave*PANB + ((row >> 5) - rb0)*KB + g*S + q  (+ step*BPS as the ds_read offset)
    e('s_lshr_b32 s19, s17, 5')            # rb0
    e(f's_mul_i32 s24, s14, {PANB}'); e(f's_add_u32 s24, s24, {PANLDS}')    # wave panel base
    e(f'v_add_u32 v{t2}, s24, v{t2}')      # + g*S + q
    e(f's_mov_b32 s26, {KB}')
    for t in range(T):
        e(f'v_add_u32 v{t6}, {t * R}, v{t1}')
        e(f'v_lshrrev_b32 v{t6}, 5, v{t6}')
        e(f'v_subrev_u32 v{t6}, s19, v{t6}')
        e(f'v_mad_u32_u24 v{vSAl[t]}, s26, v{t6}, v{t2}')
    e(f's_mul_i32 s25, s19, {KB}')         # panel global byte offset

issue = []                         # (tag, step) in program order (every vmcnt-counted instruction)
lq = []                            # LDS ops in program order (lgkmcnt, in order)
def wait_l(idx):
    return min(len(lq) - 1 - idx, 15)
def emit_load(j):
    t, s = divmod(j, NST); k = j % D
    e('s_mov_b64 exec, s[60:61]')
    for h in range(2):
        if PSH:
            o = s * 2048 + h * 1024
            e(f's_mov_b32 s66, {o - o % 4096}'); so, im = 's66', o % 4096
        else:
            so, im = off(s * 128 * S + h * 64 * S)
        e(f'buffer_load_dwordx4 a[{8*k+4*h}:{8*k+4*h+3}], v{vA[t]}, s[28:31], {so} offen offset:{im}{NTX}')
        issue.append(('A', j))
    if 'nosa' not in DG and not CSA:
        so, im = off((s // PER) * DSTEP)
        e(f'buffer_load_dword v{vSA + k}, v{vSAa[t][s % PER]}, s[36:39], {so} offen offset:{im}')
        issue.append(('SA', j))
    e('s_mov_b64 exec, s[58:59]')
def emit_sread(j):                 # compact: scale byte of step j
    t, s = divmod(j, NST)
    e(f'ds_read_u8 v{vSA + j % NSR}, v{vSAl[t]} offset:{s * BPS}')
    lq.append(('S', j))

for j in range(min(XP, D)):
    emit_load(j)
# activations + activation scales: LDS-DMA, chunks c = wave + W*i
e(f's_mul_i32 s49, s11, {K}')              # n*K
srd(4, 32, 's49')
e(f's_add_u32 s51, s11, 31'); e('s_lshr_b32 s51, s51, 5'); e(f's_mul_i32 s51, s51, {K}')
srd(8, 40, 's51')
e(f'v_lshlrev_b32 v{vX}, 4, v{vl}')
if CSA:
    e(f'v_lshlrev_b32 v{t3}, 2, v{vl}')
    for c in range(PANB // 256):
        e(f's_add_u32 m0, s24, {c * 256}'); e(f's_add_u32 s67, s25, {c * 256}'); e('s_nop 0')
        e(f'buffer_load_dword v{t3}, s[36:39], s67 offen offset:0 lds'); issue.append(('P', c))
for i in range(NXLW):
    if 'nolds' in DG: break
    e(f's_add_u32 m0, s18, {XLDS + i * W * 1024}'); e(f's_add_u32 s67, s18, {i * W * 1024}'); e('s_nop 0')
    e(f'buffer_load_dwordx4 v{vX}, s[32:35], s67 offen offset:0 lds'); issue.append(('X', i))
for i in range(NSBW):
    if 'nolds' in DG: break
    e(f's_add_u32 m0, s18, {SBLDS + i * W * 1024}'); e(f's_add_u32 s67, s18, {i * W * 1024}'); e('s_nop 0')
    e(f'buffer_load_dwordx4 v{vX}, s[40:43], s67 offen offset:0 lds'); issue.append(('SB', i))
last_lds = len(issue) - 1
for j in range(min(XP, D), D):
    emit_load(j)
def wait_for(idx):   # loads only (stores may retire out of order relative to loads)
    return min(sum(1 for x in issue[idx + 1:] if x[0] != 'ST'), 63)

# epilogue address setup
e(f'v_lshlrev_b32 v{vEW}, 6, v{vi}')       # j*64
e(f'v_lshl_add_u32 v{vEW}, v{vg}, 4, v{vEW}')
e(f'v_add_u32 v{vEW}, s18, v{vEW}')
e(f'v_and_b32 v{t0}, {RP - 1}, v{vl}')     # output lane r
e(f'v_lshrrev_b32 v{t1}, {RP.bit_length() - 1}, v{vl}')   # t
e(f'v_mul_u32_u24 v{vER}, {S * 16}, v{t1}')
e(f'v_mul_u32_u24 v{t2}, {S}, v{t0}')
e(f'v_add_u32 v{vER}, v{vER}, v{t2}')
e(f'v_lshlrev_b32 v{vER}, 2, v{vER}')
e(f'v_add_u32 v{vER}, s18, v{vER}')
e(f'v_cmp_gt_u32 s[56:57], {R}, v{t0}')
e(f'v_cmp_gt_u32 s[62:63], s11, v{t1}')
e('s_and_b64 s[56:57], s[56:57], s[62:63]')
e('s_waitcnt lgkmcnt(0)')                  # D, ldD, alpha
e(f'v_mul_lo_u32 v{vOUT}, v{t1}, s22')
e(f'v_add_u32 v{t2}, s17, v{t0}')
e(f'v_lshl_add_u32 v{vOUT}, v{t2}, 1, v{vOUT}')   # t*ldD + 2*row
e('s_add_u32 s71, s11, -1'); e('s_mul_i32 s71, s71, s22'); e('s_lshl_b32 s72, s10, 1'); e('s_add_u32 s71, s71, s72')
srd(20, 44, 's71')
# B LDS address: t*K + ko
e(f'v_mul_u32_u24 v{vBa}, s68, v{vr}')
e(f'v_add_u32 v{vBa}, v{vBa}, v{vko}')
e(f's_waitcnt vmcnt({wait_for(last_lds)})')
e('s_barrier')
def ds_b(s, breg, sbreg):
    for h in range(2):
        e(f'ds_read_b128 v[{breg + 4*h}:{breg + 4*h + 3}], v{vBa} offset:{XLDS + s * 128 * S + h * 64 * S}')
    e(f'ds_read_b32 v{sbreg}, v{vSBa[s % PER]} offset:{(s // PER) * DSTEP}')
if BRES:
    for s in range(NST):
        ds_b(s, BREG + 8 * s, SBREG + s)
    e('s_waitcnt lgkmcnt(0)')
    for s in range(NST):
        e(f'v_lshrrev_b32 v{SBREG + s}, v{vSBs[s % PER]}, v{SBREG + s}')
if CSA:
    for j in range(min(LA, TOT)):
        emit_sread(j)

def epilogue(t):
    if 'noepi' in DG: return
    a0 = ACC[t % 2]
    e(f'ds_write_b128 v{vEW}, v[{a0}:{a0+3}] offset:{CXLDS}')
    e('s_waitcnt lgkmcnt(0)')
    for q in range(S):
        e(f'ds_read_b32 v{TMP + q}, v{vER} offset:{CXLDS + q * 68}')
    e('s_waitcnt lgkmcnt(0)')
    for q in range(1, S):
        e(f'v_add_f32 v{TMP}, v{TMP}, v{TMP + q}')
    e(f'v_mul_f32 v{TMP}, s23, v{TMP}')
    e(f'v_cvt_pk_bf16_f32 v{TMP}, v{TMP}, v{TMP}')
    e('s_mov_b64 exec, s[56:57]')
    e(f'buffer_store_short v{TMP}, v{vOUT}, s[44:47], 0 offen offset:{2 * R * t}')
    issue.append(('ST', t))
    e('s_mov_b64 exec, s[58:59]')

def epi_a(t):                      # pipelined epilogue, stage A: accumulator to LDS, diagonal reads (LDS in order)
    if 'noepi' in DG: return
    a0 = ACC[t % 2]
    e(f'ds_write_b128 v{vEW}, v[{a0}:{a0+3}] offset:{CXLDS}'); lq.append(('EW', t))
    for q in range(S):
        e(f'ds_read_b32 v{TMP + q}, v{vER} offset:{CXLDS + q * 68}'); lq.append(('ER', t))
def epi_b(t):                      # stage B: sum, convert, store
    if 'noepi' in DG: return
    idx = max(i for i, x in enumerate(lq) if x == ('ER', t))
    e(f's_waitcnt lgkmcnt({wait_l(idx)})')
    for q in range(1, S):
        e(f'v_add_f32 v{TMP}, v{TMP}, v{TMP + q}')
    e(f'v_mul_f32 v{TMP}, s23, v{TMP}')
    e(f'v_cvt_pk_bf16_f32 v{TMP}, v{TMP}, v{TMP}')
    e('s_mov_b64 exec, s[56:57]')
    e(f'buffer_store_short v{TMP}, v{vOUT}, s[44:47], 0 offen offset:{2 * R * t}')
    issue.append(('ST', t))
    e('s_mov_b64 exec, s[58:59]')

pending = []                       # (emit after step index, tile)
for j in range(TOT):
    t, s = divmod(j, NST); k = j % D
    need = max(i for i, x in enumerate(issue) if x[1] == j and x[0] in ('A', 'SA'))
    need = max(need, last_lds)
    e(f's_waitcnt vmcnt({wait_for(need)})')
    if CSA:
        e(f's_waitcnt lgkmcnt({wait_l(lq.index(("S", j)))})')
    if not BRES:
        ds_b(s, BREG + 8 * (s % 2), SBREG + s % 2)
        e('s_waitcnt lgkmcnt(0)')
        e(f'v_lshrrev_b32 v{SBREG + s % 2}, v{vSBs[s % PER]}, v{SBREG + s % 2}')
    if 'nosa' not in DG and not CSA:
        e(f'v_lshrrev_b32 v{vSA + k}, v{vSAs[t][s % PER]}, v{vSA + k}')
        e('s_nop 4')
    b0 = BREG + 8 * (s if BRES else s % 2); sb = SBREG + (s if BRES else s % 2)
    a0 = ACC[t % 2]
    src_c = '0' if s == 0 else f'v[{a0}:{a0+3}]'
    sa = f'v{vSA + (j % NSR if CSA else k)}' if 'nosa' not in DG else f'v{sb}'
    if 'nomfma' not in DG:
        e(f'v_mfma_scale_f32_16x16x128_f8f6f4 v[{a0}:{a0+3}], a[{8*k}:{8*k+7}], v[{b0}:{b0+7}], {src_c}, {sa}, v{sb} op_sel:[0,0,0] op_sel_hi:[0,0,0] cbsz:0 blgp:0')
    if j + D < TOT:
        emit_load(j + D)
    if CSA and j + LA < TOT:
        emit_sread(j + LA)
    if PIPE:
        if s == NST - 1:
            pending.append((j + E1, 'a', t)); pending.append((j + E2, 'b', t))
        pending.sort(key=lambda x: x[0])
        while pending and pending[0][0] <= j:
            _, st_, tt = pending.pop(0)
            (epi_a if st_ == 'a' else epi_b)(tt)
        continue
    if s == NST - 1:
        pending.append((j + EPD, 'x', t))
    while pending and pending[0][0] <= j:
        epilogue(pending.pop(0)[2])
e('s_nop 15')
e('s_nop 4')
while pending:
    _, st_, tt = pending.pop(0)
    {'a': epi_a, 'b': epi_b, 'x': epilogue}[st_](tt)
e('s_endpgm')

pre = [f's_load_dwordx2 s[{2+2*i}:{3+2*i}], s[0:1], {8*i}' for i in range(5)] + [
    's_load_dword s12, s[0:1], 40', 's_waitcnt lgkmcnt(0)', 's_branch .Lmain', '.p2align 8', '.Lmain:']
body = '\n'.join(pre + L)
NTOT = NV + NA
src = f'''// relayout: v2 ; gen5 {' '.join(f'{k}={v}' for k, v in cfg.items())}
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
print(out, f'T={T} R={R} S={S} NT={NT} G={G} W={W} D={D} steps/tile={NST} total={TOT} vgpr={NV} agpr={NA} lds={LDS} loads={len(issue)}')
