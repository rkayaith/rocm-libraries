#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
source patches/env.sh
mkdir -p kernels/rejected-auto-postloop results/rejected
cp -a kernels/big/generated/w2x2* kernels/rejected-auto-postloop/
cp -a results/validation/s4large-tail.log results/rejected/auto-postloop-tail.log
for stage in base lean; do
 opts=(); if [[ $stage == lean ]]; then opts+=(--lean); fi
 python drivers/generate_largen.py --name "w2x2-${stage}" --waves 2x2 --directory big --override DirectToLds=1 --override PostLoopStoreInNll=false "${opts[@]}"
done
python - <<'PY'
from pathlib import Path
import sys,json,hashlib
sys.path.insert(0,'patches');import hazscan
d=Path('kernels/big/generated')
for stage in ['base','lean']:
 p=d/f'w2x2-{stage}.s';raw=p
 if stage=='lean':
  raw=d/'w2x2-lean-betapad.s';raw.write_text(p.read_text().replace('.set sgprSkPartialIdx, sgprBeta+0','.set sgprSkPartialIdx, sgprBetapad+0'))
 q=d/f'w2x2-{stage}-fixed.s';a=hazscan.fix(raw,q);assert a['remaining']==0
 a.update(parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output_sha256=hashlib.sha256(q.read_bytes()).hexdigest(),explicit_generator_override={'PostLoopStoreInNll':False})
 q.with_suffix('.audit.json').write_text(json.dumps(a,indent=2)+'\n')
PY
python patches/generated_source_patch.py kernels/big/generated/w2x2-lean-fixed.s kernels/big/generated/w2x2-alpha.s --alpha-one
