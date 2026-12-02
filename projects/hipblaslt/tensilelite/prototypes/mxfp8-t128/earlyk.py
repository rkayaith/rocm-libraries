#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Split-K partial exchange right after the ring main loop (asm prototype).

Usage: earlyk.py <in.s> <out.s> [neg_drop]      (apply after ring.py, reduce.py preduce, lean.py, reducew.py)
At the end of the ring loop (before the generic post-loop code) each wave of a split tile:
  1. issues s_loads of the epilogue kernargs it needs for the lean-epilogue guard (ArgType 0 layout),
  2. stores its 32x32 FP32 slice (same slot layout as reducew: PWGI*16 KiB + wave*4 KiB + lane*16),
  3. checks the lean guard (ArgType 0, Beta 0, no bias, no scaleAlphaVec, activation none, full
     tiles); if it fails, falls back to the generic post-loop path (the early store is idempotent),
  4. s_waitcnt, lane-0 device-scope atomic on flags[w0*4 + wave]; non-last waves exit,
  5. the last wave resets the counter, issues the reload of all n=4 slices WITHOUT waiting, sets
     v102=1 and runs the generic post-loop code; at the reduction region it waits, sums
     0+p0+p1+p2+p3 (fixed split order) into acc and enters label_SK_Store (lean store).
