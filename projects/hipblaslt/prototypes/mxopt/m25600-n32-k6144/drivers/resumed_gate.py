# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Wait for the contracted disk/idle gates, then start only our labeled container."""
from pathlib import Path
import json,datetime as dt,subprocess as sp,shutil,time
W=Path(__file__).resolve().parents[1]
C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-conv25600'
B=Path('/sys/bus/pci/devices/0000:85:00.0')
state=json.loads(sp.check_output(['docker','inspect',C]))[0]
assert state['Config']['Labels']['task']=='round8/conv25600'
assert state['Config']['Labels']['workspace']=='aiter-custom-hipblaslt-image'
assert not state['State']['Running']
assert all(m['Source'].startswith('/dev/shm/rkayaith-conv25600-20261210/') or m['Source'].startswith('/dev/shm/rkayaith-mi355prep-20261207/') and not m['RW'] for m in state['Mounts'])
end=dt.datetime.fromisoformat((W/'results/gpu-grant-end.txt').read_text().strip())
while dt.datetime.now(dt.timezone.utc)<end-dt.timedelta(minutes=30):
 if (W/'results/resumed-gate-cancel').exists():print('CANCELLED_WITHOUT_GPU_WORK',flush=True);raise SystemExit(2)
 free=shutil.disk_usage('/').free
 if free<50*2**30:print('DISK_GATE_WAIT',free/2**30,flush=True);time.sleep(20);continue
 data=json.loads(sp.check_output(['amd-smi','process','-g','4','--json']))
 procs=[r['process_info'] for g in data for r in g.get('process_list',[]) if isinstance(r.get('process_info'),dict)]
 idle=int((B/'gpu_busy_percent').read_text())==0 and all(q['memory_usage']['vram_mem']['value']==0 for q in procs)
 if not idle:print('GPU_GATE_WAIT',flush=True);time.sleep(10);continue
 state=json.loads(sp.check_output(['docker','inspect',C]))[0];assert state['Config']['Labels']['task']=='round8/conv25600'
 sp.run(['docker','start',C],check=True)
 guard=sp.Popen(['python3','drivers/grant_guard.py'],cwd=W,stdout=(W/'results/resumed-grant-guard.log').open('w'),stderr=sp.STDOUT)
 (W/'results/resumed-grant-guard.pid').write_text(str(guard.pid)+'\n')
 (W/'results/resumed-gate-pass.json').write_text(json.dumps(dict(time=dt.datetime.now(dt.timezone.utc).isoformat(),root_free_bytes=free,container=C,guard_pid=guard.pid),indent=2)+'\n')
 raise SystemExit(sp.call(['python3','drivers/batch.py','specs/round2-resumed-panel-hand-cost.json'],cwd=W))
print('INSUFFICIENT_GRANT_REMAINING',flush=True);raise SystemExit(2)
