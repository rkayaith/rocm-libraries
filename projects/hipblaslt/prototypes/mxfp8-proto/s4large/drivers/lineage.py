# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,difflib
w=Path(__file__).resolve().parents[1];d=w/'kernels/lineage';records=json.loads((w/'specs/source-lineage.json').read_text());sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def add(label,p,q,kind):
 f=d/(label+'.diff');f.write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),q.read_text().splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(q.relative_to(w)))))
 records.append(dict(label=label,parent=str(p.relative_to(w)),parent_sha256=sha(p),output=str(q.relative_to(w)),output_sha256=sha(q),diff=str(f.relative_to(w)),kind=kind,generator_revision='0dc576dd7fc'))
current=w/'transfer/prototypes/round8/casefix/kernels/largen2/generated/regen4-dtl-fixed.s'
for wave in ['2x2','2x4','4x2']:
 p=w/f'kernels/big/generated/w{wave}-base.s';q=w/f'kernels/big/generated/w{wave}-lean.s'
 add(f'w{wave}-raw-base-vs-current',current,p,'fresh emission; wave layout/config diff, PostLoopStoreInNll=false explicitly for four-wave control')
 add(f'w{wave}-raw-lean-vs-base',p,q,'fresh emission with optional epilogue paths disabled')
for stage in ['base','lean']:
 p=w/f'kernels/rejected-auto-postloop/w2x2-{stage}.s';q=w/f'kernels/big/generated/w2x2-{stage}.s'
 add('control-disable-auto-postloop-'+stage,p,q,'failed automatic path retained untimed; explicit PostLoopStoreInNll=false')
(w/'specs/source-lineage.json').write_text(json.dumps(records,indent=2)+'\n');print('LINEAGE',len(records))
