"""summ.py: chain table from fin2-r{1,2,3}-n{N}.json (paired runs): per row median (over runs containing it), Δ vs the
previous row as median (range) of per-run paired Δs; final vs FlyDSL tuned and vs the per-run FlyDSL best; LOO."""
import json, statistics as st, sys
CH = ['prod', 'sk4', 'ring', 'csa', 'align', 'window', 'split', 'regepi']
LOO = ['loo_csa', 'loo_nt', 'loo_xcd', 'loo_win']
for n in (1, 4):
    runs = [json.load(open(f'results/fin2-{r}-n{n}.json')) for r in ('r1', 'r2', 'r3')]
    T = [{k: v['median_us'] for k, v in r['timing'].items()} for r in runs]
    names = {}
    for r in runs:
        for k, v in r['check'].items():
            if isinstance(v, dict) and v.get('kernel_name'): names[k] = v['kernel_name']
    fly = lambda t: {k: v for k, v in t.items() if k == 'flydsl' or k.startswith('fw')}
    med = lambda k: st.median(t[k] for t in T if k in t)
    def d(a, b):
        x = [t[a] - t[b] for t in T if a in t and b in t]; return st.median(x), min(x), max(x), len(x)
    print(f'## N={n}  slots={runs[0]["slots"]}  rotation_MiB={runs[0]["slot_check"]["regepi"]["rotation_MiB"]:.0f}')
    prev = None
    for k in CH:
        s = f'{k:8s} {med(k):7.3f}'
        if prev: m, lo, hi, c = d(k, prev); s += f'  Δ {m:+.3f} ({lo:+.3f} to {hi:+.3f}) n={c}'
        print(s); prev = k
    for k in LOO:
        m, lo, hi, c = d(k, 'regepi'); print(f'{k:8s} {med(k):7.3f}  vs final {m:+.3f} ({lo:+.3f} to {hi:+.3f}) n={c}')
    fb = [min(fly(t).values()) for t in T]; fbn = [names.get(min(fly(t), key=fly(t).get), 'tuned') for t in T]
    dd = [t['regepi'] - b for t, b in zip(T, fb)]; dt = [t['regepi'] - t['flydsl'] for t in T]; dp = [t['regepi'] - t['prod'] for t in T]
    print(f'final {med("regepi"):.3f}; FlyDSL tuned {med("flydsl"):.3f}; FlyDSL best per run {[round(x,3) for x in fb]} {fbn}')
    print(f'final vs FlyDSL best {st.median(dd):+.3f} ({min(dd):+.3f} to {max(dd):+.3f}); vs tuned {st.median(dt):+.3f} ({min(dt):+.3f} to {max(dt):+.3f}); vs prod {st.median(dp):+.3f}')
    print('per-run final', [round(t['regepi'], 3) for t in T], 'power', [round(r['telemetry']['power_w']['median']) for r in runs], 'sclk', [round(r['telemetry']['sclk_mhz']['median']) for r in runs])
    for k in sorted({k for t in T for k in fly(t)}): print('  ', k, names.get(k, 'tuned (production call)'), round(med(k), 3))
