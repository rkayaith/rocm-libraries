# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Host activity gate for this task, the table-assigned physical GPU."""
import json,os,subprocess as sp,time,statistics as st,random,shutil
from pathlib import Path
W=Path(__file__).resolve().parents[1];os.chdir(W)
GPU=int(os.environ.get('CHAINCAP_GPU','6'))
BUS={4:'88',5:'98',6:'e8'}[GPU]
C='rkayaith-aiter-custom-hipblaslt-image-proto-r7-chaincap-b'+('-g'+str(GPU) if GPU!=6 else '')
B=Path('/sys/bus/pci/devices/0000:'+BUS+':00.0');OWN=set()
(W/'results/idle').mkdir(parents=True,exist_ok=True)
def snapshot():
 d=json.loads(sp.check_output(['amd-smi','process','-g',str(GPU),'--json'],text=True));OWN.update(int(x) for x in sp.check_output(['docker','top',C,'-eo','pid'],text=True).split()[1:]);ps=[]
 for g in d:
  for r in g.get('process_list',[]):
   p=r.get('process_info')
   if isinstance(p,dict):ps.append(dict(pid=p['pid'],ours=p['pid'] in OWN,vram=p['memory_usage']['vram_mem']['value'],gfx_ns=p['usage']['gfx']['value']))
 return dict(t=time.time(),busy=int((B/'gpu_busy_percent').read_text()),vram=int((B/'mem_info_vram_used').read_text()),procs=ps)
def idle(s):return s['busy']==0 and s['vram']<400000000 and all(p['vram']==0 for p in s['procs'] if not p['ours'])
def gate(ss):
 f={};vmax=0
 for s in ss:
  for p in s['procs']:
   if p['ours']:continue
   vmax=max(vmax,p['vram']);f.setdefault(p['pid'],[]).append(p['gfx_ns'])
 growth=max([max(v)-min(v) for v in f.values()] or [0]);return dict(gpu=GPU,bdf=str(B.name),container=C,samples=len(ss),foreign_pids=len(f),foreign_vram_max=vmax,foreign_gfx_ns_growth=growth,pass_=idle(ss[0]) and idle(ss[-1]) and vmax==0 and growth==0)
