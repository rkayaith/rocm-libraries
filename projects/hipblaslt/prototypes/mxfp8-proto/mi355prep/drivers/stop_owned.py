# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Stop only the recorded owned container and retain a final resource audit."""
from pathlib import Path
import json,subprocess as sp,shutil,time
W=Path(__file__).resolve().parents[1]
C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-mi355prep'
expected='5b54880e26e5e79726ff25cd831c3318dca38b89209c2d945b7a69a01771b540'
inspect=lambda:json.loads(sp.check_output(['docker','inspect',C]))[0]
before=inspect()
assert before['Id']==expected
assert before['Config']['Labels']['task']=='round8/mi355prep'
assert before['Config']['Labels']['workspace']=='aiter-custom-hipblaslt-image'
assert 'BATCH_DONE 8' in (W/'results/batch.log').read_text()
sp.run(['docker','stop',C],check=True)
after=inspect();assert not after['State']['Running']
free=shutil.disk_usage('/').free;assert free>=50*2**30
B=Path('/sys/bus/pci/devices/0000:f5:00.0')
shared=['/dev/shm/rkayaith-mi355prep-20261207/'+p for p in ['rocm','env','venv/archives']]
assert all(Path(p).is_dir() for p in shared)
d=dict(pass_=True,timestamp_unix=time.time(),container=C,container_id=expected,labels=after['Config']['Labels'],before_state=before['State'],after_state=after['State'],root_free_bytes=free,root_floor_bytes=50*2**30,gpu7=dict(bdf='0000:f5:00.0',busy_percent=int((B/'gpu_busy_percent').read_text()),vram_bytes=int((B/'mem_info_vram_used').read_text()),processes=json.loads(sp.check_output(['amd-smi','process','-g','7','--json']))),preserved_shared_directories=shared,preserved_image=json.loads(sp.check_output(['docker','image','inspect','rkayaith-aiter-custom-hipblaslt-image-mi355prep-base:46930039836']))[0]['Id'])
(W/'results/final-stop-audit.json').write_text(json.dumps(d,indent=2)+'\n')
print('OWNED_CONTAINER_STOPPED',free,flush=True)
