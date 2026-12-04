# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Read the immutable tuning rows without importing GPU libraries."""
import csv,json
from pathlib import Path
w=Path('/workspace');cfg=w/'sources/aiter/aiter/configs';m=json.loads((w/'specs/manifest.json').read_text());paths=[cfg/'a8w8_blockscale_mxscale_bpreshuffle_tuned_gemm.csv',cfg/'model_configs/dsv4_a8w8_blockscale_mxscale_bpreshuffle_tuned_gemm.csv',cfg/'model_configs/dsv41_a8w8_blockscale_mxscale_bpreshuffle_tuned_gemm.csv']
found={}
for p in paths:
 for r in csv.DictReader(p.open()):
  for row in m:
   if (r['M'],r['N'],r['K'])==tuple(str(row[k]) for k in ('N','M','K')) and r['gfx']=='gfx950' and r['cu_num']=='256':found.setdefault(row['shape'],[]).append(dict(file=p.name,**r))
(w/'specs/tuned-source-rows.json').write_text(json.dumps(found,indent=2)+'\n')
for row in m:
 if row['N']>32:print(row['shape'],[(r['w_scale_block'],r['kernelName']) for r in found.get(row['shape'],[])])
