# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,json,hashlib,collections
W=Path('/workspace');sys.path.insert(0,str(W/'patches'));import hazscan
tag=sys.argv[1] if len(sys.argv)>1 else 'chain11';rows=json.loads((W/f'specs/{tag}-full.json').read_text())[0];audits=[]
for v in rows['variants']:
 if v['label']=='prod':continue
 p=Path(v['spec'].split(':')[1]);assert hashlib.sha256(p.read_bytes()).hexdigest()==v['sha256'];a=hazscan.scan(p);a.update(label=v['label'],source_sha256=v['sha256']);audits.append(a);print('STATIC',v['label'],a['counts'],flush=True)
(W/f'results/{tag}-static.json').write_text(json.dumps(audits,indent=2)+'\n')
print('STATIC_DONE',flush=True)
