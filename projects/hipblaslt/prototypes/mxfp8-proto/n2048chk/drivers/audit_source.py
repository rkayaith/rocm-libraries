# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib
W=Path('/workspace');root=Path('/env/sources/aiter');hs=json.loads((W/'specs/aiter-source-reference-hashes.json').read_text());bad=[]
for n,h in hs.items():
 p=root/n
 if not p.is_file():bad.append(dict(path=n,reason='missing'));continue
 with p.open('rb') as f:actual=hashlib.file_digest(f,'sha256').hexdigest()
 if actual!=h:bad.append(dict(path=n,actual=actual,expected=h))
r=dict(revision='78f416704fa989cc9db3765bcdccc10f89e8afb8',checked_files=len(hs),differences=bad,source_reference=json.loads((W/'specs/aiter-source-reference.json').read_text()))
(W/'results/aiter-source-check.json').write_text(json.dumps(r,indent=2)+'\n');assert not bad,bad
print('SOURCE_AUDIT_PASS',len(hs))
