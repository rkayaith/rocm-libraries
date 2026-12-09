# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import copy,json,re,hashlib,difflib
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/complete-manifest.json').read_text())[0]
new=[]
for label in ['widerow-JN-fwd_w1fc','epilogue_overlap','direct_terminal']:
 v=copy.deepcopy(next(v for v in r['variants'] if v['label']==label));p=w/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text()
 old='v_bfe_u32 v219, v0, 4, 2\nv_lshlrev_b32 v219, 3, v219\nv_mov_b32 v198, s99\nv_add_u32 v198, 98304, v198'
 assert s.count(old)==1
 t=s.replace(old,'v_and_b32 v198, 63, v0\nv_lshrrev_b32 v198, 4, v198\nv_add_u32 v198, s99, v198\nv_add_u32 v198, 98304, v198')
 t,n=re.subn(r'ds_read_b32 (v(?:18|19|220|221)), v198',r'ds_read_u8 \1, v198',t);assert n==40,n
 t,n=re.subn(r'^v_lshrrev_b32 v(18|19|220|221), v219, v\1\n','',t,flags=re.M);assert n==40,n
 f=w/'kernels/unaligned'/f'{label}_unaligned.s';f.parent.mkdir(exist_ok=True);f.write_text(t);f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(f.relative_to(w)))))
 v.update(label=label+'_unaligned',spec=(label+'_unaligned')+'='+v['spec'].split('=',1)[1].replace(str(p.relative_to(w)),str(f.relative_to(w))),sha256=hashlib.sha256(t.encode()).hexdigest(),audit_parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(s.encode()).hexdigest());new.append(v)
a=copy.deepcopy(r);a.update(id='unaligned-controls',variants=new,path_rows=[]);(w/'specs/unaligned-controls.json').write_text(json.dumps([a],indent=2)+'\n')
x=(w/'drivers/completion_batch.py').read_text().replace('completion-forward','unaligned-forward').replace('completion-reverse','unaligned-reverse').replace('completion-random-load','unaligned-random-load');(w/'drivers/unaligned_batch.py').write_text(x)
a=copy.deepcopy(r);a.update(id='unaligned-chain',variants=r['variants']+new,sustained_required=True);(w/'specs/unaligned-chain.json').write_text(json.dumps([a],indent=2)+'\n')
print('UNALIGNED_BUILT',len(new))
