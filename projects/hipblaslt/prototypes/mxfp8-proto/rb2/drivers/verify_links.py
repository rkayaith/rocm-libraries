# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,subprocess,hashlib,urllib.request,concurrent.futures
W=Path(__file__).resolve().parents[1];d=json.loads((W/'results.json').read_text());commit=d['kernel_commit'];repo=W/'checkout';prefix='projects/hipblaslt/prototypes/mxfp8-proto/rb2/'
assert subprocess.check_output(['git','rev-parse','--show-toplevel'],cwd=repo,text=True).strip()==str(repo)
rows=d['shapes'][0]['rows']
def check(r):
 p=prefix+r['committed_kernel_path'];b=subprocess.check_output(['git','show',commit+':'+p],cwd=repo);assert hashlib.sha256(b).hexdigest()==r['source_sha256'],r['label']
 url=f'https://raw.githubusercontent.com/rkayaith/rocm-libraries/{commit}/{p}'
 with urllib.request.urlopen(urllib.request.Request(url,method='HEAD'),timeout=60) as res:code=res.status;assert code==200,(r['label'],code)
 return dict(label=r['label'],kernel_url=r['kernel_url'],raw_url=url,http_status=code,source_sha256=r['source_sha256'],committed_bytes=len(b))
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:out=list(pool.map(check,rows))
(W/'results/kernel-links.json').write_text(json.dumps({'commit':commit,'verified':len(out),'links':out},indent=2)+'\n');print('ALL_KERNEL_LINKS_PASS',len(out))
