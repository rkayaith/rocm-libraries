"""chainsum.py RESULTS_DIR: chain table from the paired runs (full-r*, rev-r*, sub-r*): per row median us over runs, Δ vs the
previous chain row and LOO Δ vs the final as median (range) of the per-run paired differences (only runs containing both)."""
import glob, json, statistics, sys
from pathlib import Path
d = Path(sys.argv[1] if len(sys.argv) > 1 else 'results')
runs = {}
for f in sorted(glob.glob(str(d / '*-r[0-9].json'))):
    j = json.loads(Path(f).read_text())
    if 'timing' in j:
        runs[Path(f).stem] = {k: v['median_us'] for k, v in j['timing'].items()}
gate = {}
for r in runs:
    g = d / 'idle' / f'{r}-gate.txt'
    gate[r] = g.read_text().strip().split('->')[-1].strip() if g.exists() else '?'
def med(k):
    v = [t[k] for t in runs.values() if k in t]
    return statistics.median(v) if v else None, len(v)
def delta(a, b):
    v = [t[a] - t[b] for t in runs.values() if a in t and b in t]
    return (statistics.median(v), min(v), max(v), len(v)) if v else None
fmt = lambda x: f'{x[0]:+.3f} ({x[1]:+.3f} to {x[2]:+.3f}, n={x[3]})' if x else ''
print('runs:', ', '.join(f'{r} {gate[r]}' for r in runs))
chain = ['prod', 'g64xb', 'wdpm', 'xfpm', 'popm', 'edpm', 'pqpm', 'pq']
print('| row | us (median, runs) | Δ vs previous row |')
prev = None
for k in chain:
    m, n = med(k)
    if m is None: continue
    print(f'| {k} | {m:.3f} ({n}) | {fmt(delta(k, prev)) if prev else ""} |'); prev = k
print('| LOO | us | Δ vs pq |')
for k in ['wdpo', 'pqnt', 'pqne', 'ed', 'pqs0', 'pqpm', 'wd', 'xf', 'po', 'dgnoepi', 'dgstore', 'dgstorewt', 'dgnowait', 'dgnoreset', 'dgnoa', 'dgnob']:
    m, n = med(k)
    if m is not None: print(f'| {k} | {m:.3f} ({n}) | {fmt(delta(k, "pq"))} |')
print('| FlyDSL | us | pq − FlyDSL |')
for k in ['flydsl', 'fbest', 'fbx', 'fw', 'fb']:
    m, n = med(k)
    if m is not None: print(f'| {k} | {m:.3f} ({n}) | {fmt(delta("pq", k))} |')
for r, t in runs.items():
    print(r, {k: round(v, 3) for k, v in t.items()})