So the post-loop setup (~0.75 us) overlaps the reload instead of preceding the partial store.
n != 4 or non-uniform splits -> generic path.
"""
import sys

src, dst = sys.argv[1], sys.argv[2]
NEG = len(sys.argv) > 3 and sys.argv[3] == "neg_drop"
L = open(src).read().split("\n")


def idx(pred, start=0):
    for i in range(start, len(L)):
        if pred(L[i]):
            return i
    raise SystemExit(f"pattern not found after {start}")


assert any("reducew: per-wave last arrival" in l for l in L), "apply reducew.py first"
h = idx(lambda l: l.startswith("/* ===== t128 ring hack:"))
L[h + 1:h + 1] = ["v_mov_b32 v102, 0 // earlyk: no early sum pending"]
e = idx(lambda l: l.startswith("/* ===== end t128 ring hack ===== */"))
assert L[e - 1] == "s_branch label_SkipToEnd"
K = ["/* ===== earlyk: split-K exchange at loop end ===== */",
     "s_cmp_eq_u32 s[sgprStreamKLocalStart], 0",
     "s_cbranch_scc0 label_EK_Split",
     "s_cmp_eq_u32 s[sgprStreamKLocalEnd], s[sgprItersPerTile]",
     "s_cbranch_scc1 label_SkipToEnd // whole tile",
     "label_EK_Split:",
     "s_load_dwordx8 s[88:95], s[sgprKernArgAddress:sgprKernArgAddress+1], 160 // scaleA, scaleB, SAV, bias",
     "s_load_dword s96, s[sgprKernArgAddress:sgprKernArgAddress+1], 208 // activation type",
     # len, split index s (s63), n (s64), w0 (s65)
     "s_sub_u32 s59, s[sgprStreamKLocalEnd], s[sgprStreamKLocalStart]",
     "s_mov_b32 s63, 0", "s_mov_b32 s60, 0",
     "label_EK_SIdx:", "s_cmp_ge_u32 s60, s[sgprStreamKLocalStart]", "s_cbranch_scc1 label_EK_SIdxDone",
     "s_add_u32 s60, s60, s59", "s_add_u32 s63, s63, 1", "s_branch label_EK_SIdx", "label_EK_SIdxDone:",
     "s_mov_b32 s64, 0", "s_mov_b32 s60, 0",
     "label_EK_N:", "s_cmp_ge_u32 s60, s[sgprItersPerTile]", "s_cbranch_scc1 label_EK_NDone",
     "s_add_u32 s60, s60, s59", "s_add_u32 s64, s64, 1", "s_branch label_EK_N", "label_EK_NDone:",
     "s_sub_u32 s65, s[sgprPersistentWorkGroupIndex], s63 // w0",
     "s_mul_i32 s60, 0x4000, s[sgprPersistentWorkGroupIndex]",
     "s_mul_hi_u32 s61, 0x4000, s[sgprPersistentWorkGroupIndex]",
     "s_add_u32 s76, s[sgprAddressWS+0], s60", "s_addc_u32 s77, s[sgprAddressWS+1], s61",
     "s_mov_b32 s78, BufferOOB", "s_mov_b32 s79, Srd127_96"]
K += [f"v_accvgpr_read_b32 v{20 + r}, acc{r}" for r in range(16)]
K += ["v_and_b32 v19, 63, v[vgprSerial]", "v_lshlrev_b32 v19, 4, v19",
      "v_lshrrev_b32 v12, 6, v[vgprSerial]", "v_lshl_add_u32 v19, v12, 12, v19", "s_nop 1"]
K += [f"buffer_store_dwordx4 v[{20 + 4 * q}:{23 + 4 * q}], v19, s[76:79], 0 offen offset:{1024 * q} sc0 sc1"
      for q in range(4)]
K += ["s_waitcnt lgkmcnt(0)",
      "s_and_b32 s60, s[sgprArgType], 0xff", "s_cmp_eq_u32 s60, 0", "s_cbranch_scc0 label_EK_Generic",
      "s_cmp_eq_u32 s64, 4", "s_cbranch_scc0 label_EK_Generic",
      "s_cmp_eq_u64 s[92:93], 0", "s_cbranch_scc0 label_EK_Generic",
      "s_cmp_eq_u64 s[94:95], 0", "s_cbranch_scc0 label_EK_Generic",
      "s_cmp_eq_u32 s96, 0", "s_cbranch_scc0 label_EK_Generic",
      "s_cmp_eq_u32 s[sgprBeta], 0", "s_cbranch_scc0 label_EK_Generic",
      "s_and_b32 s60, s[sgprSizesFree+0], 63", "s_cmp_eq_u32 s60, 0", "s_cbranch_scc0 label_EK_Generic",
      "s_and_b32 s60, s[sgprSizesFree+1], 63", "s_cmp_eq_u32 s60, 0", "s_cbranch_scc0 label_EK_Generic",
      "s_waitcnt vmcnt(0) // slice stored",
      "v_readfirstlane_b32 s60, v[vgprSerial]", "s_lshr_b32 s60, s60, 6",
      "s_lshl_b32 s74, s65, 2", "s_add_u32 s74, s74, s60", "s_lshl_b32 s74, s74, 2",
      "s_mov_b64 s[80:81], s[sgprAddressFlags:sgprAddressFlags+1]",
      "s_mov_b32 s82, BufferOOB", "s_mov_b32 s83, Srd127_96",
      "v_mov_b32 v11, 1", "s_mov_b64 exec, 1",
      "buffer_atomic_add v11, off, s[80:83], s74 offset:0 sc0 sc1",
      "s_waitcnt vmcnt(0)", "s_mov_b64 exec, -1",
      "v_readfirstlane_b32 s60, v11", "s_add_u32 s60, s60, 1", "s_cmp_eq_u32 s60, s64",
      "s_cbranch_scc1 label_EK_Last",
      "s_mov_b32 s62, s[sgprAlpha] // GW_End restores alpha",
      "s_branch label_GW_End_1",
      "label_EK_Last:",
      "v_mov_b32 v11, 0", "s_mov_b64 exec, 1",
      "buffer_store_dword v11, off, s[80:83], s74 offset:0 sc0 sc1 // reset", "s_mov_b64 exec, -1",
      "s_mul_i32 s60, 0x4000, s65", "s_mul_hi_u32 s61, 0x4000, s65",
      "s_add_u32 s76, s[sgprAddressWS+0], s60", "s_addc_u32 s77, s[sgprAddressWS+1], s61",
      "s_mov_b32 s84, 0x4000", "s_mov_b32 s85, 0x8000", "s_mov_b32 s86, 0xc000"]
soff = ["0", "s84", "s85", "s86"]
for j in range(4):
    for q in range(4):
        d = 36 + 16 * j + 4 * q
        K.append(f"buffer_load_dwordx4 v[{d}:{d + 3}], v19, s[76:79], {soff[j]} offen offset:{1024 * q} sc0 sc1")
K += ["v_mov_b32 v102, 1 // sum pending", "s_branch label_SkipToEnd",
      "label_EK_Generic:", "s_waitcnt vmcnt(0)", "s_branch label_SkipToEnd"]
L[e - 1:e] = K

r = idx(lambda l: l.startswith("// ===== reduce: last-arrival split-K reduction"))
T = ["/* earlyk: finish the overlapped reload */", "v_readfirstlane_b32 s81, v102", "s_cmp_eq_u32 s81, 1",
     "s_cbranch_scc0 label_EK_NoSum", "s_waitcnt vmcnt(0)"]
T += [f"v_mov_b32 v{20 + q}, 0" for q in range(16)]
for j in range(3 if NEG else 4):
    T += [f"v_add_f32 v{20 + q}, v{20 + q}, v{36 + 16 * j + q}" for q in range(16)]
T += [f"v_accvgpr_write_b32 acc{q}, v{20 + q}" for q in range(16)]
T += ["s_nop 1", "s_branch label_SK_Store", "label_EK_NoSum:"]
L[r:r] = T
open(dst, "w").write("\n".join(L))
print(f"{dst}: earlyk{' NEG' if NEG else ''}")
