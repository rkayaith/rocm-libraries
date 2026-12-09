# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Stop only the two labeled task containers and retain the ownership audit."""
import subprocess as sp,json
from pathlib import Path
root=Path('/dev/shm/rkayaith-finalchk1-20261209');audit=[]
for suffix in ['cpu','gpu6']:
 name='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-finalchk1-'+suffix
 d=json.loads(sp.check_output(['docker','inspect',name]))[0]
 assert d['Config']['Labels'].get('task')=='round8/finalchk1'
 for destination in ['/workspace','/venv','/prototypes']:
  m=next(m for m in d['Mounts'] if m['Destination']==destination)
  assert Path(m['Source']).is_relative_to(root),(name,m)
 before=d['State']['Running'];sp.run(['docker','stop','--time','30',name],check=True)
 after=json.loads(sp.check_output(['docker','inspect',name]))[0]['State']
 assert not after['Running']
 audit.append(dict(container=name,ownership_verified=True,running_before=before,running_after=after['Running'],status=after['Status'],finished_at=after['FinishedAt']))
(root/'workspace/results/stop-audit.json').write_text(json.dumps(dict(all_stopped=True,containers=audit),indent=2)+'\n')
print('ALL_OWNED_STOPPED')
