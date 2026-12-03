#!/usr/bin/env python3
"""summ2.py PREFIX SHAPE CHAIN [...]: over runs results/{PREFIX}{1,2,3,..}-SHAPE.json: median (per-run values) per label,
paired Δ between consecutive CHAIN labels and of each label vs FlyDSL best of the same run (median (min..max)).
CHAIN: comma list of labels (e.g. v0,v1,v2). Labels 'fbest' = fastest FlyDSL row per run."""
import json, sys, glob, statistics as st, re
pre, shape, chain = sys.argv[1], sys.argv[2], sys.argv[3].split(',')
fs = sorted(glob.glob(f'results/{pre}[0-9]*-{shape}.json'))
fs = [f for f in fs if re.fullmatch(rf'results/{re.escape(pre)}\d+-{shape}\.json', f)]
runs = []
for f in fs:
    tm = json.load(open(f))['timing']; med = {k: v['median_us'] for k, v in tm.items()}
    fl = {k: v for k, v in med.items() if k == 'flydsl' or k.startswith('f')}
    fb = min(fl, key=fl.get); med['fbest'] = fl[fb]; med['_fbname'] = fb; runs.append(med)
def agg(xs): return f'{st.median(xs):+.3f} ({min(xs):+.3f}..{max(xs):+.3f})'
print(f'{shape}: {len(runs)} runs; FlyDSL best per run:', [(r["_fbname"], round(r["fbest"], 3)) for r in runs])
prev = None
for lab in chain:
    vals = [r[lab] for r in runs if lab in r]
    if not vals: continue
    s = f'  {lab:8s} {st.median(vals):.3f} [{", ".join(f"{v:.3f}" for v in vals)}]  vs fbest {agg([r[lab] - r["fbest"] for r in runs if lab in r])}'
    if prev: s += f'  vs {prev} {agg([r[lab] - r[prev] for r in runs if lab in r and prev in r])}'
    print(s); prev = lab
for lab in ('sacL', 'sacR', 'prod', 'flydsl'):
    vals = [r[lab] for r in runs if lab in r]
    if vals: print(f'  {lab:8s} {st.median(vals):.3f} [{", ".join(f"{v:.3f}" for v in vals)}]')
