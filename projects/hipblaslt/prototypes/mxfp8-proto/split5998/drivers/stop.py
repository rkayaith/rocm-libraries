# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,subprocess as sp,shutil
W=Path(__file__).resolve().parents[1];C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-split5998';root='/dev/shm/rkayaith-split5998-20261209'
c=json.loads(sp.check_output(['docker','inspect',C]))[0]
assert c['Config']['Labels']['task']=='round8/split5998'
assert all(m['Source'].startswith(root+'/') or m['Source'].startswith('/dev/shm/rkayaith-mi355prep-20261207/') and not m['RW'] for m in c['Mounts'])
sp.run(['docker','stop',C],check=True);c=json.loads(sp.check_output(['docker','inspect',C]))[0];assert not c['State']['Running']
(W/'results/final-stop-audit.json').write_text(json.dumps(dict(container=C,container_stopped=True,state=c['State'],image=c['Image'],root_free_GiB=shutil.disk_usage('/').free/2**30),indent=2)+'\n');print('STOPPED',C)
