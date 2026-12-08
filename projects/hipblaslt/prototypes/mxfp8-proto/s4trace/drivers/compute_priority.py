# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Keep existing instruction order; lower wave priority only while issuing memory instructions."""
from pathlib import Path
import json,difflib,hashlib
w=Path(__file__).resolve().parents[1];p=w/'kernels/mfma-priority-fixed.s';t=p.read_text();a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:');out=[];high=False
for l in t[a:b].splitlines(True):
 if l.startswith('s_setprio 1'):high=True
 elif l.startswith('s_setprio 0'):high=False
 if high and l.startswith(('buffer_load','ds_read')):
  out+=['s_setprio 0 // s4trace: memory issue yields to other wave MFMA\n',l,'s_setprio 1 // s4trace: current MFMA remains prioritized\n']
 else:out.append(l)
t=t[:a]+''.join(out)+t[b:];o=w/'kernels/compute-priority.s';o.write_text(t);o.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(o.relative_to(w)))))
(w/'specs/compute-priority-lineage.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(o.relative_to(w)),output_sha256=hashlib.sha256(o.read_bytes()).hexdigest(),description=__doc__),indent=2)+'\n')
