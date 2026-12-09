#!/usr/bin/env python3
"""preshuffle-to-registers for the s25600 kernel (asm prototype): preshuffled weights loaded straight
into VGPRs P tiles ahead (FlyDSL bd<P>), activations and scales in an LDS ring.

Usage: dtv.py IN.s OUT.s P NTILES [neg]
IN: preshuffle.py output (ring + COL16_4R16 A addressing: v1 = lane*16 + w*32*K, A SRD step 4096).
Fast path (guard: LoopCounterL == NTILES, otherwise the ring path runs), fully unrolled over NTILES:
- per tile and wave 12 loads as in the ring: B (2) + MXSA + MXSB DTL into a compact 16 KB LDS stage
  (B 0..8K, MXSA 8K + wave*1K, MXSB 12K + wave*1K) and 8 A dwordx4 straight into VGPR buffer
  t % (P+1) (v[96 + 32b : 127 + 32b]), laid out as the four 16x128 MFMA operands.
- P tiles are issued before the loop; tile i waits for its own loads (vmcnt over the tiles still in
  flight), one barrier (B/scales are shared across waves), then tile i+P is issued into the stage
  and buffer tile i-1 used, B/scales are local-read and the 8 MFMAs run.
neg: negative control, B scales read from the MXSA slot.
"""
import re, sys

src, dst, P, NT = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
NEG = 'neg' in sys.argv[5:]
SW0 = 'sw0' in sys.argv[5:]       # scale loads only where read: MXSA wave 0 (rows 0..127), MXSB wave 0 lanes 0-15 (32 tokens)
SPLIT = 'split' in sys.argv[5:]   # wait for K-half 0 (B, scales, first 4 A loads) before its MFMAs, K-half 1 later
CS = 'cs' in sys.argv[5:]         # AIHPBLAS-5999 compact 32x32 weight scales: SW[H2/32, K/32] panel in LDS (FlyDSL s32_32x32 scale preload)
LPT = 11 if CS else 12
ILV = 'ilv' in sys.argv[5:]       # issue the refill's A K-half-1 loads between the K-half-0 and K-half-1 MFMAs
DEC = 'dec' in sys.argv[5:]       # barrier waits only for tile i's B/scales (older than its weights); each wave waits for its own weights after the refill
SBV = 'sbv' in sys.argv[5:]       # activation (B) scales straight to a VGPR per tile (buffer_load_dword, lane*4) instead of a DTL load + ds_read
SPRE = 'spre' in sys.argv[5:]     # activation scales preloaded once per wave (6 KB = all K tiles) into an LDS panel, ds_read_b32 per tile
BAR2 = 'bar2' in sys.argv[5:]     # one barrier per 2 K tiles: even iterations wait for the next tile's activations too; P+2 LDS stages cover the write-after-read
NOBAR = 'nobar' in sys.argv[5:]   # wave-private activation tiles: every wave DTL-loads all 32 token rows into its own 8 KB LDS slice -> no per-tile barrier
FORD = 'ford' in sys.argv[5:]     # FlyDSL weight-load order: each 16-row group's 4 KB (both K chunks) contiguously, then the next group
NB = P + 1
assert 1 <= P <= 4 and 96 + 32 * NB <= 256
STG = 32768 if NOBAR else 16384
NBL = 4 if "nbl4" in sys.argv[5:] else NB + 1 if BAR2 else NB   # LDS stages
assert NBL * STG <= 163840
L = open(src).read().split('\n')
idx = lambda pred, s=0: next(i for i in range(s, len(L)) if pred(L[i]))
pre = idx(lambda l: l.startswith('/* PRELOOP start */'))
skp = idx(lambda l: l.startswith('label_SkipPreloopGR:'), pre)
blk = [l for l in L[pre + 1:skp] if l.strip() and not l.startswith('/*') and 's_xor_b32 s[sgprLocalWriteBaseAddr' not in l]
# B / scale loads with their m0 lines, SRD advances
bs, adv = [], []
for i, l in enumerate(blk):
    if 'buffer_load' in l and 'sgprSrdA:' not in l:
        bs += [blk[i - 1], l]
    elif re.match(r's_add(c)?_u32 s\[sgprSrd(A|B|MXSA|MXSB)(\+1)?\]', l):
        adv.append(l.replace('s[sgprSrdA], s[sgprSrdA], 256', 's[sgprSrdA], s[sgprSrdA], 4096'))
