# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Hack the subtile MT32x32x256 (1 wave) MXFP8 StreamK PGR2 kernel. Usage: patch_pgr.py <stock.s> <out.s> <MODE>

MODE:
  stocknb             stock kernel with every s_barrier between PRELOOP start and label_SkipToEnd removed
                      (1-wave workgroup, so barriers are semantic no-ops)
  ring<N>[opts]       replace the generated pipeline with an N-stage LDS ring; opts (combinable):
     bar   4 s_barrier per K-tile (stock PGR2 issues 4 per iteration)
     sa    scale DTL loads exec-masked to lanes 0-15 (the one 32-row group the tile needs)
     sb    scale panel preload: the WG's whole scale panel (contiguous 256 B per K-tile per tensor)
           loaded once into a separate LDS region (5 x 1 KiB loads per tensor = 20 K-tiles max);
           the loop then issues only the 16 data loads per K-tile
     neg1  negative control: A K-steps swapped     neg2  negative control: LR one ring stage off
     sbs   debug variant of sb: same panel, filled with the stock per-K-tile scale load form
           (16 lanes, stock v13/v16 offsets, soffset t*256) for 20 K-tiles
     keep, lrring  sb debug: keep the per-K-tile ring scale loads / read scales from the ring
     sbt   sb debug: no preload; the stock per-K-tile scale loads write panel slot t, LR from panel
     voff, soff  sb debug: panel offset in the VGPR address / in soffset (both read OOB zeros:
           the stock scale SRD num_records is 256 B, so the default widens it to n*256 for the preload)
     neg4  negative control (ring, scale path only): scales read from the next ring stage
     neg3  negative control (with sb): scale panel read one K-tile ahead

