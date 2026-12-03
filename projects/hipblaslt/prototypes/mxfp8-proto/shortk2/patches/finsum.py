#!/usr/bin/env python3
"""finsum.py PREFIX SHAPE CHAIN [LOO=label:ref,...]: Markdown summary of the final runs results/{PREFIX}{1,2,3}-SHAPE.json.
CHAIN: comma list of labels (chain rows; last = final). FlyDSL best per run = fastest FlyDSL row (tuned call or named
config) of that run. Prints per-row median (per-run values), paired Δ vs previous row and vs FlyDSL best (median
(min to max)), leave-one-out Δ (label vs final), final instances (final + sacL + sacR), power / clock medians."""
import json, sys, statistics as st, re
pre, shape, chain = sys.argv[1], sys.argv[2], sys.argv[3].split(',')
loo = [x.split(':') for x in sys.argv[4].split(',')] if len(sys.argv) > 4 and sys.argv[4] else []
runs, names = [], {}
for i in (1, 2, 3):
    r = json.load(open(f'results/{pre}{i}-{shape}.json')); a = r['argv']
    for j, x in enumerate(a):
        if x == '--flyk': l, n = a[j + 1].split('=', 1); names[l] = n.replace('flydsl_bmm_mxfp8_mfma_', '')
    med = {k: v['median_us'] for k, v in r['timing'].items()}
    fl = {k: v for k, v in med.items() if k == 'flydsl' or k in names}
    fb = min(fl, key=fl.get); med['_fb'] = fl[fb]; med['_fbn'] = 'tuned' if fb == 'flydsl' else names[fb]
    med['_pw'] = r['telemetry']['power_w']['median']; med['_sc'] = r['telemetry']['sclk_mhz']['median']
    med['_pwmax'] = r['telemetry']['power_w']['max']; med['_slots'] = r['slots']; runs.append(med)
f3 = lambda x: f'{x:.3f}'
d = lambda xs: f'{st.median(xs):+.3f} ({min(xs):+.3f} to {max(xs):+.3f})'
print(f'### {shape}\n')
print('| Row | µs (per run) | Δ vs previous row | Δ vs FlyDSL best |\n|---|---:|---:|---:|')
prev = None
for lab in chain:
    v = [r[lab] for r in runs]
    print(f'| {lab} | {f3(st.median(v))} ({", ".join(map(f3, v))}) | {d([r[lab] - r[prev] for r in runs]) if prev else ""} | {d([r[lab] - r["_fb"] for r in runs])} |')
    prev = lab
fin = chain[-1]
for lab, ref in loo:
    print(f'| leave-one-out {lab} (vs {ref}) | {f3(st.median([r[lab] for r in runs]))} | {d([r[lab] - r[ref] for r in runs])} | |')
fb = [r['_fb'] for r in runs]
print(f'| FlyDSL best per run | {f3(st.median(fb))} ({", ".join(map(f3, fb))}) | | {", ".join(sorted(set(r["_fbn"] for r in runs)))} |')
tu = [r['flydsl'] for r in runs]
print(f'| FlyDSL tuned | {f3(st.median(tu))} ({", ".join(map(f3, tu))}) | | |')
pr = [r['prod'] for r in runs]
print(f'| hipbmm default | {f3(st.median(pr))} ({", ".join(map(f3, pr))}) | | |')
inst = [r[k] for r in runs for k in (fin, 'sacL', 'sacR')]
print(f'\nFinal instances (final + 2 sacrificial copies x 3 runs): {f3(min(inst))}–{f3(max(inst))}, median {f3(st.median(inst))}, Δ vs FlyDSL best per run {d([r[k] - r["_fb"] for r in runs for k in (fin, "sacL", "sacR")])}. Power median {"/".join(str(int(r["_pw"])) for r in runs)} W (max {int(max(r["_pwmax"] for r in runs))}), sclk {"/".join(str(int(r["_sc"])) for r in runs)} MHz, slots {runs[0]["_slots"]}.\n')
