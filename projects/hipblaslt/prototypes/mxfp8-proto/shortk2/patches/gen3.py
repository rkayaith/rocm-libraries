"""Generate the balanced row-slice MFMA skinny kernel (hand-written assembly, gfx950), version 2.

usage: gen2.py OUT.s [key=value ...]

One single-wave workgroup per CU (grid G, normally 256): workgroup w computes the weight rows w, w + G, w + 2G, ...
(hipBLASLt A rows, M), so every workgroup has floor or ceil of M / G rows (4 or 5 at M=1152) without a division,
over the whole K and for up to NT tokens (hipBLASLt N). No split-K reduction.

Row-slice packing (generalises gen.py): the 16 A rows of the 16x16x128 scaled MFMA are (row r, K slice q), i = S r + q,
the 16 B columns are (token t, slice q'), j = S t + q'. At step s, hardware 32-K block jj of row/column i holds MX block
b = 4 S s + S jj + q (gfx950 layout: lane g holds 16 bytes of hardware block g/2 and 16 of block 2 + g/2, and its scale
covers block g). The wanted dot products are the diagonal q = q'; the 16x16 result goes through LDS and each output
lane sums its S diagonal entries in slice order.

Weights: global -> AGPRs (all steps issued at entry). Activations and their scales: LDS-DMA (a few 1 KB loads, OOB
zero padding) then ds_read. Weight scales: one dword per lane per step.
Keys: R (max rows per WG), S (slices, R*S <= 16), NT (max tokens), K, xpos (weight steps issued before the
activation loads), name.
"""
import sys

out = sys.argv[1]
cfg = dict(R='5', S='3', NT='1', K='5120', name='skinny_rs2', xpos='0', nt='0', store='plain', waves='1', rows='s', RC='4')
for a in sys.argv[2:]:
    k, v = a.split('=', 1)
    cfg[k] = v
R, S, NT, K = int(cfg['R']), int(cfg['S']), int(cfg['NT']), int(cfg['K'])
NAME = cfg['name']
assert R * S <= 16 and NT * S <= 16 and K % 256 == 0
# shortk2: exec-masked (unloaded) weight lanes leave stale AGPRs, and the scaled MFMA then corrupts the output column j
# equal to that lane's row index i (observed: M=1792 N=4 R=2 S=2 grid 896 -> tokens 2, 3 wrong in every row). Every
# token column j = S*t + q (t < NT) must therefore have a loaded weight lane i = j in every workgroup: rows r < NT must
# be valid contiguous rows (r < RC), i.e. NT <= min(R, RC). Refuse other geometries.
assert NT <= R and (cfg['rows'] != 'c' or NT <= int(cfg['RC'])), \
    f'gen3 stale-weight-lane bug: NT={NT} tokens need NT <= R={R} (and <= RC) or token columns read unloaded A lanes'
