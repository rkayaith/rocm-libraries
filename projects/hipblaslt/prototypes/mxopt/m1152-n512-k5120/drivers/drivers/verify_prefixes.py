# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Check each consolidated owner against rows whose prerequisites already exist."""
from pathlib import Path
import subprocess as sp,os,json,hashlib
W=Path(__file__).resolve().parents[1];rows=json.loads((W/'specs/generation.json').read_text());prefixes=json.loads((W/'specs/prefixes.json').read_text());allowed=set();records=[]
cached={q['sha']:q for q in json.loads((W/'verification/prefix-checks.json').read_text())} if (W/'verification/prefix-checks.json').exists() else {}
for q in prefixes:
 if q['sha'] in cached:
  records.append(cached[q['sha']]); print('PREFIX_REUSED',q['opt'],q['sha'],flush=True); continue
 allowed=set(q['allowed']);root=W/'verification/trees'/q['sha'];env=dict(os.environ,MXBASE_ROOT=str(root),CONV_ALLOWED=','.join(allowed),MXBASE_RUN='prefix-'+q['sha'][:12])
 # Accepted kernels exercise all old variants and their parameter-only prefixes.
 with (W/'results'/('prefix-accepted-'+q['sha'][:12]+'.log')).open('w') as f:
  ret=sp.call(['python',str(W/'drivers/verify_accepted.py')],env=env,stdout=f,stderr=sp.STDOUT)
 assert ret==0,('accepted prefix',q)
 selected=[r['name'] for r in rows if {x.split('.')[0] for x in r['config']['MxOpts']} <= allowed]
 env.update(GEN_ROWS=','.join(selected),GEN_EVIDENCE='verification/n512-'+q['sha'][:12])
 with (W/'results'/('prefix-own-'+q['sha'][:12]+'.log')).open('w') as f:
  ret=sp.call(['python',str(W/'drivers/generate_chain.py')],env=env,stdout=f,stderr=sp.STDOUT)
 assert ret==0,('n512 prefix',q)
 d=json.loads((W/env['GEN_EVIDENCE']/'generated-chain.json').read_text())
 for r in d:
  expected=W/'evidence'/f"{r['name']}-plsin{r['requested_plsin']}.s"
  assert r['sha256']==hashlib.sha256(expected.read_bytes()).hexdigest(),('n512 prefix mismatch',q,r['name'],r['requested_plsin'])
 records.append(dict(**q,inherited_dependency_note='v7 lds-ring.mt128 internally calls preshuffle-to-registers without listing it in MxOpts; its accepted rows are checked from the register-owner prefix onward.',n512_kernels=len(d),accepted_record='verification/'+env['MXBASE_RUN']+'.json',pass_=True));print('PREFIX_PASS',q['opt'],q['sha'],len(d),flush=True)
(W/'verification/prefix-checks.json').write_text(json.dumps(records,indent=2)+'\n')
