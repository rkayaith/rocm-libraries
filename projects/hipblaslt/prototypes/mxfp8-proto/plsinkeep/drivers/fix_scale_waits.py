import json,hashlib
from pathlib import Path
from fused_specialize import recount_local_waits
W=Path(__file__).resolve().parents[1];rows=json.loads((W/'specs/manifest.json').read_text());n=0
for r in rows:
 for v in r['variants']:
  if v['label']=='prod' or v.get('historical_comparator'):continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text()
  if 'hoisted compact group address' not in s:continue
  fixed=recount_local_waits(s)
  if s==fixed:continue
  p.write_text(fixed);v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest();n+=1
 r['id']='ready2d-32_1280_4096'
(W/'specs/manifest.json').write_text(json.dumps(rows,indent=2)+'\n');print('SCALE_WAITS_RECOUNTED',n)
