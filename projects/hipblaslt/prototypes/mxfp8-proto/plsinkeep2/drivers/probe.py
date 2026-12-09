# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,re
W=Path('/workspace');r=json.loads((W/'specs/manifest.json').read_text())[0];r['id']='probe-zero-bias';r['variants']=r['variants'][2:8];r['path_rows']=r['path_rows'][2:8]
for v,q in zip(r['variants'],r['path_rows']):
 p=W/q['kernel_path'];s=p.read_text()
 for tag in ['Ring','DTV','Unroll']:
  a=s.find('/* NLL_C1_FUSED start */',s.find('/* PLSKEEP:')) if tag=='Ring' else -1
  # Find each copy through its unique KEEP label; only copied bodies have namespaced bias labels.
  start=s.find('label_Load_Biasf32_0_KEEP_'+tag+':')
  if start<0:continue
  end=s.index('label_Load_Bias_End_KEEP_'+tag+':',start)+len('label_Load_Bias_End_KEEP_'+tag+':\n')
  s=s[:start]+'// probe: null bias guard proves zero contribution\n'+s[end:]
  for b in ['ds_read_b128 v[132:135], v99 offset:0','ds_read_b128 v[140:143], v99 offset:64']:
   idx=s.index(b,start);e=s.index('\n',idx);reg=132 if '132' in b else 140
   s=s[:idx]+''.join(f'v_mov_b32 v{i}, 0\n' for i in range(reg,reg+4))+s[e+1:]
  s=s.replace('s_waitcnt lgkmcnt(1)                               // dscnt(1) = 2 - 1 (bias) (interleaved)','s_waitcnt lgkmcnt(0)')
 out=p.with_name(p.stem+'-probe.s');out.write_text(s);q['kernel_path']=str(out.relative_to(W));v['spec']=v['spec'].replace(str(p),str(out));v.pop('sha256',None)
(W/'specs/probe.json').write_text(json.dumps([r],indent=2)+'\n')
