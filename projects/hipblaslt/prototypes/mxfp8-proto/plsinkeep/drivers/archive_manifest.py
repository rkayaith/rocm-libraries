# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Retain exact tested source bytes before updating a mutable final."""
import json,sys,hashlib
from pathlib import Path
W=Path(__file__).resolve().parents[1];rows=json.loads((W/sys.argv[1]).read_text());name=sys.argv[2];D=W/'kernels/experiment-archive'/name;D.mkdir(parents=True,exist_ok=True)
for r in rows:
 for v in r['variants']:
  if v['label']=='prod':continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');assert hashlib.sha256(p.read_bytes()).hexdigest()==v['sha256'],v['label'];dst=D/p.name;dst.write_bytes(p.read_bytes());v['spec']=v['spec'].replace('/workspace/'+str(p.relative_to(W)),'/workspace/'+str(dst.relative_to(W)))
(W/'specs'/('archive-'+name+'.json')).write_text(json.dumps(rows,indent=2)+'\n');print('ARCHIVED',name)
