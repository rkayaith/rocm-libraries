# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Verify the pushed branch, report and every linked kernel through GitHub."""
from pathlib import Path
import json,sys,subprocess as sp,base64,hashlib,concurrent.futures
w=Path(__file__).resolve().parents[1];repo=w/'checkout';commit=sys.argv[1]
prefix='projects/hipblaslt/prototypes/mxfp8-proto/n2048chk/'
def git(*args):return sp.check_output(['git',*args],cwd=repo)
def api(path):return json.loads(sp.check_output(['gh','api','repos/rkayaith/rocm-libraries/'+path],cwd=repo))
remote=api('git/ref/heads/rkayaith/mxfp8-proto')['object']['sha'];assert remote==commit,(remote,commit)
data=json.loads(git('show',commit+':'+prefix+'results.json'));source=data['kernel_commit']
requests={(commit,prefix+n) for n in ['RESULTS.md','results.json','REPRODUCE.md']}
for shape in data['shapes']:
 for row in shape['rows']:
  head=f'https://github.com/rkayaith/rocm-libraries/blob/{source}/';assert row['kernel_url'].startswith(head)
  requests.add((source,row['kernel_url'].removeprefix(head)))
 for comparison in shape['review_comparisons'].values():
  for k in ['before_kernel_url','after_kernel_url']:
   head=f'https://github.com/rkayaith/rocm-libraries/blob/{source}/';assert comparison[k].startswith(head)
   requests.add((source,comparison[k].removeprefix(head)))
def verify(item):
 revision,path=item;assert path.startswith(prefix)
 expected=git('show',revision+':'+path);blob=git('rev-parse',revision+':'+path).decode().strip()
 fetched=base64.b64decode(api('git/blobs/'+blob)['content']);assert fetched==expected,path
 return dict(commit=revision,path=path,git_blob=blob,sha256=hashlib.sha256(fetched).hexdigest())
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:verified=list(pool.map(verify,sorted(requests)))
for row in data['shapes'][0]['rows']:
 q=next(q for q in verified if row['kernel_url'].endswith('/'+q['path']));assert q['sha256']==row['source_sha256']
audit=dict(pass_=True,report_commit=commit,kernel_commit=source,remote_branch_commit=remote,verified_blobs=verified)
(w/'results/review-remote-verification.json').write_text(json.dumps(audit,indent=2)+'\n')
print('REMOTE_VERIFIED',commit,'blobs',len(verified))
