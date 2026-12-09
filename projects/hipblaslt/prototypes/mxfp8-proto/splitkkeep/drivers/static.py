from pathlib import Path
import json,hashlib,difflib
import hazscan,sys
W=Path(__file__).resolve().parents[1];sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();tag='32' if len(sys.argv)>1 else ''; mp='manifest32.json' if tag else 'manifest.json'; rows=json.loads((W/'specs'/mp).read_text()); pres={(q.get('shape',rows[0]['shape']),q['label']):q for q in json.loads((W/'specs'/('preservation32-audit.json' if tag else 'preservation-audit.json')).read_text())}; aud=[]
for r in rows:
 for v in r['variants']:
  if v['label']=='prod':continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');a=hazscan.scan(p);changed=pres.get((r['shape'],v['label']),{}).get('changed',False);fix=None
  assert not a['pk_f32_invalid_opsel']
  if changed and a['sites']:
   raw=p.with_suffix('.before-hazards.s');raw.write_bytes(p.read_bytes());fix=hazscan.fix(raw,p);a=hazscan.scan(p);assert not a['sites'],(v['label'],a)
  assert not a['sites'] or not changed
  v['sha256']=sha(p);aud.append(dict(shape=r['shape'],label=v['label'],sha256=sha(p),sites=a['sites'],counts=a['counts'],fix=fix,changed=changed))
  src=W/'inputs'/p.name
  if src.exists():p.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),p.read_text().splitlines(True),fromfile='frozen/'+p.name,tofile=p.name)))
  print('STATIC',v['label'],a['sites'],flush=True)
(W/'specs'/mp).write_text(json.dumps(rows,indent=2)+'\n');(W/'results'/('static'+tag+'.json')).write_text(json.dumps(aud,indent=2)+'\n')
print('STATIC_PASS',len(aud),flush=True)
