# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import tarfile,json,hashlib
W=Path('/dev/shm/rkayaith-smalltile-20261209/workspace');rows=json.loads((W/'results/round2-padded-generation.json').read_text());files=set()
for x in rows:
 files.add(W/x['config']);files.add((W/x['config']).with_suffix('.yaml'));files.add(W/'results'/f"{x['id']}.log")
 if x.get('assembly_rc')==0:
  for name in ['source','raw_source','padding_diff']:files.add(W/x[name])
  files.add((W/x['source']).parent/'state.json');assert hashlib.sha256((W/x['source']).read_bytes()).hexdigest()==x['source_sha256']
files.update((W/'results').glob('round2-*'));files.update((W/'specs').glob('round2-*'))
with tarfile.open(W/'round2-artifacts.tar.gz','w:gz') as t:
 for p in sorted(files):
  if p.is_file():t.add(p,arcname=str(p.relative_to(W)),recursive=False)
print('ROUND2_ARCHIVED',len(files),flush=True)
