#!/usr/bin/env python3
"""oobsum.py OOBSIZE.LOG: per kernel and role, the out-of-bounds extent from oobsize.sh: first fault position (tail+D),
the smallest clean tail pad (bounds the overread past the end), and head-guard faults (reads before the start)."""
import re, sys
res = {}
for l in open(sys.argv[1]):
    m = re.match(r"SIZE (\S+) (\S+) (tail|head) (\d+) head=\d fault=(\d)\s*(.*)", l)
    if not m: continue
    k, ro, mode, pad, f, rest = m.groups()
    w = re.search(r"where=(\S+)", rest); ok = re.search(r"'ok': (\w+)", rest)
    d = res.setdefault(k, {}).setdefault(ro, {'tail': [], 'head': None})
    info = w.group(1) if w else (('ok=' + ok.group(1)) if ok else '')
    if mode == 'tail': d['tail'].append((int(pad), int(f), info))
    else: d['head'] = (int(f), info)
for k, v in res.items():
    s = []
    for ro, d in v.items():
        t = d['tail']
        if not t: continue
        if t[0][1] == 0: s.append(f'{ro}: clean' + ('' if t[0][2] in ('ok=True', '') else f' ({t[0][2]})'))
        else:
            clean = [p for p, f, _ in t if f == 0]
            s.append(f"{ro}: fault {t[0][2]}, clean from pad {clean[0] if clean else '>65536'}")
        if d['head'] and d['head'][0]: s.append(f'{ro}: head fault {d["head"][1]}')
    print(f'{k}: ' + '; '.join(s))
