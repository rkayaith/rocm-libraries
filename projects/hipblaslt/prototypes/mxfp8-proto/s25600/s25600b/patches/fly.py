#!/usr/bin/env python3
"""s25600b fast path generator (asm prototype): FlyDSL-structured K loop on the s25600 chain kernel.

Usage: fly.py IN.s OUT.s [opt ...]      IN: round6/s25600 preshuffle.py output (k/r3p.s)
Options (defaults reproduce round6 `dec sbv cs` = decoupled-weight-waits, P=3, activations 3 ahead):
  P=n       weight lookahead (register buffers P+1), default 3 (FlyDSL bd3)
  A=n       activation lookahead; LDS stages = A+1 of 8 KB (FlyDSL nb8 = A 7), default 3
  spre      whole-K activation-scale panel (6 KB) in LDS, loaded once per workgroup (each wave 6 dword
            LDS-DMA loads, FlyDSL scale_preload); otherwise activation scales go to a VGPR per tile (sbv)
  ord=fly   per tile: barrier, W(i+P), LDS reads, B(i+A), MFMAs (FlyDSL step order); default ord=ours:
            barrier, B(i+A), [scales], W(i+P), LDS reads, MFMAs
  pro=fly   before the loop: W(0..P-1), panels, B(0..A-1) (FlyDSL); default pro=ours: panels, then per tile
            B(t) [scales] W(t)
  early     W(0..P-1) issued at kernel entry (tile from the workgroup id, launch-specific XCC map
            tile = wg/2 + (wg%2)*100), ahead of the generic prologue
  xcd8      early tile formula for WGMXCC 8 (FlyDSL _xcd map; launch with kernarg word 8 = 0x40080010)
  ford      FlyDSL weight-load order within a tile
  spro      specialized prologue after the early weights: closed-form live-ins, straight branch to the fast path
  fine      wait for each K half's weights right before its MFMAs (FlyDSL per-MFMA waits)
  neg       negative control: compact weight scales read one byte off
All vmcnt values come from an in-order simulation of this wave's VMEM issue sequence.
"""
import re, sys

src, dst = sys.argv[1], sys.argv[2]
opts = sys.argv[3:]
kv = dict(o.split('=', 1) for o in opts if '=' in o)
fl = {o for o in opts if '=' not in o}
P, A = int(kv.get('P', 3)), int(kv.get('A', 3))
ORD, PRO = kv.get('ord', 'ours'), kv.get('pro', 'ours')
SPRE, EARLY, FINE, NEG = 'spre' in fl, 'early' in fl, 'fine' in fl, 'neg' in fl
XCD8, FORD = 'xcd8' in fl, 'ford' in fl
SPRO = 'spro' in fl
NONOP = 'nonop' in fl   # no s_nop padding after the MFMAs (VMEM/LDS overwrite only SrcA/B registers, read at MFMA issue)
BMID = 'bmid' in fl     # activation copies of tile i+A between the K-half-0 and K-half-1 MFMAs (ord=fly)
WSP = int(kv['wsp']) if 'wsp' in kv else None   # load-spread: K weight loads after the barrier, the rest one after each MFMA (ord=fly)
SPK = int(kv.get('wsk', 4))   # wsplit: loads issued after the barrier (rest after the K-half-0 MFMAs)
WSPLIT = 'wsplit' in fl # weight refill: K-half-0 loads after the barrier, K-half-1 loads between the MFMA halves (ord=fly)
assert not SPRO or EARLY
NT = 24
BAR2 = 'bar2' in fl   # one barrier per 2 K tiles (even tiles publish tiles i and i+1); A+2 LDS stages keep the write-after-read safe
NB, NS, STG = P + 1, A + (2 if 'bar2' in fl else 1), 8192
assert 96 + 32 * NB <= 224 and NS * STG <= 65536 and NS <= 8
PAN = 65536            # compact weight-scale panel (4 waves x 192 B)
SPAN = PAN + 1024      # activation-scale panel (24 tiles x 256 B)
WREG = 'v232' if EARLY else 'v1'
WSRD = 's[96:99]' if EARLY else 's[sgprSrdA:sgprSrdA+3]'
WSO = 's94' if EARLY else 's56'
L = open(src).read().split('\n')
idx = lambda pred, s=0: next(i for i in range(s, len(L)) if pred(L[i]))
pre = idx(lambda l: l.startswith('/* PRELOOP start */'))
skp = idx(lambda l: l.startswith('label_SkipPreloopGR:'), pre)
blk = [l for l in L[pre + 1:skp] if l.strip() and not l.startswith('/*') and 's_xor_b32 s[sgprLocalWriteBaseAddr' not in l]
bload = []   # B (activation) LDS-DMA loads with their m0 lines
for i, l in enumerate(blk):
    if 'buffer_load' in l and 'sgprSrdB:' in l:
        assert blk[i - 1].startswith('s_add_u32 m0, s[sgprLocalWriteBaseAddrB]')
        bload.append((blk[i - 1].replace('s[sgprLocalWriteBaseAddrB]', 's91'), l))
