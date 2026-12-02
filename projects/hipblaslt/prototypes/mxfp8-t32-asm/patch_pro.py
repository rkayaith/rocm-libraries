# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Prologue hack for the subtile MT32x32xDU (1 wave) MXFP8 StreamK PGR2 kernel.

Usage: patch_pro.py <stock.s> <out.s> <MODE>

MODE = "stock" (copy) or "fp" followed by optional flags:
  fp   fast path: at label_common_kernel_entry, wait for kernargs, check guards, then run a
       straight-line copy of the prologue path the kernel takes for this problem (argType 0,
       WGMXCC<=1, WGM in {0,1}, alpha!=0, StreamK with synchronizer, uniform summation order OFF,
       all tiles StreamK, nWG1 == 1, batch == 1), without the ArgType/alpha/WGM/DP branches,
       with the two VALU integer divisions of the tile -> (wg0, wg1, wg2) mapping replaced by
       wg0 = tile (guarded by nWG1 == batch == 1), and a compact A/B GR offset computation.
       Any guard failing -> the unmodified generic code (all its inputs are preserved).
       Joins the generic code at the PRELOOP loop-counter check.
  h    hoist: thread-serial-only work (LDS write bases, LR offsets, scale LR offsets, lane part of
       A/B GR offsets, scale GR offsets from the preloaded K) runs before the kernarg s_waitcnt.
  e    early: issue the PRELOOP loads per tensor as soon as that tensor's SRD and GR offsets exist
       (A first, then B, MXSA, MXSB), then join after PRELOOP (label_SkipPreloopGR).
  l    light hoist: only LDS write bases, A/B GR lane offsets and scale GR offsets before the kernarg
       wait; A/B and scale LR offsets stay after the loads (with e) (exclusive with h)
  c    compact SRDs: drop the batch (WorkGroup2 == 0) term, x*1 multiplies and <<0 shifts
  x    experiment: skip the WGMXCC remap of the WG id (slower; tile placement matters)
  n1   negative control: StreamK local start + 1 (wrong K window) on the fast path.
  s<ids> debug: drop guard branches by id (see below).
