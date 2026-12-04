# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Audit accepted paired runs and summarize policy effects against the current final."""
import json,statistics as st,hashlib
from pathlib import Path
W=Path(__file__).resolve().parents[1];rows=json.loads((W/'specs/manifest.json').read_text());audit=json.loads((W/'results/store-audit.json').read_text());out=[]
for r in rows:
 sh=r['shape'];runs=[];gates=[]
 for i in range(1,7):
  f=W/f'results/r{i}-{sh}.json'
  if not f.exists():continue
  g=json.loads((W/f'results/idle/r{i}-{sh}-gate.json').read_text());assert g['pass_']
  h=json.loads(f.read_text());assert h['slots']==r['slots']
  assert all(x['ok'] for x in h['check'].values())
  assert all(x['deterministic'] for k,x in h['check'].items() if k not in ('flydsl','fbest'))
  for order in h['pass_orders']:
   j=order.index('prod');assert j>0 and j<len(order)-1 and order[j-1].startswith('sac') and order[j+1].startswith('sac')
  assert h['window_method']=='sustained3s'
  runs.append(h);gates.append(g)
 assert len(runs)>=3
 validation={}
 for mode in ['check','neg']:
  h=json.loads((W/f'results/{mode}-{sh}.json').read_text());assert h['slots']==r['slots'];validation[mode]=h['check']
  for name,x in h['check'].items():
   if mode=='check':assert x['ok'] and x['deterministic'] and x['bitwise_equal_capture'] and x['stress_mismatches']==0 and x['stress_launches']==300
   else:assert not x['ok']
 hh=json.loads((W/f'results/hazscan-{sh}.json').read_text());assert all(x['sites']==0 and x['pk_f32_invalid_opsel']==0 for x in hh)
 times=[{k:v['median_us'] for k,v in h['timing'].items()} for h in runs]
 policies={}
 for k in ['ours','plain','nt','sc1','flydsl','fbest']:
  if k not in times[0]:continue
  v=[t[k] for t in times];d=[t[k]-t['ours'] for t in times];f=[t[k]-min(t['flydsl'],t.get('fbest',float('inf'))) for t in times]
  policies[k]=dict(median_us=st.median(v),noise_sd_us=st.stdev(v),range_us=[min(v),max(v)],paired_delta_us=st.median(d),paired_delta_range_us=[min(d),max(d)],vs_fly_best_us=st.median(f),vs_fly_best_range_us=[min(f),max(f)])
 base_policy=audit[sh]['base_policy'][0]
 spread=[max(t[n] for n in ['ours','sacL','sacR',base_policy])-min(t[n] for n in ['ours','sacL','sacR',base_policy]) for t in times]
 out.append(dict(shape=sh,M=r['M'],N=r['N'],K=r['K'],runs=len(runs),base_policy=base_policy,policies=policies,identical_copy_spread_us=spread,copy_noise_floor_us=st.median(spread),power_w=[h['telemetry']['power_w'] for h in runs],sclk_mhz=[h['telemetry']['sclk_mhz'] for h in runs],gates=gates,validation=validation,source_revision=r['source_revision'],source_assembly=r['source_assembly'],assembly_sha256=r['assembly_sha256'],slots=r['slots'],fly_best_config=r['fly_best_config']))
(W/'results/summary.json').write_text(json.dumps(out,indent=2)+'\n')
for r in out:
 print(r['shape'],'base',r['base_policy'],'noise',round(r['copy_noise_floor_us'],3),{k:(round(p['median_us'],3),round(p['paired_delta_us'],3),[round(v,3) for v in p['paired_delta_range_us']]) for k,p in r['policies'].items()})
