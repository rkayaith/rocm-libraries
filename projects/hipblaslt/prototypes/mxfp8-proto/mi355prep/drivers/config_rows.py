# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Query the unchanged AITER config dispatcher for all scoped shapes."""
from pathlib import Path
import csv,json,hashlib
from aiter.ops import gemm_op_a8w8 as op
from aiter.utility import dtypes
W=Path('/workspace');p=Path('/env/sources/aiter/aiter/configs/model_configs/dsv41_a8w8_blockscale_mxscale_bpreshuffle_tuned_gemm.csv')
assert hashlib.sha256(p.read_bytes()).hexdigest()=='133bfa0464af3dc9459d308b45a0cafcb1a77d6e3c9277750efa0851e731b991'
assert op.get_gfx()=='gfx950' and op.get_cu_num()==256
csvrows=list(csv.DictReader(p.open()));results=[]
for r in json.loads((W/'specs/manifest.json').read_text()):
 expected=next(x for x in csvrows if (x['gfx'],x['cu_num'],int(x['M']),int(x['N']),int(x['K']),x['w_scale_block'])==('gfx950','256',r['N'],r['M'],r['K'],'32x32'))
 actual=op.get_mxscale_bpreshuffle_config(r['N'],r['M'],r['K'],'32x32');assert actual is not None
 assert actual['kernelName']==expected['kernelName'] and actual['libtype']==expected['libtype'] and str(actual['kernelId'])==expected['kernelId']
 results.append(dict(M=r['M'],N=r['N'],K=r['K'],shape=r['shape'],csv_row=expected,actual_config=actual,same_as_mi350x=True))
(W/'results/flydsl-config-rows.json').write_text(json.dumps(dict(config_path=str(p),sha256=hashlib.sha256(p.read_bytes()).hexdigest(),gfx=op.get_gfx(),cu_num=op.get_cu_num(),shapes=results),indent=2,default=str)+'\n')
print('CONFIG_ROWS_MATCH',len(results),flush=True)
