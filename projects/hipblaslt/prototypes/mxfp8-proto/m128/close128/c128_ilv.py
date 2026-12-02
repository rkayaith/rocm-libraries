# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""close128: interleave the ring refill loads with the MFMAs (FlyDSL-style; asm prototype).

Usage: c128_ilv.py <in.s> <out.s> [scalesfirst|scaleslast]
FlyDSL's main loop issues the next K tile's buffer_load ... lds between MFMAs (fly128.dis 0x2674-0x271C:
loads at 0x2674..0x271C between v_mfma_scale at 0x2630/0x2698/0x26D0/0x2728). The ring loop
(label_R_Main) issued its 10 refill loads (each stalls the wave ~60 cycles at issue) after the barrier
and before the LDS reads and MFMAs, so load issue and MFMA execution were serialised.
New order per steady iteration: wait/barrier, LDS reads of tile i, the 2 scale refills (exec-masked,
kept outside the MFMA stream), then MFMA k followed by A/B refill load k (k = 0..7), SRD/stage updates.
vmcnt accounting is unchanged (the refills remain the youngest loads of the iteration); the refilled stage
(tile i-1) was released by the barrier as before.
"""
import sys

src, dst = sys.argv[1], sys.argv[2]
L = open(src).read().split("\n")
m = L.index("label_R_Main:")
end = next(i for i in range(m, len(L)) if L[i] == "s_cbranch_scc0 label_R_Main")
body = L[m + 1:end]
r0 = next(i for i, l in enumerate(body) if l.startswith("/* refill tile i-1"))
r1 = next(i for i, l in enumerate(body) if l.startswith("s_cselect_b32 s60, 0, s60"))
refill = body[r0 + 1:r1 + 1]
rest = body[r1 + 1:]
pre = body[:r0]
# split refill: stage bases, A/B (m0, load) pairs, scale block, SRD/stage updates
bases = [l for l in refill[:2]]
assert all(l.startswith(("s_add_u32 s62", "s_add_u32 s63")) for l in bases), bases
pairs, scale, upd, i = [], [], [], 2
while i < len(refill):
    l = refill[i]
    if l.startswith("s_add_u32 m0") and refill[i + 1].startswith(("buffer_load_dwordx4 v1,", "buffer_load_dwordx4 v6,")):
        pairs.append(refill[i:i + 2]); i += 2; continue
    if l.startswith("s_mov_b64 exec, s[64:65]"):
        j = refill.index("s_mov_b64 exec, -1", i); scale = refill[i:j + 1]; i = j + 1; continue
    upd.append(l); i += 1
assert len(pairs) == 8 and len(scale) == 6, (len(pairs), scale)
mf = [k for k, l in enumerate(rest) if l.startswith("v_mfma")]
assert len(mf) == 8, mf
out = list(pre) + bases
# rest: LR address adds + ds_reads (+ waitcnts) up to the first MFMA
out += rest[:mf[0]]
mode = sys.argv[3] if len(sys.argv) > 3 else "scalesfirst"
if mode == "scalesfirst":
    out += scale
for k in range(8):
    a = mf[k]
    b = mf[k + 1] if k + 1 < 8 else None
    out.append(rest[a])
    out += pairs[k]
    out += rest[a + 1:b] if b else []
tail = rest[mf[7] + 1:]
if mode == "scaleslast":
    out += scale
out += upd + tail
L[m + 1:end] = out
open(dst, "w").write("\n".join(L))
print(f"{dst}: refill interleaved ({mode})")
