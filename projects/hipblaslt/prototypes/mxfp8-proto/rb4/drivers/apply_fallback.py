# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,difflib,sys,shutil
W=Path('/workspace');sys.path.insert(0,str(W/'patches'));import hazscan
rs=json.loads((W/'specs/manifest.json').read_text());ls=json.loads((W/'specs/lineage.json').read_text());audit=json.loads((W/'results/static.json').read_text())
(W/'results/default-ports-failed.json').write_text(json.dumps(dict(shapes=[r['shape'] for r in rs[:2]],failure='Default-settings parent guarded generic-prologue row: source guard trap first, corrected bridge, then unmapped-tail shared-epilogue write fault remained after restoring branch ownership/tile-count fields. Follow common brief fallback to PostLoopStoreInNll=0 for hand-patched rows. Tuned and chain-base generated rows retain validated branch defaults.',failed_provenance=ls),indent=2)+'\n')
for r in rs[:2]:
 for i,v in enumerate(r['variants'][3:],3):
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');raw=W/'fallback/kernels'/p.name;fix=hazscan.fix(raw,p);assert fix['remaining']==0;v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest();lr=next(x for x in ls if x['shape']==r['shape'] and x['label']==v['label']);lr.update(output_sha256=v['sha256'],generator_config=f'fallback/specs/{r["shape"]}-fallback-config.json',generator_settings='PostLoopStoreInNll=0; all other branch defaults',generated_ancestor=f'fallback/kernels/{r["shape"]}-generated-parent-plsin0.s',fallback_reason='Default-settings guarded generic-prologue row faulted in the shared epilogue under unmapped tail validation',padding=fix)
  a=next(a for a in audit if a['shape']==r['shape'] and a['label']==v['label']);a.update(source_sha256=v['sha256'],padding=fix,remaining=0,fallback='PostLoopStoreInNll=0')
 for i,v in enumerate(r['variants'][3:],3):
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');par=W/r['variants'][i-1]['spec'].split(':')[1].removeprefix('/workspace/');lr=next(x for x in ls if x['shape']==r['shape'] and x['label']==v['label']);lr['parent_sha256']=hashlib.sha256(par.read_bytes()).hexdigest();p.with_suffix('.diff').write_text(''.join(difflib.unified_diff(par.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=str(par.relative_to(W)),tofile=str(p.relative_to(W)))))
(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');(W/'specs/lineage.json').write_text(json.dumps(ls,indent=2)+'\n');(W/'results/static.json').write_text(json.dumps(audit,indent=2)+'\n');print('FALLBACK_APPLIED')
