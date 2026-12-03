"""coverage copy of round8/s4096b fast.py with the weight-row count M made a parameter (m=, power of two; default 4096
reproduces the s4096b emitter byte for byte). Original docstring:
s4096b: launch-specialized fast path for hipBLASLt M=4096 N=32 K=1280 (PyTorch Y[32,4096] = X[32,1280] @ W[4096,1280].T).

Usage: fast.py BASE.s OUT.s [key=value ...]
BASE is round 7's k/w2/d3.s: the generated 2-wave kernel (k/w2n4.s: MT32x32x256, MIWaveTile [1,2], MIWaveGroup [2,1],
kernarg preload of 11 dwords) with the generic prologue followed by the preshuffle-to-registers schedule (patch_dtv_w2.py
d3), so the fallback consumes preshuffled weights. The fast path is inserted at the kernarg-preload entry
(label_Preload_Offset_Start, code offset 0x100); the code behind it is untouched and is the fallback (label_FP_Fallback
-> stock preload code -> generic prologue -> d3 schedule -> generic epilogue).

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
  lb=N        (shortk2) activation-lookahead: activation K tiles >= N are dropped from the prologue order; tile t+N is
              issued right after K tile t's vmcnt wait (and after its weight tile when aw=post).
  lrp=1       (shortk2) cross-tile-lds-prefetch: K tile t+1's vmcnt wait, barrier and LDS reads before K tile t's MFMAs
              (partial lgkmcnt wait for tile t's reads only).
"""
import re
import sys

src, dst = sys.argv[1:3]
O = dict(m='4096', waves='2', pre='0', la='3', post='a', strict='0', force='0', neg='', nops='1', aw='pre', empty='0', lds='', vg='',
         preload='1', cs='0', sp='0', st='nt', a1='0', vacc='0', wnt='1', bpre='0', bfirst='0', wpol='nt', bpol='', pa='0', ord='', dno='', lb='', lrp='0')
for kv in sys.argv[3:]:
    k, v = kv.split('=', 1)
    assert k in O, k
    O[k] = v
WAVES, PRE, LA = int(O['waves']), int(O['pre']), int(O['la'])
CS, SP = O['cs'] == '1', O['sp'] == '1'
PL14 = O['preload'] == '14'
BPRE = int(O['bpre'])
assert not BPRE or (PL14 and CS and SP), 'bpre needs preload=14 and both scale panels (per-tile scale loads need kernargs)'
assert not PL14 or WAVES == 1
WG = 's16' if PL14 else 's13'   # workgroup id x (system SGPR after the user SGPRs)
assert PRE <= LA, 'pre (weight tiles before the kernarg wait) must not exceed the lookahead la'
NT, STAGE, KB = 5, 20480, 1280             # K tiles, LDS stage bytes, K bytes per weight row
ROWS = 16 * WAVES                          # weight rows per WG
MM = int(O['m']); LM = MM.bit_length() - 1; assert MM == 1 << LM, 'm must be a power of two (store offsets are shifts)'
NWG = MM // ROWS
ABUF, VOFF, VST = 128, 208, 209            # weight register buffers v[128+16t:+15], weight lane offset, store offset
ACC = 248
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
    assert n <= 63, n
    return n


# ---------------- entry: guards on preloaded kernargs, nothing issued yet ----------------
FB = 'label_FP_Fallback'
e(f'/* ===== s4096b fast path: {" ".join(f"{k}={v}" for k, v in O.items())} ===== */')
if O['empty'] == '1':
    e('s_endpgm // diagnostic: empty kernel')
e('s_mov_b32 s92, 0')
for reg, val in (('s2', 1), ('s6', MM), ('s7', 32), ('s8', 1), ('s9', KB), ('s4', '0x40010001'), ('s5', NWG)):
    e(f's_xor_b32 s94, {reg}, {val}')
    e('s_or_b32 s92, s92, s94')
e('s_cmp_eq_u32 s92, 0')
e(f's_cbranch_scc0 {FB}_Pre // preloaded args differ: generic code, nothing issued')
# kernel arguments (same registers as the stock preload code; kernarg pointer copy in s[86:87], +0x10 common args)
KLOADS = ['s_add_u32 s86, s0, 0x10', 's_addc_u32 s87, s1, 0', 's_load_dword s23, s[86:87], 28',
          's_load_dwordx16 s[24:39], s[86:87], 32', 's_load_dwordx16 s[40:55], s[86:87], 96',
          's_load_dwordx8 s[68:75], s[86:87], 160 // scaleA/B, SAV, bias pointers (guarded zero)',
          's_load_dword s67, s[86:87], 208 // activation type (guarded zero)']
