#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Prologue fast path for f44 kernels: power-of-two WGM tile mapping with shifts (close512 asm prototype).

usage: patch_pro44.py SRC.s DST.s
At label_WGMPositive, when WGM and the last-block divisor are powers of two, the three f64
reciprocal divisions of the generated WGM mapping are replaced by shifts/masks; otherwise the
generated path runs.
"""
import sys
src, dst = sys.argv[1], sys.argv[2]
t = open(src).read()
W0, W1, N0, N1 = 's[sgprWorkGroup0]', 's[sgprWorkGroup1]', 's[sgprNumWorkGroups0]', 's[sgprNumWorkGroups1]'
c = ['/* close512 fast path: power-of-two WGM */',
     's_bcnt1_i32_b32 s56, s12', 's_cmp_eq_u32 s56, 1', 's_cbranch_scc0 label_FPW_Slow',
     's_ff1_i32_b32 s57, s12                    // log2 WGM',
     f's_lshr_b32 s13, {W1}, s57                // blockId', 's_sub_u32 s56, s12, 1', f's_and_b32 s56, {W1}, s56',
     f's_mul_i32 s56, s56, {N0}', f's_add_u32 s56, s56, {W0}           // wgSerial',
     f's_lshr_b32 s14, {N1}, s57               // numFullBlocks', 's_sub_u32 s15, s12, 1', f's_and_b32 s15, {N1}, s15',
     's_cmp_eq_u32 s15, 0', 's_cmov_b32 s15, s12', 's_cmp_ge_u32 s13, s14', 's_cselect_b32 s14, s15, s12   // divisor',
     's_bcnt1_i32_b32 s15, s14', 's_cmp_eq_u32 s15, 1', 's_cbranch_scc0 label_FPW_Slow',
     's_ff1_i32_b32 s15, s14', f's_lshr_b32 {W0}, s56, s15', 's_sub_u32 s57, s14, 1', f's_and_b32 {W1}, s56, s57',
     's_mul_i32 s13, s13, s12', f's_add_u32 {W1}, {W1}, s13         // wg1 += blockId * WGM',
     's_branch label_WGM', 'label_FPW_Slow:']
key = 'label_WGMPositive:'
assert t.count('\n' + key) == 1
t = t.replace('\n' + key, '\n' + key + '\n' + '\n'.join(c), 1)
open(dst, 'w').write(t)
print(dst, 'pow2 WGM fast path')
