# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""rotsum.py TAG SHAPE... : full rotation vs shared activations (#sx) per kernel from sustained runs (dp.py ptime, DP_XMODE=both).
Per run: mean of forward/reverse windows; difference full - shared per run; medians and ranges over accepted runs."""
import json, sys, glob, re, statistics as S
from pathlib import Path
W = Path(__file__).resolve().parents[1]; tag = sys.argv[1]
for sh in sys.argv[2:]:
    runs = []
    for f in sorted(glob.glob(str(W / f'results/{tag}-r*-{sh}.json'))):
        g = W / f'results/idle/{Path(f).stem}-gate.json'
        if g.exists() and json.loads(g.read_text()).get('pass_'): runs.append(json.loads(Path(f).read_text()))
    T, K, M = map(int, sh.split('_'))
    print(f'\n### M={M} N={T} K={K}: full rotation vs shared activations, {len(runs)} sustained runs\n')
    print('| Kernel | Full rotation us | Shared X us | Full − shared, median (range) | W full / shared | MHz full / shared | mJ per call full / shared | kcycles full / shared |')
    print('|---|---:|---:|---:|---:|---:|---:|---:|')
    d = 'probe'
    for k, name in (('prod', 'hipbmm'), ('ours', 'ours'), ('fbest', 'FlyDSL named best'), ('flydsl', 'FlyDSL tuned')):
        def v(r, lab, fld='us'):
            p = r['ptime'][lab]; return sum(x[fld] for x in p) / len(p)
        fu = [v(r, f'{k}@{d}') for r in runs]; sx = [v(r, f'{k}#sx@{d}') for r in runs]; df = [a - b for a, b in zip(fu, sx)]
        m = lambda lab, fld: S.median(v(r, lab, fld) for r in runs)
        cyc = lambda lab: S.median(v(r, lab) * v(r, lab, 'sclk_mhz') / 1000 for r in runs)
        print(f'| {name} | {S.median(fu):.2f} | {S.median(sx):.2f} | {S.median(df):+.2f} ({min(df):+.2f} to {max(df):+.2f}) | '
              f"{m(f'{k}@{d}', 'power_w'):.0f} / {m(f'{k}#sx@{d}', 'power_w'):.0f} | {m(f'{k}@{d}', 'sclk_mhz'):.0f} / {m(f'{k}#sx@{d}', 'sclk_mhz'):.0f} | "
              f"{m(f'{k}@{d}', 'energy_mj_per_call'):.2f} / {m(f'{k}#sx@{d}', 'energy_mj_per_call'):.2f} | {cyc(f'{k}@{d}'):.1f} / {cyc(f'{k}#sx@{d}'):.1f} |")
