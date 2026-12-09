# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,difflib
import hazscan
W=Path(__file__).resolve().parents[1]; rows=json.loads((W/'specs/manifest.json').read_text());aud=[]
for v in rows[0]['variants']:
 if v['label']=='prod':continue
 p=W/v['spec'].split(':')[1].removeprefix('/workspace/')
 a=hazscan.scan(p);fix=None
 if a['sites']:
  before=p.with_suffix('.before-hazards.s');before.write_bytes(p.read_bytes());fix=hazscan.fix(before,p);a=hazscan.scan(p)
 assert not a['sites'] and not a['pk_f32_invalid_opsel'],(v['label'],a)
 v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest()
 parent=(W/'inputs/128_5120_1152-m128c_pq.s').read_text()
 p.with_suffix('.diff').write_text(''.join(difflib.unified_diff(parent.splitlines(True),p.read_text().splitlines(True),fromfile='splitkkeep@4e29dba8/current_final.s',tofile=p.name)))
 aud.append(dict(label=v['label'],sha256=v['sha256'],sites=a['sites'],counts=a['counts'],warnings=a['warnings'],fix=fix))
 print('STATIC',v['label'],a['sites'],fix,flush=True)
(W/'specs/manifest.json').write_text(json.dumps(rows,indent=2)+'\n');(W/'results/static.json').write_text(json.dumps(aud,indent=2)+'\n')
print('STATIC_PASS',len(aud),flush=True)
