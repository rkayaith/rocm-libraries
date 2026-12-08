# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import difflib,json,hashlib
w=Path('/workspace');p=w/'generator/projects/hipblaslt/tensilelite/tensilelite/SolutionStructs/Solution.py';s=p.read_text();t=s.replace('return t >= 3','return t >= 1 # s4n128: lift rejecting dual-period eligibility check only',1).replace('if all(_partitionSize(t) >= t for t in state["MIWaveTile"]):','if False and all(_partitionSize(t) >= t for t in state["MIWaveTile"]): # s4n128 check lifted',1)
assert s!=t;p.write_text(t);(w/'results/generator-check-lift.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w/'generator')),tofile=str(p.relative_to(w/'generator')))))
(w/'results/generator-provenance.json').write_text(json.dumps(dict(parent_commit='0dc576dd7fc',branch='users/liu-yiqian/subtile-lsu-odd-wavetile',file=str(p.relative_to(w/'generator')),parent_sha256=hashlib.sha256(s.encode()).hexdigest(),sha256=hashlib.sha256(t.encode()).hexdigest(),diff='results/generator-check-lift.diff'),indent=2)+'\n')
