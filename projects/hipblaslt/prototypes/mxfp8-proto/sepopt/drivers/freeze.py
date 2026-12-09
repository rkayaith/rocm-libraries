# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,shutil
W=Path(__file__).resolve().parents[1];B=W.parent
for task in ['chainfix','split5998']:
 P=B/task;D=W/'inputs'/task
 paths={'results.json','specs/current-manifest.json' if task=='chainfix' else 'specs/manifest.json'}
 for q in json.loads((W/'input-audit.json').read_text()):
  if q['source_task']==task:paths.add(q['source_path'])
 for rel in paths:
  d=D/rel;d.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(P/rel,d)
for task,rel in [('plsin','kernels/8192_6144_25600-coalesced_lds_reuse.s'),*[('rb1b',f'kernels/{m}-fixed_schedule_generic-port-hz.s') for m in [1152,1792]]]:
 d=W/'inputs'/task/rel;d.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(B/task/rel,d)
p=W/'drivers/prepare.py';s=p.read_text().replace('B=W.parent','B=W/"inputs"');p.write_text(s)
print('FROZEN_INPUTS')
