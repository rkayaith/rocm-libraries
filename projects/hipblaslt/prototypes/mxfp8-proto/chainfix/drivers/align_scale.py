#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Align weight-scale LDS reads for M=1152 N=512 K=5120, MT64x48.

Usage: align_scale.py INPUT.s OUTPUT.s
Input: n512c emitted kernel or route512 chain B r6-sps.s.
Remove the odd-wave +1 byte in the scale address; after its existing
lgkmcnt(0), shift the aligned dword by 8*(wave&1). s79 is dead through
the specialized prologue and K loop, and reused only in the epilogue.
These launch-specialized inputs support exact K=5120, without a tail.
"""
import re
import sys
from pathlib import Path

src, dst = map(Path, sys.argv[1:])
s = src.read_text()
address = 'v_add3_u32 v13, v185, v186, v187'
assert s.count(address) == 1
start = s.index('/* route512 specialized prologue')
end = s.index('label_SkipToEnd:')
assert not re.search(r'\bs79\b', s[start:end])
s = s.replace(address, '\n'.join([
    'v_add_u32 v13, v185, v187     // aligned-scale-reads: omit odd-wave byte offset',
    'v_readfirstlane_b32 s79, v186 // wave & 1 (uniform within a wave)',
    's_lshl_b32 s79, s79, 3       // 8*(wave & 1)']))

if '/* n512c: B load setup' in s:
    def shift(m):
        t = int(m[1])
        return f'v_lshrrev_b32 v{18 + t % 2}, s79, v{18 + t % 2} // aligned-scale-reads: tile {t}\n' + m[0]
    s, n = re.subn(r'v_perm_b32 v\d+, v\d+, v\d+, s82\s+// tile48 scale realign \((\d+)\)', shift, s)
    assert n == 20, n
else:
    # Each full-tile realignment block follows the existing LDS completion
    # wait. MXSB v84/v86 accompanies MXSA v18/v19 respectively.
    def shift(m):
        a = 18 if int(m[1]) == 84 else 19
        return f'v_lshrrev_b32 v{a}, s79, v{a} // aligned-scale-reads\n' + m[0]
    s, n = re.subn(r'v_perm_b32 v(84|86), v\d+, v\d+, s82[^\n]*', shift, s)
    assert n == 9, n
dst.write_text(s)
print(f'{dst}: aligned address, {n} scale realignment blocks; s79 shift')
