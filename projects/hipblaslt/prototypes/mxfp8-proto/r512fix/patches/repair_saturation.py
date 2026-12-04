# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Correct the earlier owned bounds-only artifact's SCC borrow select."""
from pathlib import Path
import json,re,hashlib,shutil
W=Path('/workspace');assert shutil.disk_usage('/').free>=100*2**30
p=W/'kernels/fixed/route512-x-d2r4l-ewb.s';old=hashlib.sha256(p.read_bytes()).hexdigest()
s,n=re.subn(r's_cselect_b32 s\[(sgprSrdB|sgprSrdMXSB)\+2\], s\[\1\+2\], 0',r's_cselect_b32 s[\1+2], 0, s[\1+2]',p.read_text());assert n>0
p.write_text(s);new=hashlib.sha256(p.read_bytes()).hexdigest()
rows=json.loads((W/'specs/fixed.json').read_text())
for r in rows:
    if r['sha256']==old:r.update(sha256=new,superseded_sha256=old,saturation_correction='s_sub_u32 SCC is borrow: select zero on SCC=1')
(W/'specs/fixed.json').write_text(json.dumps(rows,indent=2)+'\n')
(W/'results/saturation-correction.json').write_text(json.dumps(dict(path=str(p),before_sha256=old,after_sha256=new,selects_corrected=n,reason='SCC=1 is borrow; prior operand order allowed unsigned bound wrap'),indent=2)+'\n')
print('SATURATION_CORRECTED',n,flush=True)
