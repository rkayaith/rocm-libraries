# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import copy,json,re,hashlib,difflib
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/complete-manifest.json').read_text())[0];sr=json.loads((w/'specs/safe-manifest.json').read_text())[0];rr=copy.deepcopy(r);rr['id']='completion';rr['path_rows']=[];rr['variants']=[]
for label in ['widerow-JN-fwd_w1fc','epilogue_overlap','direct_terminal']:
 for src,suffix in [(r,'wait0'),(sr,'regular_wait0')]:
  v=copy.deepcopy(next(v for v in src['variants'] if v['label']==label));p=w/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text();a=s.index('/* PRELOOP start */');b=s.index('/* K tile 19 */',a);sec=s[a:b];t=s[:a]+re.sub(r's_waitcnt vmcnt\(\d+\)','s_waitcnt vmcnt(0)',sec)+s[b:];n=label+'_'+suffix;f=w/'kernels/completion-controls'/f'{n}.s';f.parent.mkdir(exist_ok=True);f.write_text(t);f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(f.relative_to(w)))))
  v.update(label=n,spec=n+'='+v['spec'].split('=',1)[1].replace(str(p.relative_to(w)),str(f.relative_to(w))),sha256=hashlib.sha256(t.encode()).hexdigest(),audit_parent=str(p.relative_to(w)));rr['variants'].append(v)
(w/'specs/completion-controls.json').write_text(json.dumps([rr],indent=2)+'\n')
s=(w/'drivers/race_batch.py').read_text().replace("'race-forward'","'completion-forward'").replace("'race-reverse'","'completion-reverse'").replace("'race-random-load'","'completion-random-load'").replace('1000,10000','2000,20000');(w/'drivers/completion_batch.py').write_text(s)
