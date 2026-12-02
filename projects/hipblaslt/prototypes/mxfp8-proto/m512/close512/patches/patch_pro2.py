#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Prologue fast paths for F == 3 per-tile StreamK and WGM == 3 (close512 asm prototype).

usage: patch_pro2.py SRC.s DST.s [sk] [wgm]   (default: both)
sk : in both StreamK split-init copies (init + persistent-loop update), when skGrid == 3*skTiles
     skip the two float-reciprocal divisions (F = skGrid/skTiles, q = idx/F) and use
     q = mul_hi(idx, 0xAAAAAAAB) >> 1, s = idx - 3q; rejoin the generic per-tile formulas.
wgm: when WGM == 3 replace the three f64-reciprocal divisions of the WGM tile mapping by
     magic/shift divisions (divisor of the last block is 1, 2 or 3).
Everything else takes the generic path.
"""
import sys
src, dst = sys.argv[1], sys.argv[2]
opts = sys.argv[3:] or ['sk', 'wgm']
L = open(src).read().split('\n')

def find(pred, start=0, end=None):
    for i in range(start, len(L) if end is None else end):
        if pred(L[i]): return i
    raise SystemExit('not found')

if 'sk' in opts:
    for n, lab in enumerate(('label_SK_PerTileExtraIters:', 'label_SK_PerTileExtraIters_1:')):
        p = find(lambda l: l.startswith(lab))
        q = find(lambda l: l.startswith('s_add_u32 s15, s[sgprItersPerTile], 1'), p)
        L.insert(q, f'label_FP{n}_QS:')
        f = max(i for i in range(p) if L[i].startswith('v_cvt_f32_u32 v1, s[sgprskTiles]') and 'F = skGrid' in L[i])
        L[f:f] = ['/* close512 fast path: F == 3 per-tile StreamK split */',
                  's_mul_i32 s15, s[sgprskTiles], 3', 's_cmp_eq_u32 s15, s[sgprskGrid]', f's_cbranch_scc0 label_FP{n}_Slow',
                  's_mov_b32 s12, 3                                   // F',
                  's_mul_hi_u32 s13, s[sgprPersistentWorkGroupIndex], 0xaaaaaaab', 's_lshr_b32 s13, s13, 1   // q = idx / 3',
                  's_mul_i32 s14, s13, 3', 's_sub_u32 s14, s[sgprPersistentWorkGroupIndex], s14   // s = idx % 3',
                  f's_branch label_FP{n}_QS', f'label_FP{n}_Slow:']

if 'wgm' in opts:
    p = find(lambda l: l.startswith('label_WGMPositive:'))
    W0, W1, N0, N1 = 's[sgprWorkGroup0]', 's[sgprWorkGroup1]', 's[sgprNumWorkGroups0]', 's[sgprNumWorkGroups1]'
    L[p + 1:p + 1] = ['/* close512 fast path: WGM == 3 */',
        's_cmp_eq_u32 s12, 3', 's_cbranch_scc0 label_FPW_Slow',
        f's_mul_hi_u32 s13, {W1}, 0xaaaaaaab', 's_lshr_b32 s13, s13, 1             // blockId = wg1 / 3',
        's_mul_i32 s56, s13, 3', f's_sub_u32 s56, {W1}, s56', f's_mul_i32 s56, s56, {N0}', f's_add_u32 s56, s56, {W0}   // wgSerial',
        f's_mul_hi_u32 s14, {N1}, 0xaaaaaaab', 's_lshr_b32 s14, s14, 1             // numFullBlocks',
        's_mul_i32 s15, s14, 3', f's_sub_u32 s15, {N1}, s15', 's_cmp_eq_u32 s15, 0', 's_cmov_b32 s15, 3',
        's_cmp_ge_u32 s13, s14', 's_cselect_b32 s14, s15, 3                 // divisor 1..3',
        's_cmp_eq_u32 s14, 3', 's_cbranch_scc1 label_FPW_D3', 's_cmp_eq_u32 s14, 2', 's_cbranch_scc1 label_FPW_D2',
        f's_mov_b32 {W0}, s56', f's_mov_b32 {W1}, 0', 's_branch label_FPW_End',
        'label_FPW_D2:', f's_lshr_b32 {W0}, s56, 1', f's_and_b32 {W1}, s56, 1', 's_branch label_FPW_End',
        'label_FPW_D3:', f's_mul_hi_u32 {W0}, s56, 0xaaaaaaab', f's_lshr_b32 {W0}, {W0}, 1',
        f's_mul_i32 {W1}, {W0}, 3', f's_sub_u32 {W1}, s56, {W1}',
        'label_FPW_End:', 's_mul_i32 s13, s13, 3', f's_add_u32 {W1}, {W1}, s13   // wg1 += blockId * WGM',
        's_branch label_WGM', 'label_FPW_Slow:']
open(dst, 'w').write('\n'.join(L))
print(dst, 'prologue fast paths', opts)
