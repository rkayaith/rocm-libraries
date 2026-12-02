# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""close128: FlyDSL-style early-issue prologue for the row-11 (preshuffled) T128 kernel (asm prototype).

Usage: c128_fastpro.py <in.s> <out.s> [strict|neg]
At the kernarg-preload entry, guarded by the preloaded sizes/arg type/WGM (M=1152 N=128 K=5120 B=1,
ArgType 0, one GEMM, 144 WGs, 144 % WGMXCC == 0), every wave computes its tile/split with compile-time
constants (wg' = wg>>log + (144>>log)*(wg&mask), the XCC remap; tile = wg'/4; K start = (wg'%4)*5 K-tiles; wg0 = tile/2,
wg1 = tile%2), builds the A/B/MXSA/MXSB SRDs and GR offsets, and issues the ring prologue's first
two K tiles (A tile 0 before the kernarg wait; B/scales need the B/MXSB/MXSA-hi kernargs). It records
v239 = 1 and v238 = wg0 | wg1<<8 | kstart<<16, then runs the unchanged generic prologue, which
overlaps the loads in flight. At the ring prologue the generic values are compared with v238 and the
strides/loop count with the constants; on a match the two prologue tiles are skipped (SRDs advanced,
write stage = 2); on a mismatch the wave drains vmcnt and issues them normally.
strict: s_trap instead of the fallback (and when the fast path was not taken) - validation build.
neg:    B tiles loaded from the other N tile (wg1 ^ 1) while v238 stays correct; must FAIL.
"""
import sys

src, dst = sys.argv[1], sys.argv[2]
mode = sys.argv[3] if len(sys.argv) > 3 else ""
FL = set(mode.split("+"))
FULL = "full" in FL
SD = "sd" in FL
NEG = "neg" in FL
L = open(src).read().split("\n")


def idx(pred, start=0):
    for i in range(start, len(L)):
        if pred(L[i]):
            return i
    raise SystemExit(f"pattern not found after {start}")


assert any("preshuffle: A GR lane-linear" in l for l in L), "expects the preshuffled ring kernel"
K, STAGE = 5120, 33792
import re as _re
_hdr = next(l for l in L if l.startswith("/* ===== t128 ring hack:"))
_m = _re.search(r"hack: (\d)p(\d)", _hdr)
NST, PLA = (int(_m.group(1)), int(_m.group(2))) if _m else (3, 2)
assert _m and "s" not in _hdr.split(":")[1].split()[0][3:], _hdr  # lookahead ring without scale panel


def tile_loads(t):
    """10 loads of prologue tile t (stage t), same order/addressing as the ring prologue."""
    st = t * STAGE
    a = [f"s_add_u32 m0, s62, {st + m}\nbuffer_load_dwordx4 v1, s[88:91], s61 offen offset:{o} nt lds // c128fp A t{t}"
         for m, o in ((0, 0), (0, 1024), (6144, 2048), (6144, 3072))]
    b = [f"s_add_u32 m0, s63, {st + m}\nbuffer_load_dwordx4 v6, s[92:95], {so} offen offset:{o} lds // c128fp B t{t}"
         for m, so, o in ((0, "0", 0), (8064, "0", 128), (2048, "s57", 0), (10112, "s57", 128))]
    s = ["s_mov_b64 exec, s[64:65]",
         f"s_mov_b32 m0, {st + 32768}\nbuffer_load_dwordx4 v11, s[80:83], 0 offen offset:0 lds // c128fp MXSA t{t}",
         f"s_mov_b32 m0, {st + 33280}\nbuffer_load_dwordx4 v14, s[84:87], 0 offen offset:0 lds // c128fp MXSB t{t}",
         "s_mov_b64 exec, -1"]
    return a, b, s


def adv():
    return ["s_add_u32 s88, s88, 4096", "s_addc_u32 s89, s89, 0",
            "s_add_u32 s92, s92, 256", "s_addc_u32 s93, s93, 0",
            "s_add_u32 s80, s80, 256", "s_addc_u32 s81, s81, 0",
            "s_add_u32 s84, s84, 256", "s_addc_u32 s85, s85, 0"]


XCD = "xcd" in FL  # FlyDSL split placement: launch 160 WGs, wg' = (wg%8)*20 + wg/8 -> a tile's 4 splits share wg%8 (one XCD)


def WGP(dst, tmp):
    if XCD:
        return ["s_and_b32 s96, s13, 7", "s_mul_i32 s96, s96, 20", f"s_lshr_b32 {dst}, s13, 3",
                f"s_add_u32 {dst}, {dst}, s96 // wg' = (wg%8)*20 + wg/8 (XCD-local splits)"]
    return [f"s_lshr_b32 {tmp}, 144, s98", f"s_and_b32 s96, s13, s99", f"s_mul_i32 s96, s96, {tmp}",
            f"s_lshr_b32 {dst}, s13, s98", f"s_add_u32 {dst}, {dst}, s96 // wg' = wg>>log + (144>>log)*(wg&mask)"]


# full: the fast path also produces every value the generic prologue leaves for the ring/loop/epilogue
# and jumps to the ring hack (the generic prologue is skipped). Kernarg-dependent assumptions are checked
# once the kernargs land; on a mismatch the wave drains, restores the preloads and runs the generic path.
FULL_TAIL = [
    "/* c128 full: generic prologue outputs */",
    *[f"v_writelane_b32 v221, s{i}, {i}" for i in range(13)],
    "s_mov_b64 s[16:17], s[6:7]", "s_mov_b64 s[18:19], s[8:9]", "s_mov_b64 s[20:21], s[10:11]", "s_mov_b32 s22, s12",
    "s_add_u32 s0, s0, 0x10", "s_addc_u32 s1, s1, 0",
    "s_load_dword s23, s[0:1], 28", "s_load_dwordx16 s[24:39], s[0:1], 32", "s_load_dwordx16 s[40:55], s[0:1], 96",
    "s_and_b32 s6, s3, 0xffff0000", "s_lshr_b32 s6, s6, 16 // StaggerU",
    "s_mov_b32 s7, s4 // WGM", "s_mov_b32 s59, s5 // num WGs (kept for the generic remap code)",
    "s_mov_b32 s2, s59" if False else "s_nop 0",
    "s_mov_b32 s5, 0 // ArgType",
    "s_mov_b32 s10, 18", "s_mov_b32 s11, 2",
    # wg0 was in s59: recompute wgp/tile pieces into their generic registers
    "s_lshr_b32 s98, s7, 16", "s_ff1_i32_b32 s98, s98", "s_max_i32 s98, s98, 0", "s_bfm_b32 s99, s98, 0",
    *WGP("s72", "s56"),
    "s_mul_i32 s70, s72, 5", "s_add_u32 s70, s70, 5 // PersistentIterationEnd",
    "s_lshr_b32 s71, s72, 2", "s_add_u32 s71, s71, 1", "s_mul_i32 s71, s71, 20 // PersistentIteration = next tile start",
    "s_and_b32 s69, s72, 3", "s_mul_i32 s69, s69, 5 // StreamKLocalStart", "s_add_u32 s68, s69, 5 // StreamKLocalEnd",
    "s_lshr_b32 s2, s72, 3 // wg0 = tile/2", "s_bfe_u32 s3, s72, 0x10002 // wg1", "s_mov_b32 s4, 0",
    "s_mov_b32 s8, 5", "s_mov_b32 s9, 5",
    # SRDs at their pre-prologue base (the ring check advances them past the two issued tiles)
    f"s_sub_u32 s12, s88, {4096 * (PLA - 1)}", "s_subb_u32 s13, s89, 0", f"s_mov_b32 s14, {63 * K + 256}", "s_mov_b32 s15, 0x20000",
    f"s_sub_u32 s76, s92, {256 * (PLA - 1)}", "s_subb_u32 s77, s93, 0", "s_mov_b32 s78, s94", "s_mov_b32 s79, s95",
    f"s_sub_u32 s80, s80, {256 * (PLA - 1)}", "s_subb_u32 s81, s81, 0", f"s_sub_u32 s84, s84, {256 * (PLA - 1)}", "s_subb_u32 s85, s85, 0",
    "s_mov_b32 s56, s61 // A soffset",
    # local-write bases / swaps exactly as the generic prologue
    "v_readfirstlane_b32 s96, v0", "s_lshr_b32 s96, s96, 6",
    "s_and_b32 s67, s96, 1", "s_lshl_b32 s67, s67, 10", "s_lshr_b32 s99, s96, 1", "s_lshl_b32 s99, s99, 12",
    "s_add_u32 s67, s67, s99", "s_add_u32 s66, s67, 0x4000",
    "s_add_u32 s63, s67, 0xa000", "s_xor_b32 s63, s67, s63", "s_add_u32 s62, s66, 0xa000", "s_xor_b32 s62, s66, s62",
    "s_lshl_b32 s65, s96, 10", "s_add_u32 s64, s65, 0x9000", "s_add_u32 s65, s65, 0x8000",
    "s_add_u32 s61, s65, 0xa000", "s_xor_b32 s61, s65, s61", "s_add_u32 s60, s64, 0xa000", "s_xor_b32 s60, s64, s60",
    "s_mov_b32 m0, 0x14000",
    "s_waitcnt lgkmcnt(0)",
    # kernarg-dependent assumptions
    "v_cmp_eq_f32 vcc, s44, 0 // alpha == 0 -> generic", "s_cbranch_vccnz label_C128_FullBad",
    f"s_cmp_eq_u32 s28, {K}", "s_cbranch_scc0 label_C128_FullBad", f"s_cmp_eq_u32 s32, {K}", "s_cbranch_scc0 label_C128_FullBad",
    "s_cmp_eq_u32 s38, 20", "s_cbranch_scc0 label_C128_FullBad", "s_cmp_eq_u32 s41, 5", "s_cbranch_scc0 label_C128_FullBad",
    "s_cmp_eq_u32 s42, 144", "s_cbranch_scc0 label_C128_FullBad", "s_cmp_eq_u32 s43, 36", "s_cbranch_scc0 label_C128_FullBad",
    "s_cmp_eq_u64 s[36:37], 0 // flags present", "s_cbranch_scc1 label_C128_FullBad",
    f"s_mov_b32 s30, {K} // MX scale group spans", f"s_mov_b32 s34, {K}",
    "s_branch label_C128_Ring",
    "label_C128_FullBad:",
    "s_waitcnt vmcnt(0) lgkmcnt(0)", "v_mov_b32 v239, 0",
    *[f"v_readlane_b32 s{i}, v221, {i}" for i in range(13)],
    "s_branch label_C128_FPEnd",
]


a0, b0, s0 = tile_loads(0)
REST = []  # tiles 1..P-1 (A, B, scales each), SRDs advanced between tiles
for _t in range(1, PLA):
    _a, _b, _s = tile_loads(_t)
    REST += [*adv(), *_a, *_b, *_s]
FP = ["/* ===== c128 fast prologue ===== */",
      "s_load_dword s97, s[0:1], 0x2c // MXSA hi",
      "s_load_dwordx4 s[92:95], s[0:1], 0x30 // B, MXSB",
      "v_mov_b32 v239, 0", "v_mov_b32 v226, s13",
      "s_cmp_eq_u32 s2, 1 // ArgType 0, one GEMM", "s_cbranch_scc0 label_C128_FPEnd",
      "s_cmp_eq_u32 s6, 1152", "s_cbranch_scc0 label_C128_FPEnd",
      "s_cmp_eq_u32 s7, 128", "s_cbranch_scc0 label_C128_FPEnd",
      "s_cmp_eq_u32 s8, 1 // batch", "s_cbranch_scc0 label_C128_FPEnd",
      "s_cmp_eq_u32 s9, 5120 // K", "s_cbranch_scc0 label_C128_FPEnd",
      "s_cmp_eq_u32 s5, 144 // num WGs", "s_cbranch_scc0 label_C128_FPEnd",
      "s_lshr_b32 s98, s4, 16", "s_ff1_i32_b32 s98, s98 // log2(WGMXCC) (-1 if 0)", "s_max_i32 s98, s98, 0",
      "s_lshr_b32 s56, 144, s98", "s_lshl_b32 s57, s56, s98", "s_cmp_eq_u32 s57, 144 // 144 % WGMXCC == 0",
      "s_cbranch_scc0 label_C128_FPEnd", "s_bfm_b32 s99, s98, 0 // mask",
      "s_lshr_b32 s56, s4, 22 // CU count: 0 or >= 144", "s_cmp_eq_u32 s56, 0", "s_cbranch_scc1 label_C128_CuOk",
      "s_cmp_ge_u32 s56, 144", "s_cbranch_scc0 label_C128_FPEnd",
      "label_C128_CuOk:",
      "s_sext_i32_i16 s56, s4 // WGM >= numWG1 (2)", "s_cmp_ge_i32 s56, 2", "s_cbranch_scc0 label_C128_FPEnd",
      # tile map
      *WGP("s56", "s57"),
      *(["s_cmp_ge_u32 s56, 144", "s_cbranch_scc1 label_C128_Exit // padding WG (no tile)"] if XCD else []),
      "s_lshr_b32 s57, s56, 2 // tile", "s_and_b32 s58, s56, 3", "s_mul_i32 s58, s58, 5 // K-tile start",
      "s_lshr_b32 s59, s57, 1 // wg0", "s_and_b32 s57, s57, 1 // wg1",
      # A SRD (preshuffled): A + wg0*64*K + kstart*4096
      f"s_mul_i32 s88, s59, {64 * K}", "s_lshl_b32 s89, s58, 12", "s_add_u32 s88, s88, s89",
      "s_add_u32 s88, s10, s88", "s_addc_u32 s89, s11, 0",
      f"s_mov_b32 s90, {63 * K + 256}", "s_mov_b32 s91, 0x20000",
      "v_readfirstlane_b32 s60, v0", "s_lshr_b32 s60, s60, 6 // wave",
      f"s_mul_i32 s61, s60, {16 * K} // A soffset w*16*K", "s_lshl_b32 s62, s60, 11 // A LDS w*2048",
      "s_cmp_eq_u32 s60, 0", "s_cselect_b32 s64, -1, 0", "s_mov_b32 s65, 0",
      "v_and_b32 v26, 63, v0", "v_lshlrev_b32 v1, 4, v26 // A GR lane*16",
      *(["s_nop 7", "s_nop 7"] if "nop" in FL else []),
      *([] if FL & {"x0", "late"} else a0),
      # B LDS base (stock): (w&1)*1024 + (w>>1)*4096 + 16384
      "s_and_b32 s63, s60, 1", "s_lshl_b32 s63, s63, 10", "s_lshr_b32 s56, s60, 1", "s_lshl_b32 s56, s56, 12",
      "s_add_u32 s63, s63, s56", "s_add_u32 s63, s63, 0x4000",
      # B GR offset v6 (stock swizzle, StrideB = K)
      "v_lshrrev_b32 v22, 6, v0", "v_and_b32 v23, 63, v0", "v_and_b32 v17, 7, v0", "v_lshrrev_b32 v19, 3, v23",
      "v_lshrrev_b32 v24, 4, v23", "v_and_b32 v25, 1, v24", "v_lshlrev_b32 v25, 2, v25", "v_xor_b32 v17, v17, v25",
      "v_and_b32 v25, 1, v22", "v_lshlrev_b32 v25, 1, v25",
      "v_and_b32 v26, 4, v17", "v_and_b32 v17, 3, v17", "v_add_u32 v17, v17, v25", "v_and_b32 v17, 3, v17",
      "v_add_u32 v17, v17, v26",
      "v_and_b32 v24, 1, v22", "v_lshrrev_b32 v25, 1, v22", "v_lshlrev_b32 v24, 3, v24", "v_lshlrev_b32 v25, 5, v25",
      "v_add_u32 v21, v24, v25", "v_add_u32 v21, v19, v21", "v_lshlrev_b32 v25, 4, v17",
      f"v_mul_u32_u24 v24, {K}, v21", "v_add_u32 v6, v25, v24",
      f"s_mov_b32 s57, {16 * K} // B soffset",
      # scale GR offsets: (lane&15)*16 + (tid>>4)*5120
      "v_lshrrev_b32 v17, 4, v0", "v_and_b32 v11, 15, v0", f"v_mul_u32_u24 v17, {K}, v17", "v_lshlrev_b32 v11, 4, v11",
      "v_add_u32 v11, v11, v17", "v_mov_b32 v14, v11",
      # wait for B/MXSB/MXSA-hi kernargs; wg1 and kstart are in s59/s58 - recompute wg1 (s57 reused)
      *WGP("s56", "s56"),
      "s_bfe_u32 s96, s56, 0x10002 // wg1 = (wg'>>2)&1",
      *( ["s_xor_b32 s96, s96, 1 // NEG: other N tile"] if NEG else [] ),
      "s_waitcnt lgkmcnt(0)",
      # B SRD: B + wg1*64*K + kstart*256
      f"s_mul_i32 s98, s96, {64 * K}", "s_lshl_b32 s99, s58, 8", "s_add_u32 s98, s98, s99",
      "s_add_u32 s92, s92, s98", "s_addc_u32 s93, s93, 0",
      "s_mov_b32 s86, s94", "s_mov_b32 s87, s95 // MXSB address",
      f"s_mov_b32 s94, {63 * K + 256}", "s_mov_b32 s95, 0x20000",
      # MXSA SRD: (s12|s97) + wg0*2*5120 + kstart*256 ; MXSB: + wg1*2*5120 + kstart*256
      "s_mul_i32 s98, s59, 10240", "s_add_u32 s98, s98, s99",
      "s_add_u32 s80, s12, s98", "s_addc_u32 s81, s97, 0", "s_mov_b32 s82, 5376", "s_mov_b32 s83, 0x20000",
      "s_mul_i32 s98, s96, 10240", "s_add_u32 s98, s98, s99",
      "s_add_u32 s84, s86, s98", "s_addc_u32 s85, s87, 0", "s_mov_b32 s86, 5376", "s_mov_b32 s87, 0x20000",
      *([] if "x0" in FL else [*(a0 if "late" in FL else []), *b0, *s0, *REST]),
      # record expected generic values: wg0 | wg1<<8 | kstart<<16
      "s_xor_b32 s96, s96, 1" if NEG else "s_nop 0",
      "s_lshl_b32 s90, s96, 8", "s_or_b32 s90, s90, s59", "s_lshl_b32 s91, s58, 16", "s_or_b32 s90, s90, s91",
      "v_mov_b32 v238, s90", "v_mov_b32 v239, 0" if "x0" in FL else "v_mov_b32 v239, 1",
      *( ["v_mov_b32 v230, s88", "v_mov_b32 v231, s89", "v_mov_b32 v232, s92", "v_mov_b32 v233, s93",
          "v_mov_b32 v234, s80", "v_mov_b32 v235, s81", "v_mov_b32 v236, s84", "v_mov_b32 v237, s85",
          "v_mov_b32 v229, v6", "v_mov_b32 v228, v11", "v_mov_b32 v227, v1", "v_mov_b32 v226, s13",
          "v_mov_b32 v225, v14", "v_mov_b32 v224, s61", "v_mov_b32 v223, s57"] if FL & {"dump2", "dump3"} else [] ),
      *(FULL_TAIL if FULL else []),
      *(["label_C128_FPEnd:", "s_cmp_lt_u32 s13, 144 // generic path: WGs >= 144 have no work",
          "s_cbranch_scc1 label_C128_GenOk", "label_C128_Exit:", "s_endpgm", "label_C128_GenOk:"] if XCD
        else ["label_C128_FPEnd:"]),
      "/* ===== end c128 fast prologue ===== */"]
if "dump" in FL:  # noqa
    pass
if "dump" in FL:  # debug: WG0 wave0 lane0 writes the preloaded guard inputs to D[0:8], every wave exits
    FP = ["s_load_dwordx2 s[48:49], s[0:1], 0x90", "s_waitcnt lgkmcnt(0)",
          "s_cmp_eq_u32 s13, 0", "s_cbranch_scc0 label_C128_DumpEnd",
          "s_mov_b32 s52, s48", "s_and_b32 s53, s49, 0xffff",
          "s_mov_b32 s54, 0x10000", "s_mov_b32 s55, 0x20000", "s_mov_b64 exec, 1", "v_mov_b32 v40, 0"]
    for i, reg in enumerate(("s2", "s3", "s4", "s5", "s6", "s7", "s8", "s9", "s13")):
        FP += [f"v_mov_b32 v41, {reg}", f"buffer_store_dword v41, v40, s[52:55], 0 offen offset:{4 * i}"]
    FP += ["s_waitcnt vmcnt(0)", "label_C128_DumpEnd:", "s_endpgm"]
p = idx(lambda l: l.startswith("label_Preload_Offset_Start:"))
L[p + 1:p + 1] = FP

# ring prologue: skip the two tiles the fast path issued
r = idx(lambda l: l.startswith("/* ===== t128 ring hack:"))
L.insert(r + 1, "label_C128_Ring:")
t0 = idx(lambda l: l == "/* prologue tile 0 */", r)
assert L[t0 - 1] == "s_mov_b32 s60, 0", L[t0 - 1]
# strict[T][P][C]: trap when the fast path was not taken (T), the generic tile/split differs (P), or the
# strides/loop count differ (C); plain "strict" = all three
TR = set().union(*[set("TPC") if f == "strict" else set(f[6:]) for f in FL if f.startswith("strict")])
def bad(kind):
    return f"label_C128_Bad{kind}"
CHK = [f"/* c128fp: fast prologue issued tiles {', '.join(map(str, range(PLA)))}? */",
       "v_readfirstlane_b32 s88, v239", "s_cmp_eq_u32 s88, 1", f"s_cbranch_scc0 {bad('T')}",
       "v_readfirstlane_b32 s89, v238",
       "s_lshl_b32 s90, s[sgprWorkGroup1], 8", "s_or_b32 s90, s90, s[sgprWorkGroup0]",
       "s_lshl_b32 s91, s[sgprStreamKLocalStart], 16", "s_or_b32 s90, s90, s91",
       "s_cmp_eq_u32 s90, s89", f"s_cbranch_scc0 {bad('P')}",
       "s_cmp_eq_u32 s[sgprLoopCounterL], 5", f"s_cbranch_scc0 {bad('C')}"]
for reg in ("sgprStridesA", "sgprStridesMXSA", "sgprStridesB", "sgprStridesMXSB"):
    CHK += [f"s_cmp_eq_u32 s[{reg}], {K}", f"s_cbranch_scc0 {bad('C')}"]
if mode in ("rA", "rB", "rS"):  # debug: drain, then re-issue one tensor's two prologue tiles with the generic code
    sel = {"rA": "sgprSrdA:", "rB": "sgprSrdB:", "rS": "sgprSrdMX"}[mode]
    blk = L[t0 + 1:idx(lambda l: l.startswith("label_R_PrologueDone:"), t0)]
    RE = ["s_waitcnt vmcnt(0)", "s_mov_b32 s60, 0"]
    for t in range(2):
        RE += [f"s_add_u32 s62, s[sgprLocalWriteBaseAddrA], {t * STAGE}", f"s_add_u32 s63, s[sgprLocalWriteBaseAddrB], {t * STAGE}",
               f"s_mov_b32 s60, {t * STAGE}"]
        lo = [i for i, l in enumerate(blk) if l.startswith("buffer_load") and sel in l][:4 if mode != "rS" else 2]
        for i in lo:
            RE += [blk[i - 1], blk[i]] if mode != "rS" else ["s_mov_b64 exec, s[64:65]", blk[i - 1], blk[i], "s_mov_b64 exec, -1"]
        RE += [l for l in blk if l.startswith("s_add") and "sgprSrd" in l or l.startswith("s_addc") and "sgprSrd" in l][:8]
    RE += ["s_sub_u32 s[sgprSrdA], s[sgprSrdA], 8192", "s_subb_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0",
           "s_sub_u32 s[sgprSrdB], s[sgprSrdB], 512", "s_subb_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0",
           "s_sub_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 512", "s_subb_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0",
           "s_sub_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 512", "s_subb_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0",
           "s_waitcnt vmcnt(0)"]
    CHK += RE
CHK += [f"s_add_u32 s[sgprSrdA], s[sgprSrdA], {4096 * PLA}", "s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0",
        f"s_add_u32 s[sgprSrdB], s[sgprSrdB], {256 * PLA}", "s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0",
        f"s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], {256 * PLA}", "s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0",
        f"s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], {256 * PLA}", "s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0",
        f"s_mov_b32 s60, {(PLA * STAGE) % (NST * STAGE)}", *(["s_waitcnt vmcnt(0)"] if "x2" in FL else []), "s_branch label_R_PrologueDone"]
for kind in "PC":
    CHK += [f"{bad(kind)}:"] + (["s_trap 2"] if kind in TR else ["s_branch label_C128_Drain"])
CHK += [f"{bad('T')}:"] + (["s_trap 2"] if "T" in TR else ["s_branch label_C128_Normal"])
CHK += ["label_C128_Drain:", "s_waitcnt vmcnt(0) // c128fp: mismatch, reissue", "label_C128_Normal:"]
if "dump2" in FL:  # WG 0 wave 1: fast (post 2 tiles) vs generic SRDs, then per-lane v6/v11/v1; all waves exit
    D = ["s_cmp_eq_u32 s[sgprWorkGroup0], 0", "s_cbranch_scc0 label_C128_D2End",
         "s_cmp_eq_u32 s[sgprWorkGroup1], 0", "s_cbranch_scc0 label_C128_D2End",
         "s_cmp_eq_u32 s[sgprStreamKLocalStart], 0", "s_cbranch_scc0 label_C128_D2End",
         "v_readfirstlane_b32 s88, v0", "s_lshr_b32 s88, s88, 6", "s_cmp_eq_u32 s88, 1", "s_cbranch_scc0 label_C128_D2End",
         "s_mov_b32 s52, s48", "s_and_b32 s53, s49, 0xffff", "s_mov_b32 s54, 0x10000", "s_mov_b32 s55, 0x20000",
         "v_and_b32 v40, 31, v0", "v_lshlrev_b32 v40, 2, v40", "s_mov_b64 exec, 0xffffffff"]
    vals = ["v230", "v231", "v232", "v233", "v234", "v235", "v236", "v237",
            "s[sgprSrdA]", "s[sgprSrdA+1]", "s[sgprSrdB]", "s[sgprSrdB+1]", "s[sgprSrdMXSA]", "s[sgprSrdMXSA+1]",
            "s[sgprSrdMXSB]", "s[sgprSrdMXSB+1]", "v229", "v6", "v228", "v11", "v227", "v1",
            "s[sgprSrdA+2]", "s[sgprSrdB+2]", "s[sgprSrdMXSA+2]", "s[sgprSrdMXSB+2]", "s56", "s57"]
    for i, v in enumerate(vals):
        D += [f"v_mov_b32 v41, {v}", f"buffer_store_dword v41, v40, s[52:55], 0 offen offset:{128 * i}"]
    D += ["s_waitcnt vmcnt(0)", "label_C128_D2End:", "s_waitcnt vmcnt(0)", "s_endpgm"]
    CHK = CHK[:2] + D
if "dump3" in FL:  # every wave: mismatch bits fast vs generic -> D[(wg*4+wave)] (bit 31 = ran)
    D = ["s_mov_b32 s52, s48", "s_and_b32 s53, s49, 0xffff", "s_mov_b32 s54, 0x10000", "s_mov_b32 s55, 0x20000",
         "s_mov_b32 s92, 0x80000000"]
    pairs = [("v230", "s[sgprSrdA]", 4096), ("v232", "s[sgprSrdB]", 256), ("v234", "s[sgprSrdMXSA]", 256),
             ("v236", "s[sgprSrdMXSB]", 256), ("v231", "s[sgprSrdA+1]", 0), ("v233", "s[sgprSrdB+1]", 0),
             ("v235", "s[sgprSrdMXSA+1]", 0), ("v237", "s[sgprSrdMXSB+1]", 0)]
    for b, (fv, gs, d) in enumerate(pairs):
        D += [f"v_readfirstlane_b32 s93, {fv}", f"s_sub_u32 s93, s93, {d}", f"s_cmp_eq_u32 s93, {gs}",
              "s_cselect_b32 s94, 0, " + str(1 << b), "s_or_b32 s92, s92, s94"]
    for b, (fv, gv) in enumerate([("v227", "v1"), ("v229", "v6"), ("v228", "v11"), ("v225", "v14")]):
        D += [f"v_cmp_ne_u32 vcc, {fv}, {gv}", "s_cmp_eq_u64 vcc, 0", "s_cselect_b32 s94, 0, " + str(1 << (8 + b)),
              "s_or_b32 s92, s92, s94"]
    for b, (fv, gs) in enumerate([("v224", "s56"), ("v223", "s57")]):
        D += [f"v_readfirstlane_b32 s93, {fv}", f"s_cmp_eq_u32 s93, {gs}", "s_cselect_b32 s94, 0, " + str(1 << (12 + b)),
              "s_or_b32 s92, s92, s94"]
    D += ["v_readfirstlane_b32 s93, v226", "v_readfirstlane_b32 s94, v0", "s_lshr_b32 s94, s94, 6",
          "s_lshl_b32 s93, s93, 2", "s_add_u32 s93, s93, s94", "s_lshl_b32 s93, s93, 2",
          "s_mov_b64 exec, 1", "v_mov_b32 v40, s93", "v_mov_b32 v41, s92",
          "buffer_store_dword v41, v40, s[52:55], 0 offen", "s_waitcnt vmcnt(0)", "s_endpgm"]
    CHK = CHK[:2] + D
if SD:  # state dump at the ring check for WGs 0-7: s0-s99 (lane 0) and v0-v31 (all lanes); then exit
    D = ["v_readfirstlane_b32 s88, v0", "s_lshr_b32 s88, s88, 6",
         "v_readfirstlane_b32 s89, v226", "s_cmp_lt_u32 s89, 8", "s_cbranch_scc0 label_C128_SDEnd",
         "s_lshl_b32 s89, s89, 2", "s_add_u32 s89, s89, s88 // wave slot", "s_mul_i32 s89, s89, 8704",
         "s_mov_b32 s52, s48", "s_and_b32 s53, s49, 0xffff", "s_mov_b32 s54, 0x48000", "s_mov_b32 s55, 0x20000",
         "v_mov_b32 v220, s89"]
    for i in range(100):
        D += [f"v_writelane_b32 v219, s{i}" + f", {i % 64}"] if False else []
    # sgprs: use v219 lanes 0..63 and v218 lanes 0..35 (via v_writelane), then store
    for i in range(100):
        D += [f"v_writelane_b32 {'v219' if i < 64 else 'v218'}, s{i}, {i % 64}"]
    D += ["v_mbcnt_lo_u32_b32 v217, -1, 0", "v_mbcnt_hi_u32_b32 v217, -1, v217", "v_lshlrev_b32 v217, 2, v217",
          "v_add_u32 v217, v217, v220", "buffer_store_dword v219, v217, s[52:55], 0 offen offset:0",
          "buffer_store_dword v218, v217, s[52:55], 0 offen offset:256"]
    for j in range(32):
        D += [f"v_mov_b32 v216, v{j}", f"v_add_u32 v215, {512 + 256 * j}, v217",
              "buffer_store_dword v216, v215, s[52:55], 0 offen"]
    D += ["s_waitcnt vmcnt(0)", "label_C128_SDEnd:", "s_endpgm"]
    CHK = CHK[:2] + D
L[t0:t0] = CHK
open(dst, "w").write("\n".join(L))
print(f"{dst}: c128 fast prologue {mode or 'default'}")
