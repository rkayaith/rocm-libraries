# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Preserve all inherited hazard patterns; fix only patterns absent from the exact parent."""
from pathlib import Path
import sys,json,hashlib,re,difflib
W=Path('/workspace');sys.path.insert(0,str(W/'patches'));import hazscan
rows=json.loads((W/'results/generation-accepted.json').read_text());scans=json.loads((W/'results/static.json').read_text());out=[]
def sig(h):return {(rule,h['text'],h['producer'][rule][1],need) for rule,need in h['need'].items()}
for r in rows:
 baseline=next(x for x in scans if x['id']==r['id'] and x['afc']==r['parent_mode'])['scan'];allowed=set().union(*(sig(h) for h in baseline['hits'])) if baseline['hits'] else set()
 for afc in [1,0,2]:
  p=W/'kernels'/f"{r['id']}-afc{afc}.s";s=next(x for x in scans if x['id']==r['id'] and x['afc']==afc)['scan'];added=0
  for it in range(8):
   hs=[h for h in s['hits'] if not sig(h)<=allowed]
   if not hs:break
   adds={h['line']:max(h['need'].values()) for h in hs};lines=p.read_text().splitlines(True)
   p.write_text(''.join((f's_nop {adds[i]-1} // afccheck: activation-dispatch hazard\n' if i in adds else '')+l for i,l in enumerate(lines,1)));added+=len(adds);s=hazscan.scan(p)
  assert all(sig(h)<=allowed for h in s['hits']),(r['id'],afc,s['counts']);assert not s['pk_f32_invalid_opsel']
  txt=p.read_text()
  if not txt.startswith('// Copyright Advanced Micro Devices'):p.write_text('// Copyright Advanced Micro Devices, Inc., or its affiliates.\n// SPDX-License-Identifier: MIT\n'+txt)
  sha=hashlib.sha256(p.read_bytes()).hexdigest();r['source_sha256'][str(afc)]=sha
  out.append(dict(id=r['id'],afc=afc,source_sha256=sha,dispatch_hazard_padding_sites=added,inherited_pattern_signatures=len(allowed),inherited_sites=s['sites'],pass_=True,scan=s));print('GATE',r['id'],afc,'PAD',added,'INHERITED',s['sites'],flush=True)
 for tag,afc in [('inline',0),('none',2)]:
  x=W/'kernels'/f"{r['id']}-afc1.s";y=W/'kernels'/f"{r['id']}-afc{afc}.s";(W/'diffs'/f"{r['id']}-{tag}-final.diff").write_text(''.join(difflib.unified_diff(x.read_text().splitlines(True),y.read_text().splitlines(True),fromfile=str(x),tofile=str(y))))
 (W/'results/static-gate.json').write_text(json.dumps(out,indent=2)+'\n')
(W/'results/generation-accepted.json').write_text(json.dumps(rows,indent=2)+'\n')
for gpu in [5,7]:
 p=W/'specs'/f'manifest-gpu{gpu}.json';ms=json.loads(p.read_text())
 for m in ms:
  for v in m['variants']:
   if v['label']=='prod':continue
   r=next(r for r in rows if r['id']==v['case_id']);v['sha256']=r['source_sha256'][str(v['afc'])]
 p.write_text(json.dumps(ms,indent=2)+'\n')
print('STATIC_GATE_DONE',flush=True)
