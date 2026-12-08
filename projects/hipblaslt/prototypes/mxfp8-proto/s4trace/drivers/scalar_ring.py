# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Derive the A read-slot increment once per wave from its scalar write-slot phase.

The main loop writes tile t+2 and advances the read slot from t to t+1. Write-slot phase 1 implies read-slot wrap; phases 0/2 imply +32768. Low 15 bits are wave offsets. Final two-tile and preloop paths retain their validated vector wrap.
"""
from pathlib import Path
import re,json,hashlib,difflib,os
w=Path(__file__).resolve().parents[1];p=w/'kernels'/os.environ.get('SCALAR_PARENT','a-load-lookahead-fixed.s');t=p.read_text();a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:');mid=t[a:b]
pattern=r'v_add_u32 v2, 32768, v2[^\n]*\nv_subrev_u32 v12, 98304, v2\nv_cmp_le_u32 vcc, 98304, v2\ns_nop 1[^\n]*\nv_cndmask_b32 v2, v2, v12, vcc\nv_add_u32 v4, 32768, v4[^\n]*\nv_subrev_u32 v12, 98304, v4\nv_cmp_le_u32 vcc, 98304, v4\ns_nop 1[^\n]*\nv_cndmask_b32 v4, v4, v12, vcc'
replacement='s_and_b32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], 98304\ns_cmp_eq_u32 s[sgprSwapA], 32768\ns_cselect_b32 s[sgprSwapA], -98304, 0\ns_add_i32 s[sgprSwapA], s[sgprSwapA], 32768\nv_add_u32 v2, s[sgprSwapA], v2\nv_add_u32 v4, s[sgprSwapA], v4'
mid,n=re.subn(pattern,replacement,mid);assert n==4,n
t=t[:a]+mid+t[b:];name=os.environ.get('SCALAR_NAME','scalar-a-ring');o=w/'kernels'/(name+'.s');o.write_text(t);o.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(o.relative_to(w)))))
(w/'specs'/(name+'-lineage.json')).write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(o.relative_to(w)),output_sha256=hashlib.sha256(o.read_bytes()).hexdigest(),description=__doc__),indent=2)+'\n')