if SW0:
    o = []
    for l in bs:
        if 'buffer_load' in l and 'MXSA' in l:
            o += ['s_mov_b64 exec, s[98:99] // sw0: MXSA by wave 0 only', l, 's_mov_b64 exec, -1']
        elif 'buffer_load' in l and 'MXSB' in l:
            o += ['s_mov_b64 exec, s[74:75] // sw0: MXSB by wave 0 lanes 0-15', l, 's_mov_b64 exec, -1']
        else:
            o.append(l)
    bs = o
assert not (SPRE and SBV)
if SPRE:
    o = []
    for l in bs:
        if l.startswith('s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]') or ('buffer_load' in l and 'sgprSrdMXSB' in l):
            continue
        o.append(l)
    bs = o
if SBV:
    o = []
    for i, l in enumerate(bs):
        if l.startswith('s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]'):
            continue
        if 'buffer_load' in l and 'sgprSrdMXSB' in l:
            o.append('buffer_load_dword v{SBREG}, v85, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen // sbv: B scales -> VGPR')
            continue
        o.append(l)
    bs = o
if CS:
    keep = []
    for i, l in enumerate(bs):
        if 'MXSA' in l or (i + 1 < len(bs) and 'sgprSrdMXSA' in bs[i + 1] and 'buffer_load' in bs[i + 1]):
            continue
        keep.append(l)
    bs = keep
    adv = [l for l in adv if 'MXSA' not in l]
bs = [l.replace('s[sgprLocalWriteBaseAddrB]', 's91').replace('s[sgprLocalWriteBaseAddrMXSA]', 's92')
       .replace('s[sgprLocalWriteBaseAddrMXSB]', 's93') for l in bs]
assert sum('buffer_load' in l for l in bs) == (3 if CS else 4) - (1 if SPRE else 0) and len(adv) == (6 if CS else 8) and all('LocalWrite' not in l for l in bs), (bs, adv)
assert any('4096' in l for l in adv)
if NOBAR:
    assert CS and SBV and not SW0 and P <= 3
    SB = {1: 's74', 2: 's75', 3: 's99'}
    o, i = [], 0
    while i < len(bs):
        if bs[i].startswith('s_add_u32 m0, s91,'):
            pairs = []
            while i < len(bs) and bs[i].startswith('s_add_u32 m0, s91,'):
                pairs.append((int(bs[i].split(',')[-1].split('//')[0]), bs[i + 1])); i += 2
            for w2 in range(4):
                for off, ld in pairs:
                    l2 = ld.replace(', 0 offen', f', {SB[w2]} offen') if w2 else ld
                    o += [f's_add_u32 m0, s91, {w2 * 1024 + off} // nobar: token rows of wave slot {w2}',
                          l2.replace('buffer_load_dwordx4 v7,', 'buffer_load_dwordx4 v94,') if w2 & 1 else l2]
            continue
        o.append(bs[i]); i += 1
    bs = o
LPT = sum('buffer_load' in l for l in bs) + 8
loop = idx(lambda l: l.startswith('label_LoopBeginL:'))
c0e = idx(lambda l: l.startswith('/* MAINLOOP_C0 end */'), loop)
mf = [l for l in L[loop:c0e] if l.startswith('v_mfma')]
assert len(mf) == 8
k0 = [l for l in mf if 'op_sel_hi:[0,0]' in l]
k1 = [l for l in mf if 'op_sel_hi:[1,1]' in l]
AOP = {20: 0, 28: 8, 36: 16, 44: 24}
mre = re.compile(r'^(v_mfma_scale_f32_16x16x128_f8f6f4 acc\[\d+:\d+\], )v\[(\d+):\d+\](, .*)$')


def mfma(l, b):
    m = mre.match(l)
    r = 96 + 32 * b + AOP[int(m.group(2))]
    t = f'{m.group(1)}v[{r}:{r + 7}]{m.group(3)}'
    t = t.replace('v18, v84', 'v87, v84') if CS else t
    return t.replace(', v84 ', f', v{224 + b} ') if SBV else t


