#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Prologue trims for the ring-patched MT64x64x256 4-wave MX StreamK kernel (asm prototype).

Usage: fastpro.py <ring.s> <out.s> <flags>   flags: any of x, m, l
  x  WGMXCC remap (CU_Count != 0 path): when WGs <= CU_Count, logical = (wg >> l) + (WGs >> l) *
     (wg & (2^l - 1)), SALU only, instead of the two f64 divisions (same result; guarded).
  m  persistent tile -> (wg0, wg1): one f32 division instead of the generic two integer divisions
     plus the WGM block's three f64 divisions. Guarded: batch == 1, alpha != 0, WGM in {0, 1}
     (wg0 = tile % nWG0, wg1 = tile / nWG0) or WGM >= nWG1 (then the WGM block reduces to
     wg0 = tile / nWG1, wg1 = tile % nWG1). Anything else -> the generic code.
  l  move the A/B and scale LR offset computation behind the ring prologue's global-read issue
     (they are only needed at the first local read). Valid only without the K % 256 tail loop.
"""
import re, sys

src, dst, flags = sys.argv[1:4]
assert re.fullmatch(r"[xmldo]+", flags), flags
DBG = "d" in flags   # debug for m: compute fast mapping into v200/v201, run the generic code, end WG on mismatch
OVR = "o" in flags   # debug for m: like d, but overwrite the generic result with the fast one
DBG = DBG or OVR
L = open(src).read().split("\n")


def idx(pred, start=0):
    for i in range(start, len(L)):
        if pred(L[i]):
            return i
    raise SystemExit(f"pattern not found after {start}")


if "x" in flags:
    i = idx(lambda l: l.startswith("label_XCCG_nonzero:"))
    L[i + 1:i + 1] = [
        "/* fastpro x: WGs <= CU_Count -> SALU remap */",
        "s_cmp_le_u32 s59, s79",
        "s_cbranch_scc0 label_FPX_Slow",
        "s_lshr_b32 s75, s[sgprWorkGroup0], s78",
        "s_lshr_b32 s76, s59, s78",
        "s_bfm_b32 s77, s78, 0",
        "s_and_b32 s77, s[sgprWorkGroup0], s77",
        "s_mul_i32 s76, s76, s77",
        "s_add_u32 s[sgprWorkGroup0], s75, s76",
        "s_branch label_skip_WGMXCC",
        "label_FPX_Slow:"]

if "m" in flags:
    i = idx(lambda l: "/* Map persistent tile index to wg0/1/2 */" in l)
    L[i + 1:i + 1] = [
        "/* fastpro m: single f32 division tile -> (wg0, wg1) */",
        "s_cmp_eq_u32 s[sgprSizesFree+2], 1",
        "s_cbranch_scc0 label_FPM_Slow",
        "s_and_b32 s56, s[sgprAlpha], 0x7fffffff",
        "s_cmp_eq_u32 s56, 0",
        "s_cbranch_scc1 label_FPM_Slow",
        "s_sext_i32_i16 s56, s[sgprWGM]",
        "s_cmp_lt_i32 s56, 0",
        "s_cbranch_scc1 label_FPM_Slow",
        "s_cmp_gt_i32 s56, 1",
        "s_cbranch_scc0 label_FPM_A",
        "s_cmp_lt_i32 s56, s[sgprNumWorkGroups1]",
        "s_cbranch_scc1 label_FPM_Slow",
        "s_mov_b32 s57, s[sgprNumWorkGroups1] // WGM >= nWG1: wg0 = tile / nWG1, wg1 = tile % nWG1",
        "s_mov_b32 s58, 1",
        "s_branch label_FPM_Div",
        "label_FPM_A:",
        "s_mov_b32 s57, s[sgprNumWorkGroups0] // WGM <= 1: wg1 = tile / nWG0, wg0 = tile % nWG0",
        "s_mov_b32 s58, 0",
        "label_FPM_Div:",
        # Tensile's VALU integer division sequence (tile / divisor), copied from the generic code
        "v_cvt_f32_u32 v1, s57",
        "v_rcp_iflag_f32 v1, v1",
        "v_mov_b32 v2, 0x4f7ffffe",
        "v_mul_f32 v1, v2, v1",
        "v_cvt_u32_f32 v1, v1",
        "v_mul_lo_u32 v2, v1, s57",
        "v_sub_u32 v2, 0, v2",
        "v_mul_hi_u32 v2, v1, v2",
        "v_add_u32 v1, v1, v2",
        "v_mul_hi_u32 v1, s12, v1",
        "v_mul_lo_u32 v2, v1, s57",
        "v_sub_u32 v2, s12, v2",
        "v_cmpx_ge_u32 exec, v2, s57",
        "v_add_u32 v1, 1, v1",
        "v_sub_u32 v2, v2, s57",
        "s_mov_b64 exec, -1",
        "v_cmpx_ge_u32 exec, v2, s57",
        "v_add_u32 v1, 1, v1",
        "v_sub_u32 v2, v2, s57",
        "s_mov_b64 exec, -1",
        "v_readfirstlane_b32 s56, v1 // q",
        "s_mul_i32 s57, s56, s57",
        "s_sub_u32 s57, s12, s57 // r",
        "s_cmp_eq_u32 s58, 1",
        "s_cselect_b32 s[sgprWorkGroup0], s56, s57",
        "s_cselect_b32 s[sgprWorkGroup1], s57, s56",
        *(["v_mov_b32 v200, s56", "v_mov_b32 v201, s57", "s_branch label_FPM_Slow"] if DBG else [
        "s_mov_b32 s[sgprWorkGroup2], 0",
        "s_branch label_WGM"]),
        "label_FPM_Slow:"]
    if DBG:
        j = idx(lambda l: l.startswith("label_WGM:"))
        L[j + 1:j + 1] = ["v_readfirstlane_b32 s56, v200", "v_readfirstlane_b32 s57, v201"] + ([
                          "s_cmp_eq_u32 s58, 1", "s_cselect_b32 s[sgprWorkGroup0], s56, s57",
                          "s_cselect_b32 s[sgprWorkGroup1], s57, s56"] if OVR else [
                          "s_cmp_eq_u32 s58, 1", "s_cselect_b32 s59, s56, s57",
                          "s_cmp_eq_u32 s59, s[sgprWorkGroup0]", "s_cbranch_scc0 label_FPD_Bad",
                          "s_cmp_eq_u32 s58, 1", "s_cselect_b32 s59, s57, s56",
                          "s_cmp_eq_u32 s59, s[sgprWorkGroup1]", "s_cbranch_scc1 label_FPD_Ok",
                          "label_FPD_Bad:", "s_endpgm", "label_FPD_Ok:"])

if "l" in flags:
    a = idx(lambda l: l.startswith("/* LR Offset Calculation for Subtile Based Tiling */"))
    b = idx(lambda l: l.startswith("// Computing GR Offset for MXSA"), a)
    blk1 = L[a:b]
    del L[a:b]
    a = idx(lambda l: l.startswith("/* LR Offset Calculation for Scale Tensors */"))
    b = idx(lambda l: l.startswith("s_sub_u32 s[sgprLoopCounterL]"), a)
    blk2 = L[a:b]
    del L[a:b]
    v106 = idx(lambda l: "MXSB LR base -> ring slot" in l)
    line106 = L.pop(v106)
    p = idx(lambda l: l.startswith("label_R_PrologueDone:"))
    L[p + 1:p + 1] = ["/* fastpro l: LR offsets after the prologue global reads */"] + blk1 + blk2 + [line106]
    assert sum("ring slot" in l for l in L) == 1

open(dst, "w").write("\n".join(L))
print(f"{dst}: fastpro {flags}")
