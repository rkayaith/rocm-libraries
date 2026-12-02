#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""COL16_4R16 preshuffled weight (A) reads for develop MT128x64x128 DTL subtile kernels (asm prototype).

usage: patch_preshuffle_dev.py SRC.s DST.s     (apply last, after ring/prologue/last-arrival)
Weight bytes are aiter shuffle_weight(W, (16, 16)): per 16-row group and 32-byte K slice, 512
contiguous bytes ordered [16-byte chunk (2)][row (16)][16 bytes]. A 16x128 LDS panel (one MFMA
A subtile, 2048 B) is then one contiguous 2048-byte run at rowgroup*16*K + (k0/32)*512, so:
- GR: each wave/load copies its 1 KB half-panel linearly (lane*16); per-load soffsets (16 rows
  * stride) are unchanged (16*K bytes per rowgroup); K advance per DepthU=128 step is 2048 B.
- LR: MFMA 16x16x128 lane group g holds K bytes [16g,+16) and [64+16g,+16) of row l%16
  (the stock swizzled LDS reads chunks g and g+4) -> panel offsets 256*g + 16*row and +1024.
- A's buffer limit is widened (tile rows stay inside the matrix; offsets reach 8*16*K).
B (activations), scales and everything else are unchanged.
"""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
t = open(src).read()
n = {}
def sub(pat, rep, count=0):
    global t
    t, k = re.subn(pat, rep, t, count=count, flags=re.M)
    n[pat[:40]] = k
    assert k, pat
# GR offset for A: v1 = 1024*(w%2) + 64*strideA*(w/2) + 16*lane
sub(r'^(v_add_u32 v1, v25, v24\s+// A: GR row_offset)$', r'''\1
v_lshrrev_b32 v26, 6, v[vgprSerial]                // preshuffle: waveId
v_and_b32 v27, 1, v26
v_lshlrev_b32 v27, 10, v27                         // (w%2) * 1 KB half-panel
v_lshrrev_b32 v26, 1, v26
s_lshl_b32 s73, s[sgprStrideA0I], 6                // 64 rows = 4 rowgroups * 16*K
v_mul_lo_u32 v26, s73, v26
v_add_u32 v27, v27, v26
v_and_b32 v26, 63, v[vgprSerial]
v_lshlrev_b32 v26, 4, v26
v_add_u32 v1, v27, v26                             // preshuffle: linear 16 B chunk per lane''', 1)
# StreamK K start and per-iteration advance for A: bytes of K -> *16
sub(r'^s_mul_i32 s88, s\[sgprStreamKLocalStart\], 128(\s+// StreamK tile start offset)$', r's_mul_i32 s88, s[sgprStreamKLocalStart], 2048\1 (preshuffle)', 1)
sub(r'^s_add_u32 s\[sgprSrdA\], s\[sgprSrdA\], 128\b', 's_add_u32 s[sgprSrdA], s[sgprSrdA], 2048')
sub(r'^(s_lshl_b32 s\[sgprSrdA\+2\], s88, 0\b.*)$', r'\1\ns_mov_b32 s[sgprSrdA+2], 0x10000000            // preshuffle: widen limit', 1)
# LR for A
sub(r'^(v_add_u32 v4, v4, v20\s+// A: offset\[1\])$', r'''\1
v_and_b32 v26, 63, v[vgprSerial]                   // preshuffle LR
v_lshrrev_b32 v27, 4, v26
v_lshlrev_b32 v27, 8, v27                          // lane group g * 256 (K bytes 16g..16g+15)
v_and_b32 v26, 15, v26
v_lshlrev_b32 v26, 4, v26                          // row (l%16) * 16
v_add_u32 v2, v26, v27
v_add_u32 v4, 0x400, v2                            // K bytes 64+16g.. (MFMA second VGPR half)''', 1)
open(dst, 'w').write(t)
print(dst, n)
