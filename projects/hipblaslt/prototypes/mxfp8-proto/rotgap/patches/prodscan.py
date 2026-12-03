#!/usr/bin/env python3
"""prodscan.py OUT.json: hazard sites of the production hipb_mm kernel of every captured epic shape (coverage captures)."""
import glob, json, os, sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent)); import hazscan
res = {}; seen = {}
for cap in sorted(glob.glob('results/cap/hipbmm-*')):
    sh = cap.split('hipbmm-')[1]
    meta = json.load(open(glob.glob(cap + '/caps/*/meta.json')[0])); name = meta['name']
    if name not in seen:
        os.environ['HZ_SYM'] = name
        r = hazscan.scan(glob.glob(cap + '/co/*.gfx950.elf')[0])
        seen[name] = dict(instructions=r['instructions'], sites=r['sites'], counts=r['counts'], warnings=len(r['warnings']),
                          hits_by_label={})
        for h in r['hits']:
            for k in h['need']: seen[name]['hits_by_label'].setdefault(h['label'], {}).setdefault(k, 0); seen[name]['hits_by_label'][h['label']][k] += 1
    res[sh] = dict(kernel=name, **{k: v for k, v in seen[name].items() if k != 'hits_by_label'})
    print(sh, name[-60:], seen[name]['sites'], json.dumps(seen[name]['counts']), flush=True)
json.dump(dict(shapes=res, kernels=seen), open(sys.argv[1], 'w'), indent=1)
