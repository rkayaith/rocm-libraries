#!/usr/bin/env python3
"""ptsum.py BASE CHAIN RUN.json... : sustained (ptime) summary: per variant the median over all passes (forward and reverse
of every run) of µs per call, MHz; paired Δ = median (min..max) over passes of variant - BASE (and chain rows vs previous)."""
import json, statistics, sys
base = sys.argv[1]; chain = sys.argv[2].split(','); runs = [json.load(open(f))['ptime'] for f in sys.argv[3:]]
passes = [{k: v[p] for k, v in r.items()} for r in runs for p in range(2)]
keys = sorted(set().union(*passes), key=lambda k: (k not in chain, chain.index(k) if k in chain else 0, k))
def d(a, b):
    x = [p[a]['us'] - p[b]['us'] for p in passes if a in p and b in p]
    return f'{statistics.median(x):+.3f} ({min(x):+.3f} to {max(x):+.3f})'
print(f'passes: {len(passes)}')
print('| variant | µs | MHz | Δ vs previous chain row | Δ vs ' + base + ' |')
for i, k in enumerate(keys):
    us = statistics.median(p[k]['us'] for p in passes if k in p); mhz = statistics.median(p[k]['sclk_mhz'] for p in passes if k in p)
    prev = d(k, chain[chain.index(k) - 1]) if k in chain and chain.index(k) > 0 else ''
    print(f'| {k} | {us:.3f} | {mhz:.0f} | {prev} | {d(k, base) if k != base else ""} |')
