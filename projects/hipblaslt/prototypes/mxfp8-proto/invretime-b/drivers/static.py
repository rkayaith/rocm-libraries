from pathlib import Path
import json,hashlib,sys
sys.path.insert(0,'patches')
import hazscan
W=Path('/workspace');d=json.loads((W/'specs/investigated-manifest.json').read_text());out=[]
for r in d:
 for v in r['variants']:
  if v['label']=='prod':continue
  p=Path(v['spec'].split('=',1)[1].split(':')[1]);h=hashlib.sha256(p.read_bytes()).hexdigest();assert h==v['sha256']
  hits=hazscan.scan(p);out.append(dict(label=v['label'],shape=r['shape'],file=str(p),sha256=h,hazards=hits));print(v['label'],hits['sites'],flush=True)
  assert hits['sites']==0,(p,hits)
(W/'results/static-source-hazard-audit.json').write_text(json.dumps(out,indent=2)+'\n')
print('STATIC_PASS',len(out),flush=True)
