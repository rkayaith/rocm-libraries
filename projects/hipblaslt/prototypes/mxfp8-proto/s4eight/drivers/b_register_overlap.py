# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import re,json,hashlib,difflib
w=Path(__file__).resolve().parents[1];p=w/'kernels/four-b-register.s';q=w/'kernels/four-b-register-overlap.s';t=p.read_text();a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:')
def patch(m):
 ls=m[0].splitlines();ix=next(i for i,l in enumerate(ls) if l.startswith('s_waitcnt vmcnt(0) // all staged B'));writes=[l for l in ls[ix:] if l.startswith('ds_write_b128')];assert len(writes)==8;ls=ls[:ix]+[ls[-1]]
 out=[];mf=0;count=0
 for l in ls:
  out.append(l)
  if l.startswith('buffer_load_dwordx4 v[184:187]'):
   out+=['s_waitcnt vmcnt(0) // all eight B loads ready; scales have not issued yet','s_mov_b32 m0, 147456','v_add_u32 v155, s[sgprLocalWriteBaseAddrB], v154']
  if l.startswith('v_mfma_scale'):
   if 50<=mf<58:out.append(writes[count]);count+=1
   mf+=1
  if l.startswith('/* MAINLOOP_') and ' end */' in l:
   out.insert(len(out)-1,'s_waitcnt lgkmcnt(0) // writes/next reads complete; next reuse barrier supplies visibility')
 assert count==8 and mf==64
 return '\n'.join(out)+'\n'
region=re.sub(r'/\* MAINLOOP_C[01] start \*/.*?/\* MAINLOOP_C[01] end \*/\n',patch,t[a:b],flags=re.S);new=t[:a]+region+t[b:];q.write_text(new);q.with_suffix('.parent.diff').write_text(''.join(difflib.unified_diff(t.splitlines(True),new.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(q.relative_to(w)))))
q.with_suffix('.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(q.relative_to(w)),output_sha256=hashlib.sha256(q.read_bytes()).hexdigest(),description='Wait for B after its final normal VMEM issue, before new scale loads. Overlap eight LDS writes with MFMA50..57; retain lgkm0 at tile end for reads/write completion. Remove added B-write barrier: the next tile reuse barrier makes these writes globally visible before that tile preloads B for the following tile.'),indent=2)+'\n');print('B_REGISTER_OVERLAP_PREPARED')
