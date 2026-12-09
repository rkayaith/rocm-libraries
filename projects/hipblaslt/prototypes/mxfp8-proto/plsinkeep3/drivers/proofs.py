# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Build current frozen-equivalence and forced-generic proof manifests."""
from pathlib import Path
import json,copy,re,hashlib,difflib
W=Path(__file__).resolve().parents[1]
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
r=json.loads((W/'specs/n2048-manifest.json').read_text())[0]
for mode in ['evidence','generic']:
 m=copy.deepcopy(r);vv=[];pairs=[];audit=[]
 for v in r['variants']:
  if v['label']=='prod' or v['label'].startswith('audit_'):continue
  src=W/v['spec'].split(':')[1].removeprefix('/workspace/');assert sha(src)==v['sha256']
  prefix='frozen_' if mode=='evidence' else 'generic_'
  if mode=='evidence':dst=W/'inputs/original-kernels'/src.name
  else:
   s=src.read_text();s,sites=re.subn(r'(?m)^(s_cmp_eq_u32 s(?:\[sgprPostLoopFusedStore\]|10), 1\b)',r's_mov_b32 s10, 0 // diagnostic: force layout-aware generic route\n\1',s);assert sites
   dst=W/'kernels/generic'/src.name;dst.parent.mkdir(exist_ok=True);dst.write_text(s);dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),s.splitlines(True),fromfile=str(src.relative_to(W)),tofile=str(dst.relative_to(W)))))
  assert dst.exists();dv=dict(v,label=prefix+v['label'],spec=prefix+v['label']+'='+v['spec'].split('=',1)[1].replace('/workspace/'+str(src.relative_to(W)),'/workspace/'+str(dst.relative_to(W))),sha256=sha(dst));vv+=[v,dv]
  pairs.append((v['label']+'='+dv['label']) if mode=='evidence' else (dv['label']+'='+v['label']))
  audit.append(dict(label=v['label'],source_sha256=v['sha256'],diagnostic_sha256=dv['sha256'],path=str(dst.relative_to(W))))
 m['variants']=vv;(W/f'specs/{mode}2048.json').write_text(json.dumps([m],indent=2)+'\n');(W/f'specs/{mode}2048-pairs.txt').write_text(','.join(pairs));(W/f'specs/{mode}2048-audit.json').write_text(json.dumps(audit,indent=2)+'\n')
 print('PROOF_MANIFEST',mode,len(vv))
