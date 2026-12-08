# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,subprocess as sp,os,time,shutil
W=Path(__file__).resolve().parents[1];os.chdir(W);C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-s4w1x2'
c=json.loads(sp.check_output(['docker','inspect',C]))[0];assert c['Config']['Labels']['task']=='round8/s4w1x2'
for r in json.loads((W/'specs/chain-manifest.json').read_text()):
 while True:
  assert shutil.disk_usage('/').free>=50*2**30
  busy=int(Path('/sys/bus/pci/devices/0000:f5:00.0/gpu_busy_percent').read_text());qs=json.loads(sp.check_output(['amd-smi','process','-g','7','--json']));procs=[p['process_info'] for g in qs for p in g.get('process_list',[]) if isinstance(p.get('process_info'),dict)]
  if busy==0 and all(p['memory_usage']['vram_mem']['value']==0 for p in procs):break
  time.sleep(5)
 env=dict(ASMLAB_T=32,ASMLAB_H1=r['K'],ASMLAB_H2=r['M'],RT_XROT=1,RT_SLOTS=4,RT_REPEAT=2,RT_BUS='f5');cmd=['docker','exec']+sum((['-e',k+'='+str(v)] for k,v in env.items()),[])+[C,'bash','-c','source patches/env.sh; exec "$@"','quick']
 cap=f"results/cap/hipbmm-{r['shape']}"
 if sp.run(['docker','exec',C,'test','-d',cap+'/caps']).returncode:
  with open(W/f"results/quick-capture-{r['M']}.log",'w') as f:sp.run(cmd+['bash','patches/capture.sh',cap,'hipbmm'],stdout=f,stderr=sp.STDOUT,check=True)
 args=['python','patches/rt.py','check',cap,'--out',f"results/quick-{r['M']}.json",'--quick']+sum((['--v',v['spec']] for v in r['variants']),[])
 with open(W/f"results/quick-{r['M']}.log",'w') as f:q=sp.run(cmd+args,stdout=f,stderr=sp.STDOUT)
 print('QUICK',r['M'],q.returncode,flush=True)
 if q.returncode:break
 d=json.loads((W/f"results/quick-{r['M']}.json").read_text());print({k:v['ok'] for k,v in d['check'].items()},flush=True)
