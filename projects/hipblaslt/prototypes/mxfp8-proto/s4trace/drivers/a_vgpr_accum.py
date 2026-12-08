# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Match FlyDSL's VGPR accumulator bank on the generated eight-wave layout."""
from pathlib import Path
import re,json,hashlib,difflib
w=Path(__file__).resolve().parents[1];p=w/'kernels/a-load-lookahead-fixed.s';q=w/'kernels/a-vgpr-accum.s';t=p.read_text();old=t
# All eight-wave input/scales use v0..127; accumulator 0..127 occupies v128..255.
ids=[int(x) for x in re.findall(r'acc(?:\[(\d+):|([0-9]+)\b)',t) for x in x if x];assert max(ids)==127
prefix=128
ls=[];changes=[]
for i,l in enumerate(t.splitlines(),1):
 n=l
 if l.startswith('v_accvgpr_write'):
  m=re.match(r'v_accvgpr_write(?:_b32)?\s+acc(\d+),\s*(.*)',l);assert m,l;n=f'v_mov_b32 v{prefix+int(m[1])}, {m[2]}'
 elif l.startswith('v_accvgpr_read_b32'):
  m=re.match(r'v_accvgpr_read_b32\s+(.+?),\s*acc(\d+)(.*)',l);assert m,l;n=f'v_mov_b32 {m[1]}, v{prefix+int(m[2])}{m[3]}'
 elif l.startswith('v_mfma'):
  n=re.sub(r'acc\[(\d+):(\d+)\]',lambda m:f'v[{prefix+int(m[1])}:{prefix+int(m[2])}]',l)
 n=re.sub(r'(\.amdhsa_accum_offset\s+)128',r'\g<1>256',n)
 n=re.sub(r'(\.vgpr_count:\s+)128',r'\g<1>256',n)
 if n!=l:changes.append(dict(line=i,before=l,after=n))
 ls.append(n)
q.write_text('\n'.join(ls)+'\n');q.with_suffix('.diff').write_text(''.join(difflib.unified_diff(old.splitlines(True),q.read_text().splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(q.relative_to(w)))))
q.with_suffix('.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(q.relative_to(w)),output_sha256=hashlib.sha256(q.read_bytes()).hexdigest(),description='Move 128 eight-wave accumulators to v128..255; input operands remain v0..127; remove separate AGPR allocation, preserve all MFMA and output operations.',changes=changes),indent=2)+'\n');print('VGPR_ACCUM',len(changes),flush=True)
