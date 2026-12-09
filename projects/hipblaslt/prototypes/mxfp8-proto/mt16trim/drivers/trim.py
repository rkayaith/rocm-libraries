# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Closed-form one-wave address/LDS setup used within prologue-trim."""
def trim(s):
 setup='''// mt16chain prologue-trim: one-wave closed-form SRDs and offsets
s_cmp_eq_u32 s5, 0
s_cbranch_scc0 label_MT16_SetupGeneric
s_cmp_eq_u32 s46, 1
s_cbranch_scc0 label_MT16_SetupGeneric
s_cmp_eq_u32 s19, 5120
s_cbranch_scc0 label_MT16_SetupGeneric
s_cmp_eq_u32 s28, 5120
s_cbranch_scc0 label_MT16_SetupGeneric
s_cmp_eq_u32 s32, 5120
s_cbranch_scc0 label_MT16_SetupGeneric
s_and_b32 s77, s16, 15
s_cmp_eq_u32 s77, 0
s_cbranch_scc0 label_MT16_SetupGeneric
s_cmp_eq_u32 s17, 32
s_cbranch_scc0 label_MT16_SetupGeneric
s_mov_b32 s56, 0
s_mov_b32 s55, 16384
s_mov_b32 s54, 32768
s_mov_b32 s53, 33792
s_mov_b32 s52, 34816
s_mov_b32 s51, 34816
s_mov_b32 s50, 100352
s_mov_b32 s49, 100352
s_and_b32 s48, s2, 1
s_and_b32 s47, s3, 1
s_mul_i32 s77, s2, 81920
s_add_u32 s60, s20, s77
s_addc_u32 s61, s21, 0
s_mov_b32 s62, 77824
s_mov_b32 s63, 0x20000
s_mul_i32 s77, s3, 81920
s_add_u32 s64, s24, s77
s_addc_u32 s65, s25, 0
s_mov_b32 s66, 77824
s_mov_b32 s67, 0x20000
s_lshr_b32 s77, s2, 1
s_mul_i32 s77, s77, 5120
s_add_u32 s68, s22, s77
s_addc_u32 s69, s23, 0
s_mov_b32 s70, 1024
s_mov_b32 s71, 0x20000
s_mov_b64 s[72:73], s[26:27]
s_mov_b32 s74, 1024
s_mov_b32 s75, 0x20000
v_lshrrev_b32 v23, 3, v0
v_and_b32 v21, 7, v0
v_bfe_u32 v24, v0, 4, 1
v_lshlrev_b32 v24, 2, v24
v_xor_b32 v21, v21, v24
v_lshlrev_b32 v24, 4, v21
s_mov_b32 s77, 5120
v_mul_lo_u32 v25, s77, v23
v_add_u32 v1, v24, v25
v_and_b32 v24, 4, v21
v_add_u32 v21, 2, v21
v_and_b32 v21, 3, v21
v_or_b32 v21, v21, v24
v_lshlrev_b32 v21, 4, v21
v_add_u32 v25, 40960, v25
v_add_u32 v2, v21, v25
v_mov_b32 v7, v1
v_mov_b32 v8, v2
v_and_b32 v21, 15, v0
v_lshrrev_b32 v22, 4, v0
v_lshrrev_b32 v23, 3, v21
v_lshlrev_b32 v23, 1, v23
v_add_u32 v25, v22, v23
v_and_b32 v25, 3, v25
v_lshrrev_b32 v23, 1, v21
v_and_b32 v23, 1, v23
v_lshlrev_b32 v23, 2, v23
v_or_b32 v25, v25, v23
v_lshlrev_b32 v24, 7, v21
v_lshlrev_b32 v3, 4, v25
v_add_u32 v3, v3, v24
v_xor_b32 v5, 64, v3
v_add_u32 v9, 16384, v3
v_add_u32 v11, 16384, v5
s_mov_b32 s77, 34816
v_add_u32 v4, v3, s77
v_xor_b32 v4, v3, v4
v_add_u32 v6, v5, s77
v_xor_b32 v6, v5, v6
v_add_u32 v10, v9, s77
v_xor_b32 v10, v9, v10
v_add_u32 v12, v11, s77
v_xor_b32 v12, v11, v12
v_lshlrev_b32 v13, 4, v0
v_mov_b32 v17, v13
v_lshlrev_b32 v21, 2, v0
v_add_u32 v15, 32768, v21
v_add_u32 v19, 33792, v21
v_mov_b32 v14, s48
s_mov_b32 s78, 0x3010301
v_mul_lo_u32 v14, s78, v14
v_add_u32 v14, 0x3020100, v14
v_mov_b32 v18, s47
v_mul_lo_u32 v18, s78, v18
v_add_u32 v18, 0x3020100, v18
v_add_u32 v16, v15, s77
v_xor_b32 v16, v15, v16
v_add_u32 v20, v19, s77
v_xor_b32 v20, v19, v20
s_mov_b32 s12, 5
s_branch label_GSU_1
label_MT16_SetupGeneric:
'''
 return s.replace('label_WGM:\n','label_WGM:\n'+setup,1)
