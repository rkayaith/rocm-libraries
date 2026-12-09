# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json
from annotations import required
W=Path(__file__).resolve().parents[1];B=W.parent
selected={'split5998':{'32_2048_5120','128_1280_4096','512_5120_1152'},'unbundle2':{'32_6144_25600','128_5120_1152'},'mt16trim':{'32_5120_1152','32_5120_1792'}}
ann={};audit=[]
for task,shapes in selected.items():
 data=json.loads((B/task/'results.json').read_text())
 for r in data['shapes']:
  if r['shape'] not in shapes:continue
  key=r['shape']+('@mt16' if task=='mt16trim' else '');bydesc={}
  for q in r['rows']:
   delta=q['paired_delta_vs_previous_us']
   if delta is None:continue
   if delta>r['largest_paired_delta_spread_us'] or delta>0 and q['description'].startswith('Chain base'):
    bydesc[q['description']]=dict(required_by=required(r['shape'],q['label']))
  ann[key]=bydesc;audit.append(dict(chain=key,source_task=task,kernel_commit=data['kernel_commit'],rows_audited=len(r['rows'])))
(W/'specs/unchanged-required-by.json').write_text(json.dumps(ann,indent=2)+'\n');(W/'specs/unchanged-annotation-audit.json').write_text(json.dumps(audit,indent=2)+'\n');print('ANNOTATED',len(ann),sum(len(q) for q in ann.values()))
