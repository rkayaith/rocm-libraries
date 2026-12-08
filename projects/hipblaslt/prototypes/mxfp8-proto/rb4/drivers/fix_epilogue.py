# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,sys,difflib
W=Path('/workspace');sys.path.insert(0,str(W/'patches'));import hazscan
rs=json.loads((W/'specs/manifest.json').read_text());ls=json.loads((W/'specs/lineage.json').read_text());audit=json.loads((W/'results/static.json').read_text())
for r in rs[:2]:
 for i,v in enumerate(r['variants'][3:],3):
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text();old='s_mov_b32 s[sgprPostLoopFusedStore], 0 // rb4: shared epilogue must load its store arguments'
  if old in s:
   new=f's_mov_b32 s[sgprNumWorkGroups0], {r["M"]//32} // rb4: restore shared epilogue tile count\ns_mov_b32 s[sgprNumWorkGroups1], {r["N"]//(64 if r["N"]==128 else 32)} // rb4: restore shared epilogue tile count\n'+old;s=s.replace(old,new);raw=p.with_name(p.stem+'-tile-count-before-hazards.s');raw.write_text(s);fix=hazscan.fix(raw,p);assert fix['remaining']==0;v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest();rec=next(x for x in ls if x['shape']==r['shape'] and x['label']==v['label']);rec.update(output_sha256=v['sha256'],epilogue_reconciliation='Restore NumWorkGroups0/1 in their shifted branch registers before shared epilogue',epilogue_hazards=fix)
 for i,v in enumerate(r['variants'][3:],3):
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');par=W/r['variants'][i-1]['spec'].split(':')[1].removeprefix('/workspace/');rec=next(x for x in ls if x['shape']==r['shape'] and x['label']==v['label']);rec['parent_sha256']=hashlib.sha256(par.read_bytes()).hexdigest();p.with_suffix('.diff').write_text(''.join(difflib.unified_diff(par.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=str(par.relative_to(W)),tofile=str(p.relative_to(W)))));next(a for a in audit if a['shape']==r['shape'] and a['label']==v['label'])['source_sha256']=v['sha256']
(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');(W/'specs/lineage.json').write_text(json.dumps(ls,indent=2)+'\n');(W/'results/static.json').write_text(json.dumps(audit,indent=2)+'\n')
