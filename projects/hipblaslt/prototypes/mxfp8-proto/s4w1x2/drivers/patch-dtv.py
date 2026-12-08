# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""s4096: FlyDSL-style schedule for the 2-wave MT32x32x256 MXFP8 subtile kernel (asm prototype).

Base: same 2-wave kernel as patch_ring_w2.py (k/w2n4.s: MIWaveTile [1,2], MIWaveGroup [2,1], each wave owns
16 weight rows = hipBLASLt A rows, all 32 tokens). Specialized to n = 5 K-tiles (K = 1280, whole tile per
workgroup, no split): if LoopCounterL != 5 the stock pipeline runs unchanged (label_DV_Fallback).

Usage: patch_dtv_w2.py <stock.s> <out.s> <mode>
  mode = "d<P>" [+ "o"] [+ "neg1"]
  d<P>  A (weights) preshuffled COL16_4R16 (aiter shuffle_weight(W,(16,16))) loaded straight to VGPRs (FlyDSL
        bd<P>): per wave and K-tile 4 coalesced dwordx4 loads into its own 16-register buffer (5 buffers,
        v[128:207]), lane offset 16*K*wave + 256*(lane/16) + 16*(lane%16), imm 0/1024/2048/3072, SRD +4096 per
        K-tile. Issue order as FlyDSL: A(0..P-1), then B + scales of all 5 K-tiles into 5 LDS stages (the
        whole K fits: no stage reuse, no WAR barrier), then before tile i's wait A(i+P). B and the scales
        keep the stock LDS DTL loads (verbatim, m0 = stock base + stage*20480).
  Per tile i: s_waitcnt vmcnt(exact: loads issued after the last load tile i needs), s_barrier (both waves'
  B/scale loads landed), local-read B (8) + 2 scales, lgkmcnt(0), 4 MFMAs with A from registers.
  neg1: A K-halves swapped (must fail).
