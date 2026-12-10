# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import json,hashlib,copy
from pathlib import Path
from generate import build
W=Path('/workspace');chain=json.loads((W/'specs/genpilot5-chain.json').read_text());expected={(q['label'],q['plsin']):q['source_sha256'] for q in json.loads((W/'specs/genpilot5-generation.json').read_text())};out=[]
for mode in (1,0):
 flags=[];updates={'Mxfp8GenDescriptorM':4096,'ProblemType':dict(json.loads((W/'specs/config.json').read_text())['ProblemType'],ActivationType='none')}
 for q in chain:
  if q.get('flag'):flags.append(q['flag'])
  updates.update(q['updates']);asm,k=build(flags,mode,updates);sha=hashlib.sha256(asm.encode()).hexdigest();assert sha==expected[q['label'],mode],(q['label'],mode,sha,expected[q['label'],mode]);out.append(dict(label=q['label'],plsin=mode,sha256=sha,match=True));print('PRESERVED',q['label'],mode,flush=True)
(W/'results/preserve4096.json').write_text(json.dumps(out,indent=2)+'\n');print('PRESERVE_DONE',len(out),flush=True)
