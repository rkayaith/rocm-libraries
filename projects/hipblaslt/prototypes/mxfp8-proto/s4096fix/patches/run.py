"""Host runner: checks before timing; record every own PID, gate every run, retry only rejected observations."""
import json,os,shutil,subprocess as sp,time,sys
from pathlib import Path
from activity import C,snapshot,idle,gate
W=Path(__file__).resolve().parent;os.chdir(W);R=W/'results';R.mkdir(exist_ok=True)
stage=sys.argv[1];previous={}
for batch in (8,9,10,11):
 orders=range(3) if stage=='time' else [0]
 for order in orders:
  for attempt in range(1,6):
   assert shutil.disk_usage('/').free>=100*2**30,'disk below 100 GiB'
   tag=f'{stage}-t{batch}-o{order}-a{attempt}';out='/workspace/results/'+tag+'.json'
   ss=[snapshot()]
   if not idle(ss[0]):
    print('WAIT busy',tag,flush=True);time.sleep(10);continue
   args=['python3','/workspace/paired.py',f'/workspace/t{batch}.json','--mode','time' if stage=='time' else 'check','--out',out,'--order',str(order)]
   if stage=='check':args+=['--bitwise-unfixed']
   if stage in ('head','tail'):args+=['--guard',stage]
   if stage=='time':args+=['--telemetry']
   cmd=['docker','exec',C,'bash','-lc','source /workspace/asmlab/scripts/env.sh; exec '+ ' '.join(args)]
   with open(R/(tag+'.log'),'w') as f:
    p=sp.Popen(cmd,stdout=f,stderr=sp.STDOUT);(R/(tag+'.pid')).write_text(str(p.pid)+'\n');print('START',tag,'own host PID',p.pid,flush=True)
    while p.poll() is None:ss.append(snapshot());time.sleep(1)
   # Wait for the GPU's utilization sampling window to drain after our workload exits.
   # All foreign processes remain sampled; any VRAM use or GFX growth rejects the run.
   for _ in range(10):
    time.sleep(1);ss.append(snapshot())
    if idle(ss[-1]):break
   g=gate(ss);g.update(exit_code=p.returncode,tag=tag)
   if p.returncode==0 and stage=='time':
    d=json.loads((R/(tag+'.json')).read_text());fly=d['timing']['flydsl']['median_us'];power=max(x['power_uw']/1e6 for x in d['telemetry'] if isinstance(x.get('power_uw'),int));g.update(flydsl_us=fly,power_max_w=power)
    if batch in previous:g['flydsl_drift_pct']=abs(fly/previous[batch]-1)*100
    else:g['flydsl_drift_pct']=0
    g['pass_']=g['pass_'] and power<950 and g['flydsl_drift_pct']<=2
    if g['pass_']:previous[batch]=fly
   (R/(tag+'.gate.json')).write_text(json.dumps(dict(summary=g,samples=ss),indent=2)+'\n');print('END',g,flush=True)
   if p.returncode!=0:raise SystemExit('Workload failed; inspect '+tag+'.log')
   if g['pass_']:break
  else:raise SystemExit('gate exhausted '+tag)
