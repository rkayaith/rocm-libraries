"""att_waits.py UI_DIR [REGEX]: for each instruction matching REGEX (default waitcnt/mfma/barrier/first load), median
issue time since wave begin and median cycles to the next issue."""
import glob, json, re, statistics, sys
from collections import defaultdict
d = sys.argv[1]; rx = re.compile(sys.argv[2] if len(sys.argv) > 2 else r'^s_waitcnt|^s_barrier|^s_endpgm')
code = {r[2]: r[0] for r in json.load(open(f"{d}/code.json"))["code"]}
at, dur = defaultdict(list), defaultdict(list); n = 0
for f in glob.glob(f"{d}/se*_sm*_sl*_wv*.json"):
    w = json.load(open(f))["wave"]; ins = w["instructions"]
    if not any(code.get(i[4], '').startswith('v_mfma') for i in ins): continue
    n += 1; t = [i[0] for i in ins] + [w["end"]]
    for k, i in enumerate(ins):
        if rx.search(code.get(i[4], '')):
            at[i[4]].append(t[k] - w["begin"]); dur[i[4]].append(t[k + 1] - t[k])
print(f'waves {n}')
for k in sorted(at, key=lambda k: statistics.median(at[k])):
    print(f"{k:5d} at {statistics.median(at[k]):7.0f} dur {statistics.median(dur[k]):6.0f} n {len(at[k]):3d}  {code.get(k, '?')[:70]}")
