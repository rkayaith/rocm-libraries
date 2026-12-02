# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Dump one traced wave's instruction stream (ATT ui_output) with gaps.
Usage: wave_trace.py UI_DIR WAVE_JSON [from_idx] [min_gap_cycles]
Prints instructions from the first visit of code index from_idx (default: last MFMA) on, flagging
the cycles until the next instruction issues."""
import json, sys
d, wf = sys.argv[1], sys.argv[2]
code = {r[2]: r[0] for r in json.load(open(f"{d}/code.json"))["code"]}
ins = json.load(open(f"{d}/{wf}"))["wave"]["instructions"]
mg = int(sys.argv[4]) if len(sys.argv) > 4 else 40
if len(sys.argv) > 3 and sys.argv[3] != "-":
    k = next(i for i, x in enumerate(ins) if x[4] == int(sys.argv[3]))
else:
    k = max(i for i, x in enumerate(ins) if code.get(x[4], "").startswith("v_mfma"))
t0 = ins[k][0]
for i in range(k, len(ins)):
    t, idx = ins[i][0], ins[i][4]
    gap = (ins[i + 1][0] - t) if i + 1 < len(ins) else 0
    if gap >= mg or i == k:
        print(f"{(t - t0):7d} +{gap:6d} {idx:5d} {code.get(idx, '?')[:80]}")
print("end", ins[-1][0] - t0, "cycles after start point")
