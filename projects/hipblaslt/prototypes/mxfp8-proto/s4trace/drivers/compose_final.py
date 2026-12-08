# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Compose measured winners one technique per row without overwriting screened sources."""
from pathlib import Path
import json,sys,subprocess as sp,os,hashlib,difflib
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/ring-manifest.json').read_text())[0];r['variants']=[v for v in r['variants'] if v['label'] in ['prod','a_load_lookahead','four_final']];parent=w/'kernels/a-load-lookahead-fixed.s'
for step in sys.argv[1:]:
 name=step.replace('_','-')+'-chained';env=dict(os.environ)
 if step=='partition_a_reads':env.update(PARTITION_PARENT=parent.name,PARTITION_NAME=name);sp.run(['python','drivers/partition_reads.py'],env=env,check=True)
 elif step=='scalar_a_ring':env.update(SCALAR_PARENT=parent.name,SCALAR_NAME=name);sp.run(['python','drivers/scalar_ring.py'],env=env,check=True)
 elif step=='output_sc1':
  src=w/'kernels'/(name+'.s');ls=[]
  for l in parent.read_text().splitlines(True):
   if l.startswith('buffer_store') and 'sgprSrdD:' in l:
    a,sep,b=l.partition('//');l=a.rstrip()+' sc1 '+sep+b
   ls.append(l)
  src.write_text(''.join(ls));src.with_suffix('.diff').write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),ls,fromfile=str(parent.relative_to(w)),tofile=str(src.relative_to(w)))))
  (w/'specs'/(name+'-lineage.json')).write_text(json.dumps(dict(parent=str(parent.relative_to(w)),parent_sha256=hashlib.sha256(parent.read_bytes()).hexdigest(),output=str(src.relative_to(w)),output_sha256=hashlib.sha256(src.read_bytes()).hexdigest(),description='gfx950 sc1 output-store cache scope'),indent=2)+'\n')
 else:raise ValueError(step)
 src=w/'kernels'/(name+'.s');dst=w/'kernels'/(name+'-fixed.s');sp.run(['python','patches/hazscan.py','fix',str(src),str(dst)],check=True);sp.run(['python','patches/hazscan.py','scan',str(dst),'--json','specs/'+name+'-hazards.json'],check=True)
 dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(src.relative_to(w)),tofile=str(dst.relative_to(w)))))
 r['variants'].insert(-1,dict(label=step,spec=f'{step}=plain:/workspace/{dst.relative_to(w)}:3200:8196:block=512,info0=0,nosk=1',sha256=hashlib.sha256(dst.read_bytes()).hexdigest()));parent=dst
(w/'specs/combined-manifest.json').write_text(json.dumps([r],indent=2)+'\n')
sp.run(['python','drivers/prepare_final.py',*sys.argv[1:]],check=True)
