# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import shutil,json,hashlib
W=Path(__file__).resolve().parents[1];D=W/'checkout/projects/hipblaslt/prototypes/mxfp8-proto/sepopt';D.mkdir(parents=True,exist_ok=True)
def copy(p):
 t=D/p.relative_to(W);t.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(p,t)
for name in ['RESULTS.md','results.json','STATUS.md','RESOURCES.md','REPRODUCE.md','input-audit.json']:
 if (W/name).exists():copy(W/name)
for sub in ['drivers','inputs','specs']:
 for p in (W/sub).rglob('*'):
  if p.is_file() and '__pycache__' not in p.parts:copy(p)
paths=set()
for r in json.loads((W/'specs/manifest.json').read_text()):
 for q in r['path_rows']:paths.add(q['kernel_path'])
 for v in r['variants']:
  if v['label']!='prod':paths.add(v['spec'].split(':')[1].removeprefix('/workspace/'))
for rel in paths:
 p=W/rel;copy(p)
 for suffix in ['.diff','.before-hazards.s']:
  if p.with_suffix(suffix).exists():copy(p.with_suffix(suffix))
accepted=None
if (W/'results.json').exists():
 accepted=set()
 for r in json.loads((W/'results.json').read_text())['shapes']:
  for rel in r['run_files']:
   accepted.add(rel);accepted.add(rel.removesuffix('.json')+'-gate.json')
for p in (W/'results').glob('sepopt-*.json'):
 if accepted is None or str(p.relative_to(W)) in accepted:copy(p)
if accepted is not None:
 for p in (D/'results').glob('sepopt-*.json'):
  if str(p.relative_to(D)) not in accepted:p.unlink()
for p in (W/'results/validation').glob('*.json'):copy(p)
for p in (W/'results').glob('gpu*/**/*.json'):
 if '/cap/' not in str(p) and not p.name.startswith('sepopt-') and 'validation' not in p.parts:copy(p)
for name in ['static.json','regeneration.json','contract-audit.json','wide-regeneration.diff','remote-source-verification.json']:
 if (W/'results'/name).exists():copy(W/'results'/name)
print('PACKAGED',D)
