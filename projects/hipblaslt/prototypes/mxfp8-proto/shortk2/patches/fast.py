"""s5120: launch-specialized fast path for hipBLASLt M=5120 N=32 K=2048 (PyTorch Y[32,5120] = X[32,2048] @ W[5120,2048].T).

Derived from round8/s4096b's emitter (M=4096 N=32 K=1280), made size-parametric (m=, k=; K tiles = K/256).
Usage: fast.py BASE.s OUT.s [key=value ...]
BASE is the generated 2-wave kernel k/w2n4.s (MT32x32x256, MIWaveTile [1,2], MIWaveGroup [2,1], kernarg preload of 11
dwords). The fast path is inserted at the kernarg-preload entry (label_Preload_Offset_Start, code offset 0x100); the code
behind it is untouched. strict=1 is the default here: round 7's preshuffled generic schedule (d3) exists only for K=1280,
so no generic path can consume the preshuffled weights at K=2048 and every guard failure traps (s_trap 2); a passing
run therefore proves the fast path ran for every workgroup.

s5120 additions (defaults reproduce the s4096b emitter at the new size):
  m, k        problem size (5120, 2048). nb: weight register buffers (default K/256: v[128:255] for 8 K tiles, no reuse).
  LDS layout  with cs=1 sp=1 each K tile's activations take 8 KB at 0x2000 + 8 KB*t (panels in 0x0000-0x1fff, 72 KB);
              otherwise the generated 20 KB stage per K tile (8 x 20 KB = 160 KB).
  lgp=1       mfma-lds-interleave: scales first, then the activation quarters in MFMA order; one partial lgkmcnt wait
              before each MFMA (FlyDSL).  lrp=1|2: K tile t+1's vmcnt wait, barrier and LDS reads before all (1) or
              between the first and last two (2) of tile t's MFMAs.
  lb=N bo=pre|post  activation-lookahead: only activation K tiles 0..N-1 in the prologue, tile t+N issued at tile t's
              wait (before/after it).
  preload=12  preload dwords 4-15 (sizes, weight / MXSA / activation / token-scale addresses; dwords 0-3 loaded and
              guarded after the kernarg wait); ppre=1: scale panels before the kernarg wait; bpre=N: activation tiles too;
              pord: their order. bfirst=1: before the early weight tiles.
  stamp=1     diagnostic: s_memrealtime at the arrival of weight tile 0 / scale panels / activation tile 0 (tstamp ours8).
  Diagnostics (wrong output): brot=1 activation K offset rotated by (wg/8)%8 (L2 channel spread); xpf=1 cooperative L2
              warm-up of X (and token scales, xpfs) at entry (preload=12); bvg=1 activations into dummy VGPRs instead
              of LDS-DMA; units=U grid=G: G WGs of U K tiles each (work spread over more CUs, no reduction; activation
              K tile (U*wg+t)%8); xchg=1 split-K exchange chain (partial store, release, atomic, reload) before the store.
  help=T grid=256  L2 prefetch helpers: WGs 160..255 load weight K tiles T.. of their XCD's tiles (data discarded);
              hpol: their cache policy.

Data layouts (validated in round 7, patch_dtv_w2.py): weights preshuffled COL16_4R16 (aiter shuffle_weight(W,(16,16)))
straight to VGPRs; activations (B = X) and both scale tensors through LDS with the generated kernel's DTL loads,
swizzles and LDS read offsets (formulas below are the generated code's, in closed form); MFMA v_mfma_scale 16x16x128.

Keys (defaults reproduce round-7 d3lfehrab):
  waves=2|1   2: 128 WGs x 2 waves (32 weight rows per WG, FlyDSL w1x2). 1: 256 WGs x 1 wave (16 weight rows per WG,
              FlyDSL t32x16 w1x1): the wave loads the whole activation tile itself, no barriers. Launch: block 64,
              grid 256, numWG = skGrid = skTiles = 256 (no generic fallback for this launch geometry: fallback traps).
  pre=0..5    weight K tiles issued from the preloaded kernargs before the kernarg wait (kernarg-preload-loads).
  la=3        weight register lookahead in K tiles (FlyDSL bd3).
  post=a      prologue order after the kernarg wait: 'a' = remaining early weight tiles, then all B/scale tiles.
  strict=1    fallback traps (s_trap 2): proves the fast path ran.     force=1: guards always fail (fallback test).
  neg=N|W     N: accumulators rotated in the store (must fail). W: poisoned store (must fail: the fast store ran).
  nops=1      keep round-7's s_nop 7 x2 + s_nop 3 after the last MFMA.
  aw=pre|post weight tile t+la issued before (round 7) or after (FlyDSL) the vmcnt wait of the tile it overlaps.
  preload=0   no kernarg preload (the preload costs ~0.1 us of launch latency on MI350X): the kernel entry (offset 0)
              s_loads the 11 preload dwords and all kernel arguments the fast path needs, waits once, and enters the
              fast path with the preload register layout (WG ids moved to s13-s15); 'pre' weight tiles then issue
              after that one SMEM round trip.
  cs=1        AIHPBLAS-5999-compact-scales: weight scales read from the compact 32x32-block tensor SW[M/32, K/32] (bind
              layout pc); the WG's 40-byte row is loaded once into an LDS panel (one dword LDS-DMA, 10 lanes) and each
              K tile reads one unaligned ds_read_b64 per lane at 8t + lane/16 (byte 0: K half 0, byte 4: K half 1).
              Expanded layout (aiter shuffle_scale): chunk (group, tile) byte = 64*kb_lo + 4*r_lo + 2*kb_hi + r_hi.
  sp=1        scale-preload of the token (activation) scales: the whole-K 1280-byte panel of the 32-token group in
              two LDS-DMA loads at the start instead of one per K tile.
  st=nt|plain|lds result stores non-temporal (round 7, as the generated kernel's NTD4), plain (FlyDSL), or lds: plain
              16-byte stores of whole 32-byte token rows after staging the tile in LDS (FlyDSL store_tile).
  a1=1        alpha = 1.0 added to the launch guards; the store skips the alpha multiply and the +0.0.
  vacc=1      accumulators in VGPRs v[24:31] (FlyDSL): first MFMAs take C = 0, no accvgpr writes/reads.
  wnt=0       weight loads without nt.  wpol=POL: weight-load cache-policy bits (default nt; e.g. nt_sc1, sc0_sc1_nt).
  ord=LIST    post-wait issue order (comma list of P, B<t>, A<t>; '+'-separated in key=value form), e.g.
              P+B0+A3+B1+A4+B2+B3+B4: weight tiles listed here are not issued again in the K loop.
  dno=A|B|AB  diagnostic (wrong output): drop the weight loads (A), the activation + scale loads (B), or both;
              waits are recomputed for the remaining loads.
  pa=N        weight K tiles issued right after the kernarg wait, before the launch guards (round 7's placement;
              tiles pre..pre+N-1).
  bpol=POL    activation LDS-DMA load cache-policy bits (default none).
  preload=14  14-dword kernarg preload (1 wave only; max user SGPRs): the activation address (dwords 12-13) is in s14:15
              at entry, WG id in s16. bpre=N: activation K tiles 0..N-1 issued before the kernarg wait. bfirst=1: they
              go out ahead of the early weight tiles.
  empty=1     diagnostic: s_endpgm at the fast-path entry (launch overhead of this descriptor; wrong output).
  lds=N, vg=N diagnostic descriptor overrides (LDS bytes, VGPR count).
"""
import re
import sys

src, dst = sys.argv[1:3]
O = dict(waves='2', pre='0', la='3', post='a', strict='1', force='0', neg='', nops='1', aw='pre', empty='0', lds='', vg='',
         preload='1', cs='0', sp='0', st='nt', a1='0', vacc='0', wnt='1', bpre='0', bfirst='0', wpol='nt', bpol='', pa='0', ord='', dno='',
         m='5120', k='2048', nb='', lb='', bo='post', stamp='0', ppre='0', pord='', brot='0', lrp='0', lgp='0', xpf='0', xpfs='1', units='', grid='', help='', hpol='', xchg='0', b20='0', kofs='0', nkt='', xmode='', nc='160', fbase='0x10000', plim='200000', pearly='', xnop='0', xexit='0', nomf='0', krot='0', bvg='0', agate='0', agsel='all', bramp='', prio='', wprio='', early='', ldw='0', ldla='')
for kv in sys.argv[3:]:
    k, v = kv.split('=', 1)
    assert k in O, k
    O[k] = v
