# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,struct
W=Path(__file__).resolve().parents[1]
s= (W/'kernels/128_1280_4096-raw_rolled_generic.s').read_text().replace('s_trap 2','s_branch label_RB4_Debug')
body='label_RB4_Debug:\n'
for v,sr in enumerate([92,4,5,43,28,32,45,52,38,41,42,2],220):body+=f'v_mov_b32 v{v}, s{sr}\n'
body+='s_mov_b64 s[88:89], s[48:49]\ns_mov_b32 s90, BufferOOB\ns_mov_b32 s91, Srd127_96\nv_mov_b32 v219, 0\nbuffer_store_dwordx4 v[220:223], v219, s[88:91], 0 offen offset:0\nbuffer_store_dwordx4 v[224:227], v219, s[88:91], 0 offen offset:16\nbuffer_store_dwordx4 v[228:231], v219, s[88:91], 0 offen offset:32\ns_waitcnt vmcnt(0)\ns_endpgm\n'
s=s.replace('label_ASM_End:',body+'label_ASM_End:',1);(W/'kernels/debug-bridge.s').write_text(s)
p=W/'drivers/batch.py';exec(compile(p.read_text().split('for r in rows:')[0],str(p),'exec'));wait_idle()
v=next(v for v in rows[0]['variants'] if v['label']=='raw_rolled_generic');spec=v['spec'].replace('raw_rolled_generic=','debug=').replace('kernels/128_1280_4096-raw_rolled_generic.s','kernels/debug-bridge.s')
ret,_=invoke(['python','patches/rt.py','dump','results/cap/hipbmm-128_1280_4096','--out','results/debug-bridge','--v',spec],dict(ASMLAB_T=128,ASMLAB_H1=1280,ASMLAB_H2=4096,RT_SLOTS=1,RT_BUS='75'),'results/debug-bridge.log');assert ret==0
print(struct.unpack('<12I',(W/'results/debug-bridge.debug.bin').read_bytes()[:48]))
