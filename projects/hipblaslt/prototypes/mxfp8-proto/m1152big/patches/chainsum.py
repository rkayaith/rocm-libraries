"""chainsum.py SHAPE ROW... : chain summary over results/u{1,2,3}-SHAPE.json: per-row median over runs, paired Δ vs the previous
row (median and range of per-run differences), final - FlyDSL best of each run (best of every FlyDSL label: flydsl, fs*, fb*),
final - hipbmm default. Rows: labels in chain order (first = prod)."""
import json, statistics, sys
sh = sys.argv[1]; rows = sys.argv[2:]
runs = [json.load(open(f'results/u{r}-{sh}.json')) for r in (1, 2, 3)]
t = [{k: v['median_us'] for k, v in r['timing'].items()} for r in runs]
fly = [{k: v for k, v in x.items() if k == 'flydsl' or k.startswith('fs') or k.startswith('fb')} for x in t]
med = lambda xs: statistics.median(xs)
rng = lambda xs: f'{min(xs):+.2f} to {max(xs):+.2f}'
print(f'{sh}: runs', [r['slots'] for r in runs], 'slot rotation MiB', [round(r['slot_check']['prod']['rotation_MiB']) for r in runs])
for n, lab in enumerate(rows):
    v = [x[lab] for x in t]
    s = f'{lab:12s} {med(v):8.2f}  per run ' + ' / '.join(f'{x:.2f}' for x in v)
    if n:
        d = [x[lab] - x[rows[n - 1]] for x in t]
        s += f'   Δ vs {rows[n - 1]} {med(d):+.2f} ({rng(d)})'
    print(s)
best = [min(f.items(), key=lambda kv: kv[1]) for f in fly]
print('FlyDSL tuned', f"{med([x['flydsl'] for x in t]):.2f}", 'per run', [round(x['flydsl'], 2) for x in t])
print('FlyDSL best per run', [(k, round(v, 2)) for k, v in best], 'median', f'{med([v for k, v in best]):.2f}')
fin = rows[-1]
d = [x[fin] - b[1] for x, b in zip(t, best)]; print(f'{fin} - FlyDSL best: {med(d):+.2f} ({rng(d)})')
d = [x[fin] - x['flydsl'] for x in t]; print(f'{fin} - FlyDSL tuned: {med(d):+.2f} ({rng(d)})')
d = [x[fin] - x['prod'] for x in t]; print(f'{fin} - hipbmm default: {med(d):+.2f} ({rng(d)})')
for k in [k for k in t[0] if k.startswith('dg')]:
    d = [x[k] - x[fin] for x in t]; print(f'ablation {k} - {fin}: {med(d):+.2f} ({rng(d)})')
tel = [r['telemetry'] for r in runs]
print('power median W', [x['power_w']['median'] for x in tel], 'sclk median MHz', [x['sclk_mhz']['median'] for x in tel])
