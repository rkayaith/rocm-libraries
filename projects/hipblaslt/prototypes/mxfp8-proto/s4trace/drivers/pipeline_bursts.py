# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Form eight-MFMA priority bursts after the A/B lookahead pipeline supplies its operands."""
from pathlib import Path
import re,json,difflib,hashlib
w=Path(__file__).resolve().parents[1];p=w/'kernels/b-load-lookahead-fixed.s';t=p.read_text();a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:');parts=re.split(r'(/\* partition=\d subIterK=0 \*/)',t[a:b])
for j in range(1,len(parts),2):
 ls=[l for l in parts[j+1].splitlines(True) if not l.startswith('s_setprio')];ix=[i for i,l in enumerate(ls) if l.startswith('v_mfma_scale')];assert len(ix)==8
 first,last=ix[0],ix[-1];mf=[l for l in ls[first:last+1] if l.startswith('v_mfma_scale')];other=[l for l in ls[first:last+1] if not l.startswith('v_mfma_scale')]
 parts[j+1]=''.join(ls[:first]+['s_setprio 1 // s4trace: MFMA burst after full lookahead\n']+mf+['s_setprio 0 // s4trace: transport stage\n']+other+ls[last+1:])
t=t[:a]+''.join(parts)+t[b:];o=w/'kernels/pipeline-mfma-bursts.s';o.write_text(t);o.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(o.relative_to(w)))))
(w/'specs/pipeline-mfma-bursts-lineage.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(o.relative_to(w)),output_sha256=hashlib.sha256(o.read_bytes()).hexdigest(),description=__doc__),indent=2)+'\n')
