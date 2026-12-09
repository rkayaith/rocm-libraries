# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess as s,os,signal,time,json,shutil
R=Path('/dev/shm/rkayaith-smalltile-20261209');A=R/'workspace'
for g in [3,5]:
 W=R/f'gpu{g}/workspace';pid=int((W/'results/round2-worker-pid.txt').read_text());C=f'rkayaith-aiter-custom-hipblaslt-image-proto-fullci-smalltile-gpu{g}'
 while len(s.check_output(['docker','top',C,'-eo','pid'],text=True).split()[1:])>1:time.sleep(5)
 assert str(A/'drivers/worker_round2.py') in Path(f'/proc/{pid}/cmdline').read_bytes().decode().replace('\0',' ');os.kill(pid,signal.SIGKILL)
 for p in (W/'results').glob('r2-*.gate.json'):
  if not json.loads(p.read_text()).get('pass_'):
   stem=p.name.removesuffix('.gate.json')
   for suffix in ['.gate.json','.json','.log']:
    src=p.with_name(stem+suffix)
    if src.exists():shutil.copy2(src,p.with_name(stem+'-before-gatefix'+suffix))
 log=W/'results/round2-worker.log';log.rename(log.with_name('round2-worker-before-gatefix.log'));f=log.open('w');p=s.Popen(['python3',str(A/'drivers/worker_round2.py'),str(g)],stdout=f,stderr=s.STDOUT);(W/'results/round2-worker-pid.txt').write_text(str(p.pid));print('RESUMED',g,p.pid,flush=True)
