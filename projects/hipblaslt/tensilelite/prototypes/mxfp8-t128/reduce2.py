#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Last-arrival split-K reduction for the 4-wave MT64x64x256 MX StreamK kernel, early + overlapped.

Usage: reduce2.py <in.s> <out.s> <mode>      mode = o[x][:neg_drop|:neg_slot]

o   At label_GSU (before the epilogue's scaleA/B, bias and scaleAlphaVec loads) every split WG
    stores its FP32 partial (16 KiB slot PWGI, wave*4096 + lane*16 + q*1024), s_waitcnt, s_barrier,
    wave 0 does the device-scope arrival atomic on flags[w0] and broadcasts the old value via
    LDS[8192]. Non-last WGs exit (label_GW_End_1). The last arrival resets the counter, issues the
    reload of all n=4 partials (16 dwordx4 per lane, no wait) and continues through the stock
    epilogue setup (bias/scaleAlphaVec loads overlap the reload); at the old StreamK fixup region it
    waits, sums 0+p0+p1+p2+p3 (fixed split order) into acc0..15 and enters label_SK_Store.
    Whole-tile WGs pass straight through. n != 4 falls back to a serial reload loop.
x   XCD-local partial exchange: if all n splits of the tile map to one XCD under the WGMXCC=8
    remap (logical L on XCD L / (skGrid/8); requires skGrid % 8 == 0), partials are stored with
    plain stores (L2) and reloaded with sc0 (L1 bypass); straddling tiles use sc0 sc1 (stock
    policy). Relies on round-robin WG->XCD dispatch, as FlyDSL's xcd mapping does.
neg_drop  negative control: last arrival sums only 3 partials.  neg_slot: reads slot w0+1 first.
"""
import re, sys

src, dst, mode = sys.argv[1:4]
mode, _, neg = mode.partition(":")
assert re.fullmatch(r"ox?", mode) and neg in ("", "neg_drop", "neg_slot"), (mode, neg)
XL = "x" in mode
L = open(src).read().split("\n")

ua = [i for i, l in enumerate(L) if "// Update Alpha" in l]
assert len(ua) == 1
start = next(i for i in range(ua[0], len(L)) if "does wg start tile?" in L[i])
end = next(i for i in range(start, len(L)) if L[i].startswith("label_SK_Store:"))
g = [i for i, l in enumerate(L) if l.startswith("label_GSU:")]
assert len(g) == 1 and g[0] < start
assert "label_SK_Fixup:" in "\n".join(L[start:end])

E = []
a = E.append
a("// ===== reduce2 (%s%s): early last-arrival split-K =====" % (mode, ":" + neg if neg else ""))
a("v_mov_b32 v100, 0                                  // 0: whole tile (no pending sum)")
a("s_cmp_eq_u32 s[sgprStreamKLocalStart], 0")
a("s_cbranch_scc0 label_R2_Split")
a("s_cmp_eq_u32 s[sgprStreamKLocalEnd], s[sgprItersPerTile]")
a("s_cbranch_scc1 label_R2_Done                       // whole tile")
a("label_R2_Split:")
a("s_sub_u32 s99, s[sgprStreamKLocalEnd], s[sgprStreamKLocalStart] // len")
a("s_mov_b32 s63, 0                                   // split index")
a("s_mov_b32 s96, 0")
a("label_R2_SIdx:")
a("s_cmp_ge_u32 s96, s[sgprStreamKLocalStart]")
a("s_cbranch_scc1 label_R2_SIdxDone")
a("s_add_u32 s96, s96, s99")
a("s_add_u32 s63, s63, 1")
a("s_branch label_R2_SIdx")
a("label_R2_SIdxDone:")
a("s_mov_b32 s75, 0                                   // n")
a("s_mov_b32 s96, 0")
a("label_R2_N:")
a("s_cmp_ge_u32 s96, s[sgprItersPerTile]")
a("s_cbranch_scc1 label_R2_NDone")
a("s_add_u32 s96, s96, s99")
a("s_add_u32 s75, s75, 1")
a("s_branch label_R2_N")
a("label_R2_NDone:")
a("s_sub_u32 s90, s[sgprPersistentWorkGroupIndex], s63 // w0")
a("s_mov_b32 s73, 0                                   // 0: stock (system) policy")
if XL:
    a("s_and_b32 s96, s[sgprskGrid], 7")
    a("s_cmp_eq_u32 s96, 0")
    a("s_cbranch_scc0 label_R2_XDone")
    a("s_lshr_b32 s96, s[sgprskGrid], 3                 // P = WGs per XCD")
    a("v_cvt_f32_u32 v12, s96")
    a("v_rcp_f32 v12, v12")
    a("v_cvt_f32_u32 v13, s90")
    a("v_add_f32 v13, 0.5, v13")
    a("v_mul_f32 v13, v13, v12")
    a("v_cvt_u32_f32 v13, v13                          // XCD of split 0")
    a("s_add_u32 s96, s90, s75")
    a("s_sub_u32 s96, s96, 1")
    a("v_cvt_f32_u32 v14, s96")
    a("v_add_f32 v14, 0.5, v14")
    a("v_mul_f32 v14, v14, v12")
    a("v_cvt_u32_f32 v14, v14                          // XCD of split n-1")
    a("v_readfirstlane_b32 s96, v13")
    a("v_readfirstlane_b32 s97, v14")
    a("s_cmp_eq_u32 s96, s97")
    a("s_cselect_b32 s73, 1, 0                          // 1: XCD-local")
    a("label_R2_XDone:")
a("s_mul_i32 s96, 0x4000, s[sgprPersistentWorkGroupIndex]")
a("s_mul_hi_u32 s97, 0x4000, s[sgprPersistentWorkGroupIndex]")
a("s_add_u32 s[sgprSrdWS+0], s[sgprAddressWS+0], s96")
a("s_addc_u32 s[sgprSrdWS+1], s[sgprAddressWS+1], s97")
a("s_mov_b32 s[sgprSrdWS+2], BufferOOB")
a("s_mov_b32 s[sgprSrdWS+3], Srd127_96")
for r in range(16):
    a("v_accvgpr_read_b32 v%d, acc%d" % (20 + r, r))
a("v_and_b32 v19, 63, v[vgprSerial]")
a("v_lshlrev_b32 v19, 4, v19")
a("v_lshrrev_b32 v12, 6, v[vgprSerial]")
a("v_lshl_add_u32 v19, v12, 12, v19                   // wave*4096 + lane*16")
a("s_nop 1")


def stores(bits):
    return ["buffer_store_dwordx4 v[%d:%d], v19, s[sgprSrdWS:sgprSrdWS+3], 0 offen offset:%d%s"
            % (20 + 4 * q, 23 + 4 * q, 1024 * q, bits) for q in range(4)]


if XL:
    a("s_cmp_eq_u32 s73, 1")
    a("s_cbranch_scc0 label_R2_StSys")
    E.extend(stores(""))
    a("s_branch label_R2_StDone")
    a("label_R2_StSys:")
E.extend(stores(" sc0 sc1"))
if XL:
    a("label_R2_StDone:")
a("s_waitcnt vmcnt(0)                                 // partial stores complete")
a("s_barrier")
a("s_lshl_b32 s74, s90, 2                             // counter offset")
a("s_mov_b64 s[92:93], s[sgprAddressFlags:sgprAddressFlags+1]")
a("s_mov_b32 s94, BufferOOB")
a("s_mov_b32 s95, Srd127_96")
a("v_mov_b32 v11, 1")
a("v_readfirstlane_b32 s98, v[vgprSerial]")
a("s_cmp_eq_u32 s98, 0")
a("s_cselect_b32 s98, 1, 0")
a("s_mov_b32 exec_hi, 0")
a("s_mov_b32 exec_lo, s98                             // wave 0, lane 0")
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
a("v_readfirstlane_b32 s97, v11")
a("s_add_u32 s97, s97, 1")
a("s_cmp_eq_u32 s97, s75                              // last arrival?")
a("s_cbranch_scc1 label_R2_Last")
a("s_mov_b32 s62, s[sgprAlpha]                        // GW_End restores alpha from s62")
a("s_branch label_GW_End_1")
a("label_R2_Last:")
a("v_mov_b32 v11, 0")
a("s_mov_b32 exec_hi, 0")
a("s_mov_b32 exec_lo, s98")
a("buffer_store_dword v11, off, s[92:95], s74 offset:0 sc0 sc1 // reset counter")
a("s_mov_b64 exec, -1")
slot0 = "s90"
if neg == "neg_slot":
    a("s_add_u32 s91, s90, 1                              // NEG: wrong first slot")
    slot0 = "s91"
a("s_mul_i32 s96, 0x4000, %s" % slot0)
a("s_mul_hi_u32 s97, 0x4000, %s" % slot0)
a("s_add_u32 s[sgprSrdWS+0], s[sgprAddressWS+0], s96")
a("s_addc_u32 s[sgprSrdWS+1], s[sgprAddressWS+1], s97")
a("v_mov_b32 v100, 1                                  // 1: sum pending (n == 4 parallel reload)")
a("s_cmp_eq_u32 s75, 4")
a("s_cbranch_scc0 label_R2_Serial")
a("s_mov_b32 s96, 0x4000")
a("s_mov_b32 s97, 0x8000")
a("s_mov_b32 s98, 0xc000")
soff = ["0", "s96", "s97", "s98"]


def reload(bits):
    out = []
    for j in range(4):
        for q in range(4):
            d = 36 + 16 * j + 4 * q
            out.append("buffer_load_dwordx4 v[%d:%d], v19, s[sgprSrdWS:sgprSrdWS+3], %s offen offset:%d%s"
                       % (d, d + 3, soff[j], 1024 * q, bits))
    return out


if XL:
    a("s_cmp_eq_u32 s73, 1")
    a("s_cbranch_scc0 label_R2_LdSys")
    if __import__("os").environ.get("R2_INV"):
        a("buffer_inv " + __import__("os").environ["R2_INV"].replace("_", " "))
    E.extend(reload(" " + __import__("os").environ.get("R2_LDBITS", "sc0").replace("_", " ")))
    a("s_branch label_R2_Done")
    a("label_R2_LdSys:")
E.extend(reload(" sc0 sc1"))
a("s_branch label_R2_Done")
a("label_R2_Serial:                                   // n != 4: serial reload, sum now")
a("v_mov_b32 v100, 2                                  // 2: sum already in acc")
for r in range(16):
    a("v_mov_b32 v%d, 0" % (20 + r))
a("s_mov_b32 s98, 0")
a("label_R2_Sum:")
for q in range(4):
    a("buffer_load_dwordx4 v[%d:%d], v19, s[sgprSrdWS:sgprSrdWS+3], 0 offen offset:%d sc0 sc1"
      % (36 + 4 * q, 39 + 4 * q, 1024 * q))
a("s_waitcnt vmcnt(0)")
for r in range(16):
    a("v_add_f32 v%d, v%d, v%d" % (20 + r, 20 + r, 36 + r))
a("s_add_u32 s[sgprSrdWS+0], s[sgprSrdWS+0], 0x4000")
a("s_addc_u32 s[sgprSrdWS+1], s[sgprSrdWS+1], 0")
a("s_add_u32 s98, s98, 1")
a("s_cmp_lt_u32 s98, s75")
a("s_cbranch_scc1 label_R2_Sum")
for r in range(16):
    a("v_accvgpr_write_b32 acc%d, v%d" % (r, 20 + r))
a("label_R2_Done:")
a("// ===== end reduce2 early part =====")

T = ["// ===== reduce2 tail: finish the overlapped reload =====",
     "v_readfirstlane_b32 s8, v100",
     "s_cmp_eq_u32 s8, 1",
     "s_cbranch_scc0 label_SK_Store                      // whole tile, or sum already in acc",
     "s_waitcnt vmcnt(0)"]
for r in range(16):
    T.append("v_mov_b32 v%d, 0" % (20 + r))
for j in range(3 if neg == "neg_drop" else 4):
    for r in range(16):
        T.append("v_add_f32 v%d, v%d, v%d                           // fixed split order" % (20 + r, 20 + r, 36 + 16 * j + r))
for r in range(16):
    T.append("v_accvgpr_write_b32 acc%d, v%d" % (r, 20 + r))
T.append("s_nop 1")
rest = "\n".join(L[:start] + L[end:])
for l in L[start:end]:
    if l.startswith("label_") and l.endswith(":") and l[:-1] in rest:
        T.append(l + "  // stub, unreachable after reduce2 patch")

out = L[:g[0] + 1] + E + L[g[0] + 1:start] + T + L[end:]
open(dst, "w").write("\n".join(out))
print("reduce2 %s%s: early %d lines, tail %d lines" % (mode, ":" + neg if neg else "", len(E), len(T)))
