#!/usr/bin/env python3
"""flysweep.py T H1 H2 [MAX]: the AITER-tuned FlyDSL config of an epic shape (gfx950 CSV row, CSV M = tokens) plus a
small neighbourhood sweep, printed as rt.py --flyk arguments (label=kernelName). Neighbours: bmm family - nb -1/+1/+2,
sk -1/+1 (sk > 1), bd -1/+1, nt / xcd / sps toggled; 8w family - the other wave splits AxB of the same and the x0/x4/x8
variants; mxpsh - w0/w2 x x0/x4/x8."""
import csv, sys, re
T, H1, H2 = sys.argv[1:4]; MAX = int(sys.argv[4]) if len(sys.argv) > 4 else 10
CSV = '/workspace/sources/aiter/aiter/configs/model_configs/dsv41_a8w8_blockscale_mxscale_bpreshuffle_tuned_gemm.csv'
row = next(r for r in csv.DictReader(open(CSV)) if r['gfx'] == 'gfx950' and (r['M'], r['N'], r['K']) == (T, H2, H1))
tuned = row['kernelName']; out = []
def add(n):
    if n != tuned and n not in out: out.append(n)
if tuned.startswith('flydsl_bmm_mxfp8_mfma_'):
    b = tuned[len('flydsl_bmm_mxfp8_mfma_'):]
    parts = b.split('_'); base = parts[:2]; kv = {}; flags = []
    for p in parts[2:]:
        m = re.match(r'^(nb|sk|bd)(\d+)$', p)
        if m: kv[m.group(1)] = int(m.group(2))
        else: flags.append(p)
    def name(kv_, fl):
        s = base + [f'nb{kv_["nb"]}', f'sk{kv_["sk"]}'] + ([f'bd{kv_["bd"]}'] if 'bd' in kv_ else []) + [f for f in ('nt', 'xcd', 'sps') if f in fl]
        return 'flydsl_bmm_mxfp8_mfma_' + '_'.join(s)
    for d in (1, -1, 2):
        if kv['nb'] + d >= 2: add(name(dict(kv, nb=kv['nb'] + d), flags))
    for f in ('xcd', 'nt', 'sps'):
        add(name(kv, [x for x in flags if x != f] if f in flags else flags + [f]))
    if kv['sk'] > 1:
        for d in (1, -1): add(name(dict(kv, sk=kv['sk'] + d), flags))
    if 'bd' in kv:
        for d in (1, -1):
            if kv['bd'] + d >= 1: add(name(dict(kv, bd=kv['bd'] + d), flags))
elif tuned.startswith('flydsl_mxfp8_8w_'):
    pre, ab = tuned.rsplit('_', 1); a, b = ab.split('x')
    for a2 in '1234':
        if a2 != a: add(f'{pre}_{a2}x{b}')
    for b2 in '048':
        if b2 != b: add(f'{pre}_{a}x{b2}')
elif tuned.startswith('flydsl_mxpsh_'):
    m = re.match(r'^(.*)_w(\d)_x(\d)_sk1$', tuned)
    for w in '02':
        for x in '048':
            add(f'{m.group(1)}_w{w}_x{x}_sk1')
out = out[:MAX]
print(' '.join(f'--flyk fs{i}={n}' for i, n in enumerate(out)))
print('TUNED', tuned, file=sys.stderr)
