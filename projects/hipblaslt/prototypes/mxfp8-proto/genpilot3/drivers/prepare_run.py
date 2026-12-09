# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json, hashlib, copy
W=Path('/workspace');opts=json.loads((W/'specs/optimizations.json').read_text());gen=json.loads((W/'results/generation.json').read_text());row=json.loads((W/'specs/reference-manifest.json').read_text());r=copy.deepcopy(row);r.update(id='genpilot3-32_1280_4096',final=opts[-1]['label'],variants=[dict(label='prod',spec='prod=plain:prod:0:0')],path_rows=[])
for q in gen:
 n=q['label'] if q['plsin']==1 else q['label']+'_off';p=W/q['kernel_path'];layout='pc' if 'Mxfp8GenCompactScales' in q['flags'] else ('p' if 'Mxfp8GenPreshuffleRegisters' in q['flags'] else 'plain');allcu='Mxfp8GenAllCuTile' in q['flags'];spec=n+'='+layout+':'+str(p)+(':'+('256:0x40010001:block=64,info0=0,sk=4096/32/1280/16/32/256/0' if allcu else '128:0x40010001:block=128,info0=0,sk=4096/32/1280/32/32/256/0'));r['variants'].append(dict(label=n,spec=spec,sha256=q['source_sha256']))
 if q['plsin']==1:r['path_rows'].append(dict(label=n,kernel_path=q['kernel_path'],produced_by='branch emission with '+', '.join(q['flags']),flags=q['flags']))
# Include exact corresponding rb4 assembly rows and their immediate parents in the same paired set.
names={'tuned'} | {q['label'] for q in opts}
for ix,v in enumerate(row['variants']):
 if v['label'] in names:
  if ix>1:names.add(row['variants'][ix-1]['label'])
for v in row['variants']:
 n=v['label']
 if n not in names:continue
 p=W/'reference'/f'32_1280_4096-{n}.s';assert hashlib.sha256(p.read_bytes()).hexdigest()==v['sha256']
 vv=copy.deepcopy(v);vv.update(label='asm_'+n,spec=v['spec'].replace(n+'=','asm_'+n+'=',1).replace('/workspace/kernels/','/workspace/reference/'));r['variants'].append(vv)
(W/'specs/manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('PREPARED',len(r['variants']),flush=True)
