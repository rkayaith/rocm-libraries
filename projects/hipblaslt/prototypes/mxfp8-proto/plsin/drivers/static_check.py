# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,json,hashlib
W=Path('/workspace');sys.path.insert(0,str(W/'patches'));import hazscan
rows=[]
for r in json.loads((W/'specs/selected-manifest.json').read_text()):
    for v in r['variants']:
        if v['label']=='prod':continue
        p=Path(v['spec'].split(':')[1]);assert hashlib.sha256(p.read_bytes()).hexdigest()==v['sha256']
        a=hazscan.scan(p);assert not a['sites'],(p,a['counts']);rows.append(dict(shape=r['shape'],label=v['label'],source_sha256=v['sha256'],counts=a['counts'],pass_=True))
(W/'results/independent-static-check.json').write_text(json.dumps(rows,indent=2)+'\n');print('INDEPENDENT_STATIC_PASS',len(rows),flush=True)
