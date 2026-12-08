from pathlib import Path
import sys,json,hashlib
W=Path('/workspace');sys.path.insert(0,str(W/'patches'));import hazscan
r=json.loads((W/'specs/manifest.json').read_text())[0];audits=[]
for v in r['variants']:
 if v['label']=='prod':continue
 p=Path(v['spec'].split(':')[1]);assert hashlib.sha256(p.read_bytes()).hexdigest()==v['sha256'];a=hazscan.scan(p);a.update(label=v['label'],source_sha256=v['sha256']);audits.append(a)
 if v['label']!='tuned':assert a['sites']==0 and not a['pk_f32_invalid_opsel'],(v['label'],a['counts'])
 print('STATIC',v['label'],a['counts'],flush=True)
(W/'results/static.json').write_text(json.dumps(audits,indent=2)+'\n');print('STATIC_DONE',flush=True)
