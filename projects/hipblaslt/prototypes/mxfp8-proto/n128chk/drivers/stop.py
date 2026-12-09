# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import subprocess as sp,json,time
from pathlib import Path
W=Path(__file__).resolve().parents[1];C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-n128chk-gpu6';R='/dev/shm/rkayaith-n128chk-gpu6-20261209'
a=json.loads(sp.check_output(['docker','inspect',C]))[0]
assert a['Config']['Labels']['task']=='round8/n128chk/gpu6'
assert all(m['Source'].startswith(R+'/') or m['Source'].startswith('/dev/shm/rkayaith-mi355prep-20261207/') and not m['RW'] for m in a['Mounts'])
top=sp.check_output(['docker','top',C,'-eo','pid,args'],text=True);assert all('sleep infinity' in l for l in top.splitlines()[1:]),top
sp.run(['docker','stop',C],check=True)
a=json.loads(sp.check_output(['docker','inspect',C]))[0];assert not a['State']['Running']
b=Path('/sys/bus/pci/devices/0000:e5:00.0');d=dict(stopped=True,time=time.time(),container=C,task=a['Config']['Labels']['task'],state=a['State'],mounts=a['Mounts'],final_gpu_busy_percent=int((b/'gpu_busy_percent').read_text()),final_vram_bytes=int((b/'mem_info_vram_used').read_text()),processes=json.loads(sp.check_output(['amd-smi','process','-g','6','--json'])))
(W/'results/final-stop-audit.json').write_text(json.dumps(d,indent=2)+'\n');print('STOPPED',C)
