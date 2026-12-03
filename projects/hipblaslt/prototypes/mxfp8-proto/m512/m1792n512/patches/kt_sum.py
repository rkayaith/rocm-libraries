"""kt_sum.py KERNEL_TRACE.csv: per kernel name (Cijk_/mxscale only): count, median duration ns, and the median gap
(start of a dispatch minus end of the previous dispatch of the same kernel name when consecutive)."""
import csv, statistics, sys, re
from collections import defaultdict
rows = [r for r in csv.DictReader(open(sys.argv[1])) if re.search('Cijk_|mxscale', r['Kernel_Name'])]
rows.sort(key=lambda r: int(r['Start_Timestamp']))
dur = defaultdict(list); gap = defaultdict(list)
for a, b in zip(rows, rows[1:]):
    if a['Kernel_Name'] == b['Kernel_Name']:
        gap[b['Kernel_Name']].append(int(b['Start_Timestamp']) - int(a['End_Timestamp']))
for r in rows:
    dur[r['Kernel_Name']].append(int(r['End_Timestamp']) - int(r['Start_Timestamp']))
for k, v in dur.items():
    g = gap.get(k, [0])
    print(f"{k[:60]:60s} n={len(v):5d} dur med {statistics.median(v):8.0f} ns  p10 {sorted(v)[len(v)//10]:8.0f}  gap med {statistics.median(g):8.0f}")
