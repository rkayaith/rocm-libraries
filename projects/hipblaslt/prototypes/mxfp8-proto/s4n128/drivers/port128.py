# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""m4096n128: launch-specialized fast path for hipBLASLt M=4096 N=128 K=1280 (PyTorch Y[128,4096] = X[128,1280] @ W[4096,1280].T).

Usage: fast128.py BASE.s OUT.s [key=value ...]
BASE is the generated 2-wave kernel k/w2t64.s (MT32x64x256, MIWaveTile [1,4], MIWaveGroup [2,1], grid 256, kernarg
preload of 11 dwords). The fast path is inserted at the kernarg-preload entry (label_Preload_Offset_Start); the code
behind it is untouched. Every build traps on a guard failure (s_trap 2): no generic path consumes preshuffled weights,
so a passing run proves the fast path ran in every workgroup.

Decomposition (FlyDSL t64x32 = 64 tokens x 32 weight rows per WG, 256 WGs): WG = 32 weight rows (hipBLASLt M) x 64
tokens (hipBLASLt N); waves = wr x wt; wave (r, q) computes weight rows 16r..16r+15 and tokens q*64/wt.. of the tile.
wr=2 wt=1 (default): FlyDSL w1x2 with weights to registers (bd); wr=2 wt=2: FlyDSL w2x2 (each weight half loaded by two
waves).

Data layouts: weights preshuffled COL16_4R16 (aiter shuffle_weight(W,(16,16))) straight to VGPRs (4 dwordx4 per lane
and 256-K tile); activations X through LDS with the generated kernel's DTL swizzle generalized to 64 tokens (stage
[K half][64 tokens][128 B], token block stride 2048, K half stride 8192); token scales: hipb_mm's shuffled SX, byte
g*K + 256t + 64kl + 4rl + 2kh + rh = token 32g+16rh+rl, 32-K block 8t+4kh+kl (patches/sx_map.py); weight scales
expanded (hipb_mm, same shuffle per 32-row group) or compact SW[M/32, K/32] (FlyDSL).

