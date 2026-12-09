# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Pad only unmatched signatures; use the smalltile/rb1b shipped-pattern rule."""
from pathlib import Path
import json,re,sys,collections,hashlib,difflib
W=Path(__file__).resolve().parents[1];sys.path.insert(0,str(W/'patches'));import hazscan
refs=json.loads((W/'specs/round2-shipped-reference.json').read_text())
def norm(x):
 x=re.sub(r'_e(?:32|64)\b','',x);x=re.sub(r'\b[sv]\d+|[sv]\[\d+:\d+\]',lambda m:m[0][0]+('[]' if '[' in m[0] else '#'),x)
 return re.sub(r'0x[0-9a-f]+|(?<![A-Za-z_])\b\d+\b','#',x)
def sig(h):return [(k,norm(h['text']),norm(h['producer'][k][1]),h['producer'][k][2],v) for k,v in h['need'].items()]
ship={tuple(x) for d in refs for h in d['scan']['hits'] for x in sig(h)}
rows=json.loads((W/'specs/manifest.json').read_text());ledger=[];lineage=json.loads((W/'specs/lineage.json').read_text())
for r in rows:
 prev=None
 for v in r['variants']:
  if v['label']=='prod':continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');orig=p.read_bytes();steps=[]
  for line in p.read_text().splitlines():
   if line.lstrip().startswith(('buffer_load','buffer_store')):
    match=re.search(r'offset:(\d+)',line)
    assert not match or int(match[1])<=4095,('buffer immediate truncation',p,line)
  for turn in range(10):
   d=hazscan.scan(p);bad=[h for h in d['hits'] if any(tuple(x) not in ship for x in sig(h))]
   if not bad:break
   assert v['label']!='base','exact smalltile base must already satisfy its inherited-pattern gate'
   waits=collections.defaultdict(int)
   for h in bad:
    assert h['line'] is not None;waits[h['line']]=max(waits[h['line']],max(h['need'].values()));steps.append(dict(round=turn,line=h['line'],pattern=sig(h),consumer=h['text']))
   ls=p.read_text().splitlines(True)
   for i,n in sorted(waits.items(),reverse=True):ls.insert(i-1,f's_nop {n-1} // mt16chain minimum hazard padding\n')
   p.write_text(''.join(ls))
  else:raise RuntimeError('padding did not converge')
  assert not bad and d['pk_f32_invalid_opsel']==0
  digest=hashlib.sha256(p.read_bytes()).hexdigest();v['sha256']=digest
  ledger.append(dict(shape=r['shape'],label=v['label'],raw_sha256=hashlib.sha256(orig).hexdigest(),sha256=digest,padding=steps,remaining_unmatched=0,scan=d))
  lr=next((q for q in lineage if q['shape']==r['shape'] and q['label']==v['label']),None)
  if lr:
   lr['sha256']=digest
   if prev:
    lr['parent_sha256']=hashlib.sha256(prev.read_bytes()).hexdigest();(W/lr['diff']).write_text(''.join(difflib.unified_diff(prev.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=prev.name,tofile=p.name)))
   prev=p
  print('PADDED',r['shape'],v['label'],len(steps),flush=True)
(W/'specs/manifest.json').write_text(json.dumps(rows,indent=2)+'\n');(W/'specs/lineage.json').write_text(json.dumps(lineage,indent=2)+'\n');(W/'results/static.json').write_text(json.dumps(ledger,indent=2)+'\n')
