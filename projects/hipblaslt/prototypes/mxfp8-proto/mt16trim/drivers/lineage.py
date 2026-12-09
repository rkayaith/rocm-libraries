# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Explicit build parent for diagnostics, independently of measurement order."""
from pathlib import Path
import json, hashlib, difflib
W=Path(__file__).resolve().parents[1]
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
manifest=json.loads((W/'specs/manifest.json').read_text());out=[]
parents={'base':None,'lean_epilogue':'base','specialized_prologue':'lean_epilogue','prologue_trim':'specialized_prologue','aihpblas5998_preshuffle':'prologue_trim','preshuffle_to_registers':'aihpblas5998_preshuffle','output_store_hint':'preshuffle_to_registers','kernarg_preload_loads':'output_store_hint','nospec_prologue_trim':'lean_epilogue','nospec_aihpblas5998_preshuffle':'nospec_prologue_trim','nospec_preshuffle_to_registers':'nospec_aihpblas5998_preshuffle','nospec_output_store_hint':'nospec_preshuffle_to_registers','nospec_kernarg_preload_loads':'nospec_output_store_hint'}
for row in manifest:
 sh=row['shape']
 for v in row['variants']:
  label=v['label']
  if label=='prod':continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/')
  par=parents.get(label)
  if par:parent=W/'kernels'/f'{sh}-{par}.s'
  else:parent=W/'inputs'/f"{sh}-{'reference_kernarg_preload_loads' if label=='current_final' else label}.s"
  diff=p.with_suffix('.diff');diff.write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=parent.name,tofile=p.name)))
  out.append(dict(shape=sh,label=label,output=str(p.relative_to(W)),sha256=sha(p),parent=str(parent.relative_to(W)),parent_sha256=sha(parent),diff=str(diff.relative_to(W))))
(W/'specs/lineage.json').write_text(json.dumps(out,indent=2)+'\n')
print('LINEAGE_DONE',len(out))
