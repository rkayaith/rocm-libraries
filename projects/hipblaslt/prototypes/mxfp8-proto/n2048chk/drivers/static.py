# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,sys,difflib
import hazscan
W=Path(__file__).resolve().parents[1];out=[]
cached={q['sha256']:q for q in json.loads((W/'results/static.json').read_text())} if (W/'results/static.json').exists() else {}
for manifest in ['n512-manifest.json','n2048-manifest.json']:
 r=json.loads((W/'specs'/manifest).read_text())[0]
 for v in r['variants']:
  if v['label']=='prod':continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/')
  old=p.read_text();h=hashlib.sha256(p.read_bytes()).hexdigest();s=dict(cached[h]) if h in cached else hazscan.scan(p)
  if s['sites'] and r['N']==2048:
   hz=p.with_suffix('.hz.s');fix=hazscan.fix(p,hz);p.write_bytes(hz.read_bytes());hz.unlink();s=hazscan.scan(p)
  assert s['sites']==0,(p,s['sites'])
  v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest();s.update(shape=r['shape'],label=v['label'],sha256=v['sha256']);out.append(s)
  original=W/v['audit_parent'] if v.get('audit_parent') else W/'inputs/original-kernels'/p.name
  p.with_suffix('.diff').write_text(''.join(difflib.unified_diff(original.read_text().splitlines(True),p.read_text().splitlines(True),fromfile='frozen/'+p.name,tofile=p.name)))
 (W/'specs'/manifest).write_text(json.dumps([r],indent=2)+'\n')
(W/'results/static.json').write_text(json.dumps(out,indent=2)+'\n')
print('STATIC_PASS',len(out))
