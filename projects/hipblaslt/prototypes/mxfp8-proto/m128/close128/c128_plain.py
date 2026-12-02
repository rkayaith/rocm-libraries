# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""close128: FlyDSL partial-exchange cache policy (asm prototype; apply after c128_fastpro.py full+xcd).

Usage: c128_plain.py <in.s> <out.s> [keepatomic]
FlyDSL (bmm_a8w8_mxscale_gfx950.py L1045-1087 at AITER 78f41670; fly128.dis 0x2DEC-0x2F28) stores split-K
partials with plain buffer_store (write-back L2, no SC bits), drains vmcnt, publishes arrival with a
device-scope global_atomic_add ... sc0 (returning, no SC1) and reloads with sc0 sc1. That is only coherent
because all splits of a tile run on one XCD (one L2); c128_fastpro's xcd mode provides that placement.
Here, in the loop-end exchange (earlyk) and the generic per-wave path (reducew):
  partial stores     sc0 sc1 -> (none)
  arrival atomic     sc0 sc1 -> sc0        (unless keepatomic)
  counter reset      sc0 sc1 -> (none)
  partial reloads    sc0 sc1 (unchanged)
"""
import re, sys

src, dst = sys.argv[1], sys.argv[2]
KEEP = len(sys.argv) > 3 and sys.argv[3] == "keepatomic"
s = open(src).read()
assert "c128 fast prologue" in s and "XCD-local splits" in s, "expects the c128 full+xcd kernel"
n = {}
s, n["store"] = re.subn(r"(buffer_store_dwordx4 v\[\d+:\d+\], v19, s\[(?:76:79|sgprSrdWS:sgprSrdWS\+3)\], 0 offen offset:\d+) sc0 sc1", r"\1", s)
if not KEEP:
    s, n["atomic"] = re.subn(r"(buffer_atomic_add v11, off, s\[\d+:\d+\], s74 offset:0) sc0 sc1", r"\1 sc0", s)
s, n["reset"] = re.subn(r"(buffer_store_dword v11, off, s\[\d+:\d+\], s74 offset:0) sc0 sc1 // reset", r"\1 // reset (plain)", s)
assert n["store"] == 12 and n["reset"] == 2 and (KEEP or n["atomic"] == 3), n  # earlyk, reducew, preduce paths
open(dst, "w").write(s)
print(dst, n)
