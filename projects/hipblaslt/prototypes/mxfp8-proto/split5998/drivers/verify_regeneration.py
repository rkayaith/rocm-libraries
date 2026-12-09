# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Rebuild the emitters independently and compare every final timed source."""
from pathlib import Path
import json,sys,subprocess as sp,hashlib,shutil,tempfile,os
W=Path(__file__).resolve().parents[1];dst=Path(tempfile.mkdtemp(prefix='split5998-regeneration-'))/'split5998';dst.mkdir()
for n in ['drivers','specs','kernels','inputs']:shutil.copytree(W/n,dst/n,ignore=shutil.ignore_patterns('__pycache__'))
(dst/'results').mkdir();(dst/'specs/screening-manifest.json').unlink(missing_ok=True)
run=lambda name:sp.run([sys.executable,str(dst/'drivers'/name)],check=True,cwd=dst)
run('prepare.py')
sys.path.insert(0,str(dst/'drivers'));import hazscan
m=json.loads((dst/'specs/manifest.json').read_text());new=json.loads((dst/'specs/new-lineage.json').read_text());keys={(q['shape'],q['label']) for q in new}
for r in m:
 for v in r['variants']:
  if (r['shape'],v['label']) not in keys:continue
  p=dst/v['spec'].split(':')[1].removeprefix('/workspace/');a=hazscan.scan(p)
  if a['sites']:
   raw=p.with_suffix('.before-hazards.s');raw.write_bytes(p.read_bytes());hazscan.fix(raw,p)
  v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest()
(dst/'specs/manifest.json').write_text(json.dumps(m,indent=2)+'\n')
run('generate_unroll.py');run('finalize.py')
final=json.loads((dst/'specs/manifest.json').read_text());original=json.loads((W/'specs/manifest.json').read_text());records=[]
for r,orig in zip(final,original):
 assert r['shape']==orig['shape'];assert [q['label'] for q in r['path_rows']]==[q['label'] for q in orig['path_rows']]
 for v in r['variants']:
  if v['label']=='prod':continue
  rel=v['spec'].split(':')[1].removeprefix('/workspace/');p=dst/rel;before=W/rel;assert p.read_bytes()==before.read_bytes(),(r['shape'],v['label'])
  records.append(dict(shape=r['shape'],label=v['label'],sha256=hashlib.sha256(p.read_bytes()).hexdigest(),byte_identical=True))
(W/'specs/regeneration-parity.json').write_text(json.dumps(dict(pass_=True,checked_sources=records),indent=2)+'\n');print('REGENERATION_PARITY_PASS',len(records))
