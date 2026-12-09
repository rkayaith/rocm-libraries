# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Overlap raw-ABI epilogue setup with the penultimate MFMA tile."""
import re
def overlap(s):
 a=s.index('/* PLSKEEP restore raw launch state;')
 b=s.index('s_cmp_eq_u32 s10, 1',a)
 block=s[a:b];lines=block.splitlines();loads=[l for l in lines if l.startswith('s_load_')];assert len(loads)==5
 setup=[l for l in lines if l and not l.startswith(('/*','s_load_','s_waitcnt'))]
 p=s.index('/* K tile 18 */');e=s.index('/* K tile 19 */',p);sec=s[p:e]
 assert not re.search(r'^buffer_load',sec,re.M)
 assert not re.search(r'^s_(?!waitcnt|barrier)',sec,re.M), 'SCC must remain unchanged between gate instructions'
 out=[];j=0;mf=0
 for l in sec.splitlines():
  out.append(l)
  if l.startswith('v_mfma'):
   mf+=1;end=(mf*len(setup)+23)//24;out+=setup[j:end];j=end
 assert mf==24 and j==len(setup)
 # Original tile18 frontier waits for these loads; all destinations are dead
 # after operand refills at tiles15/17. Complete setup during tile18 math.
 return s[:p]+'/* Epilogue argument reads before K tile18 */\n'+'\n'.join(loads)+'\n'+'\n'.join(out)+'\n'+s[e:a]+'/* Raw-ABI epilogue setup overlapped with K tile18. */\n'+s[b:]
