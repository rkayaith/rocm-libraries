# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess as sp,json,os
W=Path(__file__).resolve().parents[1];reports=[]
final=json.loads((W/'evidence/span-trim.json').read_text());lookup={(r['M'],r['label'],r['mode']):r['sha256'] for r in final}
for r in json.loads((W/'specs/prefixes.json').read_text()):
 env=dict(os.environ,CONV_SOURCE_ROOT=str(W/'prefixes'/r['opt']),CONV_OUTPUT='prefix-generated',CONV_RECORD='prefix-generation.json',CONV_ALLOWED=','.join(r['available']))
 with (W/'evidence'/('prefix-'+r['opt']+'.log')).open('w') as f:sp.run(['python','-B',str(W/'drivers/generate.py')],env=env,stdout=f,stderr=sp.STDOUT,check=True)
 generated=json.loads((W/'evidence/prefix-generation.json').read_text());assert all(lookup[(x['M'],x['label'],x['mode'])]==x['sha256'] for x in generated),r
 reports.append(dict(r,kernels=len(generated),identical=True));(W/'evidence/prefix-checks.json').write_text(json.dumps(reports,indent=2)+'\n');print(r['opt'],len(generated),'PASS',flush=True)
