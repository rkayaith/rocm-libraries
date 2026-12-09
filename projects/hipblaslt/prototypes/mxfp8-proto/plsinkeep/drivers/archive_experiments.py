# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Archive exact tested experiment preimages before subsequent regeneration."""
from pathlib import Path
import json,hashlib,shutil
W=Path(__file__).resolve().parents[1]
cache={hashlib.sha256(p.read_bytes()).hexdigest():p for p in (W/'results/static-cache').glob('*.s')}
for n in [2,3,4]:
 rows=json.loads((W/f'specs/experiment-v{n}.json').read_text());audit=[]
 for r in rows:
  for v in r['variants']:
   if v['label']=='prod':continue
   p=W/v['spec'].split(':')[1].removeprefix('/workspace/');h=hashlib.sha256(p.read_bytes()).hexdigest();src=p if h==v['sha256'] else cache.get(v['sha256']);assert src,(n,v['label'],'missing tested preimage')
   q=W/'kernels/experiment-archive'/f'v{n}'/(v['label']+'.s');q.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(src,q)
   audit.append(dict(label=v['label'],original_spec=v['spec'],source_sha256=v['sha256'],archive_source=str(q.relative_to(W))))
 (W/f'specs/experiment-v{n}-source-audit.json').write_text(json.dumps(audit,indent=2)+'\n')
 print('ARCHIVED',n,len(audit))