# A loads: (dst offset in buffer, soffset, imm)
ALD = [(0, '0', 0), (4, '0', 1024), (8, 's56', 0), (12, 's56', 1024),
       (16, '0', 2048), (20, '0', 3072), (24, 's56', 2048), (28, 's56', 3072)]
assert not (DEC and (SPLIT or ILV))
if FORD:
    assert not SPLIT and not ILV
    ALD = [ALD[i] for i in (0, 1, 4, 5, 2, 3, 6, 7)]


def tile(t, part=None):
    b, st = t % NB, (t % NBL) * STG
    if part == 2:
        r0 = 96 + 32 * b
        return [f'buffer_load_dwordx4 v[{r0 + d}:{r0 + d + 3}], v1, s[sgprSrdA:sgprSrdA+3], {so} offen offset:{imm} nt // DTV A (interleaved)'
                for d, so, imm in ALD[4:]] + adv
    o = [f'/* DTV tile {t}: LDS stage {t % NBL}, VGPR buffer {b} */',
         f's_add_u32 s91, s95, {st}', f's_add_u32 s92, s96, {st}', f's_add_u32 s93, s97, {st}'] + [l.replace('{SBREG}', str(224 + b)) for l in bs]
    r0 = 96 + 32 * b
    o += [f'buffer_load_dwordx4 v[{r0 + d}:{r0 + d + 3}], v1, s[sgprSrdA:sgprSrdA+3], {so} offen offset:{imm} nt // DTV A'
          for d, so, imm in (ALD[:4] if part == 1 else ALD)]
    return o if part == 1 else o + adv


def body(i):
    b, st = i % NB, (i % NBL) * STG
    out_ = LPT * min(P - 1, NT - 1 - i)
    o = [f'/* DTV iteration {i} */', f's_waitcnt vmcnt({out_ + (8 if DEC else 4 if SPLIT else 0)}) // tile {i} landed (own loads{", K-half 0" if SPLIT else ", B/scales only" if DEC else ""})',
         *([] if NOBAR else ['s_barrier // B/scales of tile i landed in every wave; tile i-1 consumed'])]
    if BAR2:
        assert DEC and P >= 2
        if i % 2:
            o = [f'/* DTV iteration {i} (no barrier: tile {i} activations covered by the barrier of iteration {i - 1}) */']
        elif i + 1 < NT:
            o = [f'/* DTV iteration {i} */', f's_waitcnt vmcnt({8 + LPT * max(0, min(P - 1, NT - 1 - i) - 1)}) // activations of tiles {i} and {i + 1}',
                 f's_barrier // activations of tiles {i}, {i + 1} landed in every wave; stage of tile {i - 2} free']
    if i + P < NT:
        o += tile(i + P, 1 if ILV else None)
    late = LPT * min(P, NT - 1 - i)   # loads younger than tile i after this iteration's refill
    o += [f'v_add_u32 v88, {st}, v8', f'v_add_u32 v89, {st}, v10', f'v_add_u32 v90, {st}, v13', *([] if SPRE else [f'v_add_u32 v91, {st}, v16']),
          *([f'ds_read_u8 v92, v86 offset:{i * 8} // compact MXSA, K-half 0', f'ds_read_u8 v93, v86 offset:{i * 8 + 4} // K-half 1']
            if CS else ['ds_read_b32 v18, v90 offset:0 // MXSA']),
          *([] if SBV else [f'ds_read_b32 v84, v91 offset:{i * 256} // MXSB panel'] if SPRE else ['ds_read_b32 v84, v91 offset:0 // MXSB']),
          'ds_read_b128 v[52:55], v88 offset:0', 'ds_read_b128 v[56:59], v89 offset:0',
          'ds_read_b128 v[60:63], v88 offset:2048', 'ds_read_b128 v[64:67], v89 offset:2048',
          'ds_read_b128 v[68:71], v88 offset:4096', 'ds_read_b128 v[72:75], v89 offset:4096',
          'ds_read_b128 v[76:79], v88 offset:6144', 'ds_read_b128 v[80:83], v89 offset:6144',
          *([f's_waitcnt vmcnt({late}) // dec: tile {i} weights (own wave)'] if DEC else []), 's_waitcnt lgkmcnt(4)'] + (['v_mul_u32_u24 v92, 0x101, v92', 'v_mul_u32_u24 v93, 0x101, v93',
                                    'v_lshl_or_b32 v87, v93, 16, v92 // scale dword [a a b b] (both 16-row subtiles share the 32-row block)'] if CS else []) + \
         [mfma(l, b) for l in k0] + ['s_waitcnt lgkmcnt(0)'] + \
         (tile(i + P, 2) if ILV and i + P < NT else []) + \
         ([f's_waitcnt vmcnt({late}) // tile {i} A K-half 1'] if SPLIT else []) + [mfma(l, b) for l in k1]
    o += ['s_nop 7', 's_nop 7 // WAR: MFMA source reads before the next refill / LR']
    return o


