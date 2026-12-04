# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Preserve prior windows, enforce the latest sample/sustained rule, then run the low-N tail."""
import re,os,time,json,subprocess as sp,sys,statistics as st,shutil,math
from pathlib import Path
W=Path(__file__).resolve().parents[1];P=W/'specs/manifest.json';dest=W/'results/intermediate150';dest.mkdir(exist_ok=True)
while True:
 try:os.kill(3619454,0)
 except ProcessLookupError:break
 time.sleep(2)
rs=json.loads(P.read_text())
for r in rs:
 sh=r['shape']
 if r['N']<=32:continue
 raw=[W/f'results/r{i}-{sh}.json' for i in range(1,7) if (W/f'results/r{i}-{sh}.json').exists()];h=[json.loads(p.read_text()) for p in raw]
 if not h:raise RuntimeError('missing high-N row '+sh)
 if max(x['telemetry']['power_w']['max'] for x in h)<950 and 'short_window' not in r:continue
 if all(x.get('window_method')=='sustained3s' for x in h):continue
 windows=[]
 for x in h:
  a=x['argv'];num=int(a[a.index('--num')+1]) if '--num' in a else 30
  windows += [sum(values)*10*x['slots']/1000 for pas in x['raw'] for values in pas.values()]
 if min(windows)>=1 and not r.get('sustained_required'):continue
 times=[{k:v['median_us'] for k,v in x['timing'].items()} for x in h];best=[min(t[k] for k in t if k in ('fbest','flydsl') or k.startswith('fextra')) for t in times]
 inter=dict(ours=st.median(t['ours'] for t in times),fly_best=st.median(best),delta=st.median(t['ours']-b for t,b in zip(times,best)),runs=len(raw),window_min_s=min(windows),window_max_s=max(windows),num=num,method=h[0].get('window_method',r.get('window_method','samples')))
 for log in (W/'results').glob('batch-*.log'):shutil.copy2(log,dest/log.name)
 for root in (W/'results',W/'results/idle'):
  out=dest/('idle' if root.name=='idle' else '');out.mkdir(exist_ok=True)
  for f in list(root.iterdir()):
   if f.is_file() and re.search(r'(?<![0-9_])'+re.escape(sh)+r'(?![0-9_])',f.name):shutil.move(str(f),str(out/f.name))
 latest=json.loads(P.read_text())
 for item in latest:
  if item['shape']==sh:item.update(intermediate_window=inter,window_num=max(num,math.ceil(1200000/(10*r['slots']*min(t[k] for t in times for k in t)))),window_method='sustained3s' if r.get('sustained_required') else 'window1s')
 P.write_text(json.dumps(latest,indent=2)+'\n')
 print('RETIME1S',sh,inter,flush=True)
 with open(W/f'results/batch-finalwindow-{sh}.log','a') as log:sp.run([sys.executable,str(W/'patches/bench.py'),'--long',sh],stdout=log,stderr=sp.STDOUT,check=True)
rs=json.loads(P.read_text())
with open(W/'results/batch-low.log','a') as log:sp.run([sys.executable,str(W/'patches/bench.py'),*[r['shape'] for r in rs if r['N']<=32]],stdout=log,stderr=sp.STDOUT,check=True)
print('FINALSTAGE DONE',flush=True)
