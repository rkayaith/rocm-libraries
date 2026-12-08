# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Wait only for token-data LDS reads at the reuse barrier; current weights use a third slot.

The original queue is A4/A5, B2/B3, A6/A7. lgkmcnt(4) leaves only current A6/A7 pending. Moving the four B2/B3 reads before all eight higher-A reads permits lgkmcnt(8), leaving all current higher-A reads pending. Every wave completes all current B reads before it signals the B overwrite barrier. No current A slot is overwritten. Complete the remaining current A reads before the availability barrier, proving the old A slot free before any wave starts its next lookahead. Derive all operand waits from the pending queue; preserve final two-tile paths.
"""
from pathlib import Path
import re,json,hashlib,difflib
w=Path(__file__).resolve().parents[1];p=w/'kernels/static-a-ring-phase-fixed.s';t=p.read_text();a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:')
def regs(s):
 r=set()
 for a_,b_,c_ in re.findall(r'v\[(\d+):(\d+)\]|\bv(\d+)\b',s):r.update(range(int(a_),int(b_)+1) if a_ else [int(c_)])
 return r
for name,limit,first in [('token-reuse-wait4',4,False),('token-reuse-wait8',8,True)]:
 parts=re.split(r'(/\* MAINLOOP_C[01] start \*/)',t[a:b])
 if first:
  for j in range(1,len(parts),2):
   ls=parts[j+1].splitlines(True);bs=[l for l in ls if l.startswith('ds_read_b128') and re.search(r'SubtileB\[[23],',l)];assert len(bs)==4;ls=[l for l in ls if l not in bs];i=next(i for i,l in enumerate(ls) if l.startswith('ds_read_b128'));ls[i:i]=bs;parts[j+1]=''.join(ls)
 q=[set(range(v,v+4)) for v in [20,24,28,32,36,40,44,48,84,88,92,96]];out=[]
 for l in ''.join(parts).splitlines():
  if l.startswith('s_waitcnt lgkmcnt('):continue
  if l.startswith('ds_read'):q.append(regs(l.split(',')[0]))
  if l.startswith('s_barrier') and 'single reuse barrier' in l:
   assert len(q)>=limit;remaining=q[-limit:];assert all(v<=set(range(52,84)) for v in remaining),(name,remaining)
   out.append(f's_waitcnt lgkmcnt({limit}) // s4trace: complete B reads; current A slot is not overwritten');q=remaining
  elif l.startswith('s_barrier') and q:
   assert all(v<=set(range(52,84)) for v in q),(name,q)
   out.append('s_waitcnt lgkmcnt(0) // s4trace: complete remaining current A reads before availability; next-wave lookahead may reuse this slot');q=[]
  if l.startswith('v_mfma_scale'):
   needed=regs(l.split('//')[0]);hit=[i for i,r in enumerate(q) if r&needed]
   if hit:
    n=min(15,len(q)-max(hit)-1);out.append(f's_waitcnt lgkmcnt({n}) // s4trace: exact operand completion');q=q[len(q)-n:] if n else []
  out.append(l)
 s=t[:a]+'\n'.join(out)+'\n'+t[b:];o=w/'kernels'/(name+'.s');o.write_text(s);o.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),s.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(o.relative_to(w)))))
 (w/'specs'/(name+'-lineage.json')).write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(o.relative_to(w)),output_sha256=hashlib.sha256(o.read_bytes()).hexdigest(),description=__doc__,reuse_limit=limit,B_reads_first=first),indent=2)+'\n')
