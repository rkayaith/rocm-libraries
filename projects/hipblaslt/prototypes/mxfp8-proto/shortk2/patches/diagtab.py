#!/usr/bin/env python3
"""diagtab.py PREFIX: attribution diagnostics table (one paired run per shape, results/{PREFIX}-SHAPE.json): empty kernel,
one weight step only, weights only, all loads without LDS reads / MFMAs, no activation loads, the kernel itself."""
import json, sys, glob, os
pre = sys.argv[1]
print('| M | N | K | kernel | empty | one weight step | weights only | loads, no compute | no activation loads | kernel | kernel − weights only |')
print('|---:|---:|---:|---|---:|---:|---:|---:|---:|---:|---:|')
order = ['1_5120_1152', '4_5120_1152', '1_5120_1792', '4_5120_1792', '1_1280_4096', '4_1280_4096', '1_2048_5120', '4_2048_5120', '1_1280_8192', '4_1280_8192']
for sh in order:
    f = f'results/{pre}-{sh}.json'
    if not os.path.exists(f): continue
    tm = {k: v['median_us'] for k, v in json.load(open(f))['timing'].items()}
    g = lambda s: next((v for k, v in tm.items() if k.startswith('dg') and k.endswith('_' + s)), None)
    ker = next(k for k in tm if k.startswith('v'))
    T, K, M = sh.split('_')
    print(f"| {M} | {T} | {K} | {ker[1:]} | {g('E'):.3f} | {g('A'):.3f} | {g('W'):.3f} | {g('M'):.3f} | {g('L'):.3f} | {tm[ker]:.3f} | {tm[ker] - g('W'):+.3f} |")
