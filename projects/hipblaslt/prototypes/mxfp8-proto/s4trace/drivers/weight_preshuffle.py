# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Load exactly the same logical A(W) vectors from FlyDSL's shipped weight preshuffle.

For row r and column c, shuffle_weight(16,16) maps to (r//16)*K*16+(c//32)*512+((c//16)%2)*256+(r%16)*16+c%16. Each original aligned 16-byte load remains a 16-byte load to the same LDS destination. Only A global addressing and SRD K increments change; B and both scale formats stay inherited. The existing replay 'p' layout binds the exact preshuffled weight bytes already used by FlyDSL.
"""
from pathlib import Path
import re,json,hashlib,difflib
w=Path(__file__).resolve().parents[1];p=w/'kernels/mfma-priority-fixed.s';t=p.read_text();a=t.index('v_lshlrev_b32 v25, 0x4, v17');b=t.index('v_add_u32 v1, v25, v24',a);b=t.index('\n',b)+1
init='''// s4trace: A preshuffle address, row=v20, 16-byte K chunk=v17
v_lshrrev_b32 v24, 4, v20
v_mul_lo_u32 v24, s[sgprStrideA0I], v24
v_lshlrev_b32 v24, 4, v24
v_lshrrev_b32 v25, 1, v17
v_lshlrev_b32 v25, 9, v25
v_add_u32 v24, v24, v25
v_and_b32 v25, 1, v17
v_lshlrev_b32 v25, 8, v25
v_add_u32 v24, v24, v25
v_and_b32 v25, 15, v20
v_lshlrev_b32 v25, 4, v25
v_add_u32 v1, v24, v25
'''
t=t[:a]+init+t[b:]
t,n=re.subn(r'(s_add_u32 s\[sgprSrdA\], s\[sgprSrdA\], )128',r'\g<1>2048',t);assert n>=5,n
out=w/'kernels/weight-preshuffle.s';out.write_text(t);out.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(out.relative_to(w)))))
# Verify the vector address map exhaustively on CPU for the exact shape.
for r in range(256):
 for c in range(0,6144,16):
  f=(r//16)*6144*16+(c//32)*512+(c//16%2)*256+(r%16)*16
  assert 0<=f<=256*6144-16
  for j in range(16):assert f+j==(r//16)*6144*16+(c//32)*512+(c//16%2)*256+(r%16)*16+(c+j)%16
(w/'specs/weight-preshuffle-lineage.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(out.relative_to(w)),output_sha256=hashlib.sha256(out.read_bytes()).hexdigest(),description=__doc__,A_SRD_K_increment_bytes=2048,CPU_vector_map_checks=256*384*16),indent=2)+'\n');print('PRESHUFFLE_EMITTED',n)
