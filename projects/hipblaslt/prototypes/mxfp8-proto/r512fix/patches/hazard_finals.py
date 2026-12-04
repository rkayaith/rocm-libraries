# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Fix exact frozen status bytes; use earlier all-rules variants only with proven lineage."""
from pathlib import Path
import json,hashlib,shutil
import hazscan
W=Path('/workspace');R=Path('/prototypes/round7');assert shutil.disk_usage('/').free>=100*2**30
allrows=json.loads((R/'retime48b/specs/manifest.json').read_text());rows=[]
for sh in ['32_5120_1152','32_5120_1792','32_6144_25600','128_1280_4096','128_5120_1152']:
 r=dict(next(r for r in allrows if r['shape']==sh));fields=r['ours_spec'].split(':');src=R/'retime48b'/fields[1];h=hashlib.sha256(src.read_bytes()).hexdigest();assert h==r['assembly_sha256']
 matches=[]
 for p in (R/'hazsweep/kernels/orig').glob('*.s'):
  if hashlib.sha256(p.read_bytes()).hexdigest()==h:matches.append(p.name)
 dst=W/f'kernels/hazard-finals/{sh}.s';dst.parent.mkdir(parents=True,exist_ok=True)
 if matches:
  hzsrc=R/'hazsweep/kernels/hz'/matches[0];dst.write_text(hzsrc.read_text());fix=dict(lineage='exact original hash match',source=str(hzsrc))
 else:fix=hazscan.fix(src,dst);fix['lineage']='hazscan fix applied to exact frozen bytes'
 scan=hazscan.scan(dst);assert scan['sites']==0 and scan['pk_f32_invalid_opsel']==0
 base=fields.copy();base[0]='frozen='+fields[0].split('=',1)[1];base[1]=str(src)
 fields[0]='fixed='+fields[0].split('=',1)[1];fields[1]=str(dst.relative_to(W))
 r.update(tag='fixed',spec=':'.join(fields),frozen_spec=':'.join(base),source=str(src),frozen_sha256=h,sha256=hashlib.sha256(dst.read_bytes()).hexdigest(),fix=fix,hazard_scan=dict(sites=scan['sites']),kind='hazard-status-fix');rows.append(r)
 print('HAZARD_FINAL',sh,fix['lineage'],flush=True)
(W/'specs/hazard-finals.json').write_text(json.dumps(rows,indent=2)+'\n')
