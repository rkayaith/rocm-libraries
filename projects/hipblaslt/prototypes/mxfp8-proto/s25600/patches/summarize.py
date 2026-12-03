"""Median over processes of the final MI350X chain rows and of the per-process paired deltas."""
import json, statistics as st, sys
runs = [json.load(open(f))['summary'] for f in sys.argv[1:]]
names = list(runs[0])
med = {n: st.median(r[n]['median_us'] for r in runs) for n in names}
print('row', 'median_us', 'per-process', 'delta_vs_prev(median of per-process)', sep=' | ')
prev = None
for n in names:
    per = [r[n]['median_us'] for r in runs]
    d = '' if prev is None or n == 'fly' else f"{st.median(r[n]['median_us'] - r[prev]['median_us'] for r in runs):+.2f} " \
        f"({', '.join(f'{r[n][chr(109)+chr(101)+chr(100)+chr(105)+chr(97)+chr(110)+chr(95)+chr(117)+chr(115)] - r[prev][chr(109)+chr(101)+chr(100)+chr(105)+chr(97)+chr(110)+chr(95)+chr(117)+chr(115)]:+.2f}' for r in runs)})"
    print(n, f'{med[n]:.2f}', ' '.join(f'{x:.2f}' for x in per), d, sep=' | ')
    if n != 'fly':
        prev = n
last = [n for n in names if n != 'fly'][-1]
print('gap', last, '- fly:', f"{st.median(r[last]['median_us'] - r['fly']['median_us'] for r in runs):+.2f}",
      [round(r[last]['median_us'] - r['fly']['median_us'], 2) for r in runs])
print('max pass spread %:', {n: max(r[n]['order_spread_pct'] for r in runs) for n in names})
