# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import re

def transform(sec):
 ls=sec.splitlines(True);keep=[];blocks=[];i=0
 while i<len(ls):
  line=ls[i];isw=line.startswith('buffer_load') and '// W(' in line;isb=line.startswith('s_add_u32 m0') and i+2<len(ls) and ls[i+1].startswith('s_nop') and ls[i+2].startswith('buffer_load') and '// B(' in ls[i+2]
  if isw or isb:
   n=1 if isw else 3;b=ls[i:i+n];i+=n
   while i<len(ls) and ls[i].startswith(('s_add_u32 s88','s_addc_u32 s89','s_add_u32 s[sgprSrdB]','s_addc_u32 s[sgprSrdB+1]')):b.append(ls[i]);i+=1
   blocks+=b
  else:keep.append(line);i+=1
 return ''.join(keep+blocks)

def priority(s):
 a=s.index('/* K tile 0 */');b=s.index('/* K tile 19 */',a);sec=s[a:b];out=[]
 # A cohort is exactly the interval after one MFMA and before the next MFMA/frontier.
 starts=[m.end() for m in re.finditer(r'^v_mfma[^\n]*\n',sec,re.M)];ends=[m.start() for m in re.finditer(r'^v_mfma[^\n]*\n',sec,re.M)][1:]+[len(sec)]
 for x,y in reversed(list(zip(starts,ends))):
  part=sec[x:y];end=next((m.start() for m in re.finditer(r'^/\* K tile|^s_waitcnt|^s_barrier',part,re.M)),len(part));sec=sec[:x]+transform(part[:end])+part[end:]+sec[y:]
 return s[:a]+sec+s[b:]
