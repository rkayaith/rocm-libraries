# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import copy,json,re,hashlib,difflib
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/final-chain.json').read_text())[0];v=next(v for v in r['variants'] if v['label']==r['final']);p=v['spec'].split(':')[1].removeprefix('/workspace/');s=(w/p).read_text();rr=copy.deepcopy(r);rr.update(id='final-route',variants=[v],path_rows=[],bitwise_pairs=['guarded_fused_route='+v['label']]);audit=[]
# Active sentinel avoids a false pass from an unwritten recycled output allocation.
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
limit=22 if r.get('fused_tail') else 21
guard=f'''/* Diagnostic: generic route poisons valid output if a fused-eligible tile enters it. */
s_cmp_lt_u32 s3, {limit}
s_cbranch_scc0 label_FinalRouteAllowEdge
{bad}label_FinalRouteAllowEdge:
'''
forced=s.replace('s_cmp_eq_u32 s10, 1\ns_cbranch_scc1 label_PLSKEEP_Fused_Loop','s_mov_b32 s10, 0\ns_cmp_eq_u32 s10, 1\ns_cbranch_scc1 label_PLSKEEP_Fused_Loop',1);assert forced!=s
for label,t in [('guarded_fused_route',s.replace('label_Summation_End_26:\n','label_Summation_End_26:\n'+guard,1)),('forced_generic_route',forced),('negative_route_guard',forced.replace('label_Summation_End_26:\n','label_Summation_End_26:\n'+guard,1))]:
 f=w/'kernels/final-route'/f'{label}.s';f.parent.mkdir(exist_ok=True);f.write_text(t);f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=p,tofile=str(f.relative_to(w)))));q=copy.deepcopy(v);q.update(label=label,spec=label+'='+v['spec'].split('=',1)[1].replace(p,str(f.relative_to(w))),sha256=hashlib.sha256(t.encode()).hexdigest(),audit_parent=p,parent_sha256=hashlib.sha256(s.encode()).hexdigest());audit.append(q)
rr['variants']+=audit[:2];(w/'specs/final-route.json').write_text(json.dumps([rr],indent=2)+'\n');neg=copy.deepcopy(rr);neg.update(id='final-route-negative',variants=[audit[2]],bitwise_pairs=[]);(w/'specs/final-route-negative.json').write_text(json.dumps([neg],indent=2)+'\n')
x=(w/'drivers/race_batch.py').read_text();a=x.index('for name,order,concurrent,rounds_');b=x.index(' vs=[',a);x=x[:a]+"for name,order,concurrent,rounds_,stress_,stride_,offset_,endpoints in [(r['id'],'forward',False,100,300,7,13,False)]:\n"+x[b:];x=x.replace("base=dict(RT_SCOPE=", "base=dict(RT_BITWISE_BASE=','.join(r.get('bitwise_pairs',[])),RT_SCOPE=");(w/'drivers/final_route_batch.py').write_text(x)
print('FINAL_ROUTE_BUILT',limit)
