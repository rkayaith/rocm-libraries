# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""sumpt.py TAG [SHAPE...] : per-shape tables from sustained runs results/TAG-rR-SHAPE.json (dp.py ptime; accepted gates only).
Per run and variant: mean over the forward and reverse 3 s windows of us, W, MHz, mJ/call. FlyDSL best = faster of the named
config and the tuned call within each run. Delta = ours - FlyDSL best per run; data effect = kernel@recipe - kernel@probe per run."""
import json, sys, statistics as S, glob, re
from pathlib import Path
W = Path(__file__).resolve().parents[1]
tag = sys.argv[1]; want = sys.argv[2:]
by = {}
for f in sorted(glob.glob(str(W / f'results/{tag}-r*-*.json'))):
    m = re.match(rf'{tag}-r(\d+)-(.+)\.json', Path(f).name)
    if not m: continue
    g = W / f'results/idle/{tag}-r{m.group(1)}-{m.group(2)}-gate.json'
    if not g.exists() or not json.loads(g.read_text()).get('pass_'): continue
    by.setdefault(m.group(2), []).append(json.loads(Path(f).read_text()))
med = S.median
fmt = lambda v: (f'{med(v):+.2f} ({min(v):+.2f} to {max(v):+.2f})' if len(v) > 1 else f'{v[0]:+.2f}')
ORDER = ['probe', 'llm', 'swiglu', 'dsw', 'uniform', 'const', 'zero']
out = {}
for sh, runs in sorted(by.items(), key=lambda kv: (int(kv[0].split('_')[2]), int(kv[0].split('_')[0]))):
    if want and sh not in want: continue
    T, K, M = map(int, sh.split('_'))
    recs = [d for d in ORDER if d in runs[0]['recipes']] + [d for d in runs[0]['recipes'] if d not in ORDER]
    def v(r, k, d, f='us'):
        p = r['ptime'].get(f'{k}@{d}')
        return sum(x[f] for x in p) / len(p) if p else None
    def best(r, d, f='us'):
        c = [(v(r, k, d), k) for k in ('fbest', 'flydsl') if v(r, k, d) is not None]
        k = min(c)[1]; return v(r, k, d, f), k
    print(f'\n### M={M} N={T} K={K} ({len(runs)} sustained runs)\n')
    print('| Recipe | hipbmm | FlyDSL tuned | FlyDSL best | Ours | Δ ours − FlyDSL best | Ours vs its probe | FlyDSL best vs its probe | hipbmm vs its probe | W ours / Fly best / hipbmm | MHz ours / Fly best / hipbmm | mJ per call ours / Fly best |')
    print('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    res = {}
    for d in recs:
        ours = [v(r, 'ours', d) for r in runs]; prod = [v(r, 'prod', d) for r in runs]; tuned = [v(r, 'flydsl', d) for r in runs]
        fb = [best(r, d)[0] for r in runs]; dl = [o - b for o, b in zip(ours, fb)]
        do = [v(r, 'ours', d) - v(r, 'ours', 'probe') for r in runs]
        dfb = [best(r, d)[0] - best(r, 'probe')[0] for r in runs]
        dp = [v(r, 'prod', d) - v(r, 'prod', 'probe') for r in runs]
        f = lambda key, fld: med([v(r, key, d, fld) for r in runs])
        fbf = lambda fld: med([best(r, d, fld)[0] for r in runs])
        print(f'| {d} | {med(prod):.2f} | {med(tuned):.2f} | {med(fb):.2f} | {med(ours):.2f} | {fmt(dl)} | {fmt(do)} | {fmt(dfb)} | {fmt(dp)} | '
              f'{f("ours", "power_w"):.0f} / {fbf("power_w"):.0f} / {f("prod", "power_w"):.0f} | {f("ours", "sclk_mhz"):.0f} / {fbf("sclk_mhz"):.0f} / {f("prod", "sclk_mhz"):.0f} | '
              f'{f("ours", "energy_mj_per_call"):.2f} / {fbf("energy_mj_per_call"):.2f} |')
        res[d] = dict(prod=med(prod), tuned=med(tuned), fly_best=med(fb), ours=med(ours), delta=med(dl), delta_range=[min(dl), max(dl)],
                      ours_vs_probe=med(do), fly_best_vs_probe=med(dfb), prod_vs_probe=med(dp), runs=len(runs),
                      fly_best_config=[best(r, d)[1] for r in runs],
                      ours_w=f('ours', 'power_w'), ours_mhz=f('ours', 'sclk_mhz'), fly_w=fbf('power_w'), fly_mhz=fbf('sclk_mhz'))
    out[sh] = res
(W / f'results/summary-{tag}.json').write_text(json.dumps(out, indent=1))
