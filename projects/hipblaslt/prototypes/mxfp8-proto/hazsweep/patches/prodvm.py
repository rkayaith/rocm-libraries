#!/usr/bin/env python3
"""prodvm.py OUT.json: vmcnt store-ordering scan (hazscan.vmscan) of every distinct production hipb_mm kernel of the epic
shapes (coverage captures), with the source label of each flagged wait."""
import glob, json, os, sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent)); import hazscan
res = {}
for cap in sorted(glob.glob('results/cap/hipbmm-*')):
    name = json.load(open(glob.glob(cap + '/caps/*/meta.json')[0]))['name']
    if name in res: res[name]['shapes'].append(cap.split('hipbmm-')[1]); continue
    os.environ['HZ_SYM'] = name
    h = hazscan.vmscan(glob.glob(cap + '/co/*.gfx950.elf')[0])
    res[name] = dict(shapes=[cap.split('hipbmm-')[1]], flagged=len(h), waits=[f"{x['N']}->{x['safe']}" for x in h])
    print(cap.split('hipbmm-')[1], name[-40:], len(h), res[name]['waits'][:8], flush=True)
json.dump(res, open(sys.argv[1], 'w'), indent=1)
