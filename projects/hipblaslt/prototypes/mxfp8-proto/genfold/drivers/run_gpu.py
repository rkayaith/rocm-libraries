# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Host pipeline for one authorized physical GPU; each child retains the live grant/activity gates."""
from pathlib import Path
import json,os,subprocess as sp,sys
W=Path(__file__).resolve().parents[1];n=int(sys.argv[1]);gpu={32:4,128:5}[n]
from grant import require
require(gpu);os.chdir(W);os.environ['GENFOLD_GPU']=str(gpu)
for args,log in [(['python3','drivers/batch.py',f'specs/n{n}-full.json'],f'results/n{n}-batch.log'),(['python3','drivers/generic.py',f'specs/n{n}-full.json',f'n{n}-full'],f'results/n{n}-generic.log')]:
 with (W/log).open('w') as f:sp.run(args,stdout=f,stderr=sp.STDOUT,check=True)
C=f'rkayaith-aiter-custom-hipblaslt-image-proto-fullci-genfold-gpu{gpu}'
d=json.loads(sp.check_output(['docker','inspect',C]))[0];assert d['Config']['Labels']['task']=='round8/genfold' and d['Config']['Labels']['physical_gpu']==str(gpu)
sp.run(['docker','exec',C,'bash','-c',f'source patches/env.sh; python drivers/default_disasm.py {n}'],check=True)
(W/f'results/n{n}-pipeline-done.json').write_text(json.dumps(dict(N=n,gpu=gpu,complete=True))+'\n')
print('PIPELINE_DONE',n,flush=True)
