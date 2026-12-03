#!/usr/bin/env python3
"""tsx.py JSON LABEL: exchange timing percentiles of a TS=1 DBG=xack split-exchange kernel (ns from the first wave start)."""
import json, sys
d = json.load(open(sys.argv[1]))['tstamp'][sys.argv[2]]['run0']
q = lambda xs, f: sorted(xs)[int(f * (len(xs) - 1))]
for name, f in [('last mfma', lambda r: r['p1']), ('stores acked', lambda r: r['hx']), ('ack - last mfma', lambda r: r['hx'] - r['p1']),
                ('poll rounds b0', lambda r: r['xcc']), ('end - ack', lambda r: r['en'] - r['hx']), ('end', lambda r: r['en'])]:
    xs = [f(r) for r in d]; print(f'{name:16s}', [q(xs, x) for x in (0, .1, .5, .9, 1)])
