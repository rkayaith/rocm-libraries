"""chainsum.py RUN.json...: chain table: median over runs of each row, median of the per-run paired delta vs the previous row (per-run values)."""
import json, statistics, sys
runs = [json.load(open(f))['summary'] for f in sys.argv[1:]]
rows = list(runs[0])
prev = None
for r in rows:
    us = [x[r]['median_us'] for x in runs]
    line = f'| {r} | {statistics.median(us):.2f} ({", ".join(f"{u:.2f}" for u in us)}) |'
    if prev and r != 'fly':
        d = [x[r]['median_us'] - x[prev]['median_us'] for x in runs]
        line += f' {statistics.median(d):+.2f} ({", ".join(f"{v:+.2f}" for v in d)}) |'
    else:
        line += ' |'
    print(line)
    prev = r
for r in [k for k in ("spro", "x8", "spread") if k in runs[0]]:
    d = [x[r]['median_us'] - x['fly']['median_us'] for x in runs]
    print(f'{r} - fly: median {statistics.median(d):+.2f} ({", ".join(f"{v:+.2f}" for v in d)})')
