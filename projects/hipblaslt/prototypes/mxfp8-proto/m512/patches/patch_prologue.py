#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Prologue trims for develop TensileLite MX subtile StreamK kernels (asm prototype).

usage: patch_prologue.py SRC.s DST.s
Base: develop e20e1a01 MT128x64x128 (kernels/d128.s); apply before patch_ring_dev.py.
1. XCC remap: the two f64 divmods by WGMXCC become shift/mask when WGMXCC is a power of two
   (develop T512 launch: WGMXCC = 8); the stock f64 path remains as fallback.
2. A/B and scale LDS-read offset setup (incl. XOR swap masks) moves from before the first
   global loads to just after the preloop's first-stage loads, so it overlaps load latency.
"""
import sys
src, dst = sys.argv[1], sys.argv[2]
L = open(src).read().split('\n')

def find(pred, start=0):
    return next(i for i in range(start, len(L)) if pred(L[i]))

# 1. XCC divmods
a = find(lambda l: l.startswith('/* divmod(old_wg, WGMXCC) */'))
b = find(lambda l: l.startswith('v_readfirstlane_b32 s80, v4'), a) + 1
assert 'divmod(numWGs, WGMXCC)' in '\n'.join(L[a:b])
fast = ['/* prologue trim: WGMXCC power of two -> shift/mask divmods */',
        's_sub_u32 s81, s58, 1', 's_and_b32 s81, s81, s58', 's_cmp_eq_u32 s81, 0', 's_cbranch_scc0 label_PT_XccSlow',
        's_ff1_i32_b32 s81, s58', 's_sub_u32 s80, s58, 1',
        's_lshr_b32 s77, s[sgprWorkGroup0], s81', 's_and_b32 s78, s[sgprWorkGroup0], s80',
        's_lshr_b32 s79, s59, s81', 's_and_b32 s80, s59, s80',
        's_branch label_PT_XccDone', 'label_PT_XccSlow:']
L = L[:a] + fast + L[a:b] + ['label_PT_XccDone:'] + L[b:]

# 2. move LR offset setup after the first-stage preloop loads
s1 = find(lambda l: l.startswith('/* LR Offset Calculation for Subtile Based Tiling */'))
e1 = find(lambda l: l.startswith('// Computing GR Offset for MXSA'), s1)
s2 = find(lambda l: l.startswith('/* LR Offset Calculation for Scale Tensors */'), e1)
e2 = find(lambda l: l.startswith('s_sub_u32 s[sgprLoopCounterL], s[sgprStreamKLocalEnd]'), s2)
lr = L[s1:e1] + L[s2:e2]
assert all('s_cbranch' not in l and not l.startswith('label_') for l in lr)
L = L[:s1] + L[e1:s2] + L[e2:]
k = find(lambda l: l.startswith('label_SkipPreloopGR:'))
L = L[:k + 1] + ['/* prologue trim: LDS-read offsets (moved after first-stage loads) */'] + lr + L[k + 1:]
open(dst, 'w').write('\n'.join(L))
print(dst, 'xcc fast path + moved', len(lr), 'LR setup lines')
