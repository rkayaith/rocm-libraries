# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Allocate three B slots and two A slots within the device 160 KiB LDS limit.

A occupies [0,65536), B occupies [65536,163840). B pointers increment 32768 and wrap by 98304 at 163840. A remains double buffered and keeps its reuse barrier. This is an independent alternative to the successful three-A/two-B arrangement.
"""
from pathlib import Path
import re,json,hashlib,difflib,os
w=Path(__file__).resolve().parents[1];p=w/'kernels'/'scale-async-prefetch-fixed.s';t=p.read_text();full='.amdhsa_group_segment_fixed_size 212992' in t
old,new=163840,163840
t=t.replace('81920','32768').replace('s_add_u32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], 0x8000','s_add_u32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], 0x10000').replace('s_mov_b32 s91, 32768                               // ldsStartOffsetB','s_mov_b32 s91, 65536                               // ldsStartOffsetB')
t=t.replace(f'.amdhsa_group_segment_fixed_size {old}',f'.amdhsa_group_segment_fixed_size {new}').replace(f'.group_segment_fixed_size:   {old}',f'.group_segment_fixed_size:   {new}')
if full:t=t.replace('v_add_u32 v12, 98304, v12','v_add_u32 v12, 131072, v12').replace('s[sgprLocalWriteBaseAddrMXSA], 98304','s[sgprLocalWriteBaseAddrMXSA], 131072')
ls=t.splitlines(True)
for i,l in enumerate(ls):
 m=re.match(r'v_xor_b32 (v[79]), \1, v(?:8|10)',l)
 if m:
  v=m.group(1);ls[i]=f'v_add_u32 {v}, 32768, {v}\nv_subrev_u32 v13, 98304, {v}\nv_cmp_le_u32 vcc, 163840, {v}\nv_cndmask_b32 {v}, {v}, v13, vcc\n'
 if l.startswith('s_xor_b32 s[sgprLocalWriteBaseAddrB]'):
  ls[i]='s_add_u32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], 32768\ns_cmp_ge_u32 s[sgprLocalWriteBaseAddrB], 163840\ns_cselect_b32 s[sgprSwapB], 98304, 0\ns_sub_u32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]\n'
t=''.join(ls);o=w/'kernels/b-ring-fit.s';o.write_text(t);o.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(o.relative_to(w)))))
(w/'specs/b-ring-fit-lineage.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(o.relative_to(w)),output_sha256=hashlib.sha256(o.read_bytes()).hexdigest(),description=__doc__,LDS_bytes=new),indent=2)+'\n');print('B_RING_EMITTED',new)
