#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Force the per-tile StreamK work assignment ("USO on") in develop TensileLite StreamK kernels.

usage: patch_uso.py SRC.s DST.s
Develop's StreamK prologue already contains the per-tile mapping (each tile split over exactly
skGrid/skTiles WGs, epoch-aligned) behind bit 29 of MagicShiftItersPerTile, which only the USO
host prototype sets. The production host leaves it clear, so ranges cross tile boundaries and
the fixups chain across WGs. This sets the bit in the SGPR before its first test (shift uses
only the low 5 bits, bit 31 is masked separately), i.e. a kernel-side equivalent of the host
flag; the per-tile path falls back to the global one when skGrid % skTiles != 0.
"""
import sys
src, dst = sys.argv[1], sys.argv[2]
t = open(src).read()
key = 's_bitcmp1_b32 s[sgprMagicShiftItersPerTile], 29'
i = t.index(key)
t = t[:i] + 's_bitset1_b32 s[sgprMagicShiftItersPerTile], 29   // uso: force per-tile StreamK mapping\n' + t[i:]
open(dst, 'w').write(t)
print(dst, 'uso bit forced; tests:', t.count(key))
