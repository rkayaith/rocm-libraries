# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Copy completed, reproducible evidence into this task's independent Git checkout."""
from pathlib import Path
import json, shutil, fnmatch, hashlib
w=Path(__file__).resolve().parents[1]
assert json.loads((w/'results/resource-state.json').read_text())['container_stopped']
dest=w/'delivery-rocm/projects/hipblaslt/prototypes/mxfp8-proto/s4trace'
dest.mkdir(parents=True,exist_ok=True)
excluded=['__pycache__','*.pyc','*.o','cap','*-raw','tile-alignment','final-tile-alignment','intermediate-tile-alignment','intermediate-profiles','intermediate-profile-archives','pre-policy-tile-alignment','pre-policy-profiles','pre-policy-profile-archives','gpu-execution.lock','final-profiles','stale-profile-archives']
def ignore(path,names):return [n for n in names if any(fnmatch.fnmatch(n,p) for p in excluded)]
for name in ['drivers','patches','asmlab','kernels','specs','results']:
 shutil.copytree(w/name,dest/name,dirs_exist_ok=True,ignore=ignore)
for name in ['STATUS.md','RESOURCES.md','REPRODUCE.md']:
 shutil.copyfile(w/name,dest/name)
(dest/'.gitignore').write_text('__pycache__/\n*.pyc\n*.o\nresults/cap\nresults/*-raw/\nresults/gpu-execution.lock\n')
inventory=[]
for p in sorted(dest.rglob('*')):
 if not p.is_file() or p.name in ['artifact-inventory.json','RESULTS.md','results.json','delivery-verification.json']:continue
 assert not p.is_symlink(),p
 assert p.stat().st_size<100*2**20,p
 inventory.append(dict(path=str(p.relative_to(dest)),size=p.stat().st_size,sha256=hashlib.sha256(p.read_bytes()).hexdigest()))
(dest/'results/artifact-inventory.json').write_text(json.dumps(dict(files=inventory,excluded=excluded),indent=2)+'\n')
print('CURATED',len(inventory),sum(x['size'] for x in inventory))
