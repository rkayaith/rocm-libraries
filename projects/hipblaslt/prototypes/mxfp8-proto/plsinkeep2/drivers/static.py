# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,sys,hashlib
W=Path('/workspace');sys.path.insert(0,str(W/'drivers'));import hazscan
rows=json.loads((W/'specs/manifest.json').read_text());records=[]
for r in rows:
 for v,q in zip(r['variants'],r['path_rows']):
  if v['label']=='prod':continue
  p=W/q['kernel_path']
  if p.suffix!='.s':continue
  old=hashlib.sha256(p.read_bytes()).hexdigest();a=hazscan.scan(p);fix=None
  if a['sites']:
   raw=p.with_suffix('.before-hazards.s');raw.write_bytes(p.read_bytes());fix=hazscan.fix(raw,p);assert fix['remaining']==0
  assert not hazscan.scan(p)['sites'];v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest()
  records.append(dict(shape=r['shape'],label=v['label'],input_sha256=old,source_sha256=v['sha256'],counts=a['counts'],padding=fix,remaining_unmatched=0));print('STATIC',v['label'],flush=True)
(W/'specs/manifest.json').write_text(json.dumps(rows,indent=2)+'\n');(W/'results/static.json').write_text(json.dumps(records,indent=2)+'\n');print('STATIC_DONE',len(records),flush=True)
