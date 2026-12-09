# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,re
W=Path('/workspace');r=json.loads((W/'specs/manifest.json').read_text())[0];r['id']='probe-store';r['variants']=r['variants'][2:8];r['path_rows']=r['path_rows'][2:8]
for v,q in zip(r['variants'],r['path_rows']):
 p=W/q['kernel_path'];s=p.read_text()
 for tag in ['Ring','DTV','Unroll']:
  start=s.find('label_Load_Biasf32_0_KEEP_'+tag+':')
  if start<0:continue
  end=s.index('/* hoisted 16bit dwordx4 store lane math',start)
  s=s[:start]+s[end:]
  start=s.index('s_cmpk_eq_u32 s[sgprActivationType], 3',start);end=s.index('label_GW_B0_GSU1_KEEP_'+tag+':',start)
  s=s[:start]+s[end:]
  # Guard-proven bias-null/activation-none: retain exact accumulator conversion,
  # lane swap, address and store sequence. Avoid unnecessary bias and activation.
  a=s.index('label_GW_B0_GSU1_KEEP_'+tag+':');b=s.index('s_endpgm',a)
  z=s[a:b];z=re.sub(r'^ds_read_b128 v\[(132:135|140:143)\][^\n]*\n|^v_pk_add_f32[^\n]*\n|^s_swappc_b64[^\n]*\n|^v_mov_b64[^\n]*\n','',z,flags=re.M)
  s=s[:a]+z+s[b:]
 out=p.with_name(p.stem+'-storeprobe.s');out.write_text(s);q['kernel_path']=str(out.relative_to(W));v['spec']=v['spec'].replace(str(p),str(out));v.pop('sha256',None)
(W/'specs/probe-store.json').write_text(json.dumps([r],indent=2)+'\n')
