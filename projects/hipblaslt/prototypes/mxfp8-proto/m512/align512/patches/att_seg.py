# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""att_seg.py UI_DIR [N]: per-wave segments (start -> first VMEM issue -> first MFMA -> last MFMA -> end) and,
for the first two segments, the top-N instructions by mean per-wave cycles (time until the wave's next issue)."""
import glob, json, re, statistics, sys
from collections import defaultdict
d = sys.argv[1]; N = int(sys.argv[2]) if len(sys.argv) > 2 else 15
code = {r[2]: r[0] for r in json.load(open(f"{d}/code.json"))["code"]}
waves = [json.load(open(f))["wave"] for f in sorted(glob.glob(f"{d}/se*_sm*_sl*_wv*.json"))]
waves = [w for w in waves if w["instructions"]]
seg = defaultdict(list); top = [defaultdict(int), defaultdict(int), defaultdict(int)]
for w in waves:
    ins = w["instructions"]; t = [i[0] for i in ins] + [w["end"]]
    asm = [code.get(i[4], "?") for i in ins]
    v = next(k for k, a in enumerate(asm) if re.match(r"^(buffer|global)_load", a))
    m = next(k for k, a in enumerate(asm) if a.startswith("v_mfma"))
    mN = max(k for k, a in enumerate(asm) if a.startswith("v_mfma"))
    seg["start->vmem1"].append(t[v] - w["begin"]); seg["vmem1->mfma1"].append(t[m] - t[v])
    seg["mfma1->mfmaN"].append(t[mN] - t[m]); seg["mfmaN->end"].append(w["end"] - t[mN])
    for k in range(0, m):
        top[0 if k < v else 1][(ins[k][4], asm[k])] += t[k + 1] - t[k]
    for k in range(mN, len(ins)):
        top[2][(ins[k][4], asm[k])] += t[k + 1] - t[k]
nw = len(waves)
print(f"waves {nw}; median cycles per segment: " + ", ".join(f"{k} {statistics.median(x):.0f}" for k, x in seg.items()))
for name, tb in zip(("start->vmem1", "vmem1->mfma1", "mfmaN->end"), top):
    tot = sum(tb.values()) / nw
    print(f"{name}: mean {tot:.0f} cycles/wave; top instructions (idx, mean cycles/wave):")
    for (idx, a), c in sorted(tb.items(), key=lambda x: -x[1])[:N]:
        print(f"  {idx:5d} {c / nw:7.0f}  {a[:90]}")
