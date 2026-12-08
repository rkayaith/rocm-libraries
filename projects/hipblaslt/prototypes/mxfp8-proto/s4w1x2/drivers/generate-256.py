# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess as sp,re,hashlib,json,difflib
W=Path(__file__).resolve().parents[1];P=W/'kernels';(P/'m4096').mkdir(exist_ok=True);(P/'m8192').mkdir(exist_ok=True)
steps=[('dtv','preshuffle-to-registers + lds-ring','d3'),('lean','lean-epilogue','d3l'),('special','specialized-prologue','d3lfehg'),('lr','lds-read-prefetch','d3lfehrg'),('trim','prologue-trim','d3lfehrabg')]
for label,goal,mode in steps:
 sp.run(['python3',str(W/'drivers/patch-dtv.py'),str(P/'generated/m4096n32k1280/kernel.s'),str(P/f'm4096/{label}.s'),mode],check=True)
# The later preload-entry and whole-K panel steps port their parameterized emitter onto the new generated parent.
opts=dict(m='4096',k='1280',nb='5',la='3',pa='3')
faststeps=[('preload','preload-entry specialization',{}),('kernarg','kernarg-preload-loads',dict(pa='0',pre='3')),('compact','AIHPBLAS-5999-compact-scales',dict(cs='1')),('scales','scale-preload',dict(sp='1')),('stores','output-store-hint',dict(st='plain')),('epilogue','epilogue-trim',dict(nops='0',a1='1',vacc='1')),('entry','entry-fill',dict(ord='P+B0+A3+B1+A4+B2+B3+B4')),('prefetch','cross-tile-lds-prefetch',dict(lrp='1')),('activation','activation-lookahead',dict(ord='P+B0+A3+B1+A4+B2',lb='3',bo='post')),('retune','entry-fill re-tune',dict(pre='2',ord='P+B0+B1+A2+A3+B2+A4'))]
for label,goal,o in faststeps:
 opts.update(o)
 sp.run(['python3',str(W/'drivers/fast.py'),str(P/'generated/m4096n32k1280/kernel.s'),str(P/f'm4096/{label}.s'),*[f'{k}={v}' for k,v in opts.items()]],check=True)
steps +=[(a,b,None) for a,b,_ in faststeps]
for label,goal,_ in steps:
 s=(P/f'm4096/{label}.s').read_text()
 # Change problem-size guards/output strides; generated generic path remains shape-general.
 for a,b in [('s16, 4096','s16, 8192'),('s52, 4096','s52, 8192'),('s6, 4096','s6, 8192'),('s5, 128','s5, 256'),('s42, 128','s42, 256'),('s43, 128','s43, 256'),('s59, 128','s59, 256')]:s=s.replace(a,b)
 s=s.replace('s_sub_u32 s95, s13, 128','s_sub_u32 s95, s13, 256')
 s=s.replace('v_lshlrev_b32 v209, 12, v209','v_lshlrev_b32 v209, 13, v209').replace('v_mul_u32_u24 v21, 4096','v_mul_u32_u24 v21, 8192').replace('s_add_u32 s60, s60, 131072','s_add_u32 s60, s60, 262144')
 if label=='retune':
  # Existing M=8192 retune puts A2 before B1 rather than before B2.
  a=s.index('/* weights K tile 2 ->');b=s.index('s_addc_u32 s89, s89, 0',a)+len('s_addc_u32 s89, s89, 0\n');block=s[a:b];s=s[:a]+s[b:];pos=s.index('/* B + scales K tile 1 ->');s=s[:pos]+block+s[pos:]
  # Recompute exact vmcnt waits from static issue tags.
  issued=[];tag=None;out=[]
  for l in s.splitlines():
   m=re.match(r'/\* weights K tile (\d+)',l)
   if m:tag=('A',int(m[1]))
   m=re.match(r'/\* B \+ scales K tile (\d+)',l)
   if m:tag=('BS',int(m[1]))
   if 'compact MXSA panel' in l or 'MXSB panel bytes' in l:tag=('P',0)
   if l.startswith('buffer_load') and tag:issued.append(tag)
   m=re.search(r's_waitcnt vmcnt\(\d+\) // weights \+ B/scales of K tile (\d+)',l)
   if m:
    t=int(m[1]);pos=[i for i,x in enumerate(issued) if x in [('A',t),('BS',t),('P',0)]];l=re.sub(r'vmcnt\(\d+\)',f'vmcnt({len(issued)-max(pos)-1})',l);tag=None
   out.append(l)
  s='\n'.join(out)+'\n'
 (P/f'm8192/{label}.s').write_text(s)
# Final all-CU geometry for M=4096, derived from its new generated base; preserves the current final's exact scheduling choices.
opts.update(waves='1',pre='2',ord='P+B0+B1+A2+A3+B2+A4',nb='5')
sp.run(['python3',str(W/'drivers/fast.py'),str(P/'generated/m4096n32k1280/kernel.s'),str(P/'m4096/allcu.s'),*[f'{k}={v}' for k,v in opts.items()]],check=True)
(W/'specs/steps-256.json').write_text(json.dumps([dict(label=a,goal=b) for a,b,_ in steps]+[dict(label='allcu',goal='all-cu-tile')],indent=2)+'\n')
