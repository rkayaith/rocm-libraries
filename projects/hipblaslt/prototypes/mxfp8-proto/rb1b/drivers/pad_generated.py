# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Pad only generated hazard patterns absent from the frozen shipped examples."""
from pathlib import Path
import json,re,hashlib,sys,collections
W=Path(__file__).resolve().parents[1];sys.path.insert(0,str(W/'patches'));import hazscan
src=json.loads((W/'specs/shipped-hazard-reference.json').read_text())
def norm(x):
 x=re.sub(r'_e(?:32|64)\b','',x)
 x=re.sub(r'\b[sv]\d+|[sv]\[\d+:\d+\]',lambda m:m[0][0]+('[]' if '[' in m[0] else '#'),x)
 return re.sub(r'0x[0-9a-f]+|(?<![A-Za-z_])\b\d+\b','#',x)
def sig(h):return [(k,norm(h['text']),norm(h['producer'][k][1]),h['producer'][k][2],v) for k,v in h['need'].items()]
ship={x for d in src['shipped'] for h in d['scan']['hits'] for x in sig(h)}
rs=json.loads((W/'specs/manifest.json').read_text());ledger=[]
for r in rs:
 for v in r['variants']:
  if 'TensileLite' not in v.get('kind',''):continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');orig=p.read_bytes();q=p.with_name(p.stem+'-safe.s');q.write_bytes(orig);steps=[]
  for turn in range(10):
   d=hazscan.scan(q);unmatched=[h for h in d['hits'] if any(x not in ship for x in sig(h))]
   if not unmatched:break
   waits=collections.defaultdict(int)
   for h in unmatched:
    assert h['line'] is not None;waits[h['line']]=max(waits[h['line']],max(h['need'].values()));steps.append(dict(line=h['line'],pattern=sig(h),consumer=h['text']))
   ls=q.read_text().splitlines(True)
   for i,n in sorted(waits.items(),reverse=True):ls.insert(i-1,f's_nop {n-1} // rb1b: generated hazard absent from shipped reference\n')
   q.write_text(''.join(ls))
  else:raise RuntimeError('generated padding did not converge')
  assert d['pk_f32_invalid_opsel']==0
  ledger.append(dict(M=r['M'],N=r['N'],K=r['K'],label=v['label'],raw_sha256=hashlib.sha256(orig).hexdigest(),source_sha256=hashlib.sha256(q.read_bytes()).hexdigest(),raw_source=str(p.relative_to(W)),source=str(q.relative_to(W)),padding=steps,shipped_matched_hazards=d['sites'],remaining_unmatched=0,scan=d))
  if steps:v['spec']=v['spec'].replace(str('/workspace/'+str(p.relative_to(W))),'/workspace/'+str(q.relative_to(W)));v['sha256']=hashlib.sha256(q.read_bytes()).hexdigest();v['generated_safety_padding']=steps
  else:q.unlink()
(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');(W/'results/generated-hazard-audit.json').write_text(json.dumps(ledger,indent=2)+'\n')
print('GENERATED_PATTERN_AUDIT',[(r['label'],len(r['padding']),r['shipped_matched_hazards']) for r in ledger],flush=True)
