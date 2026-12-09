# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess as s,time,os,signal,shutil
R=Path('/dev/shm/rkayaith-smalltile-20261209');A=R/'workspace';W=R/'gpu5/workspace';pid=int((A/'results/round2-transition-parent.txt').read_text());kids=Path(f'/proc/{pid}/task/{pid}/children').read_text().split()
for child in kids:
 while Path(f'/proc/{child}/status').exists() and not any(x.startswith('State:') and 'Z' in x for x in Path(f'/proc/{child}/status').read_text().splitlines()):time.sleep(5)
while len(s.check_output(['docker','top','rkayaith-aiter-custom-hipblaslt-image-proto-fullci-smalltile-gpu5','-eo','pid'],text=True).split()[1:])>1:time.sleep(5)
assert '--remaining-on-gpu5' in Path(f'/proc/{pid}/cmdline').read_bytes().decode();os.kill(pid,signal.SIGKILL)
for parent in [W/'results',W/'results/validation']:
 for p in parent.glob('r2-*'):
  if p.is_file():shutil.copy2(p,p.with_name('two-mode-'+p.name))
f=(W/'results/round2-final-worker.log').open('w');p=s.Popen(['python3',str(A/'drivers/worker_round2.py'),'5','--all-short-gpu5'],stdout=f,stderr=s.STDOUT);(W/'results/round2-final-worker-pid.txt').write_text(str(p.pid));print('FINAL_THREE_MODE_GPU5',p.pid,flush=True)