if O['preload'] != '0':
    out.extend(KLOADS)
# weight SRD s[88:91] from the preloaded A address: base + wg*ROWS*K, bounded by SizeI*K
e(f's_mul_i32 s94, {WG}, {ROWS * KB} // wg * rows * K')
e('s_add_u32 s88, s10, s94')
e('s_addc_u32 s89, s11, 0')
e('s_mul_i32 s90, s6, s9 // SizeI * K')
e('s_sub_u32 s90, s90, s94')
e('s_cselect_b32 s90, 0, s90 // clamp (borrow)')
e('s_mov_b32 s91, Srd127_96')
# weight lane offset
if WAVES == 2:
    e(f'v_lshrrev_b32 v{VOFF}, 6, v0')
    e(f'v_mul_u32_u24 v{VOFF}, {16 * KB}, v{VOFF} // wave * 16 rows * K')
else:
    e(f'v_mov_b32 v{VOFF}, 0')
e('v_and_b32 v100, 63, v0')
e('v_lshrrev_b32 v101, 4, v100')
e('v_and_b32 v100, 15, v100')
e('v_lshlrev_b32 v100, 4, v100')
e(f'v_lshl_add_u32 v{VOFF}, v101, 8, v{VOFF}')
e(f'v_add_u32 v{VOFF}, v{VOFF}, v100 // + 256*(lane/16) + 16*(lane%16)')


def dtv(t):
    if 'A' in O['dno']:
        return [f'/* diagnostic: weights K tile {t} not loaded */']
    issued.append((('A', t), 4))
    r = ABUF + 16 * t
    return [f'/* weights K tile {t} -> v[{r}:{r + 15}] */'] + \
        [f'buffer_load_dwordx4 v[{r + 4 * q}:{r + 4 * q + 3}], v{VOFF}, s[88:91], 0 offen offset:{1024 * q}{(" " + O["wpol"].replace("_", " ")) if O["wnt"] == "1" else ""}'
         for q in range(4)] + ['s_add_u32 s88, s88, 4096', 's_addc_u32 s89, s89, 0']


if O['bfirst'] != '1':
    for t in range(PRE):
        out.extend(dtv(t))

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
    e('v_and_b32 v14, 63, v0')
    e('v_lshlrev_b32 v14, 2, v14 // compact MXSA GR offset 4*lane (10 lanes in range)')
if SP:  # token-scale panel at 0x800*wave; LR = panel + 4*lane (+256 t)
    e('v_and_b32 v101, 63, v0')
    e('v_lshlrev_b32 v16, 2, v101')
    if WAVES == 2:
        e('v_lshrrev_b32 v101, 6, v0')
        e('v_lshl_add_u32 v16, v101, 11, v16 // + 0x800*wave')
    e('v_and_b32 v15, 63, v0')
    e('v_lshlrev_b32 v15, 4, v15 // MXSB panel GR offset 16*lane')
# store offset: ((lane%16)*4096 + rowbase + 4*(lane/16)) * 2
e(f'v_and_b32 v{VST}, 15, v0')
e(f'v_lshlrev_b32 v{VST}, {LM}, v{VST}')
e('v_bfe_u32 v101, v0, 4, 2')
e('v_lshlrev_b32 v101, 2, v101')
if WAVES == 2:
    e('v_lshrrev_b32 v102, 6, v0')
    e('v_lshl_add_u32 v101, v102, 4, v101 // + 16*wave')
e(f's_mul_i32 s95, {WG}, {ROWS}')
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
e('s_add_u32 s65, s93, 0x4000 // LWB MXSA')
e('s_add_u32 s64, s93, 0x4800 // LWB MXSB')

