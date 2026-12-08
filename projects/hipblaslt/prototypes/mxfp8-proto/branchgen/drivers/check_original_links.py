# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,subprocess,collections
W=Path(__file__).resolve().parents[1];data=json.loads((W/'results.json').read_text());groups=collections.defaultdict(list)
for s in data['shapes']:
 for row in s['rows']:
  u=row['timed_kernel_url'];tail=u.split('/blob/')[1];ref,path=tail.split('/',1);task=path.split('/mxfp8-proto/')[1].split('/')[0];groups[(ref,task)].append((u,path.split('/mxfp8-proto/'+task+'/')[1]))
def get(url):
 return json.loads(subprocess.check_output(['gh','api',url.removeprefix('https://api.github.com/')],text=True))
checks=[]
for (ref,task),pairs in groups.items():
 directory=get('https://api.github.com/repos/rkayaith/rocm-libraries/contents/projects/hipblaslt/prototypes/mxfp8-proto?ref='+ref);sha=next(x['sha'] for x in directory if x['name']==task)
 tree=get('https://api.github.com/repos/rkayaith/rocm-libraries/git/trees/'+sha+'?recursive=1');assert not tree.get('truncated');files={x['path'] for x in tree['tree'] if x['type']=='blob'};missing=[u for u,p in pairs if p not in files];checks.append(dict(commit=ref,task=task,urls=len(pairs),missing=missing));print(task,len(pairs),'missing',len(missing),flush=True)
(W/'results/original-link-check.json').write_text(json.dumps(checks,indent=2)+'\n');assert not any(x['missing'] for x in checks)
