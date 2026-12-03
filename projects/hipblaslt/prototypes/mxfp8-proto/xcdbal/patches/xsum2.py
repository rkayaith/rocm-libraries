"""xsum2.py RUNS...: per shape (results/x<run>-SHAPE.json) base/new/FlyDSL best medians over runs and paired deltas (median, range)."""
import json, sys, glob, statistics, os
runs = sys.argv[1:]
shapes = sorted({os.path.basename(f)[len('x1-'):-5] for r in runs for f in glob.glob(f'results/x{r}-*.json')})
for sh in shapes:
    rows = []
    for r in runs:
        f = f'results/x{r}-{sh}.json'
        if not os.path.exists(f): continue
        t = {k: v['median_us'] for k, v in json.load(open(f))['timing'].items()}
        fb = min((v, k) for k, v in t.items() if k.startswith(('fs', 'f1x0', 'flydsl')))
        rows.append((t['base'], t['new'], fb[0], fb[1], t['prod']))
    if not rows: continue
    md = lambda xs: statistics.median(xs)
    d1 = sorted(r[1] - r[0] for r in rows); d2 = sorted(r[1] - r[2] for r in rows); d0 = sorted(r[0] - r[2] for r in rows)
    T, H1, H2 = sh.split('_')
    print(f'M={H2} N={T} K={H1} n={len(rows)} prod {md([r[4] for r in rows]):.2f} base {md([r[0] for r in rows]):.2f} new {md([r[1] for r in rows]):.2f} '
          f'flybest {md([r[2] for r in rows]):.2f} ({",".join(sorted(set(r[3] for r in rows)))}) | new-base {md(d1):+.2f} ({d1[0]:+.2f}..{d1[-1]:+.2f}) '
          f'| new-fly {md(d2):+.2f} ({d2[0]:+.2f}..{d2[-1]:+.2f}) | base-fly {md(d0):+.2f}')
