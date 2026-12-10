# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Isolate a preloop temporary that aliases the pending W(1) load destination."""
from pathlib import Path
import re,json,copy,hashlib,difflib
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/complete-manifest.json').read_text())[0]
rr=copy.deepcopy(r);rr.update(id='v191-controls',variants=[],path_rows=[])
for origin in ['epilogue_overlap','direct_terminal']:
 v=copy.deepcopy(next(v for v in r['variants'] if v['label']==origin));p=w/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text();a=s.index('v_and_b32 v193, 63, v0',s.index('// W(1) kh1 i1 h1'));b=s.index('v_and_b32 v197, 63, v0',a)
 sec=s[a:b];assert len(re.findall(r'\bv191\b',sec))>10
 fixed=s[:a]+re.sub(r'\bv191\b','v194',sec)+s[b:]
 for suffix,t in [('v191_fixed',fixed),('v191_trigger',s[:a]+'s_waitcnt vmcnt(0) // force W(1) completion before aliased address scratch\n'+s[a:]),('v191_fixed_trigger',fixed[:a]+'s_waitcnt vmcnt(0) // force W(1) completion; v194 is independent scratch\n'+fixed[a:])]:
  if origin=='direct_terminal' and suffix!='v191_fixed':continue
  label=origin+'_'+suffix;f=w/'kernels/v191-controls'/f'{label}.s';f.parent.mkdir(exist_ok=True);f.write_text(t);f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(f.relative_to(w)))))
  q=copy.deepcopy(v);q.update(label=label,spec=label+'='+v['spec'].split('=',1)[1].replace(str(p.relative_to(w)),str(f.relative_to(w))),sha256=hashlib.sha256(t.encode()).hexdigest(),audit_parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(s.encode()).hexdigest());rr['variants'].append(q)
(w/'specs/v191-controls.json').write_text(json.dumps([rr],indent=2)+'\n')
x=(w/'drivers/race_batch.py').read_text().replace("'race-forward'","'v191-forward'").replace("'race-reverse'","'v191-reverse'").replace("'race-random-load'","'v191-random-load'").replace('1000,10000','3000,50000');(w/'drivers/v191_batch.py').write_text(x)
