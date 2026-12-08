# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,re,subprocess as sp,sys,hashlib
repo=Path(sys.argv[1]).resolve();root=repo/'projects/hipblaslt/prototypes/mxfp8-proto/s4eight';x=json.loads((root/'results.json').read_text());refs=[]
for url in re.findall(r'https://github.com/rkayaith/rocm-libraries/(?:blob|tree)/[^)\s"<>]+',(root/'RESULTS.md').read_text()+json.dumps(x)):
 m=re.match(r'https://github.com/rkayaith/rocm-libraries/(?:blob|tree)/([0-9a-f]{40})/(.+)',url)
 if m:refs.append((m[1],m[2].rstrip('/')))
 else:
  marker='projects/hipblaslt/prototypes/mxfp8-proto/s4eight/';assert marker in url,url;assert (root/url.split(marker)[1]).exists(),url
for commit,path in sorted(set(refs)):
 sp.run(['git','cat-file','-e',commit+':'+path],cwd=repo,check=True,stdout=sp.DEVNULL)
for s in x['experiment_sets']:
 for v in s['rows']:
  if v.get('sha256'):
   p=root/v['source'];assert hashlib.sha256(p.read_bytes()).hexdigest()==v['sha256'],p
print('VERIFIED',len(set(refs)),'immutable links;',sum(len(s['rows']) for s in x['experiment_sets']),'measured rows; all source SHA256 hashes')
