# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Sequential exact-kernel sustained paired timings, relaxed activity/drift gate."""
import json, os, subprocess as sp, time, statistics as st, random, shutil
from activity import W, C, GPU, BUS, snapshot, idle, gate
for j in json.loads((W/'specs/manifest.json').read_text()):
 if j.get('gpu',6)!=GPU:continue
 if os.environ.get('ONLY') and j['id']!=os.environ['ONLY']:continue
 for v in j['variants']:
  if v['source']=='prod':continue
  assert v.get('as_shipped_baseline') or v.get('static_sites_after')==0, ('PAUSE_HAZARD',j['id'],v['label'])
  if v.get('hazard_fixed'):
   assert v['actual_sha256']==v['fixed_sha256'], ('PAUSE_FIXED_SOURCE_MISMATCH',j['id'],v['label'])
   hv=json.loads((W/'results/hazard-validation.json').read_text())
   assert all(any(r['batch']==j['id'] and r['binding']==b and r['label']==v['label'] and r['fixed_sha256']==v['fixed_sha256'] and r['pass_'] for r in hv) for b in j['bindings']), ('PAUSE_HAZARD_VALIDATION',j['id'],v['label'])
 vs=[v for v in j['variants'] if not v.get('unavailable')];prod=next((v for v in vs if v['label']=='prod'),dict(spec='prod=plain:prod:0:0'));vs=[v for v in vs if v['label']!='prod'];
 if not vs:continue
 for binding in j['bindings']:
  prev=[];core=[v['label'] for v in vs]+[s.split('=')[0] for s in j['fly']]+['flydsl']
  cores=[core,list(reversed(core)),random.Random(88).sample(core,len(core))]
  for i,c in enumerate(cores,1):
   tag=j['id']+'-'+binding+'-'+str(i);out=W/'results'/f'{tag}.json';gf=W/'results/idle'/f'{tag}-gate.json'
   if out.exists() and gf.exists() and json.loads(gf.read_text()).get('pass_'):
    saved=json.loads(out.read_text())
    if all(v['source']=='prod' or saved['variants'][v['label']].get('source_sha256')==v['actual_sha256'] for v in vs) and saved.get('physical_gpu',6)==GPU and set(saved['timing'])==set(core+['sacL','prod','sacR']) and all(f in saved['argv'] for f in j['fly']):
     prev.append(saved['timing']['flydsl']['median_us']);print('RESUME',tag,flush=True);continue
    saved['discard_reason']='Selected source or FlyDSL candidate set changed; superseded by the current manifest'
    out.rename(W/'results'/f'discard-superseded-{tag}.json');gf.write_text(json.dumps(dict(pass_=False,reason=saved['discard_reason']))+'\n')
   order=c.copy();pos=[0,len(order)//2,len(order)][i-1];order[pos:pos]=['sacL','prod','sacR']
   args=['--v',prod['spec'],'--v','sacL='+vs[0]['spec'].split('=',1)[1],'--v','sacR='+vs[0]['spec'].split('=',1)[1]]
   for v in vs:args+=['--v',v['spec']]
   for f in j['fly']:args+=['--flyk',f]
   for attempt in range(1,31):
    disk=shutil.disk_usage('/')
    print('DISK',tag,disk.free,flush=True)
    if disk.free < 100 * 2**30:raise RuntimeError('PAUSE_DISK free below 100 GiB; notify coordinator')
    before=snapshot()
    if not idle(before):print('WAIT',tag,before,flush=True);time.sleep(5);continue
    cmd=['docker','exec','-e','CHAINCAP_GPU='+str(GPU),'-e',f"RT_XROT={'1' if binding=='full' else ''}",'-e',f"RT_SLOTS={j['slots']}",'-e','RT_BUS='+BUS,'-e','RT_PASSES=2','-e','RT_PT_SEC=3','-e','HIP_VISIBLE_DEVICES=0','-e','RT_ORDER='+','.join(order),C,'bash','/workspace/patches/in.sh',j['shape'],j['cap_copy'],'--out','results/'+tag+'.json']+args
    ss=[before];print('START',tag,flush=True)
    with (W/'results'/f'{tag}-a{attempt}.log').open('w') as log:
     p=sp.Popen(cmd,stdout=log,stderr=sp.STDOUT);(W/'results/own-pids.jsonl').open('a').write(json.dumps(dict(tag=tag,pid=p.pid,cmd=cmd,t=time.time()))+'\n')
     while p.poll() is None:ss.append(snapshot());time.sleep(2)
    time.sleep(2);ss.append(snapshot())
    for cooldown in range(20):
     if idle(ss[-1]):break
     time.sleep(2);ss.append(snapshot())
    g=gate(ss);g['returncode']=p.returncode
    (W/'results/idle'/f'{tag}-a{attempt}.jsonl').write_text(''.join(json.dumps(s)+'\n' for s in ss))
    try:
     d=json.loads(out.read_text());ft=d['timing']['flydsl']['median_us'];prior=st.median(prev) if prev else None;drift=abs(ft/prior-1) if prior else 0
     g.update(flydsl_drift=drift,previous_paired_median=prior,checks_ok=all(x.get('ok') and x.get('deterministic',True) for x in d['check'].values()))
     g['pass_'] &= p.returncode==0 and drift<=.02 and set(d['timing'])==set(order) and g['checks_ok']
     g['exact_source_match']=all(d['variants'][v['label']].get('source_sha256')==v['actual_sha256'] for v in vs if v['source']!='prod')
     g['pass_'] &=g['exact_source_match']
     g['bitwise_expected_pass']=all(not v.get('expected_bitwise') or d['check'][v['label']].get('bitwise_equal_capture') for v in vs)
     g['pass_'] &=g['bitwise_expected_pass']
    except Exception as ex:g.update(pass_=False,error=repr(ex))
    gf.write_text(json.dumps(g,indent=2)+'\n')
    if g['pass_']:prev.append(ft);print('PASS',tag,{k:round(v['median_us'],3) for k,v in d['timing'].items()},flush=True);break
    print('DISCARD',tag,g,flush=True)
    if out.exists():out.rename(W/'results'/f'discard-{tag}-a{attempt}.json')
    if p.returncode:raise RuntimeError('runner failure '+tag+' inspect log')
   else:raise RuntimeError('30 unsuccessful gated attempts '+tag)
  print('DONE_BATCH',j['id'],binding,flush=True)
print('ALL_DONE',flush=True)
