#!/usr/bin/env python3
"""tsfly.py IN.s OUT.s : per-wave timeline records in FlyDSL's t128x128x128_w1x4_nb5_sk1_bd2_nt final ISA (diagnostic,
wrong output; same record layout as gen.py TS=1): s_memrealtime at entry; Out pointer (kernarg 0x0, s[12:13]), tile (workgroup
id y, s9) and wave saved after the first kernel-argument wait; after the last store lane 0 writes {start, end, HW_ID,
XCC_ID, 0, 0} at token row 0, bytes tile*256 + 32*wave."""
import re, sys
src, dst = sys.argv[1:3]
s = open(src).read()
lab = re.search(r'^(bmm_a8w8_mxscale\w+):\n', s, re.M)
s = s.replace(lab.group(0), lab.group(0) + '\ts_memrealtime s[96:97] // tstamp start\n', 1)
i = s.index('\ts_waitcnt lgkmcnt(0)\n', lab.end())
j = i + len('\ts_waitcnt lgkmcnt(0)\n')
assert 'v_readfirstlane_b32 s36, v0' in s[lab.end():i]
s = s[:j] + '\ts_mov_b32 s98, s12\n\ts_mov_b32 s99, s13\n\ts_mov_b32 s100, s9\n\ts_lshr_b32 s101, s36, 6\n' + s[j:]
k = s.rindex('s_endpgm', 0, s.index('.Lfunc_end'))
rec = ['s_mov_b64 exec, -1', 's_waitcnt vmcnt(0)', 's_barrier', 's_memrealtime s[92:93]', 's_getreg_b32 s94, hwreg(HW_REG_HW_ID)',
       's_getreg_b32 s95, hwreg(HW_REG_XCC_ID)', 's_waitcnt lgkmcnt(0)', 's_mov_b32 s88, s98', 's_mov_b32 s89, s99',
       's_mov_b32 s90, -1', 's_mov_b32 s91, 0x20000', 's_lshl_b32 s100, s100, 8', 's_lshl_b32 s101, s101, 5',
       's_add_u32 s100, s100, s101', 'v_mov_b32 v0, s96', 'v_mov_b32 v1, s97', 'v_mov_b32 v2, s92', 'v_mov_b32 v3, s93',
       'v_mov_b32 v4, s94', 'v_mov_b32 v5, s95', 'v_mov_b32 v6, 0', 'v_mov_b32 v7, 0', 'v_mov_b32 v8, s100', 's_mov_b64 exec, 1',
       'buffer_store_dwordx4 v[0:3], v8, s[88:91], 0 offen', 'buffer_store_dwordx4 v[4:7], v8, s[88:91], 0 offen offset:16',
       's_waitcnt vmcnt(0)', 's_endpgm']
s = s[:k] + '\n\t'.join(rec) + s[k + len('s_endpgm'):]
s = re.sub(r'\.amdhsa_next_free_sgpr \d+', '.amdhsa_next_free_sgpr 102', s).replace('amdgcn-amd-amdhsa-unknown-gfx950', 'amdgcn-amd-amdhsa--gfx950')
open(dst, 'w').write(s)
print(dst)
