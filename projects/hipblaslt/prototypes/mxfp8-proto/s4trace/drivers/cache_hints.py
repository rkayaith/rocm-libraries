# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Test gfx950 cache policy independently on the validated A lookahead pipeline."""
from pathlib import Path
import re,json,hashlib,difflib
w=Path(__file__).resolve().parents[1];p=w/'kernels/a-load-lookahead-fixed.s'
for name,kind,hint in [('output-nt','store','nt'),('output-sc1','store','sc1'),('weight-nt','weight','nt')]:
 ls=[];count=0
 for l in p.read_text().splitlines(True):
  if (kind=='store' and l.startswith('buffer_store') and 'sgprSrdD:' in l) or (kind=='weight' and l.startswith('buffer_load') and 'sgprSrdA:' in l):
   a,sep,b=l.partition('//');l=(a.replace(' lds',' '+hint+' lds').rstrip() if ' lds' in a else a.rstrip()+' '+hint)+' '+sep+b;count+=1
  ls.append(l)
 o=w/'kernels'/(name+'.s');o.write_text(''.join(ls));o.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),ls,fromfile=str(p.relative_to(w)),tofile=str(o.relative_to(w)))))
 (w/'specs'/(name+'-lineage.json')).write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(o.relative_to(w)),output_sha256=hashlib.sha256(o.read_bytes()).hexdigest(),description=f'{hint} cache hint on {kind} instructions only',changed_instructions=count),indent=2)+'\n')
 print(name,count)
