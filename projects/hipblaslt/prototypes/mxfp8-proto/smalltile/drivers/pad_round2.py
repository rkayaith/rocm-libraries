# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Minimum safety padding using rb1b's normalized shipped-pattern acceptance."""
from pathlib import Path
import json,re,hashlib,sys,collections,difflib
W=Path('/workspace');sys.path.insert(0,str(W/'patches'));import hazscan
refs=json.loads((W/'specs/round2-shipped-reference.json').read_text())
def norm(x):
 x=re.sub(r'_e(?:32|64)\b','',x);x=re.sub(r'\b[sv]\d+|[sv]\[\d+:\d+\]',lambda m:m[0][0]+('[]' if '[' in m[0] else '#'),x)
 return re.sub(r'0x[0-9a-f]+|(?<![A-Za-z_])\b\d+\b','#',x)
def sig(h):return [(k,norm(h['text']),norm(h['producer'][k][1]),h['producer'][k][2],v) for k,v in h['need'].items()]
ship={tuple(x) for d in refs for h in d['scan']['hits'] for x in sig(h)}
rows=json.loads((W/'results/round2-generation.json').read_text());led=[]
cache={x['id']:x for x in json.loads((W/'results/round2-padding.json').read_text())} if (W/'results/round2-padding.json').exists() else {}
for r in rows:
 if not r.get('valid') or r.get('assembly_rc')!=0:continue
 if r['id'] in cache and cache[r['id']]['raw_source_sha256']==r['source_sha256']:
  c=cache[r['id']];r.update(c);led.append(c);continue
 p=W/r['source'];orig=p.read_bytes();q=p.with_name('kernel-port-safe.s');q.write_bytes(orig);steps=[]
 for turn in range(10):
  d=r['hazard_scan'] if turn==0 else hazscan.scan(q)
  unmatched=[h for h in d['hits'] if any(tuple(x) not in ship for x in sig(h))]
  if not unmatched:break
  waits=collections.defaultdict(int)
  for h in unmatched:
   assert h['line'] is not None;waits[h['line']]=max(waits[h['line']],max(h['need'].values()));steps.append(dict(round=turn,line=h['line'],pattern=sig(h),consumer=h['text']))
  ls=q.read_text().splitlines(True)
  for i,n in sorted(waits.items(),reverse=True):ls.insert(i-1,f's_nop {n-1} // smalltile: minimum generated hazard padding, rb1b procedure\n')
  q.write_text(''.join(ls))
 else:raise RuntimeError('padding did not converge '+r['id'])
 assert d['pk_f32_invalid_opsel']==0
 # Explicitly verify the assembled padded source, even if no padding was required.
 if not steps:d=hazscan.scan(q)
 assert not any(any(tuple(x) not in ship for x in sig(h)) for h in d['hits'])
 diff=q.with_suffix('.diff');diff.write_text(''.join(difflib.unified_diff(orig.decode().splitlines(True),q.read_text().splitlines(True),fromfile=r['source'],tofile=str(q.relative_to(W)))))
 r.update(raw_source=r['source'],raw_source_sha256=r['source_sha256'],source=str(q.relative_to(W)),source_sha256=hashlib.sha256(q.read_bytes()).hexdigest(),padding=steps,padding_diff=str(diff.relative_to(W)),remaining_unmatched=0,padded_scan=d)
 led.append({k:r[k] for k in ['id','M','N','K','raw_source','raw_source_sha256','source','source_sha256','padding','padding_diff','remaining_unmatched','padded_scan']})
 (W/'results/round2-padding.json').write_text(json.dumps(led,indent=2)+'\n');print('PADDED',r['id'],len(steps),flush=True)
(W/'results/round2-padded-generation.json').write_text(json.dumps(rows,indent=2)+'\n');print('PADDING_DONE',len(led),flush=True)
