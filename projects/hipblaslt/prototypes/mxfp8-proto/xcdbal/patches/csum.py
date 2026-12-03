"""csum.py TAG... -- 'a-b' pairs: per-run medians and paired deltas (median, range) over runs; FlyDSL best = min over f*/pw*/flydsl."""
import json, sys, statistics
tags = [t for t in sys.argv[1:] if '-' not in t or t.startswith('chain')]
pairs = [t.split('-') for t in sys.argv[1:] if '-' in t and not t.startswith('chain')]
runs = []
for t in tags:
    d = json.load(open(f'results/{t}.json')); m = {k: v['median_us'] for k, v in d['timing'].items()}
    m['FLYBEST'] = min(v for k, v in m.items() if k.startswith(('f1', 'f2', 'f4', 'pw', 'flydsl', 'fs_')))
    runs.append(m)
keys = [k for k in runs[0] if all(k in r for r in runs)]
for k in keys: print(f'{k:10s} median {statistics.median(r[k] for r in runs):8.2f}  runs ' + ' / '.join(f'{r[k]:.2f}' for r in runs))
for a, b in pairs:
    ds = sorted(r[a] - r[b] for r in runs)
    print(f'{a} - {b}: {statistics.median(ds):+.2f} ({ds[0]:+.2f} to {ds[-1]:+.2f})')
