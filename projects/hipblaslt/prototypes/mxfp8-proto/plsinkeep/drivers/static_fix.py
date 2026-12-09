# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,sys
import hazscan
W=Path(__file__).resolve().parents[1];mp=W/(sys.argv[1] if len(sys.argv)>1 else 'specs/manifest.json');rows=json.loads(mp.read_text());out=[];cached={q['sha256']:q for q in json.loads((W/'results/static.json').read_text())} if (W/'results/static.json').exists() else {}
for r in rows:
 for v in r['variants']:
  if v['label']=='prod':continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');old=hashlib.sha256(p.read_bytes()).hexdigest();fixed={}
  if old in cached:
   q=dict(cached[old],shape=r['shape'],label=v['label']);out.append(q);v['sha256']=old;continue
  preimage=W/'results/static-cache'/(old+'.s')
  if preimage.exists():
   p.write_bytes(preimage.read_bytes());v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest();out.append(dict(shape=r['shape'],label=v['label'],before_sha256=old,sha256=v['sha256'],fixed={'cached_preimage':True},sites=0));continue
  a=hazscan.scan(p)
  if a['sites']:
   q=W/'results/hazard-inputs'/p.name;q.parent.mkdir(exist_ok=True);q.write_bytes(p.read_bytes());fixed=hazscan.fix(q,p);a=hazscan.scan(p)
  assert not a['sites'] and not a['pk_f32_invalid_opsel'],(r['shape'],v['label'],a['sites'])
  v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest();out.append(dict(shape=r['shape'],label=v['label'],before_sha256=old,sha256=v['sha256'],fixed=fixed,sites=0))
mp.write_text(json.dumps(rows,indent=2)+'\n');(W/('results/static-'+mp.stem+'.json' if len(sys.argv)>1 else 'results/static.json')).write_text(json.dumps(out,indent=2)+'\n');print('STATIC_PASS',len(out))
