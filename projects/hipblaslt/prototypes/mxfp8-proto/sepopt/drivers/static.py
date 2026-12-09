# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,difflib
import hazscan
W=Path(__file__).resolve().parents[1];sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
rows=json.loads((W/'specs/manifest.json').read_text());new=json.loads((W/'specs/new-lineage.json').read_text());news={(q['shape'],q['label']) for q in new};audits=[]
for r in rows:
 for v in r['variants']:
  if v['label']=='prod':continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text();assert sha(p)==v['sha256']
  a=hazscan.scan(p);isnew=(r['shape'],v['label']) in news;generated=bool(__import__('re').search(r'(tuned|_base)$',v['label'])) or v['label'] in ['tuned','base','initm512_tuned','b512_c00','n2048b-original-chain_base']
  fix=None
  assert not a['pk_f32_invalid_opsel'],(r['shape'],v['label'])
  if isnew and a['sites']:
   raw=p.with_suffix('.before-hazards.s');raw.write_bytes(p.read_bytes());fix=hazscan.fix(raw,p);a=hazscan.scan(p);assert not a['sites'],(r['shape'],v['label'])
  # Existing sources stay byte-identical; allow only the inherited shipped
  # patterns recorded by the source chains for generated rows.
  assert not a['sites'] or generated,(r['shape'],v['label'],a['counts'])
  v['sha256']=sha(p);audits.append(dict(shape=r['shape'],label=v['label'],sha256=sha(p),new=isnew,generated_shipped_pattern=generated,counts=a['counts'],sites=a['sites'],padding=fix,pk_f32_invalid_opsel=a['pk_f32_invalid_opsel']))
  print('STATIC',r['shape'],v['label'],a['sites'],flush=True)
 for i,q in enumerate(r['path_rows'][1:],1):
  p=W/q['kernel_path'];before=W/r['path_rows'][i-1]['kernel_path'];p.with_suffix('.diff').write_text(''.join(difflib.unified_diff(before.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=r['path_rows'][i-1]['label'],tofile=q['label'])))
for q in new:
 p=W/q['path'];q['output_sha256']=sha(p)
(W/'specs/new-lineage.json').write_text(json.dumps(new,indent=2)+'\n');(W/'specs/manifest.json').write_text(json.dumps(rows,indent=2)+'\n');(W/'results/static.json').write_text(json.dumps(audits,indent=2)+'\n');print('STATIC_PASS',len(audits),flush=True)
