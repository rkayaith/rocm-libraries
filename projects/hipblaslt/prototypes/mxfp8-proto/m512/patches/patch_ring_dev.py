#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""N-stage A/B LDS ring for develop's DU128 PGR2 MX subtile kernels (asm prototype).

usage: patch_ring_dev.py SRC.s DST.s N [D] [nobar]
Base: rocm-libraries develop e20e1a01 TensileLite, MT128x64x128 4-wave PGR2 PLR0 DTL
(develop T=512 production record, Origami sol 61/292); see round5/t512/cfg/dev128.yaml.

- A/B GR m0 bases and A/B LR VGPR offsets rotate through N stages of the generator's
  stage stride (XOR swaps replaced; s62 temp + LR delta, s63 LR stage counter; s60-61 stay the scale swap masks).
  MX scales keep the generator's 2-buffer XOR scheme (their period is 2 iterations; the
  scale slots live in stage 0/1's unused 24K..32K window, which A/B never touch).
- Prefetch distance D (default N-1): preloop issues A/B for iterations 2..D-1 as well.
- Main-loop vmcnt waits recomputed exactly for D (scale loads every even iteration).
- A/B SRD num_records zeroed when no real prefetch is left (surplus loads become OOB no-ops).
- nobar (requires D=N-1): drop the per-iteration write-after-read barrier.
"""
import os, re, sys

src, dst, n = sys.argv[1], sys.argv[2], int(sys.argv[3])
d = int(sys.argv[4]) if len(sys.argv) > 4 and sys.argv[4].isdigit() else n - 1
nobar = 'nobar' in sys.argv[4:]
assert 2 <= d <= n and d <= 3 and (not nobar or d == n - 1)
L = open(src).read().split('\n')
sblk = []
if d == 3:
    # Scale blocks (2 iterations each) must land before the A/B data barrier that precedes
    # their LDS read. With D=3 that means issuing them one iteration earlier, in the odd (C1)
    # copy right after its A loads; the preloop issues block 1 with A/B stage 2. num_records
    # shrink is clamped at 0 because the scale SRD now advances once more.
    c0 = next(i for i, l in enumerate(L) if '/* MAINLOOP_C0 start */' in l)
    c0e = next(i for i in range(c0, len(L)) if '/* MAINLOOP_C0 end */' in L[i])
    a = next(i for i in range(c0, c0e) if '/* Scale SRD update: MXSA += 256 */' in L[i])
    b = next(i for i in range(a, c0e) if 's_xor_b32 s[sgprLocalWriteBaseAddrMXSB]' in L[i]) + 1
    g = next(i for i in range(b, c0e) if '/* Scale GR: MXSA' in L[i])
    h = next(i for i in range(g, c0e) if 'buffer_load_dwordx4 v14, s[sgprSrdMXSB' in L[i]) + 1
    for l in L[a:b] + L[g:h]:
        sblk.append(l)
        m = re.match(r's_sub_u32 s\[(sgprSrdMXS[AB])\+2\]', l)
        if m:
            sblk.append(f's_cselect_b32 s[{m.group(1)}+2], 0, s[{m.group(1)}+2]   // ring: clamp num_records at 0')
    L = L[:a] + L[b:g] + L[h:]
    c1 = next(i for i, l in enumerate(L) if '/* MAINLOOP_C1 start */' in l)
    k = next(i for i in range(c1, len(L)) if 's_xor_b32 s[sgprLocalWriteBaseAddrB]' in L[i]) + 1
    L = L[:k] + ['/* ring: scale block moved here from C0 (D=3) */'] + sblk + L[k:]
txt = '\n'.join(L)
stride = int(re.search(r's_add_u32 s\[sgprSwapA\], s\[sgprLocalWriteBaseAddrA\], (\d+)', txt).group(1))
lds = int(re.search(r'\.amdhsa_group_segment_fixed_size (\d+)', txt).group(1))
assert lds == 2 * stride, (lds, stride)

# preloop: iteration-1 A/B block between 'label_SubtilePreloopNoMT1' branch and its vmcnt wait
i0 = next(i for i, l in enumerate(L) if 's_cbranch_scc1 label_SubtilePreloopNoMT1' in l)
i1 = next(i for i in range(i0, len(L)) if L[i].startswith('s_waitcnt vmcnt('))
blk = L[i0 + 1:i1]
nab = sum('buffer_load' in l for l in blk)
assert nab == 6, nab

def sc(j):  # scale loads issued in iteration j (C0 copies = even iterations)
    return 2 if j % 2 == 0 else 0

def wait_for(i):
    # Younger A/B loads after iteration i+1's data: iterations i+2..i+D-1 (6 each) + A(i+D) (4).
    # Scale loads are deliberately not counted as slack: counting them (exact in-order model)
    # gave non-deterministic results at N=2, i.e. they do not retire in issue order with A/B;
    # the generator's own PGR2 waits follow the same rule.
    return nab * (d - 2) + 4

def rot_gr(reg):
    return [f's_add_u32 s[{reg}], s[{reg}], {stride}            // ring: next stage',
            f's_sub_u32 s62, s[{reg}], {n * stride}',
            f's_cselect_b32 s[{reg}], s[{reg}], s62             // ring: wrap after {n} stages']

lr_first = ['s_add_u32 s63, s63, 1                  // ring LR: stage++',
            f's_cmp_eq_u32 s63, {n}', f's_mov_b32 s62, {stride}',
            f's_cselect_b32 s62, {-(n - 1) * stride}, s62', 's_cselect_b32 s63, 0, s63']

out, cnt = [], {'gr': 0, 'lr': 0, 'wait': 0, 'srd': 0, 'bar': 0}
copy, in_loop, first_bar = None, False, False
for i, l in enumerate(L):
    s = l.split('//')[0].strip()
    if l.startswith('label_LoopBeginL:'): in_loop = True
    if l.startswith('label_SkipMainloop:'): in_loop = False
    if '/* MAINLOOP_C0 start */' in l: copy, first_bar = 0, True
    if '/* MAINLOOP_C1 start */' in l: copy, first_bar = 1, True
    m = re.match(r's_xor_b32 s\[(sgprLocalWriteBaseAddr[AB])\], s\[\1\], s\[sgprSwap[AB]\]$', s)
    if m:
        out += rot_gr(m.group(1)); cnt['gr'] += 1; continue
    m = re.match(r'v_xor_b32 v(2|4|7|9), v\1, v\d+$', s)
    if m and i > i1:
        if m.group(1) == '2': out += lr_first
        out.append(f'v_add_u32 v{m.group(1)}, s62, v{m.group(1)}   // ring LR rotate'); cnt['lr'] += 1; continue
    if in_loop and s == 's_barrier' and first_bar:
        first_bar = False
        if nobar:
            out.append('// ring nobar: removed write-after-read barrier'); cnt['bar'] += 1; continue
    if in_loop and s.startswith('s_waitcnt vmcnt(') and not os.environ.get('RING_KEEPWAIT'):
        w = wait_for(copy)  # parity of the copy = parity of the iteration
        out.append(f's_waitcnt vmcnt({w})                       // ring: D={d} exact'); cnt['wait'] += 1; continue
    if i == i1:  # preloop: extra A/B stages, then wait for iteration 0 only
        for k in range(2, d):
            out.append(f'/* ring: preloop A/B stage {k} */')
            for t in ('A', 'B'):
                out += [f's_add_u32 s[sgprSrd{t}], s[sgprSrd{t}], 128',
                        f's_addc_u32 s[sgprSrd{t}+1], s[sgprSrd{t}+1], 0'] + rot_gr(f'sgprLocalWriteBaseAddr{t}')
            out += blk + (sblk if k == 2 else [])
        assert s == 's_waitcnt vmcnt(6)', s
        out.append(f's_waitcnt vmcnt({nab * (d - 1)})                 // ring: iteration 0 complete')
        continue
    if l.startswith('label_SkipPreloopGR:'):
        out += [l, 's_mov_b32 s63, 0                          // ring LR stage counter']; continue
    out.append(l)
    if in_loop and not os.environ.get('RING_NOSRD') and re.match(r's_sub_u32 s\[sgprLoopCounterL\], s\[sgprLoopCounterL\], 1', s):
        out.append(f's_cmp_le_u32 s[sgprLoopCounterL], {d}     // ring: no real prefetch left?')
        out += [f's_cselect_b32 s[sgprSrd{t}+2], 0, s[sgprSrd{t}+2]' for t in ('A', 'B')]
        cnt['srd'] += 1
t = '\n'.join(out)
t = re.sub(r'(\.amdhsa_group_segment_fixed_size )\d+', rf'\g<1>{n * stride}', t)
t = re.sub(r'(\.group_segment_fixed_size:\s+)\d+', rf'\g<1>{n * stride}', t)
assert (cnt['wait'] == 2 or os.environ.get('RING_KEEPWAIT')) and (cnt['srd'] == 2 or os.environ.get('RING_NOSRD')), cnt
open(dst, 'w').write(t)
print(dst, 'N', n, 'D', d, 'nobar', nobar, 'stride', stride, 'LDS', n * stride, 'waits C0/C1', wait_for(0), wait_for(1), cnt)
