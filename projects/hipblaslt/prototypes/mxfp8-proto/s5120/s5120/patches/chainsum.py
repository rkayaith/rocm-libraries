"""chainsum.py RUN.json... : s5120 chain summary. Median (range) of each variant over the repeated paired runs, the per-run
paired Δ vs the previous chain row, final vs FlyDSL tuned and vs the per-run best FlyDSL config, leave-one-out and
diagnostic Δs vs the final kernel."""
import json, statistics, sys
runs = [json.load(open(p))['timing'] for p in sys.argv[1:]]
chain = ['prod', 't512n4p2', 'w2n4', 'c1_fp', 'c2_kpl', 'c3_cs', 'c4_sp', 'c5_st', 'c6_ep', 'c7_lg', 'c8_fin']
FIN = 'c8_fin'
flys = [k for k in runs[0] if k.startswith('fly-')]


def v(r, k):
    return r[k]['median_us']


def best(r):
    return min(flys, key=lambda k: v(r, k))


def md(ds):
    return f"{statistics.median(ds):+.3f} ({min(ds):+.3f} to {max(ds):+.3f})"


print('| variant | µs median (per run) | Δ vs previous row µs, median (range) |')
prev = None
for k in chain:
    vals = [v(r, k) for r in runs]
    d = md([v(r, k) - v(r, prev) for r in runs]) if prev else ''
    print(f"| {k} | {statistics.median(vals):.3f} ({', '.join(f'{x:.3f}' for x in vals)}) | {d} |")
    prev = k
for k in ['flydsl'] + flys:
    vals = [v(r, k) for r in runs]
    print(f"| {k} | {statistics.median(vals):.3f} ({', '.join(f'{x:.3f}' for x in vals)}) | |")
print('per-run best FlyDSL:', [(best(r), round(v(r, best(r)), 3)) for r in runs])
print('final - flydsl tuned:', md([v(r, FIN) - v(r, 'flydsl') for r in runs]))
print('final - FlyDSL best (per run):', md([v(r, FIN) - v(r, best(r)) for r in runs]))
for k in flys:
    print(f'final - {k}:', md([v(r, FIN) - v(r, k) for r in runs]))
print('| leave-one-out / tried / diagnostic | µs median | Δ vs final µs, median (range) |')
for k in [x for x in runs[0] if x.startswith(('a_', 't_', 'd_'))] + ['c7_lg']:
    vals = [v(r, k) for r in runs]
    print(f"| {k} | {statistics.median(vals):.3f} | {md([v(r, k) - v(r, FIN) for r in runs])} |")
print('t_lb7 - c7_lg:', md([v(r, 't_lb7') - v(r, 'c7_lg') for r in runs]))
spread = max(s['order_spread_pct'] for r in runs for s in r.values())
print(f'max forward/reverse spread {spread:.2f}%')
