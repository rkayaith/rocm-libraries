"""Expose accepted source-to-fix mappings; planned fixes remain explicitly pending."""
import json,statistics,time
from pathlib import Path
W=Path(__file__).resolve().parents[1];base='/prototypes/round7/chaincap-a'
a=json.loads((W/'specs/hazard-audit.json').read_text());m=json.loads((W/'specs/manifest-fixed.json').read_text());entries=[]
for e in a:
 if 'fixed' not in e:continue
 item=dict(original=e['original'],original_sha256=e['original_sha256'],fixed=e['fixed'],fixed_readonly=base+'/fixed/'+Path(e['fixed']).name,fixed_sha256=e['fixed_sha256'],sites_before=e['sites_before'],sites_after=e['sites_after'],scanner_sha256=e['scanner_sha256'],warnings_after=e['warnings_after'],bindings=[])
 for r in m:
  labels=[v.split('=',1)[0] for v in r['variants'] if v.split(':')[1]==e['fixed']]
  if not labels:continue
  for binding in r['bindings']:
   orders=[]
   for i in range(1,7):
    tag=f"{r['tag']}-{binding}-r{i}";p=W/f'results/{tag}.json';g=W/f'results/idle/{tag}-gate.json'
    if not p.exists() or not g.exists():continue
    gate=json.loads(g.read_text());h=json.loads(p.read_text())
    if not gate.get('pass_'):continue
    proofs={k:h['check'].get(k,{}) for k in labels}
    if not all(c.get('ok') and c.get('deterministic') and c.get('repeat',0)>=20 and c.get('bitwise_equal_unfixed') and c.get('negative_rejected') and c.get('hazard',{}).get('fixed_sha256')==e['fixed_sha256'] for c in proofs.values()):continue
    orders.append(dict(order=i,result=base+f'/results/{tag}.json',gate=base+f'/results/idle/{tag}-gate.json',gate_pass=True,foreign_vram_max=gate['foreign_vram_max'],foreign_gfx_ns_growth=gate['foreign_gfx_ns_growth'],flydsl_drift=gate['flydsl_drift'],validation=dict(strict=True,deterministic_20=True,bitwise_equal_unfixed=True,negative_rejected=True),timing_us={k:h['timing'][k]['median_us'] for k in labels},binary_sha256={k:h['variants'][k]['hsaco_sha256'] for k in labels},binary_readonly={k:h['variants'][k]['hsaco'].replace('/workspace',base,1) for k in labels},copy_spread_us=abs(h['timing']['sacL']['median_us']-h['timing']['sacR']['median_us'])))
   accepted=len(orders)>=3 and (max(o['copy_spread_us'] for o in orders)<=1 or len(orders)>=6)
   b=dict(batch=r['tag'],binding=binding,M=r['M'],N=r['N'],K=r['K'],labels=labels,status='accepted' if accepted else 'pending',accepted_orders=len(orders),required_orders=6 if orders and max(o['copy_spread_us'] for o in orders)>1 else 3)
   if accepted:b['orders']=orders;b['median_us']={k:statistics.median(o['timing_us'][k] for o in orders) for k in labels}
   item['bindings'].append(b)
 item['status']='accepted' if item['bindings'] and all(b['status']=='accepted' for b in item['bindings']) else 'partial' if any(b['status']=='accepted' for b in item['bindings']) else 'pending'
 entries.append(item)
out=dict(agent='chaincap-a',updated_utc=time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime()),policy='Only three-or-more accepted timing orders with complete fixed-source validation are exposed as accepted. Planned/scanned fixes remain pending.',entries=entries,compiled_binary_scans=base+'/results/fixed-binary-scans.json' if (W/'results/fixed-binary-scans.json').exists() else None)
(W/'results/accepted-fixes.json').write_text(json.dumps(out,indent=2)+'\n');print({s:sum(e['status']==s for e in entries) for s in ('accepted','partial','pending')})
