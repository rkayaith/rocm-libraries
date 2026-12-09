# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Aggregate immutable completed snapshots for final reporting."""
import json
from pathlib import Path
W=Path(__file__).resolve().parents[1]
shapes=['32_1280_4096','32_1280_8192','32_2048_5120','128_1280_4096'];rows=[];diags=[];static=[];sources=[];pres=[];cpu=[]
for sh in shapes:
 first=sh==shapes[0]
 mp=W/('specs/ready2-completed-32_1280_4096.json' if first else f'specs/completed-{sh}-final.json')
 if not mp.exists():continue
 rows.extend(json.loads(mp.read_text()))
 dp=W/('specs/ready2-32_1280_4096-diagnostics.json' if first else f'specs/completed-{sh}-diagnostics.json');diags.extend(json.loads(dp.read_text()))
 prefix='ready2-32_1280_4096' if first else f'completed-{sh}'
 runtime=json.loads((W/f'results/{prefix}-runtime-static.json').read_text());static.extend(runtime['rows'])
 sources.extend(json.loads((W/f'results/{prefix}-final-source-audit.json').read_text()));pres.extend(json.loads((W/f'results/{prefix}-preservation-audit.json').read_text()));cpu.extend(json.loads((W/f'results/{prefix}-static.json').read_text()))
(W/'specs/final-manifest.json').write_text(json.dumps(rows,indent=2)+'\n');(W/'specs/diagnostics.json').write_text(json.dumps(diags,indent=2)+'\n')
for p,d in [('runtime-static.json',dict(compiler=runtime['compiler'],rows=static)),('final-source-audit.json',sources),('preservation-audit.json',pres),('static.json',cpu)]: (W/'results'/p).write_text(json.dumps(d,indent=2)+'\n')
print('MERGED',len(rows))
