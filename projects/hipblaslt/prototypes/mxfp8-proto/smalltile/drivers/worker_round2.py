# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Host worker, exclusively on one assigned physical GPU and task-owned container."""
from pathlib import Path
import json,os,sys,subprocess as sp,time,shutil,statistics,math,hashlib,collections
R=Path('/dev/shm/rkayaith-smalltile-20261209');A=R/'workspace';g=int(sys.argv[1]);rec=json.loads((A/'results'/f'gpu{g}-resource.json').read_text());W=Path(rec['workspace']);C=rec['container'];B=Path('/sys/bus/pci/devices')/rec['bdf'];os.chdir(W)
audit=json.loads(sp.check_output(['docker','inspect',C]))[0];assert audit['Config']['Labels']['task']=='round8/smalltile';assert str(W) in [x['Source'] for x in audit['Mounts']]
assert g in [3,5]
shapes={3:[(4096,32,1280),(4096,128,1280),(8192,32,1280)],5:[(1152,32,5120),(1792,32,5120),(5120,32,2048)]}[g]
if len(sys.argv)>2 and sys.argv[2]=='--remaining-on-gpu5':
 assert g==5;shapes=[(4096,32,1280),(4096,128,1280),(8192,32,1280)]
if len(sys.argv)>2 and sys.argv[2]=='--all-short-gpu5':
 assert g==5;shapes=[(5120,32,2048),(4096,32,1280),(4096,128,1280),(8192,32,1280)]
