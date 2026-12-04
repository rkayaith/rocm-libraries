# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Audit the full-rotation continuation of chain B without copying shared inputs."""
from pathlib import Path
import json,hashlib,shutil
import hazscan
W=Path('/workspace');R=Path('/prototypes/round7');assert shutil.disk_usage('/').free>=100*2**30
base=json.loads((W/'specs/chain.json').read_text())[-1];rows=[base]
for i,name in enumerate(['grouped-activation-prefetch','row-complete-copies','copy-issue-order','prefetch-lookahead','xcd-grouping'],1):
 src=R/f'rotgap/kernels/e/a{i}.s';dst=W/f'kernels/continuation/a{i}.s';dst.parent.mkdir(parents=True,exist_ok=True);hz=hazscan.fix(src,dst);scan=hazscan.scan(dst);assert scan['sites']==0
 rows.append(dict(tag=f'a{i}',name=name,shape='512_5120_1152',spec=f'a{i}=p:{dst.relative_to(W)}:{240 if i==5 else 198}:0x80006',sha256=hashlib.sha256(dst.read_bytes()).hexdigest(),source=str(src),original_sha256=hashlib.sha256(src.read_bytes()).hexdigest(),hazard_fix=hz,hazard_scan=dict(sites=scan['sites']),kind='chain512'))
for tag,layout,name in [('w5','p','wide-row-activation-copies'),('w5c','pc','compact-scales')]:
 src=R/f'widerow/kernels/e/{tag}.s';dst=W/f'kernels/continuation/{tag}.s';hz=hazscan.fix(src,dst);scan=hazscan.scan(dst);assert scan['sites']==0
 rows.append(dict(tag=tag,name=name,shape='512_5120_1152',spec=f'{tag}={layout}:{dst.relative_to(W)}:240:0x80006',sha256=hashlib.sha256(dst.read_bytes()).hexdigest(),source=str(src),original_sha256=hashlib.sha256(src.read_bytes()).hexdigest(),hazard_fix=hz,hazard_scan=dict(sites=scan['sites']),kind='chain512'))
(W/'specs/continuation.json').write_text(json.dumps(rows,indent=2)+'\n');print('CONTINUATION',len(rows),flush=True)
