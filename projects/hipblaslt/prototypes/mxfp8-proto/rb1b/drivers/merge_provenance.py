# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Merge raw ports, ABI corrections, generated ancestors and final timed identities."""
from pathlib import Path
import json,hashlib
W=Path(__file__).resolve().parents[1]
ports=json.loads((W/'evidence/ports.json').read_text());bridges=json.loads((W/'evidence/bridge-ports.json').read_text());generation=json.loads((W/'evidence/generation.json').read_text());ancestor={}
for r in ports:
 b=next(b for b in bridges if (b['M'],b['label'])==(r['M'],r['label']))
 r['pre_bridge_sha256']=r.get('pre_bridge_sha256',r['source_sha256']);r.update(b)
 g=next((g for g in generation if g['id']==str(r['M'])+'-'+r['label']),None)
 if g:ancestor[r['M']]=g
 g=ancestor[r['M']]
 r.update(generator_commit=g['generator_commit'],settings={'PostLoopStoreInNll':True},config=g['config'],state=g['state'],generated_raw_source=g['source'],generated_raw_sha256=g['sha256'],generated_ancestor=g['id'])
 assert hashlib.sha256((W/g['source']).read_bytes()).hexdigest()==g['sha256']
(W/'evidence/ports.json').write_text(json.dumps(ports,indent=2)+'\n')
print('PROVENANCE',len(ports))
