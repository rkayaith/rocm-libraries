# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Issue all next A vectors before current MFMA using the third ring slot.

The prior tile's availability barrier is reached only after every wave drains its old A reads at that tile's reuse barrier. Therefore the third A slot (current tile minus one) is free before current-tile MFMA, whereas current A reads still occupy a different slot. B retains the inherited reuse barrier and ordering.
"""
from pathlib import Path
import re,json,hashlib,difflib
w=Path(__file__).resolve().parents[1];p=w/'kernels/a-ring3.s';t=p.read_text();a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:');mid=t[a:b];parts=re.split(r'(/\* MAINLOOP_C[01] start \*/)',mid)
prefix='''// s4trace: issue A lookahead into the third ring slot
s_add_u32 s[sgprSrdA], s[sgprSrdA], 128
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_add_u32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], 32768
s_cmp_ge_u32 s[sgprLocalWriteBaseAddrA], 98304
s_cselect_b32 s[sgprSwapA], 98304, 0
s_sub_u32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
'''
for i in range(4):prefix+=f's_add_u32 m0, s[sgprLocalWriteBaseAddrA], {i*4096}\ns_nop 0\nbuffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], '+('0' if i==0 else f's{55+i}')+f' offen offset:0 lds // A lookahead vector {i}\n'
for j in range(1,len(parts),2):
 ls=parts[j+1].splitlines(True);loads=[l for l in ls if l.startswith('buffer_load') and 'sgprSrdA:' in l];assert len(loads)==4
 res=[];skip=0
 for l in ls:
  if skip:skip-=1;continue
  if l.startswith('s_add_u32 s[sgprLocalWriteBaseAddrA]'):skip=3;continue
  if (l.startswith('s_add_u32 s[sgprSrdA]') or l.startswith('s_addc_u32 s[sgprSrdA+1]') or (l.startswith('s_add_u32 m0,') and 'sgprLocalWriteBaseAddrA' in l) or (l.startswith('buffer_load') and 'sgprSrdA:' in l)):continue
  res.append(l)
 idx=next(i for i,l in enumerate(res) if l.startswith('v_mfma_scale'));res[idx:idx]=[prefix];parts[j+1]=''.join(res)
t=t[:a]+''.join(parts)+t[b:];o=w/'kernels/a-load-lookahead.s';o.write_text(t);o.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(o.relative_to(w)))))
(w/'specs/a-load-lookahead-lineage.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(o.relative_to(w)),output_sha256=hashlib.sha256(o.read_bytes()).hexdigest(),description=__doc__),indent=2)+'\n');print('A_LOOKAHEAD_EMITTED')
