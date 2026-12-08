"""Isolate the four-wave operand mapping using explicit B VGPR-to-LDS writes and scale reads."""
from pathlib import Path
import sys,re
W=Path(__file__).resolve().parents[1];s=(W/'drivers/port4.py').read_text();lo=s.index('def bload(t):');hi=s.index('def spre_load():',lo)
s=s[:lo]+'''def bload(t):
 stg=(t%a.ring)*STAGE
 e('v_and_b32 v7, 15, v95'); e('v_mul_lo_u32 v7, v7, 5120'); e('v_lshrrev_b32 v8, 4, v95'); e('v_lshl_add_u32 v7, v8, 5, v7')
 for i,off in enumerate([0,16,128,144]):
  e(f'buffer_load_dwordx4 v[{208+4*i}:{211+4*i}], v7, s[84:87], 0 offen offset:{off}'); issued.append(f'B{t}')
 e('s_waitcnt vmcnt(0) // explicit per-wave B vector loads')
 r0,r1,base='v9','v11',stg
 if stg+4096>65535:
  e(f'v_add_u32 v102, {stg}, v9');e(f'v_add_u32 v103, {stg}, v11');r0,r1,base='v102','v103',0
 for i,off in enumerate([0,0,4096,4096]): e(f'ds_write_b128 {r0 if i%2==0 else r1}, v[{208+4*i}:{211+4*i}] offset:{base+off}')
 e('s_waitcnt lgkmcnt(0)');e('s_add_u32 s84, s84, 256');e('s_addc_u32 s85, s85, 0')

''' +s[hi:]
lo=s.index('def spre_load():');hi=s.index('def vmwait(',lo);s=s[:lo]+'''def spre_load():
 return

''' +s[hi:]
s=s.replace("e(f'ds_read_b32 v19, v14 offset:{so} // MXSA')\n        e(f'ds_read_b32 v85, v17 offset:{so} // MXSB')", "e('v_lshlrev_b32 v102, 2, v95'); e(f'buffer_load_dword v19, v102, s[88:91], 0 offen offset:{t*256}'); e(f'buffer_load_dword v85, v102, s[92:95], 0 offen offset:{t*256}'); e('s_waitcnt vmcnt(0)')")
s=s.replace("'.amdhsa_accum_offset 208'","'.amdhsa_accum_offset 224'").replace("'.amdhsa_next_free_vgpr 212'","'.amdhsa_next_free_vgpr 228'").replace("'.vgpr_count: 208'","'.vgpr_count: 224'")
# Preserve sys.argv for the derived emitter.
exec(compile(s,'port4-explicit','exec'))
