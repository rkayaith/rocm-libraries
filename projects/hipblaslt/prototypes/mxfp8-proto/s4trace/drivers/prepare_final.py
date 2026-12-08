# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Build the final paired chain from exact already-validated sources."""
from pathlib import Path
import json,sys,hashlib,difflib
w=Path(__file__).resolve().parents[1];src=json.loads((w/'specs/manifest.json').read_text())[0];r=dict(src);r['id']='s4trace-final';vm={}
for manifest in ['manifest.json','ring-manifest.json','pipeline-usable-manifest.json','hints-manifest.json','bfit-manifest.json','combined-manifest.json']:
 if (w/'specs'/manifest).exists():
  for v in json.loads((w/'specs'/manifest).read_text())[0]['variants']:vm[v['label']]=v
labels=['prod','eight_base','eight_lean','eight_alpha','mfma_lds_interleave','coalesced_lds_reuse','cross_tile_lds_prefetch','k_loop_unroll4','mfma_priority','scale_register_prefetch','scale_async_prefetch','a_ring3','a_load_lookahead']
labels+=sys.argv[1:];assert len(set(labels))==len(labels)
r['variants']=[vm[l] for l in labels]+[vm['four_final']];desc={q['label']:q for q in src['path_rows']}
desc.update({k:dict(label=k,description=v,produced_by='hand-patched assembly') for k,v in dict(scale_register_prefetch='direct packed-scale register prefetch',scale_async_prefetch='asynchronous scale completion and exact LDS waits',a_ring3='third weight LDS slot',a_load_lookahead='weight-load lookahead',prefetch_priority='ordinary priority during weight prefetch',output_nt='nontemporal output stores',output_sc1='output-store cache scope',a_mfma_bursts='eight-MFMA compute bursts',weight_nt='nontemporal weight loads',partition_a_reads='partitioned weight LDS reads',scalar_a_ring='scalar weight LDS ring addressing').items()})
r['path_rows']=[desc[l] for l in labels];r['final']=labels[-1];r['sustained_required']=True;lineage=[];previous=None
for v in r['variants']:
 if v['label']=='prod':continue
 p=w/v['spec'].split(':')[1].removeprefix('/workspace/');assert hashlib.sha256(p.read_bytes()).hexdigest()==v['sha256']
 if v['label']!='four_final':
  if previous:
   diff=w/'specs/path-diffs'/(v['label']+'.diff');diff.parent.mkdir(exist_ok=True);diff.write_text(''.join(difflib.unified_diff(previous.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=str(previous.relative_to(w)),tofile=str(p.relative_to(w)))))
   lineage.append(dict(label=v['label'],parent=str(previous.relative_to(w)),parent_sha256=hashlib.sha256(previous.read_bytes()).hexdigest(),source=str(p.relative_to(w)),sha256=v['sha256'],diff=str(diff.relative_to(w))))
  previous=p
(w/'specs/final-manifest.json').write_text(json.dumps([r],indent=2)+'\n');(w/'specs/final-path-lineage.json').write_text(json.dumps(lineage,indent=2)+'\n');print('FINAL_PREPARED',r['final'])
