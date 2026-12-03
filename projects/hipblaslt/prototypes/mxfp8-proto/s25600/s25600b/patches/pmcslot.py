"""pmcslot.py DIR [NSLOTS]: per-slot medians of every counter (dispatch i uses weight slot i % NSLOTS; first NSLOTS dispatches skipped)."""
import csv, glob, statistics, sys
from collections import defaultdict
ns = int(sys.argv[2]) if len(sys.argv) > 2 else 8
for p in sorted(glob.glob(sys.argv[1] + '/**/*counter_collection.csv', recursive=True)):
    d = defaultdict(lambda: defaultdict(float))
    for r in csv.DictReader(open(p)):
        d[int(r['Dispatch_Id'])][r['Counter_Name']] += float(r['Counter_Value'])
    ks = sorted(d)
    for c in sorted({c for k in ks for c in d[k]}):
        per = defaultdict(list)
        for i, k in enumerate(ks):
            if i >= ns:
                per[i % ns].append(d[k][c])
        print(f'{c:45s}', ' '.join(f'{statistics.median(per[s]):11.0f}' for s in range(ns)))
