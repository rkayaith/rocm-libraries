# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Report physical module lines and native hook call sites against mxopt-v6."""
from pathlib import Path
import json,subprocess as sp,re
W=Path(__file__).resolve().parents[1];C=W/'checkout';P='projects/hipblaslt/tensilelite/tensilelite/'
opts=['custom-store-epilogue','specialized-prologue','prologue-trim','AIHPBLAS-5998-preshuffle','preshuffle-to-registers','kernarg-preload-loads','copy-issue-order']
def git(*args):return sp.check_output(['git','-C',str(C),*args],text=True)
files=git('ls-tree','-r','--name-only','HEAD',P).splitlines();files=[p for p in files if p.endswith('.py')]
before={p:sp.run(['git','-C',str(C),'show','mxopt-v6:'+p],capture_output=True,text=True).stdout for p in files};after={p:(C/p).read_text() for p in files}
commits=[l.split(' ',1) for l in git('log','--format=%H %s','HEAD').splitlines()]
result=[]
for opt in opts:
 mod=opt.lower().replace('-','_');path=P+'Components/Subtile/mxopt/'+mod+'.py'
 def hooks(tree):
  hits=[]
  for f,s in tree.items():
   if f==path:continue
   for i,l in enumerate(s.splitlines(),1):
    if re.search(r'\bmxopt\.'+mod+r'\.\w+\(',l):hits.append(dict(file=f,line=i,text=l.strip()))
  return hits
 b,a=hooks(before),hooks(after);sha=next(sha for sha,subj in commits if subj.startswith('mxopt '+opt+':'))
 nums=git('diff','--numstat','mxopt-v6','HEAD','--',path).split();added,removed=map(int,nums[:2]) if nums else (0,0)
 result.append(dict(opt=opt,variant='mt16',module=path,squashed_sha=sha,lines_added=added,lines_removed=removed,module_loc_before=len(before[path].splitlines()),module_loc_after=len(after[path].splitlines()),hook_sites_before=b,hook_sites=a,hook_count_before=len(b),hook_count_after=len(a),longest_hook_line_before=max([len(x['text']) for x in b] or [0]),longest_hook_line_after=max([len(x['text']) for x in a] or [0])))
(W/'evidence/hack-metrics.json').write_text(json.dumps(result,indent=2)+'\n')
for h in result:print(h['opt'],h['module_loc_before'],h['module_loc_after'],h['hook_count_before'],h['hook_count_after'],h['longest_hook_line_before'],h['longest_hook_line_after'])
