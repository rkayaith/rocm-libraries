# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,csv,hashlib
W=Path(__file__).resolve().parents[1];A=Path('/dev/shm/rkayaith-mi355prep-20261207/env/sources/aiter');out=[]
p=A/'aiter/configs/model_configs/dsv41_a8w8_blockscale_mxscale_bpreshuffle_tuned_gemm.csv';rows=list(csv.DictReader(p.open()));h=hashlib.sha256(p.read_bytes()).hexdigest()
for r in json.loads((W/'specs/manifest.json').read_text()):
 q=[x for x in rows if x['gfx']=='gfx950' and x['cu_num']=='256' and int(x['M'])==r['N'] and int(x['N'])==r['M'] and int(x['K'])==r['K']];assert len(q)==1
 out.append(dict(shape=r['shape'],hipblaslt_dimensions=dict(M=r['M'],N=r['N'],K=r['K']),pytorch_dimensions=dict(M=r['N'],N=r['M'],K=r['K']),csv_row=q[0],source=str(p.relative_to(A)),source_sha256=h,source_revision='78f416704fa989cc9db3765bcdccc10f89e8afb8'))
(W/'specs/flydsl-config.json').write_text(json.dumps(out,indent=2)+'\n')
