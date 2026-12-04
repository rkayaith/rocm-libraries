# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Host-side sequential gated timing: 3 paired orders per shape, exact coverage slots."""
import json, os, subprocess as sp, time, sys
from pathlib import Path
W=Path(__file__).resolve().parents[1]; os.chdir(W)
C='rkayaith-aiter-custom-hipblaslt-image-proto-r7-nt2048'
c=json.loads(sp.check_output(['docker','inspect',C]))[0]
assert c['Config']['Labels']['task_root']==str(W)
assert next(m for m in c['Mounts'] if m['Destination']=='/workspace')['Source']==str(W)
B=Path('/sys/bus/pci/devices/0000:98:00.0')
rows=json.loads((W/'specs/manifest.json').read_text())
rows.sort(key=lambda r:(r['N']<=32,r['N'],r['M']))
orders=[['prod','ours','plain','nt','sc1','fbest','flydsl'],['plain','sc1','fbest','flydsl','nt','ours','prod'],['fbest','nt','flydsl','prod','sc1','ours','plain']]
extra='--extra' in sys.argv; long='--long' in sys.argv
requested=[x for x in sys.argv[1:] if x not in ('--extra','--long')]
if not requested: rows=[r for r in rows if r['N']>32]
else: rows=[r for r in rows if r['shape'] in requested]
if extra: orders=[['sc1','flydsl','prod','ours','plain','nt','fbest'],['prod','nt','fbest','ours','sc1','plain','flydsl'],['fbest','ours','plain','sc1','prod','flydsl','nt']]
(W/'results/idle').mkdir(parents=True,exist_ok=True)
OWN_PIDS=set()
def snapshot():
    p=sp.run(['amd-smi','process','-g','5','--json'],capture_output=True,text=True,check=True)
    d=json.loads(p.stdout); OWN_PIDS.update(int(x) for x in sp.run(['docker','top',C,'-eo','pid'],capture_output=True,text=True,check=True).stdout.split()[1:]); ours=OWN_PIDS; out=[]
    for g in d:
        for r in g.get('process_list',[]):
            p=r.get('process_info')
            if isinstance(p,dict):out.append(dict(pid=p['pid'],ours=p['pid'] in ours,vram=p['memory_usage']['vram_mem']['value'],gfx_ns=p['usage']['gfx']['value']))
    return dict(t=time.time(),busy=int((B/'gpu_busy_percent').read_text()),vram=int((B/'mem_info_vram_used').read_text()),procs=out)
def idle(s):return s['busy']==0 and s['vram']<400000000 and all(p['vram']==0 for p in s['procs'] if not p['ours'])
def checkgate(ss):
    foreign={}; vmax=0
    for s in ss:
        for p in s['procs']:
            if p['ours']:continue
            vmax=max(vmax,p['vram']); foreign.setdefault(p['pid'],[]).append(p['gfx_ns'])
    growth=max([max(v)-min(v) for v in foreign.values()] or [0])
    return dict(samples=len(ss),foreign_pids=len(foreign),foreign_vram_max=vmax,foreign_gfx_ns_growth=growth,pass_=idle(ss[0]) and idle(ss[-1]) and vmax==0 and growth==0)
