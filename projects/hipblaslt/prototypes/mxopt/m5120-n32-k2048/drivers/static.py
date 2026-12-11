# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,json,hashlib
W=Path(__file__).resolve().parents[1];sys.path.insert(0,str(W/'drivers'));import hazscan
rows=json.loads((W/'specs/full.json').read_text())[0];out=[]
for v in rows['variants']:
 if v['label']=='prod':continue
 p=W/Path(v['spec'].split(':')[1]).relative_to('/workspace');assert hashlib.sha256(p.read_bytes()).hexdigest()==v['sha256'];a=hazscan.scan(p);a.update(label=v['label'],kernel_sha256=v['sha256']);out.append(a);print(v['label'],a['counts'],flush=True);(W/'results/static.json').write_text(json.dumps(out,indent=2)+'\n')
print('STATIC_DONE',flush=True)
