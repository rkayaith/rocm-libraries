#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
source patches/env.sh
for waves in 2x2 2x4 4x2; do
  for stage in base lean; do
    opts=(); if [[ $waves == 2x2 ]]; then opts+=(--override PostLoopStoreInNll=false); fi; if [[ $stage == lean ]]; then opts+=(--lean); fi
    python drivers/generate_largen.py --name "w${waves}-${stage}" --waves "$waves" --directory big --override DirectToLds=1 "${opts[@]}"
  done
done
python - <<'PY'
from pathlib import Path
import sys,json,hashlib,difflib
sys.path.insert(0,'patches');import hazscan
D=Path('kernels/big/generated')
for p in D.glob('*.s'):
 raw=p
 if 'lean' in p.stem:
  raw=p.with_name(p.stem+'-betapad.s');raw.write_text(p.read_text().replace('.set sgprSkPartialIdx, sgprBeta+0','.set sgprSkPartialIdx, sgprBetapad+0'))
 q=p.with_name(p.stem+'-fixed.s');a=hazscan.fix(raw,q);assert a['remaining']==0
 a.update(parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output_sha256=hashlib.sha256(q.read_bytes()).hexdigest());q.with_suffix('.audit.json').write_text(json.dumps(a,indent=2)+'\n')
 q.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),q.read_text().splitlines(True),fromfile=str(p),tofile=str(q))))
PY
for waves in 2x2 2x4 4x2; do python patches/generated_source_patch.py "kernels/big/generated/w${waves}-lean-fixed.s" "kernels/big/generated/w${waves}-alpha.s" --alpha-one; done
echo LARGE_BUILD_DONE
