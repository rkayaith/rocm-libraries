# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Package exact validated sources and textual evidence in the task-owned checkout."""
from pathlib import Path
import json,shutil,subprocess as sp
w=Path(__file__).resolve().parents[1];repo=w/'checkout';assert Path(sp.check_output(['git','-C',str(repo),'rev-parse','--show-toplevel'],text=True).strip())==repo.resolve()
out=repo/'projects/hipblaslt/prototypes/mxfp8-proto/plsin';out.mkdir(parents=True,exist_ok=True);files=set()
for directory in ['drivers','specs','results','patches','asmlab']:
 for p in (w/directory).rglob('*'):
  if not p.is_file() or p.is_symlink() or any(n in p.parts for n in ['__pycache__','cap']):continue
  if p.suffix in ['.py','.sh','.json','.jsonl','.txt','.log','.cpp','.map','.diff']:files.add(p)
for manifest in (w/'specs').glob('*manifest.json'):
 d=json.loads(manifest.read_text())
 if not isinstance(d,list):continue
 for row in d:
  for v in row.get('variants',[]):
   spec=v['spec'].split(':');name=spec[1]
   if name=='prod':continue
   p=w/name.removeprefix('/workspace/');assert p.exists(),p
   files.add(p)
   for q in [p.with_suffix('.diff'),p.with_suffix('.json'),p.with_name(p.stem+'-before-hazards.s')]:
    if q.exists():files.add(q)
files.update((w/'kernels/default').glob('*.disasm'))
files.update(w/n for n in ['STATUS.md','RESOURCES.md','REPRODUCE.md'] if (w/n).exists())
for p in files:
 dest=out/p.relative_to(w);dest.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(p,dest)
print('PACKAGED',len(files),out)
