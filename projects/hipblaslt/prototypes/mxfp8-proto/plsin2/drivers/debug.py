# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import struct,json,re
W=Path(__file__).resolve().parents[1]
p=W/'drivers/batch.py';exec(compile(p.read_text().split('for r in rows:')[0],str(p),'exec'))
r=rows[0];v=next(v for v in r['variants'] if v['label']=='raw_rolled_generic');src=W/'kernels/128_1280_4096-raw_rolled_generic.s';s=src.read_text()
regs=[0,1,2,3,4,5,10,11,12,16,17,19,36,37,40,41,42,43,44,45,48,49,52,53,54,55,68,69,70,71]
body='label_PLSIN2_Debug:\n'
for i,sr in enumerate(regs):body+=f'v_mov_b32 v{220+i}, s{sr}\n'
body+='s_mov_b64 s[88:89], s[48:49]\ns_mov_b32 s90, BufferOOB\ns_mov_b32 s91, Srd127_96\nv_mov_b32 v219, 0\n'
for i in range(0,28,4):body+=f'buffer_store_dwordx4 v[{220+i}:{223+i}], v219, s[88:91], 0 offen offset:{i*4}\n'
body+='buffer_store_dwordx2 v[248:249], v219, s[88:91], 0 offen offset:112\nbuffer_store_dword v1, v219, s[88:91], 0 offen offset:120\nbuffer_store_dword v2, v219, s[88:91], 0 offen offset:124\nbuffer_store_dword v3, v219, s[88:91], 0 offen offset:128\nbuffer_store_dword v4, v219, s[88:91], 0 offen offset:132\nbuffer_store_dword v5, v219, s[88:91], 0 offen offset:136\nbuffer_store_dword v6, v219, s[88:91], 0 offen offset:140\ns_waitcnt vmcnt(0)\ns_endpgm\n'
s=re.sub(r's_branch label_Summation_End_\d+\nlabel_FP_Fallback:', 's_branch label_PLSIN2_Debug\nlabel_FP_Fallback:',s);s=s.replace('label_ASM_End:',body+'label_ASM_End:',1)
(W/'kernels/debug.s').write_text(s);spec=v['spec'].replace('raw_rolled_generic=','debug=').replace(src.name,'debug.s');wait_idle()
ret,_=invoke(['python','patches/rt.py','dump','results/cap/hipbmm-'+r['shape'],'--out','results/debug','--v',spec],dict(ASMLAB_T=128,ASMLAB_H1=1280,ASMLAB_H2=4096,RT_SLOTS=1,RT_BUS='75'),'results/debug.log');assert ret==0
raw=(W/'results/debug.debug.bin').read_bytes();vals=struct.unpack('<36I',raw[:144]);print(dict(zip(map(str,regs),vals)));print('V1_V6',vals[30:]);(W/'results/debug-registers.json').write_text(json.dumps(dict(sgprs=dict(zip(map(str,regs),vals)),v1_v6=vals[30:]),indent=2)+'\n')
