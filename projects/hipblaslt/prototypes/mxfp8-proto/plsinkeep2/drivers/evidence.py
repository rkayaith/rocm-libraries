# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,sys,os
W=Path('/dev/shm/rkayaith-plsinkeep2-20261209/workspace');os.chdir(W);sys.argv=[str(W/'drivers/full.py'),'6','specs/evidence.json'];src=(W/'drivers/full.py').read_text();exec(src[:src.index('for r in rows:')]);r=rows[0]
args=sum((['--v',v['spec']] for v in r['variants']),[]);env=dict(ASMLAB_T=r['N'],ASMLAB_H1=r['K'],ASMLAB_H2=r['M'],RT_XROT=1,RT_SLOTS=r['slots'],RT_REPEAT=20,RT_STRESS=300,RT_BITWISE_BASE=(W/'specs/evidence-pairs.txt').read_text())
before=wait_idle();ret,ss=invoke(['python','patches/rt.py','check','results/cap/hipbmm-'+r['shape'],'--out','results/evidence.json',*args],env,'results/evidence.log');after=wait_idle()
assert ret==0,ret
d=json.loads((W/'results/evidence.json').read_text());assert all(v['ok'] and v['deterministic'] and v['stress_mismatches']==0 for v in d['check'].values());assert all(d['check'][v['label']]['bitwise_equal_frozen'] for v in r['variants'] if not v['label'].startswith(('frozen_','diag_')))
(W/'results/evidence-gate.json').write_text(json.dumps(dict(pass_=True,before=before,after=after,samples=ss),indent=2)+'\n');print('EVIDENCE_DONE',len(r['variants']))
