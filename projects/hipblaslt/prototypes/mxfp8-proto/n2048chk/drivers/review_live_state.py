# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Check the prologue state used by direct-epilogue-entry stays live."""
from pathlib import Path
import re,json,hashlib
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/review-chain.json').read_text())[0];out=[]
for v in r['variants']:
 if not v['label'].startswith('direct_entry'):continue
 p=w/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text()
 aliases={n:int(x) for n,x in re.findall(r'^\.set\s+(\w+)\s*,\s*(\d+)',s,re.M)}
 def number(x):
  a=x.split('+');return (int(a[0]) if a[0].isdigit() else aliases[a[0]])+sum(map(int,a[1:]))
 def registers(x):
  if re.fullmatch(r's\d+',x):return [int(x[1:])]
  m=re.fullmatch(r's\[([^]]+)\]',x)
  if not m:return []
  q=m[1].split(':');a=number(q[0]);return list(range(a,number(q[-1])+1))
 stable={17,48,49,52};a=s.index('/* PRELOOP start */');b=s.index('label_SkipToEnd:',a);bad=[]
 for i,line in enumerate(s[:b].splitlines(),1):
  if i<=s[:a].count('\n'):continue
  m=re.match(r'(s_\w+)\s+(s\[[^]]+\]|s\d+),',line)
  if not m or m[1].startswith(('s_cmp','s_store')):continue
  q=set(registers(m[2]))&stable
  if q:bad.append(dict(line=i,registers=sorted(q),instruction=line))
 assert not bad,(v['label'],bad)
 assert 's_load_dwordx2 s[48:49], s[0:1], 0x90' in s and 's_load_dword s52, s[0:1], 0xa0' in s and 's_mov_b32 s17, s7' in s
 out.append(dict(label=v['label'],source_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),stable_registers=sorted(stable),loop_writes=bad,meaning='s17 tokens; s48:49 D; s52 output stride. These are initialized by the specialized prologue and survive the whole K loop.'))
(w/'results/review-live-state-audit.json').write_text(json.dumps(dict(pass_=True,variants=out),indent=2)+'\n');print('REVIEW_LIVE_STATE_PASS',len(out))
