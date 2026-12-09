from pathlib import Path
import json,copy,hashlib,difflib
from native32 import transform
W=Path(__file__).resolve().parents[1];sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();rows=json.loads((W/'specs/frozen.json').read_text());aud=[]
for r in rows[1:]:
 for q in r['path_rows']:
  if q['label']=='prod':continue
  p=W/q['kernel_path'];s=(W/'inputs'/p.name).read_text()
  try:t,a=transform(s)
  except Exception as e:print('UNHANDLED',r['shape'],q['label'],str(e)[:500]);raise
  p.write_text(t);v=next(v for v in r['variants'] if v['label']==q['label']);v['sha256']=sha(p);aud.append(dict(shape=r['shape'],label=q['label'],source_sha256=hashlib.sha256(s.encode()).hexdigest(),output_sha256=sha(p),**a));p.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile='frozen/'+p.name,tofile=p.name)))
 v=copy.deepcopy(next(v for v in r['variants'] if v['label']==r['final']));src=W/'inputs'/(r['shape']+'-'+r['final']+'.s');dest=W/'kernels'/(r['shape']+'-previous_final.s');dest.write_bytes(src.read_bytes());v['label']='previous_final';z=v['spec'].split(':');z[0]='previous_final='+z[0].split('=')[1];z[1]='/workspace/'+str(dest.relative_to(W));v['spec']=':'.join(z);v['sha256']=sha(dest);r['variants'].append(v)
(W/'specs/manifest32.json').write_text(json.dumps(rows[1:],indent=2)+'\n');(W/'specs/preservation32-audit.json').write_text(json.dumps(aud,indent=2)+'\n')
