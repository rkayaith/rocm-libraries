# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Stop only the labeled owned container after complete batches and archive."""
from pathlib import Path
import subprocess as sp,json,shutil,datetime
W=Path(__file__).resolve().parents[1];C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-regw'
assert 'FINAL_BATCHES_DONE' in (W/'results/run-final.log').read_text()
assert 'BATCH_DONE 2' in (W/'results/batch-small-postreorder.log').read_text()
assert (W/'specs/default-kernel-identity.json').exists()
c=json.loads(sp.check_output(['docker','inspect',C]))[0];assert c['Config']['Labels']['task']=='round8/regw'
process=json.loads(sp.check_output(['amd-smi','process','-g','2','--json']));b=Path('/sys/bus/pci/devices/0000:65:00.0')
assert int((b/'gpu_busy_percent').read_text())==0
assert not any(q['process_info']['memory_usage']['vram_mem']['value'] or q['process_info']['usage']['gfx']['value'] for g in process for q in g.get('process_list',[]) if isinstance(q.get('process_info'),dict))
sp.run(['docker','stop',C],check=True)
after=json.loads(sp.check_output(['docker','inspect',C]))[0];free=shutil.disk_usage('/').free
assert after['State']['Running'] is False and free>=50*2**30
out=dict(time_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),container=C,container_stopped=not after['State']['Running'],status=after['State']['Status'],image=after['Image'],physical_gpu=2,bdf='0000:65:00.0',busy_before_stop=0,process_before_stop=process,root_free_bytes=free,shared_rocm_prefix_preserved=True)
(W/'results/final-stop-audit.json').write_text(json.dumps(out,indent=2)+'\n');print('OWN_CONTAINER_STOPPED',flush=True)
