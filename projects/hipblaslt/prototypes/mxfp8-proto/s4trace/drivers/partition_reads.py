# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Read the higher A half immediately before its MFMA partitions, matching FlyDSL staging.

Three A slots make current A independent of lookahead writes. B remains fully captured before its reuse barrier. Read current A4..A7 before advancing the A read pointer at partition 2; keep that availability barrier, and regenerate exact partial operand waits without introducing an unnecessary full LDS drain there.
"""
from pathlib import Path
import re,json,hashlib,difflib,os
w=Path(__file__).resolve().parents[1];p=w/'kernels'/os.environ.get('PARTITION_PARENT','a-load-lookahead-fixed.s');t=p.read_text();a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:');parts=re.split(r'(/\* MAINLOOP_C[01] start \*/)',t[a:b])
for j in range(1,len(parts),2):
 ls=parts[j+1].splitlines(True);higher=[l for l in ls if l.startswith('ds_read_b128') and re.search(r'SubtileA\[[4-7],',l)];assert len(higher)==8,len(higher)
 ls=[l for l in ls if l not in higher];i=next(i for i,l in enumerate(ls) if l.startswith('/* partition=2'));ls[i+1:i+1]=higher;parts[j+1]=''.join(ls)
mid=''.join(parts);q=[set(range(v,v+4)) for v in [20,24,28,32,36,40,44,48,84,88,92,96]];out=[]
def regs(s):
 r=set()
 for a_,b_,c_ in re.findall(r'v\[(\d+):(\d+)\]|\bv(\d+)\b',s):r.update(range(int(a_),int(b_)+1) if a_ else [int(c_)])
 return r
for l in mid.splitlines():
 if l.startswith('s_waitcnt lgkmcnt('):continue
 if l.startswith('ds_read'):q.append(regs(l.split(',')[0]))
 if l.startswith('s_barrier') and 'single reuse barrier' in l:
  out.append('s_waitcnt lgkmcnt(0) // s4trace: complete current B before reuse');q=[]
 if l.startswith('v_mfma_scale'):
  needed=regs(l.split('//')[0]);hit=[i for i,r in enumerate(q) if r&needed]
  if hit:
   n=min(15,len(q)-max(hit)-1);out.append(f's_waitcnt lgkmcnt({n}) // s4trace: staged operand readiness');q=q[len(q)-n:] if n else []
 out.append(l)
t=t[:a]+'\n'.join(out)+'\n'+t[b:];name=os.environ.get('PARTITION_NAME','partition-a-reads');o=w/'kernels'/(name+'.s');o.write_text(t);o.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(o.relative_to(w)))))
(w/'specs'/(name+'-lineage.json')).write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(o.relative_to(w)),output_sha256=hashlib.sha256(o.read_bytes()).hexdigest(),description=__doc__),indent=2)+'\n')
