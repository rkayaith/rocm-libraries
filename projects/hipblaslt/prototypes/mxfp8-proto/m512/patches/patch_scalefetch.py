#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Compact MX-scale global reads for TensileLite DTL subtile kernels (asm prototype).

usage: patch_scalefetch.py SRC.s DST.s
The generated MXSA/MXSB DTL loads use groupId = serial/16 over the whole workgroup, so a
256-thread WG fetches 16 scale groups (16 x 32 rows x 8 B) per DepthU=256 iteration although
the tile needs only MT/32 groups. This patch points the per-lane offsets of the surplus lanes
out of bounds (no memory traffic, same instruction stream and vmcnt accounting).
"""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
t = open(src).read()
mt0 = int(re.search(r'^\.set MT0, (\d+)', t, re.M).group(1))
mt1 = int(re.search(r'^\.set MT1, (\d+)', t, re.M).group(1))
n = 0
for name, mt in (('MXSA', mt0), ('MXSB', mt1)):
    pat = re.compile(r'(v_add_u32 (v\d+), \2, (v\d+)\s+// Final offset calc\n)')
    # locate the "Computing GR Offset for <name>" block's final offset line
    i = t.index(f'// Computing GR Offset for {name}')
    m = pat.search(t, i)
    lanes = 16 * (mt // 32)
    add = (f'v_cmp_gt_u32 vcc, {lanes}, v[vgprSerial]           // scalefetch: only {mt // 32} groups needed\n'
           f'v_mov_b32 {m.group(3)}, 0x7ffffff0\n'
           f'v_cndmask_b32 {m.group(2)}, {m.group(3)}, {m.group(2)}, vcc   // surplus lanes -> OOB\n')
    t = t[:m.end()] + add + t[m.end():]
    n += 1
open(dst, 'w').write(t)
print(dst, 'MT', mt0, mt1, 'patched', n)
