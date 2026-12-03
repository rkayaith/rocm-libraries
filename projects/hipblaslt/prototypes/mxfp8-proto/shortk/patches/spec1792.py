"""spec1792.py IN.s OUT.s [options] (round8/m1792n128: spec128.py with M a parameter, --m; tile counts, grid, guards derived from M)
spec128.py: launch-specialized fast path for the 4-wave MT64x64x256 4-way split-K kernel
(M=1152 N=128 K=5120: hipBLASLt A = preshuffled weights [M, K], B = activations [N, K]; 36 tiles x 4 splits).

Inserted at the kernarg-preload entry ahead of the round-7 chain final (c128-x / c128-xp), which stays as the fallback.
Closed-form setup: wg' = (wg % 8) * 20 + wg / 8 (grid 160, a tile's 4 splits on one XCD, wg' >= 144 exits),
tile = wg' / 4, split = wg' % 4, weight tile = tile / 2, token tile = tile % 2. Buffer descriptors and per-lane
offsets computed directly, a straight-line 5-K-tile body (LDS ring) with exact vmcnt waits, and the split-K epilogue
(partial store, per-wave arrival atomic, last-arrival reload, lean BF16 store) entered directly after the last MFMA.

Guards: preloaded: gemm info == 1, M == 1152, N == 128, batch == 1, K == 5120, numWG == 144. After the kernarg wait:
ItersPerTile 20, SKItersPerWG 5, skGrid 144, skTiles 36, uniform summation order off, alpha != 0, beta == 0,
flags != 0, strides A/B/MXSA/MXSB == K, no scale-alpha vector, no bias, activation none. A failed late guard drains
and takes the generic path (s0-s13 and v0 are never written before the late guards pass).

Options:
  --seq S       fill order, e.g. 'A0|B0,S0,A1,B1,S1' ('|' = kernarg wait; A = weights, B = activations,
                S = per-tile scales, P = whole-split scale panels); default as the chain (A0 before the wait)
  --ring R      LDS ring stages (3); --ahead D: K tiles in flight (2); tile t+D is issued at tile t's barrier
  --plain       plain partial stores, device-scope (sc0) arrival atomic, plain counter reset (needs same-XCD splits)
  --pksum       last arrival sums each partial as it lands with packed adds (FlyDSL's staged vmcnt + v_pk_add_f32)
  --spre        whole-split scale panels loaded once into LDS (scale-preload) instead of per K tile
  --trap        s_trap if the generic fallback is taken (validation build)
  --neg         load the activations of the other token tile (negative control, must fail)
"""
import argparse
import re

p = argparse.ArgumentParser()
p.add_argument('inp'); p.add_argument('out')
p.add_argument('--seq', default='')
p.add_argument('--ring', type=int, default=3)
p.add_argument('--ahead', type=int, default=2)
p.add_argument('--plain', action='store_true')
p.add_argument('--pksum', action='store_true')
p.add_argument('--spre', action='store_true')
p.add_argument('--trap', action='store_true')
p.add_argument('--neg', action='store_true')
p.add_argument('--obits', default='nt', help='cache bits of the final BF16 stores')
p.add_argument('--pbits', default=None, help='cache bits of the partial stores (default: plain with --plain, else sc0 sc1)')
p.add_argument('--rbits', default='sc0 sc1', help='cache bits of the partial reloads')
p.add_argument('--dx', default='', help='diagnostics (wrong results): mfmalast | noepi | nob | noa | nomfma')
p.add_argument('--poll', default='sc1', help='cache bits of the reducer poll load')
p.add_argument('--poll-sleep', type=int, default=0)
p.add_argument('--reducer', action='store_true', help='designated reducer: the last split polls the counter, keeps its partial in registers; others store, signal without return and exit')
p.add_argument('--wgarr', action='store_true', help="FlyDSL's workgroup arrival: barrier, one atomic per workgroup, LDS flag")
p.add_argument('--stage', action='store_true', help="FlyDSL's LDS-staged output: whole 128-byte lines (needs --wgarr)")
p.add_argument('--refill-ba', action='store_true', help='refill activations before weights')
p.add_argument('--ilv', action='store_true', help='last K tile: partial stores interleaved with its MFMAs')
p.add_argument('--pairmap', action='store_true', help='grid 192: both token tiles of a weight block on one XCD (2-3 weight blocks per XCD)')
p.add_argument('--wide', action='store_true', help='16-byte output stores: lanes l and l^16 swap halves (64 B per column per wave)')
p.add_argument('--splits', type=int, default=4, help='K splits per tile (4: grid 160; 5: grid 200)')
p.add_argument('--ownreg', action='store_true', help='last arrival keeps its own partial in registers (reloads the other splits only)')
p.add_argument('--sreg', action='store_true', help='scales straight to registers (Q tiles in --seq), 32 KB stages')
p.add_argument('--rfirst', action='store_true', help='LDS reads of tile t before issuing the refill (FlyDSL order)')
p.add_argument('--diag', default='', help='direct|const: debug stores (wrong results)')
p.add_argument('--dred', action='store_true', help='distributed split reduction (m128c): split j of a tile reduces accumulator group j '
               'of every wave after a 4-WG arrival barrier (per-wave counters, atomic_inc wrap 0..7: arrivals 0-3, departures 4-7)')
p.add_argument('--dpoll', default='atomic', help="dred poll: 'atomic' (returning atomic_add 0) or load cache bits, e.g. 'sc1'")
p.add_argument('--dpoll-sleep', type=int, default=0)
p.add_argument('--dpoll-max', type=int, default=200000, help='dred: give up polling after this many polls (wrong results instead of a hang)')
p.add_argument('--dwide', action='store_true', help='dred: 16-byte output stores (lanes of even groups take the odd partner half)')
p.add_argument('--fpoll', action='store_true', help='with --dred: no counters; partials (bitwise NOT, never 0) go to the zero-invariant '
               'StreamK flags buffer (+64 KB), readers poll the data itself until non-zero and reset it to 0 after reading')
p.add_argument('--noreset', action='store_true', help='fpoll: do not reset the read slots (negative control: must fail)')
p.add_argument('--zbits', default='', help='fpoll: cache bits of the slot reset stores')
p.add_argument('--enc', default='not', help="fpoll encoding: 'not' (NOT(partial); 0xFFFFFFFF encodes to 0) or 'max1' (max(NOT, 1): no zero codeword)")
p.add_argument('--naninj', action='store_true', help='fpoll validation build: split 1 stores partial bits 0xFFFFFFFF for lane 5, dword 0 of each stored group')
p.add_argument('--hwid', action='store_true', help='diagnostic: wave 0 of every WG records XCC id, HW id, s_memrealtime at loop start and at exit into flags + 6 MB')
p.add_argument('--pipe', action='store_true', help='fpoll: two poll batches in flight')
p.add_argument('--psleep', type=int, default=0, help='fpoll --pipe: s_sleep between the first two batches')
p.add_argument('--outfirst', action='store_true', help='fpoll: output store before the slot resets')
p.add_argument('--edoff', action='store_true', help='D offsets computed in the prologue')
p.add_argument('--fdx', default='', help='fpoll diagnostics (wrong results): storeonly | nowait')
p.add_argument('--bfp', action='store_true', help='fpoll: BF16 partials (different numerics; experiment)')
p.add_argument('--filv', action='store_true', help='fpoll: groups 0, 2, 1 stored during the last K tile MFMAs')
p.add_argument('--ealpha', action='store_true', help="fpoll: alpha' computed in the prologue (needs --edoff)")
p.add_argument('--abits', default='nt', help='cache bits of the weight (A) loads')
p.add_argument('--bbits', default='', help='cache bits of the activation (B) loads')
p.add_argument('--pf', action='store_true', help='linear map + 4 L2-prefetch workgroups per XCD (grid 8 * (TPX * S + 4)): weights of K tiles 4, 3, 2 of the XCD blocks')
p.add_argument('--pfb', action='store_true', help='with --pf: also the activations of K tiles 4, 3, 2')
p.add_argument('--pfbits', default='nt', help='cache bits of the prefetch loads')
p.add_argument('--pft', default='4,3,2', help='K tiles prefetched, in order')
p.add_argument('--touch', type=int, default=-1, help='data-flag exchange: load (sc0, discarded) the S slots of the reduced group at K tile T (NT: after the loop) so the first poll hits L2')
p.add_argument('--tbits', default='sc0', help='cache bits of the touch loads')
p.add_argument('--m', type=int, default=1152, help='M (weight rows), multiple of 64')
p.add_argument('--fbase', type=lambda x: int(x, 0), default=0x10000, help='fpoll: slot base offset in the flags buffer')
a = p.parse_args()
assert not a.bfp or a.enc == 'add1'
PB = '' if a.plain else ' sc0 sc1'
PS = PB if a.pbits is None else (' ' + a.pbits if a.pbits else '')

