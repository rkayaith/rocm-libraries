# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import os, sys, json, subprocess as sp, shutil, time
W=Path(__file__).resolve().parents[1];os.chdir(W);C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-genpilot3';b=Path('/sys/bus/pci/devices/0000:f5:00.0')
d=json.loads(sp.check_output(['docker','inspect',C]))[0];assert d['Config']['Labels']['task']=='round8/genpilot3'
while True:
 assert shutil.disk_usage('/').free>=50*2**30
 procs=json.loads(sp.check_output(['amd-smi','process','-g','7','--json']))
 p=[q['process_info'] for g in procs for q in g['process_list'] if isinstance(q['process_info'],dict)]
 if all(q['memory_usage']['vram_mem']['value']==0 for q in p) and int((b/'gpu_busy_percent').read_text())==0:break
 time.sleep(5)
(W/'results/quick-gate.json').write_text(json.dumps(procs,indent=2)+'\n')
r=json.loads((W/'specs/manifest.json').read_text())[0];v=next(v for v in r['variants'] if v['label']==(sys.argv[1] if len(sys.argv)>1 else 'preshuffle_serial'))
cmd=['docker','exec','-e','ASMLAB_T=32','-e','ASMLAB_H1=1280','-e','ASMLAB_H2=4096','-e','RT_SLOTS=4','-e','RT_REPEAT=20','-e','RT_STRESS=0','-e','RT_XROT=1','-e','RT_BUS=f5','-e','RT_DEBUG=1',C,'bash','-c','source patches/env.sh; exec python patches/rt.py check results/cap/hipbmm-32_1280_4096 --out results/quick.json --v "$1"','quick',v['spec']]
with (W/'results/quick.log').open('w') as f:sp.run(cmd,stdout=f,stderr=sp.STDOUT,check=True)
print(json.loads((W/'results/quick.json').read_text())['check'])