assert len(bload) == 2
badv = ['s_add_u32 s[sgprSrdB], s[sgprSrdB], 256', 's_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0']
sadv = ['s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256', 's_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0']
wadv = ([f's_add_u32 s96, s96, 4096', 's_addc_u32 s97, s97, 0'] if EARLY else
        ['s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096', 's_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0'])
loop = idx(lambda l: l.startswith('label_LoopBeginL:'))
c0e = idx(lambda l: l.startswith('/* MAINLOOP_C0 end */'), loop)
mf = [l for l in L[loop:c0e] if l.startswith('v_mfma')]
assert len(mf) == 8
k0 = [l for l in mf if 'op_sel_hi:[0,0]' in l]
k1 = [l for l in mf if 'op_sel_hi:[1,1]' in l]
AOP = {20: 0, 28: 8, 36: 16, 44: 24}
mre = re.compile(r'^(v_mfma_scale_f32_16x16x128_f8f6f4 acc\[\d+:\d+\], )v\[(\d+):\d+\](, .*)$')


def mfma(l, b, i):
    m = mre.match(l)
    r = 96 + 32 * b + AOP[int(m.group(2))]
    t = f'{m.group(1)}v[{r}:{r + 7}]{m.group(3)}'.replace('v18, v84', 'v87, v84')
    return t if SPRE else t.replace(', v84 ', f', v{224 + i % NS} ')


# weight loads of one K tile: (dst offset in buffer, soffset, imm); first 4 = K half 0
ALD = [(0, '0', 0), (4, '0', 1024), (8, WSO, 0), (12, WSO, 1024),
       (16, '0', 2048), (20, '0', 3072), (24, WSO, 2048), (28, WSO, 3072)]
if FORD:   # FlyDSL weight-load order: each 16-row group's 4 KB contiguously, then the next group
    assert not FINE
    ALD = [ALD[i] for i in (0, 1, 4, 5, 2, 3, 6, 7)]
Q = []   # issued VMEM loads of this wave, in order (tags)


def issue(tag, line):
    Q.append(tag)
    return [line]


def wait(tags, why):
    last = max(i for i, t in enumerate(Q) if t in tags)
    n = len(Q) - 1 - last
    return [f's_waitcnt vmcnt({min(n, 63)}) // {why}{" (needs " + str(n) + ", clamped)" if n > 63 else ""}']


def wtile(t, part=None):
    b = t % NB
    r0 = 96 + 32 * b
    o = [f'/* W tile {t} -> VGPR buffer {b}{"" if part is None else f" part {part}"} */']
    js = range(8) if part is None else (range(SPK) if part == 0 else range(SPK, 8))
    for j in js:
        d, so, imm = ALD[j]
        o += issue(('W', t, j), f'buffer_load_dwordx4 v[{r0 + d}:{r0 + d + 3}], {WREG}, {WSRD}, {so} offen offset:{imm} nt // W')
    return o + (wadv if part in (None, 1) else [])


