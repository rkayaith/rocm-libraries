# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Compare unmodified generated hazard instruction pairings with shipped kernels."""
from pathlib import Path
import sys,json,os,re,hashlib
W=Path('/workspace');sys.path.insert(0,str(W/'patches'));sys.path.insert(0,str(W/'asmlab/python'));import hazscan;from bare_capture import loadcap
p=Path(sys.argv[1]);rows=json.loads(p.read_text());out=[]
def pairs(a):
 out=set()
 for x in a['hits']:
  for rule,prod in x.get('producer',{}).items():
   out.add((rule,prod[1].split()[0],x['text'].split()[0]))
 return out
for row in rows:
 cap=loadcap('results/cap/hipbmm-'+row['shape']);os.environ['HZ_SYM']=cap.meta['name'];shipped=hazscan.scan(cap.elf);os.environ.pop('HZ_SYM',None);reference=pairs(shipped)
 for v in row['variants']:
  if v['label']=='prod':continue
  source=Path(v['spec'].split(':')[1]);a=hazscan.scan(source);new=sorted(pairs(a)-reference);out.append(dict(shape=row['shape'],label=v['label'],source=str(source),source_sha256=hashlib.sha256(source.read_bytes()).hexdigest(),shipped_kernel=cap.meta['name'],shipped_elf_sha256=hashlib.sha256(Path(cap.elf).read_bytes()).hexdigest(),shipped_scan=shipped,scan=a,novel_instruction_pairings=new,pass_=not new and a['pk_f32_invalid_opsel']==0))
(W/'results'/f"{row['M']}_{row['N']}_{row['K']}-hazard-comparison.json").write_text(json.dumps(out,indent=2)+'\n');print('HAZARDS',len(out),sum(bool(x['novel_instruction_pairings']) for x in out),flush=True)
