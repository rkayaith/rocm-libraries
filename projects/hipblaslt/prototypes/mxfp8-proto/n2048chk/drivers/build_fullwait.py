# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,copy,re,hashlib,difflib
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/complete-manifest.json').read_text())[0];rr=copy.deepcopy(r);rr.update(id='fullwait-controls',variants=[],path_rows=[])
for n in ['epilogue_overlap','direct_terminal']:
 v=copy.deepcopy(next(v for v in r['variants'] if v['label']==n));p=w/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text()
 for mode,t in [('lgkm0',re.sub(r'lgkmcnt\(\d+\)','lgkmcnt(0)',s)),('both0',re.sub(r'vmcnt\(\d+\)','vmcnt(0)',re.sub(r'lgkmcnt\(\d+\)','lgkmcnt(0)',s)))]:
  label=n+'_'+mode;f=w/'kernels/fullwait-controls'/f'{label}.s';f.parent.mkdir(exist_ok=True);f.write_text(t);f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(f.relative_to(w)))));q=copy.deepcopy(v);q.update(label=label,spec=label+'='+v['spec'].split('=',1)[1].replace(str(p.relative_to(w)),str(f.relative_to(w))),sha256=hashlib.sha256(t.encode()).hexdigest(),audit_parent=str(p.relative_to(w)));rr['variants'].append(q)
(w/'specs/fullwait-controls.json').write_text(json.dumps([rr],indent=2)+'\n')
x=(w/'drivers/completion_batch.py').read_text().replace('completion-forward','fullwait-forward').replace('completion-reverse','fullwait-reverse').replace('completion-random-load','fullwait-random-load').replace('False,2000,20000','False,5000,50000').replace('True,2000,20000','True,5000,50000');(w/'drivers/fullwait_batch.py').write_text(x)
