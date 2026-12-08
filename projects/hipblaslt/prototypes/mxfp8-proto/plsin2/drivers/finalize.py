# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,subprocess as sp
W=Path(__file__).resolve().parents[1];C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-plsin2';d=json.loads(sp.check_output(['docker','inspect',C]))[0];assert d['Config']['Labels']['task']=='round8/plsin2';assert next(m for m in d['Mounts'] if m['Destination']=='/workspace')['Source']==str(W)
sp.run(['docker','exec',C,'bash','-c','source patches/env.sh; python drivers/disassemble_defaults.py'],check=True)
sp.run(['docker','stop',C],check=True)
d=json.loads(sp.check_output(['docker','inspect',C]))[0];assert not d['State']['Running'];(W/'results/final-stop-audit.json').write_text(json.dumps(dict(container=C,container_stopped=True,state=d['State']),indent=2)+'\n')
