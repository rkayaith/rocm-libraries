# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Pull only small evidence, retaining separate GPU launch logs."""
import subprocess
from pathlib import Path
W=Path(__file__).resolve().parents[1]
remote='rkayaith@cv350-tnndh2-b04-2.tnn.dcgpu:/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/'
for gpu in (6,5,4):
    root='chaincap-b'+('-g'+str(gpu) if gpu!=6 else '')
    cmd=['rsync','-rz','-e','ssh -o ControlMaster=auto -o ControlPersist=600 -o ControlPath=/tmp/r7-setup-%r@%h:%p','--exclude=build/','--exclude=haz-tmp/','--exclude=*.bin','--exclude=*.pt','--exclude=cap/','--exclude=discard*']
    if gpu!=6:
        cmd+=['--exclude=batch.log','--exclude=own-pids.jsonl','--exclude=orchestrator.pid','--exclude=environment-audit.json']
    subprocess.run(cmd+[remote+root+'/results/',str(W/'results')+'/'],check=True,stdout=subprocess.DEVNULL)
    if gpu!=6:
        for name in ('batch.log','own-pids.jsonl','orchestrator.pid','environment-audit.json'):
            subprocess.run(['rsync','-rz','-e','ssh -o ControlMaster=auto -o ControlPersist=600 -o ControlPath=/tmp/r7-setup-%r@%h:%p',remote+root+'/results/'+name,str(W/'results'/(name.replace('.', '-g'+str(gpu)+'.',1)))],check=True,stdout=subprocess.DEVNULL)
if (W / 'results/rebalance.json').exists():
    for name in ('manifest.json', 'gpu-assignment.json'):
        subprocess.run(['rsync', '-rz', '-e', 'ssh -o ControlMaster=auto -o ControlPersist=600 -o ControlPath=/tmp/r7-setup-%r@%h:%p', remote + 'chaincap-b/specs/' + name, str(W / 'specs' / name)], check=True, stdout=subprocess.DEVNULL)