The WGMXCC remap of the generic code (active in the TensileLite client, CU count in WGM) is always run
first, on preloaded SGPRs, with VGPR temps moved to v40-v43.
Recommended: fplce (fastest); fplc joins at PRELOOP start and leaves PRELOOP untouched (compatible
with pipeline's ring patch, which anchors on PRELOOP).
"""
import re, sys

src, dst, MODE = sys.argv[1], sys.argv[2], sys.argv[3]
L = open(src).read().split("\n")
if MODE == "stock":
    open(dst, "w").write("\n".join(L)); sys.exit()
m = re.fullmatch(r"fp((?:h|e|l|c|x|w|g|z|n1)*)(?:s([0-9a-z]+))?", MODE)
assert m, MODE
H, E, N1 = "h" in m.group(1), "e" in m.group(1), "n1" in m.group(1)
SKIP = set(m.group(2) or "")
LH, CS, NOX = "l" in m.group(1), "c" in m.group(1), "x" in m.group(1)
WGMREL, XG = "w" in m.group(1), "g" in m.group(1)  # tail: relaxed WGM guard; XCD-grouped WG mapping
assert not (LH and H)  # debug: guard ids to drop


def idx(pred, start=0):
    for i in range(start, len(L)):
        if pred(L[i]):
            return i
    raise SystemExit(f"pattern not found after {start}")


asm0 = idx(lambda l: l.startswith("label_ASM_Start:"))
entry = idx(lambda l: l.startswith("label_common_kernel_entry:"), asm0)
pre = idx(lambda l: "/* PRELOOP start */" in l, entry)
kchk = idx(lambda l: "K < DepthU? skip prefetch GR to initC" in l, pre - 4)
assert kchk == pre - 2, (kchk, pre)
skipPre = idx(lambda l: l.startswith("label_SkipPreloopGR:"), pre)
wgm = idx(lambda l: l.startswith("label_WGM:"), entry)

# .set definitions used by the copied code (re-defining with the same value is legal)
sets = {}
for l in L[asm0:pre]:
    mm = re.match(r"\.set (\w+), (.+)$", l.strip())
    if mm:
        assert sets.get(mm.group(1), mm.group(2)) == mm.group(2), l
        sets[mm.group(1)] = mm.group(2)
setLines = [f".set {k}, {v}" for k, v in sets.items()]

seg = L[wgm + 1:kchk]


def cut(a, b):
    """lines of seg from the first line containing a up to (excluding) the next containing b"""
    i = next(k for k, l in enumerate(seg) if a in l)
    j = next(k for k, l in enumerate(seg) if k > i and b in l)
    return seg[i:j]


def clean_srd(block, t):
    """drop the ArgType==3 pointer-array branch, keep the strided-batched path, drop labels"""
    out, skip = [], False
    for l in block:
        if "s_and_b32 s56, s[sgprArgType], 0xff" in l:
            skip = True
            continue
        if skip:
            if l.startswith(f"label_StridedBatchedGemmLoad{t}:"):
                skip = False
            continue
        if l.startswith(f"label_StridedBatchedGemmLoad{t}_End:"):
            continue
        out.append(l)
    assert not skip
    return out


S_LDS = cut("/* Compute shared offsets used by m0", "/* global read addresses: addresses a */")
S_SRDA = clean_srd(cut("/* global read addresses: addresses a */", "/* global read addresses: addresses mxsa */"), "A")
S_SRDMXSA = clean_srd(cut("/* global read addresses: addresses mxsa */", "/* global read addresses: addresses b */"), "MXSA")
S_SRDB = clean_srd(cut("/* global read addresses: addresses b */", "/* global read addresses: addresses mxsb */"), "B")
S_SRDMXSB = clean_srd(cut("/* global read addresses: addresses mxsb */", "/* GR Offset Calculation for Subtile"), "MXSB")
S_GR = cut("/* GR Offset Calculation for Subtile", "/* LR Offset Calculation for Subtile")
S_LR = cut("/* LR Offset Calculation for Subtile", "// Computing GR Offset for MXSA")
S_SGR = cut("// Computing GR Offset for MXSA", "/* LR Offset Calculation for Scale Tensors */")
S_SLR = cut("/* LR Offset Calculation for Scale Tensors */", "s_sub_u32 s[sgprLoopCounterL]")
lc0 = next(k for k, l in enumerate(seg) if l.startswith("s_sub_u32 s[sgprLoopCounterL]"))
S_LC = [l for l in seg[lc0:] if not l.startswith("//")]
# drop the alpha==0 loop-counter override (guarded)
a = next(k for k, l in enumerate(S_LC) if l.startswith("v_cmp_eq_f32 vcc, s[sgprAlpha]"))
assert S_LC[a + 3].startswith("label_SKAlphaCheck_1:")
del S_LC[a:a + 4]
def compact(block):
    out, i = [], 0
    while i < len(block):
        l = block[i]
        if re.match(r"s_mul_hi_u32 s89, s\[sgprStride\w+K\], s\[sgprWorkGroup2\]", l):
            assert block[i + 3].startswith("s_addc_u32 s91"), block[i:i + 4]
            i += 4; continue  # batch term: WorkGroup2 == 0 (guarded batch == 1)
        mm = re.match(r"s_mul_hi_u32 (s\d+), (\S+), (1|constStride\w+)\b", l)
        if mm:
            out.append(f"s_mov_b32 {mm.group(1)}, 0 // compact: hi(x*1)"); i += 1; continue
        mm = re.match(r"s_mul_i32 (s\d+), (\S+), (1|constStride\w+)\b", l)
        if mm:
            if mm.group(1) != mm.group(2):
                out.append(f"s_mov_b32 {mm.group(1)}, {mm.group(2)} // compact: x*1")
            i += 1; continue
        mm = re.match(r"s_lshl_b32 (\S+), (s\d+), 0\b", l)
        if mm:
            out.append(f"s_mov_b32 {mm.group(1)}, {mm.group(2)} // compact: <<0"); i += 1; continue
        out.append(l); i += 1
    return out


if CS:
    assert all(sets.get(c) == "1" for c in ("constStrideAL", "constStrideBL", "constStrideMXSAL", "constStrideMXSBL"))
    S_SRDA, S_SRDMXSA, S_SRDB, S_SRDMXSB = map(compact, (S_SRDA, S_SRDMXSA, S_SRDB, S_SRDMXSB))

for blk in (S_LDS, S_SRDA, S_SRDMXSA, S_SRDB, S_SRDMXSB, S_GR, S_LR, S_SGR, S_SLR, S_LC):
    for l in blk:
        assert not l.startswith("label_") and "branch" not in l, l


def ren(block, mp):
    out = []
    for l in block:
        for a_, b_ in mp:
            l = re.sub(rf"\b{a_}\b", b_, l)
        out.append(l)
    return out


# WGMXCC remap of the WG id (reads only preloaded s7/s59 and s2; VGPR temps moved to v40-v43; labels renamed)
x0 = idx(lambda l: "/* remap workgroup to XCCs */" in l, entry)
x1 = idx(lambda l: l.startswith("label_skip_WGMXCC:"), x0)
XCC = ["s_mov_b32 s2, s13 // FP: WG id (remapped below as the generic code does)"]
for l in L[x0:x1]:
    l = l.replace("label_skip_WGMXCC", "label_FPX_skip").replace("label_XCCG_nonzero", "label_FPX_nz")
    l = re.sub(r"v\[2:3\]", "v[40:41]", l); l = re.sub(r"v\[4:5\]", "v[42:43]", l)
    l = re.sub(r"\bv2\b", "v40", l); l = re.sub(r"\bv3\b", "v41", l); l = re.sub(r"\bv4\b", "v42", l)
    XCC.append(l)
XCC.append("label_FPX_skip:")
if XG:  # tail g: logical id = (h % 8) * (G / 8) + h / 8, so consecutive logical ids (a tile's splits) share an XCD
    XCC = ["s_mov_b32 s2, s13 // FP g: WG id",
           "s_and_b32 s78, s59, 7 // FP g: G % 8 == 0 ?", "s_cmp_eq_u32 s78, 0", "s_cbranch_scc0 label_FPG_skip",
           "s_lshr_b32 s78, s59, 3 // P = G / 8", "s_and_b32 s79, s13, 7 // x = h % 8", "s_lshr_b32 s75, s13, 3 // i = h / 8",
           "s_mul_i32 s79, s79, s78", "s_add_u32 s2, s79, s75 // L = x * P + i", "label_FPG_skip:"]
if NOX:  # experiment: no XCC remap of the WG id (WG -> work assignment stays a permutation)
    XCC = ["s_mov_b32 s2, s13 // FP x: WG id, no XCC remap"]
assert not any(re.search(r"\bv[2-5]\b|v\[[2-5]:", l) for l in XCC), XCC

code = ["", "/* ===== prologue hack: " + MODE + " ===== */"] + setLines + XCC
code += ["s_add_u32 s10, s16, 31 // FP: nWG0 = ceil(SizeI/32)", "s_lshr_b32 s10, s10, 5",
         "s_add_u32 s11, s17, 31 // FP: nWG1 = ceil(SizeJ/32)", "s_lshr_b32 s11, s11, 5"]

# lane part of A/B GR offsets (serial only); results: v34 row, v33 row+8, v35 col0 bytes, v36 col1 bytes
GR_LANE = ["v_lshrrev_b32 v24, 6, v[vgprSerial] // FP GR: waveId",
           "v_and_b32 v25, v[vgprSerial], 63",
           "v_and_b32 v19, v[vgprSerial], 7 // colId",
           "v_lshrrev_b32 v21, 3, v25 // row in wave",
           "v_lshrrev_b32 v26, 4, v25 // lds row id",
           "v_and_b32 v27, v26, 1",
           "v_lshlrev_b32 v27, 2, v27",
           "v_xor_b32 v19, v19, v27 // swizzled colId (A and B)",
           "v_lshl_add_u32 v34, v24, 5, v21 // row = waveId*32 + rowInWave (A and B)",
           "v_add_u32 v33, 8, v34 // row + 8",
           "v_lshlrev_b32 v35, 4, v19 // col0 bytes",
           "v_and_b32 v27, v19, 4",
           "v_add_u32 v26, v19, 2",
           "v_and_b32 v26, v26, 3",
           "v_or_b32 v26, v26, v27",
           "v_lshlrev_b32 v36, 4, v26 // col1 bytes"]
GR_A = ["v_mul_lo_u32 v26, s[sgprStrideA0I], v34 // FP GR A", "v_add_u32 v1, v35, v26",
        "v_mul_lo_u32 v26, s[sgprStrideA0I], v33", "v_add_u32 v2, v36, v26",
        "s_mul_i32 s56, 0x10, s[sgprStrideA0I] // A: 16 rows offset"]
GR_B = ["v_mul_lo_u32 v26, s[sgprStrideB1J], v34 // FP GR B", "v_add_u32 v7, v35, v26",
        "v_mul_lo_u32 v26, s[sgprStrideB1J], v33", "v_add_u32 v8, v36, v26",
        "s_mul_i32 s57, 0x10, s[sgprStrideB1J] // B: 16 rows offset"]
# hoisted scale GR offsets from K (s19 is preloaded); group span = roundUp(ceil(K/32), 8) * 32
SGR_H = ["s_add_u32 s79, s19, 31 // FP: scale group span from K", "s_lshr_b32 s79, s79, 5",
         "s_add_u32 s79, s79, 7", "s_lshr_b32 s79, s79, 3", "s_lshl_b32 s79, s79, 8",
         "v_lshrrev_b32 v19, 5, v[vgprSerial]", "v_mul_lo_u32 v19, s79, v19",
         "v_and_b32 v13, 31, v[vgprSerial]", "v_lshl_add_u32 v13, v13, 4, v19 // MXSA GR offset",
         "v_mov_b32 v16, v13 // MXSB GR offset (same span)"]
# structure checks on the generic GR block that GR_LANE/GR_A/GR_B replace
assert sum("v_mul_lo_u32" in l and "Stride" in l for l in S_GR) == 4
assert sum(l.startswith("s_mul_i32 s5") for l in S_GR) == 2

hoisted = []
if H:
    hoisted = (["/* FP hoist: serial-only work before the kernarg wait */"] + ren(S_LDS, [("s56", "s78")]) +
               GR_LANE + ren(S_LR, [("s58", "s79")]) + ren(S_SLR, [("s58", "s79")]) + SGR_H)
    code += hoisted
if LH:
    hoisted = (["/* FP light hoist: LDS bases, GR lane offsets, scale GR offsets before the kernarg wait */"] +
               ren(S_LDS, [("s56", "s78")]) + GR_LANE + SGR_H)
    code += hoisted

# guards; s13-s15 (WG ids), s56-s59 and s16-s55 except s30/s34 stay intact until the last guard,
# so the fallback (generic code) sees its original inputs
code += ["s_waitcnt lgkmcnt(0) // FP: kernargs",
         "s_cmp_eq_u32 s57, 0 // guard: ArgType 0", "s_cbranch_scc0 label_FP_Fallback",
         "s_cmp_eq_u32 s57, s57 // (guard 1 retired: WGMXCC remap is done above)", "s_cbranch_scc0 label_FP_Fallback",
         *(["s_sext_i32_i16 s78, s7 // guard (w): WGM >= 0 (positive WGM is the identity under nWG1 == 1, guarded below)",
            "s_cmp_lt_i32 s78, 0", "s_cbranch_scc1 label_FP_Fallback"] if WGMREL else
           ["s_and_b32 s78, s7, 0xffff // guard: WGM in {0,1}", "s_cmp_gt_u32 s78, 1", "s_cbranch_scc1 label_FP_Fallback"]),
         "s_and_b32 s78, s44, 0x7fffffff // guard: alpha != 0", "s_cmp_eq_u32 s78, 0", "s_cbranch_scc1 label_FP_Fallback",
         "s_cmp_eq_u64 s[36:37], 0 // guard: StreamK synchronizer", "s_cbranch_scc1 label_FP_Fallback",
         "s_bitcmp1_b32 s40, 29 // guard: uniform summation order off", "s_cbranch_scc1 label_FP_Fallback",
         "s_cmp_eq_u32 s11, 1 // guard: nWG1 == 1", "s_cbranch_scc0 label_FP_Fallback",
         "s_cmp_eq_u32 s18, 1 // guard: batch == 1", "s_cbranch_scc0 label_FP_Fallback",
         "s_cmp_eq_u32 s43, s10 // guard: skTiles == all tiles (no DP tiles)", "s_cbranch_scc0 label_FP_Fallback",
         # StreamK init (SplitInit, USO off -> global extra iters); temps s88-s91
         "s_mov_b32 s72, s2 // PersistentWorkGroupIndex = (remapped) WG id",
         "s_mul_i32 s91, s43, s38", "s_mul_i32 s88, s41, s42", "s_sub_u32 s91, s91, s88 // extra iters",
         "s_mul_i32 s71, s72, s41", "s_add_u32 s71, s71, s91", "s_add_u32 s70, s71, s41",
         "s_add_u32 s89, s41, 1", "s_mul_i32 s88, s72, s89", "s_add_u32 s89, s88, s89",
         "s_cmp_lt_u32 s72, s91", "s_cselect_b32 s71, s88, s71", "s_cselect_b32 s70, s89, s70",
         "s_mul_i32 s91, s43, s38 // total SK iters (= total iters)", "s_min_u32 s70, s70, s91",
         "s_cmp_lt_u32 s71, s91 // guard: work to do", "s_cbranch_scc0 label_FP_Fallback",
         # setupNewTile: tile = iter / ItersPerTile (magic), local start/end
         "s_mul_hi_u32 s88, s71, s39", "s_lshr_b32 s89, s40, 31", "s_mul_i32 s91, s71, s89",
         "s_add_u32 s91, s91, s88", "s_and_b32 s89, s40, 0x7fffffff", "s_lshr_b32 s91, s91, s89 // tile",
         "s_mul_i32 s88, s91, s38", "s_add_u32 s89, s88, s38", "s_sub_u32 s69, s71, s88",
         "s_min_u32 s68, s70, s89", "s_sub_u32 s68, s68, s88",
         "s_mov_b32 s71, s89 // next iteration = tile end (SK section, no DP tiles); before S_LC reuses s88/s89"]
if N1:
    code += ["s_add_u32 s69, s69, 1 // NEG1: wrong K window"]
code += ["/* FP: loop counter */"] + S_LC + ["s_cmp_eq_u32 s8, 0 // guard: K >= DepthU",
                                             "s_cbranch_scc1 label_FP_Fallback"]
# past the last guard: commit the remaining generic state
code += ["s_mov_b32 s2, s91 // wg0 = tile (nWG1 == batch == 1)", "s_mov_b32 s3, 0", "s_mov_b32 s4, 0",
         "s_and_b32 s6, s58, 0xffff0000", "s_lshr_b32 s6, s6, 16 // StaggerU",
         "s_mov_b32 s5, s57 // ArgType", "s_mov_b32 m0, 0x11000",
         "s_add_u32 s30, s19, 31 // MXSA group span", "s_lshr_b32 s30, s30, 5", "s_add_u32 s30, s30, 7",
         "s_lshr_b32 s30, s30, 3", "s_lshl_b32 s30, s30, 8", "s_mov_b32 s34, s30 // MXSB group span"]

if not H and not LH:
    code += S_LDS + GR_LANE

if E:
    P = L[pre + 1:skipPre]
    parts = {"A": [], "B": [], "MXSA": [], "MXSB": []}
    tail, pend = [], []
    for l in P:
        mm = re.search(r"s\[sgprSrd(MXSA|MXSB|A|B):", l)
        if l.startswith("buffer_load"):
            assert mm, l
            parts[mm.group(1)] += pend + [l]; pend = []
        elif l.startswith("s_add_u32 m0") or l.startswith("s_mov_b32 m0"):
            pend.append(l)
        elif l.startswith("/*") or not l.strip():
            continue
        else:
            tail.append(l)
    assert not pend and all(parts.values())
    code += S_SRDA + GR_A + ["/* FP early: A tile 0 */"] + parts["A"]
    code += S_SRDB + GR_B + ["/* FP early: B tile 0 */"] + parts["B"]
    code += S_SRDMXSA + ([] if (H or LH) else S_SGR) + ["/* FP early: MXSA */"] + parts["MXSA"]
    code += S_SRDMXSB + ["/* FP early: MXSB */"] + parts["MXSB"]
    code += ["/* FP early: PRELOOP SRD advance / LDS swap */"] + tail
    if not H:
        code += S_LR + S_SLR
    code += ["s_branch label_SkipPreloopGR // FP: join after PRELOOP"]
else:
    code += S_SRDA + S_SRDMXSA + S_SRDB + S_SRDMXSB + GR_A + GR_B
    if not H:
        code += S_LR + S_SGR + S_SLR
    code += ["s_branch label_FP_Join // FP: join at PRELOOP"]
code += ["label_FP_Fallback:"] + (["s_endpgm // FP z: fallback disabled (debug)"] if "z" in MODE else [])

# debug: drop guard branches by id (0 ArgType, 1 WGMXCC, 2 WGM, 3 alpha, 4 sync, 5 USO, 6 nWG1, 7 batch,
# 8 skTiles, 9 work, a loop counter)
gid, kept = 0, []
for l in code:
    if "label_FP_Fallback" in l and "branch" in l:
        if "0123456789abcdef"[gid] in SKIP:
            gid += 1
            continue
        gid += 1
    kept.append(l)
assert gid == 11, gid
code = kept

out = L[:entry + 1] + code + L[entry + 1:kchk] + ["label_FP_Join:"] + L[kchk:]
open(dst, "w").write("\n".join(out))
n = sum(1 for l in code if re.match(r"\s*(s_|v_|buffer_|ds_)", l))
print(f"{dst}: {MODE}: fast-path block {n} instructions ({len(hoisted)} hoisted lines)")
