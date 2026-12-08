# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,json,hashlib,difflib
W=Path('/workspace');sys.path.insert(0,str(W/'patches'));import hazscan
out=[]
for d in ['m4096','m8192','m5120']:
 for p in sorted((W/'kernels'/d).glob('*.s')):
  if p.stem.endswith('-raw'):continue
  raw=p.with_name(p.stem+'-raw.s');raw.write_bytes(p.read_bytes());r=hazscan.fix(raw,p);assert not r['remaining'];raw.unlink();out.append(dict(path=str(p.relative_to(W)),source_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),hazards=r))
(W/'results/ports-hazard-audit.json').write_text(json.dumps(out,indent=2)+'\n')
print('FIX_SOURCES_DONE',len(out),flush=True)
