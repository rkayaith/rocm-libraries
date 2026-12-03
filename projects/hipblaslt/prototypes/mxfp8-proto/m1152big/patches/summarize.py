#!/usr/bin/env python3
"""summarize.py RESULTS_DIR [PREFIXES]: per-shape table from paired timing runs PREFIX-SHAPE.json (default t1 t2 t3).
Per run: FlyDSL best = fastest validated FlyDSL row of that run (tuned production call 'flydsl' + named configs f*);
ours = the hipBLASLt-side kernel with the lowest median over runs (variants other than prod). µs = median over runs;
Δ = median (min..max) of the per-run paired differences ours - FlyDSL best (and ours - prod)."""
import json, sys, glob, statistics as st, os, re
d = sys.argv[1]; pre = sys.argv[2].split(',') if len(sys.argv) > 2 else ['u1', 'u2', 'u3', 't1', 't2', 't3']
AUTO = len(sys.argv) <= 2   # default: per shape the u1..u3 runs if present, else t1..t3 (T=1/4 ran as t1..t3)
shapes = sorted({re.sub(r'^[a-z0-9]+-', '', os.path.basename(f)[:-5]) for p in pre for f in glob.glob(f'{d}/{p}-*.json')},
                key=lambda s: [int(x) for x in s.split('_')])
rows = []
for sh in shapes:
    runs = []
    pp = pre
    if AUTO:
        pp = ['u1', 'u2', 'u3'] if os.path.exists(f'{d}/u1-{sh}.json') else ['t1', 't2', 't3']
    for p in pp:
        f = f'{d}/{p}-{sh}.json'
        if not os.path.exists(f): continue
        r = json.load(open(f))
        if 'timing' not in r: continue
        runs.append(({k: v['median_us'] for k, v in r['timing'].items()}, r))
    if not runs: continue
    T, H1, H2 = map(int, sh.split('_'))
    fly = lambda t: {k: v for k, v in t.items() if k == 'flydsl' or re.match(r'^fs?\d+$', k)}
    ours = lambda t: {k: v for k, v in t.items() if k != 'prod' and k not in fly(t)}
    names = {}
    for t, r in runs:
        for k in fly(t):
            names[k] = (r['check'].get(k) or {}).get('kernel_name') or 'tuned (production call)'
    cand = set.intersection(*[set(ours(t)) for t, _ in runs]) if runs else set()
    med = lambda k: st.median(t[k] for t, _ in runs)
    best_ours = min(cand, key=med) if cand else None
    fb = [min(fly(t).values()) for t, _ in runs]; fbn = [min(fly(t), key=fly(t).get) for t, _ in runs]
    row = dict(shape=sh, M=H2, N=T, K=H1, runs=len(runs), prod=med('prod'), fly_tuned=med('flydsl') if all('flydsl' in t for t, _ in runs) else None,
               fly_best=st.median(fb), fly_best_names=[names[n] for n in fbn], ours=best_ours, ours_us=med(best_ours) if best_ours else None,
               ours_all={k: round(med(k), 3) for k in sorted(cand, key=med)})
    if best_ours:
        dd = [t[best_ours] - min(fly(t).values()) for t, _ in runs]; dp = [t[best_ours] - t['prod'] for t, _ in runs]
        row.update(d_fly=st.median(dd), d_fly_rng=(min(dd), max(dd)), d_prod=st.median(dp))
    gates = []
    for p in pp:
        g = f'{d}/idle/{p}-{sh}-gate.txt'
        if os.path.exists(g): gates.append('PASS' in open(g).read())
    row['gates'] = f'{sum(gates)}/{len(gates)}'
    tel = [r.get('telemetry') or {} for _, r in runs]
    row['power_w'] = [round((x.get('power_w') or {}).get('median', 0)) for x in tel]
    row['sclk'] = [round((x.get('sclk_mhz') or {}).get('median', 0)) for x in tel]
    rows.append(row)
json.dump(rows, open(f'{d}/summary.json', 'w'), indent=1)
for r in rows:
    print(f"{r['M']:>6} {r['N']:>6} {r['K']:>5} prod {r['prod']:9.3f} flyT {r['fly_tuned'] or 0:9.3f} flyB {r['fly_best']:9.3f} ours {r['ours_us'] or 0:9.3f} ({r['ours']}) "
          f"d {r.get('d_fly', 0):+8.3f} [{r.get('d_fly_rng', (0, 0))[0]:+.3f},{r.get('d_fly_rng', (0, 0))[1]:+.3f}] runs {r['runs']} gates {r['gates']} {r['power_w']} {r['sclk']}")
