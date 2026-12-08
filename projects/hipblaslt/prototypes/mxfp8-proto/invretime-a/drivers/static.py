from pathlib import Path
import json,sys,hashlib,collections
sys.path[:0]=['/workspace/patches','/workspace/asmlab/scripts']
import hazscan,lab
W=Path('/workspace');rs=json.loads((W/'specs/manifest.json').read_text());out=[]
for r in rs:
 for v in r['variants']:
  if not v.get('sha256'):continue
  p=Path(v['spec'].split(':')[1]);assert hashlib.sha256(p.read_bytes()).hexdigest()==v['sha256']
  co=lab.assemble(p,5);hits=hazscan.scan(p);expected=v.get('hazard_scan_after',v.get('hazard_scan',{}).get('sites',0))
  if isinstance(expected,list):expected=len(expected)
  counts=hits['counts']
  assert hits['sites']==expected,(v['label'],hits['sites'],expected,counts)
  rec=dict(label=v['label'],sha256=v['sha256'],sites=hits['sites'],counts=counts,pass_=True,disposition='clean' if not hits['sites'] else 'identical frozen source with existing shipped-pattern justification',existing_justification=v.get('hazard_justification'),hsaco=str(co),hsaco_sha256=hashlib.sha256(co.read_bytes()).hexdigest())
  out.append(rec);print('STATIC_PASS',v['label'],hits['sites'],flush=True)
(W/'results/static.json').write_text(json.dumps(out,indent=2)+'\n')
print('STATIC_DONE',len(out),flush=True)
