# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Stop only this task's verified container after the benchmark batch finishes."""
import json,subprocess as sp,datetime,time
from pathlib import Path
W=Path(__file__).resolve().parents[1];C='rkayaith-aiter-custom-hipblaslt-image-proto-r7-nt2048';B=Path('/sys/bus/pci/devices/0000:98:00.0')
assert (W/'results/bench.log').read_text().splitlines()[-1]=='DONE 6 shapes'
c=json.loads(sp.check_output(['docker','inspect',C]))[0]
assert c['Config']['Labels']['task_root']==str(W)
assert next(m for m in c['Mounts'] if m['Destination']=='/workspace')['Source']==str(W)
sp.run(['docker','stop',C],check=True)
time.sleep(4)
c=json.loads(sp.check_output(['docker','inspect',C]))[0]
assert not c['State']['Running'] and c['State']['Pid']==0
record=dict(time_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),name=c['Name'],image=c['Image'],host_kernel=sp.check_output(['uname','-r'],text=True).strip(),state=c['State'],task_labels={k:v for k,v in c['Config']['Labels'].items() if k in ('workspace','task','task_root')},busy=int((B/'gpu_busy_percent').read_text()),vram=int((B/'mem_info_vram_used').read_text()))
record['amdgpu_driver_version']=Path('/sys/module/amdgpu/version').read_text().strip()
(W/'results/final-stop.json').write_text(json.dumps(record,indent=2)+'\n')
print(json.dumps(record,indent=2))
