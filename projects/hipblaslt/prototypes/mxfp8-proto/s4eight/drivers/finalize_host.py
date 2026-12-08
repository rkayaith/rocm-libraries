# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,subprocess as sp,time,shutil
w=Path(__file__).resolve().parents[1];c='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-s4large2';b=Path('/sys/bus/pci/devices/0000:f5:00.0')
assert any('BATCH_DONE 1' in p.read_text() for p in [w/'results/batch.log',w/'results/batch-resumed.log'] if p.exists())
while True:
 assert shutil.disk_usage('/').free>=50*2**30
 ss=json.loads(sp.check_output(['amd-smi','process','-g','7','--json']));ps=[p['process_info'] for g in ss for p in g.get('process_list',[]) if isinstance(p.get('process_info'),dict)]
 if int((b/'gpu_busy_percent').read_text())==0 and int((b/'mem_info_vram_used').read_text())<400000000 and all(p['memory_usage']['vram_mem']['value']==0 for p in ps):break
 time.sleep(5)
(w/'results/pre-occupancy-idle.json').write_text(json.dumps(ss,indent=2)+'\n')
sp.run(['docker','exec',c,'bash','-c','source patches/env.sh; python drivers/freeze.py && python patches/smoke_torch.py && python drivers/static.py && python drivers/static_tiles.py && python drivers/occupancy.py'],check=True)
# Stop only the task-owned container after the query, and retain evidence.
a=json.loads(sp.check_output(['docker','inspect',c]))[0];assert a['Config']['Labels']['task']=='round8/s4large2'
sp.run(['docker','stop',c],check=True);a=json.loads(sp.check_output(['docker','inspect',c]))[0]
(w/'results/final-stop-audit.json').write_text(json.dumps(dict(name=c,running=a['State']['Running'],root_free_bytes=shutil.disk_usage('/').free),indent=2)+'\n');print('FINALIZED')
