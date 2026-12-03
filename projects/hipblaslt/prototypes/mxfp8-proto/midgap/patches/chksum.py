#!/usr/bin/env python3
"""chksum.py RESULTS_DIR PREFIX: compact validation table of PREFIX-SHAPE.json (rt.py check / neg runs)."""
import json, sys, glob, os, re
d, pre = sys.argv[1], sys.argv[2]
for f in sorted(glob.glob(f'{d}/{pre}-*.json'), key=lambda p: [int(x) for x in re.findall(r'\d+', os.path.basename(p))[-3:]]):
    r = json.load(open(f)); sh = os.path.basename(f)[len(pre) + 1:-5]; out = []
    for k, c in r['check'].items():
        if not isinstance(c, dict): out.append(f'{k}:{c}'); continue
        if re.match(r'^fs?\d+$', k) and 'bad tile' in str(c.get('error', '')): continue
        s = ('OK' if c.get('ok') else 'FAIL') + ('' if c.get('deterministic', True) else '/nondet')
        if 'bitwise_equal_capture' in c: s += '/bw' if c['bitwise_equal_capture'] else '/nbw'
        if 'stress_mismatches' in c: s += f"/st{c['stress_launches']}:{c['stress_mismatches']}"
        if c.get('error'): s += '/ERR:' + c['error'][:60]
        out.append(f'{k}:{s}')
    print(sh, ' '.join(out))
