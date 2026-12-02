#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Lean epilogue for the MT64x64x256 4-wave MX StreamK kernel (asm prototype; apply after reduce.py).

Usage: lean.py <in.s> <out.s> [neg]
Guarded fast path (decided at label_GSU, flag in v101): Beta == 0, no bias, no scaleAlphaVec,
activation none, SizeI % 64 == 0 and SizeJ % 64 == 0 (only full tiles).
  - skips the bias / scaleAlphaVec global loads and their LDS staging (no wait on them before the
    split-K partial store);
  - label_SK_Store: D = bf16_rne(alpha * acc + 0.0) written straight from the MFMA layout: each lane
    holds 4 consecutive descriptor-m (H2) values of one n (T) row per 16x16 block, i.e. 8 contiguous
    bytes -> 4 x buffer_store_dwordx2 (nt) per lane, no ds_bpermute / permlane / LDS barrier.
    Same arithmetic as the stock path (x*alpha, *1.0 omitted as exact, +0.0 bias kept for -0).
neg: negative control, stores block (1,0) at block (0,0)'s address and vice versa.
"""
import sys

src, dst = sys.argv[1], sys.argv[2]
NEG = len(sys.argv) > 3 and sys.argv[3] == "neg"
L = open(src).read().split("\n")


def idx(pred, start=0):
    for i in range(start, len(L)):
        if pred(L[i]):
            return i
    raise SystemExit(f"pattern not found after {start}")


g = idx(lambda l: l.startswith("label_GSU:"))
L[g + 1:g + 1] = [
    "/* lean: guards -> v101 (1 = lean epilogue) */",
    "v_mov_b32 v101, 0",
    "s_cmp_eq_u64 s[82:83], 0 // AddressBias == 0",
    "s_cbranch_scc0 label_LE_No",
    "s_cmp_eq_u64 s[80:81], 0 // AddressScaleAlphaVec == 0",
    "s_cbranch_scc0 label_LE_No",
    "s_cmp_eq_u32 s[sgprBeta], 0",
    "s_cbranch_scc0 label_LE_No",
    "s_cmp_eq_u32 s88, 0 // ActivationType none",
    "s_cbranch_scc0 label_LE_No",
    "s_and_b32 s62, s[sgprSizeI], 63",
    "s_cmp_eq_u32 s62, 0",
    "s_cbranch_scc0 label_LE_No",
    "s_and_b32 s62, s[sgprSizeJ], 63",
    "s_cmp_eq_u32 s62, 0",
    "s_cbranch_scc0 label_LE_No",
    "v_mov_b32 v101, 1",
    "label_LE_No:"]
b = idx(lambda l: l.startswith("label_Load_Biasf32_0:"))
L[b:b] = ["v_readfirstlane_b32 s62, v101", "s_cmp_eq_u32 s62, 1",
          "s_cbranch_scc1 label_Load_Bias_End // lean: no bias/scaleAlphaVec staging"]
st = idx(lambda l: l.startswith("label_SK_Store:"))
blk = [(0, 0), (4, 32), (8, "tn"), (12, "tn32")]
if NEG:
    blk = [(4, 0), (0, 32), (8, "tn"), (12, "tn32")]
S = ["/* lean store */", "v_readfirstlane_b32 s8, v101", "s_cmp_eq_u32 s8, 1",
     "s_cbranch_scc0 label_LE_Stock",
     "v_add_lshl_u32 v12, v5, v1, 1 // byte offset of this lane's (m, n) in block (0,0)",
     "s_lshl_b32 s8, s[sgprStrideD1J], 5 // 16 n-rows in bytes"]
for r in range(16):
    S.append(f"v_accvgpr_read_b32 v{20 + r}, acc{r}")
for r in range(0, 16, 2):
    S.append(f"v_pk_mul_f32 v[{20 + r}:{21 + r}], s[sgprAlpha:sgprAlpha+1], v[{20 + r}:{21 + r}] op_sel_hi:[0,1,1]")
for r in range(0, 16, 2):
    S.append(f"v_pk_add_f32 v[{20 + r}:{21 + r}], 0, v[{20 + r}:{21 + r}] // + bias (0.0)")
for k in range(8):
    S.append(f"v_cvt_pk_bf16_f32 v{40 + k}, v{20 + 2 * k}, v{21 + 2 * k}")
for a, off in blk:
    d = 40 + a // 2
    if off == 0:
        S.append(f"buffer_store_dwordx2 v[{d}:{d + 1}], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt")
    elif off == 32:
        S.append(f"buffer_store_dwordx2 v[{d}:{d + 1}], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:32 nt")
    elif off == "tn":
        S.append(f"buffer_store_dwordx2 v[{d}:{d + 1}], v12, s[sgprSrdD:sgprSrdD+3], s8 offen offset:0 nt")
    else:
        S.append(f"buffer_store_dwordx2 v[{d}:{d + 1}], v12, s[sgprSrdD:sgprSrdD+3], s8 offen offset:32 nt")
S += ["s_branch label_GW_End_1", "label_LE_Stock:"]
L[st + 1:st + 1] = S
open(dst, "w").write("\n".join(L))
print(f"{dst}: lean{' NEG' if NEG else ''}")
