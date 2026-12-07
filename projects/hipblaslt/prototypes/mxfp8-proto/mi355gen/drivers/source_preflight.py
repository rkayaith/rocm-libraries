# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib
W=Path('/workspace');bad=[];n=0
for rel,h in json.loads((W/'specs/generator-source-audit.json').read_text())['files'].items():
 p=W/'generator'/rel;n+=1
 if hashlib.sha256(p.read_bytes()).hexdigest()!=h:bad.append(str(p))
for r in json.loads((W/'specs/chain-source-audit.json').read_text()):
 p=Path('/prototypes')/r['path'];n+=1
 if hashlib.sha256(p.read_bytes()).hexdigest()!=r['sha256']:bad.append(str(p))
r=dict(generator_commit='0dc576dd7fc',checked_files=n,differences=bad)
(W/'results/source-preflight.json').write_text(json.dumps(r,indent=2)+'\n');assert not bad,bad;print('SOURCE_PREFLIGHT_PASS',n)
