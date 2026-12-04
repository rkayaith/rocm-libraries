# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Copy immutable finals/captures into this task and verify exact hashes."""
from pathlib import Path
import json,shutil,hashlib
W=Path(__file__).resolve().parents[1]; R=W.parent
rows=json.loads((W/'specs/manifest.json').read_text())
for r in rows:
 src=R/'retime48b'/r['assembly']; dst=W/'base'/(r['shape']+'.s'); dst.parent.mkdir(exist_ok=True)
 assert hashlib.sha256(src.read_bytes()).hexdigest()==r['assembly_sha256']
 shutil.copy2(src,dst)
 shutil.copytree(R/'retime48b/results/cap'/('hipbmm-'+r['shape']),W/'results/cap'/('hipbmm-'+r['shape']),dirs_exist_ok=True)
 dst=W/r['assembly'];dst.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(src,dst)
print('Verified and copied',len(rows),'finals and captures')
