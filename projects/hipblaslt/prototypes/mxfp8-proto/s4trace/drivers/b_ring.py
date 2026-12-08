# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Allocate a third B slot while retaining the parent schedule.

A uses [0,98304), B uses [98304,196608). If W scales are preloaded, move their 48 KiB region to [196608,245760). B ring increments wrap by 98304 when reaching 196608; v13 is a spare pointer temporary, preserving the parent's scale-prefetch registers.
"""
from pathlib import Path
import re,json,hashlib,difflib,os
w=Path(__file__).resolve().parents[1];p=w/'kernels'/os.environ.get('B_RING_PARENT','a-load-lookahead-fixed.s');t=p.read_text();full='.amdhsa_group_segment_fixed_size 212992' in t
old,new=(212992,245760) if full else (163840,196608)
t=t.replace(f'.amdhsa_group_segment_fixed_size {old}',f'.amdhsa_group_segment_fixed_size {new}').replace(f'.group_segment_fixed_size:   {old}',f'.group_segment_fixed_size:   {new}')
if full:t=t.replace('v_add_u32 v12, 98304, v12','v_add_u32 v12, 131072, v12').replace('s[sgprLocalWriteBaseAddrMXSA], 98304','s[sgprLocalWriteBaseAddrMXSA], 131072')
ls=t.splitlines(True)
for i,l in enumerate(ls):
 m=re.match(r'v_xor_b32 (v[79]), \1, v(?:8|10)',l)
 if m:
  v=m.group(1);ls[i]=f'v_add_u32 {v}, 32768, {v}\nv_subrev_u32 v13, 98304, {v}\nv_cmp_le_u32 vcc, 196608, {v}\nv_cndmask_b32 {v}, {v}, v13, vcc\n'
 if l.startswith('s_xor_b32 s[sgprLocalWriteBaseAddrB]'):
  ls[i]='s_add_u32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], 32768\ns_cmp_ge_u32 s[sgprLocalWriteBaseAddrB], 196608\ns_cselect_b32 s[sgprSwapB], 98304, 0\ns_sub_u32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]\n'
t=''.join(ls);o=w/'kernels/b-ring3.s';o.write_text(t);o.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(o.relative_to(w)))))
(w/'specs/b-ring3-lineage.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(o.relative_to(w)),output_sha256=hashlib.sha256(o.read_bytes()).hexdigest(),description=__doc__,LDS_bytes=new),indent=2)+'\n');print('B_RING_EMITTED',new)
