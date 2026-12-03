"""chain_table.py RESULT.json... : per-row median µs over runs and median (range) of the per-run paired Δ vs the previous row."""
import json, statistics, sys
runs = [json.load(open(f))['timing'] for f in sys.argv[1:]]
labels = list(runs[0])
prev = None
for l in labels:
    vals = [r[l]['median_us'] for r in runs]
    line = f"{l:8s} {statistics.median(vals):7.3f}  [{' '.join(f'{v:.3f}' for v in vals)}]"
    if prev and not l.startswith('fly'):
        d = [r[l]['median_us'] - r[prev]['median_us'] for r in runs]
        line += f"  d {statistics.median(d):+.3f} ({min(d):+.3f} to {max(d):+.3f})"
    if 'flydsl' in runs[0]:
        df = [r[l]['median_us'] - r['flydsl']['median_us'] for r in runs]
        line += f"  vsFly {statistics.median(df):+.3f} ({min(df):+.3f} to {max(df):+.3f})"
    print(line)
    if not l.startswith('fly'):
        prev = l
