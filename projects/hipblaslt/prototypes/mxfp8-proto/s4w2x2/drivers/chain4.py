"""Port emitter with explicit four-wave lane operands; isolate each retained optimization."""
from pathlib import Path
import sys,re
W=Path(__file__).resolve().parents[1]
mode=sys.argv.pop(1)
s=(W/'drivers/port4.py').read_text()
s=s.replace("p.add_argument('inp'); p.add_argument('out')", "p.add_argument('inp'); p.add_argument('out')")
# The hardware DTL component placement changes with the number of waves. Use explicit
# coalesced writes to make the quadrant operand contract independent of that placement.
lo=s.index('def bload(t):');hi=s.index('def spre_load():',lo)
s=s[:lo]+'''def bload(t):
 stg=(t%a.ring)*STAGE
 e('s_mov_b32 s22, 5120'); e('v_and_b32 v7, 15, v95');e('v_mul_lo_u32 v7, v7, s22');e('v_lshrrev_b32 v8, 4, v95');e('v_lshl_add_u32 v7, v8, 4, v7')
 for i,off in enumerate([0,64,128,192]):
  e(f'buffer_load_dwordx4 v[{208+4*i}:{211+4*i}], v7, s[84:87], 0 offen offset:{off}');issued.append(f'B{t}')
 e('s_waitcnt vmcnt(0) // explicit B loads')
 e('v_lshlrev_b32 v102, 4, v0')
 for i in range(4):
  e(f'v_add_u32 v103, {BB+stg+i*4096}, v102');e(f'ds_write_b128 v103, v[{208+4*i}:{211+4*i}]')
 e('s_waitcnt lgkmcnt(0)');e('s_add_u32 s84, s84, 256');e('s_addc_u32 s85, s85, 0')

''' +s[hi:]
# B reads use the same coalesced component planes as writes.
lo=s.index('# B LDS-read offsets');hi=s.index('# scales',lo)
s=s[:lo]+"e('v_lshlrev_b32 v9, 4, v0');e(f'v_add_u32 v9, {BB}, v9');e('v_mov_b32 v11, v9')\n"+s[hi:]
s=s.replace("for i, off in enumerate([0, 0, 4096, 4096]):", "for i, off in enumerate([0, 4096, 8192, 12288]):")
# Read the raw swizzled scales and swap adjacent row-half bytes for each quadrant.
lo=s.index('def spre_load():');hi=s.index('def vmwait(',lo)
s=s[:lo]+'''def spre_load():
 for t in range(NT):
  e('v_lshlrev_b32 v102, 2, v95')
  e(f'buffer_load_dword v19, v102, s[88:91], 0 offen offset:{t*256}')
  e(f'buffer_load_dword v85, v102, s[92:95], 0 offen offset:{t*256}')
  e('s_waitcnt vmcnt(0)')
  e(f'v_add_u32 v103, {t*256}, v102');e('ds_write_b32 v103, v19');e('ds_write_b32 v103, v85 offset:2048')
 e('s_waitcnt lgkmcnt(0)')

''' +s[hi:]
s=s.replace("e(f'ds_read_b32 v19, v14 offset:{so} // MXSA')\n        e(f'ds_read_b32 v85, v17 offset:{so} // MXSB')", """if a.spre:
            e('v_lshlrev_b32 v102, 2, v95');e(f'ds_read_b32 v19, v102 offset:{t*256}');e(f'ds_read_b32 v85, v102 offset:{2048+t*256}')
        else:
            e('v_lshlrev_b32 v102, 2, v95');e(f'buffer_load_dword v19, v102, s[88:91], 0 offen offset:{t*256}');e(f'buffer_load_dword v85, v102, s[92:95], 0 offen offset:{t*256}');e('s_waitcnt vmcnt(0)')""")
s=s.replace("e('s_lshl_b32 s22, s101, 4'); e('v_lshrrev_b32 v85, s22, v85 // select token-wave scale');", """e('s_mul_i32 s22, s100, 0x03010301');e('s_add_u32 s22, s22, 0x03020100');e('v_perm_b32 v19, v19, v19, s22')
    e('s_mul_i32 s22, s101, 0x03010301');e('s_add_u32 s22, s22, 0x03020100');e('v_perm_b32 v85, v85, v85, s22')""")
