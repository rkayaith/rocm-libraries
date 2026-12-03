# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Per-wave timeline from an ATT ui_output dir, aligned across shader engines via realtime.json.

realtime.json: SE -> [[shader_cycle, realtime_tick], ...] (tick = 10 ns, from the 100 MHz clock).
Prints per traced wave: begin, first vmem->lds issue, first MFMA, last MFMA, first/last
store, end; in ns from the earliest aligned wave begin. Also the per-SE clock estimate.
"""
import glob
import json
import re
import statistics
import sys

sys.path.insert(0, __file__.rsplit("/", 1)[0])
from att_summary import klass  # noqa: E402

d = sys.argv[1]
code = {r[2]: r[0] for r in json.load(open(f"{d}/code.json"))["code"]}
rt = json.load(open(f"{d}/realtime.json"))
conv = {}
ghz = []
for se, pts in [(k, v) for k, v in rt.items() if k.startswith("SE") and isinstance(v, list)]:
    (s0, r0), (s1, r1) = pts[0], pts[-1]
    slope = (s1 - s0) / ((r1 - r0) * 10.0)  # cycles per ns
    ghz.append(slope)
    conv[int(se[2:])] = (s0, r0 * 10.0, slope)
print(f"shader clock from realtime.json: {statistics.median(ghz):.3f} GHz (min {min(ghz):.3f}, max {max(ghz):.3f})")


def ns(se, t):
    s0, r0, slope = conv[se]
    return r0 + (t - s0) / slope


rows = []
for f in glob.glob(f"{d}/se*_sm*_sl*_wv*.json"):
    m = re.search(r"se(\d+)_sm(\d+)_sl(\d+)_wv(\d+)", f)
    se = int(m.group(1))
    w = json.load(open(f))["wave"]
    marks = {}
    for t, typ, st, dur, idx in w["instructions"]:
        k = klass(code.get(idx, "?"))
        marks.setdefault("first " + k, t)
        marks["last " + k] = t
    rows.append((se, m.group(2), w, marks))
t0 = min(ns(se, w["begin"]) for se, _, w, _ in rows)
keys = [("vmem1", "first vmem->lds"), ("mfma1", "first mfma"), ("mfmaN", "last mfma"),
        ("store1", "first vmem store/atomic"), ("storeN", "last vmem store/atomic")]
print("wave(se.simd) begin " + " ".join(k for k, _ in keys) + " end   [ns from first begin]")
phase = {k: [] for k in ("prologue", "first-data", "mfma-span", "post-mfma", "total")}
for se, sm, w, marks in sorted(rows, key=lambda r: ns(r[0], r[2]["begin"])):
    b = ns(se, w["begin"]) - t0
    vals = {k: ns(se, marks[m]) - t0 for k, m in keys if m in marks}
    e = ns(se, w["end"]) - t0
    print(f"se{se:02d}.{sm} {b:7.0f} " + " ".join(f"{vals.get(k, float('nan')):7.0f}" for k, _ in keys) + f" {e:7.0f}")
    if "vmem1" in vals and "mfma1" in vals:
        phase["prologue"].append(vals["vmem1"] - b)
        phase["first-data"].append(vals["mfma1"] - vals["vmem1"])
        phase["mfma-span"].append(vals["mfmaN"] - vals["mfma1"])
        phase["post-mfma"].append(e - vals["mfmaN"])
        phase["total"].append(e - b)
print("median phase ns (waves that issued loads):",
      {k: round(statistics.median(v)) for k, v in phase.items() if v})
ends = [ns(se, w["end"]) - t0 for se, _, w, _ in rows]
print(f"last wave end {max(ends):.0f} ns; waves {len(rows)}")
