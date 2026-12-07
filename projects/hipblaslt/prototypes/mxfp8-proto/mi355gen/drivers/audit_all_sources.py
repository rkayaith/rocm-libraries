# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Recheck every measured assembly with the complete casefix scanner."""
from pathlib import Path
import json,sys,hashlib
sys.path.insert(0,'/workspace/patches');import hazscan
w=Path('/workspace');out=[];seen={}
for r in json.loads((w/'specs/chain-manifest.json').read_text()):
 for v in r['variants']:
  if not v.get('sha256'):continue
  p=Path(v['spec'].split('=',1)[1].split(':')[1]);h=hashlib.sha256(p.read_bytes()).hexdigest();assert h==v['sha256']
  if h not in seen:
   q=hazscan.scan(p);assert not q['sites'],(p,q);q['vmcnt_ordering_hits']=hazscan.vmscan(p);seen[h]=q
  out.append(dict(M=r['M'],N=r['N'],K=r['K'],label=v['label'],source=str(p),sha256=h,audit=seen[h]))
(w/'specs/full-hazard-audit.json').write_text(json.dumps(out,indent=2)+'\n');print('ALL_SOURCE_HAZARDS_ZERO',len(out),flush=True)
