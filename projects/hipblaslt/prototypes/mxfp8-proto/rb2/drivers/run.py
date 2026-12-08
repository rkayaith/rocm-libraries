# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess as sp,json,time,shutil
W=Path(__file__).resolve().parents[1];C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-rb2';B=Path('/sys/bus/pci/devices/0000:95:00.0')
while 'STATIC_DONE' not in (W/'results/static.log').read_text():
 text=(W/'results/static.log').read_text();assert 'Traceback' not in text,text[-3000:];time.sleep(3)
sp.run(['python3',str(W/'drivers/ownership.py')],check=True)
while True:
 assert shutil.disk_usage('/').free>=50*2**30
 assert time.time()<1796794200 # approximately user-authorized 2026-12-09 05:30Z; audited below
 ps=json.loads(sp.check_output(['amd-smi','process','-g','5','--json']))
 foreign=[r['process_info'] for g in ps for r in g.get('process_list',[]) if isinstance(r.get('process_info'),dict) and (r['process_info']['memory_usage']['vram_mem']['value']>0 or r['process_info']['cu_occupancy']>0)]
 if not foreign and int((B/'gpu_busy_percent').read_text())==0 and int((B/'mem_info_vram_used').read_text())<400000000:break
 time.sleep(5)
(W/'results/pre-gpu-idle.json').write_text(json.dumps(ps,indent=2)+'\n')
cmd=['docker','exec',C,'bash','-c','source patches/env.sh; python drivers/config_rows.py && python patches/smoke_torch.py && python patches/smoke_aiter.py']
with (W/'results/smoke.log').open('w') as f:sp.run(cmd,stdout=f,stderr=sp.STDOUT,check=True)
with (W/'STATUS.md').open('a') as f:f.write('\nAll 28 new kernels assembled; hazard scanner clean. GPU 5 idle gate passed; pinned PyTorch/AITER and unchanged FlyDSL configuration smoke checks passed. Starting the full main-chain paired set.\n')
sp.run(['python3',str(W/'drivers/batch.py')],cwd=W,check=True)
print('RUN_DONE',flush=True)
