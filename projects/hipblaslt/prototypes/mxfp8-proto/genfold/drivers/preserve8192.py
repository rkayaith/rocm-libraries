# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import copy,json
from generate import W,build,sha
n=32;c=json.loads((W/'specs/genpilot6-config.json').read_text());chain=json.loads((W/'specs/genpilot6-chain.json').read_text());expected={(q['label'],q['plsin']):q['source_sha256'] for q in json.loads((W/'specs/genpilot6-generation.json').read_text())};out=[]
for mode in (1,0):
 flags=[];updates={'Mxfp8GenDescriptorM':8192,'Mxfp8GenDescriptorN':32,'ProblemType':dict(c['ProblemType'],ActivationType='none')}
 for q in chain:
  if q.get('flag'):flags.append(q['flag'])
  flags.extend(f for f in q.get('extra_flags',[]) if f!='Mxfp8GenPreloadEntry');updates.update(copy.deepcopy(q['updates']))
  asm,k=build(flags,mode,updates,c,n);h=sha(asm.encode());assert h==expected[q['label'],mode],(q['label'],mode,h,expected[q['label'],mode]);out.append(dict(M=8192,N=32,K=1280,label=q['label'],plsin=mode,sha256=h,match=True));print('PRESERVED8192',q['label'],mode,flush=True)
(W/'results/preserve8192.json').write_text(json.dumps(out,indent=2)+'\n')
print('PRESERVE8192_DONE',len(out))
