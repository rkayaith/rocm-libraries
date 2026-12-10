# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Build actual measured paths for either scale choice and terminal store."""
from pathlib import Path
import copy,json,hashlib,difflib
from review_ops import byte
from review_priority import priority
w=Path(__file__).resolve().parents[1]
r=json.loads((w/'specs/final-chain.json').read_text())[0]
e=json.loads((w/'specs/review-entry-v2.json').read_text())[0]
c=json.loads((w/'specs/review-choice.json').read_text())[0]
pool={v['label']:v for v in r['variants']+e['variants']+c['variants']}
rr=copy.deepcopy(r);rr.update(id='review-chain',path_rows=[],variants=[],path_options={},sustained_required=True)
def path(v):return v['spec'].split(':')[1].removeprefix('/workspace/')
def source(v):return (w/path(v)).read_text()
def add(v):
 if not any(q['label']==v['label'] for q in rr['variants']):rr['variants'].append(copy.deepcopy(v))
def row(v,description):
 add(v);return dict(label=v['label'],description=description,produced_by='hand-patched assembly',kernel_path=path(v))
def put(v,label,s,parent=None):
 parent=parent or v;p=path(parent);f=w/'kernels/review-chain'/f'{label}.s';f.parent.mkdir(exist_ok=True);f.write_text(s)
 f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(source(parent).splitlines(True),s.splitlines(True),fromfile=p,tofile=str(f.relative_to(w)))))
 q=copy.deepcopy(v);q.update(label=label,spec=label+'='+v['spec'].split('=',1)[1].replace(path(v),str(f.relative_to(w))),sha256=hashlib.sha256(s.encode()).hexdigest(),audit_parent=p,parent_sha256=hashlib.sha256(source(parent).encode()).hexdigest());add(q);pool[label]=q;return q
common=[]
for q in r['path_rows'][:14]:
 q=copy.deepcopy(q);add(pool[q['label']])
 if q['label']=='prod':q['description']='hipBLASLt default (`hipb_mm`)'
 if q['label']=='n2048b-final1_ds':q['description']='whole-line-output-store: stage the tile in LDS and write four whole 256-byte token rows per store'
 common.append(q)
compact=pool['widerow-JN-fwd_w1fc_fixed']
vb=put(compact,'compact_byte',byte(source(compact)))
byte_rows=common+[row(vb,'byte-scale-reads: replace generator aligned SA dwords and lane shifts with FlyDSL-style single-byte reads; SB alignment and PLR stay intact')]
for name,label,description in [('nt2048-r1-2048_5120_1152_nt_fixed','output_hint_byte','output-store-hint: mark the existing whole-line stores non-temporal'),('final_load_spread_fixed','load_spread_byte','load-spread: move each existing global-read cohort one MFMA later')]:
 v=put(pool[name],label,byte(source(pool[name])),vb);byte_rows.append(row(v,description));vb=v
aligned_rows=common+[copy.deepcopy(q) for q in r['path_rows'][14:16]]
for q in aligned_rows[14:]:add(pool[q['label']])
for by,base in [(False,aligned_rows),(True,byte_rows)]:
 suffix='_byte' if by else '_aligned'
 lean=pool['lean_reload'+suffix];entry=pool['direct_entry'+suffix];trim=pool['direct_entry_trim'+suffix]
 rows=base+[row(lean,'lean-epilogue: replace the generated terminal MFMA/store interleave with completed terminal MFMAs and the clipped hand store; direct BF16 packing is intrinsic to this store'),row(entry,'direct-epilogue-entry: fall through from the final MFMA into the hand store using live prologue D/stride/token state; omit generic argument restoration and dispatch'),row(trim,'epilogue-trim: move hand-store address setup under the terminal MFMA-to-ACC-read dependency and remove the covered fixed padding')]
 rr['path_options'][trim['label']]=rows
 q=put(trim,'direct_entry_trim_priority'+suffix,priority(source(trim)))
 rr['path_options'][q['label']]=rows+[row(q,'local-read-priority: issue existing LDS scale/operand reads before future-tile global refills within the same MFMA cohort; publication and reuse waits stay intact')]
for by,base in [(False,aligned_rows),(True,byte_rows)]:
 if by:
  v=put(pool['fused_overlap_pack'],'fused_trim_byte',byte(source(pool['fused_overlap_pack'])),pool['load_spread_byte']);tail=pool['fused_tail_byte']
 else:v=pool['fused_overlap_pack'];tail=pool['fused_tail']
 rr['path_options'][tail['label']]=base+[row(v,'epilogue-trim: overlap raw argument/store-address setup with final-tile math and remove redundant add-zero operations before BF16 conversion; generated stores remain'),row(tail,'specialized-epilogue: specialize fused-store eligibility for the validated launch to include its masked tail; the generated D SRD clips the nine 32-token tail tiles')]
for n in ['fused_tail','fused_tail_byte','previous_final_fixed','previous_address_trim','lean_tail_overlap_aligned','lean_tail_overlap_byte','lean_full_overlap_aligned','lean_full_overlap_byte']:add(pool[n])
rr['final_candidates']=list(rr['path_options']);rr['final']='direct_entry_trim_byte';rr['path_rows']=rr['path_options'][rr['final']]
rr['fused_tail']=False;rr['final_removal_controls']={}
(w/'specs/review-chain.json').write_text(json.dumps([rr],indent=2)+'\n')
print('REVIEW_CHAIN_BUILT',len(rr['variants']),len(rr['path_options']))
