#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Replace the StreamK owner-waits fixup of the generated MT64x64x256 4-wave MX kernel with a
FlyDSL-style last-arrival split-K reduction (asm post-processing hack).

t128 adaptation of round4/tidy/patches/patch_reduce.py (T=32, 1-wave MT32x32): the partial
slot is 16 KiB (64x64 FP32: wave*4096 + lane*16 + q*1024), every wave stores its part,
s_barrier, wave 0 does the arrival atomic and broadcasts the old value through LDS[8192]
(the stock epilogue only uses LDS 0..2047 here), so all four waves take the same branch.

Usage: patch_reduce.py <in.s> <out.s> <mode>
  reduce    every split WG writes its FP32 partial (4 KiB, lane-linear, = stock partial layout)
            to WS slot PersistentWorkGroupIndex, then one lane does a device-scope
            buffer_atomic_add (sc0 sc1) on flags[w0] (w0 = first WG of the tile). The WG that sees
            old == n-1 loads all n partials of the tile in split order (slots w0..w0+n-1,
            sc0 sc1), sums them from 0 in that fixed order, resets the counter to 0, moves the sum
            to acc0..15 and enters the regular store path (label_SK_Store). Others go to GW_End.
            Whole-tile WGs (LocalStart == 0 and LocalEnd == ItersPerTile) store directly.
            Assumes uniform splits (len = LocalEnd-LocalStart equal for all splits of a tile, and
            consecutive PersistentWorkGroupIndex per tile): s = LocalStart/len, n = ItersPerTile/len.
  neg_drop  negative control: the last arrival sums only splits 0..n-2 (drops one partial).
  neg_slot  negative control: the last arrival reads slot w0+1 instead of w0 for split 0.
  e<mode>   early variant (ereduce, eneg_drop, ...): same code inserted right after label_GSU, before the
            epilogue's scaleA/B/bias/scaleAlphaVec loads; non-last splits exit before them, the last
            arrival continues through the stock epilogue setup to label_SK_Store.

