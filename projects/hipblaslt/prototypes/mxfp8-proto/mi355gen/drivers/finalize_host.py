# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Finalize evidence and stop only the verified task-owned GPU 6 container."""
from pathlib import Path
import subprocess as sp,json,shutil,datetime
W=Path(__file__).resolve().parents[1]
C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-mi355gen'
assert 'BATCH_DONE 4' in (W/'results/batch.log').read_text()
d=json.loads(sp.check_output(['docker','inspect',C]))[0]
assert d['Name']=='/'+C and d['Config']['Labels']['task']=='round8/mi355gen'
assert d['Image']=='sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8'
prefix=next(m for m in d['Mounts'] if m['Destination']=='/opt/rocm')
assert prefix['Source']=='/dev/shm/rkayaith-mi355prep-20261207/rocm' and not prefix['RW']
assert shutil.disk_usage('/').free>=50*2**30
sp.run(['docker','exec',C,'bash','-c','set -e; source patches/env.sh; python drivers/disassemble_defaults.py'],check=True)
gpu={cmd:json.loads(sp.check_output(['amd-smi',cmd,'-g','6','--json'])) for cmd in ['static','metric']}
gpu['pci_bdf']='0000:e5:00.0';gpu['physical_gpu']=6
(W/'results/gpu-static.json').write_text(json.dumps(gpu,indent=2)+'\n')
sp.run(['docker','stop',C],check=True)
d=json.loads(sp.check_output(['docker','inspect',C]))[0];assert not d['State']['Running']
audit=dict(name=C,running=d['State']['Running'],image=d['Image'],labels=d['Config']['Labels'],mounts=d['Mounts'],devices=d['HostConfig']['Devices'],state=d['State'],root_free_bytes=shutil.disk_usage('/').free,utc=datetime.datetime.now(datetime.timezone.utc).isoformat())
assert audit['root_free_bytes']>=50*2**30
(W/'results/final-stop-audit.json').write_text(json.dumps(audit,indent=2)+'\n')
print('TASK_FINALIZED',flush=True)
