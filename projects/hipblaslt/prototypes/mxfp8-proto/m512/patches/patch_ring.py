#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""N-stage LDS ring for TensileLite MX subtile PGR2 kernels (asm prototype).

usage: patch_ring.py SRC.s DST.s N [D] [nobar]
N LDS stages, prefetch distance D (default N: the stage being consumed is refilled in the
same iteration, as the generator does for N=2). With D=N-1 the refilled stage was consumed
in the previous iteration, so 'nobar' can drop the two write-after-read barriers per
iteration (FlyDSL's scheme: one data barrier per K-half).
Base: TensileLite MT64x64x256 / MT32x64x256 DTL PGR2 kernels generated from d9536a22 (+tgap
gen-tree.diff), e.g. round5/t512/kernels/m64.s.

The generator double-buffers LDS (two stages selected with XOR swaps). This patch:
- replaces every GR m0-base XOR swap with "advance one stage, wrap after N stages";
- replaces every LR VGPR-offset XOR swap with the same rotation (scalar stage counter s61,
  delta in s62; s60 is a temp; s60-s63 were the swap masks);
- issues N-2 extra prefetch stages in the preloop (copies of the preloop's second stage);
- loosens the main-loop vmcnt waits for N-1 stages in flight (10 loads per stage per wave);
- zeroes num_records of the A/B/MXSA/MXSB SRDs once the remaining loop count <= N, so the
  main loop's surplus prefetches (beyond K) become out-of-bounds no-ops;
- grows the static LDS to N stages.
"""
import re, sys

src, dst, n = sys.argv[1], sys.argv[2], int(sys.argv[3])
d = int(sys.argv[4]) if len(sys.argv) > 4 else n
nobar = 'nobar' in sys.argv[5:]
assert d in (n, n - 1) and d >= 2
L = open(src).read().split('\n')
txt = '\n'.join(L)
stride = int(re.search(r's_add_u32 s\[sgprSwapA\], s\[sgprLocalWriteBaseAddrA\], (\d+)', txt).group(1))
loads_per_stage = None
out = []

# preloop second-stage block: lines after 'label_SkipToNLL' branch up to 's_cmp_le_u32 ..., 2' in PRELOOP
i0 = next(i for i, l in enumerate(L) if 's_cbranch_scc1 label_SkipToNLL' in l)
i1 = next(i for i in range(i0, len(L)) if re.match(r's_cmp_le_u32 s\[sgprLoopCounterL\], 2', L[i]))
stage_block = L[i0 + 1:i1]
loads_per_stage = sum('buffer_load' in l for l in stage_block)
assert loads_per_stage == 10, loads_per_stage

def rot_gr(reg):
    return [f's_add_u32 s[{reg}], s[{reg}], {stride}            // ring: next stage',
            f's_sub_u32 s60, s[{reg}], {n * stride}             // ring: borrow if inside',
            f's_cselect_b32 s[{reg}], s[{reg}], s60             // ring: wrap after {n} stages']

lr_first = ['s_add_u32 s61, s61, 1                  // ring LR: stage++',
            f's_cmp_eq_u32 s61, {n}',
            f's_mov_b32 s62, {stride}',
            f's_cselect_b32 s62, {-(n - 1) * stride}, s62  // ring LR: wrap delta',
            's_cselect_b32 s61, 0, s61']

waits = {f'vmcnt({loads_per_stage})': f'vmcnt({loads_per_stage * (d - 1)})',
         f'vmcnt({loads_per_stage - 1})': f'vmcnt({loads_per_stage * d - 11})'}
bar_idx = 0
in_loop = False
cnt = {'gr': 0, 'lr': 0, 'wait': 0, 'srd': 0}
for i, l in enumerate(L):
    s = l.split('//')[0].strip()
    m = re.match(r's_xor_b32 s\[(sgprLocalWriteBaseAddr\w+)\], s\[\1\], s\[sgprSwap\w+\]$', s)
    if m:
        out += rot_gr(m.group(1)); cnt['gr'] += 1; continue
    m = re.match(r'v_xor_b32 v(\d+), v\1, v(\d+)$', s)
    if m and i > i1:
        if m.group(1) == '2':
            out += lr_first
        out.append(f'v_add_u32 v{m.group(1)}, s62, v{m.group(1)}   // ring LR rotate'); cnt['lr'] += 1; continue
    if l.startswith('label_LoopBeginL:'):
        in_loop = True
    if l.startswith('label_SkipMainloop:'):
        in_loop = False
    if in_loop and s == 's_barrier':
        bar_idx += 1
        if nobar and bar_idx % 2 == 0:  # 2nd and 4th barrier of each loop copy
            out.append('// ring nobar: removed write-after-read barrier'); cnt.setdefault('bar', 0); cnt['bar'] += 1; continue
    if in_loop and s.startswith('s_waitcnt vmcnt('):
        k = s.split()[1]
        assert k in waits, (i, s)
        out.append(l.replace(k, waits[k])); cnt['wait'] += 1; continue
    if l.startswith('label_SkipPreloopGR:'):
        out += [l, 's_mov_b32 s61, 0                          // ring LR stage counter']; continue
    if i == i1:  # extra preloop stages
        for k in range(2, d):
            out.append(f'/* ring: preloop stage {k} */')
            for t in ('A', 'B', 'MXSA', 'MXSB'):
                out += [f's_add_u32 s[sgprSrd{t}], s[sgprSrd{t}], 256',
                        f's_addc_u32 s[sgprSrd{t}+1], s[sgprSrd{t}+1], 0']
                out += rot_gr(f'sgprLocalWriteBaseAddr{t}')
            out += stage_block
    out.append(l)
    if in_loop and re.match(r's_sub_u32 s\[sgprLoopCounterL\], s\[sgprLoopCounterL\], 1', s):
        out.append(f's_cmp_le_u32 s[sgprLoopCounterL], {d}     // ring: no real prefetch left?')
        for t in ('A', 'B', 'MXSA', 'MXSB'):
            out.append(f's_cselect_b32 s[sgprSrd{t}+2], 0, s[sgprSrd{t}+2]')
        cnt['srd'] += 1
txt = '\n'.join(out)
lds = int(re.search(r'\.amdhsa_group_segment_fixed_size (\d+)', txt).group(1))
assert lds == 2 * stride, (lds, stride)
txt = re.sub(r'(\.amdhsa_group_segment_fixed_size )\d+', rf'\g<1>{n * stride}', txt)
txt = re.sub(r'(\.group_segment_fixed_size:\s+)\d+', rf'\g<1>{n * stride}', txt)
assert cnt['wait'] == 4 and cnt['srd'] == 2, cnt
open(dst, 'w').write(txt)
print(dst, 'N', n, 'D', d, 'nobar', nobar, 'stride', stride, 'LDS', n * stride, cnt)
