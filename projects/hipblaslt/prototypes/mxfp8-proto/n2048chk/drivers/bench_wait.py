# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Sequential host-side batches with full rotation, exact bytes, three paired orders, and activity gates."""
from pathlib import Path
import json,os,subprocess as sp,time,shutil,statistics as st,sys
W=Path(__file__).resolve().parents[1];os.chdir(W)
GPU=int(os.environ['SPECFIRST_GPU']); assert GPU == 7; BUS={5:'95',6:'e5',7:'f5'}[GPU]; C=f'rkayaith-aiter-custom-hipblaslt-image-proto-fullci-n2048chk-gpu{GPU}'; B=Path(f'/sys/bus/pci/devices/0000:{BUS}:00.0'); OWN=set()
c=json.loads(sp.check_output(['docker','inspect',C]))[0];assert c['Config']['Labels']['task']==f'round8/n2048chk/gpu{GPU}'
manifest_path=sys.argv[1] if len(sys.argv)>1 else 'specs/manifest.json'
if manifest_path.endswith('chain-manifest.json'):
 gate=W/'results/experiment-preparation-required.pid'
 if gate.exists():
  while (Path('/proc')/gate.read_text().strip()).exists():time.sleep(5)
  assert 'EXPERIMENTS_PREPARED' in (W/'results/prepare-experiments-final.log').read_text(),'quoted-experiment source preparation failed'
rows=json.loads((W/manifest_path).read_text())
(W/'results/idle').mkdir(parents=True,exist_ok=True);(W/'results/validation').mkdir(parents=True,exist_ok=True)
def disk():
 from datetime import datetime
 if datetime.now().astimezone() >= datetime.fromisoformat(os.environ['SPECFIRST_DEADLINE']): raise RuntimeError('GPU authorization expired')
 free=shutil.disk_usage('/').free
 if free<50*2**30:raise RuntimeError('PAUSED: root below 50 GiB: '+str(free))
def snapshot():
 d=json.loads(sp.check_output(['amd-smi','process','-g',str(GPU),'--json']));OWN.update(int(x) for x in sp.check_output(['docker','top',C,'-eo','pid'],text=True).split()[1:]);p=[]
 for g in d:
  for r in g.get('process_list',[]):
   q=r.get('process_info')
   if isinstance(q,dict):p.append(dict(pid=q['pid'],ours=q['pid'] in OWN,vram=q['memory_usage']['vram_mem']['value'],gfx_ns=q['usage']['gfx']['value']))
 return dict(t=time.time(),busy=int((B/'gpu_busy_percent').read_text()),vram=int((B/'mem_info_vram_used').read_text()),procs=p)
def idle(s):return s['busy']==0 and s['vram']<400000000 and all(q['vram']==0 for q in s['procs'] if not q['ours'])
def wait_idle():
 while True:
  disk();s=snapshot()
  if idle(s):return s
  time.sleep(5)
def invoke(args,env,log):
 cmd=['docker','exec']+sum((['-e',k+'='+str(v)] for k,v in env.items()),[])+[C,'bash','-c','source patches/env.sh; exec "$@"','batch',*args]
 with open(W/log,'w') as f:
  p=sp.Popen(cmd,stdout=f,stderr=sp.STDOUT);(W/'results/owned-batch-child-pid.txt').write_text(str(p.pid)+'\n');ss=[]
  while p.poll() is None:ss.append(snapshot());time.sleep(1)
 return p.returncode,ss
def record_matches(d,variants):
 return all(v['spec'] in d.get('argv',[]) and (v['spec'].split('=')[1].split(':')[1]=='prod' or not v.get('sha256') or d.get('variants',{}).get(v['label'],{}).get('source_sha256')==v['sha256']) for v in variants)


while (Path('/proc')/'3912273').exists(): time.sleep(5)
for name in ['forward','reverse','random-load']:
 d=json.loads((W/f'results/extended-scale-{name}.json').read_text());g=json.loads((W/f'results/extended-scale-{name}-gate.json').read_text())
 assert g['returncode']==0 and g['foreign_vram_max']==0 and g['foreign_gfx_ns_growth']==0
 for n,q in d['check'].items():
  if n.endswith('sa_regular'): assert q['ok'] and q['deterministic'] and q['stress_mismatches']==0,(name,n,q)
wait_idle();ret,_=invoke(['python','drivers/scan_manifest.py','specs/safe-manifest.json'],{},'results/safe-static.log');assert ret==0
sp.run([sys.executable,'drivers/batch.py','specs/safe-manifest.json'],check=True)
