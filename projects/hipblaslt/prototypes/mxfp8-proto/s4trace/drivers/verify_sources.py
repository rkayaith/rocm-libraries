# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Verify delivered timed-source hashes and recorded raw construction ancestry."""
from pathlib import Path
import json,hashlib,sys
w=Path(__file__).resolve().parents[1];checks=[];missing=[]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def walk(x,origin):
 if isinstance(x,dict):
  for key,h in [('parent','parent_sha256'),('output','output_sha256')]:
   if key in x and h in x and isinstance(x[key],str):
    p=w/x[key].removeprefix('/workspace/')
    if p.is_file():assert sha(p)==x[h],(origin,key,p);checks.append(dict(record=origin,path=str(p.relative_to(w)),sha256=sha(p)))
    else:missing.append(dict(record=origin,path=x[key]))
  for v in x.values():walk(v,origin)
 elif isinstance(x,list):
  for v in x:walk(v,origin)
for p in sorted((w/'specs').glob('*lineage*.json')):walk(json.loads(p.read_text()),str(p.relative_to(w)))
for p in sorted((w/'specs').glob('*manifest.json')):
 x=json.loads(p.read_text())
 if isinstance(x,list):
  for r in x:
   if not isinstance(r,dict):continue
   for v in r.get('variants',[]):
    if not v.get('sha256'):continue
    src=w/v['spec'].split(':')[1].removeprefix('/workspace/');assert src.is_file() and sha(src)==v['sha256'],(p,v);checks.append(dict(record=str(p.relative_to(w)),path=str(src.relative_to(w)),sha256=sha(src)))
(w/'results/source-verification.json').write_text(json.dumps(dict(pass_=True,checked=len(checks),checks=checks,external_or_archival_references=missing),indent=2)+'\n');print('SOURCE_VERIFICATION',len(checks),'external',len(missing))
