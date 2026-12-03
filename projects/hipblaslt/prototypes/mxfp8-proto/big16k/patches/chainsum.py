"""chainsum.py RUN.json... : chain table from repeated paired runs (rt.py time JSONs).
us = median over runs; delta = median (range) of the per-run paired delta vs the previous row; FlyDSL best = per-run
min over the FlyDSL configs; FlyDSL drift = change of the tuned FlyDSL median vs the previous run."""
import json, statistics, sys
rows = ['prod', 'tw8'] + [f'c{i}' for i in range(1, 11)]
runs = [json.load(open(f))['timing'] for f in sys.argv[1:]]
for r in runs:
    if 'fly' in r: r['flydsl'] = r.pop('fly')
med = lambda xs: statistics.median(xs)
fmt = lambda xs: f'{med(xs):+.2f} ({min(xs):+.2f} to {max(xs):+.2f})'
prev = None
for i, r in enumerate(runs):
    fly = {k: v['median_us'] for k, v in r.items() if k.startswith('f')}
    best = min(fly, key=fly.get)
    drift = '' if prev is None else f" drift {100 * (fly['flydsl'] / prev - 1):+.1f}%"
    prev = fly['flydsl']
    print(sys.argv[1 + i], {k: round(v, 2) for k, v in fly.items()}, 'best', best, drift)
for a, b in zip([None] + rows, rows):
    v = [r[b]['median_us'] for r in runs if b in r]
    d = [r[b]['median_us'] - r[a]['median_us'] for r in runs if a and a in r and b in r]
    print(f"{b:6s} {med(v):7.2f}  ({' / '.join(f'{x:.2f}' for x in v)})" + (f"  delta {fmt(d)}" if d else ''))
fb = [min(v['median_us'] for k, v in r.items() if k.startswith('f')) for r in runs]
ft = [r['flydsl']['median_us'] for r in runs]
print(f"FlyDSL tuned {med(ft):.2f} ({min(ft):.2f}-{max(ft):.2f}); best-of-configs {med(fb):.2f} ({min(fb):.2f}-{max(fb):.2f})")
last = rows[-1]
print(f"{last} - FlyDSL best per run: {fmt([r[last]['median_us'] - b for r, b in zip(runs, fb)])}; vs tuned {fmt([r[last]['median_us'] - t for r, t in zip(runs, ft)])}")
