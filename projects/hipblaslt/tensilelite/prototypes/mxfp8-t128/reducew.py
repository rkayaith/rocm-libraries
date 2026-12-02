#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Per-wave last-arrival split-K reduction (asm prototype; apply after reduce.py (preduce) and lean.py).

Usage: reducew.py <in.s> <out.s> [neg_drop]
When the lean epilogue guard holds (v101 == 1, set at label_GSU by lean.py), each wave handles its
own 32x32 slice independently: store slice (wave*4096 + lane*16 + q*1024 in the WG's 16 KiB slot,
sc0 sc1), s_waitcnt, lane-0 device-scope atomic on its own counter flags[w0*4 + wave], and the
last-arriving wave for that slice reloads the n=4 slices in parallel, sums 0+p0+p1+p2+p3 (fixed
split order), and takes the lean store. No s_barrier / LDS broadcast. Otherwise (v101 == 0) the
WG-level preduce code runs unchanged.
"""
import sys

src, dst = sys.argv[1], sys.argv[2]
NEG = len(sys.argv) > 3 and sys.argv[3] == "neg_drop"
L = open(src).read().split("\n")
w0 = [i for i, l in enumerate(L) if "// w0 = first WG (slot) of this tile" in l]
assert len(w0) == 1, w0
assert any("v_readfirstlane_b32 s8, v101" in l for l in L), "apply lean.py first"
R = ["/* reducew: per-wave last arrival (lean guard) */",
     "v_readfirstlane_b32 s81, v101", "s_cmp_eq_u32 s81, 1", "s_cbranch_scc0 label_RW_Skip",
     "s_mul_i32 s79, 0x4000, s[sgprPersistentWorkGroupIndex]",
     "s_mul_hi_u32 s80, 0x4000, s[sgprPersistentWorkGroupIndex]",
     "s_add_u32 s[sgprSrdWS+0], s[sgprAddressWS+0], s79",
     "s_addc_u32 s[sgprSrdWS+1], s[sgprAddressWS+1], s80",
     "s_mov_b32 s[sgprSrdWS+2], BufferOOB", "s_mov_b32 s[sgprSrdWS+3], Srd127_96"]
R += [f"v_accvgpr_read_b32 v{20 + r}, acc{r}" for r in range(16)]
R += ["v_and_b32 v19, 63, v[vgprSerial]", "v_lshlrev_b32 v19, 4, v19",
      "v_lshrrev_b32 v12, 6, v[vgprSerial]", "v_lshl_add_u32 v19, v12, 12, v19 // wave*4096 + lane*16",
      "s_nop 1"]
R += [f"buffer_store_dwordx4 v[{20 + 4 * q}:{23 + 4 * q}], v19, s[sgprSrdWS:sgprSrdWS+3], 0 offen offset:{1024 * q} sc0 sc1"
      for q in range(4)]
R += ["s_waitcnt vmcnt(0) // this wave's slice stored",
      "v_readfirstlane_b32 s81, v[vgprSerial]", "s_lshr_b32 s81, s81, 6 // wave",
      "s_lshl_b32 s74, s78, 2", "s_add_u32 s74, s74, s81", "s_lshl_b32 s74, s74, 2 // flags[(w0*4 + wave)]",
      "s_mov_b64 s[92:93], s[sgprAddressFlags:sgprAddressFlags+1]",
      "s_mov_b32 s94, BufferOOB", "s_mov_b32 s95, Srd127_96",
      "v_mov_b32 v11, 1", "s_mov_b64 exec, 1",
      "buffer_atomic_add v11, off, s[92:95], s74 offset:0 sc0 sc1",
      "s_waitcnt vmcnt(0)", "s_mov_b64 exec, -1",
      "v_readfirstlane_b32 s80, v11", "s_add_u32 s80, s80, 1",
      "s_cmp_eq_u32 s80, s77 // last arrival for this slice?",
      "s_cbranch_scc1 label_RW_Last", "s_branch label_GW_End_1",
      "label_RW_Last:",
      "v_mov_b32 v11, 0", "s_mov_b64 exec, 1",
      "buffer_store_dword v11, off, s[92:95], s74 offset:0 sc0 sc1 // reset", "s_mov_b64 exec, -1",
      "s_mul_i32 s79, 0x4000, s78", "s_mul_hi_u32 s80, 0x4000, s78",
      "s_add_u32 s[sgprSrdWS+0], s[sgprAddressWS+0], s79",
      "s_addc_u32 s[sgprSrdWS+1], s[sgprAddressWS+1], s80"]
R += [f"v_mov_b32 v{20 + r}, 0" for r in range(16)]
R += ["s_cmp_eq_u32 s77, 4", "s_cbranch_scc0 label_RW_Serial",
      "s_mov_b32 s79, 0x4000", "s_mov_b32 s80, 0x8000", "s_mov_b32 s81, 0xc000"]
soff = ["0", "s79", "s80", "s81"]
for j in range(4):
    for q in range(4):
        d = 36 + 16 * j + 4 * q
        R.append(f"buffer_load_dwordx4 v[{d}:{d + 3}], v19, s[sgprSrdWS:sgprSrdWS+3], {soff[j]} offen offset:{1024 * q} sc0 sc1")
R.append("s_waitcnt vmcnt(0)")
for j in range(3 if NEG else 4):
    R += [f"v_add_f32 v{20 + r}, v{20 + r}, v{36 + 16 * j + r}" for r in range(16)]
R.append("s_branch label_RW_Sum")
R += ["label_RW_Serial:", "s_mov_b32 s81, 0", "label_RW_Loop:"]
R += [f"buffer_load_dwordx4 v[{36 + 4 * q}:{39 + 4 * q}], v19, s[sgprSrdWS:sgprSrdWS+3], 0 offen offset:{1024 * q} sc0 sc1"
      for q in range(4)]
R.append("s_waitcnt vmcnt(0)")
R += [f"v_add_f32 v{20 + r}, v{20 + r}, v{36 + r}" for r in range(16)]
R += ["s_add_u32 s[sgprSrdWS+0], s[sgprSrdWS+0], 0x4000", "s_addc_u32 s[sgprSrdWS+1], s[sgprSrdWS+1], 0",
      "s_add_u32 s81, s81, 1", "s_cmp_lt_u32 s81, s77", "s_cbranch_scc1 label_RW_Loop",
      "label_RW_Sum:"]
R += [f"v_accvgpr_write_b32 acc{r}, v{20 + r}" for r in range(16)]
R += ["s_nop 1", "s_branch label_SK_Store", "label_RW_Skip:"]
L[w0[0] + 1:w0[0] + 1] = R
open(dst, "w").write("\n".join(L))
print(f"{dst}: reducew{' NEG' if NEG else ''}")
