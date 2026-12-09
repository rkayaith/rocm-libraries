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

r=rows[0];sh=r['shape'];variants=r['variants'];cap='results/cap/hipbmm-'+sh
base=dict(RT_SCOPE='finalchk2',ASMLAB_T=r['N'],ASMLAB_H1=r['K'],ASMLAB_H2=r['M'],RT_XROT=1,RT_SLOTS=r['slots'],RT_BUS=BUS,RT_REPEAT=20)
if sp.run(['docker','exec',C,'test','-d',cap+'/caps']).returncode:
 wait_idle();ret,_=invoke(['bash','patches/capture.sh',cap,'hipbmm'],base,'results/extended-capture.log');assert ret==0
for name,order,concurrent,rounds_,stress_,stride_,offset_,endpoints in [
 ('chain-forward','forward',False,60,3000,1,0,False),
 ('chain-reverse','reverse',False,60,3000,25,13,False),
 ('chain-random-load','random',True,60,3000,7,13,False),
 ('endpoints-random','random',False,300,50000,7,13,True),
 ('endpoints-reverse-load','reverse',True,300,50000,25,13,True)]:
 vs=[v for v in variants if not endpoints or v['label'] in ['epilogue_overlap','direct_terminal','previous_final','nt2048-r1-2048_5120_1152_nt']]
 if name=='chain-reverse':vs=list(reversed(vs))
 out='results/extended-'+name+'.json'
 if (W/out).exists():
  print('RETAIN_EXISTING',name,flush=True);continue
 env=dict(base,RT_CHECK_ROUNDS=rounds_,RT_SLOT_ORDER=order,RT_STRESS=stress_,RT_STRESS_STRIDE=stride_,RT_STRESS_OFFSET=offset_)
 if concurrent:env['RT_CONCURRENT_LOAD']=1
 before=wait_idle();ret,ss=invoke(['python','patches/rt.py','check',cap,'--out',out,*sum((['--v',v['spec']] for v in vs),[])],env,out.replace('.json','.log'));after=wait_idle();ss=[before,*ss,after];foreign={};vmax=0
 for snap in ss:
  for q in snap['procs']:
   if not q['ours']:vmax=max(vmax,q['vram']);foreign.setdefault(q['pid'],[]).append(q['gfx_ns'])
 growth=max([max(v)-min(v) for v in foreign.values()] or [0]);gate=dict(returncode=ret,foreign_vram_max=vmax,foreign_gfx_ns_growth=growth,pass_=ret==0 and vmax==0 and growth==0)
 if ret==0:
  d=json.loads((W/out).read_text());gate['pass_'] &= all(v['ok'] and v['deterministic'] and v.get('stress_mismatches')==0 for v in d['check'].values())
 (W/out.replace('.json','-gate.json')).write_text(json.dumps(gate,indent=2)+'\n')
 (W/out.replace('.json','-samples.jsonl')).write_text(''.join(json.dumps(q)+'\n' for q in ss))
 print('EXTENDED_DONE',name,gate,flush=True)
 with (W/'STATUS.md').open('a') as f:f.write(name+': '+json.dumps(gate)+'\n')
 if not gate['pass_']:print('RETAINED_FAILURE',name,flush=True)
print('EXTENDED_BATCH_DONE',flush=True)
