#!/usr/bin/env python3
"""chainsum.py SHAPE RUN.json... : per-variant median over runs (µs) and paired Δ (median, min..max of per-run differences)
for the chain rows, leave-one-out, tried and diagnostic rows, and the finals vs FlyDSL best (fastest FlyDSL call of each run)."""
import json, statistics, sys
sh = sys.argv[1]; runs = [json.load(open(f))['timing'] for f in sys.argv[2:]]
us = [{k: v['median_us'] for k, v in r.items()} for r in runs]
fly = lambda u: min((v, k) for k, v in u.items() if k == 'flydsl' or k.startswith(('fs', 'wb', 'fb')))
chain = ['prod', 'n1', 'n2', 'n3', 'n4', 'n5', 'n6'] if sh == '512' else ['prod', 'e8nt', 'm2', 'm3', 'm4', 'm5', 'm6', 'm7']
fin = chain[-1]
def row(a, b):
    d = [u[a] - u[b] for u in us if a in u and b in u]
    return f'{statistics.median(d):+.3f} ({min(d):+.3f} to {max(d):+.3f})' if d else ''
def med(a):
    v = [u[a] for u in us if a in u]; return f'{statistics.median(v):.3f}' + (f" ({', '.join(f'{x:.3f}' for x in v)})" if len(v) > 1 else '')
print('| variant | µs median (per run) | Δ vs previous chain row / vs final |')
for i, k in enumerate(chain):
    prev = chain[i - 1] if i > 0 else None
    if k == 'm2': prev = None   # N=2048 chain starts at m2 (e8nt is the coverage reference row)
    print(f'| {k} | {med(k)} | {row(k, prev) if prev and prev != "prod" else ""} |')
allk = sorted(set().union(*us))
for k in allk:
    if k in chain or k == 'sac' or k == 'flydsl' or k.startswith(('fs', 'wb')):
        continue
    print(f'| {k} | {med(k)} | {row(k, fin)} |')
for k in ['sac', 'flydsl'] + sorted(k for k in allk if k.startswith(('fs', 'wb'))):
    print(f'| {k} | {med(k)} | {row(k, fin)} |')
fb = [fly(u) for u in us]
d = [u[fin] - f[0] for u, f in zip(us, fb)]
print(f'FlyDSL best per run: {[(round(v, 3), k) for v, k in fb]}; median {statistics.median(v for v, _ in fb):.3f}')
print(f'final - FlyDSL best: {statistics.median(d):+.3f} ({min(d):+.3f} to {max(d):+.3f})')
dt = [u[fin] - u['flydsl'] for u in us]
print(f'final - FlyDSL tuned: {statistics.median(dt):+.3f} ({min(dt):+.3f} to {max(dt):+.3f})')
print(f'final - hipbmm default: {row(fin, "prod")}')
print(f'n1/e8nt (coverage kernel) - FlyDSL best: {statistics.median(u[chain[1]] - f[0] for u, f in zip(us, fb) if chain[1] in u):+.3f}')
sacref = {'512': 'n2', '2048': 'm5'}[sh]
print('sac - its original:', row('sac', sacref))
