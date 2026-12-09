# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,difflib,re
W=Path(__file__).resolve().parents[1];rows=json.loads((W/'specs/manifest.json').read_text());audit=[]
for r in rows:
 for v in r['variants']:
  if v['label']=='prod':continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');data=p.read_bytes();h=hashlib.sha256(data).hexdigest();assert h==v['sha256'],(r['shape'],v['label'])
  parent=W/v['frozen_path'];ph=hashlib.sha256(parent.read_bytes()).hexdigest();assert ph==v['parent_sha256']
  dp=W/'diffs'/r['shape']/(v['label']+'.diff');dp.parent.mkdir(parents=True,exist_ok=True)
  dp.write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),data.decode().splitlines(True),fromfile=v['frozen_path'],tofile=str(p.relative_to(W)))))
  name='m4096n32k1280-onewave' if 'waves=1' in data.decode() and r['M']==4096 and r['N']==32 else f'm{r["M"]}n{r["N"]}k{r["K"]}-miav1'
  native=W/'kernels/generated'/name/'kernel.s'
  audit.append(dict(shape=r['shape'],label=v['label'],source=str(p.relative_to(W)),sha256=h,transform_input=v['frozen_path'],transform_input_sha256=ph,diff=str(dp.relative_to(W)),generated_parent=str(native.relative_to(W)),generated_parent_sha256=hashlib.sha256(native.read_bytes()).hexdigest(),audit_control=bool(v.get('audit_control'))))
  # Keep a reusable CPU scan cache for normalized regeneration preimages.
cache=W/'results/static-cache';cache.mkdir(exist_ok=True)
for q in json.loads((W/'results/static.json').read_text()):
 candidates=[v for r in rows if r['shape']==q['shape'] for v in r['variants'] if v['label']==q['label'] or v.get('removed_label')==q['label']]
 if not candidates:continue
 v=candidates[0];p=W/v['spec'].split(':')[1].removeprefix('/workspace/')
 if hashlib.sha256(p.read_bytes()).hexdigest()==q['sha256']:(cache/(q.get('before_sha256',q['sha256'])+'.s')).write_bytes(p.read_bytes())
(W/'results/final-source-audit.json').write_text(json.dumps(audit,indent=2)+'\n');print('FINAL_SOURCES',len(audit))
