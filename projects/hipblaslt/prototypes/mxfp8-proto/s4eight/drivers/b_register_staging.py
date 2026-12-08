# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Actual B VMEM -> VGPR -> LDS transport, keeping original allocation and operand layout."""
from pathlib import Path
import re,json,hashlib,difflib
w=Path(__file__).resolve().parents[1];p=w/'kernels/four-wave-final.s';q=w/'kernels/four-b-register.s';t=p.read_text();a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:');region=t[a:b]
def patch(m):
 ls=m[0].splitlines();remove=set();loads=0
 for i,l in enumerate(ls):
  if l.startswith('buffer_load_dwordx4 v6,'):
   j=i-1
   while not ls[j].startswith('s_add_u32 m0,'):j-=1
   remove.add(j);remove.update(k for k in range(j+1,i) if ls[k].startswith('s_nop'))
   n=156+loads*4;ls[i]=l.replace('v6,',f'v[{n}:{n+3}], v6,').replace(' lds ',' ')+' // B register transport';loads+=1
 assert loads==8
 out=[l for i,l in enumerate(ls[:-1]) if i not in remove]
 out+=['s_waitcnt vmcnt(0) // all staged B data and other preceding DMAs complete','s_mov_b32 m0, 147456','v_add_u32 v155, s[sgprLocalWriteBaseAddrB], v154']
 out+=[f'ds_write_b128 v155, v[{156+4*i}:{159+4*i}] offset:{2048*i} // exact DTL lane/offset layout' for i in range(8)]
 out+=['s_waitcnt lgkmcnt(0) // all writes and next-tile reads complete','s_barrier // make staged B available before the next K tile',ls[-1]]
 return '\n'.join(out)+'\n'
region=re.sub(r'/\* MAINLOOP_C[01] start \*/.*?/\* MAINLOOP_C[01] end \*/\n',patch,region,flags=re.S)
new=t[:a]+region+t[b:];mark='/* PRELOOP start */';new=new.replace(mark,'v_and_b32 v154, 63, v[vgprSerial]\nv_lshlrev_b32 v154, 4, v154 // laneId * 16 for explicit LDS writes\n'+mark)
q.write_text(new);q.with_suffix('.parent.diff').write_text(''.join(difflib.unified_diff(t.splitlines(True),new.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(q.relative_to(w)))))
q.with_suffix('.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(q.relative_to(w)),output_sha256=hashlib.sha256(q.read_bytes()).hexdigest(),description='Actual main-loop B transport via v156..187 then eight ds_write_b128 at each tile end. Original MFMA order, VMEM issue order, allocation512 and LDS147456 retained. Added full VMEM/LDS completion and write barrier; initial and final special paths remain DTL.'),indent=2)+'\n');print('B_REGISTER_PREPARED')