KB = K // 32                       # MX blocks per row
BPS = 4 * S                        # blocks per row per MFMA step
NST = -(-KB // BPS)                # MFMA steps
PART = KB % BPS != 0               # last step partial
PER = 1 if BPS % 8 == 0 else 2     # scale-address period in steps
C8 = K // 256
DSTEP = BPS * PER // 8 * 256       # scale address delta per period
RP = 8 if R <= 8 else 16           # output lane split: r = l % RP, t = l / RP
assert NT <= 64 // RP
# magic for r = i / S, i < 16
MAG, SH = next((m, 5) for m in range(1, 64) if all((i * m) >> 5 == i // S for i in range(16)))

L = []
e = L.append
# LDS layout
XLDS = 0
# xreg=1 (shortk2 activation-registers, beyond FlyDSL): each step's activation slice is loaded straight into the MFMA B
# registers (buffer_load_dwordx4, token lanes t >= n read out of bounds -> 0) instead of LDS-DMA + ds_read_b128.
XREG = cfg.get('xreg') == '1'
XBYTES = 0 if XREG else NT * K + (256 if cfg.get('xpad', '1') == '1' else 0)   # activations (+ zero pad for the partial last step; xpad=0 drops it)
NXL = -(-XBYTES // 1024)
SBLDS = NXL * 1024
SBBYTES = (-(-(NST * BPS) // 8)) * 256
NSBL = -(-SBBYTES // 1024)
CXLDS = SBLDS + NSBL * 1024
# sbg=1 (shortk2 token-scale gather): of the activation-scale panel (32-token group, 64-byte rows (d3, d5) of 16 tokens x
# 4 bytes) only the first 4*NT bytes of each row belong to real tokens: gather those pieces (PB bytes) with dword
# LDS-DMA into SBLDS + piece*PB instead of loading the whole panel with 1 KB loads. Pieces past K read out of bounds (0).
SBG = cfg.get('sbg') == '1'
PB = 4 if NT <= 1 else (8 if NT <= 2 else 16)
SBDW = PB // 4                                  # dwords (lanes) per piece
NPIECE = -(-(NST * BPS) // 8) * 4               # pieces read by the MFMA steps
NSBG = -(-(NPIECE * SBDW) // 64)                # dword LDS-DMA loads
SBDSTEP = DSTEP * PB // 64
assert not (SBG and PART), 'sbg: partial last step would read pieces past K (OOB LDS-DMA lanes may not write)'
SAP = cfg.get('sap') == '1'
PANEL = CXLDS + 1024
EXTRA = PANEL + 2048
LDS = EXTRA + 512 if SAP else CXLDS + 1024
# csa=1 (AIHPBLAS-5999-compact-scales, FlyDSL's scale format): weight scales from the compact [M/32, K/32] tensor (bind
# layout plc); the WG's 32-row block row (K/32 bytes) is LDS-DMA'd once with the activation loads into a 256-byte panel
# and each step reads the lane's MX-block byte with ds_read_u8 (the byte is the MFMA scale operand directly).
CSA = cfg.get('csa') == '1'
# Compact-scale panel slots (shortk2 generalization): slot 0 = 32-row block of the WG's first contiguous row, slot 1 = the
# next block (only when RC does not divide 32: 7 contiguous rows can straddle a block boundary), slot 2 = block of the
# extra row r == RC (R > RC). Each slot is one K/32-byte block row (<= 256 B).
CSLOTS = []
if CSA:
    CSLOTS = [0] + ([1] if 32 % int(cfg['RC']) != 0 else []) + ([2] if R > int(cfg['RC']) else [])
    CPANEL = LDS; LDS += 256 * (max(CSLOTS) + 1)

# SGPRs: s[0:1] kernarg; preloaded A s[2:3], B s[4:5], SA s[6:7], SB s[8:9], m s10, n s11, nwg s12; wg s13
WAVES = int(cfg['waves'])
if WAVES > 1:  # extra idle waves (dispatch experiment): only wave 0 works
    e('v_cmp_gt_u32 vcc, 64, v0')
    e('s_cbranch_vccz .Lidle')
if 'empty' in cfg.get('diag', ''):   # diagnostic: launch floor of this descriptor (every wave ends at once)
    e('s_endpgm')
e('s_load_dwordx2 s[20:21], s[0:1], 48')   # D
e('s_load_dword s22, s[0:1], 72')          # ldD
e('s_load_dword s23, s[0:1], 88')          # alpha
e('v_lshrrev_b32 v1, 4, v0')               # g
e('v_and_b32 v2, 15, v0')                  # i
e(f'v_mul_u32_u24 v3, {MAG}, v2')
e(f'v_lshrrev_b32 v3, {SH}, v3')           # r = i / S (= t for B)
e(f'v_mul_u32_u24 v4, {S}, v3')
e('v_sub_u32 v4, v2, v4')                  # q
RC = int(cfg['RC'])
WGR = 's13'
if cfg.get('xcd') == '1':  # XCD-local row groups: gidx = (wg % 8) * (nwg / 8) + wg / 8 (nwg % 8 == 0)
    e('s_and_b32 s73, s13, 7'); e('s_lshr_b32 s74, s12, 3'); e('s_mul_i32 s73, s73, s74')
    e('s_lshr_b32 s74, s13, 3'); e('s_add_u32 s73, s73, s74')
    WGR = 's73'
def rowcalc(dst, rv, tmp):
    if cfg['rows'] == 's':
        e(f'v_mul_u32_u24 {dst}, s12, {rv}')
        e(f'v_add_u32 {dst}, {WGR}, {dst}')          # row = wg + r * nwg
    else:  # contiguous RC rows at wg*RC, extra row r == RC at RC*nwg + wg
        e(f's_mul_i32 s69, {WGR}, {RC}')
        e(f'v_add_u32 {dst}, s69, {rv}')
        if R > RC:
            e(f's_mul_i32 s70, s12, {RC}'); e(f's_add_u32 s70, s70, {WGR}')
            e(f'v_mov_b32 {tmp}, s70')
            e(f'v_cmp_eq_u32 vcc, {RC}, {rv}')
            e(f'v_cndmask_b32 {dst}, {dst}, {tmp}, vcc')
rowcalc('v5', 'v3', 'v6')
e('s_mov_b32 s68, ' + str(K))
# lane K offset inside a row: q*32 + (g>>1)*S*32 + (g&1)*16
e('v_lshrrev_b32 v7, 1, v1')
e(f'v_mul_u32_u24 v7, {S * 32}, v7')
e('v_and_b32 v8, 1, v1')
e('v_lshl_add_u32 v7, v8, 4, v7')
e('v_lshl_add_u32 v7, v4, 5, v7')          # v7 = K byte offset (A and B)
e('v_mul_u32_u24 v6, s68, v5')
e('v_add_u32 v6, v6, v7')                  # A lane offset
# SRDs A s[28:31], B s[32:35], SA s[36:39], SB s[40:43]
def srd(base, dst, rec):
    e(f's_mov_b32 s{dst}, s{base}')
    e(f's_and_b32 s{dst+1}, s{base+1}, 0xffff')
    e(f's_mov_b32 s{dst+2}, {rec}')
    e(f's_mov_b32 s{dst+3}, 0x20000')
e(f's_mul_i32 s48, s10, {K}')
srd(2, 28, 's48')
# valid A lanes: i < R*S and row < m
e(f'v_cmp_gt_u32 s[60:61], {16 if cfg.get("amask") == "0" else R * S}, v2')   # amask=0 (shortk2 test): all 16 A rows loaded
e('v_cmp_gt_u32 s[62:63], s10, v5')
e('s_and_b64 s[60:61], s[60:61], s[62:63]')
e('s_mov_b64 s[58:59], exec')
e('s_mov_b64 exec, s[60:61]')
e('s_mov_b32 s55, 4096'); e('s_mov_b32 s54, 8192'); e('s_mov_b32 s53, 12288')
def off(o):
    so = {0: '0', 1: 's55', 2: 's54', 3: 's53'}[o // 4096]
    return so, o % 4096
NTX = {'0': '', '1': ' nt', 'sc1': ' sc1 nt', 'sc0': ' sc0 nt', 'sc01': ' sc0 sc1 nt'}[cfg['nt']]
NTS = ' nt' if cfg.get('ntall') == '1' else ''

issue = []  # tags in issue order
def emit_A(s):
    if 'noa' in cfg.get('diag', '') and s > 0: return
    for h in range(2):
        if PART and s == NST - 1:
            e(f's_mov_b64 exec, s[{64+2*h}:{65+2*h}]')
        so, im = off(s * 128 * S + h * 64 * S)
        ntx = NTX if cfg.get('nth', '11')[h] == '1' else ''
        e(f'buffer_load_dwordx4 a[{8*s+4*h}:{8*s+4*h+3}], v6, s[28:31], {so} offen offset:{im}{ntx}')
        issue.append(('A', s))
    if PART and s == NST - 1:
        e('s_mov_b64 exec, s[60:61]')
def emit_SA(s):
    if 'nosa' in cfg.get('diag', '') or SAP or CSA: return
    so, im = off((s // PER) * DSTEP)
    e(f'buffer_load_dword v{SAREG + s}, v{SAADDR[s % PER]}, s[36:39], {so} offen offset:{im}{NTS}')
    issue.append(('SA', s))
XP = int(cfg['xpos'])
for s in range(min(XP, NST)):
    emit_A(s)
# last-step partial masks (per half h): block 4S(NST-1) + S(2h + g>>1) + q < KB
if PART:
    e('v_lshrrev_b32 v9, 1, v1')
    e(f'v_mul_u32_u24 v9, {S}, v9')
    e('v_add_u32 v9, v9, v4')              # S*(g>>1) + q
    for h in range(2):
        lim = KB - BPS * (NST - 1) - 2 * h * S
        e(f'v_cmp_gt_i32 s[{64+2*h}:{65+2*h}], {lim}, v9' if lim <= 64 else f'XX')
        e(f's_and_b64 s[{64+2*h}:{65+2*h}], s[{64+2*h}:{65+2*h}], s[60:61]')
    for j in range(8):
        e(f'v_accvgpr_write_b32 a{8*(NST-1)+j}, 0')

# scale addresses (weights) per period p: b = p*4S + g*S + q
SAADDR = [10, 11]; SASH = [12, 13]; SBADDR = [14, 15]; SBSH = [16, 17]
e('v_lshrrev_b32 v18, 5, v5')              # d0
e(f'v_mul_u32_u24 v18, {C8 * 256}, v18')
e('v_and_b32 v19, 15, v5')
e('v_lshl_add_u32 v18, v19, 2, v18')       # d0*C8*256 + d2*4 (weights)
e('v_bfe_u32 v20, v5, 4, 1')               # d1
e('v_lshlrev_b32 v19, 2, v3')
e(f'v_add_u32 v19, {SBLDS}, v19')          # SB LDS base + t*4
e(f'v_mul_u32_u24 v21, {S}, v1')
e('v_add_u32 v21, v21, v4')                # g*S + q
for p in range(PER):
    e(f'v_add_u32 v22, {p * BPS}, v21')    # b
    e('v_lshrrev_b32 v23, 3, v22')         # d3
    e('v_and_b32 v24, 3, v22')             # d5
    e('v_lshl_add_u32 v23, v23, 2, v24')   # d3*4 + d5
    if SBG:
        e(f'v_lshlrev_b32 v24, {PB.bit_length() - 1}, v23')   # gathered piece (d3*4 + d5) * PB
        e(f'v_add_u32 v{SBADDR[p]}, v19, v24')
    e('v_lshlrev_b32 v23, 6, v23')         # d3*256 + d5*64
    e(f'v_add_u32 v{SAADDR[p]}, v18, v23')
    if not SBG:
        e(f'v_add_u32 v{SBADDR[p]}, v19, v23')
    e('v_bfe_u32 v24, v22, 2, 1')          # d4
    e(f'v_lshlrev_b32 v{SBSH[p]}, 4, v24')  # 16*d4
    e(f'v_lshl_add_u32 v{SASH[p]}, v20, 3, v{SBSH[p]}')  # 16*d4 + 8*d1
if SAP:
    assert cfg['rows'] == 'c' and int(cfg['RC']) == 4 and R in (4, 5) and PER == 1
    # main rows (r < 4): PANEL + (d3*4 + d5)*16 + r*4; extra row (r == 4): EXTRA + (d3*4 + d5)*4; b0 = g*S + q
    e('v_lshrrev_b32 v22, 3, v21'); e('v_and_b32 v23, 3, v21'); e('v_lshl_add_u32 v22, v22, 2, v23')   # d3*4 + d5
    e('v_lshlrev_b32 v23, 4, v22'); e('v_lshl_add_u32 v23, v3, 2, v23'); e(f'v_add_u32 v23, {PANEL}, v23')
    e('v_lshlrev_b32 v24, 2, v22'); e(f'v_add_u32 v24, {EXTRA}, v24')
    e('v_cmp_gt_u32 vcc, 4, v3')
    e('v_cndmask_b32 v22, v24, v23, vcc')   # address (stored below once TMP is known)
    e(f'v_mov_b32 v23, {BPS // 8 * 16}'); e(f'v_mov_b32 v24, {BPS // 8 * 64}')
    e('v_cndmask_b32 v23, v23, v24, vcc')   # stride per step
# register files
SAREG = 32
BREG = (SAREG + NST + 3) // 4 * 4
SBREG = BREG + 8 * NST
ACC = (SBREG + NST + 3) // 4 * 4
# acc2=1 (shortk2 split-accumulator): odd MFMA steps accumulate into a second set v[ACC2:ACC2+3] (first one with C = 0), added
# into v[ACC:ACC+3] after the loop: the dependent MFMA chain at the end of the weight stream is half as long.
ACC2S = cfg.get('acc2') == '1'
ACC2 = ACC + 4
TMP = ACC + (8 if ACC2S else 4)
NV = max((TMP + 8 + 7) // 8 * 8, 40)
NA = 8 * NST
SAL, SAS = TMP + 6, TMP + 7

if SAP:
    e(f'v_mov_b32 v{SAL}, v22'); e(f'v_mov_b32 v{SAS}, v23')
if CSA:
    e(f'v_add_u32 v{SAL}, {CPANEL}, v21 // compact panel byte of the lane: g*S + q (+ 4S per step)')
    if CSLOTS != [0]:   # + 256 * slot of the lane's row block (contiguous rows: block - first block; extra row: 2)
        e(f's_mul_i32 s69, {WGR}, {RC}')
        e('s_lshr_b32 s71, s69, 5')
        e(f'v_lshrrev_b32 v{SAS}, 5, v5')
        e(f'v_subrev_u32 v{SAS}, s71, v{SAS}')
        e(f'v_min_u32 v{SAS}, 1, v{SAS}')
        if R > RC:
            e(f'v_cmp_eq_u32 vcc, {RC}, v3'); e(f'v_cndmask_b32 v{SAS}, v{SAS}, 2, vcc')
        e(f'v_lshl_add_u32 v{SAL}, v{SAS}, 8, v{SAL}')
e(f's_mul_i32 s49, s11, {K}')              # n*K
srd(4, 32, 's49')
e(f's_add_u32 s50, s10, 31'); e('s_lshr_b32 s50, s50, 5'); e(f's_mul_i32 s50, s50, {KB if CSA else K}')
srd(6, 36, 's50')
e(f's_add_u32 s51, s11, 31'); e('s_lshr_b32 s51, s51, 5'); e(f's_mul_i32 s51, s51, {K}')
srd(8, 40, 's51')
e('s_mov_b64 exec, s[58:59]')
e('v_lshlrev_b32 v25, 4, v0')              # lane*16 for LDS-DMA
# zero pads (activations past n*K, scale groups past K/256) in case OOB LDS-DMA lanes do not write
e('v_mov_b32 v28, 0')
e('v_lshlrev_b32 v27, 2, v0')
e('v_add_u32 v27, s49, v27')
if not XREG:
    e(f'ds_write_b32 v27, v28 offset:{XLDS}')
if SBBYTES > C8 * 256 and not SBG:
    e('v_lshlrev_b32 v27, 2, v0')
    e(f'ds_write_b32 v27, v28 offset:{SBLDS + C8 * 256}')

def emit_panel_loads():
    # weight-scale panel of this WG's rows: 4 contiguous rows -> 16 B per (d3, d5); extra row -> 4 B per (d3, d5)
    e('s_lshr_b32 s71, s69, 5'); e(f's_mul_i32 s71, s71, {C8 * 256}'); e('s_and_b32 s72, s69, 15'); e('s_lshl_b32 s72, s72, 2'); e('s_add_u32 s71, s71, s72')
    e('v_lshrrev_b32 v27, 2, v0'); e('v_lshlrev_b32 v27, 8, v27'); e('v_and_b32 v28, 3, v0'); e('v_lshl_add_u32 v27, v28, 6, v27')
    e('v_mov_b32 v28, v27')
    e('v_add_u32 v27, s71, v27')
    e('s_lshr_b32 s71, s70, 5'); e(f's_mul_i32 s71, s71, {C8 * 256}'); e('s_and_b32 s72, s70, 15'); e('s_lshl_b32 s72, s72, 2'); e('s_add_u32 s71, s71, s72')
    e('v_add_u32 v28, s71, v28')
    ne = 4 * C8
    for c in range(-(-ne // 64)):
        so = '0' if c == 0 else 's55'
        assert c < 2
        e(f's_mov_b32 m0, {PANEL + c * 1024}'); e('s_nop 0')
        e(f'buffer_load_dwordx4 v27, s[36:39], {so} offen offset:0 lds'); issue.append(('SAP', c))
    if R > 4:
        for c in range(-(-ne // 64)):
            so = '0' if c == 0 else 's55'
            e(f's_mov_b32 m0, {EXTRA + c * 256}'); e('s_nop 0')
            e(f'buffer_load_dword v28, s[36:39], {so} offen offset:0 lds'); issue.append(('SAP', 10 + c))
def emit_X(s):   # activation-registers: step s's B operand, full exec (caller's exec restored by the caller)
    if 'nolds' in cfg.get('diag', ''): return
    if XMASK: e('s_mov_b64 exec, s[74:75] // real-token lanes only')
    for h in range(2):
        so, im = off(s * 128 * S + h * 64 * S)
        e(f'buffer_load_dwordx4 v[{BREG + 8*s + 4*h}:{BREG + 8*s + 4*h + 3}], v26, s[32:35], {so} offen offset:{im}')
        issue.append(('X', s))
    if XMASK: e('s_mov_b64 exec, s[58:59]')
XMASK = XREG and cfg.get('xmask') == '1'   # xmask=1: activation-register loads only for token lanes t < n (exec)
def emit_lds_loads():
    if SAP:
        emit_panel_loads()
    if CSA:
        assert cfg['rows'] == 'c' and R <= int(cfg['RC']) + 1 and KB <= 256
        e('s_lshr_b32 s71, s69, 5'); e(f's_mul_i32 s71, s71, {KB} // compact scale row of the WG rows')
        e(f'v_cmp_gt_u32 vcc, {KB // 4}, v0'); e('s_and_saveexec_b64 s[76:77], vcc')
        e('v_lshlrev_b32 v27, 2, v0')
        for sl in CSLOTS:
            if sl == 1:
                e(f's_add_u32 s71, s71, {KB} // next block row (contiguous rows straddling a 32-row boundary; OOB past M)')
            elif sl == 2:
                e(f's_mul_i32 s70, s12, {RC}'); e(f's_add_u32 s70, s70, {WGR}')
                e('s_lshr_b32 s71, s70, 5'); e(f's_mul_i32 s71, s71, {KB} // block row of the extra row')
            e(f's_mov_b32 m0, {CPANEL + 256 * sl}'); e('s_nop 0')
            e('buffer_load_dword v27, s[36:39], s71 offen offset:0 lds // compact weight-scale panel' + (f' slot {sl}' if CSLOTS != [0] else '')); issue.append(('SAP', sl))
        e('s_mov_b64 exec, s[76:77]')
    if 'nolds' in cfg.get('diag', ''):
        issue.append(('X', 0)); e('buffer_load_dword v25, v25, s[40:43], 0 offen offset:0'); return
    if XREG:
        assert not PART, 'xreg: partial last step not supported'
        e('v_mul_u32_u24 v26, s68, v3'); e('v_add_u32 v26, v26, v7 // activation lane offset t*K + K offset')
        if XMASK:
            e('v_cmp_gt_u32 s[74:75], s11, v3 // token lanes t < n')
            if 'bnan' in cfg.get('diag', ''):   # validation diagnostic: masked B lanes hold NaN (fp8 0x7f) bytes
                e('s_andn2_b64 exec, s[58:59], s[74:75]')
                for r_ in range(8 * NST):
                    e(f'v_mov_b32 v{BREG + r_}, 0x7f7f7f7f')
                e('s_mov_b64 exec, s[58:59]')
        for s_ in range(min(XP, NST)):
            emit_X(s_)
    for c in range(NXL):
        e(f's_mov_b32 m0, {XLDS + c * 1024}'); e(f's_mov_b32 s67, {c * 1024}'); e('s_nop 0')
        e('buffer_load_dwordx4 v25, s[32:35], s67 offen offset:0 lds')
        issue.append(('X', c))
    if SBG:   # lane l: piece l / SBDW, dword l % SBDW -> global (piece)*64 + 4*(l % SBDW), LDS 4*l
        e(f'v_lshrrev_b32 v24, {SBDW.bit_length() - 1}, v0'); e('v_lshlrev_b32 v24, 6, v24')
        e(f'v_and_b32 v23, {SBDW - 1}, v0'); e('v_lshl_add_u32 v24, v23, 2, v24')
        for c in range(NSBG):
            e(f's_mov_b32 m0, {SBLDS + c * 256}'); e(f's_mov_b32 s67, {c * (64 // SBDW) * 64}'); e('s_nop 0')
            e('buffer_load_dword v24, s[40:43], s67 offen offset:0 lds // gathered token scales')
            issue.append(('SB', c))
    for c in ([] if SBG else range(NSBL)):
        e(f's_mov_b32 m0, {SBLDS + c * 1024}'); e(f's_mov_b32 s67, {c * 1024}'); e('s_nop 0')
        e('buffer_load_dwordx4 v25, s[40:43], s67 offen offset:0 lds')
        issue.append(('SB', c))

emit_lds_loads()
e('s_mov_b64 exec, s[60:61]')
for s in range(min(XP, NST)):
    emit_SA(s)
for s in range(XP, NST):
    emit_A(s)
    emit_SA(s)
    if XREG:
        e('s_mov_b64 exec, s[58:59]'); emit_X(s); e('s_mov_b64 exec, s[60:61]')
NL = len(issue)
def after(idx):
    return NL - 1 - idx
last_lds = max(i for i, t in enumerate(issue) if t[0] in (('SB', 'SAP') if XREG else ('X', 'SB', 'SAP')))

for j in range(4):
    e(f'v_mov_b32 v{ACC + j}, 0')
# B LDS address: t*K + v7
if not XREG:
    e('v_mul_u32_u24 v26, s68, v3')
    e(f'v_add_u32 v26, v26, v7')
if XLDS:
    e(f'v_add_u32 v26, {XLDS}, v26')
e(f's_waitcnt vmcnt({min(after(last_lds), 63)}) lgkmcnt(0)')
e('s_mov_b64 exec, s[58:59]')
REPI = cfg.get('repi') == '1'
RPRE = REPI and cfg.get('rpre') == '1'   # shortk2: register-epilogue store addresses / masks computed before the MFMA loop
RPDW = REPI and R % 2 == 0 and R <= RC and RC % 2 == 0
def repi_setup(m0, m1):
    """register-epilogue store setup: address v{TMP+4} (row r0 = 2g, or the dword) and v{TMP+5} (row r0 + 1), exec
    masks s[m0], s[m1]; scratch v28-v31, v{TMP+6} is not touched (compact-scale panel address)"""
    e('v_lshrrev_b32 v29, 1, v2')              # t = j / 2
    e('v_lshlrev_b32 v28, 1, v1')              # r0 = 2g
    hs = ((0, m0),) if RPDW else ((0, m0), (1, m1))
    for hh, mm in hs:
        if hh:
            e('v_add_u32 v28, 1, v28')
        if RPDW:
            e(f's_mul_i32 s69, {WGR}, {RC}'); e('v_add_u32 v31, s69, v28')   # row(r0)
        else:
            rowcalc('v31', 'v28', 'v30')
        e('v_and_b32 v30, 1, v2'); e(f'v_cmp_eq_u32 s[{mm}:{mm+1}], 0, v30')    # even j
        e(f'v_cmp_gt_u32 s[62:63], {R}, v28'); e(f's_and_b64 s[{mm}:{mm+1}], s[{mm}:{mm+1}], s[62:63]')
        e('v_cmp_gt_u32 s[62:63], s10, v31'); e(f's_and_b64 s[{mm}:{mm+1}], s[{mm}:{mm+1}], s[62:63]')
        e('v_cmp_gt_u32 s[62:63], s11, v29'); e(f's_and_b64 s[{mm}:{mm+1}], s[{mm}:{mm+1}], s[62:63]')
        if RPDW:
            e(f'v_mul_lo_u32 v{TMP + 4}, v29, s22'); e(f'v_lshl_add_u32 v{TMP + 4}, v31, 1, v{TMP + 4}')
        else:
            e(f'v_mul_lo_u32 v30, v29, s22'); e(f'v_lshl_add_u32 v{TMP + 4 + hh}, v31, 1, v30')
if RPRE:
    repi_setup(56, 78)
else:
    e(f'v_and_b32 v28, {RP - 1}, v0')          # output lane: r
    e(f'v_lshrrev_b32 v29, {RP.bit_length() - 1}, v0')  # t
    e(f'v_mul_u32_u24 v30, {S * 16}, v29')
    e(f'v_mul_u32_u24 v31, {S}, v28')
    e('v_add_u32 v30, v30, v31')
    e('v_lshlrev_b32 v30, 2, v30')             # (tS*16 + rS)*4
    rowcalc('v31', 'v28', f'v{TMP+5}')
    e(f'v_cmp_gt_u32 s[56:57], {R}, v28')
    e('v_cmp_gt_u32 s[62:63], s10, v31')
    e('s_and_b64 s[56:57], s[56:57], s[62:63]')
    e('v_cmp_gt_u32 s[62:63], s11, v29')
    e('s_and_b64 s[56:57], s[56:57], s[62:63]')
    e(f'v_mul_lo_u32 v{TMP+4}, v29, s22')
    e(f'v_lshl_add_u32 v{TMP+4}, v31, 1, v{TMP+4}')       # t*ldD + 2*row
e('s_add_u32 s71, s11, -1'); e('s_mul_i32 s71, s71, s22'); e('s_lshl_b32 s72, s10, 1'); e('s_add_u32 s71, s71, s72')
srd(20, 44, 's71')
LB = int(cfg.get('lb', NST))
BM = cfg.get('bmask') == '1'
if BM:
    e(f'v_cmp_gt_u32 s[52:53], s11, v3')     # B lanes of real tokens (t < n)
DG = cfg.get('diag', '')
def emit_ds(s):
    if 'nods' in DG: return
    if BM: e('s_mov_b64 exec, s[52:53]')
    for h in range(0 if XREG else 2):
        e(f'ds_read_b128 v[{BREG + 8*s + 4*h}:{BREG + 8*s + 4*h + 3}], v26 offset:{s * 128 * S + h * 64 * S}')
    e(f'ds_read_b32 v{SBREG + s}, v{SBADDR[s % PER]} offset:{(s // PER) * (SBDSTEP if SBG else DSTEP)}')
    if BM: e('s_mov_b64 exec, s[58:59]')
    if SAP:
        e(f'ds_read_b32 v{SAREG + s}, v{SAL}'); e(f'v_add_u32 v{SAL}, v{SAS}, v{SAL}')
    if CSA:
        e(f'ds_read_u8 v{SAREG + s}, v{SAL} offset:{BPS * s}')
for s in range(min(LB, NST)):
    emit_ds(s)
for s in range(NST):
    if LB < NST and s + LB < NST:
        emit_ds(s + LB)
    need = max([i for i, t in enumerate(issue) if t[1] == s and t[0] in (('A', 'SA', 'X') if XREG else ('A', 'SA'))] + [0])
    need = max(need, last_lds)
    pend = ((0 if XREG else 2) + 1 + (1 if (SAP or CSA) else 0)) * (min(s + LB, NST - 1) - s)
    e(f's_waitcnt vmcnt({min(after(need), 63)}) lgkmcnt({min(pend, 15)})')
    if not CSA:
        e(f'v_lshrrev_b32 v{SAREG + s}, v{SASH[s % PER]}, v{SAREG + s}')
    e(f'v_lshrrev_b32 v{SBREG + s}, v{SBSH[s % PER]}, v{SBREG + s}')
    e('s_nop 4')
    if 'nomfma' in DG: continue
    A_ = ACC2 if (ACC2S and s % 2) else ACC
    C_ = '0' if (ACC2S and s == 1) else f'v[{A_}:{A_+3}]'
    e(f'v_mfma_scale_f32_16x16x128_f8f6f4 v[{A_}:{A_+3}], a[{8*s}:{8*s+7}], v[{BREG+8*s}:{BREG+8*s+7}], {C_}, v{SAREG+s}, v{SBREG+s} op_sel:[0,0,0] op_sel_hi:[0,0,0] cbsz:0 blgp:0')
if ACC2S and NST > 1:
    e('s_nop 7'); e('s_nop 7')
    for j in range(4):
        e(f'v_add_f32 v{ACC + j}, v{ACC + j}, v{ACC2 + j} // split-accumulator sum')
    e('s_nop 1')
if REPI:  # register epilogue (dec25600 register-epilogue for S = 2): lane (g = l/16, j = l%16) holds D[4g + k][j]; rows
    # i = 2r + q, columns j = 2t + q'; for even j the diagonal sums of rows r = 2g, 2g + 1 are acc0[l] + acc1[l+1] and
    # acc2[l] + acc3[l+1] (DPP quad_perm), packed as two BF16: one dword at t*ldD + 2*row(2g) when both rows are
    # contiguous at an even row (RPDW), else two 16-bit stores (shortk2 generalization: odd R, extra row, odd RC).
    assert S == 2 and cfg['rows'] == 'c' and R <= 8
    e('s_nop 7'); e('s_nop 7')
    e(f'v_add_f32_dpp v{TMP}, v{ACC + 1}, v{ACC} quad_perm:[1,1,3,3] row_mask:0xf bank_mask:0xf')
    e(f'v_add_f32_dpp v{TMP + 1}, v{ACC + 3}, v{ACC + 2} quad_perm:[1,1,3,3] row_mask:0xf bank_mask:0xf')
    e(f'v_mul_f32 v{TMP}, s23, v{TMP}'); e(f'v_mul_f32 v{TMP + 1}, s23, v{TMP + 1}')
    e(f'v_cvt_pk_bf16_f32 v{TMP}, v{TMP}, v{TMP + 1}')
    if not RPRE:
        repi_setup(56, 78)
    e('s_mov_b64 exec, s[56:57]')
    if RPDW:
        e(f'buffer_store_dword v{TMP}, v{TMP + 4}, s[44:47], 0 offen offset:0')
    else:
        e(f'buffer_store_short v{TMP}, v{TMP + 4}, s[44:47], 0 offen offset:0')
        e('s_mov_b64 exec, s[78:79]')
        e(f'buffer_store_short_d16_hi v{TMP}, v{TMP + 5}, s[44:47], 0 offen offset:0')
    e('s_endpgm')
e('s_nop 15')
e('v_lshlrev_b32 v27, 6, v2')              # j*64
e('v_lshl_add_u32 v27, v1, 4, v27')        # + 4*(l/16)*4
e(f'ds_write_b128 v27, v[{ACC}:{ACC+3}] offset:{CXLDS}')
e('s_waitcnt lgkmcnt(0)')
for q in range(S):
    e(f'ds_read_b32 v{TMP + q}, v30 offset:{CXLDS + q * 68}')
e('s_waitcnt lgkmcnt(0)')
for q in range(1, S):
    e(f'v_add_f32 v{TMP}, v{TMP}, v{TMP + q}')
e(f'v_mul_f32 v{TMP}, s23, v{TMP}')
e(f'v_cvt_pk_bf16_f32 v{TMP}, v{TMP}, v{TMP}')
e('s_mov_b64 exec, s[56:57]')
e(f'buffer_store_short v{TMP}, v{TMP+4}, s[44:47], 0 offen offset:0' + (' nt' if cfg['store'] == 'nt' else ''))
e('s_endpgm')
if WAVES > 1:
    e('.Lidle:'); e('s_endpgm')

L = [x for x in L if x is not None]
NOPL = cfg.get('nopl') == '1'   # diagnostic: no kernarg preload (WG id arrives in s2; entry s_loads the 11 dwords)
pre = (['s_mov_b32 s13, s2 // WG id (no preload: system SGPR after the 2 user SGPRs)'] if NOPL else []) + \
    [f's_load_dwordx2 s[{2+2*i}:{3+2*i}], s[0:1], {8*i}' for i in range(5)] + [
    's_load_dword s12, s[0:1], 40', 's_waitcnt lgkmcnt(0)', 's_branch .Lmain', '.p2align 8', '.Lmain:']
body = '\n'.join(pre + L)
NTOT = NV + NA
src = f'''// relayout: v2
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
  .amdhsa_next_free_sgpr 80
  .amdhsa_group_segment_fixed_size {LDS}
  .amdhsa_private_segment_fixed_size 0
  .amdhsa_system_sgpr_workgroup_id_x 1
  .amdhsa_system_vgpr_workitem_id 0
  .amdhsa_float_denorm_mode_32 3
  .amdhsa_float_denorm_mode_16_64 3
  .amdhsa_user_sgpr_count {2 if NOPL else 13}
  .amdhsa_user_sgpr_kernarg_preload_length {0 if NOPL else 11}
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
    .max_flat_workgroup_size: {64 * WAVES}
    .wavefront_size: 64
    .sgpr_count: 80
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
print(out, f'R={R} S={S} NT={NT} steps={NST} partial={PART} loads={NL} vgpr={NV} agpr={NA} lds={LDS}')
