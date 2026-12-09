# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,sys,hashlib,difflib
sys.path.insert(0,str(Path(__file__).parent));import prepare as P
W=P.W
r=P.load('rb2','manifest.json','128_5120_1152');r['sustained_required']=False
# Same generated 64x64 kernel on the unsplit 36-WG grid isolates split scheduling/reduction from the tile choice.
v=dict(next(v for v in r['variants'] if v['label']=='initm128_base'));v['label']='same_tile_unsplit';v['spec']=v['spec'].replace('initm128_base=','same_tile_unsplit=').replace('.s:144:', '.s:36:').replace('/64/64/256/0/144','/64/64/256/0/36');r['controls']=[v];r['variants'].append(v)
prev=None
for v,q in zip(r['variants'],r['path_rows']):
 p=W/q['kernel_path'];lr=next(x for x in P.lineage if x['shape']==r['shape'] and x['label']==v['label']);lr.update(output=q['kernel_path'],output_sha256=P.sha(p),generator_commit='0dc576dd7fcbe34f99044e09748805557abd2e05',settings='PostLoopStoreInNll=1; generated branch defaults')
 if prev:
  d=p.with_suffix('.diff');d.write_text(''.join(difflib.unified_diff(prev.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=str(prev.relative_to(W)),tofile=str(p.relative_to(W)))));lr.update(parent=str(prev.relative_to(W)),parent_sha256=P.sha(prev),diff=str(d.relative_to(W)))
 prev=p
(W/'specs/optional.json').write_text(json.dumps([r],indent=2)+'\n');(W/'specs/optional-lineage.json').write_text(json.dumps(P.lineage,indent=2)+'\n')
print('OPTIONAL_PREPARED',len(r['variants']))
