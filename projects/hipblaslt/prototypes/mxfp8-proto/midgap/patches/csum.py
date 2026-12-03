#!/usr/bin/env python3
"""csum.py CHAIN FINAL RUN.json... : per-variant median over runs (µs) and paired Δ (median, min..max of the per-run
differences): CHAIN rows (comma-separated) vs the previous chain row, every other row vs FINAL, and FINAL vs the fastest
FlyDSL call of each run (FlyDSL best) and vs the tuned call."""
import json, statistics, sys
chain = sys.argv[1].split(','); fin = sys.argv[2]
runs = [json.load(open(f))['timing'] for f in sys.argv[3:]]
us = [{k: v['median_us'] for k, v in r.items()} for r in runs]
isfly = lambda k: k == 'flydsl' or k.startswith(('fs', 'fb', 'w'))
def row(a, b):
    d = [u[a] - u[b] for u in us if a in u and b in u]
    return f'{statistics.median(d):+.3f} ({min(d):+.3f} to {max(d):+.3f})' if d else ''
def med(a):
    v = [u[a] for u in us if a in u]; return f'{statistics.median(v):.3f}' + (f" ({', '.join(f'{x:.3f}' for x in v)})" if len(v) > 1 else '')
print(f'runs: {len(us)}; chain rows: Δ vs previous row; other rows: Δ vs {fin}')
print('| variant | µs median (per run) | Δ |')
for i, k in enumerate(chain):
    print(f'| {k} | {med(k)} | {row(k, chain[i - 1]) if i else ""} |')
for k in sorted(set().union(*us)):
    if k in chain or k.startswith('sac') or k == 'prod' or isfly(k):
        continue
    print(f'| {k} | {med(k)} | {row(k, fin)} |')
for k in ['sac0', 'sac1', 'prod'] + sorted(k for k in set().union(*us) if isfly(k)):
    print(f'| {k} | {med(k)} | {row(k, fin)} |')
fb = [min((v, k) for k, v in u.items() if isfly(k)) for u in us]
d = [u[fin] - f[0] for u, f in zip(us, fb)]
print(f'FlyDSL best per run: {[(round(v, 3), k) for v, k in fb]}; median {statistics.median(v for v, _ in fb):.3f}')
print(f'{fin} - FlyDSL best: {statistics.median(d):+.3f} ({min(d):+.3f} to {max(d):+.3f}); {fin} - FlyDSL tuned: {row(fin, "flydsl")}')
