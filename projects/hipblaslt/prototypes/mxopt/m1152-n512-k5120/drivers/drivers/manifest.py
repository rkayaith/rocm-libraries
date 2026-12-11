# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Compose one complete generated/unchanged-hand comparison on identical buffers."""
from pathlib import Path
import json,copy,hashlib,shutil
W=Path(__file__).resolve().parents[1]
rows=json.loads((W/'specs/generation.json').read_text());manifest=dict(shape='512_5120_1152',M=1152,N=512,K=5120,slots=49,sustained_required=False,id='complete-chain',variants=[])
manifest['variants'].append(dict(label='prod',spec='prod=plain:prod:0:0'))
singles=[]
for row in rows:
 name=row['name'];vs=[];grid=288 if name=='tuned' else 240 if 'xcd-grouping.n512' in row['config']['MxOpts'] else 198;word=0x40000006 | row['config'].get('WorkGroupMappingXCC',1)<<16
 for mode in (1,0):
  p=W/'evidence'/f'{name}-plsin{mode}.s';label='gen-'+name+('_off' if mode==0 else '')
  v=dict(label=label,spec=f'{label}={row["layout"]}:/workspace/evidence/{p.name}:{grid}:{word:#x}:info0=1,block={128 if name=='tuned' else 256}',sha256=hashlib.sha256(p.read_bytes()).hexdigest());vs.append(v)
 manifest['variants'].extend(vs);s=copy.deepcopy(manifest);s['id']='row-'+name;s['variants']=vs;singles.append(s)
hand=json.loads((W/'specs/hand-manifest.json').read_text())
labels={q['label'] for q in hand['path_rows']}
for v in hand['variants']:
 if v['label'] not in labels or v['label']=='prod':continue
 q=copy.deepcopy(v);source=q['spec'].split(':')[1];src=W.parent/'finalchk2'/source.removeprefix('/workspace/');dst=W/'hand'/src.name;dst.parent.mkdir(exist_ok=True);shutil.copyfile(src,dst) if src.exists() else None
 q['label']='hand-'+q['label'];q['spec']=q['label']+'='+q['spec'].split('=',1)[1].replace(source,'/workspace/hand/'+dst.name)
 assert hashlib.sha256(dst.read_bytes()).hexdigest()==q['sha256'];manifest['variants'].append(q)
(W/'specs/complete-chain.json').write_text(json.dumps([manifest],indent=2)+'\n');(W/'specs/row-validation.json').write_text(json.dumps(singles,indent=2)+'\n')
print('COMPLETE_MANIFEST',len(manifest['variants']),len(singles))
