# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,tarfile,hashlib
W=Path('/dev/shm/rkayaith-smalltile-20261209/workspace');r=json.loads((W/'results/generation.json').read_text());files=set()
for x in r:
 files.add(W/x['config']);files.add((W/x['config']).with_suffix('.yaml'));files.add(W/'results'/f"{x['id']}.log")
 if x.get('assembly_rc')==0:
  p=W/x['source'];assert hashlib.sha256(p.read_bytes()).hexdigest()==x['source_sha256'];files|={p,p.parent/'state.json'}
files|={W/'results/generation.json',W/'results/yaml-repros.json',W/'results/generate-fixed-lsu.log',W/'results/start.log',W/'results/container-cpu.json'}
files|=set((W/'results/yaml').glob('*.log'));files|=set((W/'results').glob('gpu*-resource.json'))
with tarfile.open(W/'text-artifacts.tar.gz','w:gz') as t:
 for p in sorted(files):
  if p.exists():t.add(p,arcname=str(p.relative_to(W)),recursive=False)
print('ARCHIVED',len(files),flush=True)
