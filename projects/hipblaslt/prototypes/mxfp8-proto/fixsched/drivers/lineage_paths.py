# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Record exact adjacent parent hashes/diffs for the emitted selected path."""
from pathlib import Path
import json,hashlib,difflib
W=Path(__file__).resolve().parents[1]
def refresh(manifest='small-manifest.json',ledger='small-lineage.json'):
 rows=json.loads((W/'specs'/manifest).read_text());p=W/'specs'/ledger;xs=json.loads(p.read_text());sha=lambda s:hashlib.sha256(s.encode()).hexdigest()
 for r in rows:
  prev=None
  for q in r['path_rows']:
   if q['label']=='prod':continue
   src=W/q['kernel_path'];s=src.read_text();x=next(x for x in xs if x['shape']==r['shape'] and x['label']==q['label'])
   if prev is not None:
    x.setdefault('emission_parent_sha256',x['parent_sha256']);x['parent_sha256']=sha(prev)
    diff=src.with_suffix('.diff');diff.write_text(''.join(difflib.unified_diff(prev.splitlines(True),s.splitlines(True),fromfile='previous',tofile=src.name)));x['diff']=str(diff.relative_to(W))
   x.update(description=q['description'],requires_register_weights=q.get('requires_register_weights',False),reason=q.get('reason','Generated LDS weights.'));prev=s
 p.write_text(json.dumps(xs,indent=2)+'\n')
if __name__=='__main__':refresh()
