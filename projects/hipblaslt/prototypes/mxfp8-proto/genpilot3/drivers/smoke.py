# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,subprocess as sp,time,shutil
W=Path(__file__).resolve().parents[1];C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-genpilot3';b=Path('/sys/bus/pci/devices/0000:f5:00.0');d=json.loads(sp.check_output(['docker','inspect',C]))[0]
assert d['Config']['Labels']['task']=='round8/genpilot3'
assert next(m for m in d['Mounts'] if m['Destination']=='/workspace')['Source']==str(W)
while True:
 assert shutil.disk_usage('/').free>=50*2**30
 p=json.loads(sp.check_output(['amd-smi','process','-g','7','--json']))
 foreign=[q['process_info'] for g in p for q in g['process_list'] if isinstance(q['process_info'],dict) and q['process_info']['memory_usage']['vram_mem']['value']>0]
 if not foreign and int((b/'gpu_busy_percent').read_text())==0 and int((b/'mem_info_vram_used').read_text())<400000000:break
 time.sleep(5)
(W/'results/pre-smoke-idle.json').write_text(json.dumps(dict(processes=p,busy=int((b/'gpu_busy_percent').read_text()),vram=int((b/'mem_info_vram_used').read_text())),indent=2)+'\n')
with (W/'results/smoke.log').open('w') as f:sp.run(['docker','exec',C,'bash','-c','source patches/env.sh; python patches/smoke_torch.py; python patches/smoke_aiter.py'],stdout=f,stderr=sp.STDOUT,check=True)
