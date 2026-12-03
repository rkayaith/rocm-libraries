"""att_bar.py UI_DIR [LO HI]: per-tile barrier attribution from a rocprofv3 ATT ui_output directory.

Groups the traced waves by (SE, CU) into workgroups (4 waves on 4 SIMDs). For every s_barrier instance k
(the k-th s_barrier each wave executes; instances LO..HI-1, default all), arrival = issue time of the wave's
s_barrier, release = issue time of its next instruction. Reports, over workgroups and instances:
- the spread (last arrival - first arrival) and the mean wait of each wave (release - own arrival);
- which wave (SIMD) arrives last, and how often;
- what the last-arriving wave spent its time on between the previous release and its arrival, by instruction
  class (time until its next issue), compared with the first-arriving wave over the same interval.
"""
import glob, json, re, statistics, sys
from collections import Counter, defaultdict

d = sys.argv[1]
lo, hi = (int(sys.argv[2]), int(sys.argv[3])) if len(sys.argv) > 3 else (0, 10 ** 9)
code = {r[2]: r[0] for r in json.load(open(f'{d}/code.json'))['code']}
CL = [('wait vmcnt', r'^s_waitcnt.*vmcnt'), ('wait lgkmcnt', r'^s_waitcnt'), ('s_barrier', r'^s_barrier'), ('mfma', r'^v_mfma'),
      ('vmem->lds issue', r'^buffer_load.* lds'), ('vmem load issue', r'^(buffer|global)_load'), ('lds', r'^ds_'),
      ('salu', r'^s_'), ('valu', r'^v_')]


def cls(a):
    return next((n for n, p in CL if re.match(p, a)), 'other')


wg = defaultdict(list)
for f in glob.glob(f'{d}/se*_sm*_sl*_wv*.json'):
    w = json.load(open(f))['wave']
    if not w['instructions']:
        continue
    se = int(re.search(r'se(\d+)_', f).group(1))
    wg[(se, w['cu'])].append(w)
spread, waits, lastsimd, last_cls, first_cls = [], defaultdict(list), Counter(), Counter(), Counter()
n_inst = 0
for key, ws in wg.items():
    if len(ws) != 4:
        continue
    bars = []
    for w in ws:
        ins = w['instructions']
        b = [(i, ins[i][0], ins[i + 1][0] if i + 1 < len(ins) else w['end']) for i in range(len(ins)) if code.get(ins[i][4], '').startswith('s_barrier')]
        bars.append(b)
    nb = min(len(b) for b in bars)
    for k in range(max(lo, 1), min(nb, hi)):
        arr = [bars[j][k][1] for j in range(4)]
        rel = max(bars[j][k][2] for j in range(4))
        spread.append(max(arr) - min(arr))
        for j in range(4):
            waits[ws[j]['simd']].append(bars[j][k][2] - arr[j])
        jl, jf = max(range(4), key=lambda j: arr[j]), min(range(4), key=lambda j: arr[j])
        lastsimd[ws[jl]['simd']] += 1
        n_inst += 1
        for j, ctr in ((jl, last_cls), (jf, first_cls)):
            ins = ws[j]['instructions']
            i0, i1 = bars[j][k - 1][0] + 1, bars[j][k][0]
            for i in range(i0, i1):
                ctr[cls(code.get(ins[i][4], ''))] += ins[i + 1][0] - ins[i][0]
print(f'workgroups {len([1 for ws in wg.values() if len(ws) == 4])}, barrier instances {n_inst}')
print(f'arrival spread (last - first) cycles: median {statistics.median(spread):.0f} mean {statistics.mean(spread):.0f} p90 {statistics.quantiles(spread, n=10)[-1]:.0f}')
print('mean wait at barrier per SIMD:', {s: round(statistics.mean(v)) for s, v in sorted(waits.items())}, ' last arrival count per SIMD:', dict(sorted(lastsimd.items())))
print('previous release -> arrival, mean cycles per instance, by class: last-arriving wave | first-arriving wave')
for c in sorted(set(last_cls) | set(first_cls), key=lambda c: -last_cls[c]):
    print(f'  {c:18s} {last_cls[c] / n_inst:8.0f} | {first_cls[c] / n_inst:8.0f}')
print(f'  {"total":18s} {sum(last_cls.values()) / n_inst:8.0f} | {sum(first_cls.values()) / n_inst:8.0f}')
