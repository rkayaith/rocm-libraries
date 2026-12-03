"""att_waves.py UI_DIR: per-wave begin/end (cycles from the earliest wave begin) grouped by shader engine (XCD = se // 4)."""
import glob, json, re, sys
from collections import defaultdict
d = sys.argv[1]
rows = []
for f in sorted(glob.glob(f"{d}/se*_sm*_sl*_wv*.json")):
    w = json.load(open(f))["wave"]
    if not w["instructions"]: continue
    se = int(re.search(r'se(\d+)_', f).group(1))
    rows.append((se, w["begin"], w["end"]))
t0 = min(r[1] for r in rows)
by = defaultdict(list)
for se, b, e in rows: by[se // 4].append((b - t0, e - t0))
for x in sorted(by):
    v = by[x]; print(f"xcd {x}: waves {len(v)} begin {min(b for b, e in v):7.0f}-{max(b for b, e in v):7.0f} end {min(e for b, e in v):7.0f}-{max(e for b, e in v):7.0f} life med {sorted(e - b for b, e in v)[len(v) // 2]:7.0f}")
