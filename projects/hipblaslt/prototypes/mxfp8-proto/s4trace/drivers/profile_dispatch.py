# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Profile individual paired dispatches immediately after their own 3 s capped warmup."""
from pathlib import Path
import runpy,sys,os,json,ctypes,time,statistics as st
import torch
w=Path('/workspace');cfg=json.loads((w/'specs/profile-manifest.json').read_text());out=os.environ.get('PROFILE_OUT','results/profile-run.json');selected=os.environ.get('PROFILE_TARGET','both');ctx=ctypes.CDLL('/opt/rocm/lib/librocprofiler-sdk-roctx.so');ctx.roctxProfilerPause(0)
os.environ.update(RT_REPEAT='1',RT_STRESS='0',RT_XROT='1',RT_SLOTS='3',RT_BUS='e5')
sys.argv=['patches/rt.py','check','results/cap/hipbmm-8192_6144_25600','--out',out+'.fixture.json','--v',cfg['spec']]
ns=runpy.run_path('patches/rt.py',run_name='__main__');funcs=ns['functions'];assert all(q['ok'] for q in ns['record']['check'].values());Monitor=ns['Monitor'];labels=[cfg['label'],'flydsl'] if selected=='both' else [selected];graphs={}
for label in labels:
 fs=funcs[label];g=torch.cuda.CUDAGraph()
 with torch.cuda.graph(g):outs=[f() for _ in range(2) for f in fs]
 torch.cuda.synchronize();graphs[label]=g
res=[]
for rep in range(int(os.environ.get('PROFILE_REPS','6'))):
 for label in (labels if rep%2==0 else labels[::-1]):
  g=graphs[label];per=[]
  with Monitor('e5') as mon:
   t0=time.time()
   while time.time()-t0<3:
    for _ in range(5):g.replay()
    torch.cuda.synchronize()
   t1=time.time();tail=[r for r in mon.samples if r['t']>=t0+1];md=lambda k,s:st.median(r[k]/s for r in tail if r.get(k) is not None)
   warm=dict(power_w=md('power_uw',1e6),sclk_mhz=md('sclk_hz',1e6),busy_pct=md('busy',1),samples=len(tail),duration_s=t1-t0)
   assert warm['power_w']>=float(os.environ.get('PROFILE_MIN_W','1330')),warm
   ctx.roctxRangePushA(label.encode());ctx.roctxProfilerResume(0);begin=time.time();o=funcs[label][rep%3]();torch.cuda.synchronize();end=time.time();ctx.roctxProfilerPause(0);ctx.roctxRangePop();ns['validators'][label](o)
   res.append(dict(label=label,rep=rep,warmup=warm,profile_start=begin,profile_end=end,collection_elapsed_s=end-begin,telemetry_samples=mon.samples))
  print('PROFILE_DISPATCH',label,rep,warm,flush=True)
Path(out).write_text(json.dumps(dict(profile=cfg,selected=selected,dispatches=res,fixture=ns['record']),indent=2)+'\n')
