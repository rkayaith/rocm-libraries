# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Document native gate dependencies without changing the generator or weakening gates."""
from pathlib import Path
import json
W=Path(__file__).resolve().parents[1]
p=W/'checkout/projects/hipblaslt/tensilelite/tensilelite/SolutionStructs/Solution.py'
lines=p.read_text().splitlines()
need={'Mxfp8GenLdsRing requires native Mxfp8GenFullUnroll':('unroll_generated','ring_step'),
      'Mxfp8GenWeightWindow requires Mxfp8GenEntryFill':('entry_fill','weight_window'),
      'Mxfp8GenRegisterWeights requires':('preshuffle_lds','no_entry_register_weights')}
out=[]
for text,(row,later) in need.items():
    matches=[dict(line=i+1,text=l.strip()) for i,l in enumerate(lines) if text in l]
    assert matches,(text,'gate missing')
    out.append(dict(row=row,required_by=later,source='projects/hipblaslt/tensilelite/tensilelite/SolutionStructs/Solution.py',source_revision='d5561bca418204e94cba19b7efee2cf71d275e00',gate=matches,measured_loss=None))
(W/'evidence/dependencies.json').write_text(json.dumps(out,indent=2)+'\n')
