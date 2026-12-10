# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Stop only the labeled task container after all authorized GPU work ends."""
from pathlib import Path
import sys,json,subprocess as sp,time,shutil
sys.argv=['batch','specs/round2-fallback-mapping.json']
exec((Path(__file__).with_name('batch.py')).read_text().split('for r in rows:')[0])
assert all(json.loads((W/f'results/round2-optional-features-plsin{m}.json').read_text())['pass_'] for m in [0,1])
def snapshot():
 d=json.loads(sp.check_output(['amd-smi','process','-g','4','--json']));procs=[]
 for gpu in d:
  for row in gpu.get('process_list',[]):
   q=row.get('process_info')
   if isinstance(q,dict):procs.append(dict(pid=q['pid'],ours=q['pid'] in OWN,vram=q['memory_usage']['vram_mem']['value'],gfx_ns=q['usage']['gfx']['value']))
 return dict(t=time.time(),busy=int((B/'gpu_busy_percent').read_text()),vram=int((B/'mem_info_vram_used').read_text()),procs=procs)
before=wait_idle();state=json.loads(sp.check_output(['docker','inspect',C]))[0];assert state['Config']['Labels']['task']=='round8/conv25600'
was_running=state['State']['Running']
if was_running:sp.run(['docker','stop',C],check=True)
time.sleep(3)
state=json.loads(sp.check_output(['docker','inspect',C]))[0];after=snapshot();free=shutil.disk_usage('/').free
record=dict(container=C,was_running=was_running,stopped=not state['State']['Running'],before=before,after=after,root_free_bytes=free)
assert record['stopped'] and idle(after) and free>=50*2**30
(W/'results/final-resource-state.json').write_text(json.dumps(record,indent=2)+'\n')
print('OWN_CONTAINER_STOPPED_GPU4_IDLE',flush=True)
