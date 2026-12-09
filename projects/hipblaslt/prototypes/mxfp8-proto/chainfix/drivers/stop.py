# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Stop only audited task-owned resources after successful paired batches."""
import json,sys,subprocess as sp
from pathlib import Path
g=int(sys.argv[1]);root=Path('/dev/shm/rkayaith-chainfix-20261209')/f'gpu{g}'/'workspace';name=f'rkayaith-aiter-custom-hipblaslt-image-proto-fullci-chainfix-gpu{g}'
a=json.loads(sp.check_output(['docker','inspect',name]))[0]
assert a['Name']=='/'+name and a['Config']['Labels']['task']==f'round8/chainfix/gpu{g}'
mounts=a['Mounts'];assert next(m['Source'] for m in mounts if m['Destination']=='/workspace')==str(root)
assert all(m['Source'].startswith(('/dev/shm/rkayaith-chainfix-20261209/','/dev/shm/rkayaith-mi355prep-20261207/')) for m in mounts)
sp.run(['docker','stop',name],check=True)
b=json.loads(sp.check_output(['docker','inspect',name]))[0];assert not b['State']['Running']
(root/'results/stop-audit.json').write_text(json.dumps(dict(name=name,task=a['Config']['Labels']['task'],mounts=mounts,stopped=True,finished_at=b['State']['FinishedAt']),indent=2)+'\n')