Weights must be bound preshuffled (layout_replay.py feature p); row-major weights give wrong results.
"""
import re, sys

src, dst, MODE = sys.argv[1:4]
m = re.fullmatch(r"d(\d)(neg1)?((?:l|W|N|f|g|z|e|h|r|i|a|m|Z|F|b)*)", MODE)
assert m, MODE
P, NEG = int(m.group(1)), bool(m.group(2))
# l: lean epilogue at label_SkipToEnd for a whole tile (guards as patch_tail_dp w: no tail, LocalStart 0,
#    LocalEnd = ItersPerTile, ArgType 0, beta 0, activation 0, no SAV, no bias, 32-multiple sizes): each lane
#    holds 4 consecutive weight rows m = 32*wg0 + 16*wave + 4*(lane/16) + r for token n = lane%16 (+16 for the
#    second MFMA tile), D col-major (m + n*StrideD1J): BF16 of alpha'*acc + 0.0 as 2 x 8-byte stores per lane,
#    no LDS/permute, then the stock persistent-loop close (label_GW_End_1).
# W: lean path poisons the output (debug: fails iff the lean path ran). N: accumulators rotated (must fail).
LEAN, LPOISON, LNEG = "l" in m.group(3) or "W" in m.group(3), "W" in m.group(3), "N" in m.group(3)
# f (needs l): specialized prologue. At label_common_kernel_entry, after the kernarg wait, guard on this launch
#    (ArgType 0, one GEMM, SizeI 4096, SizeJ 32, batch 1, K 1280, StrideA0I/StrideB1J 1280, StrideD1J 4096,
#    beta 0, ItersPerTile 5, StreamK grid = tiles = 128 = launched WGs, WGM word 0x40010001: tile = WG id, no
#    XCC remap), then compute only what the schedule and the lean store read: wg0 = WG id, SrdA/B/MXSA/MXSB,
#    scale group span, LDS write bases, and the stock per-lane GR/LR offset code (copied verbatim), and jump
#    into the schedule. Any guard failure runs the unmodified generic code. After the lean store the persistent
#    loop closes immediately (PersistentIteration = End = 0).
# g (with f): strict build: a fallback (any guard failing) traps (s_trap 2), to prove every wave took the fast path.
FAST, STRICT = "f" in m.group(3), "g" in m.group(3)
assert not FAST or LEAN
# e (with f): early setup. The per-lane GR/LR/scale offset code and the LDS write bases do not depend on kernargs
#    once the strides are guarded constants (StrideA0I = StrideB1J = 1280, scale group span 1280): run them before
#    the kernarg wait (temps s92-s95 instead of the stock s56/s57, which hold internal args until the guards),
#    then wait, check all guards with one xor/or accumulation and a single branch, build the SRDs, jump.
EARLY = "e" in m.group(3)
assert not EARLY or FAST
# h (with f, e): fast-path lean epilogue with everything hoisted: the epilogue kernargs (scaleA/B, SAV, bias,
#    activation type) are loaded with the entry kernarg wait and guarded there (all zero), SrdD (s60-s63, the
#    unused stock swap registers) and the per-lane store offset (v209, StrideD1J guarded 4096) are built in the
#    prologue; after the last MFMA the fast path only reads the accumulators, scales by alpha (scaleA/B absent),
#    adds +0.0, converts and stores (as l), then s_endpgm. s74 = 1 marks the fast path.
HOISTF = "h" in m.group(3)
# r: LDS-read prefetch: B and scale registers double-buffered (buffer 1 = v[212:243], scales v244/v245, acc moved
#    to v248); per tile: lgkmcnt(0), MFMAs of tile i, then wait + barrier + local reads of tile i+1 into the other
#    buffer, so the LDS read latency overlaps the MFMAs (FlyDSL issues the next tile's ds_reads between MFMAs).
# i: interleaved issue order A(0), BS(0), A(1), BS(1), ... (first P tiles), then the remaining B/scale tiles.
LRPF, INTER = "r" in m.group(3), "i" in m.group(3)
# a (with e): the fast path issues the first P weight tiles right after the kernarg wait (SrdA bounded by
#    SizeI*StrideA0I, lane offset computed before the wait), before checking the guards; joins the schedule after
#    the A(0..P-1) issue (same outstanding loads on both paths). A failing guard only leaves harmless in-bounds
#    loads into unused registers before the generic code.
# m: scale loads exec-masked to the lanes that carry the tile's scales (wave 0, lanes 0-15: 256 B per tensor);
#    the other lanes' offsets are out of the 256-B SRD range anyway. Wave 1 issues them with exec = 0, so both
#    waves still count 6 loads per tile in vmcnt.
AEARLY, SMASK = "a" in m.group(3), "m" in m.group(3)
assert not AEARLY or (EARLY and not INTER)
assert not HOISTF or EARLY
# z: debug state dump at label_FPW_Sched (both the generic and the fast path reach it): WGs 0..31 write SGPRs and
#    v0, v7, v8, v10, v12, v13, v15, v16 into D (4 KiB per wave) and end. Output is not a GEMM result.
DUMP = "z" in m.group(3)
DS = [2, 3, 4, 5, 8, 12, 13, 14, 15, 19, 28, 30, 32, 34, 38, 56, 64, 65, 66, 68, 69] + list(range(76, 88))
DV = [0, 7, 8, 10, 12, 13, 15, 16]
NT = 5
assert 1 <= P <= NT
L = open(src).read().split("\n")
STAGE = 20480
ABUF = 128          # A register buffers v[128 + 16*t : +15]
VOFF = ABUF + 16 * NT   # v208: DTV lane offset
ACC = 212
if "r" in MODE:
    ACC = 248


def idx(pred, start=0):
    for i in range(start, len(L)):
        if pred(L[i]):
            return i
    raise SystemExit(f"pattern not found after {start}")


head = "\n".join(L[:400])
assert "MIWT1_2" in head and "WG32_4_1" in head and "MT32x32x256" in head
assert any("s_add_u32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], 20480" in l for l in L)
pre = idx(lambda l: "/* PRELOOP start */" in l)
grEnd = idx(lambda l: "scaleMXSB: DTL b128 load" in l, pre)
srdEnd = idx(lambda l: "s_xor_b32 s[sgprLocalWriteBaseAddrMXSB]" in l, grEnd)
gr = [l for l in L[pre:grEnd + 1] if l and not l.startswith("/*")]
srd = [l for l in L[grEnd + 1:srdEnd + 1] if l and not l.startswith("/*") and "s_xor_b32" not in l]
# keep only B + scale loads (drop the A DTL loads and their m0 lines) and the B/MXSA/MXSB SRD advances
bs = []
i = 0
while i < len(gr):
    l = gr[i]
    if l.startswith("s_add_u32 m0, s[sgprLocalWriteBaseAddrA]"):
        assert "sgprSrdA:" in gr[i + 1], gr[i + 1]
        i += 2
        continue
    l = re.sub(r"s_add_u32 m0, s\[sgprLocalWriteBaseAddrB\], (\d+)", r"s_add_u32 m0, s99, \1", l)
    l = re.sub(r"s_mov_b32 m0, s\[sgprLocalWriteBaseAddr(MXS[AB])\]", r"s_add_u32 m0, s[sgprLocalWriteBaseAddr\1], s96", l)
    bs.append(l.replace(", s13 offen", ", s56 offen"))
    i += 1
assert sum("buffer_load" in l for l in bs) == 6, bs
srdBS = [l for l in srd if "sgprSrdA" not in l]
assert len(srdBS) == 6, srdBS

nll = idx(lambda l: "/* NLL_C0 start */" in l)
nllEnd = idx(lambda l: "/* NLL_C0 end */" in l, nll)
mfma = [l for l in L[nll:nllEnd] if l.startswith("v_mfma")]
assert len(mfma) == 4 and all("v26, v76" in l for l in mfma), mfma
ic = idx(lambda l: l.startswith("label_SkipPreloopGR:"))
initc = [l for l in L[ic:ic + 40] if l.startswith("v_accvgpr_write")][:8]


BMAP = {36: 212, 44: 220, 52: 228, 60: 236}


def mf(t, buf=0):
    o=[]
    for j in range(4):
        half=(j//2) != NEG; ar=ABUF+16*t+8*half
        br=(212 if buf else 36)+8*j
        sa,sb=(244,245) if buf else (18,68)
        ac='0:3' if j%2==0 else '4:7'
        o.append(f'v_mfma_scale_f32_16x16x128_f8f6f4 acc[{ac}], v[{ar}:{ar+7}], v[{br}:{br+7}], acc[{ac}], v{sa}, v{sb} op_sel:[0,{j%2}] op_sel_hi:[{j//2},{j//2}] cbsz:0 blgp:0')
    return o


issued = []  # (tag, count)


def dtv(t):
    issued.append((("A", t), 4))
    r = ABUF + 16 * t
    return [f"/* DTV A tile {t} -> v[{r}:{r + 15}] */"] + \
           [f"buffer_load_dwordx4 v[{r + 4 * q}:{r + 4 * q + 3}], v{VOFF}, s[sgprSrdA:sgprSrdA+3], 0 offen offset:{1024 * q} nt"
            for q in range(4)] + ["s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096", "s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0"]


def bsTile(t):
    issued.append((("BS", t), 6))
    body = []
    for l in bs:
        if SMASK and re.match(r"buffer_load_dwordx4 v1[25], s\[sgprSrdMXS", l):
            body += ["s_mov_b64 exec, s[58:59] // m: scale lanes only", l, "s_mov_b64 exec, -1"]
        else:
            body.append(l)
    return [f"/* B + scales tile {t} -> stage {t} */", f"s_mov_b32 s96, {t * STAGE}",
            "s_add_u32 s99, s[sgprLocalWriteBaseAddrB], s96 // stage B base"] + body + srdBS


def wait_for(t):
    pos, last = 0, 0
    for tag, c in issued:
        pos += c
        if tag in (("A", t), ("BS", t)):
            last = pos
    return min(63, pos - last)


def lr(t, buf=0):
    out = [f"s_mov_b32 s96, {t * STAGE}"]
    b0 = 212 if buf else 36
    out += [f"v_add_u32 v{100 + i}, s96, v{r} // stage LR base" for i, r in ((2, 15), (3, 17), (4, 21), (5, 24))]
    for j, off in enumerate((0, 2048, 4096, 6144)):
        out += [f"ds_read_b128 v[{b0 + 8 * j}:{b0 + 3 + 8 * j}], v102 offset:{off}",
                f"ds_read_b128 v[{b0 + 4 + 8 * j}:{b0 + 7 + 8 * j}], v103 offset:{off}"]
    out += [f"ds_read_b32 v{244 if buf else 18}, v104 offset:0 // MXSA", f"ds_read_b32 v{245 if buf else 68}, v105 offset:0 // MXSB"]
    return out


S = [f"/* ===== s4096 FlyDSL-style schedule: {MODE} ===== */",
     "s_mov_b32 s56, s13 // generated B soffset", f"s_cmp_eq_u32 s[sgprLoopCounterL], {NT}", "s_cbranch_scc0 label_DV_Fallback"]
S += (["s_mov_b32 s90, 0 // generic path"] if HOISTF else []) + ["label_FPW_Sched:"]
if DUMP:
    S += ["s_cmp_lt_u32 s[sgprWorkGroup0], 32", "s_cbranch_scc0 label_DZ_End",
          "v_lshrrev_b32 v201, 6, v[vgprSerial]", "s_lshl_b32 s90, s[sgprWorkGroup0], 13 // wg * 8 KiB",
          "v_lshl_add_u32 v201, v201, 12, s90 // + wave * 4 KiB", "v_and_b32 v202, 63, v[vgprSerial]",
          "v_lshl_add_u32 v202, v202, 2, v201 // + lane*4", "s_mov_b64 s[92:93], s[sgprAddressD:sgprAddressD+1]",
          "s_mov_b32 s94, 0x80000000", "s_mov_b32 s95, Srd127_96", "s_mov_b64 s[90:91], exec", "s_mov_b64 exec, 1"]
    for i, r in enumerate(DS):
        S += [f"v_mov_b32 v200, s{r}", f"buffer_store_dword v200, v201, s[92:95], 0 offen offset:{4 * i}"]
    S += ["s_mov_b64 exec, s[90:91]"]
    for j, r in enumerate(DV):
        S += [f"buffer_store_dword v{r}, v202, s[92:95], 0 offen offset:{256 * (j + 1)}"]
    S += ["s_waitcnt vmcnt(0)", "label_DZ_End:", "s_endpgm"]
S += initc
S += ["/* DTV setup: lane offset 16*K*wave + 256*(lane/16) + 16*(lane%16); wide num_records */",
      "s_mov_b32 s[sgprSrdA+2], 0x10000000",
      f"v_lshrrev_b32 v{VOFF}, 6, v[vgprSerial]", "s_lshl_b32 s96, s[sgprStrideA0I], 4 // 16*K",
      f"v_mul_lo_u32 v{VOFF}, s96, v{VOFF}", "v_and_b32 v100, 63, v[vgprSerial]", "v_lshrrev_b32 v101, 4, v100",
      "v_lshlrev_b32 v101, 8, v101", "v_and_b32 v100, 15, v100", "v_lshlrev_b32 v100, 4, v100",
      f"v_add3_u32 v{VOFF}, v{VOFF}, v100, v101"]
if INTER:
    for t in range(NT):
        if t < P:
            S += dtv(t)
        S += bsTile(t)
else:
    for t in range(P):
        S += dtv(t)
    if AEARLY:
        S += ["label_FPW_AfterA:"]
    if "Z" in m.group(3):  # debug: dump SrdA, v208 and the first A tile registers after the A(0..P-1) issue
        S += ["s_waitcnt vmcnt(0)", "s_cmp_lt_u32 s[sgprWorkGroup0], 32", "s_cbranch_scc0 label_DZ2_End",
              "v_lshrrev_b32 v201, 6, v[vgprSerial]", "s_lshl_b32 s90, s[sgprWorkGroup0], 13",
              "v_lshl_add_u32 v201, v201, 12, s90", "v_and_b32 v202, 63, v[vgprSerial]", "v_lshl_add_u32 v202, v202, 2, v201",
              "s_mov_b64 s[92:93], s[sgprAddressD:sgprAddressD+1]", "s_mov_b32 s94, 0x80000000", "s_mov_b32 s95, Srd127_96",
              "s_mov_b64 s[90:91], exec", "s_mov_b64 exec, 1"]
        for i, r in enumerate([12, 13, 14, 15]):
            S += [f"v_mov_b32 v200, s{r}", f"buffer_store_dword v200, v201, s[92:95], 0 offen offset:{4 * i}"]
        S += ["s_mov_b64 exec, s[90:91]"]
        for j, r in enumerate([208, 128, 129, 132, 136, 144, 160, 175]):
            S += [f"buffer_store_dword v{r}, v202, s[92:95], 0 offen offset:{256 * (j + 1)}"]
        S += ["s_waitcnt vmcnt(0)", "label_DZ2_End:", "s_endpgm"]
    if SMASK:
        S += ["v_lshrrev_b32 v100, 6, v[vgprSerial]", "s_nop 1", "v_readfirstlane_b32 s58, v100",
              "s_cmp_eq_u32 s58, 0", "s_cselect_b32 s58, 0xffff, 0 // m: wave 0 lanes 0-15", "s_mov_b32 s59, 0"]
    for t in range(NT):
        S += bsTile(t)


def waitlr(t):
    return [f"/* tile {t} */", f"s_waitcnt vmcnt({wait_for(t)}) // own A + B/scale loads of tile {t}",
            f"s_barrier // both waves' B/scale loads of tile {t}"]


if LRPF:
    if P < NT:
        S += dtv(P)
    S += waitlr(0) + lr(0, 0)
    for t in range(NT):
        S += ["s_waitcnt lgkmcnt(0) // local reads of tile %d" % t] + mf(t, t % 2)
        if t + 1 < NT:
            if t + 1 + P < NT:
                S += dtv(t + 1 + P)
            S += waitlr(t + 1) + lr(t + 1, (t + 1) % 2)
    S += ["s_nop 7", "s_nop 7"]
else:
    for t in range(NT):
        if t + P < NT:
            S += dtv(t + P)
        S += waitlr(t)
        S += lr(t) + ["s_waitcnt lgkmcnt(0)"] + mf(t) + ["s_nop 7", "s_nop 7 // WAR: MFMA source reads before next LR"]
if HOISTF:
    S += ["s_nop 3 // MFMA result -> accvgpr read", "s_cmp_eq_u32 s90, 1", "s_cbranch_scc0 label_SkipToEnd",
          "/* fast-path lean epilogue (hoisted setup) */"]
    S += [f"v_accvgpr_read_b32 v{24 + r}, acc{(r + 1) % 8 if LNEG else r}" for r in range(8)]
    S += [f"v_pk_mul_f32 v[{24 + k}:{25 + k}], s[sgprAlpha:sgprAlpha+1], v[{24 + k}:{25 + k}] op_sel_hi:[0,1,1] // *= alpha"
          for k in range(0, 8, 2)]
    for k in range(8):
        S += [f"v_add_f32 v{24 + k}, 0, v{24 + k} // + 0.0 (as the stock bias add)"]
        if LPOISON:
            S += [f"v_mov_b32 v{24 + k}, 0x7fc00000 // debug W"]
    S += [f"v_cvt_pk_bf16_f32 v{32 + j}, v{24 + 2 * j}, v{25 + 2 * j}" for j in range(4)]
    S += ["buffer_store_dwordx2 v[32:33], v209, s[60:63], 0 offen offset:0 nt // tokens 0-15",
          "s_add_u32 s60, s60, 131072 // + 16 tokens * 4096 * 2 B", "s_addc_u32 s61, s61, 0",
          "buffer_store_dwordx2 v[34:35], v209, s[60:63], 0 offen offset:0 nt // tokens 16-31", "s_endpgm"]
S += ["s_branch label_SkipToEnd", "/* ===== end s4096 schedule ===== */", "label_DV_Fallback:"]

ste = idx(lambda l: l.startswith("label_SkipToEnd:"), pre)
for l in L[pre:ste]:
    c = l.split("//")[0]
    assert not re.search(r"\bv10[0-5]\b|\bs9[6-9]\b|s\[9[6-9]", c), l
    for r in re.findall(r"\bv(\d+)\b", c):
        assert int(r) < 128, l
ins = idx(lambda l: "K < DepthU? skip prefetch GR to initC" in l)
if FAST:
    fast_srds={'A':'12','B':'76','MXSA':'80','MXSB':'84'}
    S=[re.sub(r'sgprSrd(A|B|MXSA|MXSB)\b',lambda m:fast_srds[m.group(1)],l) for l in S]
L[ins:ins] = S
if LEAN:
    ste2 = idx(lambda l: l.startswith("label_SkipToEnd:"))
    mm = re.match(r"s_and_b32 s\[sgprLoopCounterL\], (\d+), s\[sgprSizesSum\+0\]", L[ste2 + 3])
    assert mm, L[ste2:ste2 + 4]
    DUm1 = int(mm.group(1))
    assert any(l.startswith(".set sgprSrdD, 40") for l in L)
    W = ["// ---- s4096 l: whole-tile lean epilogue (2-wave tile) ----"]
    a = W.append
    for c in (f"s_and_b32 s73, {DUm1}, s[sgprSizesSum+0]", "s_cmp_eq_u32 s73, 0", "s_cbranch_scc0 label_LW_Skip",
              "s_cmp_eq_u32 s[sgprStreamKLocalStart], 0", "s_cbranch_scc0 label_LW_Skip",
              f"s_cmp_eq_u32 s[sgprStreamKLocalEnd], {NT}", "s_cbranch_scc0 label_LW_Skip",
              "s_and_b32 s76, s[sgprArgType], 0xff", "s_cmp_eq_u32 s76, 0", "s_cbranch_scc0 label_LW_Skip",
              "s_load_dwordx8 s[60:67], s[sgprKernArgAddress:sgprKernArgAddress+1], 160",
              "s_mov_b32 s96, 0 // generated ABI has no activation argument",
              "s_waitcnt lgkmcnt(0)", "s_cmpk_eq_u32 s[sgprBeta], 0", "s_cbranch_scc0 label_LW_Skip",
              "s_cmp_eq_u32 s96, 0", "s_cbranch_scc0 label_LW_Skip", "s_cmp_eq_u64 s[64:65], 0", "s_cbranch_scc0 label_LW_Skip",
              "s_cmp_eq_u64 s[66:67], 0", "s_cbranch_scc0 label_LW_Skip",
              "s_and_b32 s73, 31, s[sgprSizeI]", "s_cmp_eq_u32 s73, 0", "s_cbranch_scc0 label_LW_Skip",
              "s_and_b32 s73, 31, s[sgprSizeJ]", "s_cmp_eq_u32 s73, 0", "s_cbranch_scc0 label_LW_Skip",
              "s_mov_b32 s74, 1.0", "s_cmp_eq_u64 s[60:61], 0", "s_cbranch_scc1 label_LW_KSA", "s_load_dword s74, s[60:61], 0",
              "label_LW_KSA:", "s_mov_b32 s75, 1.0", "s_cmp_eq_u64 s[62:63], 0", "s_cbranch_scc1 label_LW_KSB",
              "s_load_dword s75, s[62:63], 0", "label_LW_KSB:",
              "s_mov_b64 s[12:13], s[sgprAddressD:sgprAddressD+1]", "s_mov_b32 s14, BufferOOB", "s_mov_b32 s15, Srd127_96",
              "s_mul_i32 s58, MT1, s[sgprWorkGroup1]", "s_mul_hi_u32 s57, s58, s[sgprStrideD1J]", "s_mul_i32 s56, s58, s[sgprStrideD1J]",
              "s_lshl_b64 s[56:57], s[56:57], 1", "s_add_u32 s12, s12, s56", "s_addc_u32 s13, s13, s57",
              "s_mul_hi_u32 s57, s[sgprWorkGroup2], s[sgprStrideDK]", "s_mul_i32 s56, s[sgprWorkGroup2], s[sgprStrideDK]",
              "s_lshl_b64 s[56:57], s[56:57], 1", "s_add_u32 s12, s12, s56", "s_addc_u32 s13, s13, s57",
              "v_and_b32 v20, 15, v[vgprSerial]", "v_mul_lo_u32 v20, v20, s[sgprStrideD1J] // n * StrideD1J",
              "v_and_b32 v21, 63, v[vgprSerial]", "v_lshrrev_b32 v21, 4, v21", "v_lshlrev_b32 v21, 2, v21 // 4*(lane/16)",
              "v_lshrrev_b32 v22, 6, v[vgprSerial]", "v_lshl_add_u32 v21, v22, 4, v21 // + 16*wave",
              "s_lshl_b32 s56, s[sgprWorkGroup0], 5", "v_add_u32 v21, s56, v21 // + 32*wg0",
              "v_add_lshl_u32 v20, v20, v21, 1 // byte offset of (m, n)"):
        a(c)
    for r in range(8):
        a(f"v_accvgpr_read_b32 v{24 + r}, acc{(r + 1) % 8 if LNEG else r}")
    for c in ("s_waitcnt lgkmcnt(0)", "v_mov_b32 v22, s[sgprAlpha]", "v_mul_f32 v22, v22, s74", "v_mul_f32 v22, v22, s75",
              "s_nop 0", "v_readfirstlane_b32 s74, v22", "s_mov_b32 s75, 0"):
        a(c)
    for k in range(0, 8, 2):
        a(f"v_pk_mul_f32 v[{24 + k}:{25 + k}], s[74:75], v[{24 + k}:{25 + k}] op_sel_hi:[0,1,1] // *= alpha")
    for k in range(8):
        a(f"v_add_f32 v{24 + k}, 0, v{24 + k} // + 0.0 (as the stock bias add)")
        if LPOISON:
            a(f"v_mov_b32 v{24 + k}, 0x7fc00000 // debug W")
    for j in range(4):
        a(f"v_cvt_pk_bf16_f32 v{32 + j}, v{24 + 2 * j}, v{25 + 2 * j}")
    a("buffer_store_dwordx2 v[32:33], v20, s[12:15], 0 offen offset:0 nt // tokens 0-15")
    a("s_lshl_b32 s76, s[sgprStrideD1J], 5 // 16 tokens * 2 B")
    a("s_add_u32 s12, s12, s76")
    a("s_addc_u32 s13, s13, 0")
    a("buffer_store_dwordx2 v[34:35], v20, s[12:15], 0 offen offset:0 nt // tokens 16-31")
    a("s_mov_b32 s62, s[sgprAlpha]")
    a("s_branch label_GW_End_1")
    a("label_LW_Skip:")
    L[ste2 + 1:ste2 + 1] = W
if FAST:
    g0 = idx(lambda l: "/* GR Offset Calculation for Subtile Based Tiling */" in l)
    g1 = idx(lambda l: l.startswith("s_mul_i32 s13, 0x10, s[sgprStrideB1J]"), g0)
    r0 = idx(lambda l: "/* LR Offset Calculation for Subtile Based Tiling */" in l, g1)
    r1 = idx(lambda l: l.startswith("v_xor_b32 v22, v21, v22"), r0)
    assert g1 + 1 == r0
    seg = [re.sub(r"\bs14\b", "s57", re.sub(r"\bs13\b", "s56", l)) for l in L[g0:r1 + 1] if l.strip() and not l.startswith("//")]
    for l in seg:
        c = l.split("//")[0]
        assert not re.search(r"\bs(?!57\b|56\b)\d+\b", c.replace("s[sgpr", "")), l  # only s56/s57 temps + named
    ent = idx(lambda l: l.startswith("label_common_kernel_entry:"))
    fb = "label_FPW_Fallback"

    def guard(reg, val):
        return [f"s_cmp_eq_u32 {reg}, {val}", f"s_cbranch_scc0 {fb}"]
    F = ["/* ===== s4096 f: specialized prologue (launch-guarded fast path) ===== */", "s_waitcnt lgkmcnt(0) // kernargs"]
    for reg, val in (("s57", 0), ("s56", 1), ("s16", 4096), ("s17", 32), ("s18", 1), ("s19", 1280), ("s28", 1280),
                     ("s32", 1280), ("s52", 4096), ("s45", 0), ("s38", 5), ("s41", 5), ("s42", 128), ("s43", 128),
                     ("s59", 128), ("s7", "0x40010001")):
        F += guard(reg, val)
    F += ["s_mov_b32 s[sgprWorkGroup0], s13 // tile = WG id (grid = tiles, WGM 1, no XCC remap)",
          "s_mov_b32 s[sgprWorkGroup1], 0", "s_mov_b32 s[sgprWorkGroup2], 0", "s_mov_b32 s[sgprArgType], 0",
          "s_mov_b32 s[sgprStreamKLocalStart], 0", "s_mov_b32 s[sgprStreamKLocalEnd], s[sgprItersPerTile]",
          "s_mov_b32 s[sgprPersistentIteration], 0", "s_mov_b32 s[sgprPersistentIterationEnd], 0",
          f"s_mov_b32 s[sgprLoopCounterL], {NT}", "v_mov_b32 v[vgprSerial], v0",
          "// scale group span = roundUp(ceil(K/32), 8) / 8 * 256 (stock formula)",
          "s_add_u32 s[sgprStridesMXSA], s[sgprSizesSum], 31", "s_lshr_b32 s[sgprStridesMXSA], s[sgprStridesMXSA], 5",
          "s_add_u32 s[sgprStridesMXSA], s[sgprStridesMXSA], 7", "s_lshr_b32 s[sgprStridesMXSA], s[sgprStridesMXSA], 3",
          "s_lshl_b32 s[sgprStridesMXSA], s[sgprStridesMXSA], 8", "s_mov_b32 s[sgprStridesMXSB], s[sgprStridesMXSA]",
          "// SrdA = AddressA + wg0*32*StrideA0I (weights; DTV widens num_records)",
          "s_lshl_b32 s56, s[sgprWorkGroup0], 5", "s_mul_hi_u32 s57, s56, s[sgprStrideA0I]", "s_mul_i32 s56, s56, s[sgprStrideA0I]",
          "s_add_u32 s[sgprSrdA+0], s[sgprAddressA+0], s56", "s_addc_u32 s[sgprSrdA+1], s[sgprAddressA+1], s57",
          "s_mov_b32 s[sgprSrdA+2], 0x10000000", "s_mov_b32 s[sgprSrdA+3], Srd127_96",
          "// SrdB = AddressB (one token tile), num_records = 31*StrideB1J + 256",
          "s_mov_b64 s[sgprSrdB:sgprSrdB+1], s[sgprAddressB:sgprAddressB+1]", "s_mul_i32 s56, 31, s[sgprStrideB1J]",
          "s_add_u32 s[sgprSrdB+2], s56, 256", "s_mov_b32 s[sgprSrdB+3], Srd127_96",
          "// SrdMXSA = AddressMXSA + wg0*span, num_records 256; SrdMXSB = AddressMXSB, 256",
          "s_mul_i32 s56, s[sgprWorkGroup0], s[sgprStridesMXSA]",
          "s_add_u32 s[sgprSrdMXSA+0], s[sgprAddressMXSA+0], s56", "s_addc_u32 s[sgprSrdMXSA+1], s[sgprAddressMXSA+1], 0",
          "s_mov_b32 s[sgprSrdMXSA+2], 256", "s_mov_b32 s[sgprSrdMXSA+3], Srd127_96",
          "s_mov_b64 s[sgprSrdMXSB:sgprSrdMXSB+1], s[sgprAddressMXSB:sgprAddressMXSB+1]",
          "s_mov_b32 s[sgprSrdMXSB+2], 256", "s_mov_b32 s[sgprSrdMXSB+3], Srd127_96",
          "// LDS write bases: wave*1024 + 0x2000 (B), 0x4000 (MXSA), 0x4800 (MXSB)",
          "v_lshrrev_b32 v1, 6, v[vgprSerial]", "s_nop 1 // VALU write -> readfirstlane hazard (stock: Wait for VGPR)", "v_readfirstlane_b32 s56, v1", "s_lshl_b32 s56, s56, 10",
          "s_add_u32 s[sgprLocalWriteBaseAddrB], s56, 0x2000", "s_add_u32 s[sgprLocalWriteBaseAddrMXSA], s56, 0x4000",
          "s_add_u32 s[sgprLocalWriteBaseAddrMXSB], s56, 0x4800",
          "// stock per-lane GR / LR / scale offsets (verbatim)"] + seg + ["s_mov_b32 s56, 20480 // B soffset after generated LR temps", "s_branch label_FPW_Sched"]
    F += [f"{fb}:"] + (["s_trap 2 // strict: fast path not taken"] if STRICT else [])
    if EARLY:
        segE = []
        for l in seg:
            l = l.replace("s[sgprStrideA0I]", "s92").replace("s[sgprStrideB1J]", "s92")
            l = l.replace("s[sgprScaleGroupSpanMXSA]", "s92").replace("s[sgprScaleGroupSpanMXSB]", "s92")
            l = re.sub(r"\bs57\b", "s94", l)
            l = re.sub(r"\bs56\b", "s95", l)
            assert "sgpr" not in l.split("//")[0] or "vgprSerial" in l, l
            segE.append(l)
        GV = (("s57", 0), ("s56", 1), ("s16", 4096), ("s17", 32), ("s18", 1), ("s19", 1280), ("s28", 1280),
              ("s32", 1280), ("s52", 4096), ("s45", 0), ("s38", 5), ("s41", 5), ("s42", 128), ("s43", 128),
              ("s59", 128), ("s7", "0x40010001")) + ((("s59", 129),) if "F" in m.group(3) else ())  # F: force the fallback (test)
        # b (with a): only the weight lane offset before the kernarg wait; the rest of the per-lane setup runs
        #    after the first weight tiles are issued (under their latency).
        LATE = "b" in m.group(3)
        assert not LATE or AEARLY
        F = ["/* ===== s4096 fe: specialized prologue, early per-lane setup (launch-guarded fast path) ===== */",
             "s_mov_b32 s92, 1280 // guarded StrideA0I = StrideB1J = scale group span",
             "v_mov_b32 v[vgprSerial], v0", "/*SETUP*/",
             "v_lshrrev_b32 v1, 6, v[vgprSerial]", "s_nop 1 // VALU write -> readfirstlane hazard",
             "v_readfirstlane_b32 s93, v1", "s_lshl_b32 s93, s93, 10",
             "s_add_u32 s[sgprLocalWriteBaseAddrB], s93, 0x2000", "s_add_u32 s[sgprLocalWriteBaseAddrMXSA], s93, 0x4000",
             "s_add_u32 s[sgprLocalWriteBaseAddrMXSB], s93, 0x4800",
             "// stock per-lane GR / LR / scale offsets with guarded constant strides (before the kernarg wait)"] + segE
        if HOISTF:
            F[1:1] = ["s_load_dwordx8 s[76:83], s[sgprKernArgAddress:sgprKernArgAddress+1], 160 // h: scaleA/B, SAV, bias",
                      "s_mov_b32 s73, 0 // generated ABI has no activation argument"]
            F += ["// h: store offset ((lane%16)*4096 + 32*wg + 16*wave + 4*(lane/16)) * 2 (StrideD1J guarded 4096)",
                  "v_and_b32 v209, 15, v[vgprSerial]", "v_lshlrev_b32 v209, 12, v209",
                  "v_and_b32 v210, 63, v[vgprSerial]", "v_lshrrev_b32 v210, 4, v210", "v_lshlrev_b32 v210, 2, v210",
                  "v_lshrrev_b32 v211, 6, v[vgprSerial]", "v_lshl_add_u32 v210, v211, 4, v210",
                  "s_lshl_b32 s93, s13, 5", "v_add_u32 v210, s93, v210", "v_add_lshl_u32 v209, v209, v210, 1"]
        if LATE:
            i0 = F.index("/*SETUP*/")
            SETUP = [l.replace("s_lshl_b32 s93, s13, 5", "s_lshl_b32 s93, s[sgprWorkGroup0], 5") for l in F[i0 + 1:]]
            del F[i0:]
        else:
            F.remove("/*SETUP*/")
        if AEARLY:
            F += ["// a: DTV lane offset (16*1280*wave + 256*(lane/16) + 16*(lane%16)) before the wait",
                  f"v_lshrrev_b32 v{VOFF}, 6, v[vgprSerial]", "s_mov_b32 s93, 20480",
                  f"v_mul_lo_u32 v{VOFF}, s93, v{VOFF}", "v_and_b32 v100, 63, v[vgprSerial]", "v_lshrrev_b32 v101, 4, v100",
                  "v_lshlrev_b32 v101, 8, v101", "v_and_b32 v100, 15, v100", "v_lshlrev_b32 v100, 4, v100",
                  f"v_add3_u32 v{VOFF}, v{VOFF}, v100, v101"]
        F += ["s_waitcnt lgkmcnt(0) // kernargs", "s_mov_b32 s91, 0"]
        if AEARLY:
            F += ["s_mov_b32 s[sgprWorkGroup0], s13 // a: save WG ids before SrdA (s12-s15) overwrites s13-s15",
                  "s_mov_b32 s[sgprWorkGroup1], s14", "s_mov_b32 s[sgprWorkGroup2], s15",
                  "s_mul_i32 s94, s[sgprWorkGroup0], 40960 // a: wg * 32 * 1280", "s_add_u32 s[sgprSrdA+0], s[sgprAddressA+0], s94",
                  "s_addc_u32 s[sgprSrdA+1], s[sgprAddressA+1], 0", "s_mul_i32 s90, s[sgprSizeI], s[sgprStrideA0I]",
                  "s_sub_u32 s[sgprSrdA+2], s90, s94 // bounded by the A tensor", "s_mov_b32 s[sgprSrdA+3], Srd127_96"]
            F += ["s_nop 4 // a: SRD just written"]
            saved = list(issued)
            for t in range(P):
                F += dtv(t)
            issued[:] = saved
            if LATE:
                F += ["/* b: per-lane setup under the first weight loads */"] + SETUP
        if HOISTF:
            for k in range(76, 84):
                F += [f"s_or_b32 s91, s91, s{k} // h: no scaleA/B, SAV, bias"]
            F += ["s_or_b32 s91, s91, s73 // h: activation none"]
        for reg, val in GV:
            F += [f"s_xor_b32 s94, {reg}, {val}", "s_or_b32 s91, s91, s94"]
        F += ["s_cmp_eq_u32 s91, 0", f"s_cbranch_scc0 {fb}", "s_mov_b32 s56, 20480 // B soffset (16 rows), independent of LR temps"] + ([] if AEARLY else ["s_mov_b32 s[sgprWorkGroup0], s13"]) + [ "s_mov_b32 s[sgprWorkGroup1], 0", "s_mov_b32 s[sgprWorkGroup2], 0",
              "s_mov_b32 s[sgprArgType], 0", "s_mov_b32 s[sgprStreamKLocalStart], 0",
              "s_mov_b32 s[sgprStreamKLocalEnd], s[sgprItersPerTile]", "s_mov_b32 s[sgprPersistentIteration], 0",
              "s_mov_b32 s[sgprPersistentIterationEnd], 0", f"s_mov_b32 s[sgprLoopCounterL], {NT}",
              "s_mov_b32 s[sgprStridesMXSA], s92", "s_mov_b32 s[sgprStridesMXSB], s92",
              ] + ([] if AEARLY else ["s_mul_i32 s94, s[sgprWorkGroup0], 40960 // wg0 * 32 * 1280",
              "s_add_u32 s[sgprSrdA+0], s[sgprAddressA+0], s94", "s_addc_u32 s[sgprSrdA+1], s[sgprAddressA+1], 0",
              "s_mov_b32 s[sgprSrdA+2], 0x10000000", "s_mov_b32 s[sgprSrdA+3], Srd127_96"]) + [
              "s_mov_b64 s[sgprSrdB:sgprSrdB+1], s[sgprAddressB:sgprAddressB+1]",
              "s_mov_b32 s[sgprSrdB+2], 39936 // 31*1280 + 256", "s_mov_b32 s[sgprSrdB+3], Srd127_96",
              "s_mul_i32 s94, s[sgprWorkGroup0], 1280 // wg0 * span",
              "s_add_u32 s[sgprSrdMXSA+0], s[sgprAddressMXSA+0], s94", "s_addc_u32 s[sgprSrdMXSA+1], s[sgprAddressMXSA+1], 0",
              "s_mov_b32 s[sgprSrdMXSA+2], 256", "s_mov_b32 s[sgprSrdMXSA+3], Srd127_96",
              "s_mov_b64 s[sgprSrdMXSB:sgprSrdMXSB+1], s[sgprAddressMXSB:sgprAddressMXSB+1]",
              "s_mov_b32 s[sgprSrdMXSB+2], 256", "s_mov_b32 s[sgprSrdMXSB+3], Srd127_96",
              ] + (["s_mov_b64 s[60:61], s[sgprAddressD:sgprAddressD+1] // h: SrdD", "s_mov_b32 s62, BufferOOB",
                    "s_mov_b32 s63, Srd127_96", "s_mov_b32 s90, 1 // h: fast path (outside generated SrdB)"] if HOISTF else []) + [
              ] + (initc if AEARLY else []) + ["s_branch label_FPW_AfterA" if AEARLY else "s_branch label_FPW_Sched", f"{fb}:"] + (
              ["s_mov_b32 s13, s[sgprWorkGroup0] // a: restore WG ids for the generic code", "s_mov_b32 s14, s[sgprWorkGroup1]",
               "s_mov_b32 s15, s[sgprWorkGroup2]"] if AEARLY else []) + (["s_trap 2 // strict: fast path not taken"] if STRICT else [])
    # SRD symbols are .set later in the file (line ~1313): use their values here
    sets = {mm.group(1): mm.group(2) for mm in (re.match(r"\.set (sgprSrd(?:A|B|MXSA|MXSB)), (\d+)", l) for l in L) if mm}
    assert len(sets) == 4, sets
    sets={"sgprSrd"+k:v for k,v in fast_srds.items()}
    F = [re.sub(r"sgprSrd(A|B|MXSA|MXSB)\b", lambda q: sets["sgprSrd" + q.group(1)], l) for l in F]
    L[ent + 1:ent + 1] = F
txt = "\n".join(L)
txt = re.sub(r"(\.amdhsa_next_free_sgpr )\d+", r"\g<1>100", txt)
txt = re.sub(r"(\.sgpr_count:\s+)\d+", r"\g<1>100", txt)
lds = NT * STAGE
for pat, val in ((r"(\.amdhsa_group_segment_fixed_size )\d+", lds), (r"(\.group_segment_fixed_size:\s+)\d+", lds),
                 (r"(\.amdhsa_accum_offset )\d+", ACC), (r"(\.amdhsa_next_free_vgpr )\d+", ACC + 8),
                 (r"(\.vgpr_count:\s+)\d+", ACC + 8)):
    txt, k = re.subn(pat, rf"\g<1>{val}", txt)
    assert k == 1, pat
open(dst, "w").write(txt)
print(f"{dst}: {MODE} lds={lds} waits={[wait_for(t) for t in range(NT)]} inserted {len(S)} lines")
