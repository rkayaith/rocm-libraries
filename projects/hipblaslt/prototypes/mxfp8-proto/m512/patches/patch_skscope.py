#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Narrow the memory scope of StreamK partials/flags (asm prototype).

usage: patch_skscope.py SRC.s DST.s {sc0|sc1|none}
The generated StreamK fixup writes partials and flags, and polls/reads them, with sc0 sc1
(system scope: write-through past L2, reads miss L2). With WGMXCC=8 grouping (develop T512:
216 WGs, 27 per XCD, 3 WGs per tile, 27 % 3 == 0) the three WGs of a tile share one XCD's L2,
so L2 is a sufficient coherence point. 'sc0' keeps L1 bypass only; 'none' drops both bits
(stores write through L1 anyway; loads would then need L1 misses - kept as a negative probe).
"""
import re, sys
src, dst, mode = sys.argv[1], sys.argv[2], sys.argv[3]
new = {'sc0': ' sc0', 'sc1': ' sc1', 'none': ''}[mode]
out, n = [], 0
for l in open(src).read().split('\n'):
    s = l.split('//')[0]
    if ' sc0 sc1' in s and re.match(r'\s*buffer_(load|store)_dword', s):
        l = l.replace(' sc0 sc1', new, 1); n += 1
    out.append(l)
open(dst, 'w').write('\n'.join(out))
print(dst, mode, 'rewritten', n)
