# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Stage only this task's sources and current accepted measurement evidence."""
from pathlib import Path
import json,shutil
W=Path(__file__).resolve().parents[1];D=W/'checkout/projects/hipblaslt/prototypes/mxfp8-proto/split5998';D.mkdir(parents=True,exist_ok=True)
copy=lambda p: ( (D/p.relative_to(W)).parent.mkdir(parents=True,exist_ok=True),shutil.copyfile(p,D/p.relative_to(W)))
for name in ['RESULTS.md','results.json','STATUS.md','RESOURCES.md','REPRODUCE.md','SCOPE.md','input-audit.json']:
 if (W/name).exists():copy(W/name)
for sub in ['drivers','inputs']:
 for p in (W/sub).rglob('*'):
  if p.is_file() and '__pycache__' not in p.parts:copy(p)
for p in (W/'specs').glob('*.json'):
 if p.name in ['unroll-independence.json','screening-manifest.json']:continue
 copy(p)
paths=set()
for name in ['manifest.json','parent-manifest.json']:
 for r in json.loads((W/'specs'/name).read_text()):
  for q in r['path_rows']:paths.add(q['kernel_path'])
  for v in r['variants']:
   rel=v['spec'].split(':')[1].removeprefix('/workspace/')
   if rel!='prod':paths.add(rel)
for q in json.loads((W/'specs/new-lineage.json').read_text()):paths.update([q['path'],q['diff']])
for rel in paths:
 p=W/rel
 if p.exists():
  copy(p)
  if p.with_suffix('.diff').exists():copy(p.with_suffix('.diff'))
  if p.with_suffix('.before-hazards.s').exists():copy(p.with_suffix('.before-hazards.s'))
for p in (W/'results').glob('split5998final-*.json'):copy(p)
for p in (W/'results/validation').glob('split5998final-*.json'):copy(p)
for n in ['static.json','full-ci-install-audit.json','consumer-prefix-provenance.json','exact-python-install.json','aiter-source-check.json','final-stop-audit.json']:
 p=W/'results'/n
 if p.exists():copy(p)
print('PACKAGED',D)