K, M, N = 5120, a.m, 128
assert M % 64 == 0
MB = M // 64                # 64-row weight blocks
TILES = 2 * MB              # 64x64 output tiles (2 token tiles)
NWG = 4 * TILES             # production StreamK launch: numWG = skGrid = 4 splits per tile
TPX = -(-TILES // 8)        # tiles per XCD (linear map)
BPX = -(-MB // 8)           # weight blocks per XCD (pairmap)
S = a.splits; assert 20 % S == 0
NT = 20 // S                # K tiles per split
CW = NT * 16                # scale panel: 16-byte chunks per row (and per wave)
RW = NT * 256               # scale panel row bytes
STAGE = 32768 if a.sreg else 33792   # ring stage pitch: A [0,16K), B [16K,32K), MXSA 32768 (512 B), MXSB 33280 (512 B)
RING, AHEAD = a.ring, a.ahead
assert 1 <= AHEAD <= RING - 1 and RING <= (5 if a.sreg else 4)
PANEL = RING * STAGE        # scale panels (spre): MXSA [PANEL, +2560), MXSB [PANEL+2560, +2560)
FLAG = PANEL + (5120 if a.spre else 0)
LDS = max(FLAG + 16, 101376)
assert LDS <= 160 * 1024
L = []
MUTE = [False]


def e(x):
    if not MUTE[0]:
        L.append(x)


issued = []


def encode(q, j_inject):
    # stored word: NOT(partial); --enc max1: max(NOT(partial), 1), so no partial encodes to 0 (0xFFFFFFFF and 0xFFFFFFFE,
    # both NaN, share the codeword 1 and decode to 0xFFFFFFFE)
    if a.naninj and j_inject:
        e('v_and_b32 v52, 63, v0'); e('v_cmp_eq_u32 vcc, 5, v52 // NaN injection: lane 5')
        e(f'v_cndmask_b32_e64 v{20 + 4 * q}, v{20 + 4 * q}, -1, vcc // partial bits 0xFFFFFFFF')
    for i in range(4):
        if a.enc == 'add1':
            e(f'v_add_u32_e64 v{84 + 4 * q + i}, v{20 + 4 * q + i}, 1 clamp // partial + 1, saturating: never 0')
            continue
        e(f'v_not_b32 v{84 + 4 * q + i}, v{20 + 4 * q + i}')
        if a.enc == 'max1':
            e(f'v_max_u32 v{84 + 4 * q + i}, 1, v{84 + 4 * q + i}')


def store_group(q, inj):
    if a.bfp:
        # BF16 partials (different numerics): 2 dwords per lane, add1-encoded per dword, 512 B per group per wave
        if a.naninj and inj:
            e('v_and_b32 v52, 63, v0'); e('v_cmp_eq_u32 vcc, 5, v52')
            e(f'v_cndmask_b32_e64 v{20 + 4 * q}, v{20 + 4 * q}, -1, vcc')
        e(f'v_cvt_pk_bf16_f32 v{84 + 2 * q}, v{20 + 4 * q}, v{21 + 4 * q}'); e(f'v_cvt_pk_bf16_f32 v{85 + 2 * q}, v{22 + 4 * q}, v{23 + 4 * q}')
        e(f'v_add_u32_e64 v{84 + 2 * q}, v{84 + 2 * q}, 1 clamp'); e(f'v_add_u32_e64 v{85 + 2 * q}, v{85 + 2 * q}, 1 clamp')
        e(f'buffer_store_dwordx2 v[{84 + 2 * q}:{85 + 2 * q}], v131, s[92:95], 0 offen offset:{512 * q}{PS} // encoded BF16 partial')
        return
    encode(q, inj)
    e(f'buffer_store_dwordx4 v[{84 + 4 * q}:{87 + 4 * q}], v132, s[92:95], 0 offen offset:{1024 * q}{PS} // encoded partial')


def doff():
    # D lane offsets (lean store): coord0 = wt*64 + (w&1)*32 + (lane/16)*4, coord1 = nt*64 + (w>>1)*32 + lane%16
    e('v_lshrrev_b32 v123, 6, v0'); e('v_and_b32 v121, 1, v123'); e('v_lshlrev_b32 v121, 5, v121')
    e('v_lshrrev_b32 v122, 4, v95'); e('v_lshl_add_u32 v121, v122, 2, v121'); e('s_lshl_b32 s21, s19, 6'); e('v_add_u32 v121, s21, v121 // coord0')
    e('v_lshrrev_b32 v122, 1, v123'); e('v_lshlrev_b32 v122, 5, v122'); e('v_and_b32 v120, 15, v0'); e('v_add_u32 v122, v122, v120')
    e('s_lshl_b32 s21, s20, 6'); e('v_add_u32 v122, s21, v122 // coord1')
    e('v_mul_lo_u32 v122, v122, s52'); e('v_add_lshl_u32 v133, v122, v121, 1 // D byte offset')
    e('s_lshl_b32 s98, s52, 5 // 16 columns of D in bytes')
    e('s_mov_b64 s[64:65], s[48:49] // SrdD'); e('s_mov_b32 s66, 0xfffff000'); e('s_mov_b32 s67, 0x20000')


def stage_of(t):
    return (t % RING) * STAGE


def aload(t):
    if a.dx == 'noa':
        return
    st = stage_of(t)
    e(f'/* A{t} (weights) -> stage {t % RING} */')
    for m, off in ((0, 0), (0, 1024), (6144, 2048), (6144, 3072)):
        if a.dx == 'areg':   # diagnostic: same loads into VGPRs v[140 + 16 * (t % 5) ...] (LDS not written: wrong results)
            e(f'buffer_load_dwordx4 v[{140 + 16 * (t % 5) + off // 256}:{143 + 16 * (t % 5) + off // 256}], v1, s[80:83], s56 offen offset:{off} {a.abits}')
            issued.append(f'A{t}'); continue
        e(f's_add_u32 m0, s58, {st + m}')
        e(f'buffer_load_dwordx4 v1, s[80:83], s56 offen offset:{off}{(" " + a.abits) if a.abits else ""} lds')
        issued.append(f'A{t}')
    e('s_add_u32 s80, s80, 4096'); e('s_addc_u32 s81, s81, 0')


def bload(t):
    if a.dx == 'nob':
        return
    st = stage_of(t)
    e(f'/* B{t} (activations) -> stage {t % RING} */')
    for m, so, off in ((0, 0, 0), (8064, 0, 128), (2048, 's57', 0), (10112, 's57', 128)):
        if a.dx == 'breg':   # diagnostic: same loads into VGPRs (LDS not written: wrong results)
            e(f'buffer_load_dwordx4 v[{140 + 16 * (t % 5) + 4 * len([x for x in issued if x == f"B{t}"])}:{143 + 16 * (t % 5) + 4 * len([x for x in issued if x == f"B{t}"])}], v6, s[84:87], {so} offen offset:{off} {a.bbits}')
            issued.append(f'B{t}'); continue
        e(f's_add_u32 m0, s59, {st + m}')
        e(f'buffer_load_dwordx4 v6, s[84:87], {so} offen offset:{off}{(" " + a.bbits) if a.bbits else ""} lds')
        issued.append(f'B{t}')
    e('s_add_u32 s84, s84, 256'); e('s_addc_u32 s85, s85, 0')


def sload(t):
    # per-tile scales: 1 KB = 64 x 16 B; wave w lanes 0-15 load row (w & 1) of MXSA (w < 2) or MXSB (w >= 2)
    st = stage_of(t)
    e(f'/* S{t} (scales, 16 lanes per wave) -> stage {t % RING} */')
    e('s_mov_b64 exec, 0xffff')
    e(f's_add_u32 m0, s96, {st + 32768}')
    e('buffer_load_dwordx4 v11, s[88:91], 0 offen offset:0 lds')
    e('s_mov_b64 exec, -1')
    issued.append(f'S{t}')
    e('s_add_u32 s88, s88, 256'); e('s_addc_u32 s89, s89, 0')


def pload():
    # whole-split panels: per operand 2 rows x 1280 B (5 K tiles); 320 chunks of 16 B, wave w: chunks w*80 + [0, 80)
    e('/* P: whole-split scale panels (scale-preload) */')
    e(f's_add_u32 m0, s96, {PANEL}')
    e('buffer_load_dwordx4 v11, s[88:91], 0 offen offset:0 lds')
    issued.append('P')
    if CW > 64:
        e(f's_mov_b64 exec, {hex((1 << (CW - 64)) - 1)}')
        e(f's_add_u32 m0, s96, {PANEL + 1024}')
        e('buffer_load_dwordx4 v13, s[88:91], 0 offen offset:0 lds')
        e('s_mov_b64 exec, -1')
        issued.append('P')


def qload(t):
    # scales straight to registers: lane's MXSA dword (row w&1) and MXSB dword (row w>>1) of K tile t
    e(f'buffer_load_dword v{136 + 2 * t}, v135, s[88:91], 0 offen offset:{t * 256} // Q{t} MXSA')
    e(f'buffer_load_dword v{137 + 2 * t}, v135, s[68:71], 0 offen offset:{t * 256} // Q{t} MXSB')
    issued.extend([f'Q{t}', f'Q{t}'])


def vmwait(tags, note):
    if not any(x in tags for x in issued):
        e(f's_waitcnt vmcnt(63) // {note} (diagnostic: nothing issued)'); return
    last = max(i for i, x in enumerate(issued) if x in tags)
    n = min(63, len(issued) - 1 - last)
    e(f's_waitcnt vmcnt({n}) // {note}')


def touch():
    # beyond FlyDSL: bring the slot lines of the reduced group (split j = s18) into L2 before the first poll
    e('s_lshl_b32 s16, s18, 10 // j * 1024'); e('v_add_u32 v152, s16, v132')
    for k in range(S):
        if k:
            e(f'v_add_u32 v{152 + k}, {k * 0x4000}, v152')
        e(f'buffer_load_dwordx4 v[{140 + 4 * k}:{143 + 4 * k}], v{152 + k}, s[76:79], 0 offen offset:0{(" " + a.tbits) if a.tbits else ""} // touch slot of split {k}')
        issued.append('T')


def do(x):
    if x == 'P':
        pload()
    else:
        {'A': aload, 'B': bload, 'S': sload, 'Q': qload}[x[0]](int(x[1:]))


# ---------------- entry: kernargs, early guards (preloaded), tile map ----------------
e('/* ===== m128c specialized fast path (spec128.py) ===== */')
e('s_load_dword s23, s[0:1], 44 // MXSA hi')
e('s_load_dwordx16 s[24:39], s[0:1], 48 // B, MXSB, strides, flags, ItersPerTile, magic')
e('s_load_dwordx16 s[40:55], s[0:1], 112 // magic shift .. strideC')
e('s_load_dwordx8 s[64:71], s[0:1], 176 // scaleA, scaleB, scale-alpha vector, bias')
e('s_load_dword s73, s[0:1], 224 // activation type')
e('v_readfirstlane_b32 s99, v0')
e('s_lshr_b32 s99, s99, 6 // wave id')
for cond in ('s_cmp_eq_u32 s2, 1 // gemm info: arg type 0, one GEMM', f's_cmpk_eq_u32 s6, {M} // M',
             f's_cmpk_eq_u32 s7, {N} // N', 's_cmp_eq_u32 s8, 1 // batch', f's_cmpk_eq_u32 s9, {K} // K',
             f's_cmpk_eq_u32 s5, {NWG} // numWG'):
    e(cond); e('s_cbranch_scc0 label_SP_Generic')
if a.pairmap:
    e(f's_lshr_b32 s21, s13, 3 // q = wg / 8 (0..{2 * BPX * S - 1})')
    if S == 4:
        e('s_lshr_b32 s22, s21, 2 // local tile (0..5)')
        e('s_and_b32 s18, s21, 3 // split')
    else:
        e('s_mul_i32 s22, s21, 0xcccd'); e(f's_lshr_b32 s22, s22, 18 // local tile = q / {S}'); assert S == 5
        e(f's_mul_i32 s18, s22, {S}'); e('s_sub_u32 s18, s21, s18 // split')
    e('s_lshr_b32 s17, s22, 1'); e('s_lshl_b32 s17, s17, 3'); e('s_and_b32 s16, s13, 7'); e('s_add_u32 s17, s17, s16 // weight block = XCD + 8 * (local tile / 2)')
    e(f's_cmpk_ge_u32 s17, {MB}')
    e('s_cbranch_scc1 label_SP_Idle // padding workgroup')
    e('s_and_b32 s22, s22, 1'); e('s_lshl_b32 s17, s17, 1'); e('s_add_u32 s17, s17, s22 // tile = 2 * weight block + token tile')
    e(f's_mul_i32 s16, s17, {S}'); e(f"s_add_u32 s16, s16, s18 // slot wg' = tile * {S} + split")
else:
    if a.pf:
        e('s_lshr_b32 s17, s13, 3 // q = wg / 8'); e(f's_cmpk_ge_u32 s17, {TPX * S}'); e('s_cbranch_scc1 label_SP_Pf // L2-prefetch workgroup')
    e('s_and_b32 s16, s13, 7')
    e(f's_mul_i32 s16, s16, {TPX * S}')
    e('s_lshr_b32 s17, s13, 3')
    e(f"s_add_u32 s16, s16, s17 // wg' = (wg % 8) * {TPX * S} + wg / 8: a tile's splits on one XCD")
    e(f's_cmpk_ge_u32 s16, {TILES * S}')
    e('s_cbranch_scc1 label_SP_Idle // padding workgroup')
    if S == 4:
        e('s_lshr_b32 s17, s16, 2 // tile')
        e('s_and_b32 s18, s16, 3 // split')
    else:
        e('s_mul_i32 s17, s16, 0xcccd'); e(f"s_lshr_b32 s17, s17, 18 // tile = wg' / {S} (exact for wg' < 2^14)")
        e(f's_mul_i32 s18, s17, {S}'); e('s_sub_u32 s18, s16, s18 // split')
e('s_lshr_b32 s19, s17, 1 // weight tile (64 rows of M)')
e('s_and_b32 s20, s17, 1 // token tile (64 columns of N)')
# A SRD: A + wt*64*K + split*5*4096 (preshuffled: 16-row groups, 4 KB per K tile)
if a.dx == 'samewx':
    e('s_and_b32 s21, s13, 7'); e(f's_mul_i32 s21, s21, {64 * K} // diagnostic samewx: every tile of XCD x reads weight block x')
else:
    e(f's_mul_i32 s21, s19, {64 * K}' if a.dx != 'samew' else 's_mov_b32 s21, 0 // diagnostic samew: every tile reads weight block 0')
e(f's_mul_i32 s22, s18, {NT * 4096}')
e('s_add_u32 s21, s21, s22')
e('s_add_u32 s80, s10, s21'); e('s_addc_u32 s81, s11, 0')
e(f's_mov_b32 s82, {63 * K + 256}'); e('s_mov_b32 s83, 0x20000')
e(f's_mul_i32 s56, s99, {16 * K} // A soffset: wave w loads 16-row group w')
e('s_lshl_b32 s58, s99, 11 // A LDS write base w*2048')
e('v_and_b32 v95, 63, v0 // lane')
e('v_lshlrev_b32 v1, 4, v95 // A GR: lane*16')
seq = a.seq or ('A0|P,B0,A1,B1' if a.spre else 'A0|B0,S0,A1,B1,S1')
pre, post = seq.split('|')
pre = [x for x in pre.split(',') if x]; post = [x for x in post.split(',') if x]
assert all(x[0] == 'A' for x in pre)
for x in pre:
    do(x)
# B LDS write base (w&1)*1024 + (w>>1)*4096 + 16384; B GR offset v6 (stock swizzle, stride K)
e('s_and_b32 s59, s99, 1'); e('s_lshl_b32 s59, s59, 10'); e('s_lshr_b32 s21, s99, 1'); e('s_lshl_b32 s21, s21, 12')
e('s_add_u32 s59, s59, s21'); e('s_add_u32 s59, s59, 0x4000')
e('v_lshrrev_b32 v122, 6, v0'); e('v_and_b32 v117, 7, v0'); e('v_lshrrev_b32 v119, 3, v95')
e('v_lshrrev_b32 v116, 4, v95'); e('v_and_b32 v118, 1, v116'); e('v_lshlrev_b32 v118, 2, v118'); e('v_xor_b32 v117, v117, v118')
e('v_and_b32 v118, 1, v122'); e('v_lshlrev_b32 v118, 1, v118')
e('v_and_b32 v120, 4, v117'); e('v_and_b32 v117, 3, v117'); e('v_add_u32 v117, v117, v118'); e('v_and_b32 v117, 3, v117')
e('v_add_u32 v117, v117, v120')
e('v_and_b32 v116, 1, v122'); e('v_lshrrev_b32 v118, 1, v122'); e('v_lshlrev_b32 v116, 3, v116'); e('v_lshlrev_b32 v118, 5, v118')
e('v_add_u32 v121, v116, v118'); e('v_add_u32 v121, v119, v121'); e('v_lshlrev_b32 v118, 4, v117')
e(f'v_mul_u32_u24 v116, {K}, v121'); e('v_add_u32 v6, v118, v116 // B GR offset')
e(f's_mov_b32 s57, {16 * K} // B soffset')
# scale GR / LDS
if a.spre:
    # chunk c = w*80 + lane (+64): within operand c' = c mod 160; row = c' / 80, col = c' % 80 -> row*5120 + col*16
    e(f's_mul_i32 s96, s99, {RW} // panel LDS offset of this wave ({CW} chunks)')
    e(f'v_mov_b32 v123, {K}')
    for vr, extra in (('v11', 0), ('v13', 64)):
        if extra and CW <= 64:
            continue
        e(f'v_add_u32 v120, {extra}, v95'); e(f's_mul_i32 s21, s99, {CW}'); e('v_add_u32 v120, s21, v120 // chunk c')
        e(f'v_cmp_le_u32 vcc, {2 * CW}, v120'); e(f'v_subrev_u32 v121, {2 * CW}, v120'); e('v_cndmask_b32 v120, v120, v121, vcc // within operand')
        e(f'v_cmp_le_u32 vcc, {CW}, v120'); e(f'v_subrev_u32 v121, {CW}, v120'); e('v_cndmask_b32 v121, v120, v121, vcc // col')
        e('v_cndmask_b32 v122, 0, v123, vcc // row * 5120'); e(f'v_lshl_add_u32 {vr}, v121, 4, v122')
else:
    e('v_lshlrev_b32 v11, 4, v95 // scale GR: lane*16 (lanes 0-15)')
    e('s_lshl_b32 s96, s99, 8 // scale LDS: w*256')
# LDS read offsets (stock, preshuffled A)
e('v_and_b32 v117, 15, v0 // lane16'); e('v_lshrrev_b32 v118, 4, v95 // lane16 group')
e('v_lshrrev_b32 v119, 3, v117'); e('v_lshlrev_b32 v119, 1, v119'); e('v_add_u32 v121, v118, v119'); e('v_and_b32 v121, 3, v121')
e('v_lshrrev_b32 v119, 1, v117'); e('v_and_b32 v119, 1, v119'); e('v_lshlrev_b32 v119, 2, v119'); e('v_add_u32 v121, v121, v119 // col0')
e('v_xor_b32 v122, 4, v121 // col1'); e('v_lshlrev_b32 v120, 7, v117 // row offset')
e('s_lshr_b32 s21, s99, 1'); e('s_lshl_b32 s21, s21, 12'); e('s_add_u32 s21, s21, 0x4000')
e('v_lshl_add_u32 v7, v121, 4, v120'); e('v_add_u32 v7, s21, v7 // B LR 0')
e('v_lshl_add_u32 v9, v122, 4, v120'); e('v_add_u32 v9, s21, v9 // B LR 1')
e('s_and_b32 s21, s99, 1'); e('s_lshl_b32 s22, s21, 12')
e('v_lshlrev_b32 v2, 4, v95'); e('v_add_u32 v2, s22, v2 // A LR 0: lane*16 + (w%2)*4096'); e('v_add_u32 v4, 1024, v2 // A LR 1')
e('v_lshlrev_b32 v123, 2, v95 // lane*4'); e('v_mov_b32 v135, v123')
if a.spre:
    e(f's_mul_i32 s22, s21, {RW}'); e('v_add_u32 v12, s22, v123'); e(f'v_add_u32 v12, {PANEL}, v12 // MXSA panel LR (row w%2)')
    e('s_lshr_b32 s22, s99, 1'); e(f's_mul_i32 s22, s22, {RW}'); e('v_add_u32 v134, s22, v123'); e(f'v_add_u32 v134, {PANEL + 2 * RW}, v134 // MXSB panel LR')
else:
    e('s_lshl_b32 s22, s21, 8'); e('v_add_u32 v12, s22, v123'); e('v_add_u32 v12, 32768, v12 // MXSA LR')
    e('s_lshr_b32 s22, s99, 1'); e('s_lshl_b32 s22, s22, 8'); e('v_add_u32 v134, s22, v123'); e('v_add_u32 v134, 33280, v134 // MXSB LR')
# per-stage LR registers: v100+4s.. (A0, A1, B0, B1); scales v124+2s, v125+2s
for s in range(RING):
    for j, src in enumerate(('v2', 'v4', 'v7', 'v9')):
        e(f'v_add_u32 v{100 + 4 * s + j}, {s * STAGE}, {src}')
    if not a.spre:
        e(f'v_add_u32 v{124 + 2 * s}, {s * STAGE}, v12'); e(f'v_add_u32 v{125 + 2 * s}, {s * STAGE}, v134')
# epilogue lane constants
e('v_lshrrev_b32 v123, 6, v0'); e('v_lshlrev_b32 v132, 4, v95'); e('v_lshl_add_u32 v132, v123, 12, v132 // partial: wave*4096 + lane*16')
e('s_waitcnt lgkmcnt(0) // kernargs')
# ---------------- late guards ----------------
LATE = ['s_cmpk_eq_u32 s38, 20 // ItersPerTile', 's_cmpk_eq_u32 s41, 5 // SKItersPerWG', f's_cmpk_eq_u32 s42, {NWG} // skGrid',
        f's_cmpk_eq_u32 s43, {TILES} // skTiles', 's_bitcmp0_b32 s40, 29 // uniform summation order off', 's_cmpk_eq_u32 s45, 0 // beta == 0',
        f's_cmpk_eq_u32 s28, {K} // strideA', f's_cmpk_eq_u32 s32, {K} // strideB',
        's_cmp_eq_u64 s[68:69], 0 // no scale-alpha vector', 's_cmp_eq_u64 s[70:71], 0 // no bias',
        's_cmp_eq_u32 s73, 0 // activation none']
LATE1 = ['s_and_b32 s21, s44, 0x7fffffff\ns_cmp_eq_u32 s21, 0 // alpha != 0', 's_cmp_eq_u64 s[36:37], 0 // flags']
for cond in LATE:
    e(cond); e('s_cbranch_scc0 label_SP_Late')
for cond in LATE1:
    e(cond); e('s_cbranch_scc1 label_SP_Late')
# alpha' = alpha * scaleA * scaleB (stock order)
e('s_mov_b32 s74, 1.0'); e('s_cmp_eq_u64 s[64:65], 0'); e('s_cbranch_scc1 label_SP_KSA'); e('s_load_dword s74, s[64:65], 0')
e('label_SP_KSA:')
e('s_mov_b32 s75, 1.0'); e('s_cmp_eq_u64 s[66:67], 0'); e('s_cbranch_scc1 label_SP_KSB'); e('s_load_dword s75, s[66:67], 0')
e('label_SP_KSB:')
# B SRD: B + nt*64*K + split*5*256
e(f's_mul_i32 s21, s20, {64 * K}'); e(f's_mul_i32 s22, s18, {NT * 256}'); e('s_add_u32 s21, s21, s22')
if a.neg:
    e(f's_xor_b32 s21, s21, {64 * K} // NEG: activations of the other token tile')
e('s_add_u32 s84, s24, s21'); e('s_addc_u32 s85, s25, 0'); e(f's_mov_b32 s86, {63 * K + 256}'); e('s_mov_b32 s87, 0x20000')
# scale SRD: waves 0-1 MXSA + wt*2*5120, waves 2-3 MXSB + nt*2*5120; + split*5*256 (+ row (w&1)*5120 per tile)
e('s_cmp_lt_u32 s99, 2')
e('s_cselect_b32 s88, s12, s26')
e('s_cselect_b32 s89, s23, s27')
e('s_cselect_b32 s21, s19, s20')
e(f's_mul_i32 s21, s21, {2 * K}')
e('s_add_u32 s21, s21, s22')
if not a.spre:
    e('s_and_b32 s22, s99, 1'); e(f's_mul_i32 s22, s22, {K}'); e('s_add_u32 s21, s21, s22 // row w&1')
e('s_add_u32 s88, s88, s21'); e('s_addc_u32 s89, s89, 0')
e(f's_mov_b32 s90, {K + RW if a.spre else 256}'); e('s_mov_b32 s91, 0x20000')
if a.sreg:
    e(f's_mul_i32 s22, s18, {NT * 256}')
    e(f's_mul_i32 s21, s19, {2 * K}'); e('s_add_u32 s21, s21, s22'); e('s_and_b32 s88, s99, 1'); e(f's_mul_i32 s88, s88, {K}'); e('s_add_u32 s21, s21, s88')
    e('s_add_u32 s88, s12, s21'); e('s_addc_u32 s89, s23, 0'); e(f's_mov_b32 s90, {NT * 256}'); e('s_mov_b32 s91, 0x20000')
    e(f's_mul_i32 s21, s20, {2 * K}'); e('s_add_u32 s21, s21, s22'); e('s_lshr_b32 s68, s99, 1'); e(f's_mul_i32 s68, s68, {K}'); e('s_add_u32 s21, s21, s68')
    e('s_add_u32 s68, s26, s21'); e('s_addc_u32 s69, s27, 0'); e(f's_mov_b32 s70, {NT * 256}'); e('s_mov_b32 s71, 0x20000')
# epilogue SRDs: own partial slot WS + wg'*16K; reload base WS + tile*64K; counters flags + (tile*16 + wave)*4
e('s_lshl_b32 s21, s16, 14'); e('s_add_u32 s92, s46, s21'); e('s_addc_u32 s93, s47, 0'); e('s_mov_b32 s94, 0x4000'); e('s_mov_b32 s95, 0x20000')
e(f's_mul_i32 s21, s17, {S * 0x4000}'); e('s_add_u32 s76, s46, s21'); e('s_addc_u32 s77, s47, 0'); e(f's_mov_b32 s78, {S * 0x4000}'); e('s_mov_b32 s79, 0x20000')
if a.fpoll:
    # partial slots in the StreamK flags buffer (8 MB, zero at launch, left zero): flags + fbase + wg'*16K / tile*64K
    e(f's_lshl_b32 s21, s16, 14'); e(f's_add_u32 s21, s21, {a.fbase}'); e('s_add_u32 s92, s36, s21'); e('s_addc_u32 s93, s37, 0')
    e(f's_mul_i32 s21, s17, {S * 0x4000}'); e(f's_add_u32 s21, s21, {a.fbase}'); e('s_add_u32 s76, s36, s21'); e('s_addc_u32 s77, s37, 0')
if a.wgarr:
    e('s_lshl_b32 s97, s17, 6 // counter offset tile*64 (one per workgroup tile)')
else:
    e('s_lshl_b32 s97, s17, 4'); e('s_add_u32 s97, s97, s99'); e('s_lshl_b32 s97, s97, 2 // counter offset (tile*16 + wave)*4')
e('s_mov_b64 s[60:61], s[36:37]'); e('s_mov_b32 s62, 0xfffff000'); e('s_mov_b32 s63, 0x20000')
# ---------------- fill ----------------
def hwrec(off, start):
    if not a.hwid:
        return
    e('s_cmp_eq_u32 s99, 0'); e(f's_cbranch_scc0 label_SP_HW{off}_{int(start)}')
    e('s_memrealtime s[22:23]'); e('s_getreg_b32 s21, hwreg(HW_REG_XCC_ID)'); e('s_getreg_b32 s16, hwreg(HW_REG_HW_ID)')
    e('s_waitcnt lgkmcnt(0)')
    e('v_mov_b32 v136, s21'); e('v_mov_b32 v137, s16'); e('v_mov_b32 v138, s22'); e('v_mov_b32 v139, s23')
    e(f's_mul_i32 s21, s17, {S}'); e('s_add_u32 s21, s21, s18'); e('s_lshl_b32 s21, s21, 5'); e(f's_add_u32 s21, s21, {6 * 1024 * 1024 + (0 if start else 16)}')
    e('s_mov_b64 exec, 1'); e('buffer_store_dwordx4 v[136:139], off, s[60:63], s21 offset:0'); e('s_mov_b64 exec, -1')
    e(f'label_SP_HW{off}_{int(start)}:')


hwrec(0, True)
for x in post:
    do(x)
if a.edoff:
    e('s_waitcnt lgkmcnt(0) // scale loads read s[64:65]')
    doff()
if a.ealpha:
    # alpha' = alpha * scaleA * scaleB and the reload soffsets of the data-flag exchange, before the K loop
    assert a.edoff and a.fpoll
    e('v_mov_b32 v52, s44'); e('v_mul_f32 v52, v52, s74'); e('v_mul_f32 v52, v52, s75'); e('s_nop 0')
    e('v_readfirstlane_b32 s74, v52'); e('s_mov_b32 s75, 0 // (v6 is the activation offset in the loop)')
e('v_accvgpr_write acc0, 0')
for i in range(1, 16):
    e(f'v_accvgpr_write acc{i}, 0')
# ---------------- straight-line K loop ----------------
done = set(pre + post)
order = []
for t in range(NT):
    for x in (('B', 'A') if a.refill_ba else ('A', 'B')) + (() if a.spre else ('Q',) if a.sreg else ('S',)):
        if f'{x}{t}' not in done:
            order.append(f'{x}{t}')
MF = [('0:3', '20:27', '52:59', '[0,0]', '[0,0]'), ('8:11', '20:27', '60:67', '[0,1]', '[0,0]'),
      ('4:7', '28:35', '52:59', '[1,0]', '[0,0]'), ('12:15', '28:35', '60:67', '[1,1]', '[0,0]'),
      ('0:3', '36:43', '68:75', '[0,0]', '[1,1]'), ('8:11', '36:43', '76:83', '[0,1]', '[1,1]'),
      ('4:7', '44:51', '68:75', '[1,0]', '[1,1]'), ('12:15', '44:51', '76:83', '[1,1]', '[1,1]')]
for t in range(NT):
    need = [f'A{t}', f'B{t}'] + (['P'] if a.spre else [f'Q{t}'] if a.sreg else [f'S{t}'])
    vmwait(need, f'K tile {t} landed (own loads)')
    e('s_waitcnt lgkmcnt(0)')
    e(f's_barrier // K tile {t}: all waves landed; previous stage consumed')
    if not a.rfirst:
        while order and int(order[0][1:]) <= t + AHEAD:
            do(order.pop(0))
    s = t % RING
    a0, a1, b0, b1 = (f'v{100 + 4 * s + j}' for j in range(4))
    if a.sreg:
        sa = sb = None
    elif a.spre:
        sa, sb, so = 'v12', 'v134', t * 256
    else:
        sa, sb, so = f'v{124 + 2 * s}', f'v{125 + 2 * s}', 0
    e(f'ds_read_b128 v[20:23], {a0} offset:0'); e(f'ds_read_b128 v[24:27], {a1} offset:0')
    e(f'ds_read_b128 v[28:31], {a0} offset:2048'); e(f'ds_read_b128 v[32:35], {a1} offset:2048')
    e(f'ds_read_b128 v[52:55], {b0} offset:0'); e(f'ds_read_b128 v[56:59], {b1} offset:0')
    e(f'ds_read_b128 v[60:63], {b0} offset:2048'); e(f'ds_read_b128 v[64:67], {b1} offset:2048')
    if sa:
        e(f'ds_read_b32 v17, {sa} offset:{so} // MXSA'); e(f'ds_read_b32 v19, {sb} offset:{so} // MXSB')
    e(f'ds_read_b128 v[36:39], {a0} offset:8192'); e(f'ds_read_b128 v[40:43], {a1} offset:8192')
    e(f'ds_read_b128 v[44:47], {a0} offset:10240'); e(f'ds_read_b128 v[48:51], {a1} offset:10240')
    e('s_waitcnt lgkmcnt(4)')
    e(f'ds_read_b128 v[68:71], {b0} offset:8192'); e(f'ds_read_b128 v[72:75], {b1} offset:8192')
    e(f'ds_read_b128 v[76:79], {b0} offset:10240'); e(f'ds_read_b128 v[80:83], {b1} offset:10240')
    if a.rfirst:
        while order and int(order[0][1:]) <= t + AHEAD:
            do(order.pop(0))
    if a.touch == t:
        touch()
    for i, (acc, A, B, os_, oh) in enumerate(MF):
        if i == 4:
            e('s_waitcnt lgkmcnt(0)')
        qa, qb = (f'v{136 + 2 * t}', f'v{137 + 2 * t}') if a.sreg else ('v17', 'v19')
        if a.dx == 'nomfma' or (a.dx == 'mfmalast' and t != NT - 1):
            continue
        e(f'v_mfma_scale_f32_16x16x128_f8f6f4 acc[{acc}], v[{A}], v[{B}], acc[{acc}], {qa}, {qb} op_sel:{os_} op_sel_hi:{oh} cbsz:0 blgp:0')
        if a.filv and t == NT - 1 and i in (5, 6, 7):
            # data-flag exchange: group of MFMA i-1 is final; read, encode and store it while MFMAs i.. run
            q = {5: 0, 6: 2, 7: 1}[i]
            e('s_nop 7'); e('s_nop 7'); e('s_nop 7 // XDL result -> accvgpr read')
            for jj in range(4):
                e(f'v_accvgpr_read_b32 v{20 + 4 * q + jj}, acc{4 * q + jj}')
            e(f's_cmp_eq_u32 s18, {q}'); e(f's_cbranch_scc1 label_SP_ILV{q} // split {q} reduces group {q}: no store')
            store_group(q, False)
            e(f'label_SP_ILV{q}:')
        if a.ilv and t == NT - 1 and i in (5, 6):
            # acc[0:3] final after MFMA 4, acc[8:11] after MFMA 5: store them while the remaining MFMAs run
            q = 0 if i == 5 else 2
            e('s_nop 15'); e('s_nop 3 // XDL result -> accvgpr read')
            for j in range(4):
                e(f'v_accvgpr_read_b32 v{20 + 4 * q + j}, acc{4 * q + j}')
            e(f'buffer_store_dwordx4 v[{20 + 4 * q}:{23 + 4 * q}], v132, s[92:95], 0 offen offset:{1024 * q}{"" if a.plain else " sc0 sc1"}')
    e('s_nop 7'); e('s_nop 7 // WAR: MFMA source reads before the next LDS read')
assert not order, order
if a.touch == NT:
    touch()
# ---------------- split-K epilogue (per wave) ----------------
if a.dx == 'noepi':
    e('s_endpgm // diagnostic: no split-K epilogue')
e('s_nop 7 // MFMA results -> accvgpr reads')
PB = '' if a.plain else ' sc0 sc1'
PS = PB if a.pbits is None else (' ' + a.pbits if a.pbits else '')
for q in ((1, 3) if a.ilv else (3,) if a.filv else range(4)):
    for j in range(4):
        e(f'v_accvgpr_read_b32 v{20 + 4 * q + j}, acc{4 * q + j}')
if a.reducer:
    assert not (a.wgarr or a.ilv)
    e(f's_cmp_eq_u32 s18, {S - 1}'); e('s_cbranch_scc1 label_SP_Red // designated reducer: last split')
if a.dred:
    MUTE[0] = True
for q in (() if a.dx == 'outonly' else (1, 3) if a.ilv else range(4)):
    e(f'buffer_store_dwordx4 v[{20 + 4 * q}:{23 + 4 * q}], v132, s[92:95], 0 offen offset:{1024 * q}{PS}')
if a.dx == 'storeonly':
    e('s_endpgm // diagnostic: partial store only')
def dred():
    # distributed split reduction: wave w of split j stores its accumulator groups q != j (1 KB each), arrives on the
    # per-(tile, wave) counter, waits until all 4 splits arrived, reloads group j of the other 3 splits and writes the
    # 16x16 output block of group j. Sum in split order (p0 + p1) + p2 + p3 as the last-arrival reduction.
    assert S >= 4 and a.plain and not (a.ilv or a.reducer or a.wgarr or a.dx not in ('', 'noepi', 'noa', 'nob', 'areg', 'breg', 'samew', 'samewx'))
    assert S == 4 or a.fpoll
    if not a.edoff:
        doff()
    if a.bfp:
        e('v_lshrrev_b32 v131, 6, v0'); e('v_lshlrev_b32 v131, 12, v131'); e('v_lshl_add_u32 v131, v95, 3, v131 // BF16 slot: wave*4096 + lane*8')
    for j in range(4):
        e(f's_cmp_eq_u32 s18, {j}'); e(f's_cbranch_scc1 label_SP_D{j}')
    if S > 4:
        # splits >= 4 reduce nothing: store all 4 groups and exit
        for q in range(4):
            if not (a.filv and q != 3):
                store_group(q, False)
        hwrec(9, False)
    e('s_endpgm')
    for j in range(4):
        e(f'label_SP_D{j}: // split {j}: reduces group {j}')
        loads = [k for k in range(S) if k != j]
        reg = {j: 20 + 4 * j}
        sreg = {}
        for i, k in enumerate(loads):
            reg[k] = 36 + 4 * i
            if k:
                sreg[k] = f's{21 + i}'
        if a.fpoll:
            fpath(j, loads, sreg)
            continue
        for q in range(4):
            if q != j:
                e(f'buffer_store_dwordx4 v[{20 + 4 * q}:{23 + 4 * q}], v132, s[92:95], 0 offen offset:{1024 * q}{PS}')
        e('s_waitcnt lgkmcnt(0) // scalar scales')
        e('v_mov_b32 v6, s44'); e('v_mul_f32 v6, v6, s74'); e('v_mul_f32 v6, v6, s75'); e('s_nop 0')
        e('v_readfirstlane_b32 s74, v6'); e('s_mov_b32 s75, 0')
        e('v_mov_b32 v11, 7')
        e('s_waitcnt vmcnt(0) // release: partial stores complete')
        e('s_mov_b64 exec, 1')
        e('buffer_atomic_inc v11, off, s[60:63], s97 offset:0 sc0 // arrive (returns 0..3)')
        e('s_waitcnt vmcnt(0)')
        e('s_mov_b64 exec, -1')
        e('v_readfirstlane_b32 s21, v11')
        e('s_cmp_eq_u32 s21, 3'); e(f's_cbranch_scc1 label_SP_G{j} // last arrival: no wait')
        e(f's_mov_b32 s16, {a.dpoll_max}')
        e(f'label_SP_P{j}:')
        if a.dpoll_sleep:
            e(f's_sleep {a.dpoll_sleep}')
        e('s_mov_b64 exec, 1')
        if a.dpoll == 'atomic':
            e('v_mov_b32 v11, 0'); e('buffer_atomic_add v11, off, s[60:63], s97 offset:0 sc0 // poll')
        else:
            e(f'buffer_load_dword v11, off, s[60:63], s97 offset:0 {a.dpoll} // poll')
        e('s_waitcnt vmcnt(0)'); e('s_mov_b64 exec, -1')
        e('v_readfirstlane_b32 s21, v11')
        e('s_cmp_ge_u32 s21, 4'); e(f's_cbranch_scc1 label_SP_G{j} // all 4 splits arrived')
        e('s_sub_u32 s16, s16, 1'); e('s_cmp_eq_u32 s16, 0'); e(f's_cbranch_scc0 label_SP_P{j}')
        e(f'label_SP_G{j}:')
        for k in loads:
            if k:
                e(f's_mov_b32 {sreg[k]}, {k * 0x4000}')
        for k in loads:
            e(f'buffer_load_dwordx4 v[{reg[k]}:{reg[k] + 3}], v132, s[76:79], {sreg.get(k, 0)} offen offset:{1024 * j} {a.rbits}')

        def wait(upto):
            after = sum(1 for k in loads if k > upto)
            if any(k <= upto for k in loads):
                e(f's_waitcnt vmcnt({after}) // partials <= {upto} landed')
        wait(1)
        for i in range(2):
            e(f'v_pk_add_f32 v[{56 + 2 * i}:{57 + 2 * i}], v[{reg[0] + 2 * i}:{reg[0] + 1 + 2 * i}], v[{reg[1] + 2 * i}:{reg[1] + 1 + 2 * i}]')
        for sp in (2, 3):
            wait(sp)
            for i in range(2):
                e(f'v_pk_add_f32 v[{56 + 2 * i}:{57 + 2 * i}], v[{56 + 2 * i}:{57 + 2 * i}], v[{reg[sp] + 2 * i}:{reg[sp] + 1 + 2 * i}]')
        emit_out(j)
        e('s_mov_b64 exec, 1'); e('v_mov_b32 v11, 7')
        e('buffer_atomic_inc v11, off, s[60:63], s97 offset:0 // depart (the 4th wraps the counter to 0)')
        e('s_endpgm')


def decode(r):
    if a.enc == 'add1':
        e(f'v_add_u32 v{r}, -1, v{r}')
    else:
        e(f'v_not_b32 v{r}, v{r}')


def fpath(j, loads, sreg):
    # data-flag exchange, split j (reduces group j)
    for q in range(4):
        if q != j and not (a.filv and q != 3):
            store_group(q, j == 1)
    if a.fdx == 'storeonly':
        e('s_endpgm // diagnostic: encoded partial stores only')
        return
    if not a.ealpha:
        e('s_waitcnt lgkmcnt(0) // scalar scales')
        e('v_mov_b32 v6, s44'); e('v_mul_f32 v6, v6, s74'); e('v_mul_f32 v6, v6, s75'); e('s_nop 0')
        e('v_readfirstlane_b32 s74, v6'); e('s_mov_b32 s75, 0')
    if a.fdx == 'nowait':
        e(f'v_mov_b32 v56, v{20 + 4 * j}'); e(f'v_mov_b32 v57, v{21 + 4 * j}'); e(f'v_mov_b32 v58, v{22 + 4 * j}'); e(f'v_mov_b32 v59, v{23 + 4 * j}')
        emit_out(j)
        e('s_endpgm // diagnostic: stores + own-group output, no exchange')
        return
    for k in loads:
        if k:
            e(f's_mov_b32 {sreg[k]}, {k * 0x4000}')
    e(f's_mov_b32 s16, {a.dpoll_max}')
    L = len(loads)
    bases = [36, 64] if a.pipe else [36]

    W = 2 if a.bfp else 4

    def regs(b):
        return {k: b + W * i for i, k in enumerate(loads)}

    def issue(b):
        for k, r in regs(b).items():
            if a.bfp:
                e(f'buffer_load_dwordx2 v[{r}:{r + 1}], v131, s[76:79], {sreg.get(k, 0)} offen offset:{512 * j} {a.rbits} // poll')
            else:
                e(f'buffer_load_dwordx4 v[{r}:{r + 3}], v132, s[76:79], {sreg.get(k, 0)} offen offset:{1024 * j} {a.rbits} // poll')

    def check(b, go):
        rr = [r + i for r in regs(b).values() for i in range(W)]
        e(f'v_min_u32 v52, v{rr[0]}, v{rr[1]}')
        for r in rr[2:]:
            e(f'v_min_u32 v52, v52, v{r}')
        e('v_cmp_eq_u32 vcc, 0, v52 // a slot not written yet?')
        e(f's_cbranch_vccz {go}')

    if a.pipe:
        issue(36)
        if a.psleep:
            e(f's_sleep {a.psleep}')
        e(f'label_SP_P{j}:')
        issue(64)
        e(f's_waitcnt vmcnt({L}) // batch A landed')
        check(36, f'label_SP_G{j}_36')
        issue(36)
        e(f's_waitcnt vmcnt({L}) // batch B landed')
        check(64, f'label_SP_G{j}_64')
        e('s_sub_u32 s16, s16, 1'); e('s_cmp_eq_u32 s16, 0'); e(f's_cbranch_scc0 label_SP_P{j}')
        e('s_waitcnt vmcnt(0)')
    else:
        e(f'label_SP_P{j}:')
        issue(36)
        e('s_waitcnt vmcnt(0)')
        check(36, f'label_SP_G{j}_36')
        if a.dpoll_sleep:
            e(f's_sleep {a.dpoll_sleep}')
        e('s_sub_u32 s16, s16, 1'); e('s_cmp_eq_u32 s16, 0'); e(f's_cbranch_scc0 label_SP_P{j}')
    for bi, b in enumerate(bases):
        e(f'label_SP_G{j}_{b}:')
        reg = dict(regs(b)); reg[j] = 20 + 4 * j
        for k in loads:
            for i in range(W):
                decode(reg[k] + i)
        if a.bfp:
            for i, k in enumerate(loads):
                r, x = reg[k], 100 + 4 * i
                e(f'v_lshlrev_b32 v{x}, 16, v{r}'); e(f'v_and_b32 v{x + 1}, 0xffff0000, v{r}')
                e(f'v_lshlrev_b32 v{x + 2}, 16, v{r + 1}'); e(f'v_and_b32 v{x + 3}, 0xffff0000, v{r + 1}')
                reg[k] = x
        for i in range(2):
            e(f'v_pk_add_f32 v[{56 + 2 * i}:{57 + 2 * i}], v[{reg[0] + 2 * i}:{reg[0] + 1 + 2 * i}], v[{reg[1] + 2 * i}:{reg[1] + 1 + 2 * i}]')
        for sp in range(2, S):
            for i in range(2):
                e(f'v_pk_add_f32 v[{56 + 2 * i}:{57 + 2 * i}], v[{56 + 2 * i}:{57 + 2 * i}], v[{reg[sp] + 2 * i}:{reg[sp] + 1 + 2 * i}]')

        def reset():
            if not a.noreset:
                e('v_mov_b32 v52, 0'); e('v_mov_b32 v53, 0'); e('v_mov_b32 v54, 0'); e('v_mov_b32 v55, 0')
                for k in loads:
                    if a.bfp:
                        e(f'buffer_store_dwordx2 v[52:53], v131, s[76:79], {sreg.get(k, 0)} offen offset:{512 * j} {a.zbits} // reset slot to 0')
                    else:
                        e(f'buffer_store_dwordx4 v[52:55], v132, s[76:79], {sreg.get(k, 0)} offen offset:{1024 * j} {a.zbits} // reset slot to 0')
        if not a.outfirst:
            reset()
        emit_out(j)
        if a.outfirst:
            e('s_mov_b64 exec, -1')
            reset()
        hwrec(j + 1 + 10 * bi, False)
        e('s_endpgm')


def emit_out(j):
    # v[48:51] = split-ordered sum of group j -> alpha, + bias 0, BF16, 16x16 output block of group j
    for i in range(2):
        e(f'v_pk_mul_f32 v[{56 + 2 * i}:{57 + 2 * i}], s[74:75], v[{56 + 2 * i}:{57 + 2 * i}] op_sel_hi:[0,1,1]')
    for i in range(2):
        e(f'v_pk_add_f32 v[{56 + 2 * i}:{57 + 2 * i}], 0, v[{56 + 2 * i}:{57 + 2 * i}] // + bias (0.0)')
    e('v_cvt_pk_bf16_f32 v60, v56, v57'); e('v_cvt_pk_bf16_f32 v61, v58, v59')
    soff = 's98' if j >= 2 else '0'
    if a.dwide:
        e('v_and_b32 v121, 63, v0'); e('v_xor_b32 v121, 16, v121'); e('v_lshlrev_b32 v121, 2, v121 // partner lane l^16')
        e('ds_bpermute_b32 v62, v121, v60'); e('ds_bpermute_b32 v63, v121, v61')
        e('s_waitcnt lgkmcnt(0)')
        e('s_mov_b32 exec_lo, 0xffff'); e('s_mov_b32 exec_hi, 0xffff // even lane groups: 8 rows = 16 B')
        e(f'buffer_store_dwordx4 v[60:63], v133, s[64:67], {soff} offen offset:{32 * (j & 1)} {a.obits}')
    else:
        e(f'buffer_store_dwordx2 v[60:61], v133, s[64:67], {soff} offen offset:{32 * (j & 1)} {a.obits}')


if a.dred:
    MUTE[0] = False
    dred()
    MUTE[0] = True
if not a.reducer:
    doff()
if a.dx == 'outonly':
    e('s_branch label_SP_Last // diagnostic: no partial store / arrival, every split writes its own partial')
if a.diag:
    if a.diag == 'const':
        for i in range(16):
            e(f'v_mov_b32 v{20 + i}, 1.0')
    for i in range(8):
        e(f'v_cvt_pk_bf16_f32 v{40 + i}, v{20 + 2 * i}, v{21 + 2 * i}')
    e('buffer_store_dwordx2 v[40:41], v133, s[64:67], 0 offen offset:0 nt')
    e('buffer_store_dwordx2 v[42:43], v133, s[64:67], 0 offen offset:32 nt')
    e('buffer_store_dwordx2 v[44:45], v133, s[64:67], s98 offen offset:0 nt')
    e('buffer_store_dwordx2 v[46:47], v133, s[64:67], s98 offen offset:32 nt')
    e('s_endpgm')
e('v_mov_b32 v11, 1')
e('s_waitcnt vmcnt(0) // release: partial stores complete')
if a.wgarr:
    e('s_barrier // every wave of the workgroup has stored its partial')
    e('s_cmp_eq_u32 s99, 0'); e('s_cbranch_scc0 label_SP_ArrWait')
    e('s_mov_b64 exec, 1')
    e(f'buffer_atomic_add v11, off, s[60:63], s97 offset:0 {"sc0" if a.plain else "sc0 sc1"}')
    e('s_waitcnt vmcnt(0)')
    e(f'v_mov_b32 v120, {FLAG}'); e('ds_write_b32 v120, v11 // arrival count -> LDS flag')
    e('s_mov_b64 exec, -1')
    e('label_SP_ArrWait:')
    e('s_waitcnt lgkmcnt(0)'); e('s_barrier')
    e(f'v_mov_b32 v120, {FLAG}'); e('ds_read_b32 v11, v120'); e('s_waitcnt lgkmcnt(0)')
elif a.reducer:
    e('s_mov_b64 exec, 1')
    e(f'buffer_atomic_add v11, off, s[60:63], s97 offset:0{"" if a.plain else " sc1"} // signal, no return')
    e('s_endpgm')
    e('label_SP_Red:')
    doff()
    e('label_SP_Poll:')
    e('s_mov_b64 exec, 1')
    e(f'buffer_load_dword v11, off, s[60:63], s97 offset:0 {a.poll}')
    e('s_waitcnt vmcnt(0)')
    e('s_mov_b64 exec, -1')
    e('v_readfirstlane_b32 s21, v11')
    e(f's_cmp_eq_u32 s21, {S - 1} // all other splits stored?')
    e('s_cbranch_scc1 label_SP_PollDone')
    if a.poll_sleep:
        e(f's_sleep {a.poll_sleep}')
    e('s_branch label_SP_Poll')
    e('label_SP_PollDone:')
    e('s_branch label_SP_Last')
else:
    e('s_mov_b64 exec, 1')
    e(f'buffer_atomic_add v11, off, s[60:63], s97 offset:0 {"sc0" if a.plain else "sc0 sc1"}')
    e('s_waitcnt vmcnt(0)')
    e('s_mov_b64 exec, -1')
e('v_readfirstlane_b32 s21, v11')
e(f"s_cmp_eq_u32 s21, {S - 1} // last arrival?")
e('s_cbranch_scc1 label_SP_Last')
e('s_endpgm')
e('label_SP_Last:')
if a.wgarr:
    e('s_cmp_eq_u32 s99, 0'); e('s_cbranch_scc0 label_SP_NoReset')
e('v_mov_b32 v11, 0 // reset counter')
e('s_mov_b64 exec, 1')
e(f'buffer_store_dword v11, off, s[60:63], s97 offset:0{PB}')
e('s_mov_b64 exec, -1')
if a.wgarr:
    e('label_SP_NoReset:')
PREG = [36, 52, 68, 84, 136][:S]
SOFF = ['0', 's21', 's22', 's23', 's24'][:S]
for j in range(1, S):
    e(f's_mov_b32 {SOFF[j]}, {j * 0x4000}')
e('s_waitcnt lgkmcnt(0) // scalar scales')
e('v_mov_b32 v6, s44'); e('v_mul_f32 v6, v6, s74'); e('v_mul_f32 v6, v6, s75'); e('s_nop 0')
e('v_readfirstlane_b32 s74, v6'); e('s_mov_b32 s75, 0')


def reload_sum(own):
    # own: split index whose partial is already in v[20:35] (None: reload all); sums in split order
    if a.dx in ('noreload', 'outonly'):
        return
    if own is not None:
        for i in range(8):
            e(f'v_pk_mov_b32 v[{PREG[own] + 2 * i}:{PREG[own] + 1 + 2 * i}], v[{20 + 2 * i}:{21 + 2 * i}], v[{20 + 2 * i}:{21 + 2 * i}] op_sel:[0,1]')
    loads = [j for j in range(S) if j != own]
    for j in loads:
        for i in range(4):
            r = PREG[j] + 4 * i
            e(f'buffer_load_dwordx4 v[{r}:{r + 3}], v132, s[76:79], {SOFF[j]} offen offset:{1024 * i} {a.rbits}')

    def wait(upto):
        after = sum(1 for j in loads if j > upto)
        if any(j <= upto for j in loads):
            e(f's_waitcnt vmcnt({4 * after}) // partials <= {upto} landed')
    if a.pksum:
        # same split order and rounding as 0 + p0 + p1 + ...: the leading 0 + p0 only normalizes -0, which the final + 0.0 does too
        wait(1)
        for i in range(8):
            e(f'v_pk_add_f32 v[{20 + 2 * i}:{21 + 2 * i}], v[{PREG[0] + 2 * i}:{PREG[0] + 1 + 2 * i}], v[{PREG[1] + 2 * i}:{PREG[1] + 1 + 2 * i}]')
        for sp in range(2, S):
            wait(sp)
            for i in range(8):
                e(f'v_pk_add_f32 v[{20 + 2 * i}:{21 + 2 * i}], v[{20 + 2 * i}:{21 + 2 * i}], v[{PREG[sp] + 2 * i}:{PREG[sp] + 1 + 2 * i}]')
    else:
        wait(S - 1)
        for i in range(16):
            e(f'v_add_f32 v{20 + i}, 0, v{PREG[0] + i}')
        for sp in range(1, S):
            for i in range(16):
                e(f'v_add_f32 v{20 + i}, v{20 + i}, v{PREG[sp] + i}')


if a.reducer:
    reload_sum(S - 1)
elif a.ownreg:
    for k in range(S - 1):
        e(f's_cmp_eq_u32 s18, {k}'); e(f's_cbranch_scc1 label_SP_Own{k}')
    for k in range(S - 1, -1, -1):
        e(f'label_SP_Own{k}:')
        reload_sum(k)
        e('s_branch label_SP_Sum')
    e('label_SP_Sum:')
else:
    reload_sum(None)
for i in range(8):
    e(f'v_pk_mul_f32 v[{20 + 2 * i}:{21 + 2 * i}], s[74:75], v[{20 + 2 * i}:{21 + 2 * i}] op_sel_hi:[0,1,1]')
for i in range(8):
    e(f'v_pk_add_f32 v[{20 + 2 * i}:{21 + 2 * i}], 0, v[{20 + 2 * i}:{21 + 2 * i}] // + bias (0.0)')
for i in range(8):
    e(f'v_cvt_pk_bf16_f32 v{40 + i}, v{20 + 2 * i}, v{21 + 2 * i}')
if a.stage:
    # FlyDSL store_tile: bf16 tile staged in LDS [64 columns of N][64 rows of M + 8 pad], then 16-byte chunks in line order
    assert a.wgarr
    CP = 144
    e('v_lshrrev_b32 v123, 6, v0'); e('v_lshrrev_b32 v121, 1, v123'); e('v_lshlrev_b32 v121, 5, v121'); e('v_and_b32 v120, 15, v0')
    e('v_add_u32 v121, v121, v120 // local column n'); e(f'v_mul_u32_u24 v121, {CP}, v121')
    e('v_and_b32 v120, 1, v123'); e('v_lshlrev_b32 v120, 6, v120 // (w&1)*32 rows * 2 B')
    e('v_and_b32 v122, 63, v0'); e('v_lshrrev_b32 v122, 4, v122'); e('v_lshl_add_u32 v120, v122, 3, v120 // + 4g rows * 2 B')
    e('v_add_u32 v121, v121, v120 // staging address')
    e('ds_write_b64 v121, v[40:41] offset:0'); e('ds_write_b64 v121, v[42:43] offset:32')
    e(f'ds_write_b64 v121, v[44:45] offset:{16 * CP}'); e(f'ds_write_b64 v121, v[46:47] offset:{16 * CP + 32}')
    e('s_waitcnt lgkmcnt(0)'); e('s_barrier // staged tile complete')
    e('v_lshrrev_b32 v120, 3, v0 // column n (chunk idx / 8)'); e('v_and_b32 v122, 7, v0 // 16-byte chunk')
    e(f'v_mul_u32_u24 v121, {CP}, v120'); e('v_lshl_add_u32 v121, v122, 4, v121')
    e('ds_read_b128 v[48:51], v121 offset:0'); e(f'ds_read_b128 v[52:55], v121 offset:{32 * CP} // columns n + 32')
    e('s_lshl_b32 s21, s20, 6'); e('v_add_u32 v120, s21, v120 // global column'); e('v_mul_lo_u32 v120, v120, s52')
    e('s_lshl_b32 s21, s19, 6'); e('v_add_u32 v120, s21, v120'); e('v_lshlrev_b32 v120, 1, v120'); e('v_lshl_add_u32 v120, v122, 4, v120 // D byte offset')
    e('s_lshl_b32 s98, s52, 6 // 32 columns of D in bytes')
    e('s_waitcnt lgkmcnt(0)')
    e('buffer_store_dwordx4 v[48:51], v120, s[64:67], 0 offen offset:0 nt')
    e('buffer_store_dwordx4 v[52:55], v120, s[64:67], s98 offen offset:0 nt')
elif a.wide:
    # lane groups g = lane/16 hold rows 4g..4g+3 (mi 0) and 16+4g.. (mi 1); lanes l, l^16 swap: even g keeps mi 0 and
    # takes the partner's mi 0 (rows 8(g/2)..+7), odd g takes the partner's mi 1 and keeps its own (rows 16+8(g/2)..+7)
    e('v_and_b32 v120, 16, v0'); e('v_cmp_ne_u32 vcc, 0, v120 // odd lane group (v95 is reused by the partial reloads)')
    e('v_and_b32 v121, 63, v0'); e('v_xor_b32 v121, 16, v121'); e('v_lshlrev_b32 v121, 2, v121 // partner lane address')
    for d, (f, t) in enumerate([(42, 40), (43, 41), (46, 44), (47, 45)]):
        e(f'v_cndmask_b32 v{56 + d}, v{f}, v{t}, vcc')
    for d in range(4):
        e(f'ds_bpermute_b32 v{60 + d}, v121, v{56 + d}')
    e('v_cndmask_b32_e64 v122, 0, 24, vcc'); e('v_add_u32 v122, v133, v122 // odd groups: rows 16+8(g/2)')
    e('s_waitcnt lgkmcnt(0)')
    for o, (f, t) in enumerate([(40, 60), (41, 61), (60, 42), (61, 43), (44, 62), (45, 63), (62, 46), (63, 47)]):
        e(f'v_cndmask_b32 v{48 + o}, v{f}, v{t}, vcc')
    e(f'buffer_store_dwordx4 v[48:51], v122, s[64:67], 0 offen offset:0 {a.obits}')
    e(f'buffer_store_dwordx4 v[52:55], v122, s[64:67], s98 offen offset:0 {a.obits}')
else:
    e('buffer_store_dwordx2 v[40:41], v133, s[64:67], 0 offen offset:0 nt')
    e('buffer_store_dwordx2 v[42:43], v133, s[64:67], 0 offen offset:32 nt')
    e('buffer_store_dwordx2 v[44:45], v133, s[64:67], s98 offen offset:0 nt')
    e('buffer_store_dwordx2 v[46:47], v133, s[64:67], s98 offen offset:32 nt')
e('s_endpgm')
MUTE[0] = False
e('label_SP_Idle:')
e('s_endpgm')
if a.pf:
    # L2 prefetch (beyond FlyDSL): workgroup p (0..3) of XCD x loads K tiles (pft order) of every split of weight block
    # (TPX*x)//2 + p (the XCD's blocks) into scratch VGPRs, so the compute workgroups' late weight loads hit L2
    PT = [int(x) for x in a.pft.split(',')]
    PFB = (' ' + a.pfbits) if a.pfbits else ''
    e('label_SP_Pf:')
    e(f's_sub_u32 s17, s17, {TPX * S} // p'); e('s_and_b32 s16, s13, 7'); e(f's_mul_i32 s16, s16, {TPX}'); e('s_lshr_b32 s16, s16, 1 // first block of the XCD')
    e('s_add_u32 s16, s16, s17 // block b'); e(f's_cmpk_ge_u32 s16, {MB}'); e('s_cbranch_scc1 label_SP_Idle')
    e('v_and_b32 v95, 63, v0'); e('v_lshlrev_b32 v1, 4, v95 // lane*16')
    e(f's_mul_i32 s21, s16, {64 * K}'); e(f's_mul_i32 s22, s99, {16 * K}'); e('s_add_u32 s21, s21, s22')
    e('s_add_u32 s80, s10, s21'); e('s_addc_u32 s81, s11, 0'); e(f's_mov_b32 s82, {64 * K}'); e('s_mov_b32 s83, 0x20000')
    for t in PT:
        for sp in range(S):
            e(f's_mov_b32 s23, {sp * NT * 4096 + t * 4096}')
            for off in (0, 1024, 2048, 3072):
                e(f'buffer_load_dwordx4 v[20:23], v1, s[80:83], s23 offen offset:{off}{PFB} // prefetch A t{t} s{sp}')
    if a.pfb:
        # activations: token tile p & 1, splits (p >> 1) * S/2 ..; wave w rows 16w..16w+15, lane: row l/16, col (l%16)*16
        e('s_waitcnt lgkmcnt(0) // kernargs (B address)')
        e('v_lshrrev_b32 v2, 4, v95'); e(f'v_mul_u32_u24 v2, {K}, v2'); e('v_and_b32 v3, 15, v95'); e('v_lshl_add_u32 v1, v3, 4, v2')
        e('s_and_b32 s21, s17, 1'); e(f's_mul_i32 s21, s21, {64 * K}'); e(f's_mul_i32 s22, s99, {16 * K}'); e('s_add_u32 s21, s21, s22')
        e('s_lshr_b32 s22, s17, 1'); e(f's_mul_i32 s22, s22, {(S // 2) * NT * 256}'); e('s_add_u32 s21, s21, s22')
        e('s_add_u32 s84, s24, s21'); e('s_addc_u32 s85, s25, 0'); e(f's_mov_b32 s86, {16 * K}'); e('s_mov_b32 s87, 0x20000')
        for t in PT:
            for sp in range(S // 2):
                for i in range(4):
                    e(f's_mov_b32 s23, {sp * NT * 256 + t * 256 + 4 * i * K}')
                    e(f'buffer_load_dwordx4 v[20:23], v1, s[84:87], s23 offen offset:0 // prefetch B t{t}')
    e('s_endpgm')
e('label_SP_Late:')
e('s_waitcnt vmcnt(0) lgkmcnt(0) // drain early loads before the generic path')
if a.trap:
    e('s_trap 2')
e('label_SP_Generic:')
if a.trap:
    e('s_trap 2')
e('/* ===== end m128c fast path ===== */')

src = open(a.inp).read()
anchor = 'label_Preload_Offset_Start:\n'
assert src.count(anchor) == 1
src = src.replace(anchor, anchor + '\n'.join(L) + '\n')
src = re.sub(r'\.amdhsa_group_segment_fixed_size \d+', f'.amdhsa_group_segment_fixed_size {LDS}', src)
src = re.sub(r'\.group_segment_fixed_size:\s+\d+', f'.group_segment_fixed_size:   {LDS}', src)
open(a.out, 'w').write(src)
GRID = 8 * 2 * BPX * S if a.pairmap else 8 * (TPX * S + (4 if a.pf else 0))
print(a.out, 'issued', len(issued), 'loads per wave; lds', LDS, 'grid', GRID, 'numWG', NWG, 'tiles', TILES)
