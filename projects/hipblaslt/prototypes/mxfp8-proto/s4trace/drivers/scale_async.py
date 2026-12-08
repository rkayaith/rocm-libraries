# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import re,json,hashlib,difflib
w=Path(__file__).resolve().parents[1];p=w/'kernels/scale-register-prefetch-fixed.s';t=p.read_text();a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:');pre,mid,post=t[:a],t[a:b],t[b:]
mid=mid.replace('s_waitcnt vmcnt(0) // s4trace: prefetched scale words and prior data ready','s_waitcnt vmcnt(8) // s4trace: scales ready; retain eight newer operand DMAs')
ls=mid.splitlines();q=[set(range(v,v+4)) for v in [20,24,28,32,36,40,44,48,84,88,92,96]];out=[]
def regs(s):
 ret=set()
 for a_,b_,c_ in re.findall(r'v\[(\d+):(\d+)\]|\bv(\d+)\b',s):ret.update(range(int(a_),int(b_)+1) if a_ else [int(c_)])
 return ret
for l in ls:
 if l.startswith('s_waitcnt lgkmcnt('):continue
 if l.startswith('ds_read'):q.append(regs(l.split(',')[0]))
 if l.startswith('s_barrier') and q:out.append('s_waitcnt lgkmcnt(0) // s4trace: drain reads before existing barrier');q=[]
 if l.startswith('v_mfma_scale'):
  needed=regs(l.split('//')[0]);hit=[i for i,r in enumerate(q) if r&needed]
  if hit:
   n=min(15,len(q)-max(hit)-1);out.append(f's_waitcnt lgkmcnt({n}) // s4trace: exact operand readiness');q=q[len(q)-n:] if n else []
 out.append(l)
t=pre+'\n'.join(out)+'\n'+post;o=w/'kernels/scale-async-prefetch.s';o.write_text(t);o.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(o.relative_to(w)))))
(w/'specs/scale-async-prefetch-lineage.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(o.relative_to(w)),output_sha256=hashlib.sha256(o.read_bytes()).hexdigest(),description='Wait vmcnt(8) for the six older prefetched scale words while retaining all eight newer A/B operand DMAs; regenerate partial LDS waits against the changed read queue.'),indent=2)+'\n');print('ASYNC_SCALE_EMITTED')
