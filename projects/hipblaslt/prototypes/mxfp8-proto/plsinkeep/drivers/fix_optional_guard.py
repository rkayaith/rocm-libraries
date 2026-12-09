# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Classify all optional-epilogue pointer words as generic-epilogue eligibility."""
import json,hashlib,re
from pathlib import Path
W=Path(__file__).resolve().parents[1];rs=json.loads((W/'specs/manifest.json').read_text());out=[]
for r in rs:
 for v in r['variants']:
  if v['label']=='prod' or v.get('historical_comparator'):continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text()
  if '/* PLSKEEP eligibility:' not in s:continue
  a=s.index('s_waitcnt lgkmcnt(0) // kernargs');b=s.index('/* PLSKEEP eligibility:',a)
  f=s[a:b];line='s_or_b32 s92, s92, s69 // no scaleA/B, SAV, bias\n'
  if line not in f:continue
  f=f.replace(line,'');s=s[:a]+f+s[b:];i=s.index('\n',s.index('/* PLSKEEP eligibility:',a))+1;s=s[:i]+line+s[i:]
  p.write_text(s);v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest();out.append(v['label'])
 r['id']='ready2c-32_1280_4096'
(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');print('OPTIONAL_GUARD_FIXED',len(out))
