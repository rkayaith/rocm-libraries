# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Stop the exact labeled task container after its GPU batches finish."""
from pathlib import Path
import subprocess as sp, json, sys, shutil, datetime
W=Path(__file__).resolve().parents[1]
gpu=int(sys.argv[1]); assert gpu in [0,2,6,7]
C=f'rkayaith-aiter-custom-hipblaslt-image-proto-fullci-specfirst{gpu}'
assert f'GPU_BATCH_COMPLETE {gpu}' in (W/f'results/run-gpu{gpu}.log').read_text()
c=json.loads(sp.check_output(['docker','inspect',C]))[0]
assert c['Config']['Labels']['task']=='round8/specfirst'
sp.run(['docker','exec','-e',f'SPECFIRST_GPU={gpu}',C,'bash','-c','source patches/env.sh; python drivers/disassemble_defaults.py'],check=True)
sp.run(['docker','stop',C],check=True)
after=json.loads(sp.check_output(['docker','inspect',C]))[0]
assert not after['State']['Running']
d=dict(time_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),container=C,container_stopped=True,physical_gpu=gpu,image=after['Image'],root_free_bytes=shutil.disk_usage('/').free,shared_rocm_prefix_preserved=Path('/dev/shm/rkayaith-mi355prep-20261207/rocm').is_dir())
(W/'results/final-stop-audit.json').write_text(json.dumps(d,indent=2)+'\n')
print('CONTAINER_STOPPED',gpu,flush=True)
