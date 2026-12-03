"""runtable.py: every paired timing run with the final kernel (r8f: labels spro / s25f / s27f(=p2ws) excluded) and FlyDSL:
run, variants, FlyDSL us, ours us, delta, GFX clock mean and power mean while > 500 W, gate."""
import glob, json, os, re, statistics
rows = []
for f in sorted(glob.glob('results/*.json'), key=os.path.getmtime):
    try:
        r = json.load(open(f))
    except Exception:
        continue
    s = r.get('summary')
    if not s or 'fly' not in s:
        continue
    ours = next((k for k in ('spro', 's25f') if k in s), None)
    if ours is None or (ours == 's25f' and not any('s25f-l.s' in a for a in r['argv'])):
        continue
    # only the final kernel r8f / s25f (same code)
    if ours == 'spro' and not any('r8f-l.s' in a for a in r['argv']):
        continue
    base = f[:-5]
    pw = [l.split() for l in open(base + '-power.txt')] if os.path.exists(base + '-power.txt') else []
    busy = [(int(x[1]) / 1e6, int(x[3]) / 1e6) for x in pw if len(x) >= 4 and int(x[3]) > 500e6]
    gate = open(base + '-gate.txt').read().split(':')[0].replace('foreign VRAM during run', '').strip() if os.path.exists(base + '-gate.txt') else 'pre-gate (idle check only)'
    rows.append((os.path.basename(base), len(s), s['fly']['median_us'], s[ours]['median_us'],
                 statistics.mean(c for c, _ in busy) if busy else 0, statistics.mean(p for _, p in busy) if busy else 0,
                 r.get('w_offset'), gate))
print('| run | variants | FlyDSL us | ours us | ours - FlyDSL | GFX MHz mean | W mean | gate |')
for n, k, fl, o, c, p, off, g in rows:
    print(f'| {n} | {k} | {fl:.2f} | {o:.2f} | {o - fl:+.2f} | {c:.0f} | {p:.0f} | {"PASS" if "PASS" in g else g[:30]} |')
d = [o - fl for _, _, fl, o, *_ in rows]
print(f'n={len(d)} median {statistics.median(d):+.2f} min {min(d):+.2f} max {max(d):+.2f}; runs with ours slower: {sum(x > 0 for x in d)}')