Keys:
  wr, wt      waves along weight rows (16 rows each) and along tokens.   map=lin|xcd|tsplit: WG -> (row tile, token tile).
  pre=N       weight K tiles issued from the preloaded kernargs before the kernarg wait (kernarg-preload-loads).
  la=3        weight register lookahead in K tiles (FlyDSL bd3).     aw=pre|post: issued before/after tile t's wait.
  ord=LIST    post-wait prologue order ('+'-separated P, B<t>, A<t>), default: A<pre>..A<la-1>, P, B0..B<lb-1>.
  lb=N        activation K tiles issued in the prologue (rest N ahead at each K tile's wait).
  cs=1        compact weight scales (bind layout pc). sp=1: token-scale preload (whole-K panels in LDS).
  st=nt|plain output store policy.  a1=1: alpha = 1 launch guard.  vacc=1: accumulators in VGPRs.  nops=1: round-7
              wait states after the last MFMA.  lgp=1: one partial lgkmcnt wait per MFMA (mfma-lds-interleave).
  wpol, bpol  cache-policy bits of the weight / activation loads ('_'-separated; weights default nt).
  neg=N|W     negative controls (rotated accumulators / poisoned store).   force=1: guards fail (must trap).
  dno=A|B|AB  diagnostic (wrong output): drop weight / activation+scale loads.
"""
import re
import sys

src, dst = sys.argv[1:3]
O = dict(wr='2', wt='2', map='lin', pre='0', la='3', aw='pre', ord='', lb='', cs='0', sp='0', st='nt', a1='0', vacc='0',
         nops='1', lgp='0', wpol='nt', bpol='', neg='', force='0', dno='', lds='', vg='', wgm='0x40010001', empty='0', stamp='0', lrp='0', dmf='0', dlr='0', kw='1', dlc='0', fil='0', fpg='')
for kv in sys.argv[3:]:
    k, v = kv.split('=', 1)
    assert k in O, k
    O[k] = v
MM, NN, KB = 4096, 128, 1280
NTK = KB // 128                       # K tiles
WR, WT, KW = int(O['wr']), int(O['wt']), int(O['kw'])
NW = WR * WT * KW                     # waves per WG; wave wi = r + WR*(q + WT*hk): row half r, token part q, K half hk
assert KW in (1, 2) and (KW == 1 or WT == 1)
NH = 1                          # 128-K halves per K tile computed by one wave
ROWS, TOK = 16 * WR, 64               # weight rows, tokens per WG
TOKW = TOK // WT                      # tokens per wave
BW = TOKW // 16                       # 16-token blocks per wave
NWG = (MM // ROWS) * (NN // TOK)
assert NWG == 256 and NW % 2 == 0
PRE, LA = int(O['pre']), int(O['la'])
CS, SP, VACC, LGP = O['cs'] == '1', O['sp'] == '1', O['vacc'] == '1', O['lgp'] == '1'
LB = int(O['lb'] or NTK)
WG = 's13'
# LDS map
PSB = 0x0000                          # token-scale panels (sp): 32-token group g at PSB + 0x800 g
PSA = 0x1000                          # compact weight-scale panel (cs): wave wi at PSA + 0x100 wi
SCL = 0x1800                          # per-tile scales: tile t at SCL + 0x800 t (MXSA +0, MXSB +0x400)
STG0 = 0x8000                         # activation stage t at STG0 + t * TOK * 256
STAGE = TOK * 128
KH = TOK * 128                        # K-half stride within a stage
LDS = STG0 + NTK * STAGE
assert LDS <= 163840
# VGPRs
ACCV = 24                             # vacc: v[24:24+4*BW-1]
BSZ = 8 * NH * BW                     # LDS-read buffer (K halves x blocks x 8 regs)
BUF = (40, 40 + BSZ)
SAR, SBR = (40 + 2 * BSZ, 42 + 2 * BSZ), (44 + 2 * BSZ, 46 + 2 * BSZ)   # weight-scale / token-scale registers per buffer
WREG = 8 * NH                         # weight registers per K tile
NB = NTK
ABUF = 256 - WREG * NB                # weight register buffers
assert SBR[1] + 2 <= ABUF
VOFF, VST = 20, 21
L = open(src).read().split('\n')
assert 'MIWT1_2' in '\n'.join(L[:400]) and 'MT32x64x128' in '\n'.join(L[:400])

out = []
e = out.append
issued = []


def wait_for(tags):
    pos, last = 0, 0
    for tag, c in issued:
        pos += c
        if tag in tags:
            last = pos
    return min(pos - last, 63)


FB = 'label_FP_Fallback'
e(f'/* ===== m4096n128 fast path: {" ".join(f"{k}={v}" for k, v in O.items())} ===== */')
STAMP = O['stamp'] == '1'   # diagnostic (wrong output): s_memrealtime records per wave (paired.py --mode tstamp2)
if STAMP:
    e('s_memrealtime s[14:15] // tstamp: start')
if O['empty'] == '1':
    e('s_endpgm // diagnostic: empty kernel')
e('s_mov_b32 s92, 0')
for reg, val in (('s2', 1), ('s6', MM), ('s7', NN), ('s8', 1), ('s9', KB), ('s4', O['wgm']), ('s5', NWG)):
    e(f's_xor_b32 s94, {reg}, {val}')
    e('s_or_b32 s92, s92, s94')
e('s_cmp_eq_u32 s92, 0')
e(f's_cbranch_scc0 {FB}_Pre // preloaded args differ: nothing issued')
KP = 's[86:87]'
out.extend(['s_add_u32 s86, s0, 0x10', 's_addc_u32 s87, s1, 0', f's_load_dword s23, {KP}, 28',
            f's_load_dwordx16 s[24:39], {KP}, 32', f's_load_dwordx16 s[40:55], {KP}, 96',
            f's_load_dwordx8 s[68:75], {KP}, 160 // scaleA/B, SAV, bias pointers (guarded zero)',
            f's_load_dword s67, {KP}, 208 // activation type (guarded zero)'])
# workgroup -> (row tile s96, token tile s97)
if O['map'] == 'lin':      # FlyDSL 2-D grid (no xcd): token tile fastest
    e(f's_lshr_b32 s96, {WG}, 1')
    e(f's_and_b32 s97, {WG}, 1')
elif O['map'] == 'xcd':    # FlyDSL xcd_order: 32 consecutive tiles per XCD (wg % 8), token tile fastest
    e(f's_and_b32 s94, {WG}, 7')
    e('s_lshl_b32 s94, s94, 5')
    e(f's_lshr_b32 s95, {WG}, 3')
    e('s_add_u32 s94, s94, s95 // tile')
    e('s_and_b32 s97, s94, 1')
    e('s_lshr_b32 s96, s94, 1')
elif O['map'] == 'tsplit':  # token tile = wg / 128
    e(f's_and_b32 s96, {WG}, 127')
    e(f's_lshr_b32 s97, {WG}, 7')
else:
    raise SystemExit(O['map'])
# weight SRD s[88:91] from the preloaded A address: base + rt*ROWS*K, bounded by M*K
e(f's_mul_i32 s94, s96, {ROWS * KB} // row tile * rows * K')
e('s_add_u32 s88, s10, s94')
e('s_addc_u32 s89, s11, 0')
e(f's_sub_u32 s90, {MM * KB}, s94')
e('s_mov_b32 s91, Srd127_96')
# wave index, row half r = wi % WR, token part q = wi / WR
e('v_lshrrev_b32 v5, 6, v0')
e('s_nop 1')
e('v_readfirstlane_b32 s98, v5 // wave index')
e(f's_and_b32 s99, s98, {WR - 1} // weight-row wave r')
e(f'v_mov_b32 v{VOFF}, s99')
e(f'v_mul_u32_u24 v{VOFF}, {16 * KB}, v{VOFF} // r * 16 rows * K')
e('v_and_b32 v100, 63, v0')
e('v_lshrrev_b32 v101, 4, v100')
e('v_and_b32 v100, 15, v100')
e('v_lshlrev_b32 v100, 4, v100')
e(f'v_lshl_add_u32 v{VOFF}, v101, 8, v{VOFF}')
e(f'v_add_u32 v{VOFF}, v{VOFF}, v100 // + 256*(lane/16) + 16*(lane%16)')
if KW == 2:
    e(f's_lshr_b32 s94, s98, {(WR * WT).bit_length() - 1} // K half hk')
    e('s_lshl_b32 s94, s94, 11')
    e(f'v_add_u32 v{VOFF}, s94, v{VOFF} // + 2048*hk (K half of the preshuffled 4 KB tile)')
WPOL = (' ' + O['wpol'].replace('_', ' ')) if O['wpol'] else ''
BPOL = (' ' + O['bpol'].replace('_', ' ')) if O['bpol'] else ''


def dtv(t):
    if 'A' in O['dno']:
        return [f'/* diagnostic: weights K tile {t} not loaded */']
    issued.append((('A', t), 4))
    r = ABUF + WREG * (t % NB)
    issued[-1] = (('A', t), 2 * NH)
    return [f'/* weights K tile {t} -> v[{r}:{r + WREG - 1}] */'] + \
        [f'buffer_load_dwordx4 v[{r + 4 * q}:{r + 4 * q + 3}], v{VOFF}, s[88:91], 0 offen offset:{1024 * q}{WPOL}' for q in range(2 * NH)] + \
        ['s_add_u32 s88, s88, 2048', 's_addc_u32 s89, s89, 0']


for t in range(PRE):
    out.extend(dtv(t))

# ---------------- per-lane setup ----------------
# activation global-read offset (generated DTL formula, role w = wi % 2, 8-token chunk c8 = wi + NW*i):
#   lane: col = lane%8, row = lane/8; colA = col ^ 4*((row>>1)&1); colB = (((colA&3) + 2w)&3) + (colA&4)
#   off = 16*colB + (8w + row)*K + (wi/2)*16*K ; chunk i adds i*NW*8*K (soffset)
e('v_and_b32 v100, 63, v0 // lane')
e('v_and_b32 v101, 7, v100 // col')
e('v_lshrrev_b32 v102, 3, v100 // row')
e('v_bfe_u32 v103, v100, 4, 1')
e('v_lshlrev_b32 v103, 2, v103')
e('v_xor_b32 v101, v101, v103 // colA')
e('v_and_b32 v103, 4, v101')
e('v_bfe_u32 v104, v0, 6, 1 // role w = wave % 2')
e('v_lshlrev_b32 v105, 1, v104')
e('v_and_b32 v106, 3, v101')
e('v_add_u32 v106, v106, v105')
e('v_and_b32 v106, 3, v106')
e('v_add_u32 v106, v106, v103 // colB')
e('v_lshrrev_b32 v105, 7, v0 // wave / 2')
e('v_lshl_add_u32 v105, v105, 4, v102 // 16*(wave/2) + row')
e('v_lshl_add_u32 v105, v104, 3, v105 // + 8w')
e(f'v_mul_u32_u24 v105, {KB}, v105')
e('v_lshl_add_u32 v7, v106, 4, v105 // activation GR offset')
# activation LDS-read offsets: lane16 = token in block, grp = lane/16, fin = (grp + 2*(lane16>>3)) & 3,
#   c0 = fin + 4*((lane16>>1)&1), c1 = c0 ^ 4; off = 16c + 128*lane16 (+ stage + h*KH + 2048*block)
e('v_and_b32 v101, 15, v0')
e('v_bfe_u32 v102, v0, 4, 2')
e('v_lshrrev_b32 v103, 3, v101')
e('v_lshl_add_u32 v102, v103, 1, v102')
e('v_and_b32 v102, 3, v102')
e('v_bfe_u32 v103, v101, 1, 1')
e('v_lshl_or_b32 v102, v103, 2, v102 // c0')
e('v_xor_b32 v103, 4, v102 // c1')
e('v_lshlrev_b32 v104, 7, v101')
e(f's_lshr_b32 s95, s98, {WR.bit_length() - 1}')
e(f's_and_b32 s95, s95, {WT - 1} // token part q')
e(f's_mul_i32 s95, s95, {2048 * BW} // q * blocks * 2048')
e('v_add_u32 v104, s95, v104')
if KW == 2:
    e(f's_lshr_b32 s94, s98, {(WR * WT).bit_length() - 1} // K half hk')
    e(f's_mul_i32 s94, s94, {KH}')
    e('v_add_u32 v104, s94, v104 // + hk * K-half stride')
e('v_lshl_add_u32 v8, v102, 4, v104 // LR offset c0')
e('v_lshl_add_u32 v10, v103, 4, v104 // LR offset c1')
if O['dlc'] == '1':  # diagnostic (wrong output): conflict-free contiguous LDS reads (16*lane, +1 KB)
    e('v_and_b32 v8, 63, v0')
    e('v_lshlrev_b32 v8, 4, v8')
    e('v_add_u32 v10, 0x400, v8')
# scale offsets
e('v_and_b32 v101, 63, v0')
e('v_lshlrev_b32 v101, 2, v101 // 4*lane')
if CS:
    e('v_bfe_u32 v13, v0, 4, 2 // lane/16')
    e('s_lshl_b32 s94, s98, 8')
    e('v_add_u32 v13, s94, v13')
    e(f'v_add_u32 v13, {PSA}, v13 // compact MXSA LR: panel + 0x100*wave + lane/16')
    if KW == 2:
        e(f's_lshr_b32 s94, s98, {(WR * WT).bit_length() - 1}')
        e('s_lshl_b32 s94, s94, 2')
        e('v_add_u32 v13, s94, v13 // + 4*hk: byte 0 = own K half')
    e('v_mov_b32 v14, v101 // compact MXSA GR offset 4*lane')
else:
    e('v_add_u32 v13, s99, v101 // expanded MXSA LR: 4*lane + r (wave row-half byte)')
    if KW == 2:
        e(f's_lshr_b32 s94, s98, {(WR * WT).bit_length() - 1}')
        e('s_lshl_b32 s94, s94, 1')
        e('v_add_u32 v13, s94, v13 // + 2*hk: byte 0 = own K half')
    e('v_and_b32 v14, 63, v0')
    e('v_lshlrev_b32 v14, 4, v14 // expanded MXSA GR offset 16*lane')
GS = 0x800 if SP else 0x100        # LDS stride between the two 32-token groups' scales
e(f's_lshr_b32 s95, s98, {WR.bit_length() - 1}')
e(f's_and_b32 s95, s95, {WT - 1} // token part q')
e(f's_mul_i32 s95, s95, {GS * max(1, BW // 2)} // first 32-token group of the wave')
e('v_add_u32 v16, s95, v101 // MXSB LR 4*lane + group base')
if KW == 2:
    e(f's_lshr_b32 s94, s98, {(WR * WT).bit_length() - 1}')
    e('s_lshl_b32 s94, s94, 1')
    e('v_add_u32 v16, s94, v16 // + 2*hk: bytes 0/1 = own K half')
if SP:  # wave wi loads the panel of 32-token group wi % 2
    e('v_and_b32 v15, 63, v0')
    e('v_lshlrev_b32 v15, 4, v15')
    e('s_and_b32 s94, s98, 1')
    e(f's_mul_i32 s94, s94, {KB}')
    e('v_add_u32 v15, s94, v15 // MXSB panel GR offset: (wave%2)*K + 16*lane')
else:
    e('v_and_b32 v15, 15, v0')
    e('v_lshlrev_b32 v15, 4, v15')
    e('v_bfe_u32 v102, v0, 4, 1')
    e(f'v_mul_u32_u24 v102, {KB}, v102')
    e('v_add_u32 v15, v15, v102 // MXSB per-tile GR offset: ((lane/16)%2)*K + 16*(lane%16)')
# store offset: ((lane%16)*M + 16r + 4*(lane/16) + q*TOKW*M) * 2
e(f'v_and_b32 v{VST}, 15, v0')
e(f'v_mul_u32_u24 v{VST}, {MM}, v{VST}')
e('v_bfe_u32 v101, v0, 4, 2')
e('v_lshlrev_b32 v101, 2, v101')
e('s_lshl_b32 s94, s99, 4')
e('v_add_u32 v101, s94, v101 // + 16r')
e(f's_lshr_b32 s95, s98, {WR.bit_length() - 1}')
e(f's_and_b32 s95, s95, {WT - 1}')
e(f's_mul_i32 s95, s95, {TOKW * MM}')
e('v_add_u32 v101, s95, v101 // + q * tokens * M')
if KW == 2:  # K-half wave hk reduces and stores token blocks hk*BW/2 ..
    e(f's_lshr_b32 s94, s98, {(WR * WT).bit_length() - 1}')
    e(f's_mul_i32 s94, s94, {BW // 2 * 16 * MM}')
    e('v_add_u32 v101, s94, v101 // + hk * (BW/2) * 16 tokens * M')
e(f'v_add_lshl_u32 v{VST}, v{VST}, v101, 1 // store byte offset')
e('s_lshl_b32 s93, s98, 10 // 1024 * wave (activation chunk, LDS)')
VSTW = 22
if O['st'] in ('wide', 'wident'):  # lane (n = lane%16, g = lane/16): token n (+16 if g odd), rows 8*(g/2)..+7 of the wave
    e(f'v_bfe_u32 v101, v0, 4, 1 // g & 1')
    e(f'v_mul_u32_u24 v101, {16 * MM}, v101')
    e(f'v_bfe_u32 v102, v0, 5, 1 // g >> 1')
    e(f'v_lshl_add_u32 v101, v102, 3, v101 // + 8*(g>>1)')
    e(f'v_bfe_u32 v102, v0, 4, 2')
    e('v_lshlrev_b32 v102, 3, v102 // 8*(lane/16) bytes = 4 rows')
    e(f'v_sub_u32 v{VSTW}, v{VST}, v102 // VST without the 4-row lane-group offset')
    e(f'v_lshl_add_u32 v{VSTW}, v101, 1, v{VSTW} // wide store byte offset')

NCH = TOK // 8 // NW   # 8-token chunks per wave per K half


def bs(t):
    """activations (+ per-tile scales) of K tile t into stage t"""
    if 'B' in O['dno']:
        return [f'/* diagnostic: activations K tile {t} not loaded */']
    body = [f'/* activations K tile {t} -> stage {t} */']
    n = 0
    for i in range(NCH):
        so = '0' if i == 0 else f's{55 + i}'
        for h in range(1):
            lo = STG0 + t * STAGE + h * KH + i * NW * 1024
            if h:
                body.append(f's_add_u32 m0, s93, {lo - 128}')
                body.append(f'buffer_load_dwordx4 v7, s[76:79], {so} offen offset:128{BPOL} lds')
            else:
                body.append(f's_add_u32 m0, s93, {lo}')
                body.append(f'buffer_load_dwordx4 v7, s[76:79], {so} offen offset:0{BPOL} lds')
            n += 1
    if not CS:
        body += [f's_mov_b32 m0, {SCL + 0x800 * t}', 'buffer_load_dwordx4 v14, s[80:83], 0 offen offset:0 lds // MXSA (expanded)',
                 f's_add_u32 s80, s80, {256 if t % 2 else 0}', 's_addc_u32 s81, s81, 0', f's_sub_u32 s82, s82, {256 if t % 2 else 0}', f's_cselect_b32 s82, 0, s82']
        n += 1
    if not SP:
        body += [f's_mov_b32 m0, {SCL + 0x800 * t + 0x400}', 'buffer_load_dwordx4 v15, s[84:87], 0 offen offset:0 lds // MXSB',
                 f's_add_u32 s84, s84, {256 if t % 2 else 0}', 's_addc_u32 s85, s85, 0', f's_sub_u32 s86, s86, {256 if t % 2 else 0}', f's_cselect_b32 s86, 0, s86']
        n += 1
    body += ['s_add_u32 s76, s76, 128', 's_addc_u32 s77, s77, 0']
    issued.append((('BS', t), n))
    return body


PANEL = set()


def panels():
    global PANEL
    if not (CS or SP) or 'B' in O['dno']:
        return []
    o, n = [], 0
    if CS:
        o += ['s_lshl_b32 s94, s98, 8', f's_add_u32 m0, s94, {PSA}',
              f'buffer_load_dword v14, s[80:83], 0 offen offset:0 lds // compact MXSA panel ({KB // 32} B)']
        n += 1
    if SP:
        o += ['s_and_b32 s94, s98, 1', 's_lshl_b32 s94, s94, 11', f's_add_u32 m0, s94, {PSB} // group wave%2 panel']
        for off in range(0, KB, 1024):
            o.append(f'buffer_load_dwordx4 v15, s[84:87], 0 offen offset:{off} lds // MXSB panel bytes {off}-{min(off + 1024, KB) - 1}')
            n += 1
    issued.append((('P',), n))
    PANEL = {('P',)}
    return o


# ---------------- kernarg wait, guards ----------------
e('s_waitcnt lgkmcnt(0) // kernargs')
if STAMP:
    e('s_memrealtime s[16:17] // tstamp: kernargs in')
e('s_mov_b32 s92, 0')
for k in range(68, 76):
    e(f's_or_b32 s92, s92, s{k} // no scaleA/B, SAV, bias')
e('s_or_b32 s92, s92, s67 // activation none')
GV = [('s28', KB), ('s32', KB), ('s52', MM), ('s45', 0), ('s38', NTK), ('s41', NTK), ('s42', NWG), ('s43', NWG)]
if O['a1'] == '1':
    GV.append(('s44', '0x3f800000'))
if O['force'] == '1':
    GV.append(('s42', NWG + 1))
for reg, val in GV:
    e(f's_xor_b32 s94, {reg}, {val}')
    e('s_or_b32 s92, s92, s94')
e('s_cmp_eq_u32 s92, 0')
e(f's_cbranch_scc0 {FB}')
# SRDs: X s[76:79] (token tile), MXSA s[80:83], MXSB s[84:87], D s[60:63]
e(f's_mul_i32 s94, s97, {TOK * KB} // token tile * 64 * K')
e('s_add_u32 s76, s24, s94')
e('s_addc_u32 s77, s25, 0')
e(f's_mov_b32 s78, {(TOK - 1) * KB + 128} // sliding window: 63*K + 256')
e('s_mov_b32 s79, Srd127_96')
for i in range(1, NCH):
    e(f's_mov_b32 s{55 + i}, {i * NW * 8 * KB} // chunk {i} token offset')
if CS:
    e(f's_mul_i32 s94, s96, {KB // 32} // compact row (32-row group = row tile)')
else:
    e(f's_mul_i32 s94, s96, {KB} // expanded group span')
e('s_add_u32 s80, s12, s94 // AddressMXSA lo is preloaded in s12')
e('s_addc_u32 s81, s23, 0')
e(f's_mov_b32 s82, {KB // 32 if CS else KB}')
e('s_mov_b32 s83, Srd127_96')
e(f's_mul_i32 s94, s97, {2 * KB} // token tile * 2 groups * K')
e('s_add_u32 s84, s26, s94')
e('s_addc_u32 s85, s27, 0')
e(f's_mov_b32 s86, {2 * KB}')
e('s_mov_b32 s87, Srd127_96')
e(f's_mul_i32 s94, s97, {TOK * MM * 2} // token tile * 64 tokens * M * 2')
e(f's_mul_i32 s95, s96, {ROWS * 2}')
e('s_add_u32 s94, s94, s95')
e('s_add_u32 s60, s48, s94 // SrdD')
e('s_addc_u32 s61, s49, 0')
e('s_mov_b32 s62, BufferOOB')
e('s_mov_b32 s63, Srd127_96')
if not VACC:
    for r in range(4 * BW):
        e(f'v_accvgpr_write acc{r}, 0')

# ---------------- prologue issue order ----------------
ORD = [x for x in O['ord'].split('+') if x]
DONE_A = set(range(PRE))
if not ORD:
    ORD = [f'A{t}' for t in range(PRE, LA)] + ['P'] + [f'B{t}' for t in range(LB)]
done_b = set()
for tok in ORD:
    if tok == 'P':
        out.extend(panels())
    elif tok[0] == 'B':
        t = int(tok[1:]); assert t not in done_b; done_b.add(t); out.extend(bs(t))
    elif tok[0] == 'A':
        t = int(tok[1:]); assert t not in DONE_A and t == max(DONE_A, default=-1) + 1, tok; DONE_A.add(t); out.extend(dtv(t))
    else:
        raise SystemExit(tok)
if (CS or SP) and not PANEL:
    out.extend(panels())

LQ = []


def lr(t, buf):
    b0 = BUF[buf]
    o = []
    sa, sb = SAR[buf], SBR[buf]
    sc = []
    if CS and KW == 2:
        sc.append(f'ds_read_b32 v{sa}, v13 offset:{8 * t} // compact MXSA, own K half in byte 0')
    elif CS:
        sc.append(f'ds_read_b32 v{sa}, v13 offset:{4 * t} // compact MXSA, K halves in bytes 0 and 4')
    else:
        sc.append(f'ds_read_b32 v{sa}, v13 offset:{SCL + 0x800 * t + 2*(t%2)} // MXSA (expanded): bytes 0/2 = K halves of row-half r')
    # token-scale groups used by this wave: blocks q*BW .. q*BW+BW-1 -> groups (q*BW)//2 ..; q via LR base? use both
    for g in range(max(1, BW // 2)):
        if SP:
            sc.append(f'ds_read_b32 v{sb + g}, v16 offset:{PSB + GS * g + 256 * (t//2)} // MXSB panel, wave group {g}')
        else:
            sc.append(f'ds_read_b32 v{sb + g}, v16 offset:{SCL + 0x800 * t + 0x400 + GS * g} // MXSB, wave group {g}')
    if LGP:
        o += sc
        LQ.extend([(t, 'S')] * len(sc))
    o = [f'v_add_u32 v1, {t * STAGE}, v8', f'v_add_u32 v2, {t * STAGE}, v10'] + o
    for h in range(NH):
        for j in range(BW):
            qi = h * BW + j
            off = STG0 + h * KH + 2048 * j
            if O['dlr'] == '1':   # diagnostic: activation LDS reads dropped
                continue
            o += [f'ds_read_b128 v[{b0 + 8 * qi}:{b0 + 3 + 8 * qi}], v1 offset:{off}',
                  f'ds_read_b128 v[{b0 + 4 + 8 * qi}:{b0 + 7 + 8 * qi}], v2 offset:{off}']
            LQ.extend([(t, qi)] * 2)
    if not LGP:
        o += sc
        LQ.extend([(t, 'S')] * len(sc))
    return o


def lwait(t, part=None):
    if O['dlr'] == '1':
        part = None
    idx = max(i for i, x in enumerate(LQ) if x[0] == t and (part is None or x[1] == part or x[1] == 'S'))
    n = min(len(LQ) - 1 - idx, 15)
    return f's_waitcnt lgkmcnt({n}) // LDS reads of K tile {t}' + ('' if part is None else f' part {part}')


def mf(t, buf):
    b0 = BUF[buf]
    a0 = ABUF + WREG * (t % NB)
    m = []
    for h in range(NH):
        a = a0 + 8 * h
        for j in range(BW):
            qi = h * BW + j
            bb = b0 + 8 * qi
            sreg = f'v{SAR[buf] + h}' if CS else f'v{SAR[buf]}'
            aos, aosh = ('0', '0') if CS else ('0', '0')
            # token block (within the wave) j -> 32-token group j//2 (register), byte (j%2) + 2h
            sbreg = f'v{SBR[buf] + j // 2}'
            if VACC:
                d = f'v[{ACCV + 4 * j}:{ACCV + 4 * j + 3}]'
                c = '0' if (t == 0 and h == 0) else d
            else:
                d = c = f'acc[{4 * j}:{4 * j + 3}]'
            m.append(f'v_mfma_scale_f32_16x16x128_f8f6f4 {d}, v[{a}:{a + 7}], v[{bb}:{bb + 7}], {c}, {sreg}, {sbreg} '
                     f'op_sel:[{aos},{j % 2}] op_sel_hi:[{aosh},{t%2}] cbsz:0 blgp:0')
    return m


WAITS = []


def waitlr(t):
    WAITS.append(wait_for({('A', t), ('BS', t)} | PANEL))
    o = [f's_waitcnt vmcnt({WAITS[-1]}) // weights + activations/scales of K tile {t}']
    if STAMP and t in (0, 2, NTK - 1):
        o.append(f"s_memrealtime s[{ {0: '18:19', 2: '64:65', NTK - 1: '20:21'}[t] }] // tstamp: K tile {t} data (own wave)")
    return o + [f's_barrier // all waves\' LDS-DMA loads of K tile {t}']


def step(t):
    n = t + LA
    due = n < NTK and n not in DONE_A
    if due:
        DONE_A.add(n)
    a = dtv(n) if due and O['aw'] == 'pre' else []
    nb_ = t + LB
    bb = []
    if nb_ < NTK and nb_ not in done_b:
        done_b.add(nb_)
        bb = bs(nb_)
    w = waitlr(t)
    b = dtv(n) if due and O['aw'] == 'post' else []
    return a + w + b + bb + lr(t, t % 2)


def lrg(t, buf):
    """tile t's LDS reads as issue groups [(instructions, LQ entries)]: offsets + scales, then one pair per MFMA operand"""
    n0 = len(LQ)
    o = lr(t, buf)
    ent = LQ[n0:]
    del LQ[n0:]
    groups, cur, ce, k = [], [], [], 0
    for ins in o:
        cur.append(ins)
        if ins.startswith('ds_read'):
            ce.append(ent[k]); k += 1
            if ins.startswith('ds_read_b128') and len([x for x in cur if x.startswith('ds_read_b128')]) == 2:
                groups.append((cur, ce)); cur, ce = [], []
    if cur:
        groups.append((cur, ce))
    # merge the offset/scale prologue group into the first operand pair group
    return groups


def emit_group(g):
    out.extend(g[0])
    LQ.extend(g[1])


FIL = int(O['fil'])   # fine interleave: tile t+1's barrier after MFMA FIL-1 of tile t, its reads one group per MFMA slot
if FIL:
    assert LGP and O['dmf'] != '1'
    st0 = step(0)          # wait + barrier + reads of tile 0 (all at once)
    out.extend(st0)
    for t in range(NTK):
        nxt = t + 1 < NTK
        m = mf(t, t % 2)
        pend = []
        fl = min(FIL, len(m))   # barrier slot clamped to the MFMA count (4 MFMAs per K tile with wt=2 or kw=2)
        for i, mm in enumerate(m):
            out.extend([lwait(t, i), mm])
            if nxt and i == fl - 1:
                n = t + 1 + LA
                if n < NTK and n not in DONE_A:
                    DONE_A.add(n); out.extend(dtv(n))
                nb_ = t + 1 + LB
                if nb_ < NTK and nb_ not in done_b:
                    done_b.add(nb_); out.extend(bs(nb_))
                out.extend(waitlr(t + 1))
                pend = lrg(t + 1, (t + 1) % 2)
                slots = len(m) - i
                per = [int(x) for x in O['fpg'].split('+')] if O['fpg'] else None
            if pend and i >= fl - 1:
                k = per[i - fl + 1] if per and i - fl + 1 < len(per) else -(-len(pend) // max(1, len(m) - i))
                for g in pend[:k]:
                    emit_group(g)
                pend = pend[k:]
        for g in pend:
            emit_group(g)
else:
    pass
LRP = int(O['lrp'])   # LDS-read prefetch placement: 0 after tile t's MFMAs, 1 before them, k>=2 after MFMA k-1 of tile t
if not FIL:
    out.extend(step(0))
for t in range(NTK if not FIL else 0):
    nxt = t + 1 < NTK
    m = mf(t, t % 2)
    if O['dmf'] == '1':   # diagnostic: no MFMAs (LDS reads still waited for)
        m = [f's_nop 0 // diagnostic: MFMA {i} dropped' for i in range(len(m))]
    if LRP == 1 and nxt:
        out.extend(step(t + 1))
    if LGP:
        for i, mm in enumerate(m):
            if LRP >= 2 and i == LRP - 1 and nxt:
                out.extend(step(t + 1))
            out.extend([lwait(t, i), mm])
    else:
        out.append(lwait(t))
        out.extend(m)
    if LRP == 0 and nxt:
        out.extend(step(t + 1))
assert done_b == set(range(NTK)), done_b

# ---------------- lean store ----------------
NACC = 4 * BW
if STAMP:
    e('s_memrealtime s[22:23] // tstamp: last MFMA issued')
if VACC:
    e('s_nop 7')
    e('s_nop 3 // MFMA result -> VALU read')
    if O['nops'] == '1':
        e('s_nop 7')
    acc = [f'v{ACCV + r}' for r in range(NACC)]
    if O['neg'] == 'N':
        e(f'v_mov_b32 v{BUF[1]}, v{ACCV}')
        for r in range(NACC - 1):
            e(f'v_mov_b32 v{ACCV + r}, v{ACCV + r + 1} // rotated (negative control)')
        e(f'v_mov_b32 v{ACCV + NACC - 1}, v{BUF[1]}')
else:
    e('s_nop 7')
    if O['nops'] == '1':
        e('s_nop 7')
    e('s_nop 3 // MFMA result -> accvgpr read')
    for r in range(NACC):
        e(f'v_accvgpr_read_b32 v{ACCV + r}, acc{(r + 1) % NACC if O["neg"] == "N" else r}')
NTS = ' nt' if O['st'] == 'nt' else ''


def finish(blocks):
    """alpha, conversion and stores of the token blocks `blocks` (accumulators v[ACCV+4j..]); stores in list order"""
    regs = [ACCV + 4 * j + i for j in blocks for i in range(4)]
    if O['a1'] != '1':
        for k in range(0, len(regs), 2):
            e(f'v_pk_mul_f32 v[{regs[k]}:{regs[k] + 1}], s[44:45], v[{regs[k]}:{regs[k] + 1}] op_sel_hi:[0,1,1] // *= alpha')
    for k in regs:
        if O['a1'] != '1':
            e(f'v_add_f32 v{k}, 0, v{k} // + 0.0 (as the stock bias add)')
        if O['neg'] == 'W':
            e(f'v_mov_b32 v{k}, 0x7fc00000 // poison')
    for i in range(len(regs) // 2):
        e(f'v_cvt_pk_bf16_f32 v{BUF[1] + i}, v{regs[2 * i]}, v{regs[2 * i + 1]}')
    if O['st'] in ('wide', 'wident'):  # wide-output-store: blocks (2p, 2p+1): lanes l, l^16 swap halves -> 16 B of 8 rows
        assert len(blocks) % 2 == 0 and blocks == list(range(blocks[0], blocks[0] + len(blocks)))
        pol = ' nt' if O['st'] == 'wident' else ''
        for p_ in range(len(blocks) // 2):
            a = BUF[1] + 4 * p_
            e(f'v_permlane16_swap_b32 v{a}, v{a + 2} // rows 4g..: block {blocks[2 * p_]} <-> {blocks[2 * p_ + 1]}')
            e(f'v_permlane16_swap_b32 v{a + 1}, v{a + 3}')
            if p_:
                e(f's_add_u32 s60, s60, {32 * MM * 2} // + 32 tokens * M * 2 B')
                e('s_addc_u32 s61, s61, 0')
            e(f'buffer_store_dwordx4 v[{a}:{a + 3}], v{VSTW}, s[60:63], 0 offen offset:0{pol} // 8 rows, blocks {blocks[2 * p_]}/{blocks[2 * p_ + 1]}')
        return
    if O['st'] == 'lds':  # FlyDSL store_tile: stage [64 tokens][32 rows] bf16 in LDS, 16-byte stores of whole 64-byte rows
        assert KW == 1 and WT == 1 and blocks == list(range(BW))
        e('v_and_b32 v1, 15, v0 // token n in block')
        e('v_lshlrev_b32 v1, 6, v1 // 64 B per token')
        e('v_bfe_u32 v2, v0, 4, 2')
        e('v_lshlrev_b32 v2, 3, v2 // 8 B per 4-row lane group')
        e('s_lshl_b32 s94, s99, 5 // 32 B per 16-row wave half')
        e('v_add3_u32 v1, v1, v2, s94')
        for j in blocks:
            e(f'ds_write_b64 v1, v[{BUF[1] + 2 * j}:{BUF[1] + 2 * j + 1}] offset:{STG0 + 1024 * j} // token block {j}')
        e('s_waitcnt lgkmcnt(0)')
        e('s_barrier // output tile staged')
        e('v_and_b32 v2, 63, v0')
        e('s_lshl_b32 s94, s98, 7 // chunk base 128*wave')
        e('v_add_u32 v2, s94, v2 // chunk c (16 B): token c/4, part c%4')
        e('v_lshlrev_b32 v1, 4, v2')
        e(f'ds_read_b128 v[{BUF[0]}:{BUF[0] + 3}], v1 offset:{STG0}')
        e(f'ds_read_b128 v[{BUF[0] + 4}:{BUF[0] + 7}], v1 offset:{STG0 + 1024}')
        e('v_lshrrev_b32 v3, 2, v2 // token')
        e(f'v_mul_u32_u24 v3, {MM}, v3')
        e('v_and_b32 v4, 3, v2')
        e('v_lshl_add_u32 v3, v4, 3, v3 // + 8 rows * part')
        e('v_lshlrev_b32 v3, 1, v3')
        e('s_waitcnt lgkmcnt(0)')
        e(f'buffer_store_dwordx4 v[{BUF[0]}:{BUF[0] + 3}], v3, s[60:63], 0 offen offset:0 // tokens 32w + lane/4')
        e(f's_add_u32 s60, s60, {16 * MM * 2} // + 16 tokens')
        e('s_addc_u32 s61, s61, 0')
        e(f'buffer_store_dwordx4 v[{BUF[0] + 4}:{BUF[0] + 7}], v3, s[60:63], 0 offen offset:0')
        return
    for i, j in enumerate(blocks):
        if i:
            e(f's_add_u32 s60, s60, {16 * MM * 2} // + 16 tokens * M * 2 B')
            e('s_addc_u32 s61, s61, 0')
        e(f'buffer_store_dwordx2 v[{BUF[1] + 2 * i}:{BUF[1] + 2 * i + 1}], v{VST}, s[60:63], 0 offen offset:0{NTS} // token block {j}')


if KW == 1:
    finish(list(range(BW)))
else:  # K-half reduction through LDS (stage 0 is free): wave hk keeps blocks hk*BW/2.., sends the others to its partner
    HB = BW // 2
    RED = STG0
    e('v_and_b32 v1, 63, v0')
    e('v_lshlrev_b32 v1, 4, v1 // 16*lane')
    e(f's_mul_i32 s94, s99, {BW * 1024} // r * blocks * 1 KB')
    e(f'v_add_u32 v1, s94, v1')
    e(f's_lshr_b32 s94, s98, {(WR * WT).bit_length() - 1} // K half hk')
    e('s_cmp_eq_u32 s94, 0')
    e('s_cbranch_scc0 label_red_hk1')
    for hk in range(2):
        if hk:
            e('label_red_hk1:')
        keep = list(range(hk * HB, hk * HB + HB))
        send = [j for j in range(BW) if j not in keep]
        for j in send:
            e(f'ds_write_b128 v1, v[{ACCV + 4 * j}:{ACCV + 4 * j + 3}] offset:{RED + 1024 * j} // partial of block {j} for the partner')
        e('s_waitcnt lgkmcnt(0)')
        e('s_barrier // partials exchanged')
        for i, j in enumerate(keep):
            e(f'ds_read_b128 v[{BUF[0] + 4 * i}:{BUF[0] + 4 * i + 3}], v1 offset:{RED + 1024 * j} // partner partial of block {j}')
        e('s_waitcnt lgkmcnt(0)')
        for i, j in enumerate(keep):
            for k in range(4):
                e(f'v_add_f32 v{ACCV + 4 * j + k}, v{ACCV + 4 * j + k}, v{BUF[0] + 4 * i + k} // K half 0 + K half 1 (commutative)')
        finish(keep)
        if not hk:
            e('s_branch label_red_done')
    e('label_red_done:')
if STAMP:  # record (64 B) of each wave over its own output: dwords 0-7 at token 64tt row segment, 8-15 at token 64tt+1
    e('s_waitcnt vmcnt(0) // tstamp: stores acknowledged')
    e('s_memrealtime s[92:93]')
    e('s_getreg_b32 s94, hwreg(HW_REG_HW_ID)')
    e('s_getreg_b32 s95, hwreg(HW_REG_XCC_ID)')
    e('s_waitcnt lgkmcnt(0)')
    for i, r in enumerate(['s14', 's15', 's92', 's93', 's94', 's95', 's16', 's18', 's64', 's20', 's22']):
        e(f'v_mov_b32 v{BUF[0] + i}, {r}')
    e(f'v_mov_b32 v{BUF[0] + 11}, 0')
    e(f's_mul_i32 s94, s97, {TOK * MM * 2}')
    e(f's_mul_i32 s95, s96, {ROWS * 2}')
    e('s_add_u32 s94, s94, s95')
    e('s_lshl_b32 s95, s99, 5')
    e('s_add_u32 s94, s94, s95 // own 32-byte row segment of token 64tt')
    if NW > WR:  # other waves of the same rows: tokens 64tt + 2*(wi // WR)
        e(f's_lshr_b32 s95, s98, {WR.bit_length() - 1}')
        e(f's_mul_i32 s95, s95, {4 * MM}')
        e('s_add_u32 s94, s94, s95')
    e('s_add_u32 s92, s48, s94')
    e('s_addc_u32 s93, s49, 0')
    e(f'v_mov_b32 v{BUF[0] + 12}, s92')
    e(f'v_mov_b32 v{BUF[0] + 13}, s93')
    e(f's_add_u32 s92, s92, {2 * MM}')
    e('s_addc_u32 s93, s93, 0')
    e(f'v_mov_b32 v{BUF[0] + 14}, s92')
    e(f'v_mov_b32 v{BUF[0] + 15}, s93')
    e('s_mov_b64 exec, 1')
    e(f'global_store_dwordx4 v[{BUF[0] + 12}:{BUF[0] + 13}], v[{BUF[0]}:{BUF[0] + 3}], off')
    e(f'global_store_dwordx4 v[{BUF[0] + 12}:{BUF[0] + 13}], v[{BUF[0] + 4}:{BUF[0] + 7}], off offset:16')
    e(f'global_store_dwordx4 v[{BUF[0] + 14}:{BUF[0] + 15}], v[{BUF[0] + 8}:{BUF[0] + 11}], off')
    e('s_waitcnt vmcnt(0)')
e('s_endpgm')
e(f'{FB}:')
e('s_trap 2 // fast path not taken (no generic path for preshuffled weights)')
e(f'{FB}_Pre:')
e('s_trap 2')
e('/* ===== end m4096n128 fast path; stock preload code follows ===== */')

ent = next(i for i, l in enumerate(L) if l.startswith('label_Preload_Offset_Start:'))
L[ent + 1:ent + 1] = out
txt = '\n'.join(L)
lds = int(O['lds'] or LDS)
vg = int(O['vg'] or (256 if VACC else 256 + 4 * BW))
for pat, val in ((r'(\.amdhsa_group_segment_fixed_size )\d+', lds), (r'(\.group_segment_fixed_size:\s+)\d+', lds),
                 (r'(\.amdhsa_next_free_sgpr )\d+', 102), (r'(\.sgpr_count:\s+)\d+', 102), (r'(\.amdhsa_accum_offset )\d+', 256), (r'(\.amdhsa_next_free_vgpr )\d+', vg),
                 (r'(\.vgpr_count:\s+)\d+', vg)):
    txt, k = re.subn(pat, rf'\g<1>{val}', txt)
    assert k == 1, pat
if NW != 2:
    txt, k = re.subn(r'(\.max_flat_workgroup_size:\s+)\d+', rf'\g<1>{64 * NW}', txt)
    assert k == 1
open(dst, 'w').write(txt)
print(dst, 'waits', WAITS, 'issued', sum(c for _, c in issued))
