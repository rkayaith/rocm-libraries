# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Yield pre-MFMA lookahead issue at priority 0; prioritize MFMA only when compute starts."""
from pathlib import Path
import re,json,difflib,hashlib,os
w=Path(__file__).resolve().parents[1];p=w/'kernels'/os.environ.get('PRIORITY_PARENT','a-load-lookahead-fixed.s');t=p.read_text();a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:');parts=re.split(r'(/\* partition=\d subIterK=0 \*/)',t[a:b])
for j in range(1,len(parts),2):
 ls=parts[j+1].splitlines(True);prio=next(i for i,l in enumerate(ls) if l.startswith('s_setprio 1'));first=next(i for i,l in enumerate(ls) if l.startswith('v_mfma_scale'));assert prio<first
 line=ls.pop(prio);first=next(i for i,l in enumerate(ls) if l.startswith('v_mfma_scale'));ls.insert(first,line);parts[j+1]=''.join(ls)
t=t[:a]+''.join(parts)+t[b:];o=w/'kernels/prefetch-priority.s';o.write_text(t);o.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(o.relative_to(w)))))
(w/'specs/prefetch-priority-lineage.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(o.relative_to(w)),output_sha256=hashlib.sha256(o.read_bytes()).hexdigest(),description=__doc__),indent=2)+'\n')
