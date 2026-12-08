# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json
W=Path(__file__).resolve().parents[1];rs=json.loads((W/'specs/manifest.json').read_text());n=json.loads((W/'specs/n25600-manifest.json').read_text())[0]
for r in rs:
 r['id']='rb1-'+r['shape']
 if r['M'] in [1152,1792]:
  r['variants']=r['variants'][:4];r['path_rows']=r['path_rows'][:4];r['final']=r['variants'][-1]['label'];r['port_stopped']='early_partial_only';r['stop_reason']='The branch-default early-partial port fails strict FP32, determinism and stress validation despite clean hazard padding and explicit cached-state/resource reconciliation; retain the validated last-arrival reduction and stop this chain under rebuild-COMMON.md.'
 else:r['variants']=r['variants'][:2]+n['variants'][2:];r['path_rows']=n['path_rows'];r['final']=n['final']
(W/'specs/accepted-candidates.json').write_text(json.dumps(rs,indent=2)+'\n')
