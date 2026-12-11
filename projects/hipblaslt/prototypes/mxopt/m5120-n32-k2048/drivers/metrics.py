# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess as sp,re,ast,json,sys
W=Path(__file__).resolve().parents[1];R=W/'checkout';P='projects/hipblaslt/tensilelite/tensilelite';H=P+'/Components/Subtile/mxopt/'
def tree(ref):
 fs=sp.check_output(['git','ls-tree','-r','--name-only',ref,'--',P],cwd=R,text=True).splitlines();return {f:sp.check_output(['git','show',ref+':'+f],cwd=R,text=True) for f in fs if f.endswith('.py') and ('mxopt/' in f or 'mxopt.' in (R/f).read_text())}
before=tree(sys.argv[1]);after=tree('HEAD');opts=json.loads((W/'specs/chain.json').read_text());out=[]
for o in dict.fromkeys(q['opt'].split('.')[0] for q in opts if q['opt']):
 mod=o.lower().replace('-','_');path=H+mod+'.py';record={'opt':o,'module':path}
 for label,files in [('before',before),('after',after)]:
  hooks=[]
  for f,s in files.items():
   if f==path:continue
   for i,line in enumerate(s.splitlines(),1):
    if 'mxopt.'+mod+'.' in line:hooks.append(dict(file=f,line=i,length=len(line),text=line))
  record[label]=dict(loc=len(files[path].splitlines()),hook_sites=len(hooks),longest_hook_line=max([h['length'] for h in hooks] or [0]),hooks=hooks)
 out.append(record)
(W/'results/hook-metrics.json').write_text(json.dumps(out,indent=2)+'\n');print([(r['opt'],r['before']['loc'],r['after']['loc'],r['before']['hook_sites'],r['after']['hook_sites'],r['before']['longest_hook_line'],r['after']['longest_hook_line']) for r in out])
