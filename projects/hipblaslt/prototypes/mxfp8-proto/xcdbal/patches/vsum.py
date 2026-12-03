"""vsum.py TAG... -- A-B ... : (cwd = task root) per-run medians, FlyDSL best per run (labels f*), median (range) of paired differences A-B over runs."""
import json, sys
args = sys.argv[1:]; i = args.index('--'); tags, pairs = args[:i], [p.split('-') for p in args[i + 1:]]
med = lambda xs: (lambda s: s[len(s) // 2] if len(s) % 2 else (s[len(s) // 2 - 1] + s[len(s) // 2]) / 2)(sorted(xs))
rows = []
for t in tags:
    d = json.load(open(f'results/{t}.json')); tm = {k: v['median_us'] for k, v in d['timing'].items()}
    fb = min((v, k) for k, v in tm.items() if k.startswith('f')); tm['flybest'] = fb[0]
    gate = open(f'results/idle/{t}-gate.txt').read().split('->')[-1].strip()
    rows.append(tm); print(t, 'gate', gate, 'clk', d['telemetry']['sclk_mhz']['median'], 'P', d['telemetry']['power_w']['median'], 'flybest', fb[1], {k: round(v, 2) for k, v in tm.items()})
for k in rows[0]:
    print(f'median {k} {med([r[k] for r in rows]):.2f}')
for a, b in pairs:
    ds = [r[a] - r[b] for r in rows]; print(f'{a} - {b}: {med(ds):+.2f} ({min(ds):+.2f} to {max(ds):+.2f})')
