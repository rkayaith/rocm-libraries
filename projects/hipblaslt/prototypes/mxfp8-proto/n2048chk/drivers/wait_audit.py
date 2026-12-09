# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import re,json
w=Path(__file__).resolve().parents[1];s=(w/'kernels/rebuilt/epilogue_overlap.s').read_text();s=s[s.index('/* PRELOOP start */'):s.index('/* PLSKEEP fused terminal tile;')];pending=[];issues=[];k=-1
for line,l in enumerate(s.splitlines(),1):
 m=re.match(r'/\* K tile (\d+) \*/',l)
 if m:k=int(m[1])
 if l.startswith('buffer_load'):
  m=re.search(r'// (W|B)\((\d+)\)',l);pending.append(dict(role=m[1] if m else 'other',tile=int(m[2]) if m else None,text=l,line=line))
 m=re.match(r's_waitcnt vmcnt\((\d+)\)',l)
 if m:
  n=int(m[1]);pending=pending[-n:] if n else []
 m=re.search(r'// B\((\d+)\)',l)
 if l.startswith('ds_read') and m:
  tile=int(m[1]);bad=[q for q in pending if q['role']=='B' and q['tile']==tile]
  if bad:issues.append(dict(kind='LDS-read-before-DMA-completion',tile=tile,line=line,pending=bad,read=l))
 if l.startswith('v_mfma'):
  bad=[q for q in pending if q['role']=='W' and q['tile']==k]
  if bad:issues.append(dict(kind='MFMA-before-weight-completion',tile=k,line=line,pending=bad,read=l))
p=w/'results/wait-audit.json';p.write_text(json.dumps(issues,indent=2)+'\n');print('WAIT_AUDIT',len(issues));print(json.dumps(issues[:3],indent=2))
