# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Screen consumer-specific input cache policies on the static weight-ring phase kernel."""
from pathlib import Path
import json,hashlib,difflib,subprocess as sp,re
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/grouping-manifest.json').read_text())[0];r['id']='s4trace-transport-hints';r['variants']=[v for v in r['variants'] if v['label'] in ['prod','static_a_ring_phase','four_final']];parent=w/'kernels/static-a-ring-phase-fixed.s'
for name,kind,hint in [('token-nt','token','nt'),('token-sc1','token','sc1'),('scales-nt','scale','nt'),('weight-sc1','weight','sc1')]:
 ls=[];count=0
 for l in parent.read_text().splitlines(True):
  hit=l.startswith('buffer_load') and ((kind=='token' and 'sgprSrdB:' in l) or (kind=='weight' and 'sgprSrdA:' in l) or (kind=='scale' and ('sgprSrdMXSA:' in l or 'sgprSrdMXSB:' in l)))
  if hit:
   a,sep,b=l.partition('//');a=a.replace(' lds',' '+hint+' lds') if ' lds' in a else a.rstrip()+' '+hint+' ';l=a.rstrip()+(' '+sep+b if sep else '\n');count+=1
  ls.append(l)
 assert count,(name,count)
 src=w/'kernels'/(name+'.s');dst=w/'kernels'/(name+'-fixed.s');src.write_text(''.join(ls));src.with_suffix('.diff').write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),ls,fromfile=str(parent.relative_to(w)),tofile=str(src.relative_to(w)))))
 (w/'specs'/(name+'-lineage.json')).write_text(json.dumps(dict(parent=str(parent.relative_to(w)),parent_sha256=hashlib.sha256(parent.read_bytes()).hexdigest(),output=str(src.relative_to(w)),output_sha256=hashlib.sha256(src.read_bytes()).hexdigest(),description=f'{hint} cache hint on {kind} loads only',changed_instructions=count),indent=2)+'\n')
 sp.run(['python','patches/hazscan.py','fix',str(src),str(dst)],check=True);sp.run(['python','patches/hazscan.py','scan',str(dst),'--json','specs/'+name+'-hazards.json'],check=True);sp.run(['clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-mcode-object-version=4','-c',str(dst),'-o','results/build/'+name+'.o'],check=True)
 dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(src.relative_to(w)),tofile=str(dst.relative_to(w)))))
 r['variants'].insert(-1,dict(label=name.replace('-','_'),spec=f'{name.replace("-","_")}=plain:/workspace/{dst.relative_to(w)}:3200:8196:block=512,info0=0,nosk=1',sha256=hashlib.sha256(dst.read_bytes()).hexdigest()))
r['path_rows']=[dict(label=v['label'],description='hipBLASLt default (`hipb_mm`)' if v['label']=='prod' else v['label'].replace('_',' '),produced_by='generated (TensileLite)' if v['label']=='prod' else 'hand-patched assembly') for v in r['variants']];(w/'specs/transport-hints-manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('TRANSPORT_HINTS_PREPARED')
