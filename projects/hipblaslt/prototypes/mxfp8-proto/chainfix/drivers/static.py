# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,sys,hashlib,difflib
W=Path('/workspace');sys.path.insert(0,str(W/'patches'));import hazscan
name=sys.argv[1];rs=json.loads((W/name).read_text());audits=[]
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
for r in rs:
 prev=None
 for v,q in zip(r['variants'],r['path_rows']):
  if v['label']=='prod':continue
  p=W/q['kernel_path'];a=hazscan.scan(p);fix=None
  if a['sites']:
   reference=W/'specs/generated-hazard-audit.json';known=json.loads(reference.read_text()) if reference.exists() else []
   accepted=next((x for x in known if x['source_sha256']==sha(p) and x['remaining_unmatched']==0),None)
   if accepted:audits.append(dict(shape=r['shape'],label=v['label'],counts=a['counts'],padding=accepted['padding'],output_sha256=sha(p),accepted_shipped_pattern=True,shipped_matched_hazards=accepted['shipped_matched_hazards'],remaining_unmatched=0));continue
   raw=p.with_suffix('.before-hazards.s');raw.write_bytes(p.read_bytes());fix=hazscan.fix(raw,p);assert fix['remaining']==0
  assert not hazscan.scan(p)['sites'];v['sha256']=sha(p)
  audits.append(dict(shape=r['shape'],label=v['label'],counts=a['counts'],padding=fix,output_sha256=sha(p)))
  if prev:p.with_suffix('.diff').write_text(''.join(difflib.unified_diff(prev.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=str(prev.relative_to(W)),tofile=str(p.relative_to(W)))))
  prev=p
(W/name).write_text(json.dumps(rs,indent=2)+'\n');(W/'results'/('static-'+Path(name).stem+'.json')).write_text(json.dumps(audits,indent=2)+'\n');print('STATIC_DONE',len(audits),flush=True)
