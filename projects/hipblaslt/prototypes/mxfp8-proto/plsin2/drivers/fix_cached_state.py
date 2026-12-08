# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,re,hashlib,difflib,sys
W=Path(__file__).resolve().parents[1];sys.path.insert(0,str(W/'patches'));import hazscan
rs=json.loads((W/'specs/manifest.json').read_text());ls=json.loads((W/'specs/lineage.json').read_text())
for r in rs:
 for i,v in enumerate(r['variants']):
  if i<3:continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text();iters=r['K']//256;shift=max(0,(iters-1).bit_length()-1);magic=min(0xffffffff,-(-(1<<(32+shift))//iters))
  state=f'v_mov_b32 v1, {iters} // plsin2: restore cached ItersPerTile after hand schedule\nv_mov_b32 v2, {magic} // plsin2: restore cached MagicNumberItersPerTile\nv_mov_b32 v3, {shift} // plsin2: restore cached MagicShiftItersPerTile\nv_mov_b32 v4, {iters} // plsin2: restore cached SKItersPerWG\nv_mov_b32 v5, {256 if r["N"]==128 else 160} // plsin2: restore cached skGrid\nv_mov_b32 v6, 1 // plsin2: fixed schedule is one complete contribution per tile\n'
  s=re.sub(r'(?m)^s_branch (label_Summation_End_\d+)$',lambda m:state+m[0],s)
  if s!=p.read_text():
   before=p.with_name(p.stem+'-pre-cache-state.s');before.write_bytes(p.read_bytes());raw=p.with_name(p.stem+'-cache-state-before-hazards.s');raw.write_text(s);fix=hazscan.fix(raw,p);assert fix['remaining']==0
   rec=next(x for x in ls if x['shape']==r['shape'] and x['label']==v['label']);rec.update(cached_state_fix='Restore branch cached v1-v6 epilogue state; old hand port only restored SGPR state',cache_state_hazards=fix)
  v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest()
 for i,v in enumerate(r['variants']):
  if i==0:continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');rec=next(x for x in ls if x['shape']==r['shape'] and x['label']==v['label']);rec['output_sha256']=v['sha256']
  if i>1:
   par=W/r['variants'][i-1]['spec'].split(':')[1].removeprefix('/workspace/');rec.update(parent=str(par.relative_to(W)),parent_sha256=hashlib.sha256(par.read_bytes()).hexdigest());p.with_suffix('.diff').write_text(''.join(difflib.unified_diff(par.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=str(par.relative_to(W)),tofile=str(p.relative_to(W)))))
(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');(W/'specs/lineage.json').write_text(json.dumps(ls,indent=2)+'\n');print('CACHED_STATE_FIXED')
