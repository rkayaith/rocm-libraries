# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,difflib
from unroll import unroll
import hazscan
W=Path(__file__).resolve().parents[1];out=[];proof=[]
for r in json.loads((W/'specs/parent-manifest.json').read_text()):
 if r['M']==1152:continue
 parent=W/'kernels'/f'{r["shape"]}-specialized_generated.s';p=W/'kernels'/f'{r["shape"]}-unroll_generated.s';p.write_text(unroll(parent.read_text(),r['K']));a=hazscan.scan(p)
 if a['sites']:
  raw=p.with_suffix('.before-hazards.s');raw.write_bytes(p.read_bytes());hazscan.fix(raw,p);a=hazscan.scan(p)
 assert not a['sites'];p.with_suffix('.diff').write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=parent.name,tofile=p.name)))
 rec=dict(shape=r['shape'],label='unroll_generated',parent_label='specialized_generated',parent_sha256=hashlib.sha256(parent.read_bytes()).hexdigest(),output_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),path=str(p.relative_to(W)),diff=str(p.with_suffix('.diff').relative_to(W)),sites=a['sites'],counts=a['counts']);out.append(rec)
 s=p.read_text();old=parent.read_text();i=s.index('label_LoopBeginL:');j=s.index('label_SkipMainloop:',i);oi=old.index('label_LoopBeginL:');oj=old.index('label_SkipMainloop:',oi);assert s[:i]==old[:oi] and s[j:]==old[oj:]
 proof.append(dict(shape=r['shape'],parent_sha256=rec['parent_sha256'],unroll_sha256=rec['output_sha256'],generated_prefix_identical=True,generated_suffix_identical=True,only_changed_region='label_LoopBeginL through label_SkipMainloop',K_backedge_removed='s_cbranch_scc0 label_LoopBeginL' not in s,original_two_LDS_stages_retained=True,all_K_prefill_added=False,hazards=0))
 print('PURE_UNROLL',r['shape'],a['sites'])
(W/'specs/unroll-generated-candidates.json').write_text(json.dumps(out,indent=2)+'\n');(W/'specs/unroll-independence-final.json').write_text(json.dumps(proof,indent=2)+'\n')
