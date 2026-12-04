# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Three GPU workers, one GPU per shape; unchanged retime48 timer and relaxed gate."""
import json,os,sys,time,shutil,subprocess as sp,statistics as st,math
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
W=Path(__file__).resolve().parents[1]; R=W.parent
rows=json.loads((W/'specs/manifest.json').read_text())
orders=[['prod','tuned','ours','fbest','flydsl'],['ours','fbest','flydsl','tuned','prod'],['fbest','tuned','flydsl','prod','ours'],['flydsl','prod','tuned','ours','fbest'],['prod','fbest','ours','tuned','flydsl'],['fbest','ours','prod','flydsl','tuned']]
(W/'results/idle').mkdir(parents=True,exist_ok=True)
def worker(gpu):
 C=f'rkayaith-aiter-custom-hipblaslt-image-proto-r7-tunedcol-g{gpu}';G=R/f'tunedcol-g{gpu}';bus={4:'88',5:'98',6:'e8'}[gpu];B=Path(f'/sys/bus/pci/devices/0000:{bus}:00.0');own=set()
 def snap():
  data=json.loads(sp.check_output(['amd-smi','process','-g',str(gpu),'--json'],text=True))
  own.update(int(x) for x in sp.check_output(['docker','top',C,'-eo','pid'],text=True).split()[1:]);ps=[]
  for group in data:
   for q in group.get('process_list',[]):
    p=q.get('process_info')
    if isinstance(p,dict):ps.append(dict(pid=p['pid'],ours=p['pid'] in own,vram=p['memory_usage']['vram_mem']['value'],gfx_ns=p['usage']['gfx']['value']))
  return dict(t=time.time(),busy=int((B/'gpu_busy_percent').read_text()),vram=int((B/'mem_info_vram_used').read_text()),procs=ps)
 def idle(s):return s['busy']==0 and s['vram']<450000000 and all(p['vram']==0 for p in s['procs'] if not p['ours'])
 def gate(ss):
  foreign={};vmax=0
  for s in ss:
   for p in s['procs']:
    if not p['ours']:vmax=max(vmax,p['vram']);foreign.setdefault(p['pid'],[]).append(p['gfx_ns'])
  growth=max([max(x)-min(x) for x in foreign.values()]or[0]);return dict(samples=len(ss),foreign_pids=len(foreign),foreign_vram_max=vmax,foreign_gfx_ns_growth=growth,pass_=idle(ss[0]) and idle(ss[-1]) and vmax==0 and growth==0)
 for r in [r for r in rows if r['gpu']==gpu]:
  sh=r['shape'];method=r.get('window_method','standard');mode='sustained' if method=='sustained3s' else 'time';num=r.get('window_num',30);prev=[];results=[]
  for i,core in enumerate(orders,1):
   if i>3 and max(abs(h['timing']['sacL']['median_us']-h['timing']['sacR']['median_us']) for h in results)<=1:break
   tag=f'r{i}-{sh}';out=W/f'results/{tag}.json';gf=W/f'results/idle/{tag}-gate.json'
   if out.exists() and gf.exists() and json.loads(gf.read_text()).get('pass_'):
    h=json.loads(out.read_text());results.append(h);prev.append(h['timing']['flydsl']['median_us']);continue
   order=[]
   for name in core:order.extend(['sacL','prod','sacR'] if name=='prod' else [name])
   args=['--num',str(num),'--v','prod=plain:prod:0:0','--v',r['tuned_spec'],'--v',r['ours_spec']]
   rest=r['ours_spec'].split('=',1)[1];args+=['--v','sacL='+rest,'--v','sacR='+rest]
   if r['fly_best_config']:args+=['--flyk','fbest='+r['fly_best_config']]
   else:order.remove('fbest')
   for j,config in enumerate(r.get('fly_extra_candidates',[]),1):
    label=f'fextra{j}';args+=['--flyk',label+'='+config];order.insert(order.index('fbest')+j,label)
   for attempt in range(1,41):
    free=shutil.disk_usage('/').free;assert free>=100*10**9,('PAUSE disk under 100 GB',free)
    before=snap()
    if not idle(before):print('WAIT',gpu,tag,before['busy'],before['vram'],flush=True);time.sleep(10);continue
    ss=[before];cmd=['docker','exec','-e','RT_XROT=1','-e',f"RT_SLOTS={r['slots']}",'-e','RT_PASSES=4','-e','RT_BUS='+bus,'-e','RT_ORDER='+','.join(order),C,'bash','/workspace/patches/in.sh',sh,mode,f'results/{tag}.json']+args
    (W/f'results/{tag}-command.json').write_text(json.dumps(cmd,indent=2)+'\n')
    with open(W/f'results/{tag}-attempt{attempt}.log','w') as log:
     proc=sp.Popen(cmd,stdout=log,stderr=sp.STDOUT)
     with open(W/'owned-workload-pids.jsonl','a') as pidlog:pidlog.write(json.dumps(dict(pid=proc.pid,gpu=gpu,tag=tag,time=time.time()))+'\n')
     while proc.poll() is None:ss.append(snap());time.sleep(2)
    time.sleep(4);ss.append(snap())
    for cooldown in range(15):
     if idle(ss[-1]):break
     time.sleep(2);ss.append(snap())
    g=gate(ss);g.update(returncode=proc.returncode,gpu=gpu,pci=f'0000:{bus}:00.0',free_bytes_before=free)
    (W/f'results/idle/{tag}-attempt{attempt}.jsonl').write_text(''.join(json.dumps(s)+'\n'for s in ss))
    try:
     h=json.loads((G/f'results/{tag}.json').read_text());ft=h['timing']['flydsl']['median_us'];prior=st.median(prev)if prev else None;drift=abs(ft/prior-1)if prior else 0
     g.update(flydsl_drift=drift,previous_paired_median=prior)
     g['checks_ok']=all(isinstance(c,dict)and c.get('ok')for c in h['check'].values())
     g['deterministic_tuned']=h['check']['tuned'].get('deterministic',False)
     g['pass_'] &=proc.returncode==0 and drift<=.02 and set(h['timing'])==set(order) and g['checks_ok'] and g['deterministic_tuned']
    except Exception as ex:g['pass_']=False;g['error']=repr(ex)
    if g['pass_'] and not results and mode=='time' and method=='standard' and h['telemetry']['power_w']['max']>=950:
     configs=[r.get('fly_tuned_config',''),r.get('fly_best_config','')]+r.get('fly_extra_candidates',[])
     eight=r.get('sustained_required') or any('8w_' in x or 'w4x2' in x or 'w2x4' in x for x in configs)
     if r['M']==25600 or eight:method='sustained3s';mode='sustained'
     else:
      method='window1s';num=max(30,math.ceil(1200000/(10*r['slots']*min(t['median_us']for t in h['timing'].values()))));args[1]=str(num)
     (W/f'results/superseded-short-{tag}.json').write_text(json.dumps(h,indent=2)+'\n')
     print('WINDOW_UPDATE',gpu,sh,method,num,flush=True);continue
    gf.write_text(json.dumps(g,indent=2)+'\n')
    if g['pass_']:
     h.update(gpu=gpu,pci=f'0000:{bus}:00.0',window_method=method);out.write_text(json.dumps(h,indent=2)+'\n');prev.append(ft);results.append(h)
     print('PASS',gpu,tag,{k:round(v['median_us'],3)for k,v in h['timing'].items()},flush=True);break
    print('DISCARD',gpu,tag,g,flush=True)
    if (G/f'results/{tag}.json').exists():shutil.copy2(G/f'results/{tag}.json',W/f'results/discard-{tag}-attempt{attempt}.json')
    if proc.returncode:raise RuntimeError(f'failed kernel validation or timing {tag}, inspect log')
   else:raise RuntimeError('40 unsuccessful gated attempts '+tag)
  print('SHAPE_DONE',sh,flush=True)
with ThreadPoolExecutor(max_workers=3)as pool:
 list(pool.map(worker,[4,5,6]))
print('DONE',len(rows),flush=True)
