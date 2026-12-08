# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Capture current B operands, then issue all B lookahead before MFMA.

A already issues into its third slot. B remains double buffered: all current reads must complete and every wave must reach the existing reuse barrier before B overwrites the current slot. Move that barrier with B issue; use vmcnt(8) to retain all eight newly issued A/B lookahead loads at the cross-tile availability barrier.
"""
from pathlib import Path
import re,json,hashlib,difflib
w=Path(__file__).resolve().parents[1];p=w/'kernels/a-load-lookahead-fixed.s';t=p.read_text();a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:');parts=re.split(r'(/\* MAINLOOP_C[01] start \*/)',t[a:b])
prefix='''// s4trace: B capture/reuse followed by complete B lookahead
s_waitcnt lgkmcnt(0)
s_barrier
s_add_u32 s[sgprSrdB], s[sgprSrdB], 128
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
'''
for i in range(4):prefix+=f's_add_u32 m0, s[sgprLocalWriteBaseAddrB], {i*2048}\ns_nop 0\nbuffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], '+('0' if i==0 else f's{87+i}')+f' offen offset:0 lds // B lookahead vector {i}\n'
for j in range(1,len(parts),2):
 ls=parts[j+1].splitlines(True);assert sum(l.startswith('buffer_load') and 'sgprSrdB:' in l for l in ls)==4
 res=[];removed_barrier=False
 for l in ls:
  if not removed_barrier and l.startswith('s_barrier'):
   assert res[-1].startswith('s_waitcnt lgkmcnt(0)');res.pop();removed_barrier=True;continue
  if l.startswith(('s_add_u32 s[sgprSrdB]','s_addc_u32 s[sgprSrdB+1]','s_xor_b32 s[sgprLocalWriteBaseAddrB]')) or (l.startswith('s_add_u32 m0,') and 'sgprLocalWriteBaseAddrB' in l) or (l.startswith('buffer_load') and 'sgprSrdB:' in l):continue
  res.append(l.replace('s_waitcnt vmcnt(6)','s_waitcnt vmcnt(8)'))
 assert removed_barrier;idx=next(i for i,l in enumerate(res) if l.startswith('v_mfma_scale'));res[idx:idx]=[prefix];parts[j+1]=''.join(res)
t=t[:a]+''.join(parts)+t[b:];o=w/'kernels/b-load-lookahead.s';o.write_text(t);o.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(o.relative_to(w)))))
(w/'specs/b-load-lookahead-lineage.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(o.relative_to(w)),output_sha256=hashlib.sha256(o.read_bytes()).hexdigest(),description=__doc__),indent=2)+'\n');print('B_LOOKAHEAD_EMITTED')
