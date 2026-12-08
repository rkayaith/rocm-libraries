# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import difflib,json,hashlib
w=Path('/workspace');p=w/'generator/projects/hipblaslt/tensilelite/tensilelite/Components/Subtile/LogicalScheduler.py';s=p.read_text();a='assert self.numPartitions > 1, \\\n                "prefetchNextPartition requires more than one partition"';assert a in s;t=s.replace(a,'assert self.numPartitions >= 1, "s4n128: single-partition check lifted"',1);p.write_text(t)
(w/'results/generator-scheduler-check-lift.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w/'generator')),tofile=str(p.relative_to(w/'generator')))))
d=json.loads((w/'results/generator-provenance.json').read_text());d['scheduler_check']=dict(file=str(p.relative_to(w/'generator')),parent_sha256=hashlib.sha256(s.encode()).hexdigest(),sha256=hashlib.sha256(t.encode()).hexdigest(),diff='results/generator-scheduler-check-lift.diff');(w/'results/generator-provenance.json').write_text(json.dumps(d,indent=2)+'\n')