WAVES, PRE, LA = int(O['waves']), int(O['pre']), int(O['la'])
CS, SP = O['cs'] == '1', O['sp'] == '1'
PL14 = O['preload'] == '14'
PL12 = O['preload'] == '12'   # preload dwords 4..15 (sizes, weight / MXSA / activation / token-scale addresses)
BPRE = int(O['bpre'])
PPRE = O['ppre'] == '1'       # scale panels issued before the kernarg wait (preload=12)
assert not BPRE or ((PL14 or PL12) and CS and SP), 'bpre needs preload=14|12 and both scale panels (per-tile scale loads need kernargs)'
assert not PPRE or (PL12 and CS and SP)
assert not PL14 or WAVES == 1
WG = 's16' if PL14 else 's13'   # workgroup id x (system SGPR after the user SGPRs)
assert PRE <= LA, 'pre (weight tiles before the kernarg wait) must not exceed the lookahead la'
MM, KB = int(O['m']), int(O['k'])          # hipBLASLt M (weight rows), K bytes per weight row
NTK = KB // 256                            # K tiles of the problem
UNITS = int(O['units'] or 0)               # diagnostic: K tiles per WG (wrong output; see docstring)
KO = int(O['kofs'])                        # first K tile of the WG (asymmetric split: consumers kofs=2)
NT = UNITS or int(O['nkt'] or NTK - KO)    # K tiles per WG
# xmode=c|p (shortk asymmetric-split-exchange, beyond FlyDSL): 4-wave launch (block 256), wave pair h = wave / 2.
#   c: consumer WGs 0..NC-1, tile = wg, K tiles kofs.. (nkt), waves 2-3 exit; after the last MFMA they poll the producer's
#      partial (data-flag exchange as m128c: zero-invariant StreamK flags buffer, stored + 1 saturating, reset after read),
#      add it and store the output. WGs >= NC branch to label_P_entry (the producer block stitched in by stitch.py).
#   p: producer WGs NC..255: XCD x = wg % 8, p = (wg - NC) / 8; p < 8: pair h computes tile x + 8 (2p + h), else pair 0
#      computes tile x + 8 (16 + p - 8) (pair 1 exits); K tiles 0..nkt-1; encoded partial store, no output.
#   Slot of (tile, wave): flags + fbase + tile * 4096 + wave * 2048 + lane * 32 (8 FP32 accumulators per lane).
XM = O['xmode']; PAIR = XM in ('c', 'p'); NC = int(O['nc']); FBASE = int(O['fbase'], 0)
assert KB % 256 == 0 and KB % 1024 == 0
# LDS: K tile t's activations at 0x2000 + t*STAGE. With both scale panels (cs=1 sp=1) the stage is just the 8 KB
# activation tile (compact layout; panels in 0x0000-0x1fff); otherwise the generated 20 KB stage with per-tile scales.
STAGE = 8192 if (CS and SP) else 20480
assert NT * STAGE + (0x2000 if STAGE == 8192 else 0) <= 163840, 'activations of the whole K must fit in LDS'
ROWS = 16 * WAVES                          # weight rows per WG
NWG = int(O['grid']) if O['grid'] else MM // ROWS
# b20=1 cu-balanced-grid (shortk): 256 two-wave WGs of 20 weight rows (M = 5120 = 256 x 20). WG w (XCD x = w % 8, i = w / 8)
# belongs to quad q = 8x + i/4 (80 rows = 5 16-row groups, all 4 WGs of a quad on one XCD), j = i % 4. Wave 0 computes
# group 5q + j (16 rows), wave 1 rows 4j..4j+3 of group 5q + 4: its other weight lanes read out of bounds (zero, no
# memory traffic) and only lanes l/16 == j store. Per CU 40 KB of weights + 64 KB of activations (was 64 + 64 KB).
B20 = O['b20'] == '1'
if B20:
    assert WAVES == 2 and CS and SP and not (PL12 or PL14 or UNITS or O['help'] or O['ldw'] == '1') and MM == 5120
    NWG = 256
if PAIR:
    NWG = 256
assert LA <= NT or UNITS, 'lookahead beyond the last K tile (weight buffers t % NB would be overwritten)'
NB = int(O['nb'] or NT)                    # weight register buffers v[128+16*(t%NB):+15] (NT <= 8: no reuse by default)
LRP, LGP = int(O['lrp']), O['lgp'] == '1'  # LDS-read prefetch placement, partial lgkmcnt waits per MFMA
LB = int(O['lb'] or NT)                    # activation K tiles issued in the prologue (rest lb ahead in the loop)
assert 128 + 16 * NB <= 256
ABUF, VOFF, VST = 128, 20, 21              # weight register buffers, weight lane offset, store offset
B1, SA1, SB1 = 70, 102, 104                # LDS-read buffer 1: activations v[70:101], weight scales v102(:103), token scales v104
ACC = 256
L = open(src).read().split('\n')
assert 'MIWT1_2' in '\n'.join(L[:400]) and 'MT32x32x256' in '\n'.join(L[:400])
sets = {m.group(1): m.group(2) for m in (re.match(r'\.set (\w+), (\S+)', l) for l in L) if m}
assert sets['vgprSerial'] == '0'

out = []
e = out.append
issued = []        # vmcnt bookkeeping: list of (tag, count) in issue order


def wait_for(tags):
    pos, last = 0, 0
    for tag, c in issued:
        pos += c
        if tag in tags:
            last = pos
    n = pos - last
    return min(n, 63)  # more than 63 younger loads: vmcnt(63) still implies the target retired (in-order vmcnt)


# ---------------- entry: guards on preloaded kernargs, nothing issued yet ----------------
FB = 'label_FP_Fallback'
e(f'/* ===== s5120 fast path: {" ".join(f"{k}={v}" for k, v in O.items())} ===== */')
LDW, IN_LOADER = O['ldw'] == '1', False
if LDW:  # activation-loader waves (beyond FlyDSL): waves 2-3 of a 4-wave WG load all activations and scale panels
    assert WAVES == 2 and CS and SP and not PL12 and not PL14
    e('v_lshrrev_b32 v5, 6, v0')
    e('s_nop 1')
    e('v_readfirstlane_b32 s95, v5')
    e('s_cmp_ge_u32 s95, 2')
    e('s_cbranch_scc1 label_loader // waves 2-3: activation loaders')
if O['empty'] == '1':
    e('s_endpgm // diagnostic: empty kernel')
if XM == 'c':  # pair index h (s98) and the pair-local thread id (v0 &= 127) for both roles; producers branch away
    assert WAVES == 2 and CS and SP and not (PL12 or PL14 or UNITS or B20 or LDW or O['help'])
    e('v_lshrrev_b32 v5, 7, v0'); e('s_nop 1'); e('v_readfirstlane_b32 s98, v5 // wave pair h'); e('v_and_b32 v0, 127, v0 // pair-local thread id')
    e(f's_cmp_ge_u32 {WG}, {NC}'); e('s_cbranch_scc1 label_P_entry // producer WGs')
    e('s_cmp_eq_u32 s98, 0'); e('s_cbranch_scc0 label_x_exit // consumer: waves 2-3 idle')
    if O['xexit'] == '1':
        e('s_endpgm // diagnostic: consumers exit (producer-only time)')
    e(f's_mov_b32 s96, {WG} // tile'); e('s_mov_b32 s97, 0 // pair LDS offset')
elif XM == 'p':
    assert WAVES == 2 and CS and SP and NC % 8 == 0 and (256 - NC) % 8 == 0
    e('label_P_entry:')
    if O['xexit'] == '1':
        e('s_endpgm // diagnostic: producers exit (consumer-only time)')
    e(f's_sub_u32 s94, {WG}, {NC}'); e('s_lshr_b32 s94, s94, 3 // p'); e(f's_and_b32 s95, {WG}, 7 // XCD x')
    e('s_cmp_lt_u32 s94, 8'); e('s_cbranch_scc0 label_x_single')
    e('s_lshl_b32 s94, s94, 1'); e('s_add_u32 s94, s94, s98 // 2p + h'); e('s_branch label_x_tile')
    e('label_x_single:'); e('s_cmp_eq_u32 s98, 0'); e('s_cbranch_scc0 label_x_exit'); e('s_add_u32 s94, s94, 8 // 16 + p - 8')
    e('label_x_tile:'); e('s_lshl_b32 s94, s94, 3'); e('s_add_u32 s96, s94, s95 // tile x + 8 i')
    e(f's_mul_i32 s97, s98, {0x2000 + NT * 0x2000} // pair LDS offset')
TRG = 's96' if PAIR else WG   # row-tile register
# krot=1 k-order-rotation (shortk, beyond FlyDSL): WG w computes its K tiles in the order (t + r) % 8, r = (w / 8) % 8, so
# concurrent weight streams of different WGs (16-row groups 32 KB apart) read different 4 KB K-tile offsets (DRAM channel
# spread) and the WGs of one XCD read different activation K tiles at a time. Not bitwise equal to production (FP32
# accumulation order of the K tiles differs per WG); deterministic. s96 = r, s[98:99] = weight base, s[58:59] = X base.
KROT = O['krot'] == '1'
if KROT:
    assert not (PAIR or B20 or UNITS or KO or PL12 or PL14 or LDW or O['bpre'] != '0') and NT == 8 and CS and SP
if O['prio']:
    e(f"s_setprio {O['prio']} // weight-issuing path at high priority")
e('s_mov_b32 s92, 0')
EG = (('s2', MM), ('s3', 32), ('s4', 1), ('s5', KB)) if PL12 else \
    (('s2', 1), ('s6', MM), ('s7', 32), ('s8', 1), ('s9', KB), ('s4', '0x40010001'), ('s5', NWG))
for reg, val in EG:
    e(f's_xor_b32 s94, {reg}, {val}')
    e('s_or_b32 s92, s92, s94')
