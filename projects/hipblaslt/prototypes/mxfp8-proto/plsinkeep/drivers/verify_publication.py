# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Verify publication from the measurement host against its exact kernel bytes."""
from pathlib import Path
import json,sys,hashlib,urllib.request
W=Path(__file__).resolve().parents[1];commit=sys.argv[1]
root='https://raw.githubusercontent.com/rkayaith/rocm-libraries/'+commit+'/projects/hipblaslt/prototypes/mxfp8-proto/plsinkeep/'
raw=urllib.request.urlopen(root+'results.json',timeout=60).read();data=json.loads(raw)
assert raw==(W/'results.json').read_bytes()
checked=[]
for r in data['shapes']:
 assert r['physical_gpu']==5 and r['accepted_orders']>=3
 for q in r['rows']:
  p=q['kernel_url'].split('/plsinkeep/',1)[1]
  if q['label']=='prod':continue
  h=hashlib.sha256((W/p).read_bytes()).hexdigest();assert h==q['source_sha256'],p;checked.append(p)
 for q in r['removed_rows']:
  for prefix in ['control','without_row']:
   p=q[prefix+'_kernel_url'].split('/plsinkeep/',1)[1]
   assert hashlib.sha256((W/p).read_bytes()).hexdigest()==q[prefix+'_source_sha256'],p
 for q in r.get('final_level_checks',[]):
  p=q['kernel_url'].split('/plsinkeep/',1)[1]
  assert hashlib.sha256((W/p).read_bytes()).hexdigest()==q['source_sha256'],p
  checked.append(p)
 final=next(q for q in r['rows'] if q['label']==r['final']);u=final['kernel_url'].replace('https://github.com/rkayaith/rocm-libraries/blob/','https://raw.githubusercontent.com/rkayaith/rocm-libraries/')
 assert hashlib.sha256(urllib.request.urlopen(u,timeout=60).read()).hexdigest()==final['source_sha256']
(W/'results/publication-remote-audit.json').write_text(json.dumps(dict(publication_commit=commit,kernel_commit=data['kernel_commit'],report_sha256=hashlib.sha256(raw).hexdigest(),checked_kernel_paths=checked,pass_=True,measurement_host=True),indent=2)+'\n')
print('REMOTE_PUBLICATION_VERIFIED',commit,len(checked))
