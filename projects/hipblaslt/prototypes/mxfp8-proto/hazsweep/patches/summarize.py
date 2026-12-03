#!/usr/bin/env python3
"""summarize.py RESULTS_DIR SPEC... : per spec and rotation mode (x = full rotation, s = shared activations), over runs
<m><r>-SPEC.json with GATE PASS: medians of every variant and per-run paired differences (median, min..max):
fixed - original (each of _m0 / _hz), original/fixed - FlyDSL best (fastest of the tuned call and the named configs in
that run), original - hipbmm default. Prints Markdown rows and writes RESULTS_DIR/summary.json."""
import json, sys, glob, os, re, statistics as st
d = sys.argv[1]; specs = sys.argv[2:]; out = {}
med = st.median
def rng(v): return f'{med(v):+.3f} ({min(v):+.3f} to {max(v):+.3f})'
for sp in specs:
    for m in 'xs':
        runs = []
        for f in sorted(glob.glob(f'{d}/{m}[0-9]-{sp}.json')):
            tag = os.path.basename(f)[:-5]; g = f'{d}/idle/{tag}-gate.txt'
            if not os.path.exists(g) or 'PASS' not in open(g).read(): continue
            r = json.load(open(f))
            if 'timing' not in r: continue
            runs.append({k: v['median_us'] for k, v in r['timing'].items()})
        if not runs: continue
        fly = lambda t: {k: v for k, v in t.items() if k == 'flydsl' or re.match(r'^f\d+$', k)}
        SUF = ('_m0', '_hz', '_hs', '_fix', '_hza', '_oa', '_hzv')
        bases = [k for k in runs[0] if k not in fly(runs[0]) and k != 'prod' and not k.endswith(SUF)]
        res = {'runs': len(runs), 'median_us': {k: med(t[k] for t in runs) for k in runs[0]}, 'fly_best_name': [min(fly(t), key=fly(t).get) for t in runs]}
        for b in bases:
            for suf in SUF:
                if b + suf in runs[0]: res[f'{b}{suf}-{b}'] = [t[b + suf] - t[b] for t in runs]
            for v in [b] + [b + s for s in SUF if b + s in runs[0]]:
                res[f'{v}-flybest'] = [t[v] - min(fly(t).values()) for t in runs]
                res[f'{v}-prod'] = [t[v] - t['prod'] for t in runs]
            res['flybest'] = [min(fly(t).values()) for t in runs]
        out[f'{sp}/{m}'] = res
        mu = res['median_us']
        print(f"## {sp} [{'full rotation' if m == 'x' else 'shared activations'}] runs={len(runs)} fly best: {set(res['fly_best_name'])}")
        print('  µs: ' + ', '.join(f'{k} {v:.3f}' for k, v in mu.items()) + f", FlyDSL best {med(res['flybest']):.3f}")
        for k, v in res.items():
            if isinstance(v, list) and v and isinstance(v[0], float): print(f'  {k}: {rng(v)}')
json.dump(out, open(f'{d}/summary.json', 'w'), indent=1)
