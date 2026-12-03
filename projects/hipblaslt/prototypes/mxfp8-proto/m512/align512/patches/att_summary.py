# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Summarize a rocprofv3 ATT ui_output directory.

Usage: att_summary.py <ui_output dir> [--phases]

code.json rows: [asm, _, index, source, _, pc, hits, latency_cycles, stall_cycles, idle].
Wave files: begin/end in shader cycles; instructions = [time, type, stall, duration, code index].

Prints: traced waves (count, duration stats), cycle totals by instruction class
(summed latency over all traced waves, as % of summed wave lifetime), and with
--phases a per-wave phase breakdown keyed by instruction class boundaries.
"""
import glob
import json
import re
import statistics
import sys
from collections import defaultdict

CLASSES = [
    ("wait vmcnt", r"^s_waitcnt.*vmcnt"),
    ("wait lgkmcnt", r"^s_waitcnt"),
    ("s_barrier", r"^s_barrier"),
    ("mfma", r"^v_mfma"),
    ("vmem->lds", r"^buffer_load.* lds"),
    ("vmem load", r"^(buffer|global)_load"),
    ("vmem store/atomic", r"^(buffer|global)_(store|atomic)"),
    ("lds", r"^ds_"),
    ("smem", r"^s_load|^s_buffer_load"),
    ("branch/sleep", r"^s_(cbranch|branch|setpc|getpc|sleep|endpgm)"),
    ("salu", r"^s_"),
    ("valu", r"^v_"),
]


def klass(asm):
    for name, pat in CLASSES:
        if re.search(pat, asm):
            return name
    return "other"


def main():
    d = sys.argv[1]
    code = json.load(open(f"{d}/code.json"))["code"]
    by_idx = {row[2]: row for row in code}
    waves = []
    for f in sorted(glob.glob(f"{d}/se*_sm*_sl*_wv*.json")):
        w = json.load(open(f))["wave"]
        if w["instructions"]:
            waves.append((f.rsplit("/", 1)[1], w))
    t0 = min(w["begin"] for _, w in waves)
    durs = [w["end"] - w["begin"] for _, w in waves]
    life = sum(durs)
    print(f"traced waves: {len(waves)}; wave lifetime cycles median {statistics.median(durs):.0f} "
          f"min {min(durs)} max {max(durs)}; begin offsets {min(w['begin'] - t0 for _, w in waves)}.."
          f"{max(w['begin'] - t0 for _, w in waves)}; last end {max(w['end'] - t0 for _, w in waves)}")
    # cycle accounting from per-wave instruction records: duration of each issued instruction
    # (time until next issue of the same wave) attributed to the instruction class.
    acc = defaultdict(int)
    stall = defaultdict(int)
    hits = defaultdict(int)
    for _, w in waves:
        ins = w["instructions"]
        for i, (t, typ, st, dur, idx) in enumerate(ins):
            nxt = ins[i + 1][0] if i + 1 < len(ins) else w["end"]
            k = klass(by_idx[idx][0]) if idx in by_idx else "other"
            acc[k] += nxt - t
            stall[k] += st
            hits[k] += 1
    total = sum(acc.values())
    print(f"sum of issue-to-next-issue cycles over waves: {total} (wave lifetime sum {life})")
    print("| class | instructions/wave | cycles/wave | % of wave time | stall cycles/wave |")
    print("|---|---:|---:|---:|---:|")
    n = len(waves)
    for k, v in sorted(acc.items(), key=lambda kv: -kv[1]):
        print(f"| {k} | {hits[k] / n:.1f} | {v / n:.0f} | {100 * v / total:.1f} | {stall[k] / n:.0f} |")
    # top individual instructions by summed latency
    rows = sorted(code, key=lambda r: -(r[7] or 0))[:15]
    print("\ntop instructions by summed latency (code.json):")
    for r in rows:
        if r[6]:
            print(f"  idx {r[2]:5d} hits {r[6]:5d} lat/hit {r[7] / r[6]:8.0f} stall/hit {r[8] / r[6]:8.0f}  {r[0][:90]}")
    if "--phases" in sys.argv:
        # prologue: begin .. first vmem->lds issue
        pro = defaultdict(int)
        pro_n = defaultdict(int)
        pro_top = defaultdict(int)
        for _, w in waves:
            ins = w["instructions"]
            for i, (t, typ, st, dur, idx) in enumerate(ins):
                asm = by_idx[idx][0] if idx in by_idx else "?"
                k = klass(asm)
                if k == "vmem->lds":
                    break
                nxt = ins[i + 1][0] if i + 1 < len(ins) else w["end"]
                pro[k] += nxt - t
                pro_n[k] += 1
                pro_top[(idx, asm)] += nxt - t
        n = len(waves)
        print("\nprologue (wave begin .. first vmem->lds), per wave:")
        print(f"  total cycles {sum(pro.values()) / n:.0f}, instructions {sum(pro_n.values()) / n:.0f}")
        for k, v in sorted(pro.items(), key=lambda kv: -kv[1]):
            print(f"  {k:18s} n={pro_n[k] / n:6.1f} cycles={v / n:7.0f}")
        for (idx, asm), v in sorted(pro_top.items(), key=lambda kv: -kv[1])[:10]:
            print(f"    idx {idx:5d} cycles/wave {v / n:6.0f}  {asm[:80]}")
        print("\nper-wave timeline (cycles from first traced wave begin):")
        for name, w in waves[:12]:
            ins = w["instructions"]
            marks = {}
            for t, typ, st, dur, idx in ins:
                k = klass(by_idx[idx][0]) if idx in by_idx else "other"
                marks.setdefault("first " + k, t)
                marks["last " + k] = t
            keys = ["first vmem->lds", "first mfma", "last mfma", "first vmem store/atomic", "last vmem store/atomic"]
            print(f"  {name}: begin {w['begin'] - t0} " + " ".join(
                f"{k.replace(' ', '_')}={marks[k] - t0}" for k in keys if k in marks) + f" end {w['end'] - t0}")


if __name__ == "__main__":
    main()
