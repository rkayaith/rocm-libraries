# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""summ.py TAG [SHAPE...] : per-shape tables from results/TAG-rR-SHAPE.json (accepted runs only).
FlyDSL best = faster of the named config and the tuned call within each run. Delta = ours - FlyDSL best per run;
data effect = kernel@recipe - kernel@probe per run (same run, same GPU). Medians and ranges over runs (us)."""
import json, sys, statistics as S, glob, re
from pathlib import Path
W = Path(__file__).resolve().parents[1]
tag = sys.argv[1]; want = sys.argv[2:]
files = sorted(glob.glob(str(W / f'results/{tag}-r*-*.json')))
by = {}
for f in files:
    m = re.match(rf'{tag}-r(\d+)-(.+)\.json', Path(f).name)
    if not m: continue
    g = W / f'results/idle/{tag}-r{m.group(1)}-{m.group(2)}-gate.json'
    if not g.exists() or not json.loads(g.read_text()).get('pass_'): continue
    by.setdefault(m.group(2), []).append(json.loads(Path(f).read_text()))
med = lambda v: S.median(v)
fmt = lambda v: f'{med(v):.2f} ({min(v):+.2f} to {max(v):+.2f})' if len(v) > 1 else f'{v[0]:+.2f}'
out = {}
for sh, runs in sorted(by.items(), key=lambda kv: (int(kv[0].split('_')[2]), int(kv[0].split('_')[0]))):
    if want and sh not in want: continue
    T, K, M = map(int, sh.split('_'))
    recs = [r for r in runs[0]['recipes']]
    order = ['probe', 'llm', 'swiglu', 'dsw', 'uniform', 'const', 'zero']
    recs = [d for d in order if d in recs] + [d for d in recs if d not in order]
    print(f'\n### M={M} N={T} K={K} ({len(runs)} runs)\n')
    print('| Recipe | hipbmm | FlyDSL tuned | FlyDSL best | Ours | Δ ours − FlyDSL best, median (range) | Ours − Ours@probe | FlyDSL best − its probe | hipbmm − its probe | Power W (ours / Fly best) | GFX MHz (ours / Fly best) |')
    print('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    res = {}
    for d in recs:
        t = lambda r, k: r['timing'][f'{k}@{d}']['median_us'] if f'{k}@{d}' in r['timing'] else None
        def best(r, dd=d):
            v = [r['timing'][f'{k}@{dd}']['median_us'] for k in ('fbest', 'flydsl') if f'{k}@{dd}' in r['timing']]
            return min(v)
        def bestk(r, dd=d):
            v = [(r['timing'][f'{k}@{dd}']['median_us'], k) for k in ('fbest', 'flydsl') if f'{k}@{dd}' in r['timing']]
            return min(v)[1]
        ours = [t(r, 'ours') for r in runs]; prod = [t(r, 'prod') for r in runs]; tuned = [t(r, 'flydsl') for r in runs]
        fb = [best(r) for r in runs]; dl = [o - b for o, b in zip(ours, fb)]
        do = [t(r, 'ours') - t(r.__class__(r), 'ours') if False else r['timing'][f'ours@{d}']['median_us'] - r['timing']['ours@probe']['median_us'] for r in runs] if 'probe' in recs else None
        dfb = [best(r) - best(r, 'probe') for r in runs] if 'probe' in recs else None
        dp = [r['timing'][f'prod@{d}']['median_us'] - r['timing']['prod@probe']['median_us'] for r in runs] if 'probe' in recs else None
        pw = lambda k: med([r['timing'][f'{k}@{d}']['power_w'] for r in runs if r['timing'][f'{k}@{d}'].get('power_w')] or [0])
        ck = lambda k: med([r['timing'][f'{k}@{d}']['sclk_mhz'] for r in runs if r['timing'][f'{k}@{d}'].get('sclk_mhz')] or [0])
        bk = S.mode([bestk(r) for r in runs])
        print(f'| {d} | {med(prod):.2f} | {med(tuned):.2f} | {med(fb):.2f} | {med(ours):.2f} | {fmt(dl)} | {fmt(do)} | {fmt(dfb)} | {fmt(dp)} | {pw("ours"):.0f} / {pw(bk):.0f} | {ck("ours"):.0f} / {ck(bk):.0f} |')
        res[d] = dict(prod=med(prod), tuned=med(tuned), fly_best=med(fb), ours=med(ours), delta=med(dl), delta_range=[min(dl), max(dl)],
                      ours_vs_probe=med(do), fly_best_vs_probe=med(dfb), prod_vs_probe=med(dp), runs=len(runs))
    out[sh] = res
(W / f'results/summary-{tag}.json').write_text(json.dumps(out, indent=1))
