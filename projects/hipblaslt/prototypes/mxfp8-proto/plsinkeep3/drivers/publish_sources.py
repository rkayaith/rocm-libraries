# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Copy only current reproducible text sources and accepted evidence into own checkout."""
from pathlib import Path
import json,shutil
W=Path(__file__).resolve().parents[1];T=W/'checkout/projects/hipblaslt/prototypes/mxfp8-proto/plsinkeep3';T.mkdir(parents=True,exist_ok=True)
def copy(p):
 p=Path(p);a=W/p;assert a.is_file(),a;b=T/p;b.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(a,b)
for p in ['REPRODUCE.md','input-audit.json']:copy(p)
for sub in ['drivers','patches','asmlab','inputs/original-kernels']:
 for p in (W/sub).rglob('*'):
  if p.is_file() and '__pycache__' not in p.parts and p.suffix not in ['.bin','.pyc']:copy(p.relative_to(W))
for p in (W/'specs').glob('*'):
 if p.name.startswith(('diag-','probe','n2048-dump','n2048-probe')):continue
 if p.is_file():copy(p.relative_to(W))
paths=set()
for N in [512,2048]:
 r=json.loads((W/f'specs/n{N}-manifest.json').read_text())[0]
 paths.update(v['spec'].split(':')[1].removeprefix('/workspace/') for v in r['variants'] if v['label']!='prod')
 paths.update(q['kernel_path'] for q in r['path_rows'])
 for mode in ['diagnostic','evidence','generic']:
  p=W/f'specs/{mode}{N}.json'
  if p.exists():paths.update(v['spec'].split(':')[1].removeprefix('/workspace/') for v in json.loads(p.read_text())[0]['variants'])
for p in paths:
 copy(p);d=Path(p).with_suffix('.diff')
 if (W/d).exists():copy(d)
for p in (W/'kernels/generated').rglob('*'):
 if p.is_file() and p.name in ['kernel.s','state.json']:copy(p.relative_to(W))
for p in (W/'results').glob('*'):
 if not p.is_file():continue
 n=p.name
 if n.startswith(('plsinkeep3-complete512v3-','plsinkeep3-complete2048-','diagnostic512','diagnostic2048','evidence512','evidence2048','generic2048')) or n in ['static.json','runtime-static.json','srvw-generation.json','generation.json','container-audit.json','aiter-source-check.json','aiter-source-check.log','full-ci-install-audit.json','exact-python-install.json','final-stop-audit.json']:
  if p.suffix!='.bin':copy(p.relative_to(W))
for p in (W/'results/validation').glob('*'):
 if p.name.startswith(('plsinkeep3-complete512v3-','plsinkeep3-complete2048-')):copy(p.relative_to(W))
print('PUBLICATION_FILES',sum(p.is_file() for p in T.rglob('*')))
