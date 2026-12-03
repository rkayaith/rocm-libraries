"""att_tail.py UI_DIR [FROM_REGEX]: median per-instruction time from each wave's last MFMA (or first match of FROM_REGEX)
to wave end, in code order: idx, median cycles since anchor, median cycles to next issue, hits, asm."""
import glob, json, re, statistics, sys
from collections import defaultdict
d = sys.argv[1]; frm = sys.argv[2] if len(sys.argv) > 2 else None
code = {r[2]: r[0] for r in json.load(open(f"{d}/code.json"))["code"]}
at, dur = defaultdict(list), defaultdict(list); ends = []
for f in glob.glob(f"{d}/se*_sm*_sl*_wv*.json"):
    w = json.load(open(f))["wave"]; ins = w["instructions"]
    asm = [code.get(i[4], "?") for i in ins]
    if not any(a.startswith("v_mfma") for a in asm): continue
    if frm: k0 = next(k for k, a in enumerate(asm) if re.search(frm, a))
    else: k0 = max(k for k, a in enumerate(asm) if a.startswith("v_mfma"))
    t0 = ins[k0][0]; t = [i[0] for i in ins] + [w["end"]]
    for k in range(k0, len(ins)):
        at[ins[k][4]].append(t[k] - t0); dur[ins[k][4]].append(t[k + 1] - t[k])
    ends.append(w["end"] - t0)
print(f"waves {len(ends)}; anchor->end median {statistics.median(ends):.0f} cycles")
for k in sorted(at):
    print(f"{k:5d} {statistics.median(at[k]):7.0f} {statistics.median(dur[k]):6.0f} {len(at[k]):4d}  {code.get(k, '?')[:90]}")
