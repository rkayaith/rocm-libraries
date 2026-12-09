# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Host worker, exclusively on one assigned physical GPU and task-owned container."""
from pathlib import Path
import json,os,sys,subprocess as sp,time,shutil,statistics,math,hashlib,collections
R=Path('/dev/shm/rkayaith-smalltile-20261209');A=R/'workspace';g=int(sys.argv[1]);rec=json.loads((A/'results'/f'gpu{g}-resource.json').read_text());W=Path(rec['workspace']);C=rec['container'];B=Path('/sys/bus/pci/devices')/rec['bdf'];os.chdir(W)
audit=json.loads(sp.check_output(['docker','inspect',C]))[0];assert audit['Config']['Labels']['task']=='round8/smalltile';assert str(W) in [x['Source'] for x in audit['Mounts']]
shapes={3:[(4096,32,1280),(4096,128,1280)],5:[(1152,32,5120),(1792,32,5120)],6:[(5120,32,2048),(8192,32,1280)]}[g]
OWN=set()
def snapshot():
 OWN.update(int(x) for x in sp.check_output(['docker','top',C,'-eo','pid'],text=True).split()[1:]);p=[]
 for d in json.loads(sp.check_output(['amd-smi','process','-g',str(g),'--json'])):
  for x in d.get('process_list',[]):
   q=x.get('process_info')
   if isinstance(q,dict):p.append(dict(pid=q['pid'],ours=q['pid'] in OWN,vram=q['memory_usage']['vram_mem']['value'],gfx_ns=q['usage']['gfx']['value']))
 return dict(t=time.time(),busy=int((B/'gpu_busy_percent').read_text()),vram=int((B/'mem_info_vram_used').read_text()),procs=p)
def idle():
 while True:
  assert time.time()<1796794200,'authorization expired' # 2026-12-09 05:30 UTC
  assert shutil.disk_usage('/').free>=50*2**30
  s=snapshot()
  if s['busy']==0 and s['vram']<400000000 and all(x['vram']==0 for x in s['procs'] if not x['ours']):return s
  time.sleep(5)
def invoke(args,env,out):
 before=idle();ss=[before];cmd=['docker','exec']+sum((['-e',k+'='+str(v)] for k,v in env.items()),[])+[C,'bash','-c','source patches/env.sh; exec "$@"','smalltile',*args]
 log=W/out;log.parent.mkdir(parents=True,exist_ok=True)
 with log.open('w') as f:
  p=sp.Popen(cmd,stdout=f,stderr=sp.STDOUT)
  while p.poll() is None:ss.append(snapshot());time.sleep(1)
 time.sleep(1);ss.append(idle());foreign=collections.defaultdict(list);vmax=0
 for s in ss:
  for x in s['procs']:
   if not x['ours']:vmax=max(vmax,x['vram']);foreign[x['pid']].append(x['gfx_ns'])
 growth=max([max(v)-min(v) for v in foreign.values()] or [0]);gate=dict(rc=p.returncode,foreign_vram=vmax,foreign_gfx_growth=growth,pass_=p.returncode==0 and vmax==0 and growth==0,samples=ss)
 (log.with_suffix('.gate.json')).write_text(json.dumps(gate,indent=2)+'\n');return p.returncode,gate

