"""ktslot.py CSV LABELS ITERS: per-slot median dispatch durations (ns) per variant from a kernel trace of
pair.py once (variants launched in LABELS order, ITERS launches each, dispatch j of a variant uses slot j % 8)."""
import csv, statistics, sys
rows = sorted([r for r in csv.DictReader(open(sys.argv[1])) if r['Kernel_Name'].startswith(('Cijk', 'bmm'))], key=lambda r: int(r['Start_Timestamp']))
labels, it = sys.argv[2].split(','), int(sys.argv[3])
assert len(rows) == len(labels) * it, (len(rows), labels, it)
for n, lab in enumerate(labels):
    d = [int(r['End_Timestamp']) - int(r['Start_Timestamp']) for r in rows[n * it:(n + 1) * it]]
    per = [statistics.median(d[j] for j in range(8, it) if j % 8 == s) for s in range(8)]
    print(lab, ' '.join(f'{x / 1000:6.2f}' for x in per), f'| mean {statistics.mean(per) / 1000:.2f}')
