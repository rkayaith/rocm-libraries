# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Verify pushed branch identity and byte-identical reports at that revision."""
from pathlib import Path
import sys,json,hashlib,subprocess as sp,urllib.request,time,datetime
W=Path(__file__).resolve().parents[1];rev=sys.argv[1];checkout=W/'checkout';base='projects/hipblaslt/prototypes/mxfp8-proto/smalltile/'
head=sp.check_output(['git','ls-remote','origin','refs/heads/rkayaith/mxfp8-proto'],cwd=checkout,text=True).split()[0];assert head==rev,(head,rev)
files=[]
for name in ['RESULTS.md','results.json']:
 url=f'https://raw.githubusercontent.com/rkayaith/rocm-libraries/{rev}/{base}{name}'
 for attempt in range(5):
  try:
   remote=urllib.request.urlopen(url,timeout=60).read();break
  except Exception:
   if attempt==4:raise
   time.sleep(2)
 local=(checkout/base/name).read_bytes();assert remote==local,name
 files.append(dict(file=name,url=url,sha256=hashlib.sha256(remote).hexdigest(),bytes=len(remote),byte_identical=True))
result=dict(verified_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),remote_branch='rkayaith/mxfp8-proto',remote_head=head,files=files,pass_=True)
(W/'results/remote-publication-verification.json').write_text(json.dumps(result,indent=2)+'\n');print('VERIFIED',head)
