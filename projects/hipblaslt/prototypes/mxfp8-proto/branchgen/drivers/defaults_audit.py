# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Read literal Solution defaults from exact revisions in the owned checkout."""
from pathlib import Path
import ast,json,subprocess as sp
W=Path(__file__).resolve().parents[1];repo=W/'checkout'
branch='0dc576dd7fcbe34f99044e09748805557abd2e05';timed='e20e1a01de21200e6f926f13deddd8243dcd2d6c'
def git(*args):return sp.check_output(['git',*args],cwd=repo,text=True).strip()
develop=git('rev-parse','refs/remotes/audit/develop');base=git('merge-base',develop,branch)
path='projects/hipblaslt/tensilelite/tensilelite/Common/GlobalParameters.py'
def load(ref):
 src=git('show',ref+':'+path);out={}
 for n in ast.parse(src).body:
  if isinstance(n,ast.Assign):
   for t in n.targets:
    if isinstance(t,ast.Name) and t.id in ['defaultBenchmarkCommonParameters','defaultInternalSupportParams']:
     v=ast.literal_eval(n.value);out[t.id]={k:a[0] for d in v for k,a in d.items()} if isinstance(v,list) else v
 return out
def changes(a,b):return [{'parameter':k,'before':a.get(k),'after':b.get(k),'kind':'added' if k not in a else 'removed' if k not in b else 'changed'} for k in sorted(set(a)|set(b)) if k not in a or k not in b or a[k]!=b[k]]
data={r:load(r) for r in [branch,timed,develop,base]};s='defaultBenchmarkCommonParameters';i='defaultInternalSupportParams'
out=dict(branch_revision=branch,timed_develop_revision=timed,develop_revision=develop,merge_base=base,source=path,solution_defaults=data,merge_base_to_branch=changes(data[base][s],data[branch][s]),timed_develop_to_branch=changes(data[timed][s],data[branch][s]),current_develop_to_branch=changes(data[develop][s],data[branch][s]),internal_support_merge_base_to_branch=changes(data[base][i],data[branch][i]),internal_support_timed_develop_to_branch=changes(data[timed][i],data[branch][i]),regeneration_overrides={'PostLoopStoreInNll':False,'WaveTileContiguousA':False})
(W/'results/defaults-audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps({k:v for k,v in out.items() if k!='solution_defaults'},indent=2))
