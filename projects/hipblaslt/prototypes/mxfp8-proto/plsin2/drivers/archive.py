# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import tarfile
W=Path(__file__).resolve().parents[1]
with tarfile.open(W/'text-artifacts.tar.gz','w:gz') as out:
 for folder in ['kernels','specs','results','patches','asmlab','references','seeds','probes','drivers']:
  for p in sorted((W/folder).rglob('*')):
   rel=p.relative_to(W)
   if not p.is_file() or p.is_symlink():continue
   if any(x in rel.parts for x in ['cap','__pycache__','idle']):continue
   if any(x in p.name for x in ['16384_2048_5120','8192_6144_25600']):continue
   if p.suffix not in ['.s','.diff','.json','.jsonl','.md','.log','.py','.sh','.cpp','.h','.disasm','.yaml'] and not p.name.startswith('Dockerfile'):continue
   out.add(p,arcname=str(rel),recursive=False)
print('TEXT_ARCHIVED', (W/'text-artifacts.tar.gz').stat().st_size)
