# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Resolve every delivery URL against the published immutable GitHub tree."""
from pathlib import Path
import json,re,subprocess as sp,sys,urllib.request,time
W=Path(__file__).resolve().parents[1];C=W/'checkout';commit=sys.argv[1];root='projects/hipblaslt/prototypes/mxfp8-proto/rb1b'
subtree=sp.check_output(['git','-C',str(C),'rev-parse',commit+':'+root],text=True).strip()
remote=json.loads(sp.check_output(['gh','api','repos/rkayaith/rocm-libraries/git/trees/'+subtree+'?recursive=1'],text=True));assert remote['sha']==subtree and not remote.get('truncated')
paths={r['path']:r for r in remote['tree'] if r['type']=='blob'}
base='https://github.com/rkayaith/rocm-libraries/blob/'+commit+'/'+root+'/'
urls=set(re.findall(r'https://[^\s<>"\)]+',(W/'RESULTS.md').read_text()+(W/'results.json').read_text()));checks=[]
for u in sorted(urls):
 if u.startswith(base):
  p=u.removeprefix(base).split('#')[0];assert p in paths,u
  local=sp.check_output(['git','-C',str(C),'rev-parse',commit+':'+root+'/'+p],text=True).strip();assert local==paths[p]['sha']
  checks.append(dict(url=u,resolved=True,path=p,git_blob_sha=local,method='published GitHub immutable subtree and matching local Git blob'))
 else:
  req=urllib.request.Request(u,method='HEAD',headers={'User-Agent':'rb1b-source-audit'})
  with urllib.request.urlopen(req,timeout=60) as r:assert r.status==200;checks.append(dict(url=u,resolved=True,status=r.status,method='HTTP HEAD'))
(W/'results/link-audit.json').write_text(json.dumps(dict(pass_=True,artifact_commit=commit,github_subtree=subtree,urls=len(checks),timestamp_unix=time.time(),checks=checks),indent=2)+'\n')
print('LINKS_RESOLVED',len(checks))
