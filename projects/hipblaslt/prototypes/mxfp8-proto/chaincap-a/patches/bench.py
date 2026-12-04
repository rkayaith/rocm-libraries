"""Sequential GPU5 gate and paired sustained timing for frozen case-study chains."""
import json, os, random, statistics, subprocess as sp, sys, time
from pathlib import Path
W=Path(__file__).resolve().parents[1]; os.chdir(W)
C='rkayaith-aiter-custom-hipblaslt-image-proto-r7-chaincap-a'
B=Path('/sys/bus/pci/devices/0000:98:00.0')
rows=json.loads((W/'specs/manifest-fixed.json').read_text())
if len(sys.argv)>1: rows=[r for r in rows if r['tag'] in sys.argv[1:]]
(W/'results/idle').mkdir(parents=True,exist_ok=True)
hazard_fixed={e['fixed']:e for e in json.loads((W/'specs/hazard-audit.json').read_text()) if 'fixed' in e}
def fixed_proof(h,r):
    for v in r['variants']:
        path=v.split(':')[1]
        if path not in hazard_fixed:continue
        c=h['check'].get(v.split('=',1)[0],{})
        if not (c.get('bitwise_equal_unfixed') and c.get('negative_rejected') and c.get('deterministic') and c.get('hazard',{}).get('fixed_sha256')==hazard_fixed[path]['fixed_sha256']):return False
    return True
own=set()
def snapshot():
    own.update(int(x) for x in sp.check_output(['docker','top',C,'-eo','pid'],text=True).split()[1:])
    procs=[]
    for gpu in json.loads(sp.check_output(['amd-smi','process','-g','5','--json'],text=True)):
        for item in gpu.get('process_list',[]):
            p=item.get('process_info')
            if isinstance(p,dict):procs.append(dict(pid=p['pid'],ours=p['pid'] in own,vram=p['memory_usage']['vram_mem']['value'],gfx_ns=p['usage']['gfx']['value']))
    return dict(t=time.time(),busy=int((B/'gpu_busy_percent').read_text()),vram=int((B/'mem_info_vram_used').read_text()),procs=procs)
def idle(s): return s['busy']==0 and s['vram']<400000000 and all(p['vram']==0 for p in s['procs'] if not p['ours'])
def gate(ss):
    foreign={};vmax=0
    for s in ss:
        for p in s['procs']:
            if p['ours']:continue
            vmax=max(vmax,p['vram']);foreign.setdefault(p['pid'],[]).append(p['gfx_ns'])
    growth=max([max(v)-min(v) for v in foreign.values()] or [0])
    return dict(pass_=idle(ss[0]) and idle(ss[-1]) and vmax==0 and growth==0,foreign_pids=len(foreign),foreign_vram_max=vmax,foreign_gfx_ns_growth=growth,samples=len(ss))
