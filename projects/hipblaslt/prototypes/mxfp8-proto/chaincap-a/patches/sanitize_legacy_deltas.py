"""Suppress legacy numeric deltas involving hazardous custom sources in exported specs."""
import hashlib,json
from pathlib import Path
W=Path(__file__).resolve().parents[1]
a=json.loads((W/'specs/hazard-audit.json').read_text());unsafe={e[k] for e in a if 'fixed' in e for k in ('original','fixed')}
for name in ('manifest.json','manifest-fixed.json'):
 p=W/'specs'/name;data=p.read_bytes();rows=json.loads(data)
 for r in rows:
  bad={v.split('=',1)[0] for v in r['variants'] if v.split(':')[1] in unsafe};final=next(k for k in r['chain'][::-1] if not k.startswith('loo_'))
  suppressed=[]
  for i,k in enumerate(r['chain']):
   ref=final if k.startswith('loo_') else r['chain'][i-1] if i else None
   if k in bad or ref in bad:r['old_delta'][i]=None;suppressed.append(k)
  if suppressed:r['legacy_hazardous_deltas_suppressed']=suppressed
 p.write_text(json.dumps(rows,indent=2)+'\n')
 if name=='manifest.json':
  q=W/'specs/source-revisions.json';d=json.loads(q.read_text()) if q.exists() else {};d.setdefault('original_manifest_sha256',hashlib.sha256(data).hexdigest());q.write_text(json.dumps(d,indent=2)+'\n')
print('Legacy hazardous custom deltas suppressed in exported specs')
