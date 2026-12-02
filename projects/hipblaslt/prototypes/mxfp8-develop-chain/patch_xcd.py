# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys
src, dst = map(Path, sys.argv[1:])
s = src.read_text()
a = s.index('/* remap workgroup to XCCs */')
b = s.index('label_skip_WGMXCC:', a)
x = '/* standalone XCD grouping from patch_pro.py g */\ns_and_b32 s78, s59, 7\ns_cmp_eq_u32 s78, 0\ns_cbranch_scc0 label_skip_WGMXCC\ns_lshr_b32 s78, s59, 3\ns_and_b32 s79, s13, 7\ns_lshr_b32 s75, s13, 3\ns_mul_i32 s79, s79, s78\ns_add_u32 s2, s79, s75\n'
dst.write_text(s[:a] + x + s[b:])
