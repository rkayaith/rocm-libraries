# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,sys,difflib
import hazscan
W=Path(__file__).resolve().parents[1];f=W/sys.argv[1];rs=json.loads(f.read_text());out=[]
for r in rs:
 for v in r['variants']:
  if v['label']=='prod':continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');old=p.read_text();s=hazscan.scan(p)
  if s['sites'] and v['label']!='previous_final':
   hz=p.with_suffix('.hz.s');hazscan.fix(p,hz);p.write_bytes(hz.read_bytes());hz.unlink();s=hazscan.scan(p)
  assert s['sites']==0 or v['label']=='previous_final',(p,s['sites'])
  v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest();s.update(shape=r['shape'],label=v['label'],sha256=v['sha256'],parent_sha256=hashlib.sha256(old.encode()).hexdigest());out.append(s)
  if old!=p.read_text():p.with_suffix('.hazard.diff').write_text(''.join(difflib.unified_diff(old.splitlines(True),p.read_text().splitlines(True))))
f.write_text(json.dumps(rs,indent=2)+'\n');(W/'results'/f'{f.stem}-static.json').write_text(json.dumps(out,indent=2)+'\n');print('SCAN_PASS',len(out),flush=True)
