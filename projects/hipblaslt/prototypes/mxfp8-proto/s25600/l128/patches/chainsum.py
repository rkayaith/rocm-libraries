#!/usr/bin/env python3
"""chainsum.py ROWS FLY RUN.json... : median us per variant over repeated paired runs and the median (range) of the
per-run paired deltas vs the previous row; FINAL vs each FlyDSL variant. ROWS/FLY: comma-separated labels."""
import json, statistics, sys
rows, fly = sys.argv[1].split(','), sys.argv[2].split(',')
runs = [json.load(open(f))['timing'] for f in sys.argv[3:]]
us = lambda r, k: r[k]['median_us']
med = lambda xs: statistics.median(xs)
print(f'runs: {len(runs)}')
for i, k in enumerate(rows):
    m = med([us(r, k) for r in runs])
    if i == 0:
        print(f'| {k} | {m:.2f} | |')
        continue
    d = [us(r, k) - us(r, rows[i - 1]) for r in runs]
    print(f'| {k} | {m:.2f} | {med(d):+.2f} ({", ".join(f"{x:+.2f}" for x in d)}) |')
for k in fly:
    m = med([us(r, k) for r in runs])
    d = [us(r, rows[-1]) - us(r, k) for r in runs]
    print(f'| {k} | {m:.2f} | final - this: {med(d):+.2f} ({", ".join(f"{x:+.2f}" for x in d)}) |')