def bs(t):
    """B + scales of K tile t into stage t (generated DTL loads; one wave role or both)."""
    if 'B' in O['dno']:
        return [f'/* diagnostic: activations K tile {t} not loaded */']
    body = [f'/* B + scales K tile {t} -> stage {t} */']
    n = 0
    for w in ROLES:
        base = 's66' if w is None else f'{0x2000 + 1024 * w}'
        v = BOFF[w]
        for mo, off, so in ((0, 0, '0'), (3968, 128, '0'), (2048, 0, 's56'), (6016, 128, 's56')):
            if w is None:
                body.append(f's_add_u32 m0, s66, {t * STAGE + mo}')
            else:
                body.append(f's_mov_b32 m0, {0x2000 + 1024 * w + t * STAGE + mo}')
            body.append(f'buffer_load_dwordx4 v{v}, s[76:79], {so} offen offset:{off}{(" " + O["bpol"].replace("_", " ")) if O["bpol"] else ""} lds')
            n += 1
    if not CS:
        body += [f's_add_u32 m0, s65, {t * STAGE}', 'buffer_load_dwordx4 v12, s[80:83], 0 offen offset:0 lds // MXSA']
        n += 1
    if not SP:
        body += [f's_add_u32 m0, s64, {t * STAGE}', 'buffer_load_dwordx4 v12, s[84:87], 0 offen offset:0 lds // MXSB']
        n += 1
    body += ['s_add_u32 s76, s76, 256', 's_addc_u32 s77, s77, 0']
    if not CS:
        body += ['s_add_u32 s80, s80, 256', 's_addc_u32 s81, s81, 0']
    if not SP:
        body += ['s_add_u32 s84, s84, 256', 's_addc_u32 s85, s85, 0']
    issued.append((('BS', t), n))
    return body



if BPRE:
    e('s_mov_b64 s[76:77], s[14:15] // activation address (preloaded dwords 12-13)')
    e('s_mov_b32 s78, 39936 // 31*K + 256')
    e('s_mov_b32 s79, Srd127_96')
    e(f's_mov_b32 s56, {16 * KB} // B +16 rows soffset')
    for t in range(BPRE):
        out.extend(bs(t))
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
GV = [('s28', KB), ('s32', KB), ('s52', MM), ('s45', 0), ('s38', NT), ('s41', NT), ('s42', NWG), ('s43', NWG)]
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
if not BPRE:
    e('s_mov_b64 s[76:77], s[24:25]')
    e('s_mov_b32 s78, 39936 // 31*K + 256')
    e('s_mov_b32 s79, Srd127_96')
e(f's_lshr_b32 s94, {WG}, {0 if WAVES == 2 else 1} // 32-row tile')
e(f's_mul_i32 s94, s94, {KB} // * scale group span')
if CS:
    e(f's_lshr_b32 s94, {WG}, {0 if WAVES == 2 else 1}')
    e('s_mul_i32 s94, s94, 40 // compact row (K/32 bytes)')
e('s_add_u32 s80, s12, s94 // AddressMXSA lo is preloaded in s12')
e('s_addc_u32 s81, s23, 0')
e(f's_mov_b32 s82, {40 if CS else 256}')
e('s_mov_b32 s83, Srd127_96')
e('s_mov_b64 s[84:85], s[26:27]')
e(f's_mov_b32 s86, {1280 if SP else 256}')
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
DONE_A = set(range(PRE + PA))
if not ORD:
    for t in range(PRE + PA, LA):
        out.extend(dtv(t))
        DONE_A.add(t)
    ORD = ['P'] + [f'B{t}' for t in range(BPRE, NT)]
PANEL = set()


def panels():
    global PANEL
    if not (CS or SP) or 'B' in O['dno']:
        return []
    o, n = [], 0
    if CS:
        o.extend(['s_lshr_b32 s94, s93, 2 // 0x100*wave', 's_add_u32 m0, s94, 0x1000',
                  'buffer_load_dword v14, s[80:83], 0 offen offset:0 lds // compact MXSA panel (40 B)'])
        n += 1
    if SP:
        o.extend(['s_lshl_b32 s94, s93, 1 // 0x800*wave', 's_mov_b32 m0, s94',
                  'buffer_load_dwordx4 v15, s[84:87], 0 offen offset:0 lds // MXSB panel bytes 0-1023',
                  's_add_u32 m0, s94, 0',
                  'buffer_load_dwordx4 v15, s[84:87], 0 offen offset:1024 lds // MXSB panel bytes 1024-1279 (16 lanes)'])
        n += 2
    issued.append((('P',), n))
    PANEL = {('P',)}
    return o


