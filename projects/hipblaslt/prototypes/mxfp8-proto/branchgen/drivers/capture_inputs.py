# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,struct,shutil
W=Path('/dev/shm/rkayaith-branchgen-20261208/workspace');P=Path('/dev/shm/rkayaith-mi355prep-20261207/prototypes');jobs=json.loads((W/'specs/jobs.json').read_text())
for r in jobs:
 if not r['capture_backed']:continue
 rel=r['source_spec'].split('cap=')[1].split(',')[0].removeprefix('/prototypes/');c=P/rel;y=json.loads((c/'roles.json').read_text())['Y'];chosen=None
 for d in sorted((c/'caps').iterdir(),key=lambda p:int(p.name)):
  ka=(d/'kernarg.bin').read_bytes()
  if any(y['ptr']<=a<y['ptr']+y['nbytes'] for a in struct.unpack_from(f'<{len(ka)//8}Q',ka)):chosen=d
 assert chosen
 meta=json.loads((chosen/'meta.json').read_text());co=c/'co'/Path(meta['code_object']).name;dst=W/f'inputs/{r["id"]}.co';shutil.copy(co,dst);r['capture_co']=str(dst.relative_to(W));r['capture_meta']=meta
(W/'specs/jobs.json').write_text(json.dumps(jobs,indent=2)+'\n')
