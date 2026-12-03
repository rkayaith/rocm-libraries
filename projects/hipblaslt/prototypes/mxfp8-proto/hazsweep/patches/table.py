#!/usr/bin/env python3
"""table.py RESULTS_DIR: Markdown tables for RESULTS.md from summary.json (summarize.py) and scan-orig.json.
Rows: (case study, M, N, K, spec, base variant, recorded final µs (shared activations unless noted))."""
import json, sys, statistics as st
d = sys.argv[1]
S = json.load(open(f'{d}/summary.json'))
scan = {r['file'].split('/')[-1]: r for r in json.load(open(f'{d}/scan-orig.json'))}
ROWS = [
    ('m32b', 1152, 32, 5120, 'm32b1152', 's5ds', 'm32b-s5ds.s', '4.513'),
    ('m32b', 1792, 32, 5120, 'm32b1792', 'prsL', 'm32b-prsL.s', '5.052'),
    ('m128b', 1152, 128, 5120, 'm128', 'wd', 'm128b-wd.s', '6.404'),
    ('m128c', 1152, 128, 5120, 'm128', 'pq', 'm128c-pq.s', '5.52'),
    ('s25600b', 25600, 32, 6144, 's25600b', 'r8y', 's25600b-r8y-l.s', '27.34'),
    ('n2048b', 1152, 2048, 5120, 'n2048b', 'e3ws', 'n2048b-e3ws.s', '20.78'),
    ('s4096b', 4096, 32, 1280, 's4096b', 'c8', 's4096b-c8_fin.s', '3.285'),
    ('n512c + align512', 1152, 512, 5120, 'n512', 'c6asr', 'n512c-c6-asr.s', '10.190'),
    ('route512 chain B + align512', 1152, 512, 5120, 'n512', 'r6asr', 'route512-r6-asr.s', '12.019'),
    ('skinny', 1152, 1, 5120, 'skinny-m1152n1', 'sk', 'skinny-m1152_n1.s', '3.045'),
    ('skinny', 1152, 4, 5120, 'skinny-m1152n4', 'sk', 'skinny-m1152_n4.s', '3.421'),
    ('skinny', 4096, 1, 1280, 'skinny-m4096n1', 'sk', 'skinny-m4096_n1.s', '2.780'),
    ('skinny', 4096, 4, 1280, 'skinny-m4096n4', 'sk', 'skinny-m4096_n4.s', '2.851'),
    ('s5120', 5120, 32, 2048, 's5120', 'c8', 's5120-c8_fin.s', '4.546'),
    ('l128', 25600, 128, 6144, 'l128', 'c6sp', 'l128-c6-sp.s', '39.60'),
    ('l512', 25600, 512, 6144, 'l512', 'c6', 'l512-c6.s', '85.50'),
    ('m4096n128', 4096, 128, 1280, 'm4096n128', 'c12', 'm4096n128-c12_fin.s', '4.240'),
    ('m1792n512', 1792, 512, 5120, 'm1792n512', 'c10asr', 'm1792n512-c10-asr.s', '11.91'),
    ('big16k', 5120, 16384, 2048, 'big16k', 'c10', 'big16k-c10.s', '163.96 (full rotation)'),
]
med = st.median
def rng(v): return f'{med(v):+.3f} ({min(v):+.3f} to {max(v):+.3f})' if v else ''
PFX = sys.argv[2] if len(sys.argv) > 2 else 'z-'   # sacrificial-first re-time specs (z-SPEC)
def get(sp, m, b=None):
    if sp == 'n512' and m == 'x':
        return S.get(f'{PFX}n512x/x') if b == 'c6asr' else None
    return S.get(f'{PFX}{sp}/{m}')
print('| Case study | M | N | K | Sites fixed: M0→LDS-DMA / other rules | Recorded final µs | Shared activations: original / fixed µs | Δ fixed − original | Full rotation: original / fixed µs | Δ fixed − original | M0-only fix Δ (full rotation) | Runs (shared / full) |')
print('|---|---:|---:|---:|---|---:|---:|---:|---:|---:|---:|---|')
for cs, M, N, K, sp, b, f, rec in ROWS:
    c = scan[f]['counts']; m0 = c.get('m0-ldsdma', 0); other = scan[f]['sites'] - sum(1 for _ in []) - 0
    oth = sum(v for k, v in c.items() if k != 'm0-ldsdma')
    cells = []
    for m in 'sx':
        r = get(sp, m, b)
        if r is None or b not in r['median_us']: cells += ['—', '—']; continue
        mu = r['median_us']; fx = b + '_hz' if b + '_hz' in mu else None
        cells += [f"{mu[b]:.3f} / {mu[fx]:.3f}" if fx else f"{mu[b]:.3f} / (no site)", rng(r.get(f'{fx}-{b}', [])) if fx else '0']
    rx = get(sp, 'x', b); rs = get(sp, 's', b)
    m0d = rng(rx.get(f'{b}_m0-{b}', [])) if rx and f'{b}_m0' in rx['median_us'] else '—'
    runs = f"{rs['runs'] if rs else 0} / {rx['runs'] if rx else 0}"
    print(f'| {cs} | {M} | {N} | {K} | {m0} / {oth} | {rec} | {cells[0]} | {cells[1]} | {cells[2]} | {cells[3]} | {m0d} | {runs} |')
print()
print('| Case study | M | N | K | Ours (fixed) − FlyDSL best, shared activations | Ours (fixed) − FlyDSL best, full rotation | FlyDSL best µs (shared / full) | hipbmm µs (shared / full) | Ours (fixed) − hipbmm, full rotation |')
print('|---|---:|---:|---:|---:|---:|---:|---:|---:|')
for cs, M, N, K, sp, b, f, rec in ROWS:
    out = []
    rs = get(sp, 's', b); rx = get(sp, 'x', b)
    def v(r):
        if not r: return None
        k = b + '_hz' if b + '_hz' in r['median_us'] else b
        return k
    ks, kx = v(rs), v(rx)
    fb = lambda r: f"{med(r['flybest']):.3f}" if r and r.get('flybest') else '—'
    pr = lambda r: f"{r['median_us']['prod']:.3f}" if r else '—'
    print(f"| {cs} | {M} | {N} | {K} | {rng(rs.get(f'{ks}-flybest', [])) if rs else '—'} | {rng(rx.get(f'{kx}-flybest', [])) if rx else '—'} | {fb(rs)} / {fb(rx)} | {pr(rs)} / {pr(rx)} | {rng(rx.get(f'{kx}-prod', [])) if rx else '—'} |")
