# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,subprocess as sp
W=Path(__file__).resolve().parents[1]
for M in [1152,1792]:
 d=json.loads((W/f'results/convmt16-exact-32_5120_{M}-std-r1.json').read_text())['variants']['prod']
 out=sp.check_output(['/opt/rocm/llvm/bin/llvm-objdump','-d','--mcpu=gfx950','--disassemble-symbols='+d['kernel'],d['hsaco']],text=True)
 (W/f'results/default-{M}.disasm').write_text(out);(W/f'evidence/default-{M}.json').write_text(json.dumps(d,indent=2)+'\n')
