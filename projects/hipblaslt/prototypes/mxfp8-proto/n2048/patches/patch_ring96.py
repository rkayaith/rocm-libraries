#!/usr/bin/env python3
"""N-stage A/B LDS ring for develop's MT96x128x128 MX subtile kernel (n2048 asm prototype, lds-ring).

usage: patch_ring96.py SRC.s DST.s N [D]
Base: rocm-libraries develop e20e1a01 TensileLite MT96x128x128, MIWaveTile [6,2], WaveGroup [1,4], PGR2 PLR0 DTL
(the M=1152 N=2048 K=5120 production record, Origami sol 321; cfg/prod.yaml). Adapted from round5/t512 patch_ring_dev.py.

Generated schedule per iteration j (C0 = even j, C1 = odd j): A/B LR of j's remainder + scale LR (C0 only),
barrier 1, A(j+2) 3 loads, B(j+2) 2 loads, [C0: scale SRD/LDS-base update], vmcnt(5), barrier 2, A/B LR of j+1,
B(j+2) 2 loads, [C0: scale loads covering iterations j+2, j+3]. Stage stride 36864 B (A 0..12K, B 12K..28K, scales
28K..36K of stages 0/1 only, 2-buffer XOR scheme kept).

Changes:
- A/B GR m0 bases and A/B LR VGPR offsets (v2, v4, v8, v10) rotate through N stages (XOR swaps replaced; s100 temp,
  s101 LR stage counter). Distance D (default N): the preloop issues A/B for iterations 2..D-1 as well.
- C0 scale SRD/LDS-base update + scale loads move to right after barrier 1, before the A/B loads, so that the
  scale loads no longer force the youngest A/B loads to complete.
- Main-loop vmcnt waits recomputed for in-order completion: C0 = loads after B2(j+1); C1 = min(after B2(j+1),
  after the previous C0 scale loads).
- A/B SRD num_records zeroed when no real prefetch is left (surplus loads become OOB no-ops).
"""
import re, sys

src, dst, n = sys.argv[1], sys.argv[2], int(sys.argv[3])
d = int(sys.argv[4]) if len(sys.argv) > 4 else n
assert 2 <= d <= n
L = open(src).read().split('\n')
txt = '\n'.join(L)
stride = int(re.search(r's_add_u32 s\[sgprSwapA\], s\[sgprLocalWriteBaseAddrA\], (\d+)', txt).group(1))
lds = int(re.search(r'\.amdhsa_group_segment_fixed_size (\d+)', txt).group(1))
assert lds == 2 * stride == 73728, (lds, stride)
assert n * stride <= 163840

# ---- move C0 scale blocks to right after barrier 1
c0 = L.index('/* MAINLOOP_C0 start */'); c0e = L.index('/* MAINLOOP_C0 end */')
b1 = next(i for i in range(c0, c0e) if L[i].startswith('s_barrier'))
a = next(i for i in range(c0, c0e) if '/* Scale SRD update: MXSA += 256 */' in L[i])
b = next(i for i in range(a, c0e) if L[i].startswith('s_xor_b32 s[sgprLocalWriteBaseAddrMXSB]')) + 1
g = next(i for i in range(c0, c0e) if '/* Scale GR: MXSA' in L[i])
h = next(i for i in range(g, c0e) if L[i].startswith('buffer_load_dwordx4 v15, s[sgprSrdMXSB')) + 1
assert b1 < a < b < g < h
blk = ['/* ring: scale SRD update + scale loads moved before the A/B loads */'] + L[a:b] + L[g:h]
L = L[:b1 + 1] + blk + L[b1 + 1:a] + L[b:g] + L[h:]

# preloop: iteration-1 A/B block between the NoMT1 branch and its vmcnt wait
i0 = next(i for i, l in enumerate(L) if 's_cbranch_scc1 label_SubtilePreloopNoMT1' in l)
i1 = next(i for i in range(i0, len(L)) if L[i].startswith('s_waitcnt vmcnt('))
pblk = L[i0 + 1:i1]
nab = sum('buffer_load' in l for l in pblk)
assert nab == 7, nab
NA, NB1, NB2, NS = 3, 2, 2, 2
it = lambda j: nab + (NS if j % 2 == 0 else 0)   # loads issued in iteration j (C0 has the scale loads)

