# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Lean-store tuning with live prologue D/stride state and no generic restoration."""
from pathlib import Path
import copy,json,hashlib,difflib,re
from review_ops import byte,lean,address
w=Path(__file__).resolve().parents[1]
r=json.loads((w/'specs/final-chain.json').read_text())[0]
c=json.loads((w/'specs/review-choice.json').read_text())[0]
rr=copy.deepcopy(r);rr.update(id='review-entry-v2',path_rows=[],variants=[],final_candidates=[])
pool={v['label']:v for v in r['variants']+c['variants']}
rr['variants']=[pool[n] for n in ['prod','fused_tail','fused_tail_byte','lean_tail_overlap_byte','lean_full_overlap_byte','previous_final_fixed']]
def path(v):return v['spec'].split(':')[1].removeprefix('/workspace/')
def source(v):return (w/path(v)).read_text()
def put(v,label,s):
 p=path(v);f=w/'kernels/review-entry'/f'{label}.s';f.parent.mkdir(exist_ok=True);f.write_text(s)
 f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(source(v).splitlines(True),s.splitlines(True),fromfile=p,tofile=str(f.relative_to(w)))))
 q=copy.deepcopy(v);q.update(label=label,spec=label+'='+v['spec'].split('=',1)[1].replace(p,str(f.relative_to(w))),sha256=hashlib.sha256(s.encode()).hexdigest(),audit_parent=p,parent_sha256=hashlib.sha256(source(v).encode()).hexdigest());rr['variants'].append(q);return q
def entry(s):
 a=s.index('/* PLSKEEP restore raw launch state;');b=s.index('/* lean-epilogue:',a)
 # The specialized prologue already loaded D into s48:49, stride into s52,
 # and tokens into s17. No loop instruction writes those registers.
 s=s[:a]+'/* direct-epilogue-entry: live prologue s17/s48:49/s52 supply the plain store. */\n'+s[b:]
 a=s.index('s_branch label_SkipToEnd\nlabel_PLSKEEP_Fused_Loop:');b=s.index('label_SkipToEnd:',a)
 return s[:a]+'/* Direct terminal fallthrough; the inactive fused/generic dispatch is omitted. */\nlabel_SkipPreloopGR:\n'+s[b:]
def trim(s):
 s=address(s);a=s.index('label_SkipToEnd:');b=s.index('v_accvgpr_read_b32 v120, acc0',a)
 sec,n=re.subn(r'^s_nop 7\n','',s[a:b],flags=re.M);assert n==2
 return s[:a]+sec+s[b:]
v=pool['final_load_spread_fixed']
for by in [False,True]:
 suffix='_byte' if by else '_aligned';s=lean(byte(source(v)) if by else source(v))
 p=put(v,'lean_reload'+suffix,s)
 q=put(p,'direct_entry'+suffix,entry(source(p)))
 z=put(q,'direct_entry_trim'+suffix,trim(source(q)))
 rr['final_candidates'].append(z['label'])
# Historical prior final already uses SA byte reads; independently optimize its
# unchanged store address interval rather than silently treating it as aligned.
v=pool['previous_final_fixed'];put(v,'previous_address_trim',trim(source(v)))
rr['final_candidates']+=c['final_candidates']+['previous_address_trim','previous_final_fixed']
(w/'specs/review-entry-v2.json').write_text(json.dumps([rr],indent=2)+'\n')
print('REVIEW_ENTRY_BUILT',len(rr['variants']))
