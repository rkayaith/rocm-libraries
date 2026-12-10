# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import re,json,copy,hashlib,difflib
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/complete-manifest.json').read_text())[0];v=next(v for v in r['variants'] if v['label']=='epilogue_overlap');p=v['spec'].split(':')[1].removeprefix('/workspace/');s=(w/p).read_text();rr=copy.deepcopy(r);rr.update(id='collision-write-replay',variants=[],path_rows=[])
a=s.index('v_and_b32 v193, 63, v0',s.index('// W(1) kh1 i1 h1'));b=s.index('v_and_b32 v197, 63, v0',a);sec=s[a:b]
points=[m.start() for m in re.finditer(r'^v_(?:lshrrev_b32 v191, 4|lshl_add_u32 v191, s93|and_b32 v191, 63)',sec,re.M)]
for i,pos in enumerate(points):
 label=f'collision_write_replay_{i}';skip=f'label_CollisionReplaySkip_{i}'
 inject=f'''/* Diagnostic: replay a completed W(1) word arriving inside live v191 address setup in the first observed failing tile/wave. */
s_cmp_eq_u32 s2, 7
s_cbranch_scc0 {skip}
s_cmp_eq_u32 s3, 9
s_cbranch_scc0 {skip}
s_cmp_eq_u32 s93, 2
s_cbranch_scc0 {skip}
s_sub_u32 s98, s92, 4096
buffer_load_dwordx4 v[188:191], v192, s[88:91], s98 offen offset:3072
s_waitcnt vmcnt(0)
{skip}:
'''
 t=s[:a+pos]+inject+s[a+pos:];f=w/'kernels/collision-replay'/f'{label}.s';f.parent.mkdir(exist_ok=True);f.write_text(t);f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=p,tofile=str(f.relative_to(w)))))
 q=copy.deepcopy(v);q.update(label=label,spec=label+'='+v['spec'].split('=',1)[1].replace(p,str(f.relative_to(w))),sha256=hashlib.sha256(t.encode()).hexdigest(),audit_parent=p,parent_sha256=hashlib.sha256(s.encode()).hexdigest());rr['variants'].append(q)
(w/'specs/collision-write-replay.json').write_text(json.dumps([rr],indent=2)+'\n');x=(w/'drivers/race_batch.py').read_text();start=x.index('for name,order,concurrent,rounds_');end=x.index(' vs=[',start);x=x[:start]+"for name,order,concurrent,rounds_,stress_,stride_,offset_,endpoints in [('collision-write-replay','forward',False,1,300,1,0,False)]:\n"+x[end:];(w/'drivers/collision_write_replay_batch.py').write_text(x)
print('COLLISION_REPLAY_BUILT',len(points))
