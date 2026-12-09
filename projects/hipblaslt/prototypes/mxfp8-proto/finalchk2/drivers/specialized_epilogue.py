# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Specialize existing fused store setup to the guarded launch; keep its stores."""
import re
import preserve2048 as p
def specialize(s):
 a=s.index('/* PLSKEEP restore raw launch state;')
 b=s.index('s_cmp_eq_u32 s10, 1',a)
 old=s[a:b]
 # Fast eligibility loads only the dimensions, alpha/beta, D/strides and SAB
 # state needed by this guarded store. Full ABI restoration is fallback-only.
 raw=16 if 's_add_u32 s0, s0, 16' in old else 0
 new=f'''/* PLSKEEP restore raw launch state; specialized generated store setup */
s_load_dwordx4 s[16:19], s[0:1], {raw}
s_load_dwordx2 s[44:45], s[0:1], {raw+112}
s_load_dwordx8 s[48:55], s[0:1], {raw+128}
s_load_dwordx8 s[80:87], s[0:1], {raw+160}
s_load_dword s88, s[0:1], {raw+208}
s_waitcnt lgkmcnt(0)
'''
 gate=old[old.index('s_xor_b32 s98, s44'):old.index('s_add_u32 s0, s0, 16') if raw else len(old)]
 new+=gate
 new+='s_cmp_eq_u32 s52, 1152\ns_cselect_b32 s98, s98, 1\ns_cmp_eq_u32 s98, 0\ns_cselect_b32 s10, 1, 0\n'
 if raw:new+='s_add_u32 s0, s0, 16\ns_addc_u32 s1, s1, 0\n'
 s=s[:a]+new+s[b:]
 # Only generic tiles need full batched/StreamK/epilogue bookkeeping.
 branch=s.index('s_cbranch_scc1 label_PLSKEEP_Fused_Loop',a);end=s.index('\n',branch)+1
 s=s[:end]+p.restore(False)+s[end:]
 # Eligible tiles have exactly 96 tokens and D stride1152 (both guarded).
 a=s.index('/* PLSKEEP fused terminal tile')
 x=s.index('s_mul_i32 s8, s[sgprWorkGroup1], 96',a)
 y=s.index('s_mov_b32 s15, Srd127_96',x)
 setup='''/* specialized-epilogue: full-tile D address, no per-batch/general size math */
s_mul_i32 s8, s[sgprWorkGroup1], 221184
s_mov_b32 s14, 221184
s_add_u32 s12, s[sgprAddressD], s8
s_addc_u32 s13, s[sgprAddressD+1], 0
'''
 s=s[:x]+setup+s[y:]
 return s
