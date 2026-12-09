# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,subprocess as sp,hashlib
import hazscan
W=Path(__file__).resolve().parents[1];out=[]
for q in json.loads((W/'specs/new-lineage.json').read_text()):
 p=W/q['path'];assert hashlib.sha256(p.read_bytes()).hexdigest()==q['output_sha256']
 a=hazscan.scan(p);assert not a['sites'] and not a['pk_f32_invalid_opsel'],q
 out.append(dict(shape=q['shape'],label=q['label'],source_sha256=q['output_sha256'],sites=a['sites'],pk_f32_invalid_opsel=a['pk_f32_invalid_opsel']))
(W/'results/runtime-static.json').write_text(json.dumps(dict(compiler=sp.check_output(['/opt/rocm/llvm/bin/clang','--version'],text=True),rows=out),indent=2)+'\n');print('RUNTIME_STATIC_PASS',len(out))
