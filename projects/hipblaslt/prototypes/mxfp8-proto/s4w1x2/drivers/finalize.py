# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,subprocess as sp,shutil,datetime
W=Path(__file__).resolve().parents[1];C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-s4w1x2'
assert 'BATCH_DONE 3' in (W/'results/batch.log').read_text()
c=json.loads(sp.check_output(['docker','inspect',C]))[0];assert c['Config']['Labels']['task']=='round8/s4w1x2';assert c['Name']=='/'+C
assert next(m['Source'] for m in c['Mounts'] if m['Destination']=='/workspace')==str(W)
assert shutil.disk_usage('/').free>=50*2**30
sp.run(['docker','exec',C,'bash','-c','set -e; source patches/env.sh; python drivers/disassemble_defaults.py'],check=True)
for sub in ['static','metric','process']:
 d=json.loads(sp.check_output(['amd-smi',sub,'-g','7','--json']));(W/f'results/final-gpu-{sub}.json').write_text(json.dumps(d,indent=2)+'\n')
sp.run(['docker','stop',C],check=True)
c=json.loads(sp.check_output(['docker','inspect',C]))[0];assert not c['State']['Running']
q=dict(name=C,running=False,image=c['Image'],labels=c['Config']['Labels'],mounts=c['Mounts'],devices=c['HostConfig']['Devices'],utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),root_free_bytes=shutil.disk_usage('/').free,state=c['State'])
(W/'results/final-stop-audit.json').write_text(json.dumps(q,indent=2)+'\n')
print('FINALIZED',flush=True)
