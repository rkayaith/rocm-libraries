# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,difflib
W=Path(__file__).resolve().parents[1];sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();out=[]
orig={(x['shape'],x['label']):x for x in json.loads((W/'specs/origins.json').read_text())}
for r in json.loads((W/'specs/manifest.json').read_text()):
 prev=None
 for v,q in zip(r['variants'],r['path_rows']):
  p=W/q['kernel_path'];d=p.with_suffix('.diff')
  if prev:d.write_text(''.join(difflib.unified_diff(prev.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=str(prev.relative_to(W)),tofile=str(p.relative_to(W)))))
  out.append(dict(shape=r['shape'],label=v['label'],output=q['kernel_path'],output_sha256=sha(p),parent=str(prev.relative_to(W)) if prev else None,parent_sha256=sha(prev) if prev else None,diff=str(d.relative_to(W)) if prev else None,origin=orig.get((r['shape'],v['label'])),generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',settings='PostLoopStoreInNll=1 inherited branch ancestor; hand assembly differences fully recorded'))
  prev=p
(W/'specs/lineage.json').write_text(json.dumps(out,indent=2)+'\n')
print('LINEAGE_DONE',len(out))
