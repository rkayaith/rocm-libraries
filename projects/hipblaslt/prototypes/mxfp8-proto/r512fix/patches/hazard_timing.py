# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Host-side sequential gated timing: 3 paired orders per shape, exact coverage slots."""
import json, os, subprocess as sp, time, sys
from pathlib import Path
W=Path(__file__).resolve().parents[1]; os.chdir(W)
C='rkayaith-aiter-custom-hipblaslt-image-proto-r7-r512fix'
B=Path('/sys/bus/pci/devices/0000:88:00.0')
import shutil, math
(W/'results/idle').mkdir(parents=True,exist_ok=True)
OWN_PIDS=set()
def snapshot():
    p=sp.run(['amd-smi','process','-g','4','--json'],capture_output=True,text=True,check=True)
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

for r in json.loads((W/'specs/hazard-finals.json').read_text()):
    sh=r['shape'];T,K,M=sh.split('_')
    orders=[['prod','fixed','frozen','fbest','flydsl'],['frozen','fixed','fbest','flydsl','prod'],['fbest','flydsl','prod','fixed','frozen']]
    if not r['fly_best_config']:orders=[[x for x in o if x!='fbest'] for o in orders]
    prev=[]
    for i,core in enumerate(orders,1):
        free=shutil.disk_usage('/').free
        print('DISK_FREE_GIB',round(free/2**30,2),flush=True)
        if free<100*2**30:print('PAUSED_DISK_LT_100_GIB',flush=True);raise SystemExit(75)
        tag=f'hazfinal-r{i}-{sh}'; out=W/f'results/{tag}.json';gatefile=W/f'results/idle/{tag}-gate.json'
        if out.exists() and gatefile.exists() and json.loads(gatefile.read_text()).get('pass_'):
            prev.append(json.loads(out.read_text())['timing']['flydsl']['median_us']);print('RESUME',tag,flush=True);continue
        order=[]
        for name in core:order.extend(['sacL','prod','sacR'] if name=='prod' else [name])
        for attempt in range(1,21):
            before=snapshot()
            if not idle(before):print('WAIT_IDLE',tag,before,flush=True);time.sleep(10);continue
            rest=r['spec'].split('=',1)[1]
            args=['--v','prod=plain:prod:0:0','--v','sacL='+rest,'--v','sacR='+rest,'--v',r['spec'],'--v',r['frozen_spec']]
            if r['fly_best_config']:args+=['--flyk','fbest='+r['fly_best_config']]
            for j,config in enumerate(r.get('fly_extra_candidates',[]),1):
                label=f'fextra{j}';args+=['--flyk',label+'='+config]
                if label not in order:order.insert(order.index('flydsl'),label)
            env=['-e','HIP_VISIBLE_DEVICES=0','-e','RT_PT_SEC=3','-e','RT_BUS=88','-e','RT_PASSES=2','-e','RT_ORDER='+','.join(order),'-e','RT_XROT=1','-e',f"RT_SLOTS={r['slots']}",'-e','RT_BITWISE_BASE=fixed=frozen']
            cmd=['docker','exec',*env,C,'bash','-c',f'export ASMLAB_T={T} ASMLAB_H1={K} ASMLAB_H2={M}; source asmlab/scripts/env.sh >/dev/null 2>&1; exec python3 patches/sustained.py ptime results/cap/hipbmm-{sh} --out results/{tag}.json'+' "$@"','timing',*args]
            ss=[before]
            with open(W/f'results/{tag}-attempt{attempt}.log','w') as log:
                proc=sp.Popen(cmd,stdout=log,stderr=sp.STDOUT);(W/'results/owned-timing-pid.txt').write_text(str(proc.pid)+'\n')
                while proc.poll() is None:ss.append(snapshot());time.sleep(2)
            time.sleep(3);ss.append(snapshot())
            for cooldown in range(15):
                if idle(ss[-1]):break
                time.sleep(2);ss.append(snapshot())
            g=checkgate(ss);g['returncode']=proc.returncode
            (W/f'results/idle/{tag}-attempt{attempt}.jsonl').write_text(''.join(json.dumps(s)+'\n' for s in ss))
            try:
                rr=json.loads(out.read_text());ft=rr['timing']['flydsl']['median_us'];prior=__import__('statistics').median(prev) if prev else None
                drift=abs(ft/prior-1) if prior else 0;g['flydsl_drift']=drift;g['previous_paired_median']=prior
                g['checks_ok']=all(c.get('ok') and c.get('deterministic') for c in rr['check'].values()) and rr['check']['fixed'].get('bitwise_equal_frozen',False)
                g['pass_'] &= proc.returncode==0 and drift<=.02 and set(rr['timing'])==set(order) and g['checks_ok']
                g['copy_spread_us']=abs(rr['timing']['sacL']['median_us']-rr['timing']['sacR']['median_us'])
                # A copy mismatch beyond the repeated-order noise is explicitly retained as a noise floor.
            except Exception as ex:g['pass_']=False;g['error']=repr(ex)
            gatefile.write_text(json.dumps(g,indent=2)+'\n')
            if g['pass_']:
                prev.append(ft);print('PASS',tag,'attempt',attempt,{k:round(v['median_us'],3) for k,v in rr['timing'].items()},'gate',g,flush=True);break
            print('DISCARD',tag,g,flush=True)
            if out.exists():out.rename(W/f'results/discard-{tag}-attempt{attempt}.json')
        else:raise RuntimeError('twenty unsuccessful gated attempts '+tag)
print('TIMING_FINISHED',flush=True)
