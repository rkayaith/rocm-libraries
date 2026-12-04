# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Select read-only historical inputs; enforce recorded hashes without copying."""
import json,hashlib
from pathlib import Path
R=Path('/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7');W=R/'chaincap-b'
jobs=json.loads((W/'specs/manifest.json').read_text());audit=[]
assert not any(v.get('hazard_fixed') for j in jobs for v in j['variants']), 'Materialize only the original manifest, before hazard_fix.py; fixed manifests must not be reverted'
for j in jobs:
 src=R/j['src'];csrc=R/'retime48b/results/cap'/('hipbmm-'+j['shape'])
 if not csrc.exists():csrc=R/'coverage/results/cap'/('hipbmm-'+j['shape'])
 j['cap_copy']='/prototypes/round7/'+str(csrc.relative_to(R))
 for v in j['variants']:
  if v.get('capture'):v['spec']=v['spec'].replace('caps/'+j['src']+'/'+Path(v['capture']).name, '/prototypes/round7/'+j['src']+'/'+v['capture'])
  if v['source']=='prod':continue
  p=src/v['source'];v['spec']=v['spec'].replace(v['assembly'], '/prototypes/round7/'+j['src']+'/'+v['source']);v['assembly']='/prototypes/round7/'+j['src']+'/'+v['source']
  if not p.exists():v['unavailable']='historical assembly missing';continue
  sha=hashlib.sha256(p.read_bytes()).hexdigest();v['actual_sha256']=sha
  if v['source_sha256'] and sha!=v['source_sha256']:v['unavailable']='historical source hash mismatch';continue
  audit.append(dict(batch=j['id'],label=v['label'],sha256=sha,recorded=v['source_sha256'],pass_=sha==v['source_sha256']))
(W/'specs/manifest.json').write_text(json.dumps(jobs,indent=2)+'\n');(W/'specs/hash-audit.json').write_text(json.dumps(audit,indent=2)+'\n')
print('verified read-only',len(audit),'kernel instances; unavailable',[(j['id'],v['label'],v['unavailable']) for j in jobs for v in j['variants'] if v.get('unavailable')])
