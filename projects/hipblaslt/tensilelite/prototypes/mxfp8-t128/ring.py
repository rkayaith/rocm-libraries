# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""N-stage LDS ring for the 4-wave MT64x64x256 MXFP8 subtile kernel (asm prototype).

Base: TensileLite-generated MT64x64x256 MI16x16 MIWT2_2 PGR1 NTA4 kernel
(pipeline/results/asm-s3/MT64x64x256_PGR1_.s, rocm-libraries d9536a22 generator, same
code as tune's `closest` library kernel captured in round4/tgap m64g144).

Usage: ring.py <stock.s> <out.s> <N>[opts]
  N        LDS stages (stage = 33792 B: A 16 KiB, B 16 KiB, MXSA 512 B, MXSB 512 B)
  opts:
    p<P>   lookahead P < N: the prologue issues only P tiles and every iteration (after its barrier)
           issues tile i+P into stage (i+P) % N (default schedule: prologue N tiles, refill of tile
           i+N-1 from iteration 1)
    i      zero the accumulators after the prologue global reads instead of before
    s      scale panel: wave 0 loads the WG's whole MXSA/MXSB K range once (both 32-row groups,
           ceil(n/2) dwordx4 DTL loads per tensor, exec-limited to n*256 B per group) into an LDS
           panel after the ring; the per-tile scale loads disappear (8 loads per tile and wave).
           Requires n <= 20 K-tiles per workgroup (s_trap otherwise).
    x      negative control for s: scales read one K-tile ahead in the panel
    neg    negative control: B scales read from the MXSA slot (wrong scales)