for r in rows:
    sh=r['shape']; prev=[]
    window_num=r.get('window_num',150 if long else 30)
    if long and (r['M']==25600 or r.get('sustained_required')):
        r['window_method']='sustained3s'
        latest=json.loads((W/'specs/manifest.json').read_text())
        for item in latest:
            if item['shape']==sh:item['window_method']='sustained3s'
        (W/'specs/manifest.json').write_text(json.dumps(latest,indent=2)+'\n')
    if long and r.get('window_method')!='sustained3s':
        short=r.get('short_window',{});fast=min(short.get('ours',r.get('retime48_ours',1)),short.get('fly_best',r.get('retime48_ours',1)))
        window_num=max(30,__import__('math').ceil(1200000/(10*r['slots']*fast)))
        latest=json.loads((W/'specs/manifest.json').read_text())
        for item in latest:
            if item['shape']==sh:item.update(window_num=window_num,window_method='window1s')
        (W/'specs/manifest.json').write_text(json.dumps(latest,indent=2)+'\n')
    timing_mode='sustained' # Conservative: all six shapes use 3-second windows, last 2 seconds measured.
    if extra:
        prev=[json.loads((W/f'results/r{i}-{sh}.json').read_text())['timing']['flydsl']['median_us'] for i in (1,2,3)]
    for i,core in enumerate(orders,4 if extra else 1):
        tag=f'r{i}-{sh}'; out=W/f'results/{tag}.json'; gatefile=W/f'results/idle/{tag}-gate.json'
        if out.exists() and gatefile.exists() and json.loads(gatefile.read_text()).get('pass_'):
            prev.append(json.loads(out.read_text())['timing']['flydsl']['median_us']); print('RESUME',tag,flush=True); continue
        order=[]
        for name in core:order.extend(['sacL','prod','sacR'] if name=='prod' else [name])
        for attempt in range(1,21):
            before=snapshot()
            if not idle(before):print('WAIT idle',tag,before['busy'],before['vram'],flush=True);time.sleep(10);continue
            rest=r['ours_spec'].split('=',1)[1]
            args=['--num',str(window_num),'--v','prod=plain:prod:0:0','--v','sacL='+rest,'--v','sacR='+rest,'--v',r['ours_spec']]
            for policy in ['plain','nt','sc1']:
                tail=rest.split(':');tail[1]=f'kernels/{sh}-{policy}.s';args+=['--v',policy+'='+':'.join(tail)]
            if r['fly_best_config']:args+=['--flyk','fbest='+r['fly_best_config']]
            else:
                # Explicitly duplicate the tuned call with an independent label if no named neighbour exists.
                order=[n for n in order if n!='fbest']
            for j,config in enumerate(r.get('fly_extra_candidates',[]),1):
                label=f'fextra{j}';args+=['--flyk',label+'='+config]
                if label not in order:order.insert(order.index('fbest')+j,label)
            cmd=['docker','exec','-e','RT_XROT=1','-e',f"RT_SLOTS={r['slots']}",'-e','RT_PASSES=4','-e','RT_BUS=98','-e','RT_ORDER='+','.join(order),C,'bash','/workspace/patches/in.sh',sh,timing_mode,f'results/{tag}.json']+args
            ss=[before]
            with open(W/f'results/{tag}-attempt{attempt}.log','w') as log:
                proc=sp.Popen(cmd,stdout=log,stderr=sp.STDOUT)
                (W/'results/owned-bench-pid.txt').write_text(str(proc.pid)+'\n')
                while proc.poll() is None:ss.append(snapshot());time.sleep(2)
            time.sleep(4);ss.append(snapshot())
            for cooldown in range(15):
                if idle(ss[-1]):break
                time.sleep(2);ss.append(snapshot())
            g=checkgate(ss);g['returncode']=proc.returncode
            (W/f'results/idle/{tag}-attempt{attempt}.jsonl').write_text(''.join(json.dumps(s)+'\n' for s in ss))
            try:
                rr=json.loads(out.read_text()); ft=rr['timing']['flydsl']['median_us']; prior=__import__('statistics').median(prev) if prev else None
                drift=abs(ft/prior-1) if prior else 0;g['flydsl_drift']=drift;g['previous_paired_median']=prior
                g['pass_'] &= proc.returncode==0 and drift<=.02 and set(rr['timing'])==set(order)
                g['checks_ok']=all(isinstance(c,dict) and c.get('ok') for c in rr['check'].values());g['pass_'] &= g['checks_ok']
            except Exception as ex:g['pass_']=False;g['error']=repr(ex)
            gatefile.write_text(json.dumps(g,indent=2)+'\n')
            if g['pass_']:
                prev.append(ft);print('PASS',tag,'attempt',attempt,{k:round(v['median_us'],3) for k,v in rr['timing'].items()},'gate',g,flush=True);break
            print('DISCARD',tag,g,flush=True)
            if out.exists():out.rename(W/f'results/discard-{tag}-attempt{attempt}.json')
        else:raise RuntimeError('twenty unsuccessful gated attempts '+tag)
    if not extra:
        measured=[json.loads((W/f'results/r{i}-{sh}.json').read_text()) for i in (1,2,3)]
        spread=max(abs(h['timing']['sacL']['median_us']-h['timing']['sacR']['median_us']) for h in measured)
        if spread>1:
            print('EXTEND',sh,'identical-copy spread',spread,flush=True)
            with open(W/f'results/batch-extra-{sh}.log','a') as log:
                sp.run([sys.executable,str(Path(__file__).resolve()),'--extra',*(['--long'] if long else []),sh],stdout=log,stderr=sp.STDOUT,check=True)
        measured += [json.loads((W/f'results/r{i}-{sh}.json').read_text()) for i in (4,5,6) if (W/f'results/r{i}-{sh}.json').exists()]
        powermax=max(h['telemetry']['power_w']['max'] for h in measured)
        if powermax>=950 and not long:
            sp.run([sys.executable,str(W/'patches/longstage.py'),sh],check=True)
print('DONE',len(rows),'shapes',flush=True)
