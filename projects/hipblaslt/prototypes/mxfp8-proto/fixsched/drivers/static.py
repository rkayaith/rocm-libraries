# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,re
import hazscan
W=Path(__file__).resolve().parents[1];out=[]
for name in ['manifest.json','small-manifest.json']:
 for r in json.loads((W/'specs'/name).read_text()):
  for v in r['variants']:
   if v['label']=='prod':continue
   p=W/v['spec'].split(':')[1].removeprefix('/workspace/');h=hashlib.sha256(p.read_bytes()).hexdigest();assert v['sha256']==h
   d=hazscan.scan(p);generated=v['label'] in ['base','tuned'];assert not d['sites'] or generated,(r['shape'],v['label'],d['sites']);assert not d['pk_f32_invalid_opsel']
   rec=dict(shape=r['shape'],label=v['label'],sha256=h,counts=d['counts'],sites=d['sites'],generated_shipped_pattern=generated,descriptor_lds_bytes=int(re.search(r'\.amdhsa_group_segment_fixed_size (\d+)',p.read_text())[1]),descriptor_vgpr_count=int(re.search(r'\.amdhsa_next_free_vgpr (\d+)',p.read_text())[1]))
   raw=p.with_suffix('.raw.s')
   if raw.exists() and '\n'.join(x for x in raw.read_text().splitlines() if '// hazscan:' not in x)=='\n'.join(x for x in p.read_text().splitlines() if '// hazscan:' not in x):rec.update(pre_padding_source_sha256=hashlib.sha256(raw.read_bytes()).hexdigest(),padding_source=str(raw.relative_to(W)))
   out.append(rec)
(W/'results/static.json').write_text(json.dumps(out,indent=2)+'\n');print('STATIC_PASS',len(out))
