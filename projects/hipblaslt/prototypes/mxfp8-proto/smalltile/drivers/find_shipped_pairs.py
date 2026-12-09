# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess as sp,re,collections,json,sys
W=Path('/workspace');sys.path.insert(0,str(W/'patches'));import hazscan;from bare_capture import loadcap
cap=loadcap('results/cap/hipbmm-32_1280_4096');t=sp.check_output(['/opt/rocm/llvm/bin/llvm-objdump','-t',str(cap.elf)],text=True);functions=sorted({int(m[1],16):m[2] for m in re.finditer(r'^([0-9a-f]{16})\s.*\sF\s+\.text\s+[0-9a-f]+\s+(?:\.\w+\s+)?(\S+)$',t,re.M)}.items());seen=collections.deque(maxlen=4);candidates=set();out=[]
for l in (W/'results/shipped-all.disasm').open():
 m=hazscan.INS.match(l)
 if not m:continue
 op,rest,addr=m[1],m[2],int(m[3],16)
 if op=='v_mfma_scale_f32_16x16x128_f8f6f4' and any(x[0]=='v_perm_b32' for x in seen) or op=='v_cvt_f32_u32_e32' and any(x[0]=='v_readfirstlane_b32' for x in seen):
  function=next(n for a,n in reversed(functions) if a<=addr);candidates.add(function)
 seen.append((op,rest,addr))
print('CANDIDATE_FUNCTIONS',len(candidates),flush=True)
import os
for name in sorted(candidates):
 os.environ['HZ_SYM']=name;a=hazscan.scan(cap.elf);hits=[h for h in a['hits'] if (h['text'].split()[0]=='v_mfma_scale_f32_16x16x128_f8f6f4' and any(p[1].split()[0]=='v_perm_b32' for p in h['producer'].values())) or (h['text'].split()[0]=='v_cvt_f32_u32_e32' and any(p[1].split()[0]=='v_readfirstlane_b32' for p in h['producer'].values()))]
 if hits:out.append(dict(kernel=name,hits=hits,scan=a));(W/'results/shipped-pair-witnesses.json').write_text(json.dumps(out,indent=2)+'\n');print('PAIR_WITNESS',name,len(hits),flush=True)
 if out and len({h['text'].split()[0] for x in out for h in x['hits']})==2:break
print('PAIR_SEARCH_DONE',len(out),flush=True)
