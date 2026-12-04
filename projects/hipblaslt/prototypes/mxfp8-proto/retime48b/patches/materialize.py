# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Host-side immutable input copies into the task-owned workspace."""
import json, shutil, hashlib
from pathlib import Path
R=Path('/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7')
W=R/'retime48b'; rows=json.loads((W/'specs/manifest.json').read_text()); hashes={}
for r in rows:
    src=R/r['source']/r['source_assembly']; dst=W/r['assembly']; dst.parent.mkdir(parents=True,exist_ok=True); shutil.copy2(src,dst)
    r['assembly_sha256']=hashlib.sha256(dst.read_bytes()).hexdigest()
    capsrc=R/'coverage/results/cap'/('hipbmm-'+r['shape']); capdst=W/'results/cap'/capsrc.name
    shutil.copytree(capsrc,capdst,dirs_exist_ok=True)
    hashes[r['assembly']]=r['assembly_sha256']
(W/'specs/manifest.json').write_text(json.dumps(rows,indent=2)+'\n')
(W/'specs/assembly-sha256.json').write_text(json.dumps(hashes,indent=2)+'\n')
print('copied',len(rows),'validated assembly files and production captures')
