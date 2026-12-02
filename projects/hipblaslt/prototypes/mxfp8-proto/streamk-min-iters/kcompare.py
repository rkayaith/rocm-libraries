# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Compare captured launches across settings: kernel, grid/block and non-pointer kernarg
dwords (pointer words located by the capture's role/buffer bindings are masked).
usage: kcompare.py OUT.json CAPROOT  (groups CAPROOT/<shape>-<setting>)"""
import json, sys
from collections import defaultdict
from pathlib import Path
import lab

out, root = sys.argv[1], Path(sys.argv[2])
groups = defaultdict(dict)
for d in sorted(root.iterdir()):
    if not (d / 'info.json').exists():
        continue
    shape, setting = d.name.rsplit('-', 1)
    groups[shape][setting] = d
res = {}
for shape, sets in groups.items():
    row = {}
    caps = {}
    for s, d in sets.items():
        try:
            caps[s] = lab.Capture(d)
        except Exception as e:  # no Cijk launch (e.g. a non-Tensile path)
            row[s] = {'error': str(e)[:120]}
    if 'def' in caps:
        base = caps['def']
        ptr = {off + i for off, *_ in base.words for i in range(0, 8, 4)}
        for s, c in caps.items():
            ka, kb = bytes(base.kernarg), bytes(c.kernarg)
            diff = [(i, int.from_bytes(ka[i:i + 4], 'little'), int.from_bytes(kb[i:i + 4], 'little'))
                    for i in range(0, min(len(ka), len(kb)), 4) if i not in ptr and ka[i:i + 4] != kb[i:i + 4]]
            row[s] = {'kernel': c.meta['name'], 'grid': c.meta['grid'][0], 'block': c.meta['block'][0],
                      'same_kernel': c.meta['name'] == base.meta['name'], 'nonptr_kernarg_diffs': diff}
    res[shape] = row
    print(shape, {s: (r.get('grid'), r.get('same_kernel'), len(r.get('nonptr_kernarg_diffs', [])) if 'error' not in r else r['error'][:40])
                  for s, r in row.items()})
Path(out).write_text(json.dumps(res, indent=1) + '\n')