Ring: prologue issues min(n, N) K-tiles (n = LoopCounterL); steady loop waits for tile i
(vmcnt((N-1)*loads per tile), clamped to 63), local-reads it, refills its stage with tile i+N, runs
the 8 MFMAs; drain consumes the last min(n, N) tiles with exact vmcnt. GR instructions and MFMAs are
copied verbatim from the stock kernel; only m0/LR bases change. One stage = 18432 B (A 0, B 8192,
MXSA 0x4000, MXSB 0x4400) as in the stock kernel. The stock pipeline stays as dead code; the
section ends at label_SkipToEnd (tail loop/store unchanged).
"""
import re, sys
src, dst, MODE = sys.argv[1], sys.argv[2], sys.argv[3]
L = open(src).read().split("\n")

def idx(pred, start=0):
    for i in range(start, len(L)):
        if pred(L[i]): return i
    raise SystemExit(f"pattern not found after {start}")

def finish(txt, lds=None, sgprs=None):
    if lds is not None:
        txt, a = re.subn(r"(\.amdhsa_group_segment_fixed_size )\d+", rf"\g<1>{lds}", txt)
        txt, b = re.subn(r"(\.group_segment_fixed_size:\s+)\d+", rf"\g<1>{lds}", txt)
        assert a == b == 1
    if sgprs is not None:
        txt, a = re.subn(r"(\.amdhsa_next_free_sgpr )\d+", rf"\g<1>{sgprs}", txt)
        txt, b = re.subn(r"(\.sgpr_count:\s+)\d+", rf"\g<1>{sgprs}", txt)
        assert a == b == 1
    open(dst, "w").write(txt)

if MODE == "stocknb":
    a = idx(lambda l: "/* PRELOOP start */" in l); b = idx(lambda l: l.startswith("label_SkipToEnd:"), a)
    nb = sum(1 for l in L[a:b] if l.startswith("s_barrier"))
    L[a:b] = [l for l in L[a:b] if not l.startswith("s_barrier")]
    finish("\n".join(L)); print(f"{dst}: stocknb removed {nb} s_barrier"); sys.exit()

m = re.fullmatch(r"ring(\d)((?:bar|sa|sbs|sbt|sb|keep|lrring|voff|soff|neg1|neg2|neg3|neg4)*)", MODE)
assert m, MODE
N, opts = int(m.group(1)), m.group(2)
BAR, SA, SB, SBS = "bar" in opts, "sa" in opts, "sb" in opts, "sbs" in opts
NEG = "1" if "neg1" in opts else "2" if "neg2" in opts else ""
SBT = "sbt" in opts
KEEP, LRRING = ("keep" in opts) or SBT, "lrring" in opts   # sb debug: keep ring scale loads / read scales from ring
assert not (SA and SB)
STAGE = 18432
LPT = 16 if (SB and not KEEP) else 18             # global loads per K-tile in the loop
PANEL = N * STAGE                  # sb: MXSA panel base; MXSB panel at +5120
PANELBYTES, PANELLOADS = 5120, 5   # 20 K-tiles x 256 B per tensor

pre = idx(lambda l: "/* PRELOOP start */" in l)
grEnd = idx(lambda l: "scaleMXSB: DTL b128 load" in l, pre)
srdEnd = idx(lambda l: "s_xor_b32 s[sgprLocalWriteBaseAddrMXSB]" in l, grEnd)
gr = [l for l in L[pre:grEnd + 1] if not l.startswith("/*")]
srd = [l for l in L[grEnd + 1:srdEnd + 1] if not l.startswith("/*") and "s_xor_b32" not in l]
assert sum("buffer_load" in l for l in gr) == 18 and sum("s_add" in l for l in srd) == 8

def grTile():
    out = ["s_add_u32 s98, s[sgprLocalWriteBaseAddrA], s96 // ring: A stage base",
           "s_add_u32 s99, s[sgprLocalWriteBaseAddrB], s96 // ring: B stage base"]
    i = 0
    while i < len(gr):
        l = gr[i]
        ms = re.match(r"s_mov_b32 m0, s\[sgprLocalWriteBaseAddr(MXS[AB])\]", l)
        if ms:
            ld = gr[i + 1]; assert "buffer_load" in ld; i += 2
            if SB and not KEEP: continue  # scales come from the preloaded panel
            ex = ["s_mov_b64 exec, 0xffff // sa: only the 16 lanes of the tile's 32-row group"] if SA else []
            if SBT:
                t = ms.group(1)
                out += [f"s_mov_b32 m0, s[sgprLocalWriteBaseAddr{t}] // sbt: panel slot", ld,
                        f"s_add_u32 s[sgprLocalWriteBaseAddr{t}], s[sgprLocalWriteBaseAddr{t}], 256"]
                continue
            out += [f"s_add_u32 m0, s[sgprLocalWriteBaseAddr{ms.group(1)}], s96"] + ex + [ld]
            if SA: out.append("s_mov_b64 exec, -1")
            continue
        l = l.replace("s_add_u32 m0, s[sgprLocalWriteBaseAddrA],", "s_add_u32 m0, s98,")
        l = l.replace("s_add_u32 m0, s[sgprLocalWriteBaseAddrB],", "s_add_u32 m0, s99,")
        assert "LocalWriteBaseAddr" not in l, l
        out.append(l); i += 1
    return out + srd

nll = idx(lambda l: "/* NLL_C0 start */" in l)
nllEnd = idx(lambda l: "/* NLL_C0 end */" in l, nll)
mfma = [l for l in L[nll:nllEnd] if l.startswith("v_mfma")]
assert len(mfma) == 8 and all("v19, v85" in l for l in mfma)
ic = idx(lambda l: l.startswith("label_SkipPreloopGR:"))
initc = [l for l in L[ic:ic + 40] if l.startswith("v_accvgpr_write")]
assert len(initc) == 16

def lr():
    regs = (3, 5, 9, 11) if (SB and not LRRING) else (3, 5, 9, 11, 14, 17)
    out = [f"v_add_u32 v{100+i}, s96, v{r} // ring: LR base" for i, r in enumerate(regs)]
    if SB:
        pass  # sb: v104/v105 hold panel + tile*256 + lane*4 (advanced in scaleAdv)
    if "neg4" in opts and not SB:
        out += [f"v_add_u32 v{100+i}, {STAGE}, v{100+i} // NEG4: scales from the wrong stage" for i in (4, 5)]
    if NEG == "2":
        out += [f"v_add_u32 v{100+i}, {STAGE}, v{100+i} // NEG2: wrong stage" for i in range(4)]
    for base, dst0, (r0, r1) in (("A", 20, (100, 101)), ("B", 52, (102, 103))):
        offs = (4096, 6144, 0, 2048) if (NEG == "1" and base == "A") else (0, 2048, 4096, 6144)
        for j, off in enumerate(offs):
            for k, r in enumerate((r0, r1)):
                d = dst0 + 8 * j + 4 * k
                out.append(f"ds_read_b128 v[{d}:{d+3}], v{r} offset:{off} // {base} off {off} read {k}")
    mxsbOff = 0
    out += ["ds_read_b32 v19, v104 offset:0 // MXSA", f"ds_read_b32 v85, v105 offset:{mxsbOff} // MXSB"]
    return out

ringAdv = [f"s_add_u32 s96, s96, {STAGE} // ring: next stage", f"s_cmp_eq_u32 s96, {N*STAGE}",
           "s_cselect_b32 s96, 0, s96 // ring: wrap"]
scaleAdv = ["v_add_u32 v104, 256, v104 // sb: next K-tile's scales", "v_add_u32 v105, 256, v105"] if SB else []
def step(vm, withGR):
    bar = ["s_barrier // bar"] if BAR else []
    out = [f"s_waitcnt vmcnt({min(63, vm)}) // tile i landed"] + bar + lr()
    out += ["s_waitcnt lgkmcnt(0) // LR done; stage free for refill"] + bar
    if withGR: out += ["/* refill this stage with tile i+N */"] + grTile()
    out += mfma[:4] + bar + mfma[4:] + bar + ringAdv + scaleAdv
    return out + ["s_nop 7", "s_nop 7 // WAR: MFMA source reads before next LR overwrite"]

S = [f"/* ===== pipeline hack: {MODE} ===== */"] + initc
S += ["s_cmp_eq_u32 s[sgprLoopCounterL], 0", "s_cbranch_scc1 label_SkipToEnd", "s_mov_b32 s96, 0"]
if SBT:
    S += [f"s_mov_b32 s[sgprLocalWriteBaseAddrMXSA], {PANEL} // sbt: panel slot 0 (clobbers stock base; tail unused here)",
          f"s_mov_b32 s[sgprLocalWriteBaseAddrMXSB], {PANEL + PANELBYTES}"]
if SB and not SBT:
    # SRD MXSA/MXSB point at this WG's first K-tile; its panel is contiguous (+256 B per K-tile).
    S += ["/* sb: preload the WG's scale panels (5 x 1 KiB per tensor, lanes write 16 B each) */",
          "v_lshlrev_b32 v106, 4, v[vgprSerial] // lane*16"]
    if SBS:
        S += ["s_mov_b64 exec, 0xffff // sbs: 16 lanes = one 32-row group"]
        for t, base, vo in (("MXSA", PANEL, 13), ("MXSB", PANEL + PANELBYTES, 16)):
            for j in range(PANELBYTES // 256):
                S += [f"s_mov_b32 m0, {base + j*256}", f"s_mov_b32 s98, {j*256}",
                      f"buffer_load_dwordx4 v{vo}, s[sgprSrd{t}:sgprSrd{t}+3], s98 offen offset:0 lds // sbs panel {t} {j}"]
        S += ["s_mov_b64 exec, -1"]
    for t, base in (() if SBS else (("MXSA", PANEL), ("MXSB", PANEL + PANELBYTES))):
        for j in range(PANELLOADS):
            if "voff" in opts:
                S += [f"s_mov_b32 m0, {base + j*1024}", f"v_add_u32 v107, {j*1024}, v106",
                      f"buffer_load_dwordx4 v107, s[sgprSrd{t}:sgprSrd{t}+3], 0 offen offset:0 lds // sb panel {t} {j}"]
            elif "soff" in opts:
                S += [f"s_mov_b32 m0, {base + j*1024}", f"s_mov_b32 s98, {j*1024}",
                      f"buffer_load_dwordx4 v106, s[sgprSrd{t}:sgprSrd{t}+3], s98 offen offset:0 lds // sb panel {t} {j}"]
            else:
                # The stock scale SRD has num_records = 256 (one 32-row group x one K-tile; the
                # kernel moves the base 256 B per K-tile), so widen it to this WG's n K-tiles
                # (n*256 B: nothing past the WG's K span is read) for the preload, then restore.
                if j == 0:
                    S += ["s_lshl_b32 s98, s[sgprLoopCounterL], 8 // n K-tiles * 256 B",
                          f"s_mov_b32 s99, s[sgprSrd{t}+2] // save num_records",
                          f"s_mov_b32 s[sgprSrd{t}+2], s98"]
                S += [f"s_mov_b32 m0, {base + j*1024}", f"v_add_u32 v107, {j*1024}, v106",
                      f"buffer_load_dwordx4 v107, s[sgprSrd{t}:sgprSrd{t}+3], 0 offen offset:0 lds // sb panel {t} {j}"]
        if not ("voff" in opts or "soff" in opts):
            S += [f"s_mov_b32 s[sgprSrd{t}+2], s99 // restore num_records"]
if SB:  # LR panel addresses (sb, sbs, sbt)
    o = PANEL - 0x4000 + (256 if 'neg3' in opts else 0)
    S += [f"s_mov_b32 s98, {o}", "v_add_u32 v104, s98, v14 // sb: MXSA panel + lane*4 (v14 = 0x4000 + lane*4)",
          f"s_mov_b32 s98, {o + PANELBYTES - 0x400}", "v_add_u32 v105, s98, v17 // sb: MXSB panel + lane*4 (v17 = 0x4400 + lane*4)"]
for j in range(N):
    if j: S += [f"s_cmp_le_u32 s[sgprLoopCounterL], {j}", "s_cbranch_scc1 label_PP_PrologueDone"]
    S += [f"/* prologue: tile {j} */"] + grTile() + ringAdv
S += ["label_PP_PrologueDone:", "s_mov_b32 s96, 0 // ring: read from stage 0",
      f"s_cmp_le_u32 s[sgprLoopCounterL], {N}", "s_cbranch_scc1 label_PP_Drain",
      f"s_sub_u32 s97, s[sgprLoopCounterL], {N} // steady iterations"]
S += ["label_PP_Main:"] + step((N - 1) * LPT, True)
S += ["s_sub_u32 s97, s97, 1", "s_cmp_eq_u32 s97, 0", "s_cbranch_scc0 label_PP_Main"]
S += ["label_PP_Drain:", f"s_min_u32 s97, s[sgprLoopCounterL], {N} // tiles left"]
for mm in range(N - 1, 0, -1):
    S += [f"s_cmp_eq_u32 s97, {mm}", f"s_cbranch_scc1 label_PP_D{N-mm}"]
for j in range(N):
    S += [f"label_PP_D{j}:"] + step((N - 1 - j) * LPT, False)
S += ["s_branch label_SkipToEnd", "/* ===== end pipeline hack ===== */"]

ins = idx(lambda l: "K < DepthU? skip prefetch GR to initC" in l)
L[ins:ins] = S
lds = N * STAGE + (2 * PANELBYTES if SB else 0)
finish("\n".join(L), lds=lds)
print(f"{dst}: {MODE} N={N} lds={lds} loads/tile={LPT} inserted {len(S)} lines")
