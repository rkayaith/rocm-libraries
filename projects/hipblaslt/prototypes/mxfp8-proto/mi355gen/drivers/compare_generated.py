# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Save textual diffs and classify exact executable changes against frozen chain bases."""
from pathlib import Path
import json,difflib,re
W=Path('/workspace');rows=json.loads((W/'results/generation.json').read_text())
def inst(s):
 # Preserve instructions and labels; ignore metadata, comments and renamed kernel symbol.
 out=[];skip=False
 for l in s.splitlines():
  if l.startswith('.amdgpu_metadata'):skip=True
  if l.startswith('.end_amdgpu_metadata'):skip=False;continue
  if skip:continue
  l=l.split('//')[0].strip()
  if re.match(r'^(s_|v_|buffer_|flat_|global_|ds_|exp\b)',l):out.append(l)
 return out
for r in rows:
 if (r['M'],r['N']) not in [(1152,512),(4096,32),(8192,32)]:continue
 if not r.get('source'):r['diff_classification']='not generated';continue
 base=W/f"kernels/baselines/m{r['M']}n{r['N']}-base.s";new=W/r['source'];a=base.read_text();b=new.read_text();diff=''.join(difflib.unified_diff(a.splitlines(True),b.splitlines(True),fromfile=str(base.relative_to(W)),tofile=r['source']))
 d=W/f"kernels/generated/{r['name']}/vs-chain-base.diff";d.write_text(diff)
 r['diff_classification']='identical' if a==b else ('identical executable instructions; metadata/comments differ' if inst(a)==inst(b) else 'other')
 r['diff_path']=str(d.relative_to(W));r['instruction_counts']=[len(inst(a)),len(inst(b))]
 r['instruction_diff']=''.join(difflib.unified_diff([x+'\n' for x in inst(a)],[x+'\n' for x in inst(b)],fromfile='chain-base instructions',tofile='generated instructions'))
(W/'results/generation.json').write_text(json.dumps(rows,indent=2)+'\n')
