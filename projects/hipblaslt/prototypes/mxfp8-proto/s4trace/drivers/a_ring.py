# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Reuse removed scale LDS for a third A slot, preserving the existing lookahead distance first."""
from pathlib import Path
import re,json,hashlib,difflib
w=Path(__file__).resolve().parents[1];p=w/'kernels/scale-async-prefetch-fixed.s';t=p.read_text()
# A: three 32 KiB slots [0,32768,65536]; B: two slots [98304,131072]. Entire data footprint remains 163840 B.
t=t.replace('s_add_u32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], 0x8000','s_add_u32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], 0x18000')
# B LR addresses are initialized at the same base, and computed swaps must move by 32768.
t=t.replace('81920','32768')
# The 0x8000 literal is only the B LDS base in LR offset setup. Preserve unrelated immediates.
ls=t.splitlines(True)
for i,l in enumerate(ls):
 if 'B: LDS base' in l or 'B: +=LDS offset' in l:print('B_BASE_CONTEXT',l.strip())
# Find the exact B LR base assignment by context rather than replacing every immediate.
for i,l in enumerate(ls):
 if 's_mov_b32 s91, 0x8000' in l:
  assert any('v7' in q or 'v9' in q for q in ls[i+1:i+4]),ls[i:i+4];ls[i]=l.replace('0x8000','0x18000')
ls=[l.replace('s_mov_b32 s91, 32768','s_mov_b32 s91, 98304') if 'ldsStartOffsetB' in l else l for l in ls]
# A read addresses use a cyclic increment instead of a two-slot xor. v12 is free after scale transport removal.
for i,l in enumerate(ls):
 m=re.match(r'v_xor_b32 (v[24]), \1, v[35]',l)
 if m:
  v=m.group(1);ls[i]=f'v_add_u32 {v}, 32768, {v} // s4trace: next A ring slot\nv_subrev_u32 v12, 98304, {v}\nv_cmp_le_u32 vcc, 98304, {v}\nv_cndmask_b32 {v}, {v}, v12, vcc\n'
 if l.startswith('s_xor_b32 s[sgprLocalWriteBaseAddrA]'):
  ls[i]='s_add_u32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], 32768\ns_cmp_ge_u32 s[sgprLocalWriteBaseAddrA], 98304\ns_cselect_b32 s[sgprSwapA], 98304, 0\ns_sub_u32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]\n'
t=''.join(ls);o=w/'kernels/a-ring3.s';o.write_text(t);o.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(o.relative_to(w)))))
(w/'specs/a-ring3-lineage.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(o.relative_to(w)),output_sha256=hashlib.sha256(o.read_bytes()).hexdigest(),description=__doc__),indent=2)+'\n');print('A_RING_EMITTED')
