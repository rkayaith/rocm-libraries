# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Continue sequentially after the recorded main timer; never overlap GPU4 batches."""
from pathlib import Path
import subprocess as sp,os,time,shutil,json
W=Path(__file__).resolve().parents[1]
pid=int((W/'results/owned-timer-pid.txt').read_text())
while Path(f'/proc/{pid}').exists():time.sleep(10)
if 'TIMING_FINISHED' not in (W/'results/timing.log').read_text():raise SystemExit('Main timer did not finish successfully')
stages=[('hazard-final-validation',['python3','-u','patches/validate.py'],dict(HAZARD_FINAL_SWEEP='1')),('hazard-final-timing',['python3','-u','patches/hazard_timing.py'],{}),('continuation-validation',['python3','-u','patches/validate.py'],dict(CHAIN_SWEEP='1',CHAIN_FILE='specs/continuation.json',VALIDATION_PREFIX='cont-')),('continuation-timing',['python3','-u','patches/timing.py'],dict(CHAIN_FILE='specs/continuation.json',TIMING_PREFIX='cont-')),('final-validation',['python3','-u','patches/validate.py'],dict(FINAL_SWEEP='1'))]
for name,cmd,extra in stages:
 free=shutil.disk_usage('/').free;print('DISK_FREE_GIB',round(free/2**30,2),name,flush=True)
 if free<100*2**30:raise SystemExit('PAUSED_DISK_LT_100_GIB')
 with open(W/f'results/{name}.log','w') as log:
  p=sp.Popen(cmd,cwd=W,env=dict(os.environ,**extra),stdout=log,stderr=sp.STDOUT);(W/f'results/owned-{name}-pid.txt').write_text(str(p.pid)+'\n');ret=p.wait()
 if ret:raise SystemExit(f'{name} failed: {ret}')
 if name.endswith('validation') and 'FAILED' in (W/f'results/{name}.log').read_text():raise SystemExit(f'{name}: validation failures need investigation')
 print('FINISHED',name,flush=True)
print('NEXT_STAGES_FINISHED',flush=True)
