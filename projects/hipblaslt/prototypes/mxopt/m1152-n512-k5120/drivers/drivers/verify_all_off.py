# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess as sp, os, json, hashlib
W=Path(__file__).resolve().parents[1]
prefixes=json.loads((W/'specs/prefixes.json').read_text());native=next(q['sha'] for q in prefixes if q['opt']=='native-fix')
for run,root in [('all-off-fixed',W/'verification/trees'/native),('all-off-final',W/'checkout')]:
 env=dict(os.environ,MXBASE_ROOT=str(root),GEN_PARAMETER_OFF='1',GEN_EVIDENCE='verification/'+run)
 with (W/'results'/f'{run}.log').open('w') as f:ret=sp.call(['python',str(W/'drivers/generate_chain.py')],env=env,stdout=f,stderr=sp.STDOUT)
 assert ret==0,run
rows=json.loads((W/'verification/all-off-final/generated-chain.json').read_text());fixed=json.loads((W/'verification/all-off-fixed/generated-chain.json').read_text());assert [r['sha256'] for r in rows]==[r['sha256'] for r in fixed]
(W/'verification/all-off-checks.json').write_text(json.dumps(dict(pass_=True,kernels=len(rows),native_fix=native,records=[dict(name=q['name'],mode=q['requested_plsin'],sha256=q['sha256']) for q in rows]),indent=2)+'\n')
print('PASS',len(rows),'n512 all-off kernels',flush=True)