done_b = set(range(BPRE))
LB = int(O['lb'] or NT)
ORD = [x for x in ORD if not (x[0] == 'B' and int(x[1:]) >= LB)]
for tok in ORD:
    if tok == 'P':
        out.extend(panels())
    elif tok[0] == 'B':
        t = int(tok[1:]); assert t not in done_b; done_b.add(t); out.extend(bs(t))
    elif tok[0] == 'A':
        t = int(tok[1:]); assert t not in DONE_A and t == max(DONE_A) + 1, tok; DONE_A.add(t); out.extend(dtv(t))
    else:
        raise SystemExit(tok)
assert done_b == set(range(min(LB, NT))), done_b


def lr(t, buf):
    b0 = 212 if buf else 36
    o = [f'v_add_u32 v102, {t * STAGE}, v8', f'v_add_u32 v103, {t * STAGE}, v10']
    if not CS:
        o.append(f'v_add_u32 v104, {t * STAGE}, v13')
    if not SP:
        o.append(f'v_add_u32 v105, {t * STAGE}, v16')
    for j, off in enumerate((0, 2048, 4096, 6144)):
        o += [f'ds_read_b128 v[{b0 + 8 * j}:{b0 + 3 + 8 * j}], v102 offset:{off}',
              f'ds_read_b128 v[{b0 + 4 + 8 * j}:{b0 + 7 + 8 * j}], v103 offset:{off}']
    sa, sb = (244, 245) if buf else (18, 68)
    if CS:
        sa = 246 if buf else 18
        o.append(f'ds_read_b64 v[{sa}:{sa + 1}], v13 offset:{8 * t} // compact MXSA, K halves in bytes 0 and 4')
    else:
        o.append(f'ds_read_b32 v{sa}, v104 offset:0 // MXSA')
    if SP:
        o.append(f'ds_read_b32 v{sb}, v16 offset:{256 * t} // MXSB panel')
    else:
        o.append(f'ds_read_b32 v{sb}, v105 offset:0 // MXSB')
    return o


def mf(t, buf):
    b = [212, 220, 228, 236] if buf else [36, 44, 52, 60]
    sa, sb = ('v244', 'v245') if buf else ('v18', 'v68')
    a0, a1 = ABUF + 16 * t, ABUF + 16 * t + 8
    if CS:  # K half 0: byte 0 of the first dword, K half 1: byte 0 of the second
        s0 = 246 if buf else 18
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
def step(t):
    """wait for K tile t, issue the weight tile la ahead (before or after the wait), the activation tile lb ahead, LDS reads of tile t"""
    n = t + LA
    due = n < NT and n not in DONE_A
    if due:
        DONE_A.add(n)
    a = dtv(n) if due and O['aw'] == 'pre' else []
    w = waitlr(t)
    b = dtv(n) if due and O['aw'] == 'post' else []
    nb_ = t + LB
    b2 = []
    if nb_ < NT and nb_ not in done_b:
        done_b.add(nb_); b2 = bs(nb_)
    r = lr(t, t % 2)
    NLR[t] = sum(1 for x in r if x.startswith('ds_read'))
    return a + w + b + b2 + r


NLR = {}
LRP = int(O['lrp'])
out.extend(step(0))
for t in range(NT):
    nxt = t + 1 < NT
    if LRP == 1 and nxt:
        out.extend(step(t + 1))
        out.extend([f's_waitcnt lgkmcnt({min(NLR[t + 1], 15)}) // LDS reads of K tile {t} (tile {t + 1} prefetched)'] + mf(t, t % 2))
    else:
        out.extend([f's_waitcnt lgkmcnt(0) // LDS reads of K tile {t}'] + mf(t, t % 2))
        if nxt:
            out.extend(step(t + 1))
assert done_b == set(range(NT)), done_b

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
for j in range(4):
    e(f'v_cvt_pk_bf16_f32 v{32 + j}, v{24 + 2 * j}, v{25 + 2 * j}')
