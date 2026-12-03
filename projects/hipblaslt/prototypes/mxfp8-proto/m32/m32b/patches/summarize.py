"""summarize.py PREFIX N LABEL... : medians over repeated runs PREFIX-r1..rN.json, paired Δ vs previous label and vs flydsl."""
import json, statistics as st, sys
pre, n, labels = sys.argv[1], int(sys.argv[2]), sys.argv[3:]
runs = [json.load(open(f'{pre}-r{i}.json'))['timing'] for i in range(1, n + 1)]
def med(x): return st.median(x)
for j, l in enumerate(labels):
    v = [r[l]['median_us'] for r in runs]
    line = f'{l:8s} med {med(v):.3f} [{min(v):.3f}..{max(v):.3f}]'
    if j:
        d = [r[l]['median_us'] - r[labels[j - 1]]['median_us'] for r in runs]
        line += f'  d_prev {med(d):+.3f} ({min(d):+.3f}..{max(d):+.3f})'
    if 'flydsl' in runs[0] and l != 'flydsl':
        d = [r[l]['median_us'] - r['flydsl']['median_us'] for r in runs]
        line += f'  d_fly {med(d):+.3f} ({min(d):+.3f}..{max(d):+.3f})'
    print(line)
