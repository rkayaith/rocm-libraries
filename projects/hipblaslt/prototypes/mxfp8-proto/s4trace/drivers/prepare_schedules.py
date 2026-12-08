# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import hashlib,json,subprocess as sp,difflib
w=Path('/workspace');rows=json.loads((w/'specs/manifest.json').read_text());r=rows[0];variants=[]
for label in ['mfma-priority','mfma-bursts']:
 src=w/'kernels'/(label+'.s');dst=w/'kernels'/(label+'-fixed.s');sp.run(['python','patches/hazscan.py','fix',str(src),str(dst)],check=True);sp.run(['python','patches/hazscan.py','scan',str(dst),'--json','specs/'+label+'-hazards.json'],check=True)
 dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(src.relative_to(w)),tofile=str(dst.relative_to(w)))))
 sha=hashlib.sha256(dst.read_bytes()).hexdigest();v=dict(label=label.replace('-','_'),spec=f'{label.replace("-","_")}=plain:{dst}:3200:8196:block=512,info0=0,nosk=1',sha256=sha);variants.append(v)
pos=next(i for i,v_ in enumerate(r['variants']) if v_['label']=='four_final');r['variants'][pos:pos]=variants;r['path_rows'] += [dict(label=v['label'],description=v['label'].replace('_','-'),produced_by='hand-patched assembly') for v in variants];r['final']=variants[-1]['label'];(w/'specs/manifest.json').write_text(json.dumps(rows,indent=2)+'\n');print('SCHEDULES_PREPARED',flush=True)
