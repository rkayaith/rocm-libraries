# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Per-instruction ATT cost in an index range of code.json. Usage: att_range.py UI_DIR [lo hi] [top]
Default range: kernel start .. first buffer_load-to-LDS (the prologue). Costs are summed
latency / waves (cycles per wave)."""
import json, sys
d = sys.argv[1]
code = json.load(open(f"{d}/code.json"))["code"]
rows = sorted(code, key=lambda r: r[2])
if len(sys.argv) > 3:
    lo, hi = int(sys.argv[2]), int(sys.argv[3])
else:
    lo = 0
    hi = next(r[2] for r in rows if r[0].startswith("buffer_load") and " lds" in r[0])
top = int(sys.argv[4]) if len(sys.argv) > 4 else 20
sel = [r for r in rows if lo <= r[2] < hi and r[6]]
nw = max(r[6] for r in sel)
tot = sum(r[7] for r in sel) / nw
print(f"range idx [{lo},{hi}) waves {nw}: {tot:.0f} cycles/wave ({tot/2.37:.0f} ns), {len(sel)} instrs")
for r in sorted(sel, key=lambda r: -r[7])[:top]:
    print(f"{r[2]:5d} {r[7]/nw:7.0f} hits {r[6]:4d}  {r[0][:90]}")
