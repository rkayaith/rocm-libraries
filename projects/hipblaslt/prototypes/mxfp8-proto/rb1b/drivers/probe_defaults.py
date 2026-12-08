# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Sequential host-side batches with full rotation, exact bytes, three paired orders, and activity gates."""
from pathlib import Path
import json,os,subprocess as sp,time,shutil,statistics as st,sys
W=Path(__file__).resolve().parents[1];os.chdir(W)
C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-rb1b';B=Path('/sys/bus/pci/devices/0000:85:00.0');OWN=set()
c=json.loads(sp.check_output(['docker','inspect',C]))[0];assert c['Config']['Labels']['task']=='round8/rb1b'
manifest_path=sys.argv[1] if len(sys.argv)>1 else 'specs/status-manifest.json'
if manifest_path.endswith('chain-manifest.json'):
 gate=W/'results/experiment-preparation-required.pid'
 if gate.exists():
  while (Path('/proc')/gate.read_text().strip()).exists():time.sleep(5)
  assert 'EXPERIMENTS_PREPARED' in (W/'results/prepare-experiments-final.log').read_text(),'quoted-experiment source preparation failed'
rows=json.loads((W/manifest_path).read_text())
(W/'results/idle').mkdir(parents=True,exist_ok=True);(W/'results/validation').mkdir(parents=True,exist_ok=True)
def disk():
 free=shutil.disk_usage('/').free
 if free<50*2**30:raise RuntimeError('PAUSED: root below 50 GiB: '+str(free))
def snapshot():
 d=json.loads(sp.check_output(['amd-smi','process','-g','4','--json']));OWN.update(int(x) for x in sp.check_output(['docker','top',C,'-eo','pid'],text=True).split()[1:]);p=[]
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
for r in rows:
 disk();sh=r['shape'];tag=r.get('id',sh);env=dict(ASMLAB_T=r['N'],ASMLAB_H1=r['K'],ASMLAB_H2=r['M'],RT_XROT=1,RT_SLOTS=r['slots'],RT_BUS='85',RT_REPEAT=20,RT_STRESS=300,HSA_COREDUMP_PATTERN="/venv/casefix-cores/gpucore.%p.gpu")
 cap='results/cap/hipbmm-'+sh
 wait_idle()
 # Captures remain in this container's task-owned /venv tmpfs, so all 48 fit above the root-disk floor.
 test=sp.run(['docker','exec',C,'test','-d',cap+'/caps']).returncode
 if test:
  ret,_=invoke(['bash','patches/capture.sh',cap,'hipbmm'],env,f'results/capture-{sh}.log')
  if ret:raise RuntimeError('capture failed '+sh)
 variants=[v for v in r['variants'] if not v.get('not_remeasured')]
 specs=sum((['--v',v['spec']] for v in variants),[])
 base=['python','patches/rt.py','check',cap,'--out'];required={v['label'] for v in variants}|{'flydsl'}
 for mode in ['tail','head','negative']:
  out=f'results/validation/{tag}-{mode}.json'
  if (W/out).exists() and json.loads((W/out).read_text()).get('validation_pass') and record_matches(json.loads((W/out).read_text()),variants):continue
  wait_idle();e=dict(env,RT_SLOTS=4)
  if mode!='negative':e['RT_GUARD']='X,SX,W,SW:0'
  if mode=='head':e['RT_GUARD_HEAD']=1
  ret,_=invoke(base+[out]+specs+(['--negative'] if mode=='negative' else []),e,f'results/validation/{tag}-{mode}.log')
  if ret:raise RuntimeError('validation failed '+tag+' '+mode+'; see retained log')
  d=json.loads((W/out).read_text());checks=d['check'];assert set(checks)==required,(required,checks)
  ok=all(not v['ok'] for v in checks.values()) if mode=='negative' else all(v['ok'] and v['deterministic'] and v.get('stress_mismatches')==0 for v in checks.values())
  if not ok:raise RuntimeError('validation checks failed '+tag+' '+mode)
  d['validation_pass']=True;tmp=W/(out+'.accepted.tmp');tmp.write_text(json.dumps(d,indent=2)+'\n');tmp.replace(W/out)
 print('GENERATED_VALIDATED',tag,flush=True)
