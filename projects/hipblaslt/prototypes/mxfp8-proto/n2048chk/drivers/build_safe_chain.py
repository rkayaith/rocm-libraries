# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import copy,json,re,hashlib,difflib
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/complete-manifest.json').read_text())[0];r=copy.deepcopy(r);r['id']='n2048chk-safe2048';changes=[]
original=copy.deepcopy(r['variants'])
for v in r['variants']:
 if v['label']=='prod' or v['label']=='previous_final':continue
 p=w/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text()
 if 'buffer_load_dword v208,' not in s:continue
 a=s.index('buffer_load_dword v208,');b=s.index('\n',a);line=s[a:b];assert '// SA compact row' in line
 new=line.replace('buffer_load_dword v208,','buffer_load_dword v209, v208,').replace(' lds','')+'\ns_waitcnt vmcnt(0) // ordinary compact-scale load complete\nv_and_b32 v210, 63, v0\nv_lshlrev_b32 v210, 2, v210\nv_add_u32 v210, v198, v210\nds_write_b32 v210, v209\ns_waitcnt lgkmcnt(0) // explicit compact-scale LDS publication'
 t=s[:a]+new+s[b:];f=w/'kernels/safe-chain'/p.name;f.parent.mkdir(exist_ok=True);f.write_text(t);f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(f.relative_to(w)))))
 v.update(spec=v['spec'].replace(str(p.relative_to(w)),str(f.relative_to(w))),sha256=hashlib.sha256(t.encode()).hexdigest(),audit_parent=str(p.relative_to(w)))
 for q in r['path_rows']:
  if q['label']==v['label']:
   q['kernel_path']=str(f.relative_to(w))
   if q['label']=='widerow-JN-fwd_w1fc':q['description']='AIHPBLAS-5999-compact-scales: aligned compact scale dwords and lane-byte selection; publish weight-scale rows through ordinary register loads and explicit LDS writes to repair intermittent B32 direct-to-LDS corruption'
 changes.append(dict(label=v['label'],parent_sha256=hashlib.sha256(s.encode()).hexdigest(),sha256=v['sha256'],parent=str(p.relative_to(w)),file=str(f.relative_to(w))))
for label,newlabel in [('epilogue_overlap','original_fused'),('direct_terminal','original_direct')]:
 v=copy.deepcopy(next(v for v in original if v['label']==label));v.update(label=newlabel,spec=newlabel+'='+v['spec'].split('=',1)[1]);r['variants'].append(v)
# Same terminal swap with the DTL publication fence as an independent control.
sr=json.loads((w/'specs/scale-controls.json').read_text())[0]
for label,newlabel in [('epilogue_overlap_sa_wait','fused_sa_wait'),('direct_terminal_sa_wait','direct_sa_wait')]:
 v=copy.deepcopy(next(v for v in sr['variants'] if v['label']==label));v.update(label=newlabel,spec=newlabel+'='+v['spec'].split('=',1)[1]);r['variants'].append(v)
(w/'specs/safe-manifest.json').write_text(json.dumps([r],indent=2)+'\n');(w/'specs/safe-source-audit.json').write_text(json.dumps(changes,indent=2)+'\n');print('SAFE_CHAIN',len(changes),len(r['variants']))
