# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Run diagnostic gates and paired timing after the owned final-validation queue."""
from pathlib import Path
import os,time,subprocess as sp,shutil
W=Path(__file__).resolve().parents[1]
pid=int((W/'results/owned-stage-runner-pid.txt').read_text())
while Path(f'/proc/{pid}').exists():time.sleep(10)
for name,script,extra in [('diagnostic-validation','validate.py',dict(CHAIN_SWEEP='1',VALIDATION_PREFIX='diag-')),('diagnostic-timing','timing.py',dict(TIMING_PREFIX='diag-'))]:
    assert shutil.disk_usage('/').free>=100*2**30,'PAUSED_DISK_LT_100_GIB'
    with open(W/f'results/{name}.log','w') as log:
        p=sp.Popen(['python3','-u',f'patches/{script}'],cwd=W,env=dict(os.environ,CHAIN_FILE='specs/diagnostics.json',**extra),stdout=log,stderr=sp.STDOUT)
        (W/f'results/owned-{name}-pid.txt').write_text(str(p.pid)+'\n');ret=p.wait()
    assert ret==0 and 'FAILED' not in (W/f'results/{name}.log').read_text(),name
    print('FINISHED',name,flush=True)
print('DIAGNOSTIC_STAGES_FINISHED',flush=True)
