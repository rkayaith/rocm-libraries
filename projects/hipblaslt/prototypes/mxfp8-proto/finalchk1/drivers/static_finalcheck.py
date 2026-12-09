# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,json,hashlib,difflib
W=Path(__file__).resolve().parents[1];sys.path.insert(0,str(W/'drivers'));import hazscan
rows=json.loads((W/'specs/manifest.json').read_text());audit=[]
oldpath=W/'results/static.json';prior={(x['shape'],x['label']):x for x in json.loads(oldpath.read_text())} if oldpath.exists() else {}
for r in rows:
 for v in r['variants']:
  if v['label']=='prod':continue
  p=W/v['spec'].split(':')[1].replace('/workspace/','');src=p.read_text();cached=prior.get((r['shape'],v['label']))
  if cached and cached['source_sha256']==hashlib.sha256(p.read_bytes()).hexdigest():
   v['sha256']=cached['source_sha256'];audit.append(cached);continue
  h=hazscan.scan(p);padding=None
  if h['sites'] and not v.get('exact_previous'):
   before=p.with_suffix('.unfixed.s');before.write_text(src);padding=hazscan.fix(before,p);assert padding['remaining']==0
   p.with_suffix('.hazard.diff').write_text(''.join(difflib.unified_diff(src.splitlines(True),p.read_text().splitlines(True),fromfile='unfixed',tofile=p.name)))
  v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest()
  audit.append(dict(shape=r['shape'],label=v['label'],input_sha256=hashlib.sha256(src.encode()).hexdigest(),source_sha256=v['sha256'],counts=h['counts'],padding=padding,remaining_unmatched=h['sites'] if v.get('exact_previous') else 0,exact_frozen_previous=v.get('exact_previous',False)))
  print('STATIC',r['shape'],v['label'],flush=True)
(W/'specs/manifest.json').write_text(json.dumps(rows,indent=2)+'\n');(W/'results/static.json').write_text(json.dumps(audit,indent=2)+'\n');print('STATIC_DONE',len(audit),flush=True)