Replaced region: from the "does wg start tile?" compare after "Update Alpha" up to (excl.)
label_SK_Store. The stock deferred fixup/partials blocks stay in the file, unreferenced.
"""
import sys

import re

src, dst, mode = sys.argv[1:4]
# optional ":<store>" suffix: partial-store cache policy. default "sc0 sc1" (stock partials);
# "sc1" = agent scope write; "wb" = plain stores + buffer_wbl2 sc1 (agent-scope release of L2);
# "plain" = plain stores, no write-back (FlyDSL's partial-store policy); "nt" = nt sc0 sc1
mode, _, STORE = mode.partition(":")
STORE = STORE or "sys"
assert STORE in ("sys", "sc1", "wb", "plain", "nt"), STORE
SBITS = {"sys": " sc0 sc1", "sc1": " sc1", "wb": "", "plain": "", "nt": " sc0 sc1 nt"}[STORE]
EARLY = mode.startswith("e")
if EARLY:
    mode = mode[1:]
PAR = mode.startswith("p")   # p<mode>: n == 4 fast path reloads all four partials at once
if PAR:
    mode = mode[1:]
assert mode in ("reduce", "neg_drop", "neg_slot"), mode
lines = open(src).read().split("\n")

ua = [i for i, l in enumerate(lines) if "// Update Alpha" in l]
assert len(ua) == 1, ua
start = next(i for i in range(ua[0], len(lines)) if "does wg start tile?" in lines[i])
end = next(i for i in range(start, len(lines)) if lines[i].startswith("label_SK_Store:"))
assert any(l.startswith("label_GW_End_1:") for l in lines)
old = "\n".join(lines[start:end])
assert "label_SK_Fixup:" in old and "s_cbranch_scc1 label_SK_Fixup" in old, "unexpected region"

R = []
a = R.append
a("// ===== reduce: last-arrival split-K reduction (patch_reduce.py mode=%s) =====" % mode)
a("s_cmp_eq_u32 s[sgprStreamKLocalStart], 0          // whole tile?")
a("s_cbranch_scc0 label_RD_Split")
a("s_cmp_eq_u32 s[sgprStreamKLocalEnd], s[sgprItersPerTile]")
a("s_cbranch_scc1 %s                      // whole tile: regular store" % ("label_RD_Done" if EARLY else "label_SK_Store"))
a("label_RD_Split:")
a("s_sub_u32 s73, s[sgprStreamKLocalEnd], s[sgprStreamKLocalStart] // len (iters per split)")
a("s_mov_b32 s63, 0                                   // s = split index")
a("s_mov_b32 s76, 0")
a("label_RD_SIdx:")
a("s_cmp_ge_u32 s76, s[sgprStreamKLocalStart]")
a("s_cbranch_scc1 label_RD_SIdxDone")
a("s_add_u32 s76, s76, s73")
a("s_add_u32 s63, s63, 1")
a("s_branch label_RD_SIdx")
a("label_RD_SIdxDone:")
a("s_mov_b32 s77, 0                                   // n = number of splits")
a("s_mov_b32 s76, 0")
a("label_RD_N:")
a("s_cmp_ge_u32 s76, s[sgprItersPerTile]")
a("s_cbranch_scc1 label_RD_NDone")
a("s_add_u32 s76, s76, s73")
a("s_add_u32 s77, s77, 1")
a("s_branch label_RD_N")
a("label_RD_NDone:")
a("s_sub_u32 s78, s[sgprPersistentWorkGroupIndex], s63 // w0 = first WG (slot) of this tile")
a("// own partial -> WS slot w")
a("s_mul_i32 s79, 0x4000, s[sgprPersistentWorkGroupIndex]")
a("s_mul_hi_u32 s80, 0x4000, s[sgprPersistentWorkGroupIndex]")
a("s_add_u32 s[sgprSrdWS+0], s[sgprAddressWS+0], s79")
a("s_addc_u32 s[sgprSrdWS+1], s[sgprAddressWS+1], s80")
a("s_mov_b32 s[sgprSrdWS+2], BufferOOB")
a("s_mov_b32 s[sgprSrdWS+3], Srd127_96")
for r in range(16):
    a("v_accvgpr_read_b32 v%d, acc%d" % (20 + r, r))
a("v_and_b32 v19, 63, v[vgprSerial]")
a("v_lshlrev_b32 v19, 4, v19                          // lane * 16 B")
a("v_lshrrev_b32 v12, 6, v[vgprSerial]")
a("v_lshl_add_u32 v19, v12, 12, v19                   // + wave * 4 KiB (MUBUF offset is 12-bit)")
a("s_nop 1")
for q in range(4):
    a("buffer_store_dwordx4 v[%d:%d], v19, s[sgprSrdWS:sgprSrdWS+3], 0 offen offset:%d%s"
      % (20 + 4 * q, 23 + 4 * q, 1024 * q, SBITS))
if STORE == "wb":
    a("buffer_wbl2 sc1                                    // agent-scope release: write back L2")
a("s_waitcnt vmcnt(0)                                 // release: partial stores complete")
a("s_barrier                                          // all four waves' partial stores complete")
a("// arrival counter flags[w0] (device scope, returns old value)")
a("s_lshl_b32 s74, s78, 2                             // counter offset (kept in s74)")
a("s_mov_b64 s[92:93], s[sgprAddressFlags:sgprAddressFlags+1]")
a("s_mov_b32 s94, BufferOOB")
a("s_mov_b32 s95, Srd127_96")
a("v_mov_b32 v11, 1")
a("v_readfirstlane_b32 s81, v[vgprSerial]")
a("s_cmp_eq_u32 s81, 0                                // wave 0 does the atomic")
a("s_cselect_b32 s81, 1, 0")
a("s_mov_b32 exec_hi, 0")
a("s_mov_b32 exec_lo, s81")
a("buffer_atomic_add v11, off, s[92:95], s74 offset:0 sc0 sc1")
a("s_waitcnt vmcnt(0)")
a("v_mov_b32 v12, 0x2000")
a("ds_write_b32 v12, v11 offset:0                     // broadcast old value")
a("s_waitcnt lgkmcnt(0)")
a("s_mov_b64 exec, -1")
a("s_barrier")
a("v_mov_b32 v12, 0x2000")
a("ds_read_b32 v11, v12 offset:0")
a("s_waitcnt lgkmcnt(0)")
a("v_readfirstlane_b32 s80, v11")
a("s_add_u32 s80, s80, 1")
a("s_cmp_eq_u32 s80, s77                              // last arrival?")
a("s_cbranch_scc1 label_RD_Last")
if EARLY:
    a("s_mov_b32 s62, s[sgprAlpha]                        // GW_End restores alpha from s62")
a("s_branch label_GW_End_1                            // not last: done")
a("label_RD_Last:")
slot0 = "s78" if mode != "neg_slot" else "s81"
if mode == "neg_slot":
    a("s_add_u32 s81, s78, 1                              // NEG: wrong first slot")
a("s_mul_i32 s79, 0x4000, %s" % slot0)
a("s_mul_hi_u32 s80, 0x4000, %s" % slot0)
a("s_add_u32 s[sgprSrdWS+0], s[sgprAddressWS+0], s79")
a("s_addc_u32 s[sgprSrdWS+1], s[sgprAddressWS+1], s80")
for r in range(16):
    a("v_mov_b32 v%d, 0" % (20 + r))
if PAR:
    a("s_cmp_eq_u32 s77, 4                                // n == 4: parallel reload")
    a("s_cbranch_scc0 label_RD_Loop")
    a("s_mov_b32 s79, 0x4000")
    a("s_mov_b32 s80, 0x8000")
    a("s_mov_b32 s81, 0xc000")
    soff = ["0", "s79", "s80", "s81"]
    for j in range(4):
        for q in range(4):
            d = 36 + 16 * j + 4 * q
            a("buffer_load_dwordx4 v[%d:%d], v19, s[sgprSrdWS:sgprSrdWS+3], %s offen offset:%d sc0 sc1"
              % (d, d + 3, soff[j], 1024 * q))
    a("s_waitcnt vmcnt(0)")
    for j in range(3 if mode == "neg_drop" else 4):
        for r in range(16):
            a("v_add_f32 v%d, v%d, v%d                           // fixed split order" % (20 + r, 20 + r, 36 + 16 * j + r))
    a("s_branch label_RD_SumDone")
    a("label_RD_Loop:")
if mode == "neg_drop":
    a("s_sub_u32 s77, s77, 1                              // NEG: drop the last split")
a("s_mov_b32 s81, 0                                   // j")
a("label_RD_Sum:")
for q in range(4):
    a("buffer_load_dwordx4 v[%d:%d], v19, s[sgprSrdWS:sgprSrdWS+3], 0 offen offset:%d sc0 sc1"
      % (36 + 4 * q, 39 + 4 * q, 1024 * q))
a("s_waitcnt vmcnt(0)")
for r in range(16):
    a("v_add_f32 v%d, v%d, v%d                           // fixed split order" % (20 + r, 20 + r, 36 + r))
a("s_add_u32 s[sgprSrdWS+0], s[sgprSrdWS+0], 0x4000")
a("s_addc_u32 s[sgprSrdWS+1], s[sgprSrdWS+1], 0")
a("s_add_u32 s81, s81, 1")
a("s_cmp_lt_u32 s81, s77")
a("s_cbranch_scc1 label_RD_Sum")
a("label_RD_SumDone:")
a("// reset counter for the next launch")
a("v_mov_b32 v11, 0")
a("v_readfirstlane_b32 s81, v[vgprSerial]")
a("s_cmp_eq_u32 s81, 0                                // wave 0 resets the counter")
a("s_cselect_b32 s81, 1, 0")
a("s_mov_b32 exec_hi, 0")
a("s_mov_b32 exec_lo, s81")
a("buffer_store_dword v11, off, s[92:95], s74 offset:0 sc0 sc1")
a("s_mov_b64 exec, -1")
for r in range(16):
    a("v_accvgpr_write_b32 acc%d, v%d" % (r, 20 + r))
a("s_nop 1")
a("// ===== end reduce =====")

# Labels defined in the removed region but referenced elsewhere (e.g. the deferred stock fixup
# block's return label) are kept as unreachable stubs that fall through to label_SK_Store.
rest = "\n".join(lines[:start] + lines[end:])
for l in lines[start:end]:
    if l.startswith("label_") and l.endswith(":"):
        name = l[:-1]
        if name in rest:
            a(l + "  // stub, unreachable after reduce patch")

if not EARLY:
    out = lines[:start] + R + lines[end:]
else:
    # Early variant: run the reduction at label_GSU, before the epilogue's scaleA/B, bias and
    # scaleAlphaVec loads, so non-last splits skip them. Registers remapped to ones that are free at
    # label_GSU (s76-s88 hold epilogue kernargs there; s92-s99 SRDs are only set after label_GSU).
    remap = {"s76": "s99", "s77": "s75", "s78": "s90", "s79": "s96", "s80": "s97", "s81": "s98"}
    R = [re.sub(r"\bs(76|77|78|79|80|81)\b", lambda m: remap[m.group(0)], l) for l in R]
    R = [l for l in R if "stub, unreachable" not in l]
    R.append("label_RD_Done:")
    stubs = [l for l in lines[start:end] if l.startswith("label_") and l.endswith(":")
             and l[:-1] in "\n".join(lines[:start] + lines[end:])]
    tail = ["s_branch label_SK_Store                            // reduce (early): sum already in acc"] + \
           [l + "  // stub, unreachable after reduce patch" for l in stubs]
    g = [i for i, l in enumerate(lines) if l.startswith("label_GSU:")]
    assert len(g) == 1 and g[0] < start, g
    out = lines[:g[0] + 1] + R + lines[g[0] + 1:start] + tail + lines[end:]

open(dst, "w").write("\n".join(out))
print("patched %s%s lines %d..%d (%d -> %d lines)" % ("early " if EARLY else "", mode, start + 1, end, end - start, len(R)))
