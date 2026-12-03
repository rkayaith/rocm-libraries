#!/usr/bin/env python3
"""midgap gen80.py: hand-written MXFP8 kernel for M=5120 N=128 K=2048 (hipBLASLt descriptor: M = weight rows, N = tokens;
PyTorch Y[N,M] = X[N,K] @ W[M,K].T), derived from round8/m1792n512 gen64.py (coverage copy): same K loop (preshuffled weights
straight to registers D tiles ahead, activations through an LDS-DMA ring of S stages, whole-split scale panels in LDS,
lds-read-prefetch, loads spread between the MFMAs), with

  * an 80-row weight tile (5 waves of 16 rows; 64 weight tiles x 2 token tiles of 64 = 128 output tiles), so that a 2-way
    K split (KS=2) gives exactly 256 workgroups (one per CU; FlyDSL's and gen64's 64x64 tile gives 160);
  * activation copies by waves 0-3 only (64 token rows; wave 4's copies are exec-masked);
  * weight-scale panels of the 3 32-row groups an 80-row tile touches, per-wave group and 16-row half chosen at run time
    (aligned reads + v_lshrrev, as gen64 SAI=1);
  * KS=2: data-flag split exchange (round8/m128c): split s reduces token half s; it stores the other half of its FP32
    partial encoded as bits + 1 (unsigned saturation) into a zero-invariant workspace slot (AddressWS), polls the peer's slot
    until every dword is non-zero (nt loads), decodes, adds (own + peer: commutative, both orders give the same bits), resets
    the slot to 0, and stores its own BF16 half. Both splits of a tile and both token tiles of a weight tile run on one XCD
    (map: XCD x = wg % 8, l = wg / 8: split = l % KS, token tile = l / KS % 2, weight tile = (M/80/8) x + l / (2 KS)).

usage: gen80.py HDR.s DST.s [KEY=VAL ...]  (HDR.s: l128-prod.s, kernel descriptor and kernel-argument layout)
Options: M N K, KS=1|2, S (stages), D (weight lookahead), WNT (nt weight loads), NTD (nt output stores), ORDER/INTER/LSTART
(gen64), BPAIR, NEG=1 (weight scales of the wrong K half), XLD (poll cache bits, default nt), XST (partial store bits).
"""
import re, sys