initc = [l for l in L[idx(lambda l: l.startswith('label_SkipPreloopGR:')):][:40] if l.startswith('v_accvgpr_write')]
assert len(initc) == 16
S = [f'/* ===== s25600 DTV fast path: P={P} NTILES={NT}{" NEG" if NEG else ""}{" SW0" if SW0 else ""} ===== */',
     f's_cmp_eq_u32 s[sgprLoopCounterL], {NT}', 's_cbranch_scc0 label_DTV_Fallback'] + initc + [
     '/* compact LDS stage: B 0, MXSA 8K, MXSB 12K */',
     's_sub_u32 s95, s[sgprLocalWriteBaseAddrB], 32768', 's_sub_u32 s96, s[sgprLocalWriteBaseAddrMXSA], 32768',
     's_sub_u32 s97, s[sgprLocalWriteBaseAddrMXSB], 32768',
     *(['v_and_b32 v85, 63, v[vgprSerial]', 'v_lshlrev_b32 v85, 2, v85 // sbv: lane*4'] if SBV else []),
     'v_subrev_u32 v8, 32768, v8', 'v_subrev_u32 v10, 32768, v10', 'v_subrev_u32 v13, 32768, v13', 'v_subrev_u32 v16, 32768, v16']
if NOBAR:
    S += ['/* nobar: wave w owns LDS bytes w*8192 of each 32 KB stage; B GR rebased to token row 0, slots via soffset */',
          'v_readfirstlane_b32 s73, v[vgprSerial]', 's_lshr_b32 s73, s73, 6 // wave id', 's_lshl_b32 s95, s73, 13 // w*8192',
          's_mul_i32 s74, s[sgprStrideB1J], 8 // 8 token rows', 's_lshl_b32 s75, s74, 1', 's_mul_i32 s99, s74, 3',
          '/* B GR offsets of slot parity 0 (v7) and 1 (v94): the generator swizzles the 16-B column by (wave & 1) * 2 */',
          'v_and_b32 v92, 63, v[vgprSerial]', 'v_lshrrev_b32 v93, 4, v92', 'v_and_b32 v93, 1, v93', 'v_lshlrev_b32 v93, 2, v93',
          'v_and_b32 v94, 7, v92', 'v_xor_b32 v93, v94, v93 // colIdA', 'v_lshrrev_b32 v92, 3, v92 // row in slot',
          'v_mul_lo_u32 v92, s[sgprStrideB1J], v92', 'v_and_b32 v94, 4, v93',
          'v_add_u32 v7, 2, v93', 'v_and_b32 v7, 3, v7', 'v_or_b32 v7, v7, v94', 'v_lshl_add_u32 v94, v7, 4, v92 // parity 1',
          'v_and_b32 v7, 3, v93', 'v_and_b32 v93, 4, v93', 'v_or_b32 v7, v7, v93', 'v_lshl_add_u32 v7, v7, 4, v92 // parity 0',
          'v_add_u32 v8, s95, v8', 'v_add_u32 v10, s95, v10 // B LR: own slice']
if NEG and not CS:
    S += ['v_mov_b32 v16, v13 // NEG: B scales read from the MXSA slot']
