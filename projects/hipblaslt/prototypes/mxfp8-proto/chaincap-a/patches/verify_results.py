"""Check accepted timing coverage against exact fixed-source validation and gate evidence."""
import json
from pathlib import Path
W=Path(__file__).resolve().parents[1]
m=json.loads((W/'specs/manifest-fixed.json').read_text())
a=json.loads((W/'specs/hazard-audit.json').read_text());fixed={e['fixed']:e for e in a if 'fixed' in e}
errors=[];bindings=0;validated=set()
binary_scans=W/'results/fixed-binary-scans.json'
clean_binary_hashes={e['binary_sha256'] for e in json.loads(binary_scans.read_text()) if e['sites']==0} if binary_scans.exists() else set()
for r in m:
 for binding in r['bindings']:
  accepted=[]
  for order in range(1,7):
   tag=f"{r['tag']}-{binding}-r{order}";p=W/f'results/{tag}.json';g=W/f'results/idle/{tag}-gate.json'
   if not p.exists() or not g.exists():continue
   gate=json.loads(g.read_text())
   if not gate.get('pass_'):continue
   h=json.loads(p.read_text());accepted.append(h)
   if h['window_method']!='sustained3s' or h['window_requested_s']<3:errors.append(tag+': short window')
   if gate['foreign_vram_max'] or gate['foreign_gfx_ns_growth'] or gate['flydsl_drift']>.02:errors.append(tag+': gate failure')
   for v in r['variants']:
    label=v.split('=',1)[0];source=v.split(':')[1];c=h['check'][label]
    if not c['ok'] or not c['deterministic'] or c.get('repeat',0)<20:errors.append(tag+': validation '+label)
    if source in fixed:
     e=fixed[source];hc=c.get('hazard',{})
     if not c.get('bitwise_equal_unfixed') or not c.get('negative_rejected') or hc.get('fixed_sha256')!=e['fixed_sha256'] or hc.get('sites_after')!=0:errors.append(tag+': hazard validation '+label)
     else:validated.add(source)
     if h['variants'][label]['hsaco_sha256'] not in clean_binary_hashes:errors.append(tag+': compiled binary scan missing '+label)
   if not h['flydsl_binding']['same_X_bytes'] or not h['flydsl_binding']['same_W_bytes']:errors.append(tag+': buffer pairing')
   for order0 in h['pass_orders']:
    i=order0.index('prod')
    if i==0 or i==len(order0)-1 or not order0[i-1].startswith('sac') or not order0[i+1].startswith('sac'):errors.append(tag+': production flanks')
  if len(accepted)<3:errors.append(f"{r['tag']} {binding}: {len(accepted)}/3 orders")
  elif max(abs(h['timing']['sacL']['median_us']-h['timing']['sacR']['median_us']) for h in accepted)>1 and len(accepted)<6:errors.append(f"{r['tag']} {binding}: needs six orders")
  else:bindings+=1
for r in m:
 p=W/f"results/negative-{r['tag']}.json"
 if not p.exists() or not all(not c['ok'] for c in json.loads(p.read_text())['check'].values()):errors.append(r['tag']+': final negative missing/failure')
result=dict(pass_=not errors,bindings=bindings,required_bindings=sum(len(r['bindings']) for r in m),fixed_sources_validated=len(validated),required_fixed_sources=len(fixed),errors=errors)
(W/'results/verification.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2));raise SystemExit(bool(errors))
