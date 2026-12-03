"""att_when.py UI_DIR [LO HI]: median issue time (cycles since wave begin) of every code index in [LO, HI)."""
import glob, json, statistics, sys
from collections import defaultdict
d = sys.argv[1]; lo, hi = (int(sys.argv[2]), int(sys.argv[3])) if len(sys.argv) > 3 else (0, 10 ** 9)
code = {r[2]: r[0] for r in json.load(open(f"{d}/code.json"))["code"]}
ts = defaultdict(list)
for f in glob.glob(f"{d}/se*_sm*_sl*_wv*.json"):
    w = json.load(open(f))["wave"]; seen = set()
    for i in w["instructions"]:
        if lo <= i[4] < hi and i[4] not in seen:
            seen.add(i[4]); ts[i[4]].append(i[0] - w["begin"])
for k in sorted(ts):
    print(f"{k:5d} {statistics.median(ts[k]):7.0f} {len(ts[k]):4d}  {code.get(k, '?')[:100]}")
