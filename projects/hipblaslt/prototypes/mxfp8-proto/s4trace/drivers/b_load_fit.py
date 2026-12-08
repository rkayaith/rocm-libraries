# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Issue all next B vectors before current MFMA using the third B slot.

The prior tile's availability barrier and old-read drain prove the third B slot free. Current B operands occupy another slot; A remains double buffered and retains its inherited reuse barrier and DMA ordering.
"""
from pathlib import Path
import re,json,hashlib,difflib
w=Path(__file__).resolve().parents[1];p=w/'kernels/b-ring-fit-fixed.s';t=p.read_text();a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:');mid=t[a:b];parts=re.split(r'(/\* MAINLOOP_C[01] start \*/)',mid)
prefix='''// s4trace: issue B lookahead into the third ring slot
s_add_u32 s[sgprSrdB], s[sgprSrdB], 128
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
s_add_u32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], 32768
s_cmp_ge_u32 s[sgprLocalWriteBaseAddrB], 163840
s_cselect_b32 s[sgprSwapB], 98304, 0
s_sub_u32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
'''
for i in range(4):prefix+=f's_add_u32 m0, s[sgprLocalWriteBaseAddrB], {i*2048}\ns_nop 0\nbuffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], '+('0' if i==0 else f's{87+i}')+f' offen offset:0 lds // A lookahead vector {i}\n'
for j in range(1,len(parts),2):
 ls=parts[j+1].splitlines(True);loads=[l for l in ls if l.startswith('buffer_load') and 'sgprSrdB:' in l];assert len(loads)==4
 res=[];skip=0
 for l in ls:
  if skip:skip-=1;continue
  if l.startswith('s_add_u32 s[sgprLocalWriteBaseAddrB]'):skip=3;continue
  if (l.startswith('s_add_u32 s[sgprSrdB]') or l.startswith('s_addc_u32 s[sgprSrdB+1]') or (l.startswith('s_add_u32 m0,') and 'sgprLocalWriteBaseAddrB' in l) or (l.startswith('buffer_load') and 'sgprSrdB:' in l)):continue
  res.append(l)
 idx=next(i for i,l in enumerate(res) if l.startswith('v_mfma_scale'));res[idx:idx]=[prefix];parts[j+1]=''.join(res)
t=t[:a]+''.join(parts)+t[b:];o=w/'kernels/b-load-fit.s';o.write_text(t);o.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(o.relative_to(w)))))
(w/'specs/b-load-fit-lineage.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(o.relative_to(w)),output_sha256=hashlib.sha256(o.read_bytes()).hexdigest(),description=__doc__),indent=2)+'\n');print('B_LOOKAHEAD_EMITTED')
