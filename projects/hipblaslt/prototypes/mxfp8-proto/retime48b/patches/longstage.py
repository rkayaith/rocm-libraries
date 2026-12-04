# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Preserve short-window evidence, then re-time >=950 W rows with at least one-second windows."""
import re,json,shutil,subprocess as sp,sys,statistics as st
from pathlib import Path
W=Path(__file__).resolve().parents[1];P=W/'specs/manifest.json';rs=json.loads(P.read_text());selected=set(sys.argv[1:]);dest=W/'results/short-window';dest.mkdir(exist_ok=True)
for r in rs:
 sh=r['shape']
 if selected and sh not in selected:continue
 raw=[W/f'results/r{i}-{sh}.json' for i in range(1,7) if (W/f'results/r{i}-{sh}.json').exists()]
 if len(raw) not in (3,6):continue
 h=[json.loads(p.read_text()) for p in raw];maxpower=max(x['telemetry']['power_w']['max'] for x in h)
 if maxpower<950 or r.get('short_window'):continue
 times=[{k:v['median_us'] for k,v in x['timing'].items()} for x in h]
 best=[min(t[k] for k in t if k in ('fbest','flydsl') or k.startswith('fextra')) for t in times]
 short=dict(shape=sh,M=r['M'],N=r['N'],K=r['K'],power_max=maxpower,runs=len(raw),ours=st.median(t['ours'] for t in times),fly_best=st.median(best),hipbmm=st.median(t['prod'] for t in times),fly_tuned=st.median(t['flydsl'] for t in times),delta=st.median(t['ours']-b for t,b in zip(times,best)))
 r['short_window']=short;r['window_num']=150
 # Preserve all raw gate, invocation, rejection and acceptance evidence before replacing canonical runs.
 for log in (W/'results').glob('batch-*.log'):shutil.copy2(log,dest/log.name)
 for root in (W/'results',W/'results/idle'):
  out=dest/('idle' if root.name=='idle' else '');out.mkdir(exist_ok=True)
  for f in list(root.iterdir()):
   if f.is_file() and re.search(r'(?<![0-9_])'+re.escape(sh)+r'(?![0-9_])',f.name):shutil.move(str(f),str(out/f.name))
 (dest/f'{sh}-summary.json').write_text(json.dumps(short,indent=2)+'\n')
 latest=json.loads(P.read_text())
 for item in latest:
  if item['shape']==sh:item.update(short_window=short,window_num=150,window_method='sustained3s' if r['M']==25600 and r['N']>=8192 else 'samples150')
 P.write_text(json.dumps(latest,indent=2)+'\n')
 print('LONG',sh,'short power max',maxpower,flush=True)
 with open(W/f'results/batch-long-{sh}.log','a') as log:sp.run([sys.executable,str(W/'patches/bench.py'),'--long',sh],stdout=log,stderr=sp.STDOUT,check=True)