Per wave and K-tile: 8 A/B DTL loads (copied verbatim from the stock PRELOOP, only the
LDS base changes) + 2 scale DTL loads issued by wave 0 only on lanes 0-31 (the two
32-row scale groups the tile needs; waves 1-3 issue them with exec=0 so every wave
counts 10 loads per tile in vmcnt).
Schedule (one s_barrier per tile): prologue issues min(n, N) tiles; tile i waits for its
own loads (vmcnt), then s_barrier (all waves' loads landed, all waves finished reading
tile i-1), refills tile i-1's stage with tile i+N-1, local-reads tile i, 8 MFMAs.
The stock pipeline is left as dead code; control resumes at label_SkipToEnd.
"""
import re, sys

src, dst, mode = sys.argv[1], sys.argv[2], sys.argv[3]
m = re.fullmatch(r"(\d)(?:p(\d))?((?:neg|i|s|x)*)", mode)
assert m, mode
N, opts = int(m.group(1)), m.group(3)
P = int(m.group(2)) if m.group(2) else None
assert P is None or 1 <= P < N
NEG = "neg" in opts
o2 = opts.replace("neg", "")
LATEC = "i" in o2
SP = "s" in o2
SPNEG = "x" in o2
L = open(src).read().split("\n")


def idx(pred, start=0):
    for i in range(start, len(L)):
        if pred(L[i]):
            return i
    raise SystemExit(f"pattern not found after {start}")


STAGE = 32768 if SP else 33792
SA_OFF, SB_OFF = 32768, 33280
LPT = 8 if SP else 10
PANEL_BYTES = 10240   # 20 K-tiles x 2 groups x 256 B per tensor
assert N * STAGE <= 163840, "LDS"

pre = idx(lambda l: l.startswith("/* PRELOOP start */"))
skp = idx(lambda l: l.startswith("label_SkipPreloopGR:"), pre)
gr = [l for l in L[pre:skp] if l and not l.startswith("/*")]
data = []
for l in gr:
    if "MXS" in l:
        continue
    l = l.replace("s[sgprLocalWriteBaseAddrA]", "s62").replace("s[sgprLocalWriteBaseAddrB]", "s63")
    assert "LocalWriteBase" not in l, l
    data.append(l)
assert sum("buffer_load" in l for l in data) == 8, data
scl = [l for l in gr if l.startswith("buffer_load") and "MXS" in l]
assert len(scl) == 2 and "v11" in scl[0] and "v14" in scl[1], scl

loop = idx(lambda l: l.startswith("label_LoopBeginL:"))
loopEnd = idx(lambda l: l.startswith("/* MAINLOOP_C0 end */"), loop)
srdAdv = [l for l in L[loop:loopEnd] if re.match(r"s_add(c)?_u32 s\[sgprSrd(A|B|MXSA|MXSB)(\+1)?\]", l)]
assert len(srdAdv) == 8, srdAdv
mfma = [l for l in L[loop:loopEnd] if l.startswith("v_mfma")]
assert len(mfma) == 8 and all("v17, v19" in l for l in mfma), mfma
k0 = [l for l in mfma if "op_sel_hi:[0,0]" in l]
k1 = [l for l in mfma if "op_sel_hi:[1,1]" in l]
assert len(k0) == 4 and len(k1) == 4

ic = idx(lambda l: l.startswith("label_SkipPreloopGR:"))
initc = [l for l in L[ic:ic + 40] if l.startswith("v_accvgpr_write")]
assert len(initc) == 16


def grTile():
    out = ["s_add_u32 s62, s[sgprLocalWriteBaseAddrA], s60 // ring: A stage base",
           "s_add_u32 s63, s[sgprLocalWriteBaseAddrB], s60 // ring: B stage base"]
    out += data
    if not SP:
        out += ["s_mov_b64 exec, s[64:65] // scales: wave 0, lanes 0-31 only",
                f"s_add_u32 m0, s60, {SA_OFF}", scl[0],
                f"s_add_u32 m0, s60, {SB_OFF}", scl[1],
                "s_mov_b64 exec, -1"]
    out += srdAdv
    out += [f"s_add_u32 s60, s60, {STAGE} // ring: next write stage", f"s_cmp_eq_u32 s60, {N * STAGE}",
            "s_cselect_b32 s60, 0, s60"]
    return out


def body(vm, refill):
    out = [f"s_waitcnt vmcnt({vm}) // tile i landed (own loads)", "s_waitcnt lgkmcnt(0)",
           "s_barrier // all waves: tile i landed, tile i-1 consumed"]
    if refill:
        out += ["/* refill tile i-1's stage with tile i+N-1 */"] + grTile()
    out += ["v_add_u32 v100, s61, v2", "v_add_u32 v101, s61, v4", "v_add_u32 v102, s61, v7",
            "v_add_u32 v103, s61, v9"]
    out += (["v_add_u32 v104, s58, v107 // panel MXSA", "v_add_u32 v105, s58, v108 // panel MXSB"] if SP else
            ["v_add_u32 v104, s61, v12", "v_add_u32 v105, s61, v106"])
    out += ["ds_read_b128 v[20:23], v100 offset:0", "ds_read_b128 v[24:27], v101 offset:0",
            "ds_read_b128 v[28:31], v100 offset:2048", "ds_read_b128 v[32:35], v101 offset:2048",
            "ds_read_b128 v[52:55], v102 offset:0", "ds_read_b128 v[56:59], v103 offset:0",
            "ds_read_b128 v[60:63], v102 offset:2048", "ds_read_b128 v[64:67], v103 offset:2048",
            "ds_read_b32 v17, v104 offset:0 // MXSA",
            "ds_read_b32 v19, v105 offset:0 // MXSB",
            "ds_read_b128 v[36:39], v100 offset:8192", "ds_read_b128 v[40:43], v101 offset:8192",
            "ds_read_b128 v[44:47], v100 offset:10240", "ds_read_b128 v[48:51], v101 offset:10240",
            "s_waitcnt lgkmcnt(4)",
            "ds_read_b128 v[68:71], v102 offset:8192", "ds_read_b128 v[72:75], v103 offset:8192",
            "ds_read_b128 v[76:79], v102 offset:10240", "ds_read_b128 v[80:83], v103 offset:10240"]
    out += k0 + ["s_waitcnt lgkmcnt(0)"] + k1
    out += [f"s_add_u32 s61, s61, {STAGE} // ring: next read stage", f"s_cmp_eq_u32 s61, {N * STAGE}",
            "s_cselect_b32 s61, 0, s61", "s_nop 7", "s_nop 7 // WAR: MFMA source reads before next LR"]
    if SP:
        out += ["s_add_u32 s58, s58, 256 // panel: next K-tile", "s_and_b32 s88, s58, 512",
                "s_add_u32 s58, s58, s88 // (t/2)*1024 + (t%2)*256"]
    return out


S = [f"/* ===== t128 ring hack: {mode} ===== */"] + ([] if LATEC else initc)
S += ["s_cmp_eq_u32 s[sgprLoopCounterL], 0", "s_cbranch_scc1 label_SkipToEnd",
      "v_readfirstlane_b32 s62, v[vgprSerial]", "s_lshr_b32 s62, s62, 6 // wave id",
      "s_mov_b32 s65, 0", "s_cmp_eq_u32 s62, 0", "s_cselect_b32 s64, -1, 0 // wave0: lanes 0-31",
      f"v_add_u32 v106, {SB_OFF - 36864}, v15 // MXSB LR base -> ring slot"]
if NEG:
    S += ["v_mov_b32 v106, v12 // NEG: B scales read from the MXSA slot"]
if SP:
    PA = N * STAGE
    PB = PA + PANEL_BYTES
    S += ["/* scale panel (wave 0): group g = lane/32, chunk c = j*32 + lane%32 (16 B), panel byte "
          "(c/32)*1024 + g*512 + (c%32)*16 */",
          "s_cmp_gt_u32 s[sgprLoopCounterL], 20", "s_cbranch_scc0 label_SP_Ok", "s_trap 2", "label_SP_Ok:",
          "s_cmp_eq_u32 s62, 0", "s_cselect_b32 s94, -1, 0", "s_mov_b32 s95, s94 // wave 0: all lanes",
          "v_and_b32 v107, 63, v[vgprSerial]", "v_lshrrev_b32 v108, 5, v107 // g",
          "v_and_b32 v107, 31, v107 // lane % 32",
          "v_mul_lo_u32 v109, s[sgprScaleGroupSpanMXSA], v108", "v_mul_lo_u32 v110, s[sgprScaleGroupSpanMXSB], v108",
          "s_lshl_b32 s88, s[sgprLoopCounterL], 4 // n*16 chunks per group",
          "s_lshl_b32 s90, s[sgprLoopCounterL], 8",
          "s_mov_b32 s89, s[sgprSrdMXSA+2]", "s_add_u32 s[sgprSrdMXSA+2], s[sgprScaleGroupSpanMXSA], s90",
          "s_mov_b32 s91, s[sgprSrdMXSB+2]", "s_add_u32 s[sgprSrdMXSB+2], s[sgprScaleGroupSpanMXSB], s90",
          "s_mov_b32 s92, 0", f"s_mov_b32 s93, {PA}",
          "label_SP_Loop:",
          "v_add_u32 v111, s92, v107 // c", "v_cmp_gt_u32 vcc, s88, v111",
          "s_and_b64 exec, vcc, s[94:95]",
          "v_lshl_add_u32 v112, v111, 4, v109", "s_mov_b32 m0, s93",
          "buffer_load_dwordx4 v112, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // panel MXSA",
          "v_lshl_add_u32 v112, v111, 4, v110", f"s_add_u32 m0, s93, {PANEL_BYTES}",
          "buffer_load_dwordx4 v112, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // panel MXSB",
          "s_mov_b64 exec, -1",
          "s_add_u32 s92, s92, 32", "s_add_u32 s93, s93, 1024",
          "s_cmp_lt_u32 s92, s88", "s_cbranch_scc1 label_SP_Loop",
          "s_mov_b32 s[sgprSrdMXSA+2], s89", "s_mov_b32 s[sgprSrdMXSB+2], s91",
          "v_lshrrev_b32 v109, 6, v[vgprSerial] // wave", "v_and_b32 v110, 1, v109", "v_lshrrev_b32 v109, 1, v109",
          "v_and_b32 v111, 63, v[vgprSerial]", "v_lshlrev_b32 v111, 2, v111 // lane*4",
          f"v_lshl_add_u32 v107, v110, 9, v111", f"v_add_u32 v107, {PA}, v107 // MXSA LR: panel + (w%2)*512 + lane*4",
          f"v_lshl_add_u32 v108, v109, 9, v111", f"v_add_u32 v108, {PB}, v108 // MXSB LR: panel + (w/2)*512 + lane*4"]
S += ["s_mov_b32 s60, 0"]
PRO = N if P is None else P
for j in range(PRO):
    if j:
        S += [f"s_cmp_le_u32 s[sgprLoopCounterL], {j}", "s_cbranch_scc1 label_R_PrologueDone"]
    S += [f"/* prologue tile {j} */"] + grTile()
S += ["label_R_PrologueDone:"] + (initc if LATEC else []) + ["s_mov_b32 s61, 0"]
if SP:  # after fastpro's moved LR block (which uses s58 as a temp)
    S += [f"s_mov_b32 s58, {256 if SPNEG else 0} // panel read offset of tile 0"]
if P is None:
    S += ["s_mov_b32 s60, 0 // refill target = stage of tile 0"]
    # n <= N: everything issued; drain from r = n
    for r in range(1, N + 1):
        S += [f"s_cmp_eq_u32 s[sgprLoopCounterL], {r}", f"s_cbranch_scc1 label_R_D{r}"]
    S += ["/* n > N: tile 0 */"] + body((N - 1) * LPT, False)
    S += [f"s_sub_u32 s59, s[sgprLoopCounterL], {N} // steady iterations (refill)"]
    S += ["label_R_Main:"] + body((N - 2) * LPT, True)
    S += ["s_sub_u32 s59, s59, 1", "s_cmp_eq_u32 s59, 0", "s_cbranch_scc0 label_R_Main",
          f"s_branch label_R_D{N - 1}"]
    DR = N
else:
    # s60 already points at stage P (the next write stage)
    for r in range(1, P + 1):
        S += [f"s_cmp_eq_u32 s[sgprLoopCounterL], {r}", f"s_cbranch_scc1 label_R_D{r}"]
    S += [f"s_sub_u32 s59, s[sgprLoopCounterL], {P} // steady iterations (issue tile i+P)"]
    S += ["label_R_Main:"] + body((P - 1) * LPT, True)
    S += ["s_sub_u32 s59, s59, 1", "s_cmp_eq_u32 s59, 0", "s_cbranch_scc0 label_R_Main",
          f"s_branch label_R_D{P}"]
    DR = P
for r in range(DR, 0, -1):
    S += [f"label_R_D{r}:"] + body((r - 1) * LPT, False)
S += ["s_branch label_SkipToEnd", "/* ===== end t128 ring hack ===== */"]

ins = idx(lambda l: "K < DepthU? skip prefetch GR to initC" in l)
L[ins:ins] = S
txt = "\n".join(L)
lds = N * STAGE + (2 * PANEL_BYTES if SP else 0)
txt, a = re.subn(r"(\.amdhsa_group_segment_fixed_size )\d+", rf"\g<1>{lds}", txt)
txt, b = re.subn(r"(\.group_segment_fixed_size:\s+)\d+", rf"\g<1>{lds}", txt)
assert a == b == 1
open(dst, "w").write(txt)
print(f"{dst}: ring N={N}{' NEG' if NEG else ''} lds={lds} inserted {len(S)} lines")
