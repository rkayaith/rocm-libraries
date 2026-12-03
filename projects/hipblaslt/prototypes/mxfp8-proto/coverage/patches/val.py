#!/usr/bin/env python3
"""val.py RESULTS_DIR: validation of each shape's selected kernel (summary.json 'ours'): dev-GPU check (strict probe,
20-run determinism, bitwise vs the production capture, 300-launch bitwise stress), negative control (wrong weight
scales must fail), and the validation repeated inside every timing run."""
import json, sys, os
d = sys.argv[1]; rows = json.load(open(f'{d}/summary.json'))
print('| M | N | K | kernel | strict (rel. L2) | 20x det | bitwise = hipbmm | stress mismatches / launches | negative control | timing-run checks |')
print('|---:|---:|---:|---|---|---|---|---|---|---|')
for r in sorted(rows, key=lambda r: (r['N'], [1152, 1792, 4096, 5120, 8192, 25600].index(r['M']))):
    k = r['ours']; sh = r['shape']
    c = json.load(open(f'{d}/chk-{sh}.json'))['check'].get(k, {})
    n = json.load(open(f'{d}/neg-{sh}.json'))['check'].get(k, {}) if os.path.exists(f'{d}/neg-{sh}.json') else {}
    tc = []
    for p in ('u1', 'u2', 'u3', 't1', 't2', 't3'):
        f = f'{d}/{p}-{sh}.json'
        if os.path.exists(f) and (p.startswith('u') or r['N'] in (1, 4)):
            cc = json.load(open(f))['check'].get(k)
            if cc: tc.append(cc.get('ok') and cc.get('deterministic'))
    print(f"| {r['M']} | {r['N']} | {r['K']} | `{k}` | {'PASS' if c.get('ok') else 'FAIL'} ({c.get('rel_l2', 0):.2e}) | {'yes' if c.get('deterministic') else 'NO'} | "
          f"{'yes' if c.get('bitwise_equal_capture') else 'no'} | {c.get('stress_mismatches')} / {c.get('stress_launches')} ({c.get('stress_reference', '')}) | "
          f"{'fails (rel. L2 %.2f)' % n.get('rel_l2', 0) if n and not n.get('ok') else ('PASSED (bad)' if n else 'n/a')} | {sum(tc)}/{len(tc)} |")
