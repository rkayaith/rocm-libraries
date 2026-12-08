# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,subprocess as sp,shutil,time
W=Path(__file__).resolve().parents[1];C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-rb1b';expected=json.loads((W/'results/container-audit.json').read_text())[0]['Id']
inspect=lambda:json.loads(sp.check_output(['docker','inspect',C]))[0]
before=inspect();assert before['Id']==expected and before['Config']['Labels']['task']=='round8/rb1b';assert before['Config']['Labels']['workspace']=='aiter-custom-hipblaslt-image'
assert 'BATCH_DONE 3' in (W/'results/batch-final.log').read_text();assert len(json.loads((W/'evidence/timed-sources.json').read_text()))>=61
sp.run(['docker','stop',C],check=True);after=inspect();assert not after['State']['Running'];free=shutil.disk_usage('/').free;assert free>=50*2**30;B=Path('/sys/bus/pci/devices/0000:85:00.0')
d=dict(container_stopped=True,timestamp_unix=time.time(),container=C,container_id=expected,labels=after['Config']['Labels'],root_free_bytes=free,physical_gpu=4,bdf='0000:85:00.0',busy_percent=int((B/'gpu_busy_percent').read_text()),vram_bytes=int((B/'mem_info_vram_used').read_text()),processes=json.loads(sp.check_output(['amd-smi','process','-g','4','--json'])))
(W/'results/final-stop-audit.json').write_text(json.dumps(d,indent=2)+'\n');print('OWNED_CONTAINER_STOPPED',free,flush=True)
