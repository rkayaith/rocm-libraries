# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,copy,sys
W=Path('/workspace');tag=sys.argv[1] if len(sys.argv)>1 else 'chain1';chain=json.loads((W/'specs/chain.json').read_text());gen=json.loads((W/f'results/{tag}-generation.json').read_text());refs=json.loads((W/'specs/hand-manifest.json').read_text())
r=dict(id=tag+'-full',shape='128_1280_4096',M=4096,N=128,K=1280,slots=80,tuned_label='tuned',final=chain[-1]['label'],variants=[dict(label='prod',spec='prod=plain:prod:0:0')])
for q in gen:
 n=q['label']+('_off' if q['plsin']==0 else '');p=W/q['kernel_path'];layout='pc' if 'Mxfp8GenPreshuffle' in q['flags'] else ('c' if 'Mxfp8GenCompactScales' in q['flags'] else 'plain')
 mt=q['macro_tile0'];threads=q['threads']
 r['variants'].append(dict(label=n,spec=n+'='+layout+':'+str(p)+f':{4096//mt*2}:0x40010001:block={threads},info0=0,sk=4096/128/1280/{mt}/64/256/0',sha256=q['source_sha256']))
 if 'Mxfp8GenCompactScales' in q['flags']:r['variants'][-1]['spec']+=',arg.strideMXSA0=40'
for q in chain:
 hand=q['hand_label'];v=next(v for v in refs['variants'] if v['label']==hand);p=W/'reference-hand'/('128_1280_4096-'+hand+'.s');assert hashlib.sha256(p.read_bytes()).hexdigest()==v['sha256']
 n='asm_'+q['label'];v=copy.deepcopy(v);v.update(label=n,spec=v['spec'].replace(v['label']+'=',n+'=',1).replace('/workspace/kernels/','/workspace/reference-hand/'));r['variants'].append(v)
(W/f'specs/{tag}-full.json').write_text(json.dumps([r],indent=2)+'\n');print('PREPARED',len(r['variants']),flush=True)
