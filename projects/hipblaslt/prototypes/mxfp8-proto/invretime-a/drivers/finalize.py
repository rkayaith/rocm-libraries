from pathlib import Path
import subprocess as sp,json,time,shutil,sys,hashlib
W=Path(__file__).resolve().parents[1];C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-invretime-a'
pid=int(sys.argv[1])
while (Path('/proc')/str(pid)).exists():time.sleep(5)
assert 'BATCH_DONE 5' in (W/'results/batch.log').read_text(),'batch incomplete; no final smoke or stop performed'
assert shutil.disk_usage('/').free>=50*2**30
busy=Path('/sys/bus/pci/devices/0000:e5:00.0/gpu_busy_percent');vram=busy.with_name('mem_info_vram_used')
while int(busy.read_text())!=0 or int(vram.read_text())>=400000000:time.sleep(5)
c=json.loads(sp.check_output(['docker','inspect',C]))[0];assert c['Config']['Labels']['task']=='round8/invretime-a';m={q['Destination']:q for q in c['Mounts']};assert m['/workspace']['Source']==str(W);assert not m['/opt/rocm']['RW']
with (W/'results/torch-smoke.log').open('w') as f:sp.run(['docker','exec',C,'bash','-c','source patches/env.sh; python patches/smoke_torch.py'],stdout=f,stderr=sp.STDOUT,check=True)
sp.run(['docker','stop',C],check=True)
c=json.loads(sp.check_output(['docker','inspect',C]))[0];assert not c['State']['Running'];(W/'results/final-stop-audit.json').write_text(json.dumps(dict(container=C,running=False,exit_code=c['State']['ExitCode'],finished_at=c['State']['FinishedAt'],physical_gpu=6,root_free_bytes=shutil.disk_usage('/').free),indent=2)+'\n')
files=[]
for root in [W/'patches',W/'asmlab']:
 for p in root.rglob('*'):
  if p.is_file() and '__pycache__' not in p.parts and p.suffix not in ['.o','.so','.pyc']:
   files.append(dict(path=str(p.relative_to(W)),sha256=hashlib.sha256(p.read_bytes()).hexdigest()))
(W/'results/harness-hashes.json').write_text(json.dumps(files,indent=2)+'\n')
with (W/'STATUS.md').open('a') as f:f.write('\nAll five shape batches finished; own torch/library smoke passed, task container stopped and final resource audit recorded.\n')
print('FINALIZE_DONE',flush=True)
