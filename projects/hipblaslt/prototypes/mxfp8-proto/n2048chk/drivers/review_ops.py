# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import re

def byte(s):
 old='v_bfe_u32 v219, v0, 4, 2\nv_lshlrev_b32 v219, 3, v219\nv_mov_b32 v198, s99\nv_add_u32 v198, 98304, v198'
 assert s.count(old)==1
 s=s.replace(old,'v_and_b32 v198, 63, v0\nv_lshrrev_b32 v198, 4, v198\nv_add_u32 v198, s99, v198\nv_add_u32 v198, 98304, v198')
 s,n=re.subn(r'ds_read_b32 (v(?:18|19|220|221)), v198',r'ds_read_u8 \1, v198',s);assert n==40
 s,n=re.subn(r'^v_lshrrev_b32 v(18|19|220|221), v219, v\1\n','',s,flags=re.M);assert n==40
 return s

def lean(s):
 old='s_cmp_eq_u32 s10, 1\ns_cbranch_scc1 label_PLSKEEP_Fused_Loop'
 assert s.count(old)==1
 s=s.replace(old,'/* lean-epilogue: complete terminal MFMAs and enter the clipped hand store. */',1)
 old='s_branch label_Summation_End_26\nlabel_PLSKEEP_Fused_Loop:'
 assert s.count(old)==1
 return s.replace(old,'s_branch label_SkipToEnd\nlabel_PLSKEEP_Fused_Loop:',1)

def address(s):
 # Carry the already selected terminal-address overlap into the active lean arm.
 a=s.index('label_SkipToEnd:');b=s.index('v_accvgpr_read_b32 v120, acc0',a)
 c=s.index('s_mul_i32 s8, s[sgprWorkGroup1], 96',b)
 e=s.index('v_cvt_pk_bf16_f32 v168, v120, v121',c)
 setup=s[c:e]
 return s[:b]+'/* Terminal output setup covers the final MFMA-to-ACC-read dependency. */\n'+setup+s[b:c]+s[e:]
