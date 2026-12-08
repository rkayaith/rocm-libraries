# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,sys,difflib
W=Path('/workspace');sys.path.insert(0,str(W/'patches'));import hazscan
rs=json.loads((W/'specs/manifest.json').read_text());ls=json.loads((W/'specs/lineage.json').read_text())
for r in rs[:2]:
 v=next(v for v in r['variants'] if v['label']=='raw_rolled_generic');p=W/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text();M,N,K=r['M'],r['N'],r['K']
 s=s.replace('s_mov_b32 s5, s42 // grid',f's_mov_b32 s5, {256 if N==128 else 160} // rb4: branch consumed the original grid SGPR')
 raw=p.with_name(p.stem+'-bridge-before-hazards.s');raw.write_text(s);fix=hazscan.fix(raw,p);assert fix['remaining']==0;v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest();rec=next(x for x in ls if x['shape']==r['shape'] and x['label']==v['label']);rec.update(output_sha256=v['sha256'],bridge_reconciliation='Token-minor rank and explicit fixed-launch ItersPerTile/SKItersPerWG/skGrid restored after branch scratch reuse',bridge_hazards=fix)
 for i,vv in enumerate(r['variants'][3:],3):
  pp=W/vv['spec'].split(':')[1].removeprefix('/workspace/');par=W/r['variants'][i-1]['spec'].split(':')[1].removeprefix('/workspace/');rr=next(x for x in ls if x['shape']==r['shape'] and x['label']==vv['label']);rr['parent_sha256']=hashlib.sha256(par.read_bytes()).hexdigest();pp.with_suffix('.diff').write_text(''.join(difflib.unified_diff(par.read_text().splitlines(True),pp.read_text().splitlines(True),fromfile=str(par.relative_to(W)),tofile=str(pp.relative_to(W)))))
(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');(W/'specs/lineage.json').write_text(json.dumps(ls,indent=2)+'\n');print('BRIDGE_FIXED')
