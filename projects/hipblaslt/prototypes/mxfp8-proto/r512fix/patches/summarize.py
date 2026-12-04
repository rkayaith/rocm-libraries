# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Audit completed paired runs and generate compact tables without loading GPU packages."""
from pathlib import Path
import json,statistics as st,os
W=Path(__file__).resolve().parents[1]
def load(p):return json.loads((W/p).read_text())
summary={};tables=[]
for prefix,file in [('', 'specs/chain.json'),('cont-','specs/continuation.json')]:
 if prefix and os.environ.get('SUM_MAIN_ONLY'):continue
 rows=load(file);out=[]
 for binding in ['full','shared']:
  runs=[load(f'results/{prefix}{binding}-r{i}.json') for i in [1,2,3]]
  for i,h in enumerate(runs,1):
   assert load(f'results/idle/{prefix}{binding}-r{i}-gate.json')['pass_']
   assert all(v['ok'] and v['deterministic'] for v in h['check'].values())
   assert h['window_method']=='sustained3s' and h['window_requested_s']>=3
  outrows=[]
  for i,r in enumerate(rows):
   n=r['tag'];pre=None if i==0 else rows[i-1]['tag']
   if not prefix and n=='c13':pre='c11'
   times=[h['timing'][n]['median_us'] for h in runs]
   fly=[min(h['timing'][v]['median_us'] for v in ['flydsl','f9','f10','f12']) for h in runs]
   gaps=[a-b for a,b in zip(times,fly)];delta=[h['timing'][n]['median_us']-h['timing'][pre]['median_us'] for h in runs] if pre else []
   outrows.append(dict(tag=n,name=r['name'],old_report_us=r.get('old_report_us'),us=st.median(times),range=[min(times),max(times)],delta=st.median(delta) if delta else None,delta_range=[min(delta),max(delta)] if delta else None,fly_best=st.median(fly),gap=st.median(gaps),gap_range=[min(gaps),max(gaps)],sha256=r['sha256']))
  summary[prefix+binding]=dict(rows=outrows,fly_tuned=st.median(h['timing']['flydsl']['median_us'] for h in runs),fly_best=st.median(min(h['timing'][v]['median_us'] for v in ['flydsl','f9','f10','f12']) for h in runs),prod=st.median(h['timing']['prod']['median_us'] for h in runs),copy_spread_us=max(abs(h['timing']['sacL']['median_us']-h['timing']['sacR']['median_us']) for h in runs),power=[h['telemetry']['power_w'] for h in runs])
 def delta(r):return '' if r['delta'] is None else f"{r['delta']:+.3f} ({r['delta_range'][0]:+.3f} to {r['delta_range'][1]:+.3f})"
 full=summary[prefix+'full']['rows'];shared=summary[prefix+'shared']['rows']
 lines=['| Row | Historical report µs | Corrected full rotation µs | Paired step Δ µs | Corrected shared activations µs | Paired step Δ µs |','|---|---:|---:|---:|---:|---:|']
 for a,b in zip(full,shared):lines.append(f"| {a['tag']} {a['name']} | {a['old_report_us'] if a['old_report_us'] is not None else '—'} | {a['us']:.3f} | {delta(a)} | {b['us']:.3f} | {delta(b)} |")
 for k in ['fly_tuned','fly_best','prod']:lines.append(f"| {k} | — | {summary[prefix+'full'][k]:.3f} | | {summary[prefix+'shared'][k]:.3f} | |")
 (W/f'results/{prefix}table.md').write_text('\n'.join(lines)+'\n')
(W/'results/summary.json').write_text(json.dumps(summary,indent=2)+'\n');print('PAIRED_AUDIT_PASS',flush=True)
