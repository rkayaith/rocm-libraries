# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""s4096: N-stage LDS ring for the 2-wave MT32x32x256 MXFP8 subtile kernel (asm prototype).

Base: develop e20e1a01 TensileLite + waves lift (round5/close512 waves-tensilelite.diff), MI 16x16x128,
MIWaveTile [1,2], MIWaveGroup [2,1] (each wave: 16 weight rows x 32 tokens, FlyDSL w1x2), DU256, PGR2,
StreamK (k/w2n4.s). Stock: 2 LDS buffers of 20480 B (A 0, B 0x2000, MXSA 0x4000, MXSB 0x4800).

Usage: patch_ring_w2.py <stock.s> <out.s> ring<N>[neg1|neg2]
Per wave and K-tile: the stock PRELOOP global reads verbatim (A 4 + B 4 data DTL loads, MXSA + MXSB scale
DTL loads = 10 vmcnt), with m0 = stock LDS write base + ring stage. Schedule per tile i (stage i % N):
wait own loads of tile i (vmcnt((N-1)*10), exact in the drain), s_barrier (both waves' loads landed),
local-read the whole tile (A 4, B 8, 2 scales, into the registers the stock NLL MFMAs use), lgkmcnt(0),
s_barrier (both waves finished reading the stage), refill the stage with tile i+N, 4 MFMAs.
The stock pipeline stays as dead code; control resumes at label_SkipToEnd.
neg1: A K-halves swapped (must fail). neg2: LR one stage off (must fail).
"""
import re, sys

src, dst, MODE = sys.argv[1:4]
m = re.fullmatch(r"ring(\d)(neg1|neg2)?", MODE)
assert m, MODE
N, NEG = int(m.group(1)), m.group(2) or ""
L = open(src).read().split("\n")
STAGE = 20480
LPT = 10
assert N * STAGE <= 163840


def idx(pred, start=0):
    for i in range(start, len(L)):
        if pred(L[i]):
            return i
    raise SystemExit(f"pattern not found after {start}")


assert "MIWT1_2" in "\n".join(L[:400]) and "WG32_4_1" in "\n".join(L[:400])
assert any("s_add_u32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], 20480" in l for l in L)
pre = idx(lambda l: "/* PRELOOP start */" in l)
grEnd = idx(lambda l: "scaleMXSB: DTL b128 load" in l, pre)
srdEnd = idx(lambda l: "s_xor_b32 s[sgprLocalWriteBaseAddrMXSB]" in l, grEnd)
gr = [l for l in L[pre:grEnd + 1] if l and not l.startswith("/*")]
srd = [l for l in L[grEnd + 1:srdEnd + 1] if l and not l.startswith("/*") and "s_xor_b32" not in l]
assert sum("buffer_load" in l for l in gr) == LPT and sum(l.startswith("s_add") for l in srd) == 8, (gr, srd)


def grTile():
    out = []
    for l in gr:
        l = re.sub(r"s_add_u32 m0, s\[sgprLocalWriteBaseAddr(A|B)\], (\d+)",
                   lambda mm: f"s_add_u32 m0, s{98 if mm.group(1) == 'A' else 99}, {mm.group(2)}", l)
        l = re.sub(r"s_mov_b32 m0, s\[sgprLocalWriteBaseAddr(MXS[AB])\]",
                   r"s_add_u32 m0, s[sgprLocalWriteBaseAddr\1], s96", l)
        assert "LocalWriteBaseAddrA" not in l and "LocalWriteBaseAddrB]" not in l, l
        out.append(l)
    return ["s_add_u32 s98, s[sgprLocalWriteBaseAddrA], s96 // ring: A stage base",
            "s_add_u32 s99, s[sgprLocalWriteBaseAddrB], s96 // ring: B stage base"] + out + srd


nll = idx(lambda l: "/* NLL_C0 start */" in l)
nllEnd = idx(lambda l: "/* NLL_C0 end */" in l, nll)
mfma = [l for l in L[nll:nllEnd] if l.startswith("v_mfma")]
assert len(mfma) == 4 and all("v18, v68" in l for l in mfma), mfma
ic = idx(lambda l: l.startswith("label_SkipPreloopGR:"))
initc = [l for l in L[ic:ic + 40] if l.startswith("v_accvgpr_write")][:8]  # stock writes acc0-7 twice
assert len(initc) == 8, initc


def lr():
    regs = (3, 5, 8, 10, 13, 16)
    out = [f"v_add_u32 v{100 + i}, s96, v{r} // ring: LR base" for i, r in enumerate(regs)]
    if NEG == "neg2":
        out += [f"v_add_u32 v{100 + i}, {STAGE}, v{100 + i} // NEG2: wrong stage" for i in range(4)]
    a0, a1 = (4096, 0) if NEG == "neg1" else (0, 4096)
    out += [f"ds_read_b128 v[20:23], v100 offset:{a0}", f"ds_read_b128 v[24:27], v101 offset:{a0}",
            f"ds_read_b128 v[28:31], v100 offset:{a1}", f"ds_read_b128 v[32:35], v101 offset:{a1}"]
    for j, off in enumerate((0, 2048, 4096, 6144)):
        out += [f"ds_read_b128 v[{36 + 8 * j}:{39 + 8 * j}], v102 offset:{off}",
                f"ds_read_b128 v[{40 + 8 * j}:{43 + 8 * j}], v103 offset:{off}"]
    out += ["ds_read_b32 v18, v104 offset:0 // MXSA", "ds_read_b32 v68, v105 offset:0 // MXSB"]
    return out


ringAdv = [f"s_add_u32 s96, s96, {STAGE} // ring: next stage", f"s_cmp_eq_u32 s96, {N * STAGE}",
           "s_cselect_b32 s96, 0, s96 // ring: wrap"]


def step(vm, withGR):
    out = [f"s_waitcnt vmcnt({min(63, vm)}) // own loads of tile i landed", "s_barrier // all waves' loads of tile i"]
    out += lr() + ["s_waitcnt lgkmcnt(0) // LR done", "s_barrier // all waves done reading this stage"]
    if withGR:
        out += ["/* refill this stage with tile i+N */"] + grTile()
    out += mfma + ringAdv
    return out + ["s_nop 7", "s_nop 7 // WAR: MFMA source reads before next LR overwrite"]


S = [f"/* ===== s4096 w2 ring: {MODE} ===== */"] + initc
S += ["s_cmp_eq_u32 s[sgprLoopCounterL], 0", "s_cbranch_scc1 label_SkipToEnd", "s_mov_b32 s96, 0"]
for j in range(N):
    if j:
        S += [f"s_cmp_le_u32 s[sgprLoopCounterL], {j}", "s_cbranch_scc1 label_PP_PrologueDone"]
    S += [f"/* prologue: tile {j} */"] + grTile() + ringAdv
S += ["label_PP_PrologueDone:", "s_mov_b32 s96, 0 // ring: read from stage 0",
      f"s_cmp_le_u32 s[sgprLoopCounterL], {N}", "s_cbranch_scc1 label_PP_Drain",
      f"s_sub_u32 s97, s[sgprLoopCounterL], {N} // steady iterations"]
S += ["label_PP_Main:"] + step((N - 1) * LPT, True)
S += ["s_sub_u32 s97, s97, 1", "s_cmp_eq_u32 s97, 0", "s_cbranch_scc0 label_PP_Main"]
S += ["label_PP_Drain:", f"s_min_u32 s97, s[sgprLoopCounterL], {N} // tiles left"]
for mm in range(N - 1, 0, -1):
    S += [f"s_cmp_eq_u32 s97, {mm}", f"s_cbranch_scc1 label_PP_D{N - mm}"]
for j in range(N):
    S += [f"label_PP_D{j}:"] + step((N - 1 - j) * LPT, False)
S += ["s_branch label_SkipToEnd", "/* ===== end s4096 w2 ring ===== */"]

# registers: v100-v105 and s96-s99 must be unused by the stock code between PRELOOP and label_SkipToEnd
ste = idx(lambda l: l.startswith("label_SkipToEnd:"), pre)
for l in L[pre:ste]:
    c = l.split("//")[0]
    assert not re.search(r"\bv10[0-5]\b|\bs9[6-9]\b|s\[9[6-9]", c), l
ins = idx(lambda l: "K < DepthU? skip prefetch GR to initC" in l)
L[ins:ins] = S
txt = "\n".join(L)
lds = N * STAGE
txt, a = re.subn(r"(\.amdhsa_group_segment_fixed_size )\d+", rf"\g<1>{lds}", txt)
txt, b = re.subn(r"(\.group_segment_fixed_size:\s+)\d+", rf"\g<1>{lds}", txt)
assert a == b == 1
open(dst, "w").write(txt)
print(f"{dst}: {MODE} N={N} lds={lds} loads/tile/wave={LPT} inserted {len(S)} lines")
