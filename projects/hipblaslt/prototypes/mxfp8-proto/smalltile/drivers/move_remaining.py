# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess as s,time
R=Path('/dev/shm/rkayaith-smalltile-20261209');A=R/'workspace';W=R/'gpu5/workspace';log=W/'results/round2-worker.log'
while 'ROUND2_WORKER_DONE' not in log.read_text():time.sleep(5)
f=(W/'results/round2-remaining-worker.log').open('w');p=s.Popen(['python3',str(A/'drivers/worker_round2.py'),'5','--remaining-on-gpu5'],stdout=f,stderr=s.STDOUT);(W/'results/round2-remaining-worker-pid.txt').write_text(str(p.pid));print('REMAINING_GPU5',p.pid,flush=True)
