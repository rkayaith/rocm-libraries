# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,subprocess
W=Path(__file__).resolve().parents[1];rs=json.loads((W/'specs/manifest.json').read_text())
for r in rs:
 r['id']='portprobe-'+r['shape'];r['variants']=r['variants'][:4] if r['M']!=25600 else r['variants'][:3]
 for v in r['variants']:
  pp=Path(v['spec'].split(':')[1]);p=W/str(pp).removeprefix('/workspace/');q=p.with_name(p.stem+'-hz.s')
  if q.exists():v['spec']=v['spec'].replace(str(pp),'/workspace/'+str(q.relative_to(W)));v['sha256']=hashlib.sha256(q.read_bytes()).hexdigest()
(W/'specs/partial-probe.json').write_text(json.dumps(rs,indent=2))
subprocess.run(['python3','drivers/probe_defaults.py','specs/partial-probe.json'],cwd=W,check=True)
