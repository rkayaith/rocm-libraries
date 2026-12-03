# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""summ.py SHAPE ROW[,ROW...] [--runs fin1,fin2,fin3]: medians (per-run values) and paired deltas of the final runs.

For each run results/<run>-SHAPE.json: per-label median_us; FlyDSL best = fastest of 'flydsl' and every 'fs*' label of
that run (with its kernelName). Prints each ROW's median (per run), delta vs the previous ROW, delta vs FlyDSL best and vs
FlyDSL tuned: median (min to max) of the per-run paired differences. Extra labels: --vs LABEL=REF prints LABEL - REF.
"""
import json, statistics, sys
from pathlib import Path
W = Path(__file__).resolve().parents[1]
sh = sys.argv[1]; rows = sys.argv[2].split(',')
runs = 'fin1,fin2,fin3'.split(',')
vs = []
a = sys.argv[3:]
while a:
    k = a.pop(0)
    if k == '--runs': runs = a.pop(0).split(',')
    elif k == '--vs': vs.append(a.pop(0).split('='))
R = []
for r in runs:
    d = json.loads((W / f'results/{r}-{sh}.json').read_text())
    t = {k: v['median_us'] for k, v in d['timing'].items()}
    fl = {k: v for k, v in t.items() if k == 'flydsl' or k.startswith('fs')}
    best = min(fl, key=fl.get)
    name = d['check'][best].get('kernel_name') or 'tuned (production call)'
    R.append(dict(run=r, t=t, best=fl[best], best_name=name, tuned=t['flydsl'], tel=d.get('telemetry', {})))
med = lambda xs: statistics.median(xs)
f = lambda xs: f'{med(xs):+.3f} ({min(xs):+.3f} to {max(xs):+.3f})'
print(f'shape {sh}; runs', ', '.join(r['run'] for r in R))
print('FlyDSL best per run:', ', '.join(f"{r['best']:.3f} ({r['best_name'].replace('flydsl_bmm_mxfp8_mfma_', '')})" for r in R))
print('FlyDSL tuned per run:', ', '.join(f"{r['tuned']:.3f}" for r in R))
print('prod per run:', ', '.join(f"{r['t']['prod']:.3f}" for r in R), 'sacL/sacR:', ', '.join(f"{r['t']['sacL']:.3f}/{r['t']['sacR']:.3f}" for r in R))
print('power W / sclk MHz medians:', ', '.join(f"{r['tel'].get('power_w', {}).get('median')}/{r['tel'].get('sclk_mhz', {}).get('median')}" for r in R))
prev = 'prod'
for row in rows:
    vals = [r['t'][row] for r in R]
    dp = [r['t'][row] - r['t'][prev] for r in R]
    db = [r['t'][row] - r['best'] for r in R]
    dt = [r['t'][row] - r['tuned'] for r in R]
    print(f"| {row} | {med(vals):.3f} ({', '.join(f'{v:.3f}' for v in vals)}) | vs {prev} {f(dp)} | vs FlyDSL best {f(db)} | vs tuned {f(dt)} |")
    prev = row
for lab, ref in vs:
    print(f"| {lab} - {ref} | {f([r['t'][lab] - r['t'][ref] for r in R])} |")
print('FlyDSL best median', f"{med([r['best'] for r in R]):.3f}", 'tuned median', f"{med([r['tuned'] for r in R]):.3f}", 'prod median', f"{med([r['t']['prod'] for r in R]):.3f}")
