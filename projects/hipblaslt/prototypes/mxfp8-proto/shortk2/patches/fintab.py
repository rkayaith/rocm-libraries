#!/usr/bin/env python3
"""fintab.py: summary table rows (Markdown) of the final runs: hipbmm, retime48 kernel (chain base), final, FlyDSL tuned,
FlyDSL best per run (median), Δ final vs FlyDSL best (median (min to max) of per-run paired Δ), Δ vs tuned."""
import json, statistics as st
rows = [('1_5120_1152', 'v0', 'v3'), ('4_5120_1152', 'v0', 'vx4r'), ('1_5120_1792', 'v0', 'vx5'), ('4_5120_1792', 'v0', 'v3r'),
        ('1_1280_4096', 'v0', 'v3'), ('4_1280_4096', 'v0', 'v3'), ('1_2048_5120', 'v0', 'vx1'), ('4_2048_5120', 'v0', 'v3'),
        ('1_1280_8192', 'v0', 'v3'), ('4_1280_8192', 'v0', 'v3'), ('32_1280_4096', 'v0', 'vp2d'), ('32_1280_8192', 'v0', 'vp2c')]
for sh, b, f in rows:
    R = [json.load(open(f'results/fin{i}-{sh}.json')) for i in (1, 2, 3)]
    med = lambda k: [r['timing'][k]['median_us'] for r in R]
    def fb(r):
        a = r['argv']; nm = {a[j + 1].split('=')[0] for j, x in enumerate(a) if x == '--flyk'}
        return min(v['median_us'] for k, v in r['timing'].items() if k == 'flydsl' or k in nm)
    fbs = [fb(r) for r in R]
    d = [r['timing'][f]['median_us'] - x for r, x in zip(R, fbs)]
    dt = [r['timing'][f]['median_us'] - r['timing']['flydsl']['median_us'] for r in R]
    T, K, M = sh.split('_')
    print(f"| {M} | {T} | {K} | {st.median(med('prod')):.3f} | {st.median(med(b)):.3f} | **{st.median(med(f)):.3f}** | {st.median(med('flydsl')):.3f} | {st.median(fbs):.3f} | {st.median(d):+.3f} ({min(d):+.3f} to {max(d):+.3f}) | {st.median(dt):+.3f} |")
