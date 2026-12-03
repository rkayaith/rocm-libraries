"""att_tiles2.py UI_DIR KERNEL.s: per XCD (se // 4) median cycle (from wave begin) at which each tile's K steps start
(code index of every '/* K step u' marker with u % KT == 0 is not unique in the folded loop, so use the loop-top index)."""
import glob, json, re, sys, statistics
from collections import defaultdict
d, ks = sys.argv[1], sys.argv[2]
code = {r[2]: r[0] for r in json.load(open(f"{d}/code.json"))["code"]}
lines = open(ks).read().split('\n'); st = next(i for i, l in enumerate(lines) if re.match(r'^Cijk\S*:$', l.strip()))
idx, marks, half = 0, [], None
for l in lines[st:]:
    s = l.strip()
    if not s or s.startswith('//'): continue
    if s.startswith('/*'):
        m = re.match(r'/\* tile (\d+) \*/', s)
        if m: marks.append(idx)
        continue
    if s == 'label_P16_Tile:': continue
    idx += 1
by = defaultdict(list)
for f in sorted(glob.glob(f"{d}/se*_sm*_sl*_wv*.json")):
    w = json.load(open(f))["wave"]
    if not w["instructions"]: continue
    se = int(re.search(r'se(\d+)_', f).group(1))
    ts = [i[0] - w["begin"] for i in w["instructions"] if i[4] in marks]
    by[se // 4].append(ts + [w["end"] - w["begin"]])
for x in sorted(by):
    v = by[x]; n = min(len(t) for t in v)
    print(f"xcd {x}:", ' '.join(f"{statistics.median(t[k] for t in v):7.0f}" for k in range(n)))