lo=s.index('    so = t * 256 if a.spre else stg');hi=s.index("    e('s_waitcnt lgkmcnt(0)')\n    # refills",lo)
s=s[:lo]+"""    if a.spre:
        e('v_lshlrev_b32 v102, 2, v95');e(f'ds_read_b32 v19, v102 offset:{t*256}');e(f'ds_read_b32 v85, v102 offset:{2048+t*256}')
    else:
        e('v_lshlrev_b32 v102, 2, v95');e(f'buffer_load_dword v19, v102, s[88:91], 0 offen offset:{t*256}');e(f'buffer_load_dword v85, v102, s[92:95], 0 offen offset:{t*256}');e('s_waitcnt vmcnt(0)')
"""+s[hi:]
# Preserve full-K bounds for direct per-tile scale reads.
s=s.replace("{NT * 256 if a.spre else 256}","{NT * 256}")
# Reserve temp VGPRs and enough LDS for all ring modes and broadcast.
s=s.replace("'.amdhsa_accum_offset 208'", "'.amdhsa_accum_offset 224'").replace("'.amdhsa_next_free_vgpr 212'", "'.amdhsa_next_free_vgpr 228'").replace("'.vgpr_count: 208'", "'.vgpr_count: 224'")
# normal/preshuffled LDS A paths precede the DTV step.
if mode in ('normal','pshuffle'):
 s=s.replace('STAGE = 32768 if a.compact else 40960','STAGE = 32768')
 s=s.replace('BB = 0x4000 if a.compact else 0x2000','BB = 32768')
 s=s.replace('WL = BB + a.ring * STAGE','WL = 16384 + a.ring * STAGE')
 s=s.replace("e(f'v_add_u32 v9, {BB}, v9')", "e('v_add_u32 v9, 32768, v9')")
 lo=s.index('def wload(t):');hi=s.index('def bload(t):',lo)
 src='''def wload(t):
 stg=(t%a.ring)*STAGE
 e('s_mov_b32 s22, 5120');e('v_and_b32 v7, 15, v95');e('v_mul_lo_u32 v7, v7, s22');e('v_lshrrev_b32 v8, 4, v95');e('v_lshl_add_u32 v7, v8, 4, v7')
 for i,off in enumerate([0,64,128,192]):
  e(f'buffer_load_dwordx4 v[{208+4*i}:{211+4*i}], v7, s[80:83], 0 offen offset:{off} nt');issued.append(f'W{t}')
 e('s_waitcnt vmcnt(0) // A loads before explicit LDS publication')
 e('v_lshlrev_b32 v102, 4, v0')
 for i in range(4):
  e(f'v_add_u32 v103, {16384+stg+i*4096}, v102');e(f'ds_write_b128 v103, v[{208+4*i}:{211+4*i}]')
 e('s_waitcnt lgkmcnt(0)');e('s_add_u32 s80, s80, 256');e('s_addc_u32 s81, s81, 0')

'''
 if mode=='pshuffle':
  src=src.replace('v7, s[80:83]', 'v1, s[80:83]').replace('enumerate([0,64,128,192])','enumerate([0,1024,2048,3072])').replace('s80, s80, 256','s80, s80, 4096')
 s=s[:lo]+src+s[hi:]
 if mode=='normal':
  s=s.replace('{NT * 4096}', '{NT * 256}').replace('{NT*4096}', '{NT*256}')
  s=s.replace("while wdone < len(OWNW) and OWNW[wdone] <= t - 1 + NBW:","while wdone < len(OWNW) and OWNW[wdone] <= t + a.ring:")
 else:
  s=s.replace("while wdone < len(OWNW) and OWNW[wdone] <= t - 1 + NBW:","while wdone < len(OWNW) and OWNW[wdone] <= t + a.ring:")
 anchor="    r0, r1, base = 'v9', 'v11', stg"
 s=s.replace(anchor,"""    e('v_lshlrev_b32 v102, 4, v0')
    for i in range(4):
        e(f'v_add_u32 v103, {16384+stg+i*4096}, v102');e(f'ds_read_b128 v[{vb+4*i}:{vb+4*i+3}], v103')
"""+anchor)
# All ring variants fit in 128 KiB; the arrival word is outside the ring.
s=s.replace("'.amdhsa_group_segment_fixed_size 122880'", "'.amdhsa_group_segment_fixed_size 131072'").replace("'.group_segment_fixed_size: 122880'", "'.group_segment_fixed_size: 131072'")
# Scale-per-tile mode is not tied to compact allocation (explicit panel layout).
s=s.replace('if a.compact:\n    assert a.spre','if a.compact:\n    pass')
import os
if os.environ.get('CHAIN_DTL')=='1':
 lo=s.index('def bload(t):');hi=s.index('def spre_load():',lo)
 s=s[:lo]+"""def bload(t):
  stg=(t%a.ring)*STAGE
  e('v_lshrrev_b32 v108, 3, v95');e('s_lshl_b32 s22, s99, 3');e('v_add_u32 v108, s22, v108')
  e('v_and_b32 v100, 7, v95');e('v_bfe_u32 v107, v95, 4, 1');e('v_lshlrev_b32 v107, 2, v107');e('v_xor_b32 v100, v100, v107')
  e('v_and_b32 v107, 4, v100');e('v_and_b32 v100, 3, v100');e('s_lshl_b32 s22, s100, 1');e('v_add_u32 v100, s22, v100');e('v_and_b32 v100, 3, v100');e('v_or_b32 v100, v100, v107');e('v_lshlrev_b32 v109, 4, v100')
  e('s_mov_b32 s22, 5120');e('v_mad_u32_u24 v7, v108, s22, v109')
  e('s_lshl_b32 s22, s99, 10')
  e(f's_add_u32 m0, s22, {BB+stg}');e('buffer_load_dwordx4 v7, s[84:87], 0 offen offset:0 lds');issued.append(f'B{t}')
  e(f's_add_u32 m0, s22, {BB+stg+3968}');e('buffer_load_dwordx4 v7, s[84:87], 0 offen offset:128 lds');issued.append(f'B{t}')
  e('s_add_u32 s84, s84, 256');e('s_addc_u32 s85, s85, 0')

"""+s[hi:]
 lo=s.index("e('v_lshlrev_b32 v9, 4, v0')");hi=s.index('# scales',lo)
 s=s[:lo]+"""# B LDS-read offsets, generated four-wave lane rotation and token quadrant.
e('v_and_b32 v100, 15, v95');e('v_bfe_u32 v101, v95, 4, 2');e('v_lshrrev_b32 v102, 3, v100');e('v_lshlrev_b32 v102, 1, v102');e('v_add_u32 v104, v101, v102');e('v_and_b32 v104, 3, v104');e('v_bfe_u32 v102, v100, 1, 1');e('v_lshlrev_b32 v102, 2, v102');e('v_add_u32 v104, v104, v102');e('v_xor_b32 v105, 4, v104');e('v_lshlrev_b32 v103, 7, v100');e('v_lshl_add_u32 v9, v104, 4, v103');e('v_lshl_add_u32 v11, v105, 4, v103');e('s_lshl_b32 s22, s101, 11');e('v_add_u32 v9, s22, v9');e('v_add_u32 v11, s22, v11');e(f'v_add_u32 v9, {BB}, v9');e(f'v_add_u32 v11, {BB}, v11')
"""+s[hi:]
 s=s.replace('enumerate([0, 4096, 8192, 12288])','enumerate([0, 0, 4096, 4096])')
 s=s.replace("e('s_mul_i32 s22, s101, 81920'); e('s_add_u32 s20, s20, s22'); ", '')
 s=s.replace("e(f's_sub_u32 s86, {16*K}, s22')", "e(f's_sub_u32 s86, {32*K}, s22')")
 s=s.replace("    e('s_waitcnt lgkmcnt(0)')\n    # refills", "    e('s_waitcnt lgkmcnt(0)')\n    e('s_barrier // all shared B reads complete before refills')\n    # refills")
 # A publication in LDS is followed by B shared-wave publication: synchronize before reads.
 s=s.replace("    r0, r1, base = 'v9', 'v11', stg", "    e('s_barrier // all four waves publish shared B tile')\n    r0, r1, base = 'v9', 'v11', stg")
 if mode=='dtv':
  s=s.replace("'.amdhsa_accum_offset 224'", "'.amdhsa_accum_offset 208'").replace("'.amdhsa_next_free_vgpr 228'", "'.amdhsa_next_free_vgpr 212'").replace("'.vgpr_count: 224'", "'.vgpr_count: 208'")
  s=s.replace('STAGE = 32768 if a.compact else 40960','STAGE = 8192')
  s=s.replace('BB = 0x4000 if a.compact else 0x2000','BB = 4096')
  s=s.replace('114688','32768').replace("'.amdhsa_group_segment_fixed_size 131072'", "'.amdhsa_group_segment_fixed_size 49152'").replace("'.group_segment_fixed_size: 131072'", "'.group_segment_fixed_size: 49152'")
exec(compile(s,'chain4-emitter','exec'))
