# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,shutil,difflib
W=Path(__file__).resolve().parents[1]
if not (W/'specs/references.json').exists():
 B=W.parent;I=B/'rb4/incoming';rs=json.loads((I/'specs/manifest.json').read_text())[:2];ls=json.loads((I/'specs/lineage.json').read_text());refs=[]
 for r in rs:
  z=dict(shape=r['shape'],variants=[],path_rows=[],lineage=[])
  for i,v in enumerate(r['variants']):
   if i<3:continue
   src=I/v['spec'].split(':')[1].removeprefix('/workspace/');out=W/'references'/src.name;out.parent.mkdir(exist_ok=True);shutil.copyfile(src,out);n='rb4_ref_'+v['label'];spec=v['spec'].replace(v['label']+'=',n+'=').replace('/workspace/kernels/','/workspace/references/');z['variants'].append(dict(label=n,spec=spec,sha256=hashlib.sha256(out.read_bytes()).hexdigest()))
   pr=dict(r['path_rows'][i]);pr.update(label=n,kernel_path=str(out.relative_to(W)),description='PLSIN0 reference: '+pr['description']);z['path_rows'].append(pr)
   lr=dict(next(x for x in ls if x['shape']==r['shape'] and x['label']==v['label']));lr.update(label=n,output=str(out.relative_to(W)),parent=None,parent_sha256=None,diff=None,reference_commit='22f1989238eb20382fb63bb8eabe483ed3a80e80',reference_row=v['label'],settings='PostLoopStoreInNll=0; rb4 exact validated source bytes',generator_settings='PostLoopStoreInNll=0; rb4 exact validated source bytes');z['lineage'].append(lr)
  refs.append(z)
 (W/'specs/references.json').write_text(json.dumps(refs,indent=2)+'\n');print('REFERENCE_SOURCES_PREPARED')
else:
 rs=json.loads((W/'specs/manifest.json').read_text());ls=json.loads((W/'specs/lineage.json').read_text())
 for z in json.loads((W/'specs/references.json').read_text()):
  r=next(r for r in rs if r['shape']==z['shape']);assert not any(v['label'].startswith('rb4_ref_') for v in r['variants']);r['primary_rows']=len(r['variants']);r['variants']+=z['variants'];r['path_rows']+=z['path_rows'];ls+=z['lineage']
 (W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');(W/'specs/lineage.json').write_text(json.dumps(ls,indent=2)+'\n');print('REFERENCES_ADDED')
