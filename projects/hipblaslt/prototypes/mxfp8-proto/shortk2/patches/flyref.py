#!/usr/bin/env python3
"""flyref.py SHAPE RESULT.json [TOP]: neighbourhood of the TOP (default 2) fastest FlyDSL rows of a wide-sweep result
(nb -2..+2, bd 2/3/4 when present, sk 1/2/4, xcd toggled) printed as flyx.txt lines 'SHAPE frN=name'."""
import json, sys, re
shape, f = sys.argv[1:3]; top = int(sys.argv[3]) if len(sys.argv) > 3 else 2
r = json.load(open(f)); argv = r['argv']
names = {}
for i, x in enumerate(argv):
    if x == '--flyk': l, n = argv[i + 1].split('=', 1); names[l] = n
tm = {k: v['median_us'] for k, v in r['timing'].items() if k in names}
best = sorted(tm, key=tm.get)[:top]
out = []
for b in best:
    n = names[b]; out.append(n)
    m = re.match(r'(flydsl_bmm_mxfp8_mfma_t\d+x\d+x\d+_w\dx\d)_nb(\d+)_sk(\d+)(_bd\d)?((?:_nt)?)((?:_xcd)?)((?:_sps)?)$', n)
    pre, nb, sk, bd, nt, xcd, sps = m.group(1), int(m.group(2)), int(m.group(3)), m.group(4) or '', m.group(5), m.group(6), m.group(7)
    mk = lambda nb_=nb, sk_=sk, bd_=bd, xcd_=xcd: f'{pre}_nb{nb_}_sk{sk_}{bd_}{nt}{xcd_}{sps}'
    for d in (-2, -1, 1, 2):
        if nb + d >= 2: out.append(mk(nb_=nb + d))
    if bd:
        for b2 in ('_bd2', '_bd3', '_bd4'): out.append(mk(bd_=b2))
    for s2 in (1, 2, 4): out.append(mk(sk_=s2))
    out.append(mk(xcd_='' if xcd else '_xcd'))
seen = []
for n in out:
    if n not in seen: seen.append(n)
for i, n in enumerate(seen): print(f'{shape} fr{i}={n}')
