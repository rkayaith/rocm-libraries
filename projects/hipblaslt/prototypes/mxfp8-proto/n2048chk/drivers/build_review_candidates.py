# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Review candidates: identical scratch-fixed loop, alternate scale/store choices."""
from pathlib import Path
import copy,difflib,hashlib,json,re

w=Path(__file__).resolve().parents[1]
r=json.loads((w/'specs/final-chain.json').read_text())[0]
rr=copy.deepcopy(r)
rr.update(id='review-choice',path_rows=[],variants=[],final_candidates=[])
pool={v['label']:v for v in r['variants']}
def path(v):return v['spec'].split(':')[1].removeprefix('/workspace/')
def source(v):return (w/path(v)).read_text()
def byte(s):
 old='v_bfe_u32 v219, v0, 4, 2\nv_lshlrev_b32 v219, 3, v219\nv_mov_b32 v198, s99\nv_add_u32 v198, 98304, v198'
 assert s.count(old)==1
 s=s.replace(old,'v_and_b32 v198, 63, v0\nv_lshrrev_b32 v198, 4, v198\nv_add_u32 v198, s99, v198\nv_add_u32 v198, 98304, v198')
 s,n=re.subn(r'ds_read_b32 (v(?:18|19|220|221)), v198',r'ds_read_u8 \1, v198',s);assert n==40
 s,n=re.subn(r'^v_lshrrev_b32 v(18|19|220|221), v219, v\1\n','',s,flags=re.M);assert n==40
 return s
def lean(s):
 old='s_cmp_eq_u32 s10, 1\ns_cbranch_scc1 label_PLSKEEP_Fused_Loop'
 assert s.count(old)==1
 s=s.replace(old,'/* lean-epilogue: complete terminal MFMAs and enter the clipped hand store. */',1)
 old='s_branch label_Summation_End_26\nlabel_PLSKEEP_Fused_Loop:'
 assert s.count(old)==1
 return s.replace(old,'s_branch label_SkipToEnd\nlabel_PLSKEEP_Fused_Loop:',1)
def address(s):
 # Carry the already selected terminal-address overlap into the active lean arm.
 a=s.index('label_SkipToEnd:');b=s.index('v_accvgpr_read_b32 v120, acc0',a)
 c=s.index('s_mul_i32 s8, s[sgprWorkGroup1], 96',b)
 e=s.index('v_cvt_pk_bf16_f32 v168, v120, v121',c)
 setup=s[c:e]
 return s[:b]+'/* Terminal output setup covers the final MFMA-to-ACC-read dependency. */\n'+setup+s[b:c]+s[e:]
def put(v,label,s):
 p=path(v);f=w/'kernels/review-choice'/f'{label}.s';f.parent.mkdir(exist_ok=True);f.write_text(s)
 f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(source(v).splitlines(True),s.splitlines(True),fromfile=p,tofile=str(f.relative_to(w)))))
 q=copy.deepcopy(v);q.update(label=label,spec=label+'='+v['spec'].split('=',1)[1].replace(p,str(f.relative_to(w))),sha256=hashlib.sha256(s.encode()).hexdigest(),audit_parent=p,parent_sha256=hashlib.sha256(source(v).encode()).hexdigest())
 rr['variants'].append(q);return q
rr['variants']=[pool['prod'],pool['fused_tail'],pool['previous_final_fixed']]
v=pool['fused_tail'];put(v,'fused_tail_byte',byte(source(v)))
for tail in [True,False]:
 v=pool['fused_tail' if tail else 'fused_overlap_pack'];prefix='lean_tail' if tail else 'lean_full'
 for by in [False,True]:
  s=byte(source(v)) if by else source(v);s=lean(s);suffix='_byte' if by else '_aligned'
  if tail:put(v,prefix+'_plain'+suffix,s)
  q=put(v,prefix+'_overlap'+suffix,address(s));rr['final_candidates'].append(q['label'])
rr['final_candidates']+=['fused_tail','fused_tail_byte']
(w/'specs/review-choice.json').write_text(json.dumps([rr],indent=2)+'\n')
print('REVIEW_CANDIDATES_BUILT',len(rr['variants']))