def wait_for(par):
    # loads issued after B2(j+1) (issued at the end of iteration j+1-D) up to this wait in iteration j
    pre = (NS if par == 0 else 0) + NA + NB1
    after_b2 = pre + sum(it(par - k) for k in range(1, d - 1))
    if par == 1:  # previous C0 (j-1) scale loads must have landed before C0 j+1 reads them
        after_s = (NA + NB1 + NB2) + pre
        return min(after_b2, after_s)
    return after_b2

def rot_gr(reg):
    return [f's_add_u32 s[{reg}], s[{reg}], {stride}            // ring: next stage',
            f's_sub_u32 s100, s[{reg}], {n * stride}',
            f's_cselect_b32 s[{reg}], s[{reg}], s100             // ring: wrap after {n} stages']

lr_first = ['s_add_u32 s101, s101, 1                  // ring LR: stage++',
            f's_cmp_eq_u32 s101, {n}', f's_mov_b32 s100, {stride}',
            f's_cselect_b32 s100, {-(n - 1) * stride}, s100', 's_cselect_b32 s101, 0, s101']

out, cnt = [], {'gr': 0, 'lr': 0, 'wait': 0, 'srd': 0}
copy, in_loop = None, False
for i, l in enumerate(L):
    s = l.split('//')[0].strip()
    if l.startswith('label_LoopBeginL:'): in_loop = True
    if l.startswith('label_SkipMainloop:'): in_loop = False
    if '/* MAINLOOP_C0 start */' in l: copy = 0
    if '/* MAINLOOP_C1 start */' in l: copy = 1
    m = re.match(r's_xor_b32 s\[(sgprLocalWriteBaseAddr[AB])\], s\[\1\], s\[sgprSwap[AB]\]$', s)
    if m:
        out += rot_gr(m.group(1)); cnt['gr'] += 1; continue
    m = re.match(r'v_xor_b32 v(2|4|8|10), v\1, v\d+$', s)
    if m and i > i1:
        if m.group(1) == '2': out += lr_first
        out.append(f'v_add_u32 v{m.group(1)}, s100, v{m.group(1)}   // ring LR rotate'); cnt['lr'] += 1; continue
    if in_loop and s.startswith('s_waitcnt vmcnt('):
        w = wait_for(copy)
        out.append(f's_waitcnt vmcnt({w})                       // ring: N={n} D={d}'); cnt['wait'] += 1; continue
    if i == i1:  # preloop: extra A/B stages, then wait for iteration 0 only
        assert s == 's_waitcnt vmcnt(7)', s
        for k in range(2, d):
            out.append(f'/* ring: preloop A/B iteration {k} */')
            for t in ('A', 'B'):
                out += [f's_add_u32 s[sgprSrd{t}], s[sgprSrd{t}], 128',
                        f's_addc_u32 s[sgprSrd{t}+1], s[sgprSrd{t}+1], 0'] + rot_gr(f'sgprLocalWriteBaseAddr{t}')
            out += pblk
        out.append(f's_waitcnt vmcnt({nab * (d - 1)})                 // ring: iteration 0 complete')
        continue
    if l.startswith('label_SkipPreloopGR:'):
        out += [l, 's_mov_b32 s101, 0                          // ring LR stage counter']; continue
    out.append(l)
    if in_loop and re.match(r's_sub_u32 s\[sgprLoopCounterL\], s\[sgprLoopCounterL\], 1', s):
        out.append(f's_cmp_le_u32 s[sgprLoopCounterL], {d}     // ring: no real prefetch left?')
        out += [f's_cselect_b32 s[sgprSrd{t}+2], 0, s[sgprSrd{t}+2]' for t in ('A', 'B')]
        cnt['srd'] += 1
t = '\n'.join(out)
t = re.sub(r'(\.amdhsa_group_segment_fixed_size )\d+', rf'\g<1>{n * stride}', t)
t = re.sub(r'(\.group_segment_fixed_size:\s+)\d+', rf'\g<1>{n * stride}', t)
t = t.replace('.amdhsa_next_free_sgpr 100 ', '.amdhsa_next_free_sgpr 102 ')
t = re.sub(r'(\.sgpr_count:\s+)100', r'\g<1>102', t)
assert cnt['wait'] == 2 and cnt['srd'] == 2, cnt
open(dst, 'w').write(t)
print(dst, 'N', n, 'D', d, 'stride', stride, 'LDS', n * stride, 'waits C0/C1', wait_for(0), wait_for(1), cnt)
