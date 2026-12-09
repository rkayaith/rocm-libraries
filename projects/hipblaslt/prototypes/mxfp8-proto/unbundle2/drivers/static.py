# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,sys,hashlib,difflib
W=Path('/workspace');sys.path.insert(0,str(W/'drivers'));import hazscan
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
rows=json.loads((W/'specs/manifest.json').read_text());orig=json.loads((W/'specs/origins.json').read_text());known={x['origin_sha256'] for x in orig};records=[]
for r in rows:
 prev=None
 for v,q in zip(r['variants'],r['path_rows']):
  p=W/q['kernel_path'];oldsha=sha(p)
  if p.suffix!='.s':continue
  if oldsha in known:records.append(dict(shape=r['shape'],label=v['label'],source_sha256=oldsha,unchanged_validated_source=True));continue
  a=hazscan.scan(p);fix=None
  if a['sites']:
   raw=p.with_suffix('.before-hazards.s');raw.write_bytes(p.read_bytes());fix=hazscan.fix(raw,p);assert fix['remaining']==0
  assert not hazscan.scan(p)['sites'];v['sha256']=sha(p);records.append(dict(shape=r['shape'],label=v['label'],input_sha256=oldsha,output_sha256=sha(p),counts=a['counts'],padding=fix,remaining_unmatched=0));print('STATIC',r['shape'],v['label'],flush=True)
 for v,q in zip(r['variants'],r['path_rows']):
  p=W/q['kernel_path'];v['sha256']=sha(p)
  if prev:p.with_suffix('.diff').write_text(''.join(difflib.unified_diff(prev.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=str(prev.relative_to(W)),tofile=str(p.relative_to(W)))))
  prev=p
(W/'specs/manifest.json').write_text(json.dumps(rows,indent=2)+'\n');(W/'results/static.json').write_text(json.dumps(records,indent=2)+'\n')
print('STATIC_DONE',len(records),flush=True)