def source_spec(x):
 M,N,K=x['M'],x['N'],x['K'];mt0,mt1=x['tile'];du=x['DepthU'];grid={1152:36,1792:56,4096:128,8192:256,5120:160}[M]
 if N==128:grid=256
 # Keep the tuned row's split ratio for K=5120, never silently make every tile data-parallel.
 if K==5120:grid*=max(1,(32//mt0)*(32//mt1))
 source='/sweep/'+x['source'];block=x['resolved']['NumThreads'];dp=x['data_parallel']
 if dp:grid=(M//mt0)*(N//mt1);opt=f'block={block},info0=1,nosk=1'
 else:opt=f'block={block},info0=0,sk={M}/{N}/{K}/{mt0}/{mt1}/{du}/{1 if K==5120 else 0}'
 return f"{x['id']}=plain:{source}:{grid}:0x40010001:{opt}"

for M,N,K in shapes:
 tag=f'{M}_{N}_{K}'
 while True:
  p=A/'results/generation.json'
  if p.exists():
   try:gen=json.loads(p.read_text())
   except json.JSONDecodeError:time.sleep(2);continue
   allrows=[x for x in gen if (x['M'],x['N'],x['K'])==(M,N,K)]
   # Shape is finished when the next sorted shape starts or the generator announces completion.
   complete=allrows and (any((x['M'],x['N'],x['K'])>(M,N,K) for x in gen) or 'GENERATION_DONE' in (A/'results/generate-fixed-lsu.log').read_text())
   if complete:break
  time.sleep(5)
 env=dict(ASMLAB_T=N,ASMLAB_H1=K,ASMLAB_H2=M,RT_XROT=1,RT_SLOTS=max(4,math.ceil(400*2**20/(M*K+N*K))),RT_BUS=rec['bdf'][5:7],RT_REPEAT=2,HSA_COREDUMP_PATTERN='/venv/cores/gpucore.%p.gpu')
 cap=f'results/cap/hipbmm-{N}_{K}_{M}'
 if sp.run(['docker','exec',C,'test','-d',cap+'/caps']).returncode:
  partial=R/f'gpu{g}'/'venv/captures'/f'hipbmm-{N}_{K}_{M}'
  if partial.exists():shutil.rmtree(partial)
  rc,gate=invoke(['bash','patches/capture.sh',cap,'hipbmm'],env,f'results/{tag}-capture.log');assert rc==0,'capture failed'
 accepted=[x for x in allrows if x.get('valid') and x.get('assembly_rc')==0]
 # Identical generated sources are measured once; all requested configs retain an explicit mapping.
 unique={};aliases={}
 for x in accepted:
  key=x['source_sha256'];aliases[x['id']]=unique.setdefault(key,x)['id']
 jobs=list(unique.values());screen=[]
 for i in range(0,len(jobs),6):
  group=jobs[i:i+6];specs=sum((['--v',source_spec(x)] for x in group),[]);dest=f'results/{tag}-screen-{i//6}.json'
  if (W/dest).exists() and (W/dest.replace('.json','.gate.json')).exists() and json.loads((W/dest.replace('.json','.gate.json')).read_text())['pass_']:
   rc=0;gate=dict(pass_=True)
  else:rc,gate=invoke(['python','patches/rt.py','time',cap,'--quick','--out',dest,*specs],env,dest.replace('.json','.log'))
  if rc==0 and gate['pass_']:
   d=json.loads((W/dest).read_text());screen.append(dict(file=dest,gate=True,data=d))
  else:
   # Preserve failures without losing evidence for the other accepted configurations.
   for x in group:
    dest1=f"results/{tag}-screen-single-{x['id']}.json";rc1,gate1=invoke(['python','patches/rt.py','time',cap,'--quick','--out',dest1,'--v',source_spec(x)],env,dest1.replace('.json','.log'))
    screen.append(dict(file=dest1,gate=gate1['pass_'],rc=rc1,data=json.loads((W/dest1).read_text()) if (W/dest1).exists() else None,id=x['id']))
  print('SCREEN_BATCH',g,tag,i,len(jobs),flush=True)
 (W/'results'/f'{tag}-screen-summary.json').write_text(json.dumps(dict(shape=[M,N,K],aliases=aliases,screen=screen),indent=2)+'\n')
 times={label:v['median_us'] for s in screen if s['gate'] and s.get('data') for label,v in s['data'].get('timing',{}).items() if label!='flydsl'}
 bytile=collections.defaultdict(list)
 for x in jobs:
  if x['id'] in times:bytile[tuple(x['tile'])].append(x)
 selected=[]
 for tile,xs in bytile.items():selected+=sorted(xs,key=lambda x:times[x['id']])[:3]
 comps=next(x for x in json.loads((A/'specs/comparators.json').read_text()) if (x['M'],x['N'],x['K'])==(M,N,K))
 variants=[dict(label=x['id'],spec=source_spec(x),sha256=x['source_sha256']) for x in selected]+comps['variants']
 slots=max(4,math.ceil(400*2**20/(M*K+N*K)))
 manifest=[dict(id=tag,shape=f'{N}_{K}_{M}',M=M,N=N,K=K,slots=slots,variants=[dict(label='prod',spec='prod=plain:prod:0:0')]+variants)]
 (W/'specs'/f'{tag}-finalists.json').write_text(json.dumps(manifest,indent=2)+'\n')
 (W/'results'/f'{tag}-selection.json').write_text(json.dumps(dict(shape=[M,N,K],screen_us=times,selected=selected,slots=slots,rotation_bytes=slots*(M*K+N*K)),indent=2)+'\n')
 print('SELECTED',tag,len(selected),flush=True)
 if selected:
  run=sp.run(['python3',str(A/'drivers/full.py'),str(g),str(W/'specs'/f'{tag}-finalists.json')]);assert run.returncode==0,'full validation/paired run failed'
 print('SHAPE_DONE',tag,flush=True)
print('WORKER_DONE',g,flush=True)