def btile(t):
    st = (t % NS) * STG
    o = [f'/* B tile {t} -> LDS stage {t % NS} */', f's_add_u32 s91, s95, {st}']
    for j, (m0, ld) in enumerate(bload):
        o += [m0] + issue(('B', t, j), ld)
    o += badv
    if not SPRE:
        o += issue(('S', t), f'buffer_load_dword v{224 + t % NS}, v85, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen // B scales -> VGPR') + sadv
    return o


def panels():
    o = ['/* compact weight scales: wave w loads its 32-row group (192 B = K/32) into an LDS panel once */',
         's_mul_i32 s82, s[sgprWorkGroup0], 768 // tile row block: 4 groups x 192 B',
         's_add_u32 s80, s[sgprAddressMXSA], s82', 's_addc_u32 s81, s[sgprAddressMXSA+1], 0',
         's_mov_b32 s82, 768', 's_mov_b32 s83, Srd127_96',
         'v_readfirstlane_b32 s73, v[vgprSerial]', 's_lshr_b32 s73, s73, 6', 's_mul_i32 s73, s73, 192 // w*192',
         f's_add_u32 m0, s73, {PAN}', 'v_and_b32 v95, 63, v[vgprSerial]', 'v_lshlrev_b32 v95, 2, v95',
         'v_add_u32 v95, s73, v95 // w*192 + lane*4', 's_mov_b32 exec_lo, -1', 's_mov_b32 exec_hi, 0xffff // 48 lanes x 4 B']
    o += issue(('MXSA',), 'buffer_load_dword v95, s[80:83], 0 offen lds // weight-scale panel')
    o += ['s_mov_b64 exec, -1',
          'v_and_b32 v86, 63, v[vgprSerial]', 'v_lshrrev_b32 v86, 4, v86 // lane/16 = K block in the 128-K half',
          'v_add_u32 v86, s73, v86', f'v_add_u32 v86, {PAN + (1 if NEG else 0)}, v86 // panel LR (+1 byte: NEG)']
    if SPRE:
        o += ['/* activation-scale panel: 24 K tiles x 256 B, each wave loads 1536 B (6 dword LDS-DMA loads) */',
              f's_mov_b32 s[sgprSrdMXSB+2], {NT * 256}',
              'v_readfirstlane_b32 s73, v[vgprSerial]', 's_lshr_b32 s73, s73, 6', 's_mul_i32 s73, s73, 1536 // w*1536',
              'v_and_b32 v91, 63, v[vgprSerial]', 'v_lshlrev_b32 v91, 2, v91 // lane*4']
        for j in range(6):
            o += [f's_add_u32 m0, s73, {SPAN + j * 256}', f's_add_u32 s74, s73, {j * 256}']
            o += issue(('SP', j), 'buffer_load_dword v91, s[sgprSrdMXSB:sgprSrdMXSB+3], s74 offen offset:0 lds // activation-scale panel')
        o += [f'v_add_u32 v91, {SPAN}, v91 // panel LR: lane*4 (+ tile*256 per read)']
    return o


