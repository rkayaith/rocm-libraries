# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,subprocess as sp,hashlib,difflib
w=Path(__file__).resolve().parents[1];sp.run(['python','drivers/compose_final.py','scalar_a_ring','output_sc1'],check=True);sp.run(['python','drivers/static_ring_phase.py'],check=True);p=w/'specs/final-manifest.json';r=json.loads(p.read_text())[0]
for name in ['ring-period6-control','static-a-ring-phase']:
 src=w/'kernels'/(name+'.s');dst=w/'kernels'/(name+'-fixed.s');sp.run(['python','patches/hazscan.py','fix',str(src),str(dst)],check=True);sp.run(['python','patches/hazscan.py','scan',str(dst),'--json','specs/'+name+'-hazards.json'],check=True);sp.run(['clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-mcode-object-version=4','-c',str(dst),'-o','results/build/'+name+'.o'],check=True)
 dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(src.relative_to(w)),tofile=str(dst.relative_to(w)))))
 r['variants'].insert(-1,dict(label=name.replace('-','_'),spec=f'{name.replace("-","_")}=plain:/workspace/{dst.relative_to(w)}:3200:8196:block=512,info0=0,nosk=1',sha256=hashlib.sha256(dst.read_bytes()).hexdigest()))
r['path_rows'].append(dict(label='static_a_ring_phase',description='static weight LDS ring phases',produced_by='hand-patched assembly'));r['final']='static_a_ring_phase';p.write_text(json.dumps([r],indent=2)+'\n');print('STATIC_FINAL_PREPARED')
