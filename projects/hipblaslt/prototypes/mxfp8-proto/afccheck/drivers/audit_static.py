# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,sys,hashlib
W=Path('/workspace');sys.path.insert(0,str(W/'patches'));import hazscan
rows=json.loads((W/'results/static-gate.json').read_text());parents=json.loads((W/'results/generation-accepted.json').read_text())
def sig(h):return {(rule,h['text'],h['producer'][rule][1],need) for rule,need in h['need'].items()}
for r in rows:
 p=W/'kernels'/f"{r['id']}-afc{r['afc']}.s";s=hazscan.scan(p);parent=next(q for q in parents if q['id']==r['id']);baseline=next(q for q in rows if q['id']==r['id'] and q['afc']==parent['parent_mode'])['scan'];allowed=set().union(*(sig(h) for h in baseline['hits'])) if baseline['hits'] else set();assert all(sig(h)<=allowed for h in s['hits'])
 r.update(scan=s,source_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),pass_=True);print('FINAL_STATIC',r['id'],r['afc'],s['sites'],flush=True)
(W/'results/static-gate.json').write_text(json.dumps(rows,indent=2)+'\n')
print('FINAL_STATIC_DONE',flush=True)
