# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,subprocess as sp,hashlib,difflib
W=Path(__file__).resolve().parents[1]
audit=json.loads((W/'results/ports-hazard-audit.json').read_text());prov=json.loads((W/'specs/port-provenance.json').read_text())
for p in prov:
 assert hashlib.sha256((W/p['source']).read_bytes()).hexdigest()==p['source_sha256']
 assert hashlib.sha256((W/p['parent']).read_bytes()).hexdigest()==p['parent_sha256']
 p['hazards']=next(a['hazards'] for a in audit if a['path']==p['source']);assert not p['hazards']['remaining']
(W/'specs/port-provenance.json').write_text(json.dumps(prov,indent=2)+'\n')
print('PROVENANCE_VERIFIED',len(prov))
