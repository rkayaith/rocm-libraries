# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess as s,time,shutil
R=Path('/dev/shm/rkayaith-smalltile-20261209');A=R/'workspace';W=R/'gpu5/workspace';log=W/'results/round2-remaining-worker.log'
while 'ROUND2_WORKER_DONE' not in log.read_text():time.sleep(5)
# Preserve the completed two-mode measurements; the three-mode shortlist gets fresh validation/paired sets when it changes.
for p in (W/'results').glob('r2-*'):
 if p.is_file():shutil.copy2(p,p.with_name('two-mode-'+p.name))
for p in (W/'results/validation').glob('r2-*'):
 if p.is_file():shutil.copy2(p,p.with_name('two-mode-'+p.name))
f=(W/'results/round2-final-worker.log').open('w');p=s.Popen(['python3',str(A/'drivers/worker_round2.py'),'5','--all-short-gpu5'],stdout=f,stderr=s.STDOUT);(W/'results/round2-final-worker-pid.txt').write_text(str(p.pid));print('DP_SK_GPU5',p.pid,flush=True)