OWN=set()
def snapshot():
 state=json.loads(sp.check_output(['amd-smi','process','-g',str(g),'--json']));OWN.update(int(x) for x in sp.check_output(['docker','top',C,'-eo','pid'],text=True).split()[1:]);p=[]
 for d in state:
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
 M,N,K=x['M'],x['N'],x['K'];a,b=x['tile'];du=x['DepthU'];block=x['resolved']['NumThreads'];label=x['id'];src='/sweep/'+x['source']
 if x.get('old_spec'):
  old=x['old_spec'];path=old.split(':')[1];return old.replace(old.split('=')[0]+'=',label+'=',1).replace(path,src)
 if x.get('launch_mode')=='DP-SK':
  grid=((M+a-1)//a)*((N+b-1)//b);opt=f'block={block},info0=0,sk={M}/{N}/{K}/{a}/{b}/{du}/0';return f'{label}=plain:{src}:{grid}:0x40010001:{opt}'
 if x['data_parallel']:grid=((M+a-1)//a)*((N+b-1)//b);opt=f'block={block},info0=1,nosk=1'
 else:grid=256;opt=f'block={block},info0=0,sk={M}/{N}/{K}/{a}/{b}/{du}/0'
 return f'{label}=plain:{src}:{grid}:0x40010001:{opt}'
old=json.loads((A/'specs/round2-old-finalists.json').read_text())
for M,N,K in shapes:
 if K!=5120:
  while not (A/'results/round2-padding-all-done').exists():time.sleep(5)
 gen=json.loads((A/'results/round2-padded-generation.json').read_text());lookup={x['id']:x for x in gen}
 tag=f'r2-{M}_{N}_{K}';slots=max(4,math.ceil(400*2**20/(M*K+N*K)));cap=f'results/cap/hipbmm-{N}_{K}_{M}'
 env=dict(ASMLAB_T=N,ASMLAB_H1=K,ASMLAB_H2=M,RT_XROT=1,RT_SLOTS=slots,RT_BUS=rec['bdf'][5:7],RT_REPEAT=2,HSA_COREDUMP_PATTERN='/venv/cores/gpucore.%p.gpu')
 if sp.run(['docker','exec',C,'test','-d',cap+'/caps']).returncode:
  rc,gate=invoke(['bash','patches/capture.sh',cap,'hipbmm'],env,f'results/{tag}-capture.log');assert rc==0 and gate['pass_']
 original=[]
 for item in old:
  if item['shape']!=[M,N,K]:continue
  for c in item['selected']:
   x=dict(lookup[c['id']]);x.update(old_spec=item['specs'][c['id']],id='old-'+c['id'],legacy_grid=K!=5120);original.append(x)
 screen=[];selected=[];jobs=[]
 if K!=5120:
  for c in gen:
   if [c['M'],c['N'],c['K']]!=[M,N,K] or c.get('assembly_rc')!=0:continue
   if c['tile']==[16,64]:continue
   x=dict(c);x['id']=c['id']+('-dp-grid' if c['data_parallel'] else '-sk256-grid');x['legacy_grid']=False;x['launch_mode']='DP-NOSK' if c['data_parallel'] else 'SK256';jobs.append(x)
  for x in list(jobs):
   if x['launch_mode']=='SK256':
    dp=dict(x);dp.update(id=x['id'].removesuffix('-sk256-grid')+'-dp-sk-grid',data_parallel=True,launch_mode='DP-SK');jobs.append(dp)
  for i in range(0,len(jobs),6):
   group=jobs[i:i+6];dest=f'results/{tag}-screen-{i//6}.json';specs=sum((['--v',source_spec(x)] for x in group),[])
   cached=W/dest;cached_gate=cached.with_suffix('.gate.json')
   if cached.exists() and cached_gate.exists() and json.loads(cached_gate.read_text()).get('pass_') and all(source_spec(x) in json.loads(cached.read_text()).get('argv',[]) for x in group):
    rc=0;gate=dict(pass_=True)
   else:rc,gate=invoke(['python','patches/rt.py','time',cap,'--quick','--out',dest,*specs],env,dest.replace('.json','.log'))
   if rc==0 and gate['pass_']:screen.append(dict(file=dest,gate=True,data=json.loads((W/dest).read_text())))
   else:
    for x in group:
     d=f"results/{tag}-single-{x['id']}.json";rc1,g1=invoke(['python','patches/rt.py','time',cap,'--quick','--out',d,'--v',source_spec(x)],env,d.replace('.json','.log'));screen.append(dict(id=x['id'],file=d,rc=rc1,gate=g1['pass_'],data=json.loads((W/d).read_text()) if (W/d).exists() else None))
   print('R2_SCREEN',g,tag,i,len(jobs),flush=True)
  times={label:v['median_us'] for s in screen if s['gate'] and s.get('data') for label,v in s['data'].get('timing',{}).items() if label!='flydsl'}
  bytile=collections.defaultdict(list)
  for x in jobs:
   if x['id'] in times:bytile[tuple(x['tile'])].append(x)
  for tile,xs in bytile.items():
   unique={}
   for x in sorted(xs,key=lambda x:times[x['id']]):unique.setdefault((x['source_sha256'],source_spec(x).split('=',1)[1]),x)
   selected+=list(unique.values())[:3]
 else:times={};selected=original;original=[]
 comps=next(x for x in json.loads((A/'specs/comparators.json').read_text()) if [x['M'],x['N'],x['K']]==[M,N,K]);finalists=selected+original
 variants=[dict(label=x['id'],spec=source_spec(x),sha256=x['source_sha256']) for x in finalists]+comps['variants']
 manifest=[dict(id=tag,shape=f'{N}_{K}_{M}',M=M,N=N,K=K,slots=slots,variants=[dict(label='prod',spec='prod=plain:prod:0:0')]+variants)]
 (W/'results'/f'{tag}-screen-summary.json').write_text(json.dumps(dict(shape=[M,N,K],jobs=jobs,screen=screen),indent=2)+'\n')
 (W/'results'/f'{tag}-selection.json').write_text(json.dumps(dict(shape=[M,N,K],selected=finalists,primary_ids=[x['id'] for x in selected],screen_us=times,slots=slots,rotation_bytes=slots*(M*K+N*K)),indent=2)+'\n')
 (W/'specs'/f'{tag}-finalists.json').write_text(json.dumps(manifest,indent=2)+'\n')
 print('R2_SELECTED',tag,len(selected),len(original),flush=True)
 run=sp.run(['python3',str(A/'drivers/full_round2.py'),str(g),str(W/'specs'/f'{tag}-finalists.json')]);assert run.returncode==0
 print('R2_SHAPE_DONE',tag,flush=True)
print('ROUND2_WORKER_DONE',g,flush=True)
