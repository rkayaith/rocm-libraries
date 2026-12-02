# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Print one traced wave's executed instruction stream (ATT ui_output) with per-instruction issue gaps.
Usage: trace.py UI_DIR WAVE_JSON [start_pos] [count] [min_gap]
start_pos/count index the wave's executed-instruction list (default: whole wave)."""
import json, sys
d, wf = sys.argv[1], sys.argv[2]
code = {r[2]: r[0] for r in json.load(open(f"{d}/code.json"))["code"]}
ins = json.load(open(f"{d}/{wf}"))["wave"]["instructions"]
s = int(sys.argv[3]) if len(sys.argv) > 3 else 0
n = int(sys.argv[4]) if len(sys.argv) > 4 else len(ins)
mg = int(sys.argv[5]) if len(sys.argv) > 5 else 0
t0 = ins[0][0]
for i in range(s, min(len(ins), s + n)):
    t, idx = ins[i][0], ins[i][4]
    gap = (ins[i + 1][0] - t) if i + 1 < len(ins) else 0
    if gap >= mg:
        print(f"{i:5d} {(t - t0):7d} +{gap:5d} {idx:5d} {code.get(idx, '?')[:90]}")
print("end", ins[-1][0] - t0, "cycles; n", len(ins))
