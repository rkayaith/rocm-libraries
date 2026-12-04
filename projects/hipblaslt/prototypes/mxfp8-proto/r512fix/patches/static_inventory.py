# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,shutil
import hazscan
W=Path('/workspace');assert shutil.disk_usage('/').free>=100*2**30
rows=json.loads((W/'specs/manifest.json').read_text());out=[]
for i,r in enumerate(rows):
 path=Path(r['spec'].split(':')[1]);path=path if path.is_absolute() else W/path
 h=hashlib.sha256(path.read_bytes()).hexdigest();assert h==r['sha256'],r['tag']
 s=hazscan.scan(path);out.append(dict(tag=r['tag'],shape=r['shape'],sha256=h,sites=s['sites'],counts=s['counts'],pk_f32_invalid_opsel=s['pk_f32_invalid_opsel']))
 print('SCAN',i,r['tag'],s['sites'],flush=True)
(W/'results/static-inventory.json').write_text(json.dumps(out,indent=2)+'\n')
print('STATIC_INVENTORY_FINISHED',len(out),flush=True)
