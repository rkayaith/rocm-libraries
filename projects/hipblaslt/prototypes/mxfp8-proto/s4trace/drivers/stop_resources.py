# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Stop only the task container after completed GPU work and record final resources."""
from pathlib import Path
import json, subprocess as sp, datetime as dt, shutil, fcntl
w=Path(__file__).resolve().parents[1]
c='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-s4trace'
with (w/'results/gpu-execution.lock').open('a') as lock:
 fcntl.flock(lock.fileno(),fcntl.LOCK_EX)
 d=json.loads(sp.check_output(['docker','inspect',c]))[0]
 assert d['Config']['Labels']['task']=='round8/s4trace'
 assert 'BATCH_DONE 1' in (w/'results/output-policy-batch.log').read_text()
 r=json.loads((w/'specs/final-manifest.json').read_text())[0]
 assert len(list((w/'results').glob(r['id']+'-long-r?.json'))) in (3,6)
 profile=json.loads((w/'specs/final-profile-manifest.json').read_text())
 final=next(v for v in r['variants'] if v['label']==r['final'])
 assert profile==final
 assert all((w/f'results/profile-archives/{name}').is_file() for name in ['final-att-eight.tar.gz','final-att-flydsl.tar.gz','final-tile-alignment.tar.gz'])
 sp.run(['docker','stop',c],check=True)
 d=json.loads(sp.check_output(['docker','inspect',c]))[0]
 assert not d['State']['Running']
 b=Path('/sys/bus/pci/devices/0000:e5:00.0')
 state=dict(container=c,container_stopped=True,stopped_at=dt.datetime.now(dt.timezone.utc).isoformat(),physical_gpu=6,bdf='0000:e5:00.0',busy_percent=int((b/'gpu_busy_percent').read_text()),vram_bytes=int((b/'mem_info_vram_used').read_text()),root_free_bytes=shutil.disk_usage('/').free,retained_tmpfs='/dev/shm/rkayaith-s4trace-20261208',final_run_set=r['id'],authorization_end='2026-12-09T05:30Z')
 assert state['root_free_bytes']>=50*2**30
 (w/'results/resource-state.json').write_text(json.dumps(state,indent=2)+'\n')
print('TASK_CONTAINER_STOPPED',state,flush=True)
