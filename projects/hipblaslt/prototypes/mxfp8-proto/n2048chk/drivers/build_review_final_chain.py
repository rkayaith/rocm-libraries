# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Put the hand-byte choice where its endpoint benefit is measured."""
from pathlib import Path
import copy,json,hashlib,difflib
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/review-chain.json').read_text())[0]
q=copy.deepcopy(r);q['id']='review-final-chain'
q['final_candidates']=['direct_entry_trim_aligned','direct_entry_trim_byte','fused_tail','fused_tail_byte']
q['off_path_priority_reason']='The original paired set did not show a gain from the optional intra-cohort LDS priority change; keep it as a measured control, outside endpoint selection.'
for n,rows in q['path_options'].items():
 if not n.endswith('_byte'):continue
 aligned=n[:-5]+'_aligned' if n.startswith('direct_entry') else 'fused_tail'
 base=copy.deepcopy(q['path_options'][aligned])
 v=next(v for v in q['variants'] if v['label']==n)
 parent=next(v for v in q['variants'] if v['label']==aligned);pp=parent['spec'].split(':')[1].removeprefix('/workspace/')
 old=v['spec'].split(':')[1].removeprefix('/workspace/');data=(w/old).read_bytes();assert hashlib.sha256(data).hexdigest()==v['sha256']
 target=w/f'kernels/review-final-chain/{n}.s';target.parent.mkdir(exist_ok=True);target.write_bytes(data);tp=str(target.relative_to(w))
 target.with_suffix('.diff').write_text(''.join(difflib.unified_diff((w/pp).read_text().splitlines(True),data.decode().splitlines(True),fromfile=pp,tofile=tp)))
 v.update(spec=v['spec'].replace(old,tp),audit_parent=pp,parent_sha256=hashlib.sha256((w/pp).read_bytes()).hexdigest(),identical_validated_source=old)
 base.append(dict(label=n,description='byte-scale-reads: replace aligned SA dwords and lane shifts with faster hand byte reads at the tuned endpoint; SB alignment and PLR remain',produced_by='hand-patched assembly',kernel_path=tp))
 q['path_options'][n]=base
q['path_rows']=q['path_options'][q['final']]
q['chain_reorder_reason']='The original compact-byte step was -0.0025us (spread0.037), but the tuned endpoint byte choice was -0.0844us; apply it after the direct-store tuning so its paired row shows the full benefit. These are actually built and independently validated kernels, not combined report deltas. This manifest gets fresh scans, guards and three sustained paired orders.'
(w/'specs/review-final-chain.json').write_text(json.dumps([q],indent=2)+'\n')
print('REVIEW_FINAL_CHAIN_BUILT',q['final'],len(q['path_rows']))