for r in rows:
    for binding in r['bindings']:
        disk=sp.check_output(['df','-B1','--output=avail','/'],text=True)
        free=int(disk.splitlines()[-1]);print('DISK',r['tag'],binding,free,flush=True)
        if free < 100 * 2**30:
            print('PAUSE root free below 100 GiB',free,flush=True);sys.exit(75)
        prev=[]
        core=r['chain']+['flydsl']+[s.split('=',1)[0] for s in r['flyk']]
        shuffled=core.copy();random.Random(825600+r['N']).shuffle(shuffled)
        orders=[core,core[::-1],shuffled]
        prior_orders=[]
        for j in (1,2,3):
            pf=W/f"results/{r['tag']}-{binding}-r{j}.json";pg=W/f"results/idle/{r['tag']}-{binding}-r{j}-gate.json"
            if pf.exists() and pg.exists() and json.loads(pg.read_text()).get('pass_'):
                ph=json.loads(pf.read_text())
                if fixed_proof(ph,r):prior_orders.append(ph)
        if len(prior_orders)==3 and max(abs(h['timing']['sacL']['median_us']-h['timing']['sacR']['median_us']) for h in prior_orders)>1:
            for seed in (4,5,6):
                more=core.copy();random.Random(seed*825600+r['N']).shuffle(more);orders.append(more)
        final=next(v for v in r['variants'][::-1] if not v.startswith('loo_')).split('=',1)[1]
        for i,order0 in enumerate(orders,1):
            free=int(sp.check_output(['df','-B1','--output=avail','/'],text=True).splitlines()[-1])
            if free<100*2**30:print('PAUSE root free below 100 GiB',free,flush=True);sys.exit(75)
            tag=f"{r['tag']}-{binding}-r{i}";out=W/f'results/{tag}.json';gf=W/f'results/idle/{tag}-gate.json'
            if out.exists() and gf.exists() and json.loads(gf.read_text()).get('pass_') and fixed_proof(json.loads(out.read_text()),r):
                prev.append(json.loads(out.read_text())['timing']['flydsl']['median_us']);print('RESUME',tag,flush=True);continue
            order=[]
            for name in order0:order.extend(['sacL','prod','sacR'] if name=='prod' else [name])
            args=['--v','sacL='+final,'--v','sacR='+final]
            for v in r['variants']:args+=['--v',v]
            for v in r['flyk']:args+=['--flyk',v]
            env=['-e',f"RT_SLOTS={r['slots']}",'-e','RT_BUS=98','-e','RT_PASSES=2','-e','RT_ORDER='+','.join(order)]
            if binding=='full':env+=['-e','RT_XROT=1']
            cmd=['docker','exec',*env,C,'bash','patches/in.sh',r['shape'],'sustained',f'results/{tag}.json',*args]
            for attempt in range(1,21):
                before=snapshot()
                if not idle(before):print('WAIT',tag,before,flush=True);time.sleep(10);continue
                ss=[before]
                with open(W/f'results/{tag}-attempt{attempt}.log','w') as log:
                    proc=sp.Popen(cmd,stdout=log,stderr=sp.STDOUT)
                    with open(W/'results/owned-pids.jsonl','a') as pids:pids.write(json.dumps(dict(tag=tag,pid=proc.pid,cmd=cmd,t=time.time()))+'\n')
                    while proc.poll() is None:ss.append(snapshot());time.sleep(2)
                time.sleep(4);ss.append(snapshot())
                for cooldown in range(15):
                    if idle(ss[-1]):break
                    time.sleep(2);ss.append(snapshot())
                g=gate(ss);g['returncode']=proc.returncode
                try:
                    h=json.loads(out.read_text());ft=h['timing']['flydsl']['median_us'];prior=statistics.median(prev) if prev else None
                    g.update(flydsl_drift=abs(ft/prior-1) if prior else 0,previous_paired_median=prior)
                    g['pass_'] &= proc.returncode==0 and g['flydsl_drift']<=.02 and set(h['timing'])==set(order)
                    g['checks_ok']=all(isinstance(c,dict) and c.get('ok') for c in h['check'].values());g['pass_'] &= g['checks_ok'] and fixed_proof(h,r)
                except Exception as ex:g.update(pass_=False,error=repr(ex))
                (W/f'results/idle/{tag}-attempt{attempt}.jsonl').write_text(''.join(json.dumps(s)+'\n' for s in ss));gf.write_text(json.dumps(g,indent=2)+'\n')
                if g['pass_']:
                    prev.append(ft);print('PASS',tag,{k:round(v['median_us'],3) for k,v in h['timing'].items()},g,flush=True);break
                print('DISCARD',tag,g,flush=True)
                if out.exists():out.rename(W/f'results/discard-{tag}-attempt{attempt}.json')
                if proc.returncode:raise RuntimeError('runner failure '+tag+'; inspect log before retrying')
            else:raise RuntimeError('twenty unsuccessful gates '+tag)
            if i==3:
                rs=[json.loads((W/f"results/{r['tag']}-{binding}-r{j}.json").read_text()) for j in (1,2,3)]
                spread=max(abs(h['timing']['sacL']['median_us']-h['timing']['sacR']['median_us']) for h in rs)
                if spread>1 and len(orders)==3:
                    print('EXTEND',r['tag'],binding,'copy spread',spread,flush=True)
                    for seed in (4,5,6):
                        more=core.copy();random.Random(seed*825600+r['N']).shuffle(more);orders.append(more)
print('DONE',flush=True)
