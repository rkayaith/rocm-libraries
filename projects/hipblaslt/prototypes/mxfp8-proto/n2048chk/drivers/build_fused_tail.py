# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,copy,hashlib,difflib,re
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/fused-tuning.json').read_text())[0];v=next(v for v in r['variants'] if v['label']=='fused_overlap_pack');p=v['spec'].split(':')[1].removeprefix('/workspace/');s=(w/p).read_text();assert s.count('s_cmp_lt_u32 s3, 21')==1;rr=copy.deepcopy(r);rr.update(id='fused-tail',variants=[r['variants'][0],v],path_rows=[],sustained_required=True)
def put(n,t,parent):
 old=(w/parent).read_text();f=w/'kernels/fused-tail'/f'{n}.s';f.parent.mkdir(exist_ok=True);f.write_text(t);f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(old.splitlines(True),t.splitlines(True),fromfile=parent,tofile=str(f.relative_to(w)))));q=copy.deepcopy(v);q.update(label=n,spec=n+'='+v['spec'].split('=',1)[1].replace(p,str(f.relative_to(w))),sha256=hashlib.sha256(t.encode()).hexdigest(),audit_parent=parent,parent_sha256=hashlib.sha256(old.encode()).hexdigest());rr['variants'].append(q);return q
t=s.replace('s_cmp_lt_u32 s3, 21','s_cmp_lt_u32 s3, 22');q=put('fused_tail',t,p)
for role in ['W','B']:
 a=t.index('/* PRELOOP start */');b=t.index('/* Epilogue argument reads',a);sec=t[a:b];sec,n=re.subn(r'^(buffer_load[^\n]+?)(\s+// '+role+r'\(\d+\)[^\n]*)$',lambda m:(m[1]+' sc1 nt' if role=='W' else m[1].replace(' lds',' sc1 nt lds'))+m[2],sec,flags=re.M);assert n>100;put('fused_tail_'+role.lower()+'_nt',t[:a]+sec+t[b:],q['spec'].split(':')[1].removeprefix('/workspace/'))
(w/'specs/fused-tail.json').write_text(json.dumps([rr],indent=2)+'\n');print('FUSED_TAIL_BUILT')