src, dst = sys.argv[1], sys.argv[2]
opt = dict(a.split('=', 1) for a in sys.argv[3:])
S = int(opt.get('S', 6)); D = int(opt.get('D', 3)); ORDER = opt.get('ORDER', 'BWL'); PRO = opt.get('PRO', 'WPB')
INTER = opt.get('INTER', 'LBW')
PRE = ''.join(c for c in ORDER if c not in INTER); LSTART = int(opt.get('LSTART', 0))
NTD = int(opt.get('NTD', 1)); WNT = int(opt.get('WNT', 1)); NEG = int(opt.get('NEG', 0)); EPO = int(opt.get('EPO', 1))
LRP = 1
M, N, K = int(opt.get('M', 5120)), int(opt.get('N', 128)), int(opt.get('K', 2048))
KS = int(opt.get('KS', 2)); KL = K // KS
MT, NTOK, NWV = 80, 64, 5
NT = KL // 256                       # K tiles of 256 per split
MTL, NTL = M // MT, N // NTOK
GRID = MTL * NTL * KS
G16 = 16 * K
STG = 16384
LA = S - 1 + LRP
assert KS in (1, 2) and K % (256 * KS) == 0 and MTL % 8 == 0 and NTL & (NTL - 1) == 0 and 2 <= S <= 8 and 1 <= D <= 6
NW = D + 1
NCHG = -(-KL // 1024); KLP = 1024 * NCHG   # 1 KB panel chunks per 32-row group, LDS pitch of a group
PA = S * STG; PB = PA + 3 * KLP            # weight-scale panel: 3 groups; token-scale panel: 2 groups
LDS = PB + 2 * KLP
assert LDS <= 163840, LDS
P = 2 * MT + 16                      # staged output row pitch (bytes)
LDD = 2 * M                          # output row pitch (bytes)
SRD3 = '0x20000'
XLD = (' ' + opt.get('XLD', 'nt').replace('_', ' ')) if opt.get('XLD', 'nt') else ''
XST = (' ' + opt.get('XST', '').replace('_', ' ')) if opt.get('XST', '') else ''

# ---------------------------------------------------------------- registers
vWO = 1                              # 16*lane
vB = [2, 3, 4, 5]                    # activation DMA lane offsets, copy k
vR = 6                               # LDS read bases v[6 + 4*hb + 2*kh + q] (5 waves: 2 per SIMD, <= 256 registers each)
vSA, vSB = 14, 15
SA = [16, 17]; SB = [[18, 19], [20, 21]]
ACC = 32                             # v[32:47]: acc block j at 32 + 4j
WB = [48 + 16 * b for b in range(NW)]
assert WB[-1] + 16 <= 128 and (((S - 1) * STG) // 65536) <= 1
RB = [0, 64]                         # a[0:63], a[64:127]: activation operands [j][kh][q][4]
sA, sB, sSA, sSB, sD = 28, 32, 36, 40, 44
sW, sM, sN, sT = 48, 49, 50, 51
sS, sTI = 52, 53                     # split, output tile id (2 m + n)
sMB = 56; sTmp = 60; sSh = 57
sEX = 70                             # s[70:71]: exec mask of the activation copies (waves 0-3)
sWS, sPL = 80, 84                    # s[80:83] own partial slot SRD, s[84:87] peer slot SRD


class Sim:
    def __init__(self):
        self.seq = []
    def issue(self, kind, t):
        self.seq.append((kind, t))
    def vmcnt(self, need):
        last = max((k for k, o in enumerate(self.seq) if need(*o)), default=-1)
        assert last >= 0
        return min(len(self.seq) - 1 - last, 63)


sim = Sim()
code = []
sink = None


def emit(*ls):
    if sink is not None:
        sink.append((None, None, list(ls)))
    else:
        code.extend(ls)


def vm(kind, t, line, pre=(), post=()):
    if sink is not None:
        sink.append((kind, t, list(pre) + [line] + list(post)))
    else:
        code.extend(pre); code.append(line); code.extend(post); sim.issue(kind, t)


def capture(fn, *args):
    global sink
    sink = []
    fn(*args)
    out, sink = sink, None
    return out


def put(items):
    for kind, t, ls in items:
        code.extend(ls)
        if kind is not None and kind != 'PRE':
            sim.issue(kind, t)


def w_loads(t):
    b = WB[t % NW]
    for h in range(4):
        vm('W', t, f'buffer_load_dwordx4 v[{b + 4 * h}:{b + 4 * h + 3}], v{vWO}, s[{sA}:{sA + 3}], 0 offen offset:{1024 * h}{" nt" if WNT else ""}   // W({t}) part {h}')
    emit(f's_add_u32 s{sA}, s{sA}, 4096', f's_addc_u32 s{sA + 1}, s{sA + 1}, 0')


def b_loads(t):
    st = (t % S) * STG
    for k in range(4):   # wave 4 issues the copies with exec = 0 (no data; keeps the per-wave VMEM count uniform)
        vm('B', t, f'buffer_load_dwordx4 v{vB[k]}, s[{sB}:{sB + 3}], 0 offen offset:0 lds   // B({t}) copy {k} -> stage {t % S}',
           pre=(f's_add_u32 m0, s{sMB}, {st + 1024 * k}', f's_mov_b64 exec, s[{sEX}:{sEX + 1}]'), post=('s_mov_b64 exec, -1',))
    emit(f's_add_u32 s{sB}, s{sB}, 256', f's_addc_u32 s{sB + 1}, s{sB + 1}, 0')


def reads(t):
    st = (t % S) * STG; p = t % 2
    hb = st // 65536; base = st - 65536 * hb
    for j in range(4):
        for kh in range(2):
            for q in range(2):
                r = RB[p] + 16 * j + 8 * kh + 4 * q
                emit(f'ds_read_b128 a[{r}:{r + 3}], v{vR + 4 * hb + 2 * kh + q} offset:{base + 4096 * j}   // B({t}) j{j} kh{kh} q{q}')
    if t >= 1:
        emit(f'v_lshrrev_b32 v{SA[1 - p]}, s{sSh}, v{SA[1 - p]}   // 16-row half to byte 0 (tile {t - 1})') if sink is None else \
            sink.append(('PRE', t, [f'v_lshrrev_b32 v{SA[1 - p]}, s{sSh}, v{SA[1 - p]}   // 16-row half to byte 0 (tile {t - 1})', 's_nop 2']))
    emit(f'ds_read_b32 v{SA[p]}, v{vSA} offset:{256 * t}   // SA({t})',
         f'ds_read_b32 v{SB[p][0]}, v{vSB} offset:{256 * t}   // SB({t}) group 0',
         f'ds_read_b32 v{SB[p][1]}, v{vSB} offset:{KLP + 256 * t}   // SB({t}) group 1')


def mfmas(t):
    p = t % 2; wb = WB[t % NW]
    for kh in range(2):
        for j in range(4):
            a = ACC + 4 * j
            c = '0' if (t == 0 and kh == 0) else f'v[{a}:{a + 3}]'
            ka = (1 - kh) if NEG else kh
            r = RB[p] + 16 * j + 8 * kh
            emit(f'v_mfma_scale_f32_16x16x128_f8f6f4 v[{a}:{a + 3}], v[{wb + 8 * kh}:{wb + 8 * kh + 7}], a[{r}:{r + 7}], {c}, '
                 f'v{SA[p]}, v{SB[p][j // 2]} op_sel:[0,{j % 2}] op_sel_hi:[{ka},{kh}] cbsz:0 blgp:0   // tile {t} kh{kh} j{j}')


# ---------------------------------------------------------------- prologue
emit('/* midgap gen80 hand-written kernel: ' + ' '.join(f'{k}={v}' for k, v in sorted(opt.items())) + ' */')
compat = ['s_load_dwordx2 s[2:3], s[0:1], 0', 's_load_dwordx8 s[4:11], s[0:1], 8', 's_load_dword s12, s[0:1], 40',
          's_waitcnt lgkmcnt(0)', 's_branch label_g80_entry']
emit(*compat)
emit(*(['s_nop 0'] * ((256 - (3 * 8 + 4 + 4)) // 4)))
emit('label_g80_preload:')     # offset 0x100: preloaded s[2:12] = kernarg dwords 0..10 (A = s[10:11])
emit('label_g80_entry:')
lks, lnt = KS.bit_length() - 1, NTL.bit_length() - 1
emit('s_load_dwordx8 s[16:23], s[0:1], 40              // MXSA, B, MXSB, strideA',
     's_load_dwordx2 s[24:25], s[0:1], 144             // D',
     's_load_dword s26, s[0:1], 128                    // alpha',
     *(['s_load_dwordx2 s[80:81], s[0:1], 136             // AddressWS'] if KS > 1 else []),
     'v_readfirstlane_b32 s48, v0', f's_lshr_b32 s{sW}, s48, 6               // wave w',
     # map: x = wg % 8, l = wg / 8; split = l % KS, n = l / KS % NTL, m = (MTL/8) x + l / (KS NTL)
     f's_and_b32 s{sTmp}, s13, 7', f's_lshr_b32 s{sTmp + 1}, s13, 3',
     f's_and_b32 s{sS}, s{sTmp + 1}, {KS - 1}', f's_lshr_b32 s{sTmp + 1}, s{sTmp + 1}, {lks}',
     f's_and_b32 s{sN}, s{sTmp + 1}, {NTL - 1}', f's_lshr_b32 s{sTmp + 1}, s{sTmp + 1}, {lnt}',
     f's_mul_i32 s{sTmp}, s{sTmp}, {MTL // 8}', f's_add_u32 s{sM}, s{sTmp}, s{sTmp + 1}               // weight tile m',
     f's_lshl_b32 s{sTI}, s{sM}, {lnt}', f's_add_u32 s{sTI}, s{sTI}, s{sN}                 // tile id',
     'v_and_b32 v22, 63, v0', f'v_lshlrev_b32 v{vWO}, 4, v22                 // 16*l',
     f's_mul_i32 s{sTmp}, s{sM}, {NWV}', f's_add_u32 s{sTmp}, s{sTmp}, s{sW}',
     f's_mul_i32 s{sTmp}, s{sTmp}, {G16}                // (5m + w) * 16K',
     f's_add_u32 s{sA}, s10, s{sTmp}', f's_addc_u32 s{sA + 1}, s11, 0',
     f's_mul_i32 s{sTmp}, s{sS}, {16 * KL}', f's_add_u32 s{sA}, s{sA}, s{sTmp}', f's_addc_u32 s{sA + 1}, s{sA + 1}, 0      // split K offset',
     f's_mov_b32 s{sA + 2}, 0xffffffff', f's_mov_b32 s{sA + 3}, {SRD3}',
     f's_cmp_lt_u32 s{sW}, 4', f's_cselect_b64 s[{sEX}:{sEX + 1}], -1, 0           // copies: waves 0-3')
if PRO.startswith('W'):
    for t in range(D):
        w_loads(t)                   # kernarg-preload-loads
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
# weight-scale panel: groups g0 .. g0+2, g0 = (5m) / 2; wave w: group (5m + w) / 2 - g0 (LDS pitch KLP), half (5m + w) % 2 (shift)
emit('v_lshlrev_b32 v27, 2, v22                     // 4*l',
     f's_mul_i32 s{sTmp}, s{sM}, {NWV}', f's_lshr_b32 s{sTmp + 2}, s{sTmp}, 1          // g0',
     f's_add_u32 s{sTmp}, s{sTmp}, s{sW}', f's_and_b32 s{sSh}, s{sTmp}, 1', f's_lshl_b32 s{sSh}, s{sSh}, 3   // 16-row half shift',
     f's_lshr_b32 s{sTmp}, s{sTmp}, 1', f's_sub_u32 s{sTmp}, s{sTmp}, s{sTmp + 2}', f's_mul_i32 s{sTmp}, s{sTmp}, {KLP}',
     f's_add_u32 s{sTmp}, s{sTmp}, {PA}', f'v_add_u32 v{vSA}, s{sTmp}, v27                // PA + gl*KLP + 4l',
     f'v_add_u32 v{vSB}, {PB}, v27')
emit('s_waitcnt lgkmcnt(0)')
if not PRO.startswith('W'):
    for t in range(D):
        w_loads(t)
emit(f's_mul_i32 s{sTmp}, s{sN}, {NTOK * K}', f's_add_u32 s{sB}, s18, s{sTmp}', f's_addc_u32 s{sB + 1}, s19, 0',
     f's_mul_i32 s{sTmp}, s{sS}, {KL}', f's_add_u32 s{sB}, s{sB}, s{sTmp}', f's_addc_u32 s{sB + 1}, s{sB + 1}, 0',
     f's_mov_b32 s{sB + 2}, 0xffffffff', f's_mov_b32 s{sB + 3}, {SRD3}')


def pro_p():
    # panel items i = 0 .. 5*NCHG-1 (group gi = i / NCHG: 0-2 weight groups g0 + gi, 3-4 token groups 2n + gi - 3; 1 KB chunk
    # c = i % NCHG); wave w loads items w, w + 5, ...: source base/offset and M0 selected per wave with SALU (no SCC clobber
    # between the compare and the selects)
    i_, gi, c_, b2n, gt, gw, gtk = (sTmp + 3, sTmp + 4, sTmp + 5, sTmp + 6, sTmp + 7, sTmp + 8, sTmp + 9)
    lA, lB, grp, lds, off, tq = 72, 73, 74, 75, 76, 77
    for r_ in range(-(-5 * NCHG // NWV)):
        emit(f's_add_u32 s{i_}, s{sW}, {NWV * r_}            // item i', f's_lshr_b32 s{gi}, s{i_}, {NCHG.bit_length() - 1}   // group gi',
             f's_and_b32 s{c_}, s{i_}, {NCHG - 1}', f's_lshl_b32 s{c_}, s{c_}, 10          // chunk byte offset',
             f's_lshl_b32 s{b2n}, s{sN}, 1', f's_sub_u32 s{gt}, s{gi}, 3', f's_add_u32 s{gw}, s{sTmp + 2}, s{gi}          // g0 + gi',
             f's_add_u32 s{gtk}, s{b2n}, s{gt}           // 2n + gi - 3',
             f's_mul_i32 s{lA}, s{gi}, {KLP}', f's_add_u32 s{lA}, s{lA}, {PA}', f's_mul_i32 s{lB}, s{gt}, {KLP}', f's_add_u32 s{lB}, s{lB}, {PB}',
             f's_mul_i32 s{tq}, s{sS}, {KL}',
             f's_cmp_lt_u32 s{gi}, 3', f's_cselect_b32 s{grp}, s{gw}, s{gtk}', f's_cselect_b32 s{lds}, s{lA}, s{lB}',
             f's_cselect_b64 s[{sSA}:{sSA + 1}], s[16:17], s[20:21]           // MXSA / MXSB base',
             f's_mul_i32 s{off}, s{grp}, {K}', f's_add_u32 s{off}, s{off}, s{tq}', f's_add_u32 s{off}, s{off}, s{c_}   // source offset',
             f's_add_u32 s{lds}, s{lds}, s{c_}          // LDS destination', f's_mov_b32 s{sSA + 2}, 0xffffffff', f's_mov_b32 s{sSA + 3}, {SRD3}',
             f's_cmp_lt_u32 s{i_}, {5 * NCHG}', f's_cselect_b64 exec, -1, 0              // items beyond the panels: no load')
        vm('P', -1, f'buffer_load_dwordx4 v{vWO}, s[{sSA}:{sSA + 3}], s{off} offen offset:0 lds   // panel item {NWV * r_} + w',
           pre=(f's_mov_b32 m0, s{lds}', 's_nop 0'), post=('s_mov_b64 exec, -1',))


def pro_b():
    for t in range(min(LA, NT)):
        b_loads(t)


for ch in PRO:
    if ch == 'P':
        pro_p()
    elif ch == 'B':
        pro_b()
emit(f's_waitcnt vmcnt({sim.vmcnt(lambda k, tt: k == "P" or (k == "B" and tt <= 0))})   // B(0), panels', 's_barrier')
reads(0)
nextb = LA

# ---------------------------------------------------------------- K loop (fully unrolled)
for t in range(NT):
    emit(f'/* K tile {t} */')
    if t + 1 < NT:
        emit(f's_waitcnt vmcnt({sim.vmcnt(lambda k, tt: k == "P" or (k == "B" and tt <= t + 1))}) lgkmcnt(0)   // B({t + 1}) landed, RB({t}) read', 's_barrier')
    else:
        emit('s_waitcnt lgkmcnt(0)')
    groups = {}
    for c in PRE + INTER:
        if c == 'B':
            groups['B'] = []
            BP = int(opt.get('BPAIR', 1))
            while (BP == 1 or t % BP == 0 or nextb <= t + 1) and nextb <= t + LA and nextb < NT:
                groups['B'] += capture(b_loads, nextb); nextb += 1
        if c == 'W':
            groups['W'] = capture(w_loads, t + D) if t + D < NT else []
        if c == 'L':
            groups['L'] = capture(reads, t + 1) if t + 1 < NT else []
    pre_items = [it for c in PRE for it in groups[c]]
    inter = [it for c in INTER for it in groups[c]]
    pre_items = [it for it in inter if it[0] == 'PRE'] + pre_items
    inter = [it for it in inter if it[0] != 'PRE']
    put(pre_items)
    if t == NT - 1:
        emit(f'v_lshrrev_b32 v{SA[t % 2]}, s{sSh}, v{SA[t % 2]}   // 16-row half to byte 0 (tile {t})', 's_nop 2')
    emit(f's_waitcnt vmcnt({sim.vmcnt(lambda k, tt: k == "W" and tt <= t)})   // W({t}) landed')
    mf = capture(mfmas, t)
    n = len(inter); slots = [[] for _ in mf]
    for k, it in enumerate(inter):
        slots[min(LSTART + k * (len(mf) - LSTART) // max(n, 1), len(mf) - 1)].append(it)
    for m, it in enumerate(mf):
        put([it])
        put(slots[m])

# ---------------------------------------------------------------- epilogue
STG_OUT = ((NT - 2) % S) * STG if NT >= 2 else (1 % S) * STG
TT = NTOK // KS                       # tokens stored by this workgroup
emit('s_nop 7', 's_nop 7')
# output SRD: D + (64n + TT*s) * LDD + 2*80m; staging write: token m16 (+16 j'), rows 16w + 4g; read: token row tid/10, chunk tid%10
emit(f's_mul_i32 s{sTmp}, s{sN}, {NTOK}', f's_mul_i32 s{sTmp + 1}, s{sS}, {TT}', f's_add_u32 s{sTmp}, s{sTmp}, s{sTmp + 1}',
     f's_mul_i32 s{sTmp}, s{sTmp}, {LDD}', f's_mul_i32 s{sTmp + 1}, s{sM}, {2 * MT}', f's_add_u32 s{sTmp}, s{sTmp}, s{sTmp + 1}',
     f's_add_u32 s{sD}, s24, s{sTmp}', f's_addc_u32 s{sD + 1}, s25, 0', f's_mov_b32 s{sD + 2}, 0xffffffff', f's_mov_b32 s{sD + 3}, {SRD3}',
     f's_mov_b32 s{sTmp + 2}, {32 * LDD}',
     f'v_mul_u32_u24 v28, {P}, v24', 'v_lshl_add_u32 v28, v23, 3, v28', f's_lshl_b32 s{sTmp}, s{sW}, 5',
     f'v_add_u32 v28, s{sTmp}, v28', f'v_add_u32 v28, {STG_OUT}, v28          // staging write: token m16, rows 16w + 4g',
     'v_mul_u32_u24 v29, 6554, v0', 'v_lshrrev_b32 v29, 16, v29                  // row tid / 10', 'v_mul_u32_u24 v30, 10, v29', 'v_sub_u32 v30, v0, v30   // chunk tid % 10',
     f'v_mul_u32_u24 v31, {P}, v29', 'v_lshl_add_u32 v31, v30, 4, v31',
     f'v_add_u32 v31, {STG_OUT}, v31                // staging read', f'v_mul_u32_u24 v29, {LDD}, v29', 'v_lshl_add_u32 v29, v30, 4, v29       // D offset')
CV = 48                               # epilogue BF16 pairs / store data (weight buffers are dead)


def finish(own):
    # alpha, + bias 0, BF16 of the blocks in own (token blocks j), LDS staging, whole-line stores of TT token rows
    out = []
    for j in own:
        a = ACC + 4 * j
        out += [f'v_pk_mul_f32 v[{a}:{a + 1}], s[26:27], v[{a}:{a + 1}] op_sel_hi:[0,1,1]',
                f'v_pk_mul_f32 v[{a + 2}:{a + 3}], s[26:27], v[{a + 2}:{a + 3}] op_sel_hi:[0,1,1]',
                f'v_pk_add_f32 v[{a}:{a + 1}], v[{a}:{a + 1}], 0', f'v_pk_add_f32 v[{a + 2}:{a + 3}], v[{a + 2}:{a + 3}], 0',
                f'v_cvt_pk_bf16_f32 v{CV + 2 * j}, v{a}, v{a + 1}', f'v_cvt_pk_bf16_f32 v{CV + 2 * j + 1}, v{a + 2}, v{a + 3}']
    for j in own:
        out.append(f'ds_write_b64 v28, v[{CV + 2 * j}:{CV + 2 * j + 1}] offset:{16 * (j - own[0]) * P}')
    nt = ' nt' if NTD else ''
    out += ['s_waitcnt lgkmcnt(0)', 's_barrier']
    for ps in range(TT // 32):
        out += [f'ds_read_b128 v[{CV + 8 + 4 * ps}:{CV + 11 + 4 * ps}], v31 offset:{32 * ps * P}']
    for ps in range(TT // 32):
        out += [f's_waitcnt lgkmcnt({TT // 32 - 1 - ps})',
                f'buffer_store_dwordx4 v[{CV + 8 + 4 * ps}:{CV + 11 + 4 * ps}], v29, s[{sD}:{sD + 3}], {"0" if ps == 0 else f"s{sTmp + 2}"} offen offset:0{nt}']
    out += ['s_endpgm']
    return out


if KS == 1:
    emit(*finish(range(4)))
else:
    # partial slots: WS + ((tileid * 2 + writer) * 5 + w) * 2 KB; block b of the other half at 1 KB b, lane 16 l
    WAVEB = 2048; SLOT = NWV * WAVEB
    emit('s_waitcnt lgkmcnt(0)', f's_lshl_b32 s{sTmp}, s{sTI}, 1', f's_add_u32 s{sTmp + 1}, s{sTmp}, s{sS}',
         f's_mul_i32 s{sTmp + 1}, s{sTmp + 1}, {SLOT}', f's_mul_i32 s{sTmp + 3}, s{sW}, {WAVEB}', f's_add_u32 s{sTmp + 1}, s{sTmp + 1}, s{sTmp + 3}',
         f's_sub_u32 s{sTmp + 4}, 1, s{sS}', f's_add_u32 s{sTmp + 4}, s{sTmp}, s{sTmp + 4}', f's_mul_i32 s{sTmp + 4}, s{sTmp + 4}, {SLOT}',
         f's_add_u32 s{sTmp + 4}, s{sTmp + 4}, s{sTmp + 3}',
         f's_add_u32 s{sPL}, s80, s{sTmp + 4}', f's_addc_u32 s{sPL + 1}, s81, 0', f's_mov_b32 s{sPL + 2}, {WAVEB}', f's_mov_b32 s{sPL + 3}, {SRD3}',
         f's_add_u32 s{sWS}, s80, s{sTmp + 1}', f's_addc_u32 s{sWS + 1}, s81, 0', f's_mov_b32 s{sWS + 2}, {WAVEB}', f's_mov_b32 s{sWS + 3}, {SRD3}',
         'v_mov_b32 v100, 0', 'v_mov_b32 v101, 0', 'v_mov_b32 v102, 0', 'v_mov_b32 v103, 0')

    def path(sp):
        own = [2 * sp, 2 * sp + 1]; oth = [2 * (1 - sp), 2 * (1 - sp) + 1]
        if 'noex' in opt.get('DBG', ''):   # diagnostic (wrong output): no exchange, each split stores its own half of its partial
            return finish(own)
        out = [f'/* split {sp}: partial of token blocks {oth} stored, blocks {own} reduced */']
        for n_, j in enumerate(oth):
            a = ACC + 4 * j; r = 104 + 4 * n_
            out += [f'v_add_u32_e64 v{r + q}, v{a + q}, 1 clamp' for q in range(4)]
            out.append(f'buffer_store_dwordx4 v[{r}:{r + 3}], v{vWO}, s[{sWS}:{sWS + 3}], 0 offen offset:{1024 * n_}{XST}   // partial block {j}')
        lab = f'label_x{sp}'
        out += [f's_mov_b32 s{sTmp + 5}, 400000', f'{lab}:']
        for n_ in range(2):
            out.append(f'buffer_load_dwordx4 v[{112 + 4 * n_}:{115 + 4 * n_}], v{vWO}, s[{sPL}:{sPL + 3}], 0 offen offset:{1024 * n_}{XLD}   // poll block {n_}')
        out += ['s_waitcnt vmcnt(0)', 'v_min_u32 v120, v112, v113'] + [f'v_min_u32 v120, v120, v{r}' for r in range(114, 120)]
        out += ['v_cmp_eq_u32 vcc, 0, v120                   // a dword not written yet?', f's_sub_u32 s{sTmp + 5}, s{sTmp + 5}, 1',
                f's_cbranch_scc1 {lab}_go', f's_cbranch_vccnz {lab}', f'{lab}_go:']
        for n_, j in enumerate(own):
            a = ACC + 4 * j; r = 112 + 4 * n_
            out += [f'v_add_u32 v{r + q}, -1, v{r + q}' for q in range(4)]
            out += [f'v_pk_add_f32 v[{a}:{a + 1}], v[{a}:{a + 1}], v[{r}:{r + 1}]', f'v_pk_add_f32 v[{a + 2}:{a + 3}], v[{a + 2}:{a + 3}], v[{r + 2}:{r + 3}]']
            out.append(f'buffer_store_dwordx4 v[100:103], v{vWO}, s[{sPL}:{sPL + 3}], 0 offen offset:{1024 * n_}   // reset block {n_}')
        return out + finish(own)
    emit('s_cmp_eq_u32 s52, 0', 's_cbranch_scc0 label_split1', *path(0), 'label_split1:', *path(1))

# ---------------------------------------------------------------- assemble the file
L = open(src).read().split('\n')
md_end = L.index('.end_amdgpu_metadata')
head = L[:md_end + 2]
assert head[-1].endswith(':') and head[-1].startswith('Cijk_'), head[-1]
oldname = head[-1][:-1]
h = '\n'.join(head).replace(oldname, 'midgap_mxfp8_t80x64x256')
h = re.sub(r'\.amdhsa_group_segment_fixed_size \d+', f'.amdhsa_group_segment_fixed_size {LDS}', h)
h = re.sub(r'\.group_segment_fixed_size: +\d+', f'.group_segment_fixed_size:   {LDS}', h)
h = re.sub(r'\.amdhsa_next_free_vgpr \d+', '.amdhsa_next_free_vgpr 256', h)
h = re.sub(r'\.amdhsa_accum_offset \d+', '.amdhsa_accum_offset 128', h)
h = re.sub(r'\.vgpr_count: +\d+', '.vgpr_count:                 256', h)
h = re.sub(r'\.amdhsa_next_free_sgpr \d+', '.amdhsa_next_free_sgpr 100', h)
h = re.sub(r'\.max_flat_workgroup_size: +\d+', '.max_flat_workgroup_size: 320', h)
open(dst, 'w').write(h + '\n' + '\n'.join(code) + '\n')
nm = sum(1 for x in code if x.startswith('v_mfma'))
print(dst, dict(S=S, D=D, KS=KS, GRID=GRID, LDS=LDS), 'mfma', nm, 'vmem', len(sim.seq), 'lines', len(code))
