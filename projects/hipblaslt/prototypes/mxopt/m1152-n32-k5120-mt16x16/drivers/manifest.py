# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib
W=Path(__file__).resolve().parents[1]
rows=json.loads((W/'specs/chain.json').read_text())
manifest=[]
for M,slots in [(1152,70),(1792,45)]:
 shape=f'32_5120_{M}';variants=[dict(label='prod',spec='prod=plain:prod:0:0')]
 for index,row in enumerate(rows):
  layout='p' if any(x.startswith('AIHPBLAS-5998-preshuffle') for x in row['mxopts']) else 'plain'
  for mode in (1,0):
   path=W/'generated'/str(M)/f"{row['label']}-plsin{mode}.s"
   label=f'g{index}'+('_off' if mode==0 else '')
   suffix=f'{M//8}:0x40010001:block=64,info0=1,nosk=1' if index else f'{M//32}:0x40010001:sk={M}/32/5120/32/32/512/1/{M//32},block=64,info0=0'
   variants.append(dict(label=label,spec=f'{label}={layout}:/workspace/{path.relative_to(W)}:{suffix}',sha256=hashlib.sha256(path.read_bytes()).hexdigest()))
  hand='old_schedule' if row['label']=='copy_issue_order' else row['label']
  path=W/'reference-hand'/f'{shape}-{hand}.s';label=f'h{index}'
  variants.append(dict(label=label,spec=f'{label}={layout}:/workspace/{path.relative_to(W)}:{suffix}',sha256=hashlib.sha256(path.read_bytes()).hexdigest()))
 manifest.append(dict(shape=shape,id='convmt16-'+shape,M=M,N=32,K=5120,slots=slots,variants=variants,sustained_required=False))
for row in manifest:
 (W/'specs'/f"manifest-{row['M']}.json").write_text(json.dumps([row],indent=2)+'\n')
(W/'specs/manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
print('MANIFEST_DONE')
