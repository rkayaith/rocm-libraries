from pathlib import Path
import json,subprocess as sp,hashlib,shutil
W=Path('/dev/shm/rkayaith-rb3-20261208/workspace');C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-rb3';d=json.loads(sp.check_output(['docker','inspect',C]))[0];assert d['Config']['Labels']['task']=='round8/rb3';assert shutil.disk_usage('/').free>=50*2**30
r=json.loads((W/'specs/n2048-main-unfixed.json').read_text())[0];counts=[]
for v in r['variants']:
 if v['label']=='prod':continue
 local=W/'kernels'/f"2048-{v['label']}.s";original=local.with_suffix('.unfixed.s');shutil.copy2(local,original)
 src='/workspace/'+str(original.relative_to(W));dst='/workspace/'+str(local.relative_to(W));q=sp.run(['docker','exec',C,'bash','-c','source patches/env.sh; python patches/hazscan.py fix "$1" "$2"','fix',src,dst],capture_output=True,text=True);(W/'results'/f"hazfix-2048-{v['label']}.log").write_text(q.stdout+q.stderr)
 if q.returncode:print('ASSEMBLY_FAIL',v['label'],q.stderr[-2500:]);raise RuntimeError(v['label'])
 assert 'remaining 0' in q.stdout,q.stdout;v['sha256']=hashlib.sha256(local.read_bytes()).hexdigest();counts.append(q.stdout)
(W/'specs/n2048-main-manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('ALL_2048_ASSEMBLED',len(counts),flush=True)
