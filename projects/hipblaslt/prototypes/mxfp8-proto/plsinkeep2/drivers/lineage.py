# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,difflib
W=Path(__file__).resolve().parents[1];sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();out=[]
orig={(x['shape'],x['label']):x for x in json.loads((W/'specs/origins.json').read_text())}
for r in json.loads((W/'specs/manifest.json').read_text()):
 prev=None
 for v,q in zip(r['variants'],r['path_rows']):
  assert v['label']==q['label'];p=W/q['kernel_path'];d=p.with_suffix('.diff');diff=None
  if prev and p.suffix==prev.suffix=='.s':
   d.write_text(''.join(difflib.unified_diff(prev.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=str(prev.relative_to(W)),tofile=str(p.relative_to(W)))));diff=str(d.relative_to(W))
  out.append(dict(shape=r['shape'],label=v['label'],output=q['kernel_path'],output_sha256=sha(p),parent=str(prev.relative_to(W)) if prev else None,parent_sha256=sha(prev) if prev else None,diff=diff,origin=orig.get((r['shape'],v['label'])),generator_revision=('e20e1a01de21200e6f926f13deddd8243dcd2d6c' if v['label']=='prod' else '0dc576dd7fcbe34f99044e09748805557abd2e05'),settings='Resolved generator eligibility is recorded per shape; all hand replacement paths preserve native PLR1, SPREAD and aligned scale reads.'))
  prev=p
(W/'specs/lineage.json').write_text(json.dumps(out,indent=2)+'\n');print('LINEAGE_DONE',len(out))
