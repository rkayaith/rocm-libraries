#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""tail: last-arrival split-K reduction for the fplc+ring3 MT32x32 1-wave MX StreamK kernel, with the
post-MFMA improvements trace2 ranked (asm post-processing hack; replaces patch_reduce.py's block).

Usage: patch_tail.py <in.s> <out.s> <mode>      mode = "rt" + flags
  (no flag)  same algorithm and placement as patch_reduce.py "reduce" (serial reload, sc0 sc1)
  e   early: partial store + arrival atomic at label_SkipToEnd (right after the last MFMA), before the
      epilogue kernarg/SRD/scale-vector setup. Only when K % DepthU == 0 (no tail loop) and the WG does not
      own a whole tile; otherwise the late block runs as before. Non-last splits exit there. The last
      arrival resets the counter and continues through the stock setup to the late block, which sums.
  p   parallel reload: when n == 4, the last arrival issues all 4 slot loads (16 x dwordx4) at once and
      waits once (with e: issued right after the atomic, overlapping the epilogue setup). Sum order is
      unchanged (0 + p0 + p1 + p2 + p3). Other n: serial loop.
  l   lean scope (needs prologue flag g: logical WG L = (h%8)*(G/8) + h/8): when n == 4 and the tile's
      4 slots lie in one XCD ((w0 % P) + 4 <= P, P = skGrid/8), partial stores, atomic, counter reset and
      reloads use L2 scope (store: no sc bits; atomic: sc0 (return) only; loads: sc0) instead of sc0 sc1.
      Check: each split adds 1 + (1 << (4 + 3*XCC_ID)) to the counter; the last arrival of a lean tile
      poisons the output with NaN unless its own XCD's 3-bit field reads 4 (all splits on its XCD).
  x   debug: XCD check only (scope forced to sc0 sc1); n: debug, lean scope without the XCD check
  s   lean store (step 4): after the sum, if beta == 0, activation type 0, no bias, no scale-alpha vector and
      SizeI, SizeJ multiples of 32: D = bf16(alpha*sum + 0.0) stored with the stock lane layout (ds_bpermute +
      permlane32 swap, 2 x dwordx4), skipping the accvgpr round trip, activation calls and guards.
      S = same without the bias/SAV-null guards (debug: wrong if bias/SAV are non-trivial); Z = debug, the lean
      store writes NaN (output fails iff the lean path ran).
  k   (with e, p) step 4b: the early last arrival loads the epilogue kernargs itself and, under the s guards
      (+ ArgType 0), computes SrdD/store coordinates and alpha*scaleA*scaleB, sums and lean-stores without
      running the stock post-loop setup. K = same without the bias/SAV-null guards (debug, see S).
  j   (with k) prefetch the epilogue kernargs (scaleA/B, SAV, bias addresses; activation type) into the dead
      s60-67/s96 right after the last MFMA, so the last arrival does not wait for them.
  d   negative control: the last arrival drops split 3 (parallel path) / the last split (serial path).
Register use: s89 = state (0 none, 1 early last arrival, 2 early last arrival with parallel loads issued),
s90 = w0, s91 = n (free in the post-loop region); partial loads land in v20..v83 (untouched by the stock
setup code, asserted below).
"""
import re
import sys

src, dst, mode = sys.argv[1:4]
m = re.fullmatch(r"rt([epldxnqsSZkKjwWNh]*)", mode)
assert m, mode
F = set(m.group(1))
# s4096: w = whole-tile lean finish (no split, data-parallel tile): at label_SkipToEnd, if the WG owns the
# whole tile, under the k guards (ArgType 0, beta 0, activation 0, no SAV, no bias, 32-multiple sizes),
# read the accumulators and lean-store BF16, skipping the stock post-loop setup and epilogue.
# W = same, lean path poisons output with NaN (debug: output fails iff the w path ran). N = negative control:
# accumulators read with a one-register rotation (must fail).
WHOLE, WPOISON, WNEG = "w" in F or "W" in F, "W" in F, "N" in F
# s4096: h (with w) = hoisted lean setup: the epilogue kernargs (scaleA/B, SAV, bias addresses, activation
# type) are loaded with uniform global loads into free v87-v95 at label_FP_Join (before the first tile loads,
# so the ring's vmcnt waits stay exact-or-stricter), and the store address / bpermute partner (stock
# computeStoreVgprs + lean prep) are computed into v108/v109 at label_PP_PrologueDone, under the first-data
# wait. After the loop the whole-tile path only reads them back (readfirstlane), checks the guards, builds SrdD
# and stores. v87-v99, v106-v111 are unused between label_FP_Join and label_SkipToEnd (asserted).
HOIST = "h" in F
assert not HOIST or WHOLE
E, P, LEAN, NEG = "e" in F, "p" in F, "l" in F, "d" in F
AONLY, NOASSERT, QDBG = "x" in F, "n" in F, "q" in F
LSTORE, LSTORE_NOG, LSTORE_POISON = "s" in F or "S" in F, "S" in F, "Z" in F  # step 4 lean store
KSKIP, KNOG, KPRE = "k" in F or "K" in F, "K" in F, "j" in F  # step 4b: last arrival skips the post-loop setup  # debug: x = assertion only (scope forced Sys); n = lean without assertion
assert not LEAN or P, "l requires p"
L = open(src).read().split("\n")

ua = [i for i, l in enumerate(L) if "// Update Alpha" in l]
assert len(ua) == 1, ua
start = next(i for i in range(ua[0], len(L)) if "does wg start tile?" in L[i])
end = next(i for i in range(start, len(L)) if L[i].startswith("label_SK_Store:"))
old = "\n".join(L[start:end])
assert "label_SK_Fixup:" in old and "s_cbranch_scc1 label_SK_Fixup" in old, "unexpected region"
ste = [i for i, l in enumerate(L) if l.startswith("label_SkipToEnd:")]
assert len(ste) == 1
mm = re.match(r"s_and_b32 s\[sgprLoopCounterL\], (\d+), s\[sgprSizesSum\+0\]", L[ste[0] + 3])
assert mm, L[ste[0] + 3]
DUm1 = int(mm.group(1))
# v19..v83 and s89..s91 must not be touched between the end of the tail loop and the late block
tail0 = next(i for i in range(ste[0], start) if L[i].startswith("label_SkipTailLoopL:"))
for l in L[tail0:start]:
    code = l.split("//")[0]
    for r in re.findall(r"\bv(\d+)\b", code):
        assert not (19 <= int(r) <= 83), l
    for r in re.findall(r"v\[(\d+):(\d+)\]", code):
        assert int(r[1]) < 19 or int(r[0]) > 83, l
    assert not re.search(r"\bs(89|90|91)\b|s\[(89|90|91):", code), l

assert any(l.startswith(".set sgprSrdD, 12") for l in L[tail0:start])  # lean store uses s[12:15]
c0 = next(i for i in range(tail0, start) if "/* computeStoreVgprs */" in L[i])
c1 = next(i for i in range(c0, start) if "/* Global Write Elements" in L[i])
CSV = [l for l in L[c0:c1 - 1] if l.strip() and not l.startswith("/*")]
assert all(re.match(r"(v_|s_mul_i32 s8,)", l) for l in CSV), CSV
SYS = "sc0 sc1"


def wsrd(o, slot_sgpr):
    o.append("s_mul_i32 s79, 0x1000, %s" % slot_sgpr)
    o.append("s_mul_hi_u32 s80, 0x1000, %s" % slot_sgpr)
    o.append("s_add_u32 s[sgprSrdWS+0], s[sgprAddressWS+0], s79")
    o.append("s_addc_u32 s[sgprSrdWS+1], s[sgprAddressWS+1], s80")
    o.append("s_mov_b32 s[sgprSrdWS+2], BufferOOB")
    o.append("s_mov_b32 s[sgprSrdWS+3], Srd127_96")


def split_info(o, tag):
    """len, s, n, w0 -> s73, s75, s91, s90 (uniform splits assumed, as patch_reduce.py)"""
    a = o.append
    a("s_sub_u32 s73, s[sgprStreamKLocalEnd], s[sgprStreamKLocalStart] // len (iters per split)")
    a("s_mov_b32 s75, 0                                   // s = split index")
    a("s_mov_b32 s76, 0")
    a("label_%s_SIdx:" % tag)
    a("s_cmp_ge_u32 s76, s[sgprStreamKLocalStart]")
    a("s_cbranch_scc1 label_%s_SIdxDone" % tag)
    a("s_add_u32 s76, s76, s73")
    a("s_add_u32 s75, s75, 1")
    a("s_branch label_%s_SIdx" % tag)
    a("label_%s_SIdxDone:" % tag)
    a("s_mov_b32 s91, 0                                   // n = number of splits")
    a("s_mov_b32 s76, 0")
    a("label_%s_N:" % tag)
    a("s_cmp_ge_u32 s76, s[sgprItersPerTile]")
    a("s_cbranch_scc1 label_%s_NDone" % tag)
    a("s_add_u32 s76, s76, s73")
    a("s_add_u32 s91, s91, 1")
    a("s_branch label_%s_N" % tag)
    a("label_%s_NDone:" % tag)
    a("s_sub_u32 s90, s[sgprPersistentWorkGroupIndex], s75 // w0 = first WG (slot) of this tile")


def lean_check(o, tag):
    """s81 = 1 if lean scope applies (n == 4, the tile's slots within one XCD by the g mapping)."""
    a = o.append
    a("s_mov_b32 s81, 0")
    a("s_and_b32 s76, s[sgprskGrid], 7")
    a("s_cmp_eq_u32 s76, 0")
    a("s_cbranch_scc0 label_%s_LDone" % tag)
    a("s_lshr_b32 s76, s[sgprskGrid], 3                  // P = WGs per XCD")
    a("s_cmp_eq_u32 s91, 4")
    a("s_cbranch_scc0 label_%s_LDone" % tag)
    a("s_mov_b32 s74, s90")
    a("label_%s_R:" % tag)
    a("s_cmp_lt_u32 s74, s76")
    a("s_cbranch_scc1 label_%s_RDone" % tag)
    a("s_sub_u32 s74, s74, s76")
    a("s_branch label_%s_R" % tag)
    a("label_%s_RDone:" % tag)
    a("s_add_u32 s74, s74, s91")
    a("s_cmp_le_u32 s74, s76                              // (w0 % P) + n <= P ?")
    a("s_cselect_b32 s81, 1, 0")
    a("label_%s_LDone:" % tag)
    if AONLY:
        a("s_mov_b32 s73, s81                                 // debug x: keep the locality flag for the check")
        a("s_mov_b32 s81, 0                                   // debug x: scope forced Sys")



def store_atomic(o, tag, exit_lines):
    """own partial -> slot PersistentWorkGroupIndex; arrival atomic; non-last -> exit_lines.
    In: s90 w0, s91 n, (LEAN) s81, s77. Out (last arrival): counter reset done."""
    a = o.append
    wsrd(o, "s[sgprPersistentWorkGroupIndex]")
    for r in range(16):
        a("v_accvgpr_read_b32 v%d, acc%d" % (20 + r, r))
    a("v_lshlrev_b32 v19, 4, v[vgprSerial]                // lane * 16 B")
    a("s_lshl_b32 s74, s90, 2                             // counter offset")
    a("s_mov_b64 s[92:93], s[sgprAddressFlags:sgprAddressFlags+1]")
    a("s_mov_b32 s94, BufferOOB")
    a("s_mov_b32 s95, Srd127_96")
    if LEAN:
        a("// XCD check: add 1 + (1 << (4 + 3*xcc)); a lean tile is valid iff the final total is 4 + (4 << (4 + 3*xcc))")
        a("s_getreg_b32 s79, hwreg(HW_REG_XCC_ID)")
        a("s_and_b32 s79, s79, 0xf")
        a("s_mul_i32 s79, s79, 3")
        a("s_add_u32 s79, s79, 4")
        a("s_lshl_b32 s78, 1, s79")
        a("s_add_u32 s78, s78, 1                              // own add value")
        a("s_lshl_b32 s79, 4, s79")
        a("s_add_u32 s79, s79, 4                              // expected total if all 4 splits share this XCD")
        a("v_mov_b32 v11, s78")
    else:
        a("v_mov_b32 v11, 1")
    a("s_nop 1")
    scopes = [("Sys", SYS, "sc0 sc1")]
    if LEAN:
        scopes = [("Lean", "", "sc0")] + scopes
        a("s_cmp_eq_u32 s81, 1")
        a("s_cbranch_scc0 label_%s_Sys" % tag)
    for name, st, at in scopes:
        a("label_%s_%s:" % (tag, name))
        for q in range(4):
            a("buffer_store_dwordx4 v[%d:%d], v19, s[sgprSrdWS:sgprSrdWS+3], 0 offen offset:%d %s"
              % (20 + 4 * q, 23 + 4 * q, 1024 * q, st))
        a("s_waitcnt vmcnt(0)                                 // release: partial stores complete")
        a("s_mov_b64 exec, 1")
        a("buffer_atomic_add v11, off, s[92:95], s74 offset:0 %s" % at)
        a("s_branch label_%s_AtDone" % tag)
    a("label_%s_AtDone:" % tag)
    a("s_waitcnt vmcnt(0)")
    a("s_mov_b64 exec, -1")
    a("v_readfirstlane_b32 s80, v11")
    a("s_and_b32 s76, s80, 0xf                            // arrivals so far")
    a("s_add_u32 s76, s76, 1")
    a("s_cmp_eq_u32 s76, s91                              // last arrival?")
    a("s_cbranch_scc1 label_%s_Last" % tag)
    o.extend(exit_lines)
    a("label_%s_Last:" % tag)
    if LEAN:
        a("s_mov_b32 s77, 0")
        if not NOASSERT:
            a("s_cmp_eq_u32 %s, 1" % ("s73" if AONLY else "s81"))
            a("s_cbranch_scc0 label_%s_XOk" % tag)
            a("s_add_u32 s80, s80, s78                            // final total")
            a("s_sub_u32 s79, s79, 4                              // own field: 4 << shift")
            a("s_and_b32 s75, s80, s79                            // (bit 2 of the own 3-bit field)")
            a("s_lshr_b32 s76, s79, 2                             // 1 << shift")
            a("s_mul_i32 s76, s76, 7                              // own field mask")
            a("s_and_b32 s80, s80, s76")
            a("s_cmp_eq_u32 s80, s79                              // own field == 4: all 4 splits on this XCD")
            a("s_cselect_b32 s77, 0, 1                           // 1 = a split ran on another XCD: poison")
            if QDBG:  # debug: output value = (XCC_ID & 31) + 32 * (#splits on this XCD) for every checked tile
                a("s_getreg_b32 s76, hwreg(HW_REG_XCC_ID)")
                a("s_and_b32 s76, s76, 0xf")
                a("s_mul_i32 s75, s76, 3")
                a("s_add_u32 s75, s75, 4")
                a("s_lshr_b32 s80, s80, s75")
                a("s_and_b32 s80, s80, 7")
                a("s_lshl_b32 s80, s80, 5")
                a("s_getreg_b32 s75, hwreg(HW_REG_XCC_ID)")
                a("s_and_b32 s75, s75, 31")
                a("s_add_u32 s80, s80, s75")
                a("v_mov_b32 v90, s80")
                a("s_mov_b32 s77, 1")
            a("label_%s_XOk:" % tag)
    a("v_mov_b32 v11, 0                                   // reset counter (same scope as the atomic)")
    a("s_mov_b64 exec, 1")
    if LEAN:
        a("s_cmp_eq_u32 s81, 1")
        a("s_cbranch_scc0 label_%s_RstSys" % tag)
        a("buffer_store_dword v11, off, s[92:95], s74 offset:0")
        a("s_branch label_%s_RstDone" % tag)
        a("label_%s_RstSys:" % tag)
    a("buffer_store_dword v11, off, s[92:95], s74 offset:0 sc0 sc1")
    a("label_%s_RstDone:" % tag)
    a("s_mov_b64 exec, -1")


def par_issue(o, tag):
    """n == 4: issue all 4 slot loads into v20..v83 (slot j -> v[20+16j..35+16j]); sets s89 = 2."""
    a = o.append
    wsrd(o, "s90")
    a("v_lshlrev_b32 v19, 4, v[vgprSerial]")
    a("s_mov_b32 s79, 0x1000")
    a("s_mov_b32 s80, 0x2000")
    a("s_mov_b32 s76, 0x3000")
    soff = ["0", "s79", "s80", "s76"]
    variants = [("Sys", SYS)]
    if LEAN:
        variants = [("Lean", "sc0")] + variants
        a("s_cmp_eq_u32 s81, 1")
        a("s_cbranch_scc0 label_%s_PLSys" % tag)
    for name, sc in variants:
        a("label_%s_PL%s:" % (tag, name))
        for j in range(4):
            for q in range(4):
                b = 20 + 16 * j + 4 * q
                a("buffer_load_dwordx4 v[%d:%d], v19, s[sgprSrdWS:sgprSrdWS+3], %s offen offset:%d %s"
                  % (b, b + 3, soff[j], 1024 * q, sc))
        a("s_branch label_%s_PLDone" % tag)
    a("label_%s_PLDone:" % tag)
    a("s_mov_b32 s89, 2")


def par_sum(o):
    a = o.append
    a("s_waitcnt vmcnt(0)                                 // all 4 partials")
    nsl = 3 if NEG else 4
    if NEG:
        a("// NEG: split 3 dropped")
    for r in range(16):
        a("v_add_f32 v%d, 0, v%d                             // 0 + p0 (fixed split order)" % (20 + r, 20 + r))
        for j in range(1, nsl):
            a("v_add_f32 v%d, v%d, v%d" % (20 + r, 20 + r, 20 + 16 * j + r))


def serial_sum(o, tag):
    """serial reload loop from slot s90, n = s91 (patch_reduce.py's loop, sc0 sc1)"""
    a = o.append
    wsrd(o, "s90")
    a("v_lshlrev_b32 v19, 4, v[vgprSerial]")
    for r in range(16):
        a("v_mov_b32 v%d, 0" % (20 + r))
    if NEG:
        a("s_sub_u32 s91, s91, 1                              // NEG: drop the last split")
    a("s_mov_b32 s81, 0                                   // j")
    a("label_%s_Sum:" % tag)
    for q in range(4):
        a("buffer_load_dwordx4 v[%d:%d], v19, s[sgprSrdWS:sgprSrdWS+3], 0 offen offset:%d sc0 sc1"
          % (36 + 4 * q, 39 + 4 * q, 1024 * q))
    a("s_waitcnt vmcnt(0)")
    for r in range(16):
        a("v_add_f32 v%d, v%d, v%d                           // fixed split order" % (20 + r, 20 + r, 36 + r))
    a("s_add_u32 s[sgprSrdWS+0], s[sgprSrdWS+0], 0x1000")
    a("s_addc_u32 s[sgprSrdWS+1], s[sgprSrdWS+1], 0")
    a("s_add_u32 s81, s81, 1")
    a("s_cmp_lt_u32 s81, s91")
    a("s_cbranch_scc1 label_%s_Sum" % tag)


def last_issue(o, tag):
    """last arrival after store_atomic: s89 = 1; with p and n == 4 issue the parallel loads (s89 = 2)"""
    a = o.append
    a("s_mov_b32 s89, 1")
    if P:
        a("s_cmp_eq_u32 s91, 4")
        a("s_cbranch_scc0 label_%s_NoPar" % tag)
        par_issue(o, tag)
        if LEAN:
            a("s_cmp_eq_u32 s77, 1")
            a("s_cmov_b32 s89, 3                                // XCD check failed")
        a("label_%s_NoPar:" % tag)


def lean_store_body(o, alpha, hoisted=False):
    a = o.append
    for k in range(0, 16, 2):
        a("v_pk_mul_f32 v[%d:%d], %s, v[%d:%d] op_sel_hi:[0,1,1] // *= alpha" % (20 + k, 21 + k, alpha, 20 + k, 21 + k))
    for k in range(16):
        a("v_add_f32 v%d, 0, v%d                             // + 0.0 (as the stock bias add)" % (20 + k, 20 + k))
    if LSTORE_POISON or (WPOISON and alpha == "s[74:75]"):
        for k in range(16):
            a("v_mov_b32 v%d, 0x7fc00000                       // debug Z" % (20 + k))
    addr, partner = ("v108", "v109") if hoisted else ("v18", "v16")
    if not hoisted:
        a("v_add_lshl_u32 v11, v5, v1, 1                      // D addr (stock optSingleColVgpr)")
        a("v_and_b32 v12, 63, v[vgprSerial]")
        a("v_and_b32 v16, 63, v[vgprSerial]")
        a("v_permlane32_swap_b32 v12, v12")
        a("s_nop 0")
        a("v_permlane16_swap_b32 v12, v12")
        a("s_mov_b32 s80, 0x0000ffff")
        a("s_mov_b32 s81, 0xffff0000")
        a("v_cndmask_b32 v12, v12, v16, s[80:81]")
        a("v_lshlrev_b32 v16, 2, v12                          // partner lane * 4")
        a("v_and_b32 v17, 63, v[vgprSerial]")
        a("v_lshrrev_b32 v17, 4, v17")
        a("v_lshlrev_b32 v17, 3, v17                          // lane_group * 8")
        a("v_add_u32 v18, v11, v17")
    for half in range(2):
        b = 20 + 8 * half
        q = 84 + 4 * half
        for j in range(4):
            a("v_cvt_pk_bf16_f32 v%d, v%d, v%d" % (q + j, b + 2 * j, b + 2 * j + 1))
        for j in range(4):
            a("ds_bpermute_b32 v%d, %s, v%d" % (q + j, partner, q + j))
    a("s_waitcnt lgkmcnt(0)")
    for half in range(2):
        q = 84 + 4 * half
        a("v_permlane32_swap_b32 v%d, v%d" % (q, q + 2))
        a("v_permlane32_swap_b32 v%d, v%d" % (q + 1, q + 3))
    a("s_nop 0")
    a("buffer_store_dwordx4 v[84:87], %s, s[12:15], 0 offen offset:0 nt" % addr)
    a("s_mul_i32 s76, s[sgprStrideD1J], 32                // next 16 columns of D")
    a("s_add_u32 s12, s12, s76")
    a("s_addc_u32 s13, s13, 0")
    a("buffer_store_dwordx4 v[88:91], %s, s[12:15], 0 offen offset:0 nt" % addr)


# ---- early block at label_SkipToEnd ----
EB = []
a = EB.append
a("// ===== tail: early split-K store/arrival (patch_tail.py mode=%s) =====" % mode)
a("s_mov_b32 s89, 0                                   // reduce state")
if WHOLE:
    a("// ---- s4096 w: whole-tile lean finish (no split) ----")
    a("s_and_b32 s73, %d, s[sgprSizesSum+0]" % DUm1)
    a("s_cmp_eq_u32 s73, 0                                // no tail loop?")
    a("s_cbranch_scc0 label_TW_Skip")
    a("s_cmp_eq_u32 s[sgprStreamKLocalStart], 0")
    a("s_cbranch_scc0 label_TW_Skip")
    a("s_cmp_eq_u32 s[sgprStreamKLocalEnd], s[sgprItersPerTile]")
    a("s_cbranch_scc0 label_TW_Skip                       // split tile: stock path")
    a("s_and_b32 s76, s[sgprArgType], 0xff")
    a("s_cmp_eq_u32 s76, 0")
    a("s_cbranch_scc0 label_TW_Skip")
    if HOIST:
        a("s_waitcnt vmcnt(0)                                 // h: hoisted kernarg loads (long done)")
        for k in range(8):
            a("v_readfirstlane_b32 s%d, v%d                     // h: kernarg %d" % (60 + k, 88 + k, 160 + 4 * k))
        a("v_readfirstlane_b32 s96, v87                       // h: kernarg 208 (activation type)")
    else:
        a("s_load_dwordx8 s[60:67], s[sgprKernArgAddress:sgprKernArgAddress+1], 160")
        a("s_load_dword s96, s[sgprKernArgAddress:sgprKernArgAddress+1], 208")
        a("s_waitcnt lgkmcnt(0)                               // epilogue kernargs")
    a("s_cmpk_eq_u32 s[sgprBeta], 0")
    a("s_cbranch_scc0 label_TW_Skip")
    a("s_cmp_eq_u32 s96, 0                                // activation type 0")
    a("s_cbranch_scc0 label_TW_Skip")
    a("s_cmp_eq_u64 s[64:65], 0                           // no scale-alpha vector")
    a("s_cbranch_scc0 label_TW_Skip")
    a("s_cmp_eq_u64 s[66:67], 0                           // no bias")
    a("s_cbranch_scc0 label_TW_Skip")
    a("s_and_b32 s73, 31, s[sgprSizeI]")
    a("s_cmp_eq_u32 s73, 0")
    a("s_cbranch_scc0 label_TW_Skip")
    a("s_and_b32 s73, 31, s[sgprSizeJ]")
    a("s_cmp_eq_u32 s73, 0")
    a("s_cbranch_scc0 label_TW_Skip")
    a("s_mov_b32 s74, 1.0")
    a("s_cmp_eq_u64 s[60:61], 0")
    a("s_cbranch_scc1 label_TW_KSA")
    a("s_load_dword s74, s[60:61], 0")
    a("label_TW_KSA:")
    a("s_mov_b32 s75, 1.0")
    a("s_cmp_eq_u64 s[62:63], 0")
    a("s_cbranch_scc1 label_TW_KSB")
    a("s_load_dword s75, s[62:63], 0")
    a("label_TW_KSB:")
    a("s_mov_b64 s[12:13], s[sgprAddressD:sgprAddressD+1]")
    a("s_mov_b32 s14, BufferOOB")
    a("s_mov_b32 s15, Srd127_96")
    a("s_mul_i32 s58, MT1, s[sgprWorkGroup1]")
    a("s_mul_hi_u32 s57, s58, s[sgprStrideD1J]")
    a("s_mul_i32 s56, s58, s[sgprStrideD1J]")
    a("s_lshl_b64 s[56:57], s[56:57], 1")
    a("s_add_u32 s12, s12, s56")
    a("s_addc_u32 s13, s13, s57")
    a("s_mul_hi_u32 s57, s[sgprWorkGroup2], s[sgprStrideDK]")
    a("s_mul_i32 s56, s[sgprWorkGroup2], s[sgprStrideDK]")
    a("s_lshl_b64 s[56:57], s[56:57], 1")
    a("s_add_u32 s12, s12, s56")
    a("s_addc_u32 s13, s13, s57")
    if not HOIST:
        EB.extend(CSV)
    for r in range(16):
        a("v_accvgpr_read_b32 v%d, acc%d" % (20 + r, (r + 1) % 16 if WNEG else r))
    a("s_waitcnt lgkmcnt(0)")
    a("v_mov_b32 v6, s[sgprAlpha]")
    a("v_mul_f32 v6, v6, s74")
    a("v_mul_f32 v6, v6, s75")
    a("s_nop 0")
    a("v_readfirstlane_b32 s74, v6")
    a("s_mov_b32 s75, 0")
    lean_store_body(EB, "s[74:75]", hoisted=HOIST)
    a("s_mov_b32 s62, s[sgprAlpha]")
    a("s_branch label_GW_End_1")
    a("label_TW_Skip:")
if E:
    a("s_and_b32 s73, %d, s[sgprSizesSum+0]" % DUm1)
    a("s_cmp_eq_u32 s73, 0                                // no tail loop?")
    a("s_cbranch_scc0 label_TE_Skip")
    a("s_cmp_eq_u32 s[sgprStreamKLocalStart], 0")
    a("s_cbranch_scc0 label_TE_Split")
    a("s_cmp_eq_u32 s[sgprStreamKLocalEnd], s[sgprItersPerTile]")
    a("s_cbranch_scc1 label_TE_Skip                       // whole tile: late path stores directly")
    a("label_TE_Split:")
    if KPRE:
        a("s_load_dwordx8 s[60:67], s[sgprKernArgAddress:sgprKernArgAddress+1], 160 // j: prefetch epilogue kernargs")
        a("s_load_dword s96, s[sgprKernArgAddress:sgprKernArgAddress+1], 208")
    split_info(EB, "TE")
    if LEAN:
        lean_check(EB, "TE")
    store_atomic(EB, "TE", ["s_mov_b32 s62, s[sgprAlpha]                        // GW_End restores alpha from s62",
                            "s_branch label_GW_End_1                            // not last: done"])
    last_issue(EB, "TE")
    if KSKIP:
        assert P
        a("// ---- step 4b: lean finish without the stock post-loop setup ----")
        a("s_cmp_eq_u32 s89, 2")
        a("s_cbranch_scc0 label_TE_Skip")
        a("s_and_b32 s76, s[sgprArgType], 0xff")
        a("s_cmp_eq_u32 s76, 0")
        a("s_cbranch_scc0 label_TE_Skip")
        if not KPRE:
            a("s_load_dwordx8 s[60:67], s[sgprKernArgAddress:sgprKernArgAddress+1], 160")
            a("s_load_dword s96, s[sgprKernArgAddress:sgprKernArgAddress+1], 208")
        a("s_waitcnt lgkmcnt(0)                               // epilogue kernargs (prefetched with j)")
        a("s_cmpk_eq_u32 s[sgprBeta], 0")
        a("s_cbranch_scc0 label_TE_Skip")
        a("s_cmp_eq_u32 s96, 0                                // activation type 0")
        a("s_cbranch_scc0 label_TE_Skip")
        if not KNOG:
            a("s_cmp_eq_u64 s[64:65], 0                           // no scale-alpha vector")
            a("s_cbranch_scc0 label_TE_Skip")
            a("s_cmp_eq_u64 s[66:67], 0                           // no bias")
            a("s_cbranch_scc0 label_TE_Skip")
        a("s_and_b32 s73, 31, s[sgprSizeI]")
        a("s_cmp_eq_u32 s73, 0")
        a("s_cbranch_scc0 label_TE_Skip")
        a("s_and_b32 s73, 31, s[sgprSizeJ]")
        a("s_cmp_eq_u32 s73, 0")
        a("s_cbranch_scc0 label_TE_Skip")
        a("// alpha' = alpha * scaleA * scaleB (stock order)")
        a("s_mov_b32 s74, 1.0")
        a("s_cmp_eq_u64 s[60:61], 0")
        a("s_cbranch_scc1 label_TE_KSA")
        a("s_load_dword s74, s[60:61], 0")
        a("label_TE_KSA:")
        a("s_mov_b32 s75, 1.0")
        a("s_cmp_eq_u64 s[62:63], 0")
        a("s_cbranch_scc1 label_TE_KSB")
        a("s_load_dword s75, s[62:63], 0")
        a("label_TE_KSB:")
        a("// SrdD = AddressD + (wg1*MT1*StrideD1J + wg2*StrideDK) * bpe")
        a("s_mov_b64 s[12:13], s[sgprAddressD:sgprAddressD+1]")
        a("s_mov_b32 s14, BufferOOB")
        a("s_mov_b32 s15, Srd127_96")
        a("s_mul_i32 s58, MT1, s[sgprWorkGroup1]")
        a("s_mul_hi_u32 s57, s58, s[sgprStrideD1J]")
        a("s_mul_i32 s56, s58, s[sgprStrideD1J]")
        a("s_lshl_b64 s[56:57], s[56:57], 1")
        a("s_add_u32 s12, s12, s56")
        a("s_addc_u32 s13, s13, s57")
        a("s_mul_hi_u32 s57, s[sgprWorkGroup2], s[sgprStrideDK]")
        a("s_mul_i32 s56, s[sgprWorkGroup2], s[sgprStrideDK]")
        a("s_lshl_b64 s[56:57], s[56:57], 1")
        a("s_add_u32 s12, s12, s56")
        a("s_addc_u32 s13, s13, s57")
        EB.extend(CSV)
        a("s_waitcnt lgkmcnt(0)")
        a("v_mov_b32 v6, s[sgprAlpha]")
        a("v_mul_f32 v6, v6, s74")
        a("v_mul_f32 v6, v6, s75")
        a("s_nop 0")
        a("v_readfirstlane_b32 s74, v6")
        a("s_mov_b32 s75, 0")
        par_sum(EB)
        lean_store_body(EB, "s[74:75]")
        a("s_mov_b32 s62, s[sgprAlpha]")
        a("s_branch label_GW_End_1")
    a("label_TE_Skip:")
    if KPRE:
        a("s_waitcnt lgkmcnt(0)                               // j: prefetched s60-67/s96 settled before stock code reuses them")
a("// ===== end tail early =====")

# ---- late block (replaces the StreamK decision region, as patch_reduce.py) ----
R = []
a = R.append
a("// ===== tail: late split-K reduction (patch_tail.py mode=%s) =====" % mode)
a("s_cmp_ge_u32 s89, 2")
a("s_cbranch_scc1 label_TL_ParSum")
a("s_cmp_eq_u32 s89, 1")
a("s_cbranch_scc1 label_TL_SerSum")
a("s_cmp_eq_u32 s[sgprStreamKLocalStart], 0          // whole tile?")
a("s_cbranch_scc0 label_TL_Split")
a("s_cmp_eq_u32 s[sgprStreamKLocalEnd], s[sgprItersPerTile]")
a("s_cbranch_scc1 label_SK_Store                      // whole tile: regular store")
a("label_TL_Split:")
split_info(R, "TL")
if LEAN:
    lean_check(R, "TL")
store_atomic(R, "TL", ["s_branch label_GW_End_1                            // not last: done"])
last_issue(R, "TL")
a("s_cmp_ge_u32 s89, 2")
a("s_cbranch_scc0 label_TL_SerSum")
a("label_TL_ParSum:")
par_sum(R)
if LEAN:
    a("s_cmp_eq_u32 s89, 3")
    a("s_cbranch_scc0 label_TL_NoPoison")
    if QDBG:
        a("v_cvt_f32_u32 v20, v90")
    for r in range(16):
        a(("v_mov_b32 v%d, v20" % (20 + r)) if QDBG else ("v_mov_b32 v%d, 0x7fc00000                       // XCD check failed: poison" % (20 + r)))
    a("label_TL_NoPoison:")
a("s_branch label_TL_Acc")
a("label_TL_SerSum:")
serial_sum(R, "TL")
a("label_TL_Acc:")
if LSTORE:
    a("// ---- step 4: lean store (guarded) ----")
    a("s_cmpk_eq_u32 s[sgprBeta], 0")
    a("s_cbranch_scc0 label_TL_Generic")
    a("s_cmpk_eq_u32 s[sgprActivationType], 0")
    a("s_cbranch_scc0 label_TL_Generic")
    if not LSTORE_NOG:
        a("s_cmp_eq_u32 s94, 0                                // scale-alpha vector absent (num_records 0)")
        a("s_cbranch_scc0 label_TL_Generic")
        a("s_cmp_eq_u32 s98, 0                                // bias absent (num_records 0)")
        a("s_cbranch_scc0 label_TL_Generic")
    a("s_and_b32 s76, 31, s[sgprSizeI]")
    a("s_cmp_eq_u32 s76, 0")
    a("s_cbranch_scc0 label_TL_Generic")
    a("s_and_b32 s76, 31, s[sgprSizeJ]")
    a("s_cmp_eq_u32 s76, 0")
    a("s_cbranch_scc0 label_TL_Generic")
    lean_store_body(R, "s[sgprAlpha:sgprAlpha+1]")
    a("s_branch label_GW_End_1")
    a("label_TL_Generic:")
for r in range(16):
    a("v_accvgpr_write_b32 acc%d, v%d" % (r, 20 + r))
a("s_nop 1")
a("// ===== end tail late =====")
rest = "\n".join(L[:start] + L[end:])
for l in L[start:end]:
    if l.startswith("label_") and l.endswith(":") and l[:-1] in rest:
        a(l + "  // stub, unreachable after tail patch")

out = L[:ste[0] + 1] + EB + L[ste[0] + 1:start] + R + L[end:]
if HOIST:
    fj = [i for i, l in enumerate(out) if l.startswith("label_FP_Join:")]
    pd = [i for i, l in enumerate(out) if l.startswith("label_PP_PrologueDone:")]
    se = [i for i, l in enumerate(out) if l.startswith("label_SkipToEnd:")]
    assert len(fj) == len(pd) == len(se) == 1 and fj[0] < pd[0] < se[0], (fj, pd, se)
    for l in out[fj[0]:se[0]]:
        code = l.split("//")[0]
        for r in re.findall(r"\bv(\d+)\b", code):
            assert not (87 <= int(r) <= 99 or 106 <= int(r) <= 111), l
        for r in re.findall(r"v\[(\d+):(\d+)\]", code):
            assert int(r[1]) < 87 or int(r[0]) > 111 or 99 < int(r[0]) and int(r[1]) < 106, l
    KL = ["// ---- s4096 h: epilogue kernargs -> v87..v95 (uniform global loads, older than the first tile loads) ----",
          "v_mov_b32 v106, 0",
          "global_load_dwordx4 v[88:91], v106, s[sgprKernArgAddress:sgprKernArgAddress+1] offset:160",
          "global_load_dwordx4 v[92:95], v106, s[sgprKernArgAddress:sgprKernArgAddress+1] offset:176",
          "global_load_dword v87, v106, s[sgprKernArgAddress:sgprKernArgAddress+1] offset:208"]
    H = ["// ---- s4096 h: lean store address (v108) and bpermute partner*4 (v109), as stock computeStoreVgprs + lean prep ----",
         "v_and_b32 v110, 15, v[vgprSerial]",
         "v_lshrrev_b32 v111, 6, v[vgprSerial]",
         "v_lshl_add_u32 v110, v111, 5, v110                // local coord1 = tid%16 + wave*32",
         "v_mul_lo_u32 v110, v110, s[sgprStrideD1J]         // stock v5",
         "v_and_b32 v111, 63, v[vgprSerial]",
         "v_lshrrev_b32 v111, 4, v111                       // lane group",
         "v_lshlrev_b32 v106, 2, v111",
         "v_mov_b32 v107, s[sgprWorkGroup0]",
         "v_lshl_add_u32 v106, v107, 5, v106                // stock v1 = group*4 + 32*wg0",
         "v_add_lshl_u32 v106, v110, v106, 1                // stock v11",
         "v_lshl_add_u32 v108, v111, 3, v106                // stock v18 = v11 + group*8",
         "v_and_b32 v106, 63, v[vgprSerial]",
         "v_and_b32 v107, 63, v[vgprSerial]",
         "v_permlane32_swap_b32 v106, v106",
         "s_nop 0",
         "v_permlane16_swap_b32 v106, v106",
         "s_mov_b32 vcc_lo, 0x0000ffff",
         "s_mov_b32 vcc_hi, 0xffff0000",
         "v_cndmask_b32 v106, v106, v107, vcc",
         "v_lshlrev_b32 v109, 2, v106                       // partner lane * 4"]
    out = out[:fj[0] + 1] + KL + out[fj[0] + 1:pd[0] + 1] + H + out[pd[0] + 1:]
open(dst, "w").write("\n".join(out))
print("patched %s: early %d lines, late %d lines" % (mode, len(EB), len(R)))
