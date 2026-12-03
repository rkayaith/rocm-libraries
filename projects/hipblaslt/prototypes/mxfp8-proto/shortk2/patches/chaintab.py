#!/usr/bin/env python3
"""chaintab.py: combined chain tables of the final runs (rows = steps, columns = shapes; cell = median µs and the paired
Δ vs the previous step, median (min to max) over the three runs; '–' = step not in that shape's chain)."""
import json, statistics as st
def load(sh):
    out = []
    for i in (1, 2, 3):
        r = json.load(open(f'results/fin{i}-{sh}.json')); a = r['argv']
        nm = {a[j + 1].split('=')[0] for j, x in enumerate(a) if x == '--flyk'}
        m = {k: v['median_us'] for k, v in r['timing'].items()}
        m['fbest'] = min(v for k, v in m.items() if k == 'flydsl' or k in nm); out.append(m)
    return out
def table(title, shapes, steps):
    R = {sh: load(sh) for sh, _ in shapes}
    print(f'#### {title}\n')
    print('| Step | ' + ' | '.join(f'M={sh.split("_")[2]} N={sh.split("_")[0]} K={sh.split("_")[1]}' for sh, _ in shapes) + ' |')
    print('|---|' + '---:|' * len(shapes))
    for name, key in steps:
        cells = []
        for sh, chain in shapes:
            lab = chain.get(key)
            if lab is None: cells.append('–'); continue
            runs = R[sh]; v = st.median(r[lab] for r in runs)
            prev = chain.get('_prev_' + key)
            if prev:
                d = [r[lab] - r[prev] for r in runs]
                cells.append(f'{v:.3f} ({st.median(d):+.3f}, {min(d):+.3f} to {max(d):+.3f})')
            else:
                cells.append(f'{v:.3f}')
        print(f'| {name} | ' + ' | '.join(cells) + ' |')
    cells = []
    for sh, chain in shapes:
        runs = R[sh]; fin = chain['final']; d = [r[fin] - r['fbest'] for r in runs]
        cells.append(f'{st.median(r["fbest"] for r in runs):.3f} / {st.median(d):+.3f} ({min(d):+.3f} to {max(d):+.3f})')
    print('| FlyDSL best per run / final Δ | ' + ' | '.join(cells) + ' |\n')
def ch(seq, extra=None):
    c = {}; prev = None
    for k, lab in seq:
        c[k] = lab
        if prev: c['_prev_' + k] = prev
        prev = lab
    c['final'] = prev
    if extra:
        for k, (lab, ref) in extra.items(): c[k] = lab; c['_prev_' + k] = ref
    return c
S = [('hipbmm default (shipped skinny kernel)', 'prod'), ('Base: retime48 kernel (coverage sk/sk8, gen3), all hazscan rules', 'base'),
     ('+ AIHPBLAS-5999-compact-scales (generalized panel slots)', 'csa'), ('+ register-epilogue, store setup before the MFMA loop', 'repi'),
     ('+ activation-registers (new)', 'xreg'), ('+ load-order (re-tuned weight steps ahead of the activation loads)', 'lo'),
     ('reference: register-epilogue with the setup after the MFMAs (shortk form; Δ vs compact scales)', 'repi0')]
c4 = lambda fin, xr=False, lo=None: ch([('prod', 'prod'), ('base', 'v0'), ('csa', 'v1'), ('repi', 'v3')] + ([('xreg', 'v3r')] if xr else []) + ([('lo', lo)] if lo else []),
                                     {'repi0': ('v2', 'v1')} if not (xr or lo) else None)
table('Decode, K=5120', [('1_5120_1152', c4('v3')), ('4_5120_1152', c4('vx4r', True, 'vx4r')), ('1_5120_1792', c4('vx5', False, 'vx5')), ('4_5120_1792', c4('v3r', True))], S)
table('Decode, K=1280 and K=2048', [('1_1280_4096', c4('v3')), ('4_1280_4096', c4('v3')), ('1_2048_5120', c4('vx1', False, 'vx1')), ('4_2048_5120', c4('v3')),
                                   ('1_1280_8192', c4('v3')), ('4_1280_8192', c4('v3'))], S)
SN = [('hipbmm default (TensileLite StreamK)', 'prod'), ('Base: retime48 kernel (coverage q1 / q2, s4096b emitter), all hazscan rules', 'base'),
      ('+ activation-lookahead (lb=3)', 'lb'), ('+ cross-tile-lds-prefetch', 'x'), ('+ load-order (prologue issue order)', 'lo')]
cn = lambda fin: ch([('prod', 'prod'), ('base', 'v0'), ('lb', 'vlb3'), ('x', 'vlb3x'), ('lo', fin)])
table('N=32', [('32_1280_4096', cn('vp2d')), ('32_1280_8192', cn('vp2c'))], SN)
