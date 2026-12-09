# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,copy
W=Path('/workspace');chain=json.loads((W/'specs/chain.json').read_text());gen=json.loads((W/'results/generation.json').read_text());refs=json.loads((W/'specs/plsinkeep-ready2-manifest.json').read_text())[0]
r=dict(id='genpilot4-32_1280_4096',shape='32_1280_4096',M=4096,N=32,K=1280,slots=80,tuned_label='tuned',final=chain[-1]['label'],variants=[dict(label='prod',spec='prod=plain:prod:0:0')])
for q in gen:
 n=q['label']+('_off' if q['plsin']==0 else '');p=W/q['kernel_path'];layout='pc' if 'Mxfp8GenPreshuffle' in q['flags'] else ('c' if 'Mxfp8GenCompactScales' in q['flags'] else 'plain')
 mt=q['macro_tile0'];threads=q['threads']
 r['variants'].append(dict(label=n,spec=n+'='+layout+':'+str(p)+f':{4096//mt}:0x40010001:block={threads},info0=0,sk=4096/32/1280/{mt}/32/256/0',sha256=q['source_sha256']))
 if 'Mxfp8GenCompactScales' in q['flags']:r['variants'][-1]['spec']+=',arg.strideMXSA0=40'
for q in chain:
 hand=q.get('hand_label',q['label']);v=next(v for v in refs['variants'] if v['label']==hand);p=W/'reference-ready2'/('32_1280_4096-'+hand+'.s');assert hashlib.sha256(p.read_bytes()).hexdigest()==v['sha256']
 n='asm_'+q['label'];v=copy.deepcopy(v);v.update(label=n,spec=v['spec'].replace(v['label']+'=',n+'=',1).replace('/workspace/kernels/','/workspace/reference-ready2/'));r['variants'].append(v)
(W/'specs/manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('PREPARED',len(r['variants']),flush=True)
