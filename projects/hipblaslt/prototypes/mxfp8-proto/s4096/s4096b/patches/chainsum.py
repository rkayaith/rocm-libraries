"""chainsum.py RUN.json... : median (range) of each variant and of per-run paired deltas vs the previous chain row,
vs FlyDSL (tuned) and vs FlyDSL best; and leave-one-out deltas vs the final kernel."""
import json, statistics, sys
runs = [json.load(open(p))['timing'] for p in sys.argv[1:]]
chain = ['r7', 'c1', 'c2', 'c3', 'c4', 'c5', 'c6', 'c7', 'c8']
best = 'fly-t32x16x256_w1x1_nb6_sk1_bd3_nt_sps'


def v(r, k):
    return r[k]['median_us']


print('| variant | µs median (per run) | Δ vs previous row µs, median (range) |')
prev = None
for k in chain + ['flydsl', best]:
    if k not in runs[0]:
        continue
    vals = [v(r, k) for r in runs]
    d = ''
    if prev and k in chain:
        ds = [v(r, k) - v(r, prev) for r in runs]
        d = f"{statistics.median(ds):+.3f} ({min(ds):+.3f} to {max(ds):+.3f})"
    print(f"| {k} | {statistics.median(vals):.3f} ({', '.join(f'{x:.3f}' for x in vals)}) | {d} |")
    if k in chain:
        prev = k
for ref in ('flydsl', best):
    ds = [v(r, 'c8') - v(r, ref) for r in runs]
    print(f"final - {ref}: {statistics.median(ds):+.3f} ({min(ds):+.3f} to {max(ds):+.3f})")
print('| leave-one-out / diagnostic | µs | Δ vs final µs, median (range) |')
for k in [x for x in runs[0] if x.startswith(('a_', 'd_'))] + ['c7']:
    vals = [v(r, k) for r in runs]
    ds = [v(r, k) - v(r, 'c8') for r in runs]
    print(f"| {k} | {statistics.median(vals):.3f} | {statistics.median(ds):+.3f} ({min(ds):+.3f} to {max(ds):+.3f}) |")
spread = max(s['order_spread_pct'] for r in runs for s in r.values())
print(f'max forward/reverse spread {spread:.2f}%')
