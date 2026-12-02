#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Compact row-major 32x32 weight scales Sw[H2/32, H1/32] for the ring-patched 4-wave MT64x64x256
kernel (asm prototype; apply to a ring.py output without the 's' scale panel).

Usage: compact.py <in.s> <out.s>
MXSA (weight = descriptor A) group span becomes ceil(K/32) bytes (160), K start/advance 8 B per
K-tile, SRD limit +16. Wave 0 lane g loads group g's 16 bytes (8 used: the tile's 8 K-blocks) into
the stage's MXSA slot. Every lane of a wave needs one byte per K sub-tile (all 32 rows of the
wave's M half share it): ds_read_u8 at slot + (w%2)*16 + lane/16 (+4 for the second 128-K half)
into v113/v114; the MFMAs take byte 0 of v113 (k-sub 0) / v114 (k-sub 1). MXSB is unchanged.
"""
import re, sys

src, dst = sys.argv[1], sys.argv[2]
s = open(src).read()
assert "panel MXSA" not in s, "scale panel (ring 's') is not supported"


def sub(pat, rep, n=1, flags=0):
    global s
    s, k = re.subn(pat, rep, s, flags=flags)
    assert k == n if n else k >= 1, (pat, k)


sub(r"(s_lshl_b32 s\[sgprStridesMXSA\], s\[sgprStridesMXSA\], )8", r"\g<1>3")
sub(r"(s_add_u32 s\[sgprSrdMXSA\+2\], s\d+, )256", r"\g<1>16")
s, k = re.subn(r'(/\* global read addresses: addresses mxsa \*/.*?)(?=/\* global read addresses: addresses b \*/)',
               lambda m: re.sub(r'(s_mul_i32 s\d+, s\[sgprStreamKLocalStart\], )256', r'\g<1>8', m[0]), s, flags=re.S)
assert k == 1
sub(r"(s_add_u32 s\[sgprSrdMXSA\], s\[sgprSrdMXSA\], )256", r"\g<1>8", n=0)
L = s.split("\n")
h = next(i for i, l in enumerate(L) if l.startswith("/* ===== t128 ring hack:"))
e = next(i for i, l in enumerate(L) if l.startswith("/* ===== end t128 ring hack"))
setup = ["/* compact scales */", "v_and_b32 v26, 63, v[vgprSerial]",
         "v_mul_lo_u32 v11, s[sgprStrideMXSA0I], v26 // MXSA GR: lane = group",
         "v_lshrrev_b32 v115, 4, v26 // lane/16 = K block within 128", "v_lshrrev_b32 v26, 6, v[vgprSerial]",
         "v_and_b32 v26, 1, v26", "v_lshl_add_u32 v115, v26, 4, v115 // + (w%2)*16",
         "v_add_u32 v115, 32768, v115 // MXSA slot"]
R = L[h:e]
R[1:1] = setup
n_lr = n_rd = n_mf = 0
for i, l in enumerate(R):
    if l == "v_add_u32 v104, s61, v12":
        R[i] = "v_add_u32 v104, s61, v115 // compact MXSA LR"
        n_lr += 1
    elif l.startswith("ds_read_b32 v17, v104 offset:0"):
        R[i] = "ds_read_u8 v113, v104 offset:0 // compact K sub 0\nds_read_u8 v114, v104 offset:4 // compact K sub 1"
        n_rd += 1
    elif l.startswith("v_mfma_scale"):
        m = re.search(r"v17, v19 op_sel:\[(\d),(\d)\] op_sel_hi:\[(\d),(\d)\]", l)
        assert m, l
        reg = "v114" if m[3] == "1" else "v113"
        R[i] = l[:m.start()] + f"{reg}, v19 op_sel:[0,{m[2]}] op_sel_hi:[0,{m[4]}]" + l[m.end():]
        n_mf += 1
assert n_lr == n_rd and n_lr >= 1 and n_mf == 8 * n_lr, (n_lr, n_rd, n_mf)
L[h:e] = R
open(dst, "w").write("\n".join(L))
print(f"{dst}: compact scales, {n_lr} tile bodies")
