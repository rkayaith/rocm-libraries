# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess as sp,json,hashlib,difflib
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/grouping-manifest.json').read_text())[0];r['id']='s4trace-grouping2';r['variants']=[v for v in r['variants'] if v['label'] in ['prod','static_a_ring_phase','four_final']];base=next(v for v in r['variants'] if v['label']=='static_a_ring_phase')
for label,word in [('wg_positive16',16),('wg_positive32',32),('wg_negative32',65504),('wg_negative64',65472)]:r['variants'].insert(-1,dict(base,label=label,spec=base['spec'].replace('static_a_ring_phase=',label+'=').replace(':8196:',':'+str(word)+':')))
sp.run(['python','drivers/reuse_wait.py'],check=True)
for name in ['token-reuse-wait4','token-reuse-wait8']:
 src=w/'kernels'/(name+'.s');dst=w/'kernels'/(name+'-fixed.s');sp.run(['python','patches/hazscan.py','fix',str(src),str(dst)],check=True);sp.run(['python','patches/hazscan.py','scan',str(dst),'--json','specs/'+name+'-hazards.json'],check=True);sp.run(['clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-mcode-object-version=4','-c',str(dst),'-o','results/build/'+name+'.o'],check=True)
 dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(src.relative_to(w)),tofile=str(dst.relative_to(w)))))
 r['variants'].insert(-1,dict(label=name.replace('-','_'),spec=f'{name.replace("-","_")}=plain:/workspace/{dst.relative_to(w)}:3200:8196:block=512,info0=0,nosk=1',sha256=hashlib.sha256(dst.read_bytes()).hexdigest()))
r['path_rows']=[dict(label=v['label'],description=v['label'].replace('_',' '),produced_by='hook' if v['label'].startswith('wg_') else 'hand-patched assembly') for v in r['variants']];(w/'specs/grouping2-manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('GROUPING2_PREPARED')
