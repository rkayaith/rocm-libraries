# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Use the third B slot for early B issue and remove the current-tile reuse barrier.

The previous availability barrier proves all old-slot reads complete before any wave enters this tile. A/B writes target that old slot and current operands occupy another slot. Preserve one whole-block availability barrier and exact MFMA dependency waits.
"""
from pathlib import Path
import re,json,hashlib,difflib
w=Path(__file__).resolve().parents[1];p=w/'kernels/b-ring3-fixed.s';t=p.read_text();a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:');parts=re.split(r'(/\* MAINLOOP_C[01] start \*/)',t[a:b])
prefix='''// s4trace: complete B lookahead into the third slot, no current-slot overwrite
s_add_u32 s[sgprSrdB], s[sgprSrdB], 128
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
s_add_u32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], 32768
s_cmp_ge_u32 s[sgprLocalWriteBaseAddrB], 196608
s_cselect_b32 s[sgprSwapB], 98304, 0
s_sub_u32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
'''
for i in range(4):prefix+=f's_add_u32 m0, s[sgprLocalWriteBaseAddrB], {i*2048}\ns_nop 0\nbuffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], '+('0' if i==0 else f's{87+i}')+f' offen offset:0 lds // B ring lookahead {i}\n'
for j in range(1,len(parts),2):
 ls=parts[j+1].splitlines(True);res=[];skip=0;bar=False
 for l in ls:
  if skip:skip-=1;continue
  if l.startswith('s_add_u32 s[sgprLocalWriteBaseAddrB]'):skip=3;continue
  if not bar and l.startswith('s_barrier'):
   assert res[-1].startswith('s_waitcnt lgkmcnt(0)');res.pop();bar=True;continue
  if l.startswith(('s_add_u32 s[sgprSrdB]','s_addc_u32 s[sgprSrdB+1]')) or (l.startswith('s_add_u32 m0,') and 'sgprLocalWriteBaseAddrB' in l) or (l.startswith('buffer_load') and 'sgprSrdB:' in l):continue
  res.append(l.replace('s_waitcnt vmcnt(6)','s_waitcnt vmcnt(8)'))
 assert bar;idx=next(i for i,l in enumerate(res) if l.startswith('v_mfma_scale'));res[idx:idx]=[prefix];parts[j+1]=''.join(res)
mid=''.join(parts);q=[set(range(v,v+4)) for v in [20,24,28,32,36,40,44,48,84,88,92,96]];out=[]
def regs(s):
 r=set()
 for a_,b_,c_ in re.findall(r'v\[(\d+):(\d+)\]|\bv(\d+)\b',s):r.update(range(int(a_),int(b_)+1) if a_ else [int(c_)])
 return r
for l in mid.splitlines():
 if l.startswith('s_waitcnt lgkmcnt('):continue
 if l.startswith('ds_read'):q.append(regs(l.split(',')[0]))
 if l.startswith('s_barrier') and q:out.append('s_waitcnt lgkmcnt(0) // s4trace: drain before availability');q=[]
 if l.startswith('v_mfma_scale'):
  needed=regs(l.split('//')[0]);hit=[i for i,r in enumerate(q) if r&needed]
  if hit:
   n=min(15,len(q)-max(hit)-1);out.append(f's_waitcnt lgkmcnt({n}) // s4trace: exact current operands');q=q[len(q)-n:] if n else []
 out.append(l)
t=t[:a]+'\n'.join(out)+'\n'+t[b:];o=w/'kernels/b-ring-lookahead.s';o.write_text(t);o.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(o.relative_to(w)))))
(w/'specs/b-ring-lookahead-lineage.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(o.relative_to(w)),output_sha256=hashlib.sha256(o.read_bytes()).hexdigest(),description=__doc__),indent=2)+'\n');print('B_RING_LOOKAHEAD_EMITTED')