def body(i):
    b, st = i % NB, (i % NS) * STG
    need = [('B', i, 0), ('B', i, 1)] + ([('MXSA',)] + [('SP', j) for j in range(6)] if i == 0 else [])
    if BAR2 and i + 1 < NT:
        need += [('B', i + 1, 0), ('B', i + 1, 1)]
    if BAR2 and i % 2:
        o = [f'/* DTV iteration {i} (tile {i} activations published by the barrier of iteration {i - 1}) */']
    else:
        o = [f'/* DTV iteration {i} */'] + wait(need, f'tile {i}{" and " + str(i + 1) if BAR2 and i + 1 < NT else ""} activations landed (own loads)') + \
            ['s_barrier // activations landed in every wave; earlier stages consumed']
    lds = [f'v_add_u32 v88, {st}, v8', f'v_add_u32 v89, {st}, v10',
           f'ds_read_u8 v92, v86 offset:{i * 8} // compact MXSA, K-half 0', f'ds_read_u8 v93, v86 offset:{i * 8 + 4} // K-half 1',
           *([f'ds_read_b32 v84, v91 offset:{i * 256} // activation-scale panel'] if SPRE else []),
           'ds_read_b128 v[52:55], v88 offset:0', 'ds_read_b128 v[56:59], v89 offset:0',
           'ds_read_b128 v[60:63], v88 offset:2048', 'ds_read_b128 v[64:67], v89 offset:2048',
           'ds_read_b128 v[68:71], v88 offset:4096', 'ds_read_b128 v[72:75], v89 offset:4096',
           'ds_read_b128 v[76:79], v88 offset:6144', 'ds_read_b128 v[80:83], v89 offset:6144']
    if WSP is not None:
        assert ORD == 'fly' and not (WSPLIT or BMID or FINE)
        r = i + P < NT
        b2 = 96 + 32 * ((i + P) % NB)

        def wl(j):
            d, so, imm = ALD[j]
            return issue(('W', i + P, j), f'buffer_load_dwordx4 v[{b2 + d}:{b2 + d + 3}], {WREG}, {WSRD}, {so} offen offset:{imm} nt // W tile {i + P} (spread)')
        if r:
            o += [f'/* W tile {i + P} -> VGPR buffer {(i + P) % NB}: {WSP} loads here, the rest between the MFMAs */']
            for j in range(WSP):
                o += wl(j)
        o += lds + (btile(i + A) if i + A < NT else [])
        o += wait([('W', i, j) for j in range(8)], f'tile {i} weights (own wave)')
        o += ['s_waitcnt lgkmcnt(4)', 'v_mul_u32_u24 v92, 0x101, v92', 'v_mul_u32_u24 v93, 0x101, v93',
              'v_lshl_or_b32 v87, v93, 16, v92 // scale dword [a a b b]']
        rest = list(range(WSP, 8)) if r else []
        seq = [mfma(l, b, i) for l in k0] + ['s_waitcnt lgkmcnt(0)'] + [mfma(l, b, i) for l in k1]
        for x in seq:
            o.append(x)
            if x.startswith('v_mfma') and rest:
                o += wl(rest.pop(0))
        for j in rest:
            o += wl(j)
        if r:
            o += wadv
        return o + ([] if NONOP else ['s_nop 7', 's_nop 7 // WAR: MFMA source reads before the next refill / LR'])
    if ORD == 'fly' and WSPLIT:
        o += (wtile(i + P, 0) if i + P < NT else []) + lds + ([] if BMID else (btile(i + A) if i + A < NT else []))
    elif ORD == 'fly' and BMID:
        o += (wtile(i + P) if i + P < NT else []) + lds
    elif ORD == 'fly':
        o += (wtile(i + P) if i + P < NT else []) + lds + (btile(i + A) if i + A < NT else [])
    else:
        o += (btile(i + A) if i + A < NT else []) + (wtile(i + P) if i + P < NT else []) + lds
    wall = [('W', i, j) for j in range(8)] + ([] if SPRE else [('S', i)])
    if FINE:
        o += wait([('W', i, j) for j in range(4)] + ([] if SPRE else [('S', i)]), f'tile {i} weights, K half 0')
    else:
        o += wait(wall, f'tile {i} weights (own wave)')
    o += ['s_waitcnt lgkmcnt(4)', 'v_mul_u32_u24 v92, 0x101, v92', 'v_mul_u32_u24 v93, 0x101, v93',
          'v_lshl_or_b32 v87, v93, 16, v92 // scale dword [a a b b]']
    o += [mfma(l, b, i) for l in k0] + ['s_waitcnt lgkmcnt(0)']
    if ORD == 'fly' and WSPLIT and i + P < NT:
        o += wtile(i + P, 1)
    if ORD == 'fly' and BMID and i + A < NT:
        o += btile(i + A)
    if FINE:
        o += wait(wall, f'tile {i} weights, K half 1')
    o += [mfma(l, b, i) for l in k1] + ([] if NONOP else ['s_nop 7', 's_nop 7 // WAR: MFMA source reads before the next refill / LR'])
    return o


