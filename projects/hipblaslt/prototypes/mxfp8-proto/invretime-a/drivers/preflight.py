# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Check every exact frozen source before running any scoped chain."""
from pathlib import Path
import json,hashlib
W=Path('/workspace');checked=[]
for r in json.loads((W/'specs/manifest.json').read_text()):
 for v in r['variants']:
  if not v.get('sha256'):continue
  p=Path(v['spec'].split(':')[1])
  with p.open('rb') as f:h=hashlib.file_digest(f,'sha256').hexdigest()
  assert h==v['sha256'],(r['shape'],v['label'],h,v['sha256'])
  checked.append(dict(shape=r['shape'],label=v['label'],path=str(p),sha256=h))
(W/'results/source-preflight.json').write_text(json.dumps(dict(pass_=True,checked=checked),indent=2)+'\n');print('EXACT_SOURCE_PREFLIGHT_PASS',len(checked),flush=True)