e('s_cmp_eq_u32 s92, 0')
e(f's_cbranch_scc0 {FB}_Pre // preloaded args differ: generic code, nothing issued')
HELP = O['help'] != ''
NTILE = MM // ROWS
if HELP:
    # L2 prefetch helpers (beyond FlyDSL): WGs NTILE..NWG-1 run on otherwise idle CUs and load the weight K tiles
    # help.. of the tiles computed on their XCD (wg % 8) with normal (L2-allocating) loads, data discarded, so the
    # consumer WGs' own loads of those tiles hit in L2. Helper h of an XCD serves that XCD's tiles i = h (mod NH).
    T0 = int(O['help'])
    NH = (NWG - NTILE) // 8
    assert WAVES == 2 and NH >= 1 and (NWG - NTILE) % 8 == 0 and NTILE % 8 == 0
    e(f's_cmp_lt_u32 s13, {NTILE}')
    e('s_cbranch_scc1 label_consumer')
    e(f's_sub_u32 s94, s13, {NTILE}')
    e('s_lshr_b32 s94, s94, 3 // helper index h within the XCD')
    e('s_and_b32 s95, s13, 7 // XCD')
    e('v_lshrrev_b32 v20, 6, v0')
    e(f'v_mul_u32_u24 v20, {16 * KB}, v20 // wave * 16 rows * K')
    e('v_and_b32 v100, 63, v0')
    e('v_lshrrev_b32 v101, 4, v100')
    e('v_and_b32 v100, 15, v100')
    e('v_lshlrev_b32 v100, 4, v100')
    e('v_lshl_add_u32 v20, v101, 8, v20')
    e('v_add_u32 v20, v20, v100 // + 256*(lane/16) + 16*(lane%16)')
    e(f's_mov_b32 s90, {MM * KB}')
    e('s_mov_b32 s91, Srd127_96')
    HP = O['hpol'].replace('_', ' ')
    for i in range(0, NTILE // 8, NH):
        # consumer tile c = xcd + 8 * (h + i) (if h + i < NTILE / 8)
        e(f's_add_u32 s92, s94, {i}')
        e(f's_cmp_lt_u32 s92, {NTILE // 8}')
        e(f's_cbranch_scc0 label_help_done')
        e('s_lshl_b32 s92, s92, 3')
        e('s_add_u32 s92, s92, s95 // consumer tile')
        e(f's_mul_i32 s92, s92, {ROWS * KB}')
        e('s_add_u32 s88, s10, s92')
        e('s_addc_u32 s89, s11, 0')
        for t in range(T0, NTK):
            e(f's_mov_b32 s93, {4096 * t}')
            for q in range(4):
                e(f'buffer_load_dwordx4 v[{128 + 4 * q}:{131 + 4 * q}], v20, s[88:91], s93 offen offset:{1024 * q} {HP}'.rstrip())
    e('label_help_done:')
    e('s_waitcnt vmcnt(0)')
    e('s_endpgm')
    e('label_consumer:')
# kernel arguments (same registers as the stock preload code; kernarg pointer copy in s[86:87], +0x10 common args)
K0, K1 = (58, 59) if PL12 else (86, 87)   # kernarg pointer copy (preload=12: s[86:87] is the SX SRD before the wait)
KP = f's[{K0}:{K1}]'
KLOADS = [f's_add_u32 s{K0}, s0, 0x10', f's_addc_u32 s{K1}, s1, 0', f's_load_dword s23, {KP}, 28',
          f's_load_dwordx16 s[24:39], {KP}, 32', f's_load_dwordx16 s[40:55], {KP}, 96',
          f's_load_dwordx8 s[68:75], {KP}, 160 // scaleA/B, SAV, bias pointers (guarded zero)',
          f's_load_dword s67, {KP}, 208 // activation type (guarded zero)']
if PL12:
    # preloaded s2..s13 = dwords 4..15: M, N, batch, K, A address, MXSA address, X address, SX address; WG id in s14.
    # Move them to the stock preload positions (s6 M, s9 K, s[10:11] A, s12 MXSA lo, s13 WG) and the SRD bases.
    out.extend(['s_mov_b64 s[76:77], s[10:11] // X (activations) -> B SRD base', 's_mov_b64 s[80:81], s[8:9] // MXSA base',
                's_mov_b64 s[84:85], s[12:13] // SX (token scales) base', 's_mov_b64 s[10:11], s[6:7] // A address',
                's_mov_b32 s12, s8 // MXSA lo', 's_mov_b32 s9, s5 // K', 's_mov_b32 s6, s2 // M', 's_mov_b32 s13, s14 // WG id',
                's_load_dwordx2 s[2:3], s[0:1], 0 // dwords 0-3 (gemm count, WGM word, numWG): guarded after the wait', 's_load_dwordx2 s[4:5], s[0:1], 8'])
    if O['xpf'] == '1':
        # cooperative L2 warm-up of the shared activations: the 40 waves of an XCD (wg % 8) each touch 16 of the 512
        # 128-byte lines of X with one dword load (data discarded), so each line gets ~1 L2 miss instead of 20
        # concurrent hit-on-miss requests later; the first WG of each XCD also touches the 16 lines of the token scales.
        out.extend([f's_mov_b32 s78, {32 * KB} // X bytes (re-bounded below)', 's_mov_b32 s79, Srd127_96',
                    f's_mov_b32 s86, {KB}', 's_mov_b32 s87, Srd127_96',
                    'v_lshrrev_b32 v5, 6, v0 // wave', 's_lshr_b32 s94, s13, 3 // WG index within its XCD',
                    'v_lshl_add_u32 v5, s94, 1, v5 // q = 2*(wg/8) + wave', 'v_and_b32 v6, 15, v0',
                    'v_lshl_add_u32 v6, v5, 4, v6 // 16 q + lane%16', 'v_and_b32 v6, 0x1ff, v6',
                    'v_lshlrev_b32 v6, 7, v6 // line * 128', 's_mov_b64 exec, 0xffff',
                    'buffer_load_dword v5, v6, s[76:79], 0 offen // L2 warm-up: X'])
        n = 1
        if O['xpfs'] == '1':
            out.extend(['s_cmp_eq_u32 s94, 0', 's_cbranch_scc0 label_xpf_skip', 'v_and_b32 v6, 15, v0', 'v_lshlrev_b32 v6, 7, v6',
                        'buffer_load_dword v5, v6, s[84:87], 0 offen // L2 warm-up: token scales', 'label_xpf_skip:'])
        out.append('s_mov_b64 exec, -1')
        issued.append((('X',), n))
EARLY_AT = None
if O['early'] == 'pre':  # scale panels issued at entry, ahead of the early weight tiles (inserted below)
    assert PL12
    EARLY_AT = (len(out), len(issued))
if O['preload'] != '0':
    out.extend(KLOADS)
# weight SRD s[88:91] from the preloaded A address: base + wg*ROWS*K, bounded by SizeI*K
if B20:  # s96 = group g_w of this wave, s97 = store exec shift (64: all lanes), s99 = OOB add for the other weight lanes
    e('v_lshrrev_b32 v5, 6, v0'); e('s_nop 1'); e('v_readfirstlane_b32 s98, v5 // wave')
    e(f's_and_b32 s95, {WG}, 7 // XCD x'); e(f's_lshr_b32 s94, {WG}, 3 // i'); e('s_and_b32 s97, s94, 3 // j')
    e('s_lshr_b32 s94, s94, 2'); e('s_lshl_b32 s95, s95, 3'); e('s_add_u32 s94, s94, s95 // quad q = 8x + i/4')
    e('s_mul_i32 s96, s94, 5 // 5q'); e('s_lshl_b32 s99, s97, 4 // 16j'); e('s_cmp_eq_u32 s98, 0')
    e('s_cselect_b32 s95, s97, 4 // wave 0: group 5q + j, wave 1: 5q + 4'); e('s_cselect_b32 s97, 64, s99')
    e('s_cselect_b32 s99, 0, 0x40000000'); e('s_add_u32 s96, s96, s95 // g_w')
    e(f's_mul_i32 s94, s96, {16 * NT * 256} // g_w * 16 rows * K')
else:
    e(f's_mul_i32 s94, {TRG}, {ROWS * (NT if UNITS else NTK) * 256} // tile * rows * K (units: wg * waves * units * 4 KB)')
    if KO:
        e(f's_add_u32 s94, s94, {KO * 4096} // first K tile {KO}')
e('s_add_u32 s88, s10, s94')
e('s_addc_u32 s89, s11, 0')
if KROT:
    e('s_mov_b64 s[98:99], s[88:89] // weight base of the tile (K tile 0)'); e(f's_bfe_u32 s96, {WG}, 0x30003 // r = (wg / 8) % 8')
e('s_mul_i32 s90, s6, s9 // SizeI * K')
e('s_sub_u32 s90, s90, s94')
e('s_cselect_b32 s90, 0, s90 // clamp (borrow)')
e('s_mov_b32 s91, Srd127_96')
# weight lane offset
if WAVES == 2 and not B20:
    e(f'v_lshrrev_b32 v{VOFF}, 6, v0')
    e(f'v_mul_u32_u24 v{VOFF}, {16 * (NT if UNITS else NTK) * 256}, v{VOFF} // wave * 16 rows * K')
else:
    e(f'v_mov_b32 v{VOFF}, 0')
e('v_and_b32 v100, 63, v0')
e('v_lshrrev_b32 v101, 4, v100')
e('v_and_b32 v100, 15, v100')
e('v_lshlrev_b32 v100, 4, v100')
e(f'v_lshl_add_u32 v{VOFF}, v101, 8, v{VOFF}')
e(f'v_add_u32 v{VOFF}, v{VOFF}, v100 // + 256*(lane/16) + 16*(lane%16)')
if B20:  # wave 1: weight lanes of rows other than 4j..4j+3 read out of bounds (zero rows, no traffic)
    e('v_and_b32 v101, 12, v0'); e('v_lshlrev_b32 v101, 2, v101 // 16 * (lane%16 / 4)')
    e('v_cmp_ne_u32 vcc, s97, v101'); e('v_mov_b32 v102, s99'); e('v_cndmask_b32 v101, 0, v102, vcc'); e(f'v_add_u32 v{VOFF}, v{VOFF}, v101')


def dtv(t):
    if 'A' in O['dno']:
        return [f'/* diagnostic: weights K tile {t} not loaded */']
    issued.append((('A', t), 4))
    r = ABUF + 16 * (t % NB)
    if KROT:
        return [f'/* weights K tile (t + r) % 8, t = {t} -> v[{r}:{r + 15}] */', f's_add_u32 s97, s96, {t}', 's_and_b32 s97, s97, 7',
                's_lshl_b32 s97, s97, 12', 's_add_u32 s88, s98, s97', 's_addc_u32 s89, s99, 0'] + \
            [f'buffer_load_dwordx4 v[{r + 4 * q}:{r + 4 * q + 3}], v{VOFF}, s[88:91], 0 offen offset:{1024 * q}{(" " + O["wpol"].replace("_", " ")) if O["wnt"] == "1" else ""}'
             for q in range(4)]
    return [f'/* weights K tile {t} -> v[{r}:{r + 15}] */'] + \
        [f'buffer_load_dwordx4 v[{r + 4 * q}:{r + 4 * q + 3}], v{VOFF}, s[88:91], 0 offen offset:{1024 * q}{(" " + O["wpol"].replace("_", " ")) if O["wnt"] == "1" else ""}'
         for q in range(4)] + ['s_add_u32 s88, s88, 4096', 's_addc_u32 s89, s89, 0']


if O['bfirst'] != '1':
    for t in range(PRE):
        out.extend(dtv(t))
if O['early'] == 'post':  # scale panels issued right after the early weight tiles, before the per-lane setup
    assert PL12
    EARLY_AT = (len(out), len(issued))

# ---------------- per-lane setup (independent of kernargs once strides are guarded constants) ----------------
# B global-read offsets for wave role w (2 waves: own wave; 1 wave: both roles):
#   lane = serial%64, col = lane%8, row = lane/8; colA = col ^ (((row>>1)&1)<<2);
#   colB = (((colA&3) + 2*(w&1)) & 3) + (colA&4); off = 16*colB + (8w + row)*K
ROLES = [None] if WAVES == 2 else [0, 1]
BOFF = {None: 7, 0: 7, 1: 11}       # v7 (own / role 0), v11 (role 1)
e('v_and_b32 v100, 63, v0 // lane')
e('v_and_b32 v101, 7, v100 // col')
e('v_lshrrev_b32 v102, 3, v100 // row')
e('v_bfe_u32 v103, v100, 4, 1 // (row>>1)&1')
e('v_lshlrev_b32 v103, 2, v103')
e('v_xor_b32 v101, v101, v103 // colA = col ^ 4*((row>>1)&1)')
e('v_and_b32 v103, 4, v101 // colA & 4')
for w in ROLES:
    reg = BOFF[w]
    if w is None:
        e('v_lshrrev_b32 v104, 6, v0 // wave')
    else:
        e(f'v_mov_b32 v104, {w} // wave role')
    e('v_and_b32 v105, 1, v104')
    e('v_lshlrev_b32 v105, 1, v105 // rotation 2*(w&1)')
    e('v_and_b32 v106, 3, v101')
    e('v_add_u32 v106, v106, v105')
    e('v_and_b32 v106, 3, v106')
    e('v_add_u32 v106, v106, v103 // colB')
    e('v_lshl_add_u32 v105, v104, 3, v102 // 8w + row')
    e(f'v_mul_u32_u24 v105, {KB}, v105')
    e(f'v_lshl_add_u32 v{reg}, v106, 4, v105 // B GR offset (role {w})')
# B LDS-read offsets (wave independent): lane16 = lane%16, grp = lane/16, fin = (grp + 2*(lane16>>3)) & 3,
#   c0 = fin + 4*((lane16>>1)&1), c1 = c0 ^ 4, off = 16*c + 128*lane16 + 8192
e('v_and_b32 v101, 15, v0 // lane16')
e('v_bfe_u32 v102, v0, 4, 2 // grp')
e('v_lshrrev_b32 v103, 3, v101')
e('v_lshl_add_u32 v102, v103, 1, v102')
e('v_and_b32 v102, 3, v102 // fin')
e('v_bfe_u32 v103, v101, 1, 1')
e('v_lshl_or_b32 v102, v103, 2, v102 // c0')
e('v_xor_b32 v103, 4, v102 // c1')
e('v_lshlrev_b32 v104, 7, v101')
e('v_add_u32 v104, 0x2000, v104')
e('v_lshl_add_u32 v8, v102, 4, v104 // B LR offset 0')
e('v_lshl_add_u32 v10, v103, 4, v104 // B LR offset 1')
if PAIR:
    e('v_add_u32 v8, s97, v8'); e('v_add_u32 v10, s97, v10 // + pair LDS offset')
# scale global-read offsets: (serial/16)*span + 16*(serial%16) (only serial < 16 are in the 256-B window)
e('v_lshrrev_b32 v12, 4, v0')
e(f'v_mul_u32_u24 v12, {KB}, v12')
e('v_and_b32 v101, 15, v0')
e('v_lshl_add_u32 v12, v101, 4, v12 // MXSA/MXSB GR offset')
# scale LDS-read offsets: A (weights) 0x4000 + wave byte + 4*lane; B (tokens) 0x4800 + 4*lane
e('v_and_b32 v101, 63, v0')
e('v_lshlrev_b32 v101, 2, v101')
if WAVES == 2:
    e('v_bfe_u32 v13, v0, 6, 1 // wave byte')
else:
    e(f's_and_b32 s95, {WG}, 1 // wave byte = wg % 2 (16-row half of the 32-row scale group)')
    e('v_mov_b32 v13, s95')
e('s_mov_b32 s94, 0x4000')
e('v_add3_u32 v13, v13, v101, s94 // MXSA LR offset')
e('v_add_u32 v16, 0x4800, v101 // MXSB LR offset')
if CS:  # compact panel at 0x1000 + 0x100*wave (stage 0's unused weight region); LR = panel + lane/16
    e('v_bfe_u32 v13, v0, 4, 2 // lane/16')
    if WAVES == 2:
        e('v_lshrrev_b32 v101, 6, v0')
        e('v_lshl_add_u32 v13, v101, 8, v13 // + 0x100*wave')
    e('v_add_u32 v13, 0x1000, v13 // compact MXSA LR offset')
    if PAIR:
        e('v_add_u32 v13, s97, v13')
    e('v_and_b32 v14, 63, v0')
    e('v_lshlrev_b32 v14, 2, v14 // compact MXSA GR offset 4*lane (K/128 lanes in range)')
if SP:  # token-scale panel at 0x800*wave; LR = panel + 4*lane (+256 t)
    e('v_and_b32 v101, 63, v0')
    e('v_lshlrev_b32 v16, 2, v101')
    if WAVES == 2:
        e('v_lshrrev_b32 v101, 6, v0')
        e('v_lshl_add_u32 v16, v101, 11, v16 // + 0x800*wave')
    if PAIR:
        e('v_add_u32 v16, s97, v16')
    e('v_and_b32 v15, 63, v0')
    e('v_lshlrev_b32 v15, 4, v15 // MXSB panel GR offset 16*lane')
# store offset: ((lane%16)*M + rowbase + 4*(lane/16)) * 2
e(f'v_and_b32 v{VST}, 15, v0')
e(f'v_mul_u32_u24 v{VST}, {MM}, v{VST}')
e('v_bfe_u32 v101, v0, 4, 2')
e('v_lshlrev_b32 v101, 2, v101')
if B20:
    e('s_lshl_b32 s95, s96, 4 // row base 16 g_w')
else:
    if WAVES == 2:
        e('v_lshrrev_b32 v102, 6, v0')
        e('v_lshl_add_u32 v101, v102, 4, v101 // + 16*wave')
    e(f's_sub_u32 s95, {TRG}, {MM // ROWS} // units diag: WGs past the tiles store over tile wg - tiles')
    e(f's_cselect_b32 s95, {TRG}, s95')
    e(f's_mul_i32 s95, s95, {ROWS}')
e('v_add_u32 v101, s95, v101')
e(f'v_add_lshl_u32 v{VST}, v{VST}, v101, 1 // store byte offset')
# LDS write bases (B role w: 0x2000 + 1024w; scales 0x4000/0x4800 + 1024*wave)
if WAVES == 2:
    e('v_lshrrev_b32 v101, 6, v0')
    e('s_nop 1 // VALU write -> readfirstlane')
    e('v_readfirstlane_b32 s93, v101')
    e('s_lshl_b32 s93, s93, 10')
else:
    e('s_mov_b32 s93, 0')
e('s_add_u32 s66, s93, 0x2000 // LWB B (own role)')
if PAIR:
    e('s_add_u32 s66, s66, s97 // + pair LDS offset')
e('s_add_u32 s65, s93, 0x4000 // LWB MXSA')
e('s_add_u32 s64, s93, 0x4800 // LWB MXSB')

def bs(t):
    """B + scales of K tile t into stage t (generated DTL loads; one wave role or both)."""
    if 'B' in O['dno'] or (LDW and not IN_LOADER):
        return [f'/* diagnostic: activations K tile {t} not loaded */']
    body = [f'/* B + scales K tile {t} -> stage {t} */']
    if KROT:
        body += [f's_add_u32 s97, s96, {t}', 's_and_b32 s97, s97, 7', 's_lshl_b32 s97, s97, 8 // activation K tile (t + r) % 8',
                 's_add_u32 s76, s58, s97', 's_addc_u32 s77, s59, 0']
    n = 0
    for w in ROLES:
        base = 's66' if w is None else f'{0x2000 + 1024 * w}'
        v = BOFF[w]
        for mo, off, so in ((0, 0, '0'), (3968, 128, '0'), (2048, 0, 's56'), (6016, 128, 's56')):
            if w is None:
                body.append(f's_add_u32 m0, s66, {t * STAGE + mo}')
            else:
                body.append(f's_mov_b32 m0, {0x2000 + 1024 * w + t * STAGE + mo}')
            if O['bvg'] == '1':  # diagnostic (wrong output): same activation bytes into dummy VGPRs instead of LDS-DMA
                body.append(f'buffer_load_dwordx4 v[240:243], v{v}, s[76:79], {so} offen offset:{off}')
            else:
                body.append(f'buffer_load_dwordx4 v{v}, s[76:79], {so} offen offset:{off}{(" " + O["bpol"].replace("_", " ")) if O["bpol"] else ""} lds')
            n += 1
    if not CS:
        body += [f's_add_u32 m0, s65, {t * STAGE}', 'buffer_load_dwordx4 v12, s[80:83], 0 offen offset:0 lds // MXSA']
        n += 1
    if not SP:
        body += [f's_add_u32 m0, s64, {t * STAGE}', 'buffer_load_dwordx4 v12, s[84:87], 0 offen offset:0 lds // MXSB']
        n += 1
    if UNITS:  # diagnostic: activation K tile (UNITS*wg + t + 1) % 8 next
        body += [f's_add_u32 s57, s57, 1', 's_and_b32 s57, s57, 7', 's_lshl_b32 s76, s57, 8', 's_add_u32 s76, s58, s76', 's_addc_u32 s77, s59, 0']
    else:
        if not KROT:
            body += ['s_add_u32 s76, s76, 256', 's_addc_u32 s77, s77, 0']
    if not CS:
        body += ['s_add_u32 s80, s80, 256', 's_addc_u32 s81, s81, 0']
    if not SP:
        body += ['s_add_u32 s84, s84, 256', 's_addc_u32 s85, s85, 0']
    issued.append((('BS', t), n))
    return body



PANEL = set()


def panels():
    global PANEL
    if not (CS or SP) or 'B' in O['dno'] or (LDW and not IN_LOADER):
        return []
    o, n = [], 0
    if CS:
        o.extend(['s_lshr_b32 s94, s93, 2 // 0x100*wave'] + (['s_add_u32 s94, s94, s97'] if PAIR else []) + ['s_add_u32 m0, s94, 0x1000',
                  f'buffer_load_dword v14, s[80:83], 0 offen offset:0 lds // compact MXSA panel ({KB // 32} B)'])
        n += 1
    if SP:
        o.extend(['s_lshl_b32 s94, s93, 1 // 0x800*wave'] + (['s_add_u32 s94, s94, s97'] if PAIR else []) + ['s_mov_b32 m0, s94'])
        for off in range(0, KB, 1024):
            o.append(f'buffer_load_dwordx4 v15, s[84:87], 0 offen offset:{off} lds // MXSB panel bytes {off}-{min(off + 1024, KB) - 1}')
            n += 1
    issued.append((('P',), n))
    PANEL = {('P',)}
    return o


EARLY_DONE = False
if EARLY_AT:  # early-scale-panels: SRDs, wave LDS base and lane offsets computed inline, then both panel loads
    o0, i0 = EARLY_AT
    sv_out, sv_iss = out[o0:], issued[i0:]
    del out[o0:], issued[i0:]
    e(f's_lshr_b32 s94, {WG}, {0 if WAVES == 2 else 1}')
    e(f's_mul_i32 s94, s94, {KB // 32} // compact row (K/32 bytes)')
    e('s_add_u32 s80, s80, s94')
    e('s_addc_u32 s81, s81, 0')
    e(f's_mov_b32 s82, {KB // 32}')
    e('s_mov_b32 s83, Srd127_96')
    e(f's_mov_b32 s86, {KB}')
    e('s_mov_b32 s87, Srd127_96')
    if WAVES == 2:
        e('v_lshrrev_b32 v5, 6, v0')
        e('s_nop 1')
        e('v_readfirstlane_b32 s93, v5')
        e('s_lshl_b32 s93, s93, 10 // 1024*wave')
    else:
        e('s_mov_b32 s93, 0')
    e('v_and_b32 v14, 63, v0')
    e('v_lshlrev_b32 v15, 4, v14 // MXSB panel GR offset 16*lane')
    e('v_lshlrev_b32 v14, 2, v14 // compact MXSA GR offset 4*lane')
    out.extend(panels())
    out.extend(sv_out); issued.extend(sv_iss)
    EARLY_DONE = True
if PL12:  # all SRDs from the preloaded addresses, before the kernarg wait
    e(f's_mov_b32 s78, {31 * KB + 256} // 31*K + 256')
    e('s_mov_b32 s79, Srd127_96')
    e(f's_mov_b32 s56, {16 * KB} // B +16 rows soffset')
if PL12 and not EARLY_DONE:
    e(f's_lshr_b32 s94, {WG}, {0 if WAVES == 2 else 1}')
    e(f's_mul_i32 s94, s94, {KB // 32} // compact row (K/32 bytes)')
    e('s_add_u32 s80, s80, s94')
    e('s_addc_u32 s81, s81, 0')
    e(f's_mov_b32 s82, {KB // 32}')
    e('s_mov_b32 s83, Srd127_96')
    e(f's_mov_b32 s86, {KB}')
    e('s_mov_b32 s87, Srd127_96')
if BPRE or PPRE:
    if PL14:
        e('s_mov_b64 s[76:77], s[14:15] // activation address (preloaded dwords 12-13)')
        e(f's_mov_b32 s78, {31 * KB + 256} // 31*K + 256')
        e('s_mov_b32 s79, Srd127_96')
        e(f's_mov_b32 s56, {16 * KB} // B +16 rows soffset')
    PRE_ORD = [x for x in O['pord'].split('+') if x] or ((['P'] if PPRE else []) + [f'B{t}' for t in range(BPRE)])
    PRE_SEEN = set(PRE_ORD)
    for tok in PRE_ORD:
        if tok == 'P':
            out.extend(panels())
        else:
            assert tok == f'B{len([x for x in PRE_ORD[:PRE_ORD.index(tok)] if x[0] == "B"])}', tok
            out.extend(bs(int(tok[1:])))
if O['bfirst'] == '1':
    for t in range(PRE):
        out.extend(dtv(t))

# ---------------- kernarg wait, guards ----------------
e('s_waitcnt lgkmcnt(0) // kernargs')
PA = int(O['pa'])
assert PRE + PA <= LA
for t in range(PRE, PRE + PA):
    out.extend(dtv(t))
e('s_mov_b32 s92, 0')
for k in range(68, 76):
    e(f's_or_b32 s92, s92, s{k} // no scaleA/B, SAV, bias')
e('s_or_b32 s92, s92, s67 // activation none')
# StreamK launch fields as launch_bridge sets them for this grid over the MT32x32 tiles (b20 / units grid 256: 5 and 160)
SKT = min(NWG, MM // 32) if (MM // 32) % NWG else NWG
SKI = SKT * NTK // NWG
GV = [('s28', KB), ('s32', KB), ('s52', MM), ('s45', 0), ('s38', NTK), ('s41', SKI), ('s42', NWG), ('s43', SKT)]
if PL12:
    GV += [('s2', 1), ('s4', '0x40010001'), ('s5', NWG)]
if O['a1'] == '1':
    GV.append(('s44', '0x3f800000'))
if O['force'] == '1':
    GV.append(('s42', NWG + 1))
for reg, val in GV:
    e(f's_xor_b32 s94, {reg}, {val}')
    e('s_or_b32 s92, s92, s94')
e('s_cmp_eq_u32 s92, 0')
e(f's_cbranch_scc0 {FB}')
# SRDs: B s[76:79], MXSA s[80:83] (+ 32-row group * span), MXSB s[84:87] (s86:87 kernarg copy no longer needed), D s[60:63]
if not BPRE and not PL12:
    e('s_mov_b64 s[76:77], s[24:25]')
    if KROT:
        e('s_mov_b64 s[58:59], s[24:25] // X base')
    if KO:
        e(f's_add_u32 s76, s76, {KO * 256} // activations from K tile {KO}'); e('s_addc_u32 s77, s77, 0')
    if UNITS:
        e('s_mov_b64 s[58:59], s[24:25] // X base')
        e(f's_mul_i32 s57, {WG}, {UNITS}')
        e('s_and_b32 s57, s57, 7 // first activation K tile')
        e('s_lshl_b32 s76, s57, 8')
        e('s_add_u32 s76, s58, s76')
        e('s_addc_u32 s77, s59, 0')
    e(f's_mov_b32 s78, {31 * KB + 256} // 31*K + 256')
    e('s_mov_b32 s79, Srd127_96')
    if O['brot'] == '1':  # diagnostic (wrong output): activation K tiles read 256*(wg%8) bytes further (other L2 channels)
        e(f's_bfe_u32 s94, {WG}, 0x30003 // (wg / 8) % 8: WGs of one XCD (wg % 8) get different rotations')
        e('s_lshl_b32 s94, s94, 8')
        e('s_add_u32 s76, s76, s94')
        e('s_addc_u32 s77, s77, 0')
if not PL12:
    e(f's_lshr_b32 s94, {WG}, {0 if WAVES == 2 else 1} // 32-row tile')
    e(f's_mul_i32 s94, s94, {KB} // * scale group span')
    if CS:
        e(f's_lshr_b32 s94, {"s96" if B20 else TRG}, {1 if B20 else (0 if WAVES == 2 else 1)}')
        if UNITS:
            e(f's_sub_u32 s95, s94, {MM // 32}')
            e('s_cselect_b32 s94, s94, s95 // units diag: wrap to an existing scale row')
        e(f's_mul_i32 s94, s94, {KB // 32} // compact row (K/32 bytes)')
    e('s_add_u32 s80, s12, s94 // AddressMXSA lo is preloaded in s12')
    e('s_addc_u32 s81, s23, 0')
    e(f's_mov_b32 s82, {KB // 32 if CS else 256}')
    e('s_mov_b32 s83, Srd127_96')
    e('s_mov_b64 s[84:85], s[26:27]')
    e(f's_mov_b32 s86, {KB if SP else 256}')
    e('s_mov_b32 s87, Srd127_96')
e('s_mov_b64 s[60:61], s[48:49] // SrdD')
e('s_mov_b32 s62, BufferOOB')
e('s_mov_b32 s63, Srd127_96')
e(f's_mov_b32 s56, {16 * KB} // B +16 rows soffset')
VACC = O['vacc'] == '1'
if not VACC:
    for r in range(8):
        e(f'v_accvgpr_write acc{r}, 0')


# ---------------- prologue issue order ----------------
assert O['post'] == 'a'
ORD = [x for x in O['ord'].split('+') if x]
RAMP = [int(x) for x in O['bramp'].split('+') if x]  # activation-ramp: tiles issued in the prologue, then at each K-tile wait
if RAMP:
    assert sum(RAMP) == NT and not O['lb']
DONE_A = set(range(PRE + PA))
if not ORD:
    for t in range(PRE + PA, LA):
        out.extend(dtv(t))
        DONE_A.add(t)
    ORD = ['P'] + [f'B{t}' for t in range(BPRE, RAMP[0] if RAMP else LB)]


done_b = set(range(BPRE))
AGATE = int(O['agate'])
GATED = False


def gate():
    """weights strictly first: hold the panel/activation issue until weight tiles 0..agate-1 have landed"""
    n = wait_for({('A', t) for t in range(AGATE)})
    g = [f's_waitcnt vmcnt({n}) // weights first: weight tiles 0-{AGATE - 1} landed before the activation/scale issue']
    if O['stamp'] == '3':  # diagnostic: gate release = weight tile arrival without activation traffic (slot 0)
        g.append('s_memrealtime s[10:11] // tstamp gate released')
    if O['agsel'] == 'w1':  # only wave 1 holds back (activation fill split across the two waves in time)
        g = ['s_cmp_eq_u32 s93, 0 // wave 0 skips the gate', 's_cbranch_scc1 label_agate_skip'] + g + ['label_agate_skip:']
    elif O['agsel'] == 'odd':  # only odd workgroups hold back (fill split across workgroups in time)
        g = [f's_bitcmp0_b32 {WG}, 0 // even WGs skip the gate', 's_cbranch_scc1 label_agate_skip'] + g + ['label_agate_skip:']
    return g


for tok in ORD:
    if AGATE and not GATED and tok[0] != 'A':
        out.extend(gate()); GATED = True
    if O['prio'] and tok[0] != 'A' and not out[-1].startswith('s_setprio 0'):
        if not any(l.startswith('s_setprio 0') for l in out):
            out.append('s_setprio 0 // activation/scale issue at normal priority')
    if tok == 'P':
        if not PPRE and not EARLY_DONE:
            out.extend(panels())
    elif tok[0] == 'B':
        t = int(tok[1:]); assert t not in done_b; done_b.add(t); out.extend(bs(t))
    elif tok[0] == 'A':
        t = int(tok[1:]); assert t not in DONE_A and t == max(DONE_A, default=-1) + 1, tok; DONE_A.add(t); out.extend(dtv(t))
    else:
        raise SystemExit(tok)
assert done_b == set(range(max(done_b) + 1)), done_b
if O['stamp'] == '2':  # diagnostic: time at which the wave has issued all prologue loads (slot 0), no wait
    out.append('s_memrealtime s[10:11] // tstamp prologue issue done')


LQ = []  # LDS reads in issue order: (tile, part) with part 'S' (scales) or j (activation K quarter j)


def lr(t, buf):
    if O['nomf'] == '1':  # diagnostic (wrong output): no LDS reads, no MFMAs (loads, waits and barriers kept)
        return []
    b0 = B1 if buf else 36
    o = [f'v_add_u32 v1, {t * STAGE}, v8', f'v_add_u32 v2, {t * STAGE}, v10']
    if not CS:
        o.append(f'v_add_u32 v3, {t * STAGE}, v13')
    if not SP:
        o.append(f'v_add_u32 v4, {t * STAGE}, v16')
    sa, sb = (SA1, SB1) if buf else (18, 68)
    sc = []
    if KROT:
        o += [f's_add_u32 s97, s96, {t}', 's_and_b32 s97, s97, 7', 'v_lshl_add_u32 v3, s97, 3, v13', 'v_lshl_add_u32 v4, s97, 8, v16']
        sc.append(f'ds_read_b64 v[{sa}:{sa + 1}], v3 offset:0 // compact MXSA of K tile (t + r) % 8')
        sc.append(f'ds_read_b32 v{sb}, v4 offset:0 // MXSB panel')
    elif CS:
        sc.append(f'ds_read_b64 v[{sa}:{sa + 1}], v13 offset:{8 * (t + KO)} // compact MXSA, K halves in bytes 0 and 4')
    else:
        sc.append(f'ds_read_b32 v{sa}, v3 offset:0 // MXSA')
    if SP and not KROT:
        sc.append(f'ds_read_b32 v{sb}, v16 offset:{256 * (t + KO)} // MXSB panel')
    else:
        sc.append(f'ds_read_b32 v{sb}, v4 offset:0 // MXSB')
    if LGP:  # scales first, then the activation quarters in MFMA order (partial lgkmcnt waits)
        o += sc
        LQ.extend([(t, 'S')] * len(sc))
    for j, off in enumerate((0, 2048, 4096, 6144)):
        o += [f'ds_read_b128 v[{b0 + 8 * j}:{b0 + 3 + 8 * j}], v1 offset:{off}',
              f'ds_read_b128 v[{b0 + 4 + 8 * j}:{b0 + 7 + 8 * j}], v2 offset:{off}']
        LQ.extend([(t, j)] * 2)
    if not LGP:
        o += sc
        LQ.extend([(t, 'S')] * len(sc))
    return o


def lwait(t, part=None):
    """s_waitcnt lgkmcnt for LDS reads of tile t (all of them, or up to activation quarter part); in-order LDS returns"""
    idx = max(i for i, x in enumerate(LQ) if x[0] == t and (part is None or x[1] == part or x[1] == 'S'))
    n = len(LQ) - 1 - idx
    n = min(n, 15)  # 4-bit lgkmcnt: waiting for one more read is conservative
    return f's_waitcnt lgkmcnt({n}) // LDS reads of K tile {t}' + ('' if part is None else f' quarter {part}')


def mf(t, buf):
    b = [B1 + 8 * j for j in range(4)] if buf else [36, 44, 52, 60]
    sa, sb = (f'v{SA1}', f'v{SB1}') if buf else ('v18', 'v68')
    a0 = ABUF + 16 * (t % NB)
    a1 = a0 + 8
    if CS:  # K half 0: byte 0 of the first dword, K half 1: byte 0 of the second
        s0 = SA1 if buf else 18
        h = [(f'v{s0}', '0', '0'), (f'v{s0 + 1}', '0', '0')]
    else:
        h = [(sa, '0', '0'), (sa, '0', '1')]
    m = []
    for kh, (a, bb) in enumerate(((a0, b[0]), (a0, b[1]), (a1, b[2]), (a1, b[3]))):
        half = kh // 2
        acc = '0:3' if kh % 2 == 0 else '4:7'
        sreg, aos, aosh = h[half]
        if VACC:
            d = 'v[24:27]' if kh % 2 == 0 else 'v[28:31]'
            m.append(f'v_mfma_scale_f32_16x16x128_f8f6f4 {d}, v[{a}:{a + 7}], v[{bb}:{bb + 7}], {"0" if t == 0 and half == 0 else d}, {sreg}, {sb} '
                     f'op_sel:[{aos},{kh % 2}] op_sel_hi:[{aosh},{half}] cbsz:0 blgp:0')
            continue
        m.append(f'v_mfma_scale_f32_16x16x128_f8f6f4 acc[{acc}], v[{a}:{a + 7}], v[{bb}:{bb + 7}], acc[{acc}], {sreg}, {sb} '
                 f'op_sel:[{aos},{kh % 2}] op_sel_hi:[{aosh},{half}] cbsz:0 blgp:0')
    return m


WAITS = []


def waitlr(t):
    WAITS.append(wait_for({("A", t), ("BS", t)} | PANEL))
    o = [f's_waitcnt vmcnt({WAITS[-1]}) // weights + B/scales of K tile {t}']
    if WAVES == 2:
        o.append(f"s_barrier // both waves' B/scale loads of K tile {t}")
    return o


# ---------------- K loop (straight line), LDS-read prefetch ----------------
def wdtv(n):
    o = dtv(n)
    return ([f"s_setprio {O['wprio']}"] + o + ['s_setprio 0']) if O['wprio'] else o


def step(t):
    """wait for K tile t, issue the weight tile la ahead (before or after the wait), LDS reads of tile t"""
    n = t + LA
    due = n < NT and n not in DONE_A
    if due:
        DONE_A.add(n)
    a = wdtv(n) if due and O['aw'] == 'pre' else []
    if RAMP:  # activation-ramp: RAMP[t+1] more activation tiles at K tile t's wait
        nbs = [x for x in range(NT) if x not in done_b][:RAMP[t + 1] if t + 1 < len(RAMP) else 0]
    else:
        nb_ = t + LB  # activation tile lb ahead (lb < NT: activations not all issued in the prologue)
        nbs = [nb_] if nb_ < NT and nb_ not in done_b else []
    done_b.update(nbs)
    bb = [x for u in nbs for x in bs(u)] if O['bo'] == 'pre' else []
    w = waitlr(t)
    b = wdtv(n) if due and O['aw'] == 'post' else []
    b2 = [x for u in nbs for x in bs(u)] if O['bo'] == 'post' else []
    pe = []
    if XM == 'c' and O['pearly'] != '' and t == int(O['pearly']):  # first poll of the producer partial issued early
        pe = ['s_mov_b64 s[76:77], s[36:37] // AddressFlags', f's_mov_b32 s78, {8 << 20}', 's_mov_b32 s79, Srd127_96',
              'v_lshlrev_b32 v1, 5, v0', 's_lshl_b32 s94, s96, 12', f's_add_u32 s94, s94, {FBASE}',
              'buffer_load_dwordx4 v[108:111], v1, s[76:79], s94 offen offset:0 sc0 sc1 // early poll',
              'buffer_load_dwordx4 v[112:115], v1, s[76:79], s94 offen offset:16 sc0 sc1']
        issued.append((('POLL',), 2))
    return a + bb + w + b + b2 + pe + lr(t, t % 2)


if O['stamp'] in ('2', '3'):  # slots 2/3: scale panels / activation tile 0 landed
    for tag, reg in ((('P',), 's[4:5]'), (('BS', 0), 's[6:7]')):
        out.extend([f's_waitcnt vmcnt({wait_for({tag})}) // stamp {tag}', f's_memrealtime {reg} // tstamp'])
if O['stamp'] == '1':  # diagnostic (tstamp_asm.py ours8): arrival of weight tile 0, scale panels, activation tile 0
    for tag, reg in ((('A', 0), 's[10:11]'), (('P',), 's[4:5]'), (('BS', 0), 's[6:7]')):
        if any(t == tag for t, _ in issued):
            out.extend([f's_waitcnt vmcnt({wait_for({tag})}) // stamp {tag}', f's_memrealtime {reg} // tstamp'])
out.extend(step(0))
for t in range(NT):
    nxt = t + 1 < NT
    if LRP == 1 and nxt:  # K tile t+1's vmcnt wait, barrier and LDS reads before tile t's MFMAs
        out.extend(step(t + 1))
    m = mf(t, t % 2)
    if O['nomf'] == '1':
        pass
    elif LGP:
        for kh in range(4):
            if kh == 2 and LRP == 2 and nxt:
                out.extend(step(t + 1))
            out.extend([lwait(t, kh), m[kh]])
    else:
        out.append(lwait(t))
        out.extend(m[:2])
        if LRP == 2 and nxt:
            out.extend(step(t + 1))
        out.extend(m[2:])
    if LRP == 0 and nxt:
        out.extend(step(t + 1))

# ---------------- lean store ----------------
if O['nops'] == '1':
    e('s_nop 7')
    e('s_nop 7')
    e('s_nop 3 // MFMA result -> accvgpr read')
else:
    e('s_nop 7 // MFMA result -> accvgpr read')
LNEG = O['neg'] == 'N'
if VACC:
    if O['nops'] == '1':
        out[-3:] = []
    else:
        out[-1:] = []
    e('s_nop 7')
    e('s_nop 3 // MFMA result -> VALU read (FlyDSL: s_nop 10)')
    if LNEG:
        e('v_mov_b32 v36, v24')
        for r in range(7):
            e(f'v_mov_b32 v{24 + r}, v{25 + r} // rotated (negative control)')
        e('v_mov_b32 v31, v36')
else:
    for r in range(8):
        e(f'v_accvgpr_read_b32 v{24 + r}, acc{(r + 1) % 8 if LNEG else r}')
if O['a1'] != '1':
    for k in range(0, 8, 2):
        e(f'v_pk_mul_f32 v[{24 + k}:{25 + k}], s[44:45], v[{24 + k}:{25 + k}] op_sel_hi:[0,1,1] // *= alpha')
for k in range(8):
    if O['a1'] != '1':
        e(f'v_add_f32 v{24 + k}, 0, v{24 + k} // + 0.0 (as the stock bias add)')
    if O['neg'] == 'W':
        e(f'v_mov_b32 v{24 + k}, 0x7fc00000 // poison')
if O['xchg'] == '1':  # diagnostic (wrong output): split-K exchange latency chain on every WG: partial store, release
    # wait, arrival atomic with return, reload of another partial slot, packed add
    e('s_mov_b64 s[56:57], s[46:47] // WS (256 MB)'); e('s_mov_b32 s58, BufferOOB'); e('s_mov_b32 s59, Srd127_96')
    e('s_mov_b64 s[60:61], s[36:37] // flags (8 MB)'); e('s_mov_b32 s62, BufferOOB'); e('s_mov_b32 s63, Srd127_96')
    e('v_lshlrev_b32 v1, 5, v0 // 32 B per lane'); e(f's_lshl_b32 s94, {WG}, 13 // 8 KB slot per WG'); e('s_lshr_b32 s95, s94, 11 // counter offset (4 B * wg)')
    e('buffer_store_dwordx4 v[24:27], v1, s[56:59], s94 offen offset:0'); e('buffer_store_dwordx4 v[28:31], v1, s[56:59], s94 offen offset:16')
    e('s_waitcnt vmcnt(0) // release: partial stores complete')
    e('v_mov_b32 v2, 1'); e('s_mov_b64 exec, 1'); e('buffer_atomic_add v2, off, s[60:63], s95 offset:0 sc0'); e('s_waitcnt vmcnt(0)'); e('s_mov_b64 exec, -1')
    e('s_add_u32 s94, s94, 8192 // another slot')
    e('buffer_load_dwordx4 v[36:39], v1, s[56:59], s94 offen offset:0'); e('buffer_load_dwordx4 v[40:43], v1, s[56:59], s94 offen offset:16')
    e('s_waitcnt vmcnt(0)')
    for k in range(4):
        e(f'v_pk_add_f32 v[{24 + 2 * k}:{25 + 2 * k}], v[{24 + 2 * k}:{25 + 2 * k}], v[{36 + 2 * k}:{37 + 2 * k}]')
if PAIR:  # data-flag exchange (m128c protocol); flags SRD in s[76:79] (activation SRD is dead here)
    e('s_mov_b64 s[76:77], s[36:37] // AddressFlags (8 MB StreamK synchronizer, zero at launch, left zero)')
    e(f's_mov_b32 s78, {8 << 20}'); e('s_mov_b32 s79, Srd127_96')
    e('v_lshlrev_b32 v1, 5, v0 // wave * 2048 + lane * 32 (pair-local thread id * 32)')
    e(f's_lshl_b32 s94, s96, 12'); e(f's_add_u32 s94, s94, {FBASE} // slot of the tile')
if XM == 'p':
    for k in range(8):
        e(f'v_add_u32 v{24 + k}, v{24 + k}, 1 clamp // encoded: partial + 1 saturating (no zero codeword)')
    e('buffer_store_dwordx4 v[24:27], v1, s[76:79], s94 offen offset:0')
    e('buffer_store_dwordx4 v[28:31], v1, s[76:79], s94 offen offset:16')
    e('s_endpgm')
    e('label_x_exit:')
    e('s_endpgm')
if XM == 'c' and O['xnop'] == '1':  # diagnostic (wrong output): no exchange
    pass
elif XM == 'c':
    e('s_mov_b32 s92, 0 // poll count')
    if O['pearly'] != '':
        e('s_branch label_x_wait // first poll already issued')
    e('label_x_poll:')
    e('buffer_load_dwordx4 v[108:111], v1, s[76:79], s94 offen offset:0 sc0 sc1')
    e('buffer_load_dwordx4 v[112:115], v1, s[76:79], s94 offen offset:16 sc0 sc1')
    e('label_x_wait:')
    e('s_waitcnt vmcnt(0)')
    e('v_min3_u32 v116, v108, v109, v110'); e('v_min3_u32 v116, v116, v111, v112'); e('v_min3_u32 v116, v116, v113, v114')
    e('v_min_u32 v116, v116, v115'); e('v_cmp_eq_u32 vcc, 0, v116 // a lane still sees a zero dword')
    e('s_cbranch_vccz label_x_ok'); e('s_add_u32 s92, s92, 1'); e(f"s_cmp_lt_u32 s92, {int(O['plim'])}")
    e('s_cbranch_scc1 label_x_poll // (limit: continue with what was read: wrong result, not a hang)')
    e('label_x_ok:')
    for k in range(8):
        e(f'v_add_u32 v{108 + k}, -1, v{108 + k} // decode')
    for k in range(8):
        e(f'v_add_f32 v{24 + k}, v{24 + k}, v{108 + k} // + producer partial (K tiles 0..{KO - 1})')
    e('v_mov_b32 v120, 0'); e('v_mov_b32 v121, 0'); e('v_mov_b32 v122, 0'); e('v_mov_b32 v123, 0')
    e('buffer_store_dwordx4 v[120:123], v1, s[76:79], s94 offen offset:0 // reset the slot'); e('buffer_store_dwordx4 v[120:123], v1, s[76:79], s94 offen offset:16')
for j in range(4):
    e(f'v_cvt_pk_bf16_f32 v{32 + j}, v{24 + 2 * j}, v{25 + 2 * j}')
NTS = ' nt' if O['st'] == 'nt' else ''
if O['st'] == 'lds':
    assert WAVES == 1
    # tile [32 tokens][16 rows] bf16 at LDS 0x1800 (stage 0's unused weight region): token n row segment = 32 B
    e('v_and_b32 v1, 15, v0 // token n (and n + 16)')
    e('v_bfe_u32 v2, v0, 4, 2')
    e('v_lshlrev_b32 v1, 5, v1')
    e('v_lshl_add_u32 v1, v2, 3, v1 // 32 n + 8 (lane/16)')
    e('ds_write_b64 v1, v[32:33] offset:0x1800')
    e('ds_write_b64 v1, v[34:35] offset:0x1a00 // + 16 tokens * 32 B')
    e('v_and_b32 v2, 63, v0')
    e('v_lshlrev_b32 v2, 4, v2 // lane * 16')
    e('s_waitcnt lgkmcnt(0)')
    e('ds_read_b128 v[32:35], v2 offset:0x1800 // token lane/2, rows 8*(lane%2)..+7')
    e('v_and_b32 v3, 1, v0')
    e('v_lshrrev_b32 v4, 5, v2 // lane/2 (token)')
    e(f's_mul_i32 s95, {WG}, {ROWS}')
    e('v_lshl_add_u32 v3, v3, 3, s95 // m = 16 wg + 8 (lane%2)')
    e(f'v_mul_u32_u24 v4, {MM}, v4')
    e('v_add_u32 v3, v3, v4 // + token * M')
    e('v_lshlrev_b32 v3, 1, v3 // bytes')
    e('s_waitcnt lgkmcnt(0)')
    e('buffer_store_dwordx4 v[32:35], v3, s[60:63], 0 offen offset:0 // whole 32-byte token rows')
else:
    if B20:  # wave 1 stores only rows 4j..4j+3 (lanes l/16 == j)
        e('s_cmp_eq_u32 s97, 64'); e('s_cbranch_scc1 label_b20_store'); e('s_mov_b64 s[98:99], 0xffff')
        e('s_lshl_b64 s[98:99], s[98:99], s97'); e('s_mov_b64 exec, s[98:99]'); e('label_b20_store:')
    e(f'buffer_store_dwordx2 v[32:33], v{VST}, s[60:63], 0 offen offset:0{NTS} // tokens 0-15')
    e(f's_add_u32 s60, s60, {32 * MM} // + 16 tokens * M * 2 B')
    e('s_addc_u32 s61, s61, 0')
    e(f'buffer_store_dwordx2 v[34:35], v{VST}, s[60:63], 0 offen offset:0{NTS} // tokens 16-31')
e('s_endpgm')
if XM == 'c':
    e('label_x_exit:'); e('s_endpgm')
# ---------------- fallback ----------------
if LDW:
    IN_LOADER = True
    issued.clear()
    e('label_loader:')
    e('s_sub_u32 s95, s95, 2 // loader role = compute wave it fills for')
    e('s_lshl_b32 s93, s95, 10')
    out.extend(KLOADS)
    e('s_waitcnt lgkmcnt(0)')
    e('s_mov_b64 s[76:77], s[24:25]')
    e(f's_mov_b32 s78, {31 * KB + 256}')
    e('s_mov_b32 s79, Srd127_96')
    e(f's_mov_b32 s56, {16 * KB}')
    e(f's_mul_i32 s94, {WG}, {KB // 32}')
    e('s_add_u32 s80, s12, s94')
    e('s_addc_u32 s81, s23, 0')
    e(f's_mov_b32 s82, {KB // 32}')
    e('s_mov_b32 s83, Srd127_96')
    e('s_mov_b64 s[84:85], s[26:27]')
    e(f's_mov_b32 s86, {KB}')
    e('s_mov_b32 s87, Srd127_96')
    e('v_and_b32 v14, 63, v0')
    e('v_lshlrev_b32 v15, 4, v14')
    e('v_lshlrev_b32 v14, 2, v14')
    # B GR offset of wave role r (generated formula, as the compute setup with wave = r)
    e('v_and_b32 v100, 63, v0'); e('v_and_b32 v101, 7, v100'); e('v_lshrrev_b32 v102, 3, v100')
    e('v_bfe_u32 v103, v100, 4, 1'); e('v_lshlrev_b32 v103, 2, v103'); e('v_xor_b32 v101, v101, v103'); e('v_and_b32 v103, 4, v101')
    e('v_mov_b32 v104, s95'); e('v_and_b32 v105, 1, v104'); e('v_lshlrev_b32 v105, 1, v105'); e('v_and_b32 v106, 3, v101')
    e('v_add_u32 v106, v106, v105'); e('v_and_b32 v106, 3, v106'); e('v_add_u32 v106, v106, v103')
    e('v_lshl_add_u32 v105, v104, 3, v102'); e(f'v_mul_u32_u24 v105, {KB}, v105'); e('v_lshl_add_u32 v7, v106, 4, v105')
    e('s_add_u32 s66, s93, 0x2000')
    out.extend(panels())
    LDLA = int(O['ldla'] or NT)
    for t in range(min(LDLA, NT)):
        out.extend(bs(t))
    for t in range(NT):
        if t + LDLA < NT:
            out.extend(bs(t + LDLA))
        e(f's_waitcnt vmcnt({wait_for({("BS", t), ("P",)})}) // activations of K tile {t}')
        e(f's_barrier // K tile {t} filled')
    e('s_endpgm')
e(f'{FB}:')
# no generic fallback for the 1-wave launch geometry or for compact weight scales (the generic d3 path reads the
# expanded layout): those builds trap, so a passing run proves the fast path ran
TRAP = O['strict'] == '1' or WAVES == 1 or CS
if TRAP:
    e('s_trap 2 // fast path not taken (strict build, 1-wave launch or compact scales: no generic path)')
e(f'{FB}_Pre:')
if TRAP:
    e('s_trap 2')
e('/* ===== end s5120 fast path; stock preload code follows ===== */')

ent = next(i for i, l in enumerate(L) if l.startswith('label_Preload_Offset_Start:'))
L[ent + 1:ent + 1] = out
if O['preload'] == '0':
    k0 = next(i for i, l in enumerate(L) if l.startswith('label_ASM_Start:'))
    NP = ['/* s5120 preload=0: no kernarg preload; load the preload dwords + fast-path kernel arguments, one wait */',
          's_mov_b32 s13, s2 // WG ids (system SGPRs follow the 2 user SGPRs)', 's_mov_b32 s14, s3', 's_mov_b32 s15, s4',
          's_load_dwordx2 s[2:3], s[0:1], 0', 's_load_dwordx8 s[4:11], s[0:1], 8', 's_load_dword s12, s[0:1], 40'] + \
        KLOADS + ['s_waitcnt lgkmcnt(0)', 's_branch label_Preload_Offset_Start']
    L[k0 + 1:k0 + 1] = NP
txt = '\n'.join(L)
if O['preload'] in ('0', '14', '12'):
    n = {'0': 0, '14': 14, '12': 12}[O['preload']]
    for pat, val in ((r'(\.amdhsa_user_sgpr_kernarg_preload_length )\d+', n), (r'(\.amdhsa_user_sgpr_count )\d+', 2 + n),
                     (r'(\.amdhsa_user_sgpr_kernarg_preload_offset )\d+', 4 if PL12 else 0)):
        txt, k = re.subn(pat, rf'\g<1>{val}', txt)
        assert k == 1, pat
lds = int(O['lds'] or (0x2000 + NT * STAGE if STAGE == 8192 else NT * STAGE))
vg = int(O['vg'] or (256 if O['vacc'] == '1' else ACC + 8))
for pat, val in ((r'(\.amdhsa_group_segment_fixed_size )\d+', lds), (r'(\.group_segment_fixed_size:\s+)\d+', lds),
                 (r'(\.amdhsa_accum_offset )\d+', min(ACC, vg)), (r'(\.amdhsa_next_free_vgpr )\d+', vg),
                 (r'(\.vgpr_count:\s+)\d+', vg)):
    txt, k = re.subn(pat, rf'\g<1>{val}', txt)
    assert k == 1, pat
if LDW:
    txt, k = re.subn(r'(\.max_flat_workgroup_size:\s+)\d+', r'\g<1>256', txt)
    assert k == 1
if PAIR:
    txt, k = re.subn(r'(\.max_flat_workgroup_size:\s+)\d+', r'\g<1>256', txt)
    assert k == 1
if WAVES == 1:
    txt, k = re.subn(r'(\.max_flat_workgroup_size:\s+)\d+', r'\g<1>64', txt)
    assert k == 1
open(dst, 'w').write(txt)
print(dst, 'waits', WAITS, 'issued', sum(c for _, c in issued))
