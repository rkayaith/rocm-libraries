# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,difflib
W=Path(__file__).resolve().parents[1];sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();rs=json.loads((W/'specs/manifest.json').read_text());ls=json.loads((W/'specs/lineage.json').read_text())
for r in rs:
 ancestor=None;cfg=None
 for i,v in enumerate(r['variants']):
  if i==0:continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');rec=next(x for x in ls if x['shape']==r['shape'] and x['label']==v['label']);rec.update(output_sha256=sha(p),generator_commit='0dc576dd7fcbe34f99044e09748805557abd2e05')
  if rec.get('port')=='branch generation':ancestor=f'seeds/{r["shape"]}-{v["label"]}.s';cfg=rec['config']
  if not v['label'].startswith('rb4_ref_'):
   rec.update(generated_ancestor=ancestor,generated_ancestor_sha256=sha(W/ancestor),generator_config=cfg,generator_settings='branch defaults; PostLoopStoreInNll=1',settings='branch defaults; PostLoopStoreInNll=1')
  if i>1:
   par=W/r['variants'][i-1]['spec'].split(':')[1].removeprefix('/workspace/');rec.update(parent=str(par.relative_to(W)),parent_sha256=sha(par));diff=p.with_suffix('.diff');diff.write_text(''.join(difflib.unified_diff(par.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=str(par.relative_to(W)),tofile=str(p.relative_to(W)))));rec['diff']=str(diff.relative_to(W))
  v['sha256']=sha(p)
(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');(W/'specs/lineage.json').write_text(json.dumps(ls,indent=2)+'\n')
a=json.loads((W/'specs/generator-source-audit.json').read_text());bad=[n for n,h in a['files'].items() if sha(W/'generator'/n)!=h];assert not bad
(W/'results/source-preflight.json').write_text(json.dumps(dict(generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',checked_files=len(a['files']),working_tree_differences=bad,rows=[dict(shape=x['shape'],label=x['label'],sha256=x['output_sha256']) for x in ls]),indent=2)+'\n');print('PROVENANCE_PASS',len(ls))
