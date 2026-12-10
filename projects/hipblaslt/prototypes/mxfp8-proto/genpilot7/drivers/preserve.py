# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import json,hashlib,copy
from pathlib import Path
from generate import build
W=Path('/workspace');out=[]
for pilot,m in ((5,4096),(6,8192)):
 chain=json.loads((W/f'specs/genpilot{pilot}-chain.json').read_text());expected={(q['label'],q['plsin']):q['source_sha256'] for q in json.loads((W/f'specs/genpilot{pilot}-generation.json').read_text())};c=json.loads((W/f'specs/genpilot{pilot}-config.json').read_text())
 for mode in (1,0):
  flags=[];updates={'Mxfp8GenDescriptorM':m,'Mxfp8GenDescriptorN':32,'ProblemType':dict(c['ProblemType'],ActivationType='none')}
  for q in chain:
   if q.get('flag'):flags.append(q['flag'])
   flags.extend(q.get('extra_flags',[]));updates.update(q['updates']);asm,k=build(flags,mode,updates,copy.deepcopy(c));sha=hashlib.sha256(asm.encode()).hexdigest();assert sha==expected[q['label'],mode],(pilot,q['label'],mode,sha,expected[q['label'],mode]);out.append(dict(pilot=pilot,label=q['label'],plsin=mode,sha256=sha,match=True));print('PRESERVED',pilot,q['label'],mode,flush=True)
(W/'results/preserve.json').write_text(json.dumps(out,indent=2)+'\n');print('PRESERVE_DONE',len(out),flush=True)
