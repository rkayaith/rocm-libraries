# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Active route checks for the selected fused or compact direct terminal."""
from pathlib import Path
import copy,json,hashlib,difflib
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/review-chain.json').read_text())[0]
v=next(v for v in r['variants'] if v['label']==r['final']);p=v['spec'].split(':')[1].removeprefix('/workspace/');s=(w/p).read_text()
bad='''s_mul_i32 s8, s3, 96
s_mul_i32 s8, s8, s52
s_lshl_b32 s9, s2, 7
s_add_u32 s8, s8, s9
s_lshl_b32 s8, s8, 1
v_mov_b32 v222, s48
v_mov_b32 v223, s49
v_add_co_u32 v222, vcc, s8, v222
v_addc_co_u32 v223, vcc, 0, v223, vcc
v_mov_b32 v224, 0x7fc07fc0
flat_store_dword v[222:223], v224
s_waitcnt vmcnt(0)
s_endpgm
'''
generic='label_Summation_End_26:\n';assert s.count(generic)==1
if r['final'].startswith('direct_entry'):
 guard_label='guarded_direct_route';guard=bad
 old=json.loads((w/'specs/final-chain.json').read_text())[0];q=next(q for q in old['variants'] if q['label']=='final_load_spread_fixed');z=(w/q['spec'].split(':')[1].removeprefix('/workspace/')).read_text();a=z.index('/* PLSKEEP restore raw launch state;');b=z.index('s_cmp_eq_u32 s10, 1',a);restore=z[a:b]
 a=s.index('label_SkipPreloopGR:',s.index('/* K tile 19 */'))
 forced=s[:a]+'/* Diagnostic generic route: restore its original raw launch state after all terminal MFMAs. */\n'+restore+'s_mov_b32 s10, 0 // Diagnostic: generic path must own its store.\ns_branch label_Summation_End_26\n'+s[a:]
 assert 'label_PLSKEEP_Fused_Loop:' not in s
else:
 guard_label='guarded_fused_route';guard='s_cmp_lt_u32 s3, 22\ns_cbranch_scc0 label_ReviewRouteAllowEdge\n'+bad+'label_ReviewRouteAllowEdge:\n'
 forced=s.replace('s_cmp_eq_u32 s10, 1\ns_cbranch_scc1 label_PLSKEEP_Fused_Loop','s_mov_b32 s10, 0\ns_cmp_eq_u32 s10, 1\ns_cbranch_scc1 label_PLSKEEP_Fused_Loop',1);assert forced!=s
rr=copy.deepcopy(r);rr.update(id='review-route-v2',variants=[v],path_rows=[],bitwise_pairs=[guard_label+'='+v['label']]);built=[]
for label,t in [(guard_label,s.replace(generic,generic+guard,1)),('forced_generic_route',forced),('negative_route_guard',forced.replace(generic,generic+guard,1))]:
 f=w/'kernels/review-route-v2'/f'{label}.s';f.parent.mkdir(exist_ok=True);f.write_text(t);f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=p,tofile=str(f.relative_to(w)))))
 q=copy.deepcopy(v);q.update(label=label,spec=label+'='+v['spec'].split('=',1)[1].replace(p,str(f.relative_to(w))),sha256=hashlib.sha256(t.encode()).hexdigest(),audit_parent=p,parent_sha256=hashlib.sha256(s.encode()).hexdigest());built.append(q)
rr['variants']+=built[:2];(w/'specs/review-route-v2.json').write_text(json.dumps([rr],indent=2)+'\n');neg=copy.deepcopy(rr);neg.update(id='review-route-negative-v2',variants=[built[2]],bitwise_pairs=[]);(w/'specs/review-route-negative-v2.json').write_text(json.dumps([neg],indent=2)+'\n')
x=(w/'drivers/race_batch.py').read_text();a=x.index('for name,order,concurrent,rounds_');b=x.index(' vs=[',a);x=x[:a]+"for name,order,concurrent,rounds_,stress_,stride_,offset_,endpoints in [(r['id'],'forward',False,100,300,7,13,False)]:\n"+x[b:];x=x.replace('base=dict(RT_SCOPE=',"base=dict(RT_BITWISE_BASE=','.join(r.get('bitwise_pairs',[])),RT_SCOPE=");(w/'drivers/review_route_batch.py').write_text(x)
print('REVIEW_ROUTE_BUILT',r['final'],guard_label)