NTS = ' nt' if O['st'] == 'nt' else ''
if O['st'] == 'lds':
    assert WAVES == 1
    # tile [32 tokens][16 rows] bf16 at LDS 0x1800 (stage 0's unused weight region): token n row segment = 32 B
    e('v_and_b32 v100, 15, v0 // token n (and n + 16)')
    e('v_bfe_u32 v101, v0, 4, 2')
    e('v_lshlrev_b32 v100, 5, v100')
    e('v_lshl_add_u32 v100, v101, 3, v100 // 32 n + 8 (lane/16)')
    e('ds_write_b64 v100, v[32:33] offset:0x1800')
    e('ds_write_b64 v100, v[34:35] offset:0x1a00 // + 16 tokens * 32 B')
    e('v_and_b32 v101, 63, v0')
    e('v_lshlrev_b32 v101, 4, v101 // lane * 16')
    e('s_waitcnt lgkmcnt(0)')
    e('ds_read_b128 v[32:35], v101 offset:0x1800 // token lane/2, rows 8*(lane%2)..+7')
    e('v_and_b32 v102, 1, v0')
    e('v_lshrrev_b32 v103, 5, v101 // lane/2 (token)')
    e(f's_mul_i32 s95, {WG}, {ROWS}')
    e('v_lshl_add_u32 v102, v102, 3, s95 // m = 16 wg + 8 (lane%2)')
    e(f'v_lshl_add_u32 v102, v103, {LM}, v102 // + token * M')
    e('v_lshlrev_b32 v102, 1, v102 // bytes')
    e('s_waitcnt lgkmcnt(0)')
    e('buffer_store_dwordx4 v[32:35], v102, s[60:63], 0 offen offset:0 // whole 32-byte token rows')
else:
    e(f'buffer_store_dwordx2 v[32:33], v{VST}, s[60:63], 0 offen offset:0{NTS} // tokens 0-15')
    e(f's_add_u32 s60, s60, {32 * MM} // + 16 tokens * M * 2 B')
    e('s_addc_u32 s61, s61, 0')
    e(f'buffer_store_dwordx2 v[34:35], v{VST}, s[60:63], 0 offen offset:0{NTS} // tokens 16-31')
e('s_endpgm')
# ---------------- fallback ----------------
e(f'{FB}:')
# no generic fallback for the 1-wave launch geometry or for compact weight scales (the generic d3 path reads the
# expanded layout): those builds trap, so a passing run proves the fast path ran
TRAP = O['strict'] == '1' or WAVES == 1 or CS
if TRAP:
    e('s_trap 2 // fast path not taken (strict build, 1-wave launch or compact scales: no generic path)')
e(f'{FB}_Pre:')
if TRAP:
    e('s_trap 2')
e('/* ===== end s4096b fast path; stock preload code follows ===== */')

ent = next(i for i, l in enumerate(L) if l.startswith('label_Preload_Offset_Start:'))
L[ent + 1:ent + 1] = out
if O['preload'] == '0':
    k0 = next(i for i, l in enumerate(L) if l.startswith('label_ASM_Start:'))
    NP = ['/* s4096b preload=0: no kernarg preload; load the preload dwords + fast-path kernel arguments, one wait */',
          's_mov_b32 s13, s2 // WG ids (system SGPRs follow the 2 user SGPRs)', 's_mov_b32 s14, s3', 's_mov_b32 s15, s4',
          's_load_dwordx2 s[2:3], s[0:1], 0', 's_load_dwordx8 s[4:11], s[0:1], 8', 's_load_dword s12, s[0:1], 40'] + \
        KLOADS + ['s_waitcnt lgkmcnt(0)', 's_branch label_Preload_Offset_Start']
    L[k0 + 1:k0 + 1] = NP
txt = '\n'.join(L)
if O['preload'] in ('0', '14'):
    n = 0 if O['preload'] == '0' else 14
    for pat, val in ((r'(\.amdhsa_user_sgpr_kernarg_preload_length )\d+', n), (r'(\.amdhsa_user_sgpr_count )\d+', 2 + n)):
        txt, k = re.subn(pat, rf'\g<1>{val}', txt)
        assert k == 1, pat
lds = int(O['lds'] or NT * STAGE)
vg = int(O['vg'] or ACC + 8)
for pat, val in ((r'(\.amdhsa_group_segment_fixed_size )\d+', lds), (r'(\.group_segment_fixed_size:\s+)\d+', lds),
                 (r'(\.amdhsa_accum_offset )\d+', min(ACC, vg - 8)), (r'(\.amdhsa_next_free_vgpr )\d+', vg),
                 (r'(\.vgpr_count:\s+)\d+', vg)):
    txt, k = re.subn(pat, rf'\g<1>{val}', txt)
    assert k == 1, pat
if WAVES == 1:
    txt, k = re.subn(r'(\.max_flat_workgroup_size:\s+)\d+', r'\g<1>64', txt)
    assert k == 1
open(dst, 'w').write(txt)
print(dst, 'waits', WAITS, 'issued', sum(c for _, c in issued))
