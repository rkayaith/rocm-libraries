# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Preserve two completed orders and fresh probes if the original grant cannot fit order three."""
import json,time,subprocess as sp,os
from pathlib import Path
C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-conv25600'
p=Path('results/round2-final-spacing-long-r2-gate.json')
while not p.exists() or not json.loads(p.read_text()).get('pass_'):time.sleep(1)
if Path('results/gpu-grant-end.txt').exists():print('EXTENSION_CONTINUE_FULL_SET',flush=True);raise SystemExit
state=json.loads(sp.check_output(['docker','inspect',C]))[0];assert state['Config']['Labels']['task']=='round8/conv25600'
sp.run(['docker','stop','--time','1',C],check=True)
for _ in range(30):
 if not Path('/proc/3959420').exists():break
 time.sleep(1)
else:raise RuntimeError('Owned full-set launcher still exists; leave container stopped')
sp.run(['docker','start',C],check=True)
Path('results/round2-partial-stop.json').write_text(json.dumps(dict(reason='No grant extension; preserve time for fresh probes',completed_orders=2,container=C,foreign_processes_signaled=False),indent=2)+'\n')
r=json.loads(Path('specs/round2-fallback-mapping.json').read_text());import hashlib
for v in r[0]['variants']:
 if v['label']!='prod':
  v['spec']=v['spec'].replace('generated-round2-lrbase','generated-round2-bank12');v['sha256']=hashlib.sha256(Path(v['spec'].split(':')[1].replace('/workspace/','')).read_bytes()).hexdigest()
Path('specs/round2-fallback-mapping.json').write_text(json.dumps(r,indent=2)+'\n')
p=Path('drivers/features_batch.py');p.write_text(p.read_text().replace('generated-round2-lrbase','generated-round2-bank12'))
sp.run(['python3','drivers/batch.py','specs/round2-fallback-mapping.json'],env=dict(os.environ,VALIDATE_ONLY='1'),check=True)
sp.run(['python3','drivers/features_batch.py'],check=True)
sp.run(['python3','drivers/cleanup.py'],check=True)
print('PARTIAL_FRESH_PROBES_CLEANUP_COMPLETE',flush=True)
