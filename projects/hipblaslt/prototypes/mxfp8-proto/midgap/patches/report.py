#!/usr/bin/env python3
"""report.py RESULTS_DIR: Markdown coverage table from summary.json (summarize.py) + check/negative JSONs."""
import json, sys, re, os
d = sys.argv[1]
GEN = {
    'sk': 'skinny `gen3.py` (R, S, grid per M, K)', 'sk4': 'skinny `gen3.py` (4 rows x 4 slices, 6400 WGs)', 'sk5': 'skinny `gen3.py` (5 rows x 3 slices, 5120 WGs)',
    'sk8': 'skinny `gen3.py` (8 rows x 2 slices)', 'sk10': 'skinny `gen3.py` (10 rows x 1 slice)', 'sk16': 'skinny `gen3.py` (16 rows x 1 slice)',
    's5ds': 'm32b final (`spec.py`, 5-way split)', 'prs': 'm32b (`spec.py`, 4-way split)', 'prsL': 'm32b final (`spec.py`)',
    'q1': 's4096b emitter (`fast4k.py`, 1-wave)', 'q2': 's4096b emitter (`fast4k.py`, M parameter, 2-wave)', 'w2': 's5120 `fast.py` final',
    'r8y': 's25600b final', 'x128': 'm4096n128 `fast128.py` (M, K parameters)', 'm128c': 'm128c final (`spec128.py`)',
    'g64lin': 'm1792n512 `gen64.py` (M, N, K; FlyDSL grid order)', 'g64xb': 'm1792n512 `gen64.py` (M, N, K; per-XCD 2-D block)',
    'g128': 'l128 `gen.py` (N token tiles, K)', 'l128': 'l128 `gen.py` final', 'n512c': 'n512c/align512 final', 'l512': 'l512 `emit_l.py` final',
    'n2048b': 'n2048b final', 'e8nt': 'big8k `emit8.py` persistent (M, N, K; nt weights)', 'e8pl': 'big8k `emit8.py` persistent (M, N, K; plain weights)',
    'big16k': 'big16k `emitp.py` p2 (persistent)'}
KIND = lambda k: 'hand-patched' if k in ('s5ds', 'prs', 'prsL', 'q1', 'q2', 'w2', 'r8y', 'x128', 'm128c', 'n512c', 'n2048b') else 'hand-written'
rows = json.load(open(f'{d}/summary.json'))
def flyname(n):
    if n.startswith('tuned'): return 'tuned'
    return n.replace('flydsl_bmm_mxfp8_mfma_', '').replace('flydsl_mxfp8_8w_256x256x128_F8_F8_B16_', '8w ').replace('flydsl_mxpsh_128x256x128_F8_F8_B16_', 'mxpsh ')
print('| M | N | K | hipbmm default | FlyDSL tuned | FlyDSL best (config) | Ours | Ours − FlyDSL best (range) | Ours − hipbmm | Generator (kind) |')
print('|---:|---:|---:|---:|---:|---|---:|---:|---:|---|')
for r in sorted(rows, key=lambda r: (r['N'], [1152, 1792, 4096, 5120, 8192, 25600].index(r['M']))):
    names = r['fly_best_names']; nm = max(set(names), key=names.count)
    lo, hi = r['d_fly_rng']
    print(f"| {r['M']} | {r['N']} | {r['K']} | {r['prod']:.2f} | {r['fly_tuned']:.2f} | {r['fly_best']:.2f} (`{flyname(nm)}`) | **{r['ours_us']:.2f}** | "
          f"{r['d_fly']:+.2f} ({lo:+.2f} to {hi:+.2f}) | {r['d_prod']:+.2f} | {GEN.get(r['ours'], r['ours'])} ({KIND(r['ours'])}) |")
