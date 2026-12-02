#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""COL16_4R16 (AITER shuffle_weight(W, (16, 16))) weight layout for the ring-patched 4-wave
MT64x64x256 kernel (asm prototype; apply to any ring.py output, e.g. the final chain .s).

Usage: preshuffle.py <in.s> <out.s>
Preshuffled W stores each 16-row x 128-K block as 2048 contiguous MFMA-ready bytes; 16-row group g
at g*16*K, K chunk c (128 K) at c*2048. Per K-tile (256 K) the A operand is 4 groups x 2 chunks.
Wave w loads group w: 4 DTL loads, lane-linear (v1 = lane*16, soffset w*16*K, imm j*1024) into
LDS stage + (j/2)*8192 + w*2048 + (j%2)*1024, which is the stock A LDS tile layout
(k-sub*8192 + m16*2048). A local reads become lane-linear: lane*16 (+1024) + (w%2)*4096; their
ds_read immediates (m-sub 2048, k-sub 8192) are unchanged. The A SRD K start/advance scale by 16
(256 B -> 4096 B per K-tile). B (activations), scales, LDS sizes and the ABI are unchanged.
"""
import re, sys

src, dst = sys.argv[1], sys.argv[2]
s = open(src).read()
s, n = re.subn(r'(/\* global read addresses: addresses a \*/.*?)(?=/\* global read addresses: addresses mxsa \*/)',
               lambda m: re.sub(r'(s_mul_i32 s\d+, s\[sgprStreamKLocalStart\], )256', r'\g<1>4096', m[0]), s, flags=re.S)
assert n == 1
s, n = re.subn(r'(s_add_u32 s\[sgprSrdA\], s\[sgprSrdA\], )256', r'\g<1>4096', s)
assert n >= 3, n
L = s.split("\n")
h = next(i for i, l in enumerate(L) if l.startswith("/* ===== t128 ring hack:"))
e = next(i for i, l in enumerate(L) if l.startswith("/* ===== end t128 ring hack"))
L[h + 1:h + 1] = ["/* preshuffle: A GR lane-linear, wave w loads 16-row group w */",
                  "v_and_b32 v26, 63, v[vgprSerial]", "v_lshlrev_b32 v1, 4, v26 // A GR: lane*16",
                  "v_readfirstlane_b32 s88, v[vgprSerial]", "s_lshr_b32 s88, s88, 6",
                  "s_lshl_b32 s[sgprLocalWriteBaseAddrA], s88, 11 // A LDS: w*2048",
                  "s_mul_i32 s56, s[sgprStrideA0I], s88", "s_lshl_b32 s56, s56, 4 // A soffset: w*16*K"]
e += 8
# (m0 offset, imm): the DTL immediate offsets both the global and the LDS address, so
# m0 = LDS target - imm (targets 0, 1024, 8192, 9216)
new = [(0, 0), (0, 1024), (6144, 2048), (6144, 3072)]
out, k, cnt = [], 0, 0
i = h
while i < e:
    l = L[i]
    if l.startswith("s_add_u32 m0, s62,") and L[i + 1].startswith("buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3]"):
        m0, imm = new[k % 4]
        nt = " nt" if " nt " in L[i + 1] else ""
        L[i] = f"s_add_u32 m0, s62, {m0} // preshuffle chunk {k % 4}"
        L[i + 1] = f"buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s56 offen offset:{imm}{nt} lds // preshuffle"
        k += 1
        i += 2
        continue
    i += 1
assert k % 4 == 0 and k >= 4, k
# A LR: lane-linear inside the stock 16x128 tiles
j = next(i for i, l in enumerate(L) if "v_add_u32 v4, v4, v17" in l and "A: wave partition LR offset" in l)
L[j + 1:j + 1] = ["v_and_b32 v26, 63, v[vgprSerial]", "v_lshlrev_b32 v26, 4, v26",
                  "v_add_u32 v2, v26, v17 // preshuffle A LR: lane*16 + (w%2)*4096",
                  "v_add_u32 v4, 1024, v2"]
open(dst, "w").write("\n".join(L))
print(f"{dst}: preshuffle, {k} A loads rewritten")