if SW0:
    S += ['v_readfirstlane_b32 s98, v[vgprSerial]', 's_lshr_b32 s98, s98, 6 // wave id', 's_cmp_eq_u32 s98, 0',
          's_cselect_b32 s98, -1, 0', 's_mov_b32 s99, s98 // wave 0: all lanes',
          's_and_b32 s74, s98, 0xffff', 's_mov_b32 s75, 0 // wave 0: lanes 0-15']
if CS:
    PAN = NBL * STG
    S += ['/* compact weight scales: wave w loads its 32-row group (192 B = K/32) into an LDS panel once */',
          's_mul_i32 s82, s[sgprWorkGroup0], 768 // tile row block: 4 groups x 192 B',
          's_add_u32 s80, s[sgprAddressMXSA], s82', 's_addc_u32 s81, s[sgprAddressMXSA+1], 0',
          's_mov_b32 s82, 768', 's_mov_b32 s83, Srd127_96',
          'v_readfirstlane_b32 s73, v[vgprSerial]', 's_lshr_b32 s73, s73, 6', 's_mul_i32 s73, s73, 192 // w*192',
          f's_add_u32 m0, s73, {PAN}', 'v_and_b32 v95, 63, v[vgprSerial]', 'v_lshlrev_b32 v95, 2, v95',
          'v_add_u32 v95, s73, v95 // w*192 + lane*4', 's_mov_b32 exec_lo, -1', 's_mov_b32 exec_hi, 0xffff // 48 lanes x 4 B',
          'buffer_load_dword v95, s[80:83], 0 offen lds // scale panel', 's_mov_b64 exec, -1',
          'v_and_b32 v86, 63, v[vgprSerial]', 'v_lshrrev_b32 v86, 4, v86 // lane/16 = K block in the 128-K half',
          'v_add_u32 v86, s73, v86', f'v_add_u32 v86, {PAN + (1 if NEG else 0)}, v86 // panel LR (+1 byte: NEG)']
if SPRE:
    SPAN = NBL * STG + 1024
    S += ['/* activation-scale panel: wave w DTL-loads the 6 KB MXSB stream of all K tiles once (tile t at t*256) */',
          'v_readfirstlane_b32 s73, v[vgprSerial]', 's_lshr_b32 s73, s73, 6', 's_mul_i32 s73, s73, 6144 // w*6144',
          'v_and_b32 v91, 63, v[vgprSerial]', 'v_lshlrev_b32 v91, 4, v91 // lane*16',
          f's_mov_b32 s[sgprSrdMXSB+2], {NT * 256} // the generated limit covers one K tile; the panel spans all {NT}']
    for j in range(NT * 256 // 1024):
        S += [f's_add_u32 m0, s73, {SPAN + j * 1024}', f's_mov_b32 s74, {j * 1024}',
              'buffer_load_dwordx4 v91, s[sgprSrdMXSB:sgprSrdMXSB+3], s74 offen offset:0 lds // MXSB panel']
    S += ['v_and_b32 v91, 63, v[vgprSerial]', 'v_lshlrev_b32 v91, 2, v91', 'v_add_u32 v91, s73, v91',
          f'v_add_u32 v91, {SPAN}, v91 // MXSB panel LR: w*6144 + lane*4']
for t in range(min(P, NT)):
    S += tile(t)
for i in range(NT):
    S += body(i)
S += ['s_branch label_SkipToEnd', 'label_DTV_Fallback:', '/* ===== end DTV fast path ===== */']
h = idx(lambda l: l.startswith('/* ===== s25600 ring:'))
j = idx(lambda l: l.startswith('v_add_u32 v5, 1024, v3'), h)   # after preshuffle's A GR/LR setup
L[j + 1:j + 1] = S
txt = '\n'.join(L)
open(dst, 'w').write(txt)
print(f'{dst}: DTV P={P} NT={NT}{" NEG" if NEG else ""}{" SW0" if SW0 else ""}{" SPLIT" if SPLIT else ""}{" CS" if CS else ""}{" ILV" if ILV else ""}{" FORD" if FORD else ""}{" DEC" if DEC else ""}{" SBV" if SBV else ""}{" NOBAR" if NOBAR else ""}{" SPRE" if SPRE else ""}{" BAR2" if BAR2 else ""}, {len(S)} lines')
