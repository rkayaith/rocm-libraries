#!/usr/bin/env python3
"""chainsum.py BIND ROWS FLY GLOB... : paired chain summary over timing JSONs (rt.py time). For each row: median and
range of its per-run µs, and the median (min to max) of per-run paired Δ vs the previous row; FlyDSL best = min over FLY
labels per run; margin = row - FlyDSL best per run. ROWS / FLY comma lists. Runs missing a row are skipped for it."""
import glob, json, statistics, sys
bind, rows, fly, pats = sys.argv[1], sys.argv[2].split(','), sys.argv[3].split(','), sys.argv[4:]
runs = []
for p in pats:
    for f in sorted(glob.glob(p)):
        d = json.load(open(f)).get('timing')
        if d: runs.append((f, {k: v['median_us'] for k, v in d.items()}))
md = statistics.median
def fmt(xs): return f"{md(xs):.3f} ({min(xs):.3f} to {max(xs):.3f})"
print(f'{bind}: {len(runs)} runs')
for i, r in enumerate(rows):
    us = [t[r] for _, t in runs if r in t]
    fb = [t[r] - min(t[k] for k in fly if k in t) for _, t in runs if r in t]
    line = f'| {r} | {md(us):.3f} ({min(us):.3f}-{max(us):.3f}, n={len(us)}) |'
    if i:
        dl = [t[r] - t[rows[i - 1]] for _, t in runs if r in t and rows[i - 1] in t]
        line += f' {fmt(dl)} (n={len(dl)}) |' if dl else ' |'
    else: line += ' |'
    print(line + f' {fmt(fb)} |')
fb = [min(t[k] for k in fly if k in t) for _, t in runs]
print(f'| FlyDSL best | {md(fb):.3f} ({min(fb):.3f}-{max(fb):.3f}) |')
