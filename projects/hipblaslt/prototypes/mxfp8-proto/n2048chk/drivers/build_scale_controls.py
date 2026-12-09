# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import copy,json,re,hashlib,difflib
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/complete-manifest.json').read_text())[0]
rr=copy.deepcopy(r);rr['id']='scale-publication';rr['path_rows']=[];labels=['widerow-JN-fwd_w1fc','epilogue_overlap','direct_terminal'];rr['variants']=[copy.deepcopy(v) for v in r['variants'] if v['label'] in labels]
for v in list(rr['variants']):
 p=w/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text()
 a=s.index('buffer_load_dword v208,');b=s.index('\n',a)
 line=s[a:b];assert '// SA compact row' in line
 for suffix,new in [('sa_wait',line+'\ns_waitcnt vmcnt(0) // compact-scale publication before advancing M0'),('sa_regular',line.replace('buffer_load_dword v208,','buffer_load_dword v209, v208,').replace(' lds','')+'\ns_waitcnt vmcnt(0) // ordinary compact-scale load complete\nv_and_b32 v210, 63, v0\nv_lshlrev_b32 v210, 2, v210\nv_add_u32 v210, v198, v210\nds_write_b32 v210, v209\ns_waitcnt lgkmcnt(0) // explicit compact-scale LDS publication'),('sa_nop',line+'\ns_nop 2 // guard subsequent M0 rewrite')]:
  if v['label']!='epilogue_overlap' and suffix=='sa_nop':continue
  n=v['label']+'_'+suffix;t=s[:a]+new+s[b:];f=w/'kernels/scale-controls'/f'{n}.s';f.parent.mkdir(exist_ok=True);f.write_text(t);f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(f.relative_to(w)))))
  q=copy.deepcopy(v);q.update(label=n,spec=n+'='+v['spec'].split('=',1)[1].replace(str(p.relative_to(w)),str(f.relative_to(w))),sha256=hashlib.sha256(t.encode()).hexdigest(),audit_parent=str(p.relative_to(w)));rr['variants'].append(q)
(w/'specs/scale-controls.json').write_text(json.dumps([rr],indent=2)+'\n')
