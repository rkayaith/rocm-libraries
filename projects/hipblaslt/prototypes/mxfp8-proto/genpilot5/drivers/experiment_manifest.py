# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Pair candidate source emissions with immutable inherited and READY2 kernels."""
from pathlib import Path
import sys,json,hashlib
W=Path(__file__).resolve().parents[1]
tag,directory,*labels=sys.argv[1:]
r=json.loads((W/'specs/manifest.json').read_text())[0];r['id']=tag;vs=[]
for v in r['variants']:
 if v['label']=='prod' or v['label'].removesuffix('_off') in labels or v['label'].removeprefix('asm_') in labels:
  vs.append(v)
  if v['label'].removesuffix('_off') in labels:
   p=W/directory/Path(v['spec'].split(':')[1]).name
   n=tag+'_'+v['label'];vs.append(dict(v,label=n,spec=v['spec'].replace(v['label']+'=',n+'=',1).replace('/workspace/kernels/','/workspace/'+directory+'/'),sha256=hashlib.sha256(p.read_bytes()).hexdigest()))
r['variants']=vs;(W/'specs'/f'{tag}.json').write_text(json.dumps([r],indent=2)+'\n')
print('EXPERIMENT_PREPARED',tag,len(vs))
