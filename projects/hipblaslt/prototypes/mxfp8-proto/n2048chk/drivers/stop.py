# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,subprocess as sp,shutil,os
W=Path(__file__).resolve().parents[1];GPU=int(os.environ['SPECFIRST_GPU']);assert GPU==7;C=f'rkayaith-aiter-custom-hipblaslt-image-proto-fullci-n2048chk-gpu{GPU}';root=f'/dev/shm/rkayaith-n2048chk-gpu{GPU}-20261209'
c=json.loads(sp.check_output(['docker','inspect',C]))[0]
assert c['Config']['Labels']['task']==f'round8/n2048chk/gpu{GPU}'
assert all(m['Source'].startswith(root+'/') or m['Source'].startswith('/dev/shm/rkayaith-mi355prep-20261207/') and not m['RW'] for m in c['Mounts'])
sp.run(['docker','stop',C],check=True);c=json.loads(sp.check_output(['docker','inspect',C]))[0];assert not c['State']['Running']
audit=dict(container=C,container_stopped=True,state=c['State'],image=c['Image'],root_free_GiB=shutil.disk_usage('/').free/2**30)
review=W/'specs/review-chain.json'
if review.exists():
 r=json.loads(review.read_text())[0];v=next(v for v in r['variants'] if v['label']==r['final'])
 audit.update(completed_review_final=r['final'],completed_review_source_sha256=v['sha256'])
(W/'results/final-stop-audit.json').write_text(json.dumps(audit,indent=2)+'\n');print('STOPPED',C)