initc = [l for l in L[skp:skp + 40] if l.startswith('v_accvgpr_write')]
assert len(initc) == 16
S = [f'/* ===== s25600 DTV fast path: P={P} NTILES={NT} (fly.py {" ".join(opts)}) ===== */',
     f's_cmp_eq_u32 s[sgprLoopCounterL], {NT}', 's_cbranch_scc0 label_DTV_Fallback', 'label_FlyEntry:'] + initc + [
     '/* activation stages: 8 KB each at LDS 0 (generator B layout, A region removed) */',
     's_sub_u32 s95, s[sgprLocalWriteBaseAddrB], 32768',
     'v_subrev_u32 v8, 32768, v8', 'v_subrev_u32 v10, 32768, v10',
     *([] if SPRE else ['v_and_b32 v85, 63, v[vgprSerial]', 'v_lshlrev_b32 v85, 2, v85 // lane*4'])]
E = []
if EARLY:
    sh, msk, mul = (3, 7, 25) if XCD8 else (1, 1, 100)
    E = [f'/* s25600b early weights: W(0..P-1) at kernel entry; tile = wg/{msk + 1} + (wg%{msk + 1})*{mul} (WGMXCC {msk + 1}, 200 WGs) */',
         f's_lshr_b32 s97, s[sgprWorkGroup0], {sh}', f's_and_b32 s98, s[sgprWorkGroup0], {msk}', f's_mul_i32 s98, s98, {mul}',
         's_add_u32 s97, s97, s98 // tile', 's_mul_i32 s98, s97, s[sgprSizesSum]', 's_lshl_b32 s98, s98, 7 // tile*128*K',
         's_add_u32 s96, s[sgprAddressA], s98', 's_addc_u32 s97, s[sgprAddressA+1], 0',
         's_lshl_b32 s98, s[sgprSizesSum], 7 // 128*K records', 's_mov_b32 s99, Srd127_96',
         's_lshl_b32 s94, s[sgprSizesSum], 4 // 16*K', 'v_lshrrev_b32 v232, 6, v0', 'v_mul_lo_u32 v232, s94, v232',
         'v_lshlrev_b32 v232, 1, v232 // w*32*K', 'v_and_b32 v233, 63, v0', 'v_lshl_add_u32 v232, v233, 4, v232 // + lane*16']
    for t in range(P):
        E += wtile(t)
    if SPRO:   # closed forms of the generic prologue's live-ins (register dumps, dump8.py / spro_check.py)
        E += [f'/* s25600b specialized prologue: launch-specific (M=25600 N=32 K=6144, 200 WGs, tile map WGMXCC {msk + 1}, ArgType 0, GEMM only) */',
              f's_lshr_b32 s2, s13, {sh}', f's_and_b32 s3, s13, {msk}', f's_mul_i32 s3, s3, {mul}', 's_add_u32 s2, s2, s3 // WorkGroup0 = tile',
              's_mov_b32 s3, 0 // WorkGroup1',
              'v_readfirstlane_b32 s73, v0', 's_lshr_b32 s73, s73, 6 // wave', 's_lshl_b32 s66, s73, 10', 's_add_u32 s66, s66, 0x8000 // LocalWriteBaseAddrB',
              'v_and_b32 v234, 15, v0', 'v_bfe_u32 v235, v234, 1, 1', 'v_lshlrev_b32 v235, 2, v235', 'v_bfe_u32 v236, v234, 3, 1',
              'v_lshl_add_u32 v235, v236, 1, v235', 'v_bfe_u32 v236, v0, 4, 2', 'v_xor_b32 v235, v236, v235', 'v_lshlrev_b32 v234, 7, v234',
              'v_lshl_add_u32 v8, v235, 4, v234', 'v_xor_b32 v236, 4, v235', 'v_lshl_add_u32 v10, v236, 4, v234',
              'v_add_u32 v8, 0x8000, v8', 'v_add_u32 v10, 0x8000, v10 // B LDS read offsets',
              's_waitcnt lgkmcnt(0) // kernel arguments',
              'v_and_b32 v234, 63, v0', 'v_bfe_u32 v235, v234, 4, 1', 'v_lshlrev_b32 v235, 2, v235', 'v_and_b32 v236, 7, v234', 'v_xor_b32 v235, v236, v235 // c',
              's_and_b32 s74, s73, 1', 's_lshl_b32 s74, s74, 1', 'v_add_u32 v236, s74, v235', 'v_and_b32 v236, 3, v236', 'v_and_b32 v235, 4, v235',
              'v_or_b32 v235, v235, v236 // swizzled 16-B column', 'v_lshrrev_b32 v234, 3, v234', 's_lshl_b32 s74, s73, 3', 'v_add_u32 v234, s74, v234 // token row',
              'v_mul_lo_u32 v234, s[sgprStrideB1J], v234', 'v_lshl_add_u32 v7, v235, 4, v234 // B global read offset',
              's_mov_b64 s[76:77], s[sgprAddressB:sgprAddressB+1]', 's_sub_u32 s78, s[sgprSizeJ], 1', 's_mul_i32 s78, s78, s[sgprStrideB1J]',
              's_add_u32 s78, s78, 256', 's_mov_b32 s79, Srd127_96 // SrdB',
              's_mov_b64 s[84:85], s[sgprAddressMXSB:sgprAddressMXSB+1]', 's_mov_b32 s86, 256', 's_mov_b32 s87, Srd127_96 // SrdMXSB',
              's_branch label_FlyEntry']
