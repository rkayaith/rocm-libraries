# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Compare stronger priority levels on the validated static-ring schedule."""
from pathlib import Path
import json,hashlib,difflib,subprocess as sp
w=Path(__file__).resolve().parents[1];p=w/'kernels/static-a-ring-phase-fixed.s';t=p.read_text();assert t.count('s_setprio 1')==24,t.count('s_setprio 1');r=json.loads((w/'specs/grouping-manifest.json').read_text())[0];r['id']='s4trace-priority-levels';r['variants']=[v for v in r['variants'] if v['label'] in ['prod','static_a_ring_phase','four_final']]
for level in [2,3]:
 name='priority-level'+str(level);s=t.replace('s_setprio 1','s_setprio '+str(level));src=w/'kernels'/(name+'.s');dst=w/'kernels'/(name+'-fixed.s');src.write_text(s);src.with_suffix('.diff').write_text(''.join(difflib.unified_diff(t.splitlines(True),s.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(src.relative_to(w)))))
 (w/'specs'/(name+'-lineage.json')).write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(src.relative_to(w)),output_sha256=hashlib.sha256(src.read_bytes()).hexdigest(),description=__doc__,level=level),indent=2)+'\n')
 sp.run(['python','patches/hazscan.py','fix',str(src),str(dst)],check=True);sp.run(['python','patches/hazscan.py','scan',str(dst),'--json','specs/'+name+'-hazards.json'],check=True);sp.run(['clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-mcode-object-version=4','-c',str(dst),'-o','results/build/'+name+'.o'],check=True);dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(src.relative_to(w)),tofile=str(dst.relative_to(w)))))
 r['variants'].insert(-1,dict(label=name.replace('-','_'),spec=f'{name.replace("-","_")}=plain:/workspace/kernels/{dst.name}:3200:8196:block=512,info0=0,nosk=1',sha256=hashlib.sha256(dst.read_bytes()).hexdigest()))
r['path_rows']=[dict(label=v['label'],description='hipBLASLt default (`hipb_mm`)' if v['label']=='prod' else v['label'].replace('_',' '),produced_by='generated (TensileLite)' if v['label']=='prod' else 'hand-patched assembly') for v in r['variants']];(w/'specs/priority-levels-manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('PRIORITY_LEVELS_PREPARED')
