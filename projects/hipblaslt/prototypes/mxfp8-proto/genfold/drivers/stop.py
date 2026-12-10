# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Stop only this task's audited containers; cleanup is allowed after grant expiry."""
from pathlib import Path
import json, subprocess as sp
W=Path(__file__).resolve().parents[1]
out=[]
for gpu in (4,5):
    c=f'rkayaith-aiter-custom-hipblaslt-image-proto-fullci-genfold-gpu{gpu}'
    d=json.loads(sp.check_output(['docker','inspect',c]))[0]
    assert d['Config']['Labels']['task']=='round8/genfold'
    assert d['Config']['Labels']['physical_gpu']==str(gpu)
    root=f'/dev/shm/rkayaith-genfold-gpu{gpu}-20261210/'
    assert all(m['Source'].startswith(root) or m['Source'].startswith('/dev/shm/rkayaith-mi355prep-20261207/') and not m['RW'] for m in d['Mounts'])
    sp.run(['docker','stop',c],check=True)
    d=json.loads(sp.check_output(['docker','inspect',c]))[0]
    assert not d['State']['Running'];out.append(d)
(W/'results/stop-audit.json').write_text(json.dumps(out,indent=2)+'\n')