if PRO == 'fly':
    if not EARLY:
        for t in range(P):
            S += wtile(t)
    S += panels()
    for t in range(A):
        S += btile(t)
else:
    S += panels()
    for t in range(max(A, P)):
        if t < A:
            S += btile(t)
        if t < P and not EARLY:
            S += wtile(t)
for i in range(NT):
    S += body(i)
S += ['s_branch label_SkipToEnd', 'label_DTV_Fallback:', '/* ===== end DTV fast path ===== */']
h = idx(lambda l: l.startswith('/* ===== s25600 ring:'))
j = idx(lambda l: l.startswith('v_add_u32 v5, 1024, v3'), h)
L[j + 1:j + 1] = S
if EARLY:
    e = idx(lambda l: l.startswith('label_common_kernel_entry:'))
    v = idx(lambda l: l.startswith('v_mov_b32 v[vgprSerial], v0'), e)
    assert v - e < 12
    L[v + 1:v + 1] = E
    # the generic prologue must not touch the early registers
    a, z = v + 1 + len(E), idx(lambda l: l.startswith('/* ===== s25600 DTV fast path'))
    reg = re.compile(r'\bs(9[4-9])\b|s\[(9[4-9])|\bv(9[6-9]|1\d\d|2[0-2]\d|23[23])\b|v\[(9[6-9]|1\d\d|2[0-2]\d|23[23])[:\]]')
    if SPRO:
        a = z   # unreachable generic prologue
    bad = [l for l in L[a:z] if reg.search(l.split('//')[0]) and not l.startswith('.')]
    assert not bad, bad[:5]
open(dst, 'w').write('\n'.join(L))
print(f'{dst}: fly P={P} A={A} ord={ORD} pro={PRO}{" SPRE" if SPRE else ""}{" EARLY" if EARLY else ""}{" FINE" if FINE else ""}{" NEG" if NEG else ""}, max vmcnt in flight {max(len(Q), 0)} loads total')
