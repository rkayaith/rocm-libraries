# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Check preloop VALU scratch writes against still-live prefetched weight VGPRs.

VM completion does not end input liveness. W(1) remains live until tile1 math.
This supplements the software-managed instruction-latency hazard scan.
"""
from pathlib import Path
import re,json,hashlib
w=Path(__file__).resolve().parents[1]
def regs(x):
 m=re.fullmatch(r'v\[(\d+):(\d+)\]',x)
 if m:return list(range(int(m[1]),int(m[2])+1))
 m=re.fullmatch(r'v(\d+)',x)
 return [int(m[1])] if m else []
def scan(p):
 s=p.read_text();a=s.find('/* PRELOOP start */');b=s.find('v_mfma',a);live={};hits=[];aline=s[:a].count('\n');bline=s[:b].count('\n')+1
 for number,line in enumerate(s.splitlines(),1):
  if a<0 or b<0:break
  # Consider only the emitted preloop before first math; generic fallback excluded.
  if number<=aline or number>bline:continue
  m=re.match(r'buffer_load_dwordx4 (v\[\d+:\d+\]),.*// W\((0|1)\)',line)
  if m:
   for v in regs(m[1]):live[v]=dict(line=number,tile=int(m[2]),load=line)
  m=re.match(r'(v_\w+) (v(?:\[\d+:\d+\]|\d+)),',line)
  if m:
   for v in regs(m[2]):
    if v in live:hits.append(dict(line=number,register='v'+str(v),write=line,live_prefetch=live[v]))
 return dict(path=str(p.relative_to(w)),sha256=hashlib.sha256(p.read_bytes()).hexdigest(),scratch_overlap_sites=len(hits),hits=hits)
rs=[]
for manifest in ['complete-manifest','v191-controls','fixed-chain','final-chain']:
 r=json.loads((w/'specs'/f'{manifest}.json').read_text())[0];rows=[]
 for v in r['variants']:
  if v['label']=='prod':continue
  p=w/v['spec'].split(':')[1].removeprefix('/workspace/');q=scan(p);q['label']=v['label'];rows.append(q)
  if manifest in ['fixed-chain','final-chain']:assert q['scratch_overlap_sites']==0,q
 rs.append(dict(manifest=manifest,rows=rows))
(w/'results/scratch-lifetime-audit.json').write_text(json.dumps(rs,indent=2)+'\n');print('SCRATCH_AUDIT_PASS',[(r['manifest'],[(v['label'],v['scratch_overlap_sites']) for v in r['rows'] if v['scratch_overlap_sites']]) for r in rs])
