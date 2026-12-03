"""pmc_sum.py DIR...: per-dispatch medians of every counter (dispatches after the first 3), plus derived ratios."""
import csv, glob, statistics, sys
from collections import defaultdict
for root in sys.argv[1:]:
    vals = {}
    for p in glob.glob(root + '/**/*counter_collection.csv', recursive=True):
        d = defaultdict(lambda: defaultdict(float)); dims = defaultdict(lambda: defaultdict(list))
        for r in csv.DictReader(open(p)):
            d[int(r['Dispatch_Id'])][r['Counter_Name']] += float(r['Counter_Value'])
        ks = sorted(d)[3:]
        for c in sorted({c for k in ks for c in d[k]}):
            vals[c] = statistics.median(d[k][c] for k in ks)
        vals['_n_' + p.split('/')[-3][:20]] = len(ks)
    print(root)
    for c, v in sorted(vals.items()):
        print(f'  {c:40s} {v:16.1f}')
    g = lambda k: vals.get(k + '_sum', vals.get(k))
    try:
        print(f"  derived: EA rd latency (LEVEL/RDREQ) {g('TCC_EA0_RDREQ_LEVEL') / g('TCC_EA0_RDREQ'):.1f} cyc; "
              f"TCP->TCC rd latency {g('TCP_TCC_READ_REQ_LATENCY') / g('TCP_TCC_READ_REQ'):.1f} cyc; "
              f"L2 hit {g('TCC_HIT') / (g('TCC_HIT') + g('TCC_MISS')):.3f}; EA MB {g('TCC_EA0_RDREQ_128B') * 128 / 1e6 + (g('TCC_EA0_RDREQ') - g('TCC_EA0_RDREQ_128B') - g('TCC_EA0_RDREQ_64B')) * 32 / 1e6 + g('TCC_EA0_RDREQ_64B') * 64 / 1e6:.2f}; "
              f"DRAM frac {g('TCC_EA0_RDREQ_DRAM') / g('TCC_EA0_RDREQ'):.3f}; UTCL1 miss {g('TCP_UTCL1_TRANSLATION_MISS'):.0f}")
    except (TypeError, ZeroDivisionError) as e:
        print('  derived: n/a', e)
    try:
        rd = g('TCC_EA0_RDREQ_128B') * 128 + g('TCC_EA0_RDREQ_64B') * 64 + (g('TCC_EA0_RDREQ') - g('TCC_EA0_RDREQ_128B') - g('TCC_EA0_RDREQ_64B')) * 32
        wr = g('TCC_EA0_WRREQ_64B') * 64 + (g('TCC_EA0_WRREQ') - g('TCC_EA0_WRREQ_64B')) * 32
        print(f"  beyond-L2 per call: read {rd / 1e6:.1f} MB, write {wr / 1e6:.1f} MB")
    except (TypeError, ZeroDivisionError) as e:
        print('  beyond-L2: n/a', e)
