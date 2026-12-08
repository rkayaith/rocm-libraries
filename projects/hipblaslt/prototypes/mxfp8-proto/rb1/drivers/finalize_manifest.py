# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json
W=Path(__file__).resolve().parents[1];rs=json.loads((W/'specs/accepted-candidates.json').read_text());base=json.loads((W/'specs/manifest.json').read_text());r=next(x for x in rs if x['M']==25600);b=next(x for x in base if x['M']==25600)
r['variants']=b['variants'][:2];r['path_rows']=r['path_rows'][:2];r['final']='n25600_tuned';r['port_stopped']='n25600_ring3';r['stop_reason']='The branch-default LDS-ring port fails strict FP32, determinism and 300-launch stress validation after branch/child resource reconciliation and clean hazard padding; stop at the validated generated tuned row under rebuild-COMMON.md.'
(W/'specs/manifest-all-candidates.json').write_text(json.dumps(base,indent=2)+'\n');(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n')
(W/'evidence').mkdir(exist_ok=True)
(W/'evidence/exceptions.json').write_text(json.dumps([dict(M=x['M'],N=x['N'],K=x['K'],last_validated=x['final'],stopped_before=x['port_stopped'],reason=x['stop_reason']) for x in rs],indent=2)+'\n')
print('FINAL_CHAINS',[(r['M'],len(r['variants']),r['final']) for r in rs])
