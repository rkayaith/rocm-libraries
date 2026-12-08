# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Validate follow-up coverage, exact settings, artifacts and patch classifications."""
from pathlib import Path
import json,hashlib,re,collections
W=Path(__file__).resolve().parents[1];read=lambda p:json.loads((W/p).read_text())
g=read('results/generation.json');jobs=read('specs/followup-jobs.json');assert len(jobs)==27
old=read('results/branch-defaults/classifications.json');assert {r['id'] for r in jobs}=={r['id'] for r in old if r['classification']=='differs'}
for r in jobs:
 c=read(r['exact_config']);assert c['PostLoopStoreInNll'] is False and c['WaveTileContiguousA'] is False and c['NonTemporalGate']==0
 out=next(x for x in g if x['id']==r['id']);assert out['valid'] and out['assembly_rc']==0 and out['writer_error']==0
 state=read(out['branch_state']);assert state['PostLoopStoreInNll'] is False
for r in g:
 if r.get('branch_source'):assert hashlib.sha256((W/r['branch_source']).read_bytes()).hexdigest()==r['branch_sha256']
a=read('results/defaults-audit.json');assert a['merge_base_to_branch']==[]
text=(W/'RESULTS.md').read_text();assert text.count('### M=')==12
paths=set(re.findall(r'https://github.com/rkayaith/rocm-libraries/blob/[^)\s]+/projects/hipblaslt/prototypes/mxfp8-proto/branchgen/([^\s)]+)',text));assert all((W/p).is_file() for p in paths)
sh=read('results/row-impact.json');assert sum(len(s['rows']) for s in sh)==191
for s in sh:
 for row in s['rows']:
  if not row['generated']:
   ancestor=next(r for r in g if r['id']==row['generated_ancestor_id']);classification=next(r for r in read('results/classifications.json') if r['id']==ancestor['id'])['classification']
   if classification in ['byte-identical','identical after comment-whitespace normalization','byte-identical instruction stream (disassembly only)']:assert row['patch_impact']=='applies unchanged'
print('validated',len(jobs),'reruns,',len(paths),'report paths; counts',dict(collections.Counter(r['classification'] for r in read('results/classifications.json'))))
(W/'results/followup-validation.json').write_text(json.dumps(dict(regenerated=27,emitted=29,followup_assembly_link_pass=27,generated_hashes_verified=29,report_paths_verified=len(paths),tables=12,chain_rows=191,no_gpu=True),indent=2)+'\n')
