	.amdgcn_target "amdgcn-amd-amdhsa-unknown-gfx950"
	.amdhsa_code_object_version 6
	.text
	.globl	bmm_a8w8_mxscale_t32x32x512_w1x2_nb5_sk1_b1_s32_32x32_bd2_nt
	.p2align	8
	.type	bmm_a8w8_mxscale_t32x32x512_w1x2_nb5_sk1_b1_s32_32x32_bd2_nt,@function
bmm_a8w8_mxscale_t32x32x512_w1x2_nb5_sk1_b1_s32_32x32_bd2_nt:
	s_load_dwordx8 s[12:19], s[4:5], 0x0
	s_load_dwordx2 s[2:3], s[4:5], 0x20
	s_load_dword s24, s[4:5], 0x38
	v_readfirstlane_b32 s28, v0
	s_ashr_i32 s11, s10, 31
	s_lshr_b32 s0, s28, 2
	s_lshr_b32 s27, s28, 6
	s_and_b32 s26, s0, 16
	s_lshl_b32 s8, s8, 5
	s_lshl_b32 s25, s9, 5
	s_lshl_b64 s[0:1], s[10:11], 11
	s_waitcnt lgkmcnt(0)
	s_add_u32 s0, s14, s0
	s_addc_u32 s1, s15, s1
	s_mul_i32 s4, s10, 0xa00000
	s_mul_hi_i32 s5, s10, 0xa00000
	s_add_u32 s4, s16, s4
	s_addc_u32 s5, s17, s5
	s_lshl_b64 s[14:15], s[10:11], 6
	s_add_u32 s20, s18, s14
	s_addc_u32 s14, s19, s15
	s_mul_i32 s15, s10, 0x2800
	s_mul_hi_i32 s7, s10, 0x2800
	s_add_u32 s16, s2, s15
	v_and_b32_e32 v1, 15, v0
	v_bfe_u32 v2, v0, 4, 2
	s_addc_u32 s15, s3, s7
	s_or_b32 s2, s26, s25
	s_lshl_b32 s2, s2, 9
	v_lshlrev_b32_e32 v3, 6, v2
	v_lshlrev_b32_e32 v106, 2, v1
	v_or3_b32 v3, s2, v3, v106
	s_mov_b32 s3, 0x27000
	v_lshlrev_b32_e32 v7, 2, v3
	s_mov_b32 s6, 0xa00000
	s_and_b32 s5, s5, 0xffff
	s_mov_b32 s7, s3
	v_or_b32_e32 v3, 0x1000, v7
	buffer_load_dwordx4 v[98:101], v7, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[102:105], v7, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[90:93], v7, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[94:97], v7, s[4:7], 0 offen offset:3072 nt
	buffer_load_dwordx4 v[82:85], v3, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[86:89], v3, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[66:69], v3, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[70:73], v3, s[4:7], 0 offen offset:3072 nt
	s_add_i32 s17, s24, -1
	s_lshl_b32 s2, s17, 11
	s_lshl_b32 s17, s17, 6
	v_lshrrev_b32_e32 v3, 4, v0
	s_movk_i32 s18, 0x2800
	s_addk_i32 s2, 0x800
	s_and_b32 s1, s1, 0xffff
	s_add_i32 s22, s17, 64
	s_and_b32 s21, s14, 0xffff
	s_mov_b32 s23, s3
	s_and_b32 s17, s15, 0xffff
	s_mov_b32 s19, s3
	v_or_b32_e32 v4, 0x2000, v7
	buffer_load_dwordx4 v[34:37], v4, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[38:41], v4, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[26:29], v4, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[30:33], v4, s[4:7], 0 offen offset:3072 nt
	v_or_b32_e32 v4, 0x3000, v7
	buffer_load_dwordx4 v[18:21], v4, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[22:25], v4, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[10:13], v4, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[14:17], v4, s[4:7], 0 offen offset:3072 nt
	v_sub_u32_e32 v4, v0, v3
	v_or_b32_e32 v5, s8, v3
	v_lshlrev_b32_e32 v5, 6, v5
	v_lshlrev_b32_e32 v4, 2, v4
	s_lshl_b32 s15, s27, 8
	v_and_or_b32 v4, v4, 60, v5
	s_add_i32 m0, s15, 0x14000
	v_or_b32_e32 v5, 0x80, v0
	buffer_load_dword v4, s[20:23], 0 offen lds
	v_lshrrev_b32_e32 v4, 4, v5
	s_and_b32 s14, s28, 64
	v_sub_u32_e32 v6, v0, v4
	v_or_b32_e32 v4, s8, v4
	v_lshlrev_b32_e32 v4, 6, v4
	v_lshlrev_b32_e32 v6, 2, v6
	s_or_b32 s28, s14, 0x80
	v_and_or_b32 v4, v6, 60, v4
	s_lshl2_add_u32 m0, s28, 0x14000
	v_or_b32_e32 v8, 0x100, v0
	buffer_load_dword v4, s[20:23], 0 offen lds
	v_lshrrev_b32_e32 v4, 4, v8
	v_sub_u32_e32 v6, v0, v4
	v_or_b32_e32 v4, s8, v4
	v_lshlrev_b32_e32 v4, 6, v4
	v_lshlrev_b32_e32 v6, 2, v6
	s_or_b32 s29, s14, 0x100
	v_and_or_b32 v4, v6, 60, v4
	s_lshl2_add_u32 m0, s29, 0x14000
	v_or_b32_e32 v9, 0x180, v0
	buffer_load_dword v4, s[20:23], 0 offen lds
	v_lshrrev_b32_e32 v4, 4, v9
	v_sub_u32_e32 v6, v0, v4
	v_or_b32_e32 v4, s8, v4
	v_lshlrev_b32_e32 v4, 6, v4
	v_lshlrev_b32_e32 v6, 2, v6
	s_or_b32 s30, s14, 0x180
	v_and_or_b32 v4, v6, 60, v4
	s_lshl2_add_u32 m0, s30, 0x14000
	v_lshrrev_b32_e32 v5, 5, v5
	buffer_load_dword v4, s[20:23], 0 offen lds
	v_lshlrev_b32_e32 v4, 2, v0
	v_and_b32_e32 v6, 60, v4
	v_lshl_or_b32 v42, s9, 6, v6
	s_add_i32 m0, s15, 0x14800
	v_lshrrev_b32_e32 v8, 5, v8
	buffer_load_dword v42, s[16:19], 0 offen lds
	v_lshrrev_b32_e32 v42, 5, v0
	v_bitop3_b32 v44, v42, v0, 31 bitop3:0x78
	v_lshlrev_b32_e32 v44, 4, v44
	v_or_b32_e32 v45, s8, v42
	v_lshl_or_b32 v44, v45, 11, v44
	v_bitop3_b32 v45, v5, v0, 31 bitop3:0x78
	v_lshlrev_b32_e32 v45, 4, v45
	v_or_b32_e32 v5, s8, v5
	v_lshl_or_b32 v5, v5, 11, v45
	v_bitop3_b32 v45, v8, v0, 31 bitop3:0x78
	v_lshlrev_b32_e32 v45, 4, v45
	v_or_b32_e32 v8, s8, v8
	v_lshrrev_b32_e32 v9, 5, v9
	v_lshl_or_b32 v8, v8, 11, v45
	v_bitop3_b32 v45, v9, v0, 31 bitop3:0x78
	v_and_b32_e32 v43, 31, v0
	s_lshl_b32 s9, s27, 10
	v_lshlrev_b32_e32 v45, 4, v45
	v_or_b32_e32 v9, s8, v9
	s_mov_b32 m0, s9
	s_lshl_b32 s15, s28, 4
	v_lshl_or_b32 v9, v9, 11, v45
	v_bitop3_b32 v45, v42, v43, 16 bitop3:0x36
	buffer_load_dwordx4 v44, s[0:3], 0 offen lds
	s_mov_b32 m0, s15
	s_lshl_b32 s16, s29, 4
	v_lshlrev_b32_e32 v45, 4, v45
	v_or3_b32 v46, v42, 16, s8
	buffer_load_dwordx4 v5, s[0:3], 0 offen lds
	s_mov_b32 m0, s16
	s_lshl_b32 s17, s30, 4
	v_lshl_or_b32 v45, v46, 11, v45
	v_bitop3_b32 v46, v42, v43, 20 bitop3:0x36
	buffer_load_dwordx4 v8, s[0:3], 0 offen lds
	s_mov_b32 m0, s17
	s_lshl_b32 s14, s14, 4
	v_lshlrev_b32_e32 v46, 4, v46
	v_or3_b32 v47, v42, 20, s8
	buffer_load_dwordx4 v9, s[0:3], 0 offen lds
	s_add_i32 m0, s14, 0x2000
	v_lshl_or_b32 v46, v47, 11, v46
	v_bitop3_b32 v47, v42, v43, 24 bitop3:0x36
	buffer_load_dwordx4 v45, s[0:3], 0 offen lds
	s_add_i32 m0, s14, 0x2800
	v_lshlrev_b32_e32 v47, 4, v47
	v_or3_b32 v48, v42, 24, s8
	v_bitop3_b32 v43, v42, v43, 28 bitop3:0x36
	buffer_load_dwordx4 v46, s[0:3], 0 offen lds
	v_lshl_or_b32 v47, v48, 11, v47
	s_add_i32 m0, s14, 0x3000
	v_lshlrev_b32_e32 v43, 4, v43
	v_or3_b32 v42, v42, 28, s8
	buffer_load_dwordx4 v47, s[0:3], 0 offen lds
	v_lshl_or_b32 v42, v42, 11, v43
	s_add_i32 m0, s14, 0x3800
	v_or_b32_e32 v43, 0x200, v44
	buffer_load_dwordx4 v42, s[0:3], 0 offen lds
	s_add_i32 m0, s9, 0x4000
	s_nop 0
	buffer_load_dwordx4 v43, s[0:3], 0 offen lds
	v_or_b32_e32 v43, 0x200, v5
	s_add_i32 m0, s15, 0x4000
	s_nop 0
	buffer_load_dwordx4 v43, s[0:3], 0 offen lds
	v_or_b32_e32 v43, 0x200, v8
	s_add_i32 m0, s16, 0x4000
	s_nop 0
	buffer_load_dwordx4 v43, s[0:3], 0 offen lds
	v_or_b32_e32 v43, 0x200, v9
	s_add_i32 m0, s17, 0x4000
	s_nop 0
	buffer_load_dwordx4 v43, s[0:3], 0 offen lds
	v_or_b32_e32 v43, 0x200, v45
	s_add_i32 m0, s14, 0x6000
	s_nop 0
	buffer_load_dwordx4 v43, s[0:3], 0 offen lds
	v_or_b32_e32 v43, 0x200, v46
	s_add_i32 m0, s14, 0x6800
	s_nop 0
	buffer_load_dwordx4 v43, s[0:3], 0 offen lds
	v_or_b32_e32 v43, 0x200, v47
	s_add_i32 m0, s14, 0x7000
	s_nop 0
	buffer_load_dwordx4 v43, s[0:3], 0 offen lds
	v_or_b32_e32 v43, 0x200, v42
	s_add_i32 m0, s14, 0x7800
	s_nop 0
	buffer_load_dwordx4 v43, s[0:3], 0 offen lds
	v_or_b32_e32 v43, 0x400, v44
	s_add_i32 m0, s9, 0x8000
	s_nop 0
	buffer_load_dwordx4 v43, s[0:3], 0 offen lds
	v_or_b32_e32 v43, 0x400, v5
	s_add_i32 m0, s15, 0x8000
	v_or_b32_e32 v5, 0x600, v5
	buffer_load_dwordx4 v43, s[0:3], 0 offen lds
	v_or_b32_e32 v43, 0x400, v8
	s_add_i32 m0, s16, 0x8000
	s_nop 0
	buffer_load_dwordx4 v43, s[0:3], 0 offen lds
	v_or_b32_e32 v43, 0x400, v9
	s_add_i32 m0, s17, 0x8000
	s_nop 0
	buffer_load_dwordx4 v43, s[0:3], 0 offen lds
	v_or_b32_e32 v43, 0x400, v45
	s_add_i32 m0, s14, 0xa000
	s_nop 0
	buffer_load_dwordx4 v43, s[0:3], 0 offen lds
	v_or_b32_e32 v43, 0x400, v46
	s_add_i32 m0, s14, 0xa800
	s_nop 0
	buffer_load_dwordx4 v43, s[0:3], 0 offen lds
	v_or_b32_e32 v43, 0x400, v47
	s_add_i32 m0, s14, 0xb000
	s_nop 0
	buffer_load_dwordx4 v43, s[0:3], 0 offen lds
	v_or_b32_e32 v43, 0x400, v42
	s_add_i32 m0, s14, 0xb800
	s_nop 0
	buffer_load_dwordx4 v43, s[0:3], 0 offen lds
	v_or_b32_e32 v43, 0x600, v44
	s_add_i32 m0, s9, 0xc000
	s_nop 0
	buffer_load_dwordx4 v43, s[0:3], 0 offen lds
	s_add_i32 m0, s15, 0xc000
	s_nop 0
	buffer_load_dwordx4 v5, s[0:3], 0 offen lds
	v_or_b32_e32 v5, 0x600, v8
	s_add_i32 m0, s16, 0xc000
	s_nop 0
	buffer_load_dwordx4 v5, s[0:3], 0 offen lds
	v_or_b32_e32 v5, 0x600, v9
	s_add_i32 m0, s17, 0xc000
	s_nop 0
	buffer_load_dwordx4 v5, s[0:3], 0 offen lds
	v_or_b32_e32 v5, 0x600, v45
	s_add_i32 m0, s14, 0xe000
	s_nop 0
	buffer_load_dwordx4 v5, s[0:3], 0 offen lds
	v_or_b32_e32 v5, 0x600, v46
	s_add_i32 m0, s14, 0xe800
	s_nop 0
	buffer_load_dwordx4 v5, s[0:3], 0 offen lds
	v_or_b32_e32 v5, 0x600, v47
	s_add_i32 m0, s14, 0xf000
	s_nop 0
	buffer_load_dwordx4 v5, s[0:3], 0 offen lds
	v_or_b32_e32 v5, 0x600, v42
	s_add_i32 m0, s14, 0xf800
	s_nop 0
	buffer_load_dwordx4 v5, s[0:3], 0 offen lds
	v_or_b32_e32 v5, 0x4000, v7
	s_waitcnt vmcnt(24)
	s_barrier
	buffer_load_dwordx4 v[74:77], v5, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[78:81], v5, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[50:53], v5, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[54:57], v5, s[4:7], 0 offen offset:3072 nt
	v_or_b32_e32 v5, 0x5000, v7
	buffer_load_dwordx4 v[58:61], v5, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[62:65], v5, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[42:45], v5, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[46:49], v5, s[4:7], 0 offen offset:3072 nt
	v_bitop3_b32 v5, v3, v1, 3 bitop3:0x6c
	v_lshlrev_b32_e32 v110, 9, v1
	v_or_b32_e32 v111, 16, v1
	v_lshl_or_b32 v8, v5, 4, v110
	v_bitop3_b32 v5, v3, v111, 3 bitop3:0x6c
	v_or_b32_e32 v112, 0x2000, v110
	v_lshl_or_b32 v113, v5, 4, v112
	v_mov_b32_e32 v5, 0x14000
	v_bitop3_b32 v9, v3, v1, 4 bitop3:0x36
	v_lshl_or_b32 v5, v1, 6, v5
	v_lshl_or_b32 v9, v9, 4, v110
	ds_read_b128 v[122:125], v8
	ds_read_b128 v[126:129], v9
	v_bitop3_b32 v107, v3, v111, 4 bitop3:0x36
	v_or3_b32 v106, v5, v106, v2
	v_bitop3_b32 v108, v2, v1, 8 bitop3:0x36
	v_lshl_or_b32 v114, v107, 4, v112
	v_or_b32_e32 v107, 0x14800, v2
	v_lshl_or_b32 v115, v108, 4, v110
	ds_read_u8 v108, v106
	ds_read_u8 v116, v106 offset:1024
	ds_read_u8 v117, v107
	ds_read_b128 v[138:141], v115
	v_bitop3_b32 v106, v2, v111, 8 bitop3:0x36
	ds_read_b128 v[130:133], v113
	ds_read_b128 v[134:137], v114
	v_lshl_or_b32 v119, v106, 4, v112
	v_add_u32_e32 v106, 4, v4
	v_bitop3_b32 v109, v3, v1, 12 bitop3:0x36
	v_bitop3_b32 v107, v3, v111, 12 bitop3:0x36
	v_and_b32_e32 v106, 60, v106
	v_lshl_or_b32 v118, v109, 4, v110
	v_lshl_or_b32 v120, v107, 4, v112
	v_or3_b32 v121, v5, v106, v2
	s_waitcnt lgkmcnt(3)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[106:109], v[122:129], v[98:105], 0, v108, v117 op_sel_hi:[0,0,0]
	v_or_b32_e32 v122, 0x14804, v3
	ds_read_b128 v[150:153], v120
	ds_read_u8 v123, v121
	ds_read_u8 v121, v121 offset:1024
	ds_read_u8 v122, v122
	ds_read_b128 v[142:145], v118
	ds_read_b128 v[146:149], v119
	v_bitop3_b32 v125, v3, v1, 20 bitop3:0x36
	v_bitop3_b32 v124, v2, v1, 16 bitop3:0x36
	s_waitcnt lgkmcnt(6)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[98:101], v[130:137], v[98:105], 0, v116, v117 op_sel_hi:[0,0,0]
	v_bitop3_b32 v102, v2, v1, 16 bitop3:0x14
	v_lshl_or_b32 v117, v125, 4, v110
	v_lshl_or_b32 v125, v102, 4, v112
	v_lshl_or_b32 v116, v124, 4, v110
	ds_read_b128 v[126:129], v116
	ds_read_b128 v[130:133], v117
	v_bitop3_b32 v124, v3, v111, 20 bitop3:0x36
	s_waitcnt lgkmcnt(3)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[102:105], v[138:145], v[90:97], v[106:109], v123, v122 op_sel_hi:[0,0,0]
	s_nop 6
	v_add_u32_e32 v107, 8, v4
	v_and_b32_e32 v107, 60, v107
	v_or3_b32 v107, v5, v107, v2
	v_or_b32_e32 v108, 0x14808, v2
	s_waitcnt lgkmcnt(2)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[90:93], v[146:153], v[90:97], v[98:101], v121, v122 op_sel_hi:[0,0,0]
	ds_read_u8 v94, v107
	s_nop 5
	ds_read_u8 v98, v108
	v_bitop3_b32 v96, v3, v1, 28 bitop3:0x36
	v_lshl_or_b32 v101, v96, 4, v110
	v_lshl_or_b32 v106, v124, 4, v112
	ds_read_b128 v[134:137], v125
	ds_read_b128 v[138:141], v106
	v_bitop3_b32 v95, v2, v1, 24 bitop3:0x36
	ds_read_b128 v[146:149], v101
	v_lshl_or_b32 v99, v95, 4, v110
	ds_read_u8 v100, v107 offset:1024
	ds_read_b128 v[142:145], v99
	s_waitcnt lgkmcnt(5)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[94:97], v[126:133], v[82:89], v[102:105], v94, v98 op_sel_hi:[0,0,0]
	s_nop 6
	v_bitop3_b32 v102, v3, v111, 28 bitop3:0x36
	v_add_u32_e32 v103, 12, v4
	v_lshl_or_b32 v102, v102, 4, v112
	v_and_b32_e32 v103, 60, v103
	v_or3_b32 v103, v5, v103, v2
	v_or_b32_e32 v104, 0x1480c, v3
	s_waitcnt lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[82:85], v[134:141], v[82:89], v[90:93], v100, v98 op_sel_hi:[0,0,0]
	ds_read_b128 v[130:133], v102
	ds_read_u8 v86, v103
	s_nop 4
	ds_read_u8 v90, v104
	ds_read_u8 v91, v103 offset:1024
	v_bitop3_b32 v87, v2, v111, 24 bitop3:0x36
	v_lshl_or_b32 v92, v87, 4, v112
	v_or_b32_e32 v93, 0x6000, v7
	v_or_b32_e32 v7, 0x7000, v7
	ds_read_b128 v[126:129], v92
	s_waitcnt vmcnt(24) lgkmcnt(2)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[86:89], v[142:149], v[66:73], v[94:97], v86, v90 op_sel_hi:[0,0,0]
	s_waitcnt lgkmcnt(0)
	s_barrier
	buffer_load_dwordx4 v[134:137], v93, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[138:141], v93, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[142:145], v93, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[146:149], v93, s[4:7], 0 offen offset:3072 nt
	buffer_load_dwordx4 v[150:153], v7, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[154:157], v7, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[158:161], v7, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[162:165], v7, s[4:7], 0 offen offset:3072 nt
	v_mfma_scale_f32_16x16x128_f8f6f4 v[66:69], v[126:133], v[66:73], v[82:85], v91, v90 op_sel_hi:[0,0,0]
	v_add_u32_e32 v7, 16, v4
	v_or_b32_e32 v71, 0x14810, v2
	v_and_b32_e32 v7, 60, v7
	s_nop 3
	ds_read_u8 v82, v71
	ds_read_b128 v[174:177], v115 offset:16384
	ds_read_b128 v[178:181], v118 offset:16384
	ds_read_b128 v[182:185], v119 offset:16384
	ds_read_b128 v[186:189], v120 offset:16384
	v_add_u32_e32 v71, 20, v4
	v_or3_b32 v7, v5, v7, v2
	v_and_b32_e32 v71, 60, v71
	ds_read_b128 v[126:129], v8 offset:16384
	ds_read_b128 v[130:133], v9 offset:16384
	ds_read_b128 v[166:169], v113 offset:16384
	ds_read_b128 v[170:173], v114 offset:16384
	ds_read_u8 v70, v7
	ds_read_u8 v7, v7 offset:1024
	v_or3_b32 v71, v5, v71, v2
	ds_read_u8 v83, v71
	ds_read_u8 v84, v71 offset:1024
	v_or_b32_e32 v71, 0x14814, v3
	ds_read_u8 v85, v71
	ds_read_b128 v[190:193], v116 offset:16384
	ds_read_b128 v[194:197], v117 offset:16384
	ds_read_b128 v[198:201], v125 offset:16384
	ds_read_b128 v[202:205], v106 offset:16384
	v_add_u32_e32 v71, 24, v4
	v_and_b32_e32 v71, 60, v71
	v_or3_b32 v71, v5, v71, v2
	ds_read_u8 v90, v71
	ds_read_u8 v91, v71 offset:1024
	s_waitcnt lgkmcnt(10)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[70:73], v[126:133], v[34:41], v[86:89], v70, v82 op_sel_hi:[0,0,0]
	v_or_b32_e32 v6, v2, v6
	v_bitop3_b32 v6, v6, 32, v5 bitop3:0x36
	v_or_b32_e32 v1, s26, v1
	v_lshlrev_b32_e32 v1, 1, v1
	s_waitcnt lgkmcnt(9)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[34:37], v[166:173], v[34:41], v[66:69], v7, v82 op_sel_hi:[0,0,0]
	s_nop 0
	v_or_b32_e32 v86, 0x14818, v2
	ds_read_u8 v86, v86
	ds_read_b128 v[126:129], v99 offset:16384
	ds_read_b128 v[130:133], v101 offset:16384
	v_or_b32_e32 v7, 0x1481c, v3
	ds_read_u8 v7, v7
	s_waitcnt lgkmcnt(10)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[70:73], v[174:181], v[26:33], v[70:73], v83, v85 op_sel_hi:[0,0,0]
	v_add_u32_e32 v83, 28, v4
	v_and_b32_e32 v83, 60, v83
	v_or3_b32 v83, v5, v83, v2
	ds_read_u8 v87, v83
	ds_read_u8 v83, v83 offset:1024
	ds_read_b128 v[174:177], v92 offset:16384
	ds_read_b128 v[178:181], v102 offset:16384
	s_waitcnt vmcnt(24) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[26:29], v[182:189], v[26:33], v[34:37], v84, v85 op_sel_hi:[0,0,0]
	s_barrier
	ds_read_b128 v[166:169], v8 offset:32768
	ds_read_b128 v[170:173], v9 offset:32768
	ds_read_u8 v30, v6
	ds_read_u8 v6, v6 offset:1024
	v_or_b32_e32 v31, 0x14820, v2
	v_add_u32_e32 v32, 36, v4
	ds_read_b128 v[34:37], v113 offset:32768
	ds_read_b128 v[38:41], v114 offset:32768
	v_mfma_scale_f32_16x16x128_f8f6f4 v[26:29], v[198:205], v[18:25], v[26:29], v91, v86 op_sel_hi:[0,0,0]
	ds_read_u8 v31, v31
	ds_read_b128 v[182:185], v115 offset:32768
	ds_read_b128 v[186:189], v118 offset:32768
	ds_read_b128 v[198:201], v119 offset:32768
	ds_read_b128 v[202:205], v120 offset:32768
	v_mfma_scale_f32_16x16x128_f8f6f4 v[18:21], v[190:197], v[18:25], v[70:73], v90, v86 op_sel_hi:[0,0,0]
	v_and_b32_e32 v22, 60, v32
	v_or3_b32 v22, v5, v22, v2
	ds_read_u8 v23, v22
	ds_read_u8 v22, v22 offset:1024
	v_or_b32_e32 v24, 0x14824, v3
	ds_read_u8 v24, v24
	ds_read_b128 v[66:69], v116 offset:32768
	ds_read_b128 v[70:73], v117 offset:32768
	v_add_u32_e32 v25, 40, v4
	v_and_b32_e32 v25, 60, v25
	v_mfma_scale_f32_16x16x128_f8f6f4 v[18:21], v[126:133], v[10:17], v[18:21], v87, v7 op_sel_hi:[0,0,0]
	v_or3_b32 v25, v5, v25, v2
	ds_read_b128 v[84:87], v125 offset:32768
	ds_read_b128 v[88:91], v106 offset:32768
	ds_read_u8 v32, v25
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[174:181], v[10:17], v[26:29], v83, v7 op_sel_hi:[0,0,0]
	v_or_b32_e32 v7, 0x14828, v2
	s_nop 5
	ds_read_u8 v26, v7
	ds_read_b128 v[126:129], v99 offset:32768
	ds_read_b128 v[130:133], v101 offset:32768
	ds_read_b128 v[174:177], v92 offset:32768
	ds_read_b128 v[178:181], v102 offset:32768
	v_add_u32_e32 v7, 44, v4
	v_and_b32_e32 v7, 60, v7
	v_or3_b32 v7, v5, v7, v2
	s_waitcnt vmcnt(14) lgkmcnt(14)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[14:17], v[166:173], v[74:81], v[18:21], v30, v31 op_sel_hi:[0,0,0]
	s_nop 6
	ds_read_u8 v18, v7
	ds_read_u8 v19, v7 offset:1024
	v_or_b32_e32 v7, 0x1482c, v3
	ds_read_u8 v20, v7
	ds_read_u8 v25, v25 offset:1024
	s_waitcnt lgkmcnt(0)
	s_barrier
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[34:41], v[74:81], v[10:13], v6, v31 op_sel_hi:[0,0,0]
	ds_read_b128 v[34:37], v8 offset:49152
	ds_read_b128 v[38:41], v9 offset:49152
	ds_read_b128 v[74:77], v113 offset:49152
	ds_read_b128 v[78:81], v114 offset:49152
	s_waitcnt vmcnt(12)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[182:189], v[50:57], v[14:17], v23, v24 op_sel_hi:[0,0,0]
	v_add_u32_e32 v23, 56, v4
	v_and_b32_e32 v23, 60, v23
	v_or3_b32 v23, v5, v23, v2
	s_waitcnt vmcnt(10)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[66:73], v[58:65], v[6:9], v32, v26 op_sel_hi:[0,0,0]
	s_nop 1
	v_add_u32_e32 v14, 48, v4
	v_and_b32_e32 v14, 60, v14
	v_or3_b32 v14, v5, v14, v2
	ds_read_u8 v15, v14
	ds_read_u8 v14, v14 offset:1024
	v_add_u32_e32 v17, 52, v4
	v_add_u32_e32 v4, 60, v4
	v_or_b32_e32 v16, 0x14830, v2
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[198:205], v[50:57], v[10:13], v22, v24 op_sel_hi:[0,0,0]
	v_and_b32_e32 v4, 60, v4
	ds_read_u8 v16, v16
	ds_read_b128 v[66:69], v115 offset:49152
	ds_read_b128 v[70:73], v118 offset:49152
	ds_read_b128 v[108:111], v119 offset:49152
	ds_read_b128 v[112:115], v120 offset:49152
	v_and_b32_e32 v17, 60, v17
	v_or3_b32 v4, v5, v4, v2
	v_or3_b32 v17, v5, v17, v2
	ds_read_u8 v21, v17
	ds_read_u8 v17, v17 offset:1024
	v_or_b32_e32 v22, 0x14834, v3
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[84:91], v[58:65], v[10:13], v25, v26 op_sel_hi:[0,0,0]
	ds_read_u8 v22, v22
	ds_read_b128 v[50:53], v116 offset:49152
	ds_read_b128 v[54:57], v117 offset:49152
	v_or_b32_e32 v3, 0x1483c, v3
	ds_read_u8 v25, v3
	ds_read_u8 v24, v23
	ds_read_u8 v23, v23 offset:1024
	ds_read_b128 v[26:29], v125 offset:49152
	ds_read_b128 v[30:33], v106 offset:49152
	s_waitcnt vmcnt(8)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[126:133], v[42:49], v[6:9], v18, v20 op_sel_hi:[0,0,0]
	v_or_b32_e32 v18, 0x14838, v2
	v_mul_u32_u24_e32 v2, 0x140, v2
	ds_read_u8 v18, v18
	ds_read_b128 v[58:61], v99 offset:49152
	ds_read_b128 v[62:65], v101 offset:49152
	ds_read_b128 v[82:85], v92 offset:49152
	ds_read_b128 v[86:89], v102 offset:49152
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[174:181], v[42:49], v[10:13], v19, v20 op_sel_hi:[0,0,0]
	ds_read_u8 v19, v4
	ds_read_u8 v20, v4 offset:1024
	s_waitcnt lgkmcnt(0)
	s_barrier
	s_waitcnt vmcnt(6)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[4:7], v[34:41], v[134:141], v[6:9], v15, v16 op_sel_hi:[0,0,0]
	v_or_b32_e32 v15, v2, v1
	s_waitcnt vmcnt(4)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[2:5], v[66:73], v[142:149], v[4:7], v21, v22 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[8:11], v[74:81], v[134:141], v[10:13], v14, v16 op_sel_hi:[0,0,0]
	s_waitcnt vmcnt(2)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[2:5], v[50:57], v[150:157], v[2:5], v24, v18 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[108:115], v[142:149], v[8:11], v17, v22 op_sel_hi:[0,0,0]
	s_waitcnt vmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[2:5], v[58:65], v[158:165], v[2:5], v19, v25 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[26:33], v[150:157], v[6:9], v23, v18 op_sel_hi:[0,0,0]
	s_nop 10
	v_cvt_pk_bf16_f32 v5, v5, s0
	v_cvt_pk_bf16_f32 v4, v4, s0
	v_cvt_pk_bf16_f32 v3, v3, s0
	v_cvt_pk_bf16_f32 v2, v2, s0
	ds_write_b16 v15, v2
	ds_write_b16 v15, v3 offset:80
	ds_write_b16 v15, v4 offset:160
	ds_write_b16 v15, v5 offset:240
	v_mfma_scale_f32_16x16x128_f8f6f4 v[2:5], v[82:89], v[158:165], v[6:9], v20, v25 op_sel_hi:[0,0,0]
	s_nop 11
	v_cvt_pk_bf16_f32 v2, v2, s0
	v_cvt_pk_bf16_f32 v4, v4, s0
	v_cvt_pk_bf16_f32 v3, v3, s0
	ds_write_b16 v15, v2 offset:1280
	ds_write_b16 v15, v3 offset:1360
	ds_write_b16 v15, v4 offset:1440
	v_lshrrev_b32_e32 v2, 2, v0
	v_cvt_pk_bf16_f32 v5, v5, s0
	v_or_b32_e32 v3, 19, v2
	s_movk_i32 s0, 0x50
	v_mad_u32_u24 v1, v3, s0, v1
	s_ashr_i32 s0, s8, 31
	s_add_u32 s1, s8, s10
	s_addc_u32 s0, s0, s11
	s_mulk_i32 s0, 0x1400
	s_mul_hi_u32 s2, s1, 0x1400
	s_add_i32 s2, s2, s0
	s_mulk_i32 s1, 0x1400
	s_ashr_i32 s4, s25, 31
	v_lshlrev_b32_e32 v0, 3, v0
	ds_write_b16 v1, v5
	s_add_u32 s0, s1, s25
	v_mul_u32_u24_e32 v1, 40, v2
	v_and_b32_e32 v0, 24, v0
	s_addc_u32 s1, s2, s4
	v_add_lshl_u32 v1, v1, v0, 1
	s_waitcnt lgkmcnt(0)
	s_barrier
	s_lshl_b64 s[0:1], s[0:1], 1
	ds_read_b128 v[4:7], v1
	s_add_u32 s0, s0, s12
	s_addc_u32 s1, s1, s13
	s_sub_i32 s2, s24, s8
	v_mul_u32_u24_e32 v1, 0x1400, v2
	s_min_i32 s2, s2, 32
	v_or_b32_e32 v0, v1, v0
	s_mulk_i32 s2, 0x2800
	s_and_b32 s1, s1, 0xffff
	v_lshlrev_b32_e32 v0, 1, v0
	s_waitcnt lgkmcnt(0)
	buffer_store_dwordx4 v[4:7], v0, s[0:3], 0 offen
	s_endpgm
.Lfunc_end0:
	.size	bmm_a8w8_mxscale_t32x32x512_w1x2_nb5_sk1_b1_s32_32x32_bd2_nt, .Lfunc_end0-bmm_a8w8_mxscale_t32x32x512_w1x2_nb5_sk1_b1_s32_32x32_bd2_nt
	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
	.amdhsa_kernel bmm_a8w8_mxscale_t32x32x512_w1x2_nb5_sk1_b1_s32_32x32_bd2_nt
		.amdhsa_group_segment_fixed_size 84496
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 320
		.amdhsa_user_sgpr_count 8
		.amdhsa_user_sgpr_dispatch_ptr 1
		.amdhsa_user_sgpr_queue_ptr 1
		.amdhsa_user_sgpr_kernarg_segment_ptr 1
		.amdhsa_user_sgpr_dispatch_id 1
		.amdhsa_user_sgpr_kernarg_preload_length 0
		.amdhsa_user_sgpr_kernarg_preload_offset 0
		.amdhsa_user_sgpr_private_segment_size 0
		.amdhsa_uses_dynamic_stack 0
		.amdhsa_enable_private_segment 0
		.amdhsa_system_sgpr_workgroup_id_x 1
		.amdhsa_system_sgpr_workgroup_id_y 1
		.amdhsa_system_sgpr_workgroup_id_z 1
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 257
		.amdhsa_next_free_sgpr 96
		.amdhsa_accum_offset 208
		.amdhsa_reserve_vcc 0
		.amdhsa_float_round_mode_32 0
		.amdhsa_float_round_mode_16_64 0
		.amdhsa_float_denorm_mode_32 3
		.amdhsa_float_denorm_mode_16_64 3
		.amdhsa_dx10_clamp 1
		.amdhsa_ieee_mode 1
		.amdhsa_fp16_overflow 0
		.amdhsa_tg_split 0
		.amdhsa_exception_fp_ieee_invalid_op 0
		.amdhsa_exception_fp_denorm_src 0
		.amdhsa_exception_fp_ieee_div_zero 0
		.amdhsa_exception_fp_ieee_overflow 0
		.amdhsa_exception_fp_ieee_underflow 0
		.amdhsa_exception_fp_ieee_inexact 0
		.amdhsa_exception_int_div_zero 0
	.end_amdhsa_kernel
	.text

	.set .Lbmm_a8w8_mxscale_t32x32x512_w1x2_nb5_sk1_b1_s32_32x32_bd2_nt.num_vgpr, 206
	.set .Lbmm_a8w8_mxscale_t32x32x512_w1x2_nb5_sk1_b1_s32_32x32_bd2_nt.num_agpr, 0
	.set .Lbmm_a8w8_mxscale_t32x32x512_w1x2_nb5_sk1_b1_s32_32x32_bd2_nt.numbered_sgpr, 31
	.set .Lbmm_a8w8_mxscale_t32x32x512_w1x2_nb5_sk1_b1_s32_32x32_bd2_nt.num_named_barrier, 0
	.set .Lbmm_a8w8_mxscale_t32x32x512_w1x2_nb5_sk1_b1_s32_32x32_bd2_nt.private_seg_size, 0
	.set .Lbmm_a8w8_mxscale_t32x32x512_w1x2_nb5_sk1_b1_s32_32x32_bd2_nt.uses_vcc, 0
	.set .Lbmm_a8w8_mxscale_t32x32x512_w1x2_nb5_sk1_b1_s32_32x32_bd2_nt.uses_flat_scratch, 0
	.set .Lbmm_a8w8_mxscale_t32x32x512_w1x2_nb5_sk1_b1_s32_32x32_bd2_nt.has_dyn_sized_stack, 0
	.set .Lbmm_a8w8_mxscale_t32x32x512_w1x2_nb5_sk1_b1_s32_32x32_bd2_nt.has_recursion, 0
	.set .Lbmm_a8w8_mxscale_t32x32x512_w1x2_nb5_sk1_b1_s32_32x32_bd2_nt.has_indirect_call, 0
	.p2alignl 6, 3212836864
	.fill 256, 4, 3212836864
	.section	.AMDGPU.gpr_maximums,"",@progbits
	.set amdgpu.max_num_vgpr, 0
	.set amdgpu.max_num_agpr, 0
	.set amdgpu.max_num_sgpr, 0
	.set amdgpu.max_num_named_barrier, 0
	.text
	.section	".note.GNU-stack","",@progbits
	.amdgpu_metadata
---
amdhsa.kernels:
  - .agpr_count:     0
    .args:
      - .offset:         0
        .size:           8
        .value_kind:     by_value
      - .offset:         8
        .size:           8
        .value_kind:     by_value
      - .offset:         16
        .size:           8
        .value_kind:     by_value
      - .offset:         24
        .size:           8
        .value_kind:     by_value
      - .offset:         32
        .size:           8
        .value_kind:     by_value
      - .offset:         40
        .size:           8
        .value_kind:     by_value
      - .offset:         48
        .size:           8
        .value_kind:     by_value
      - .offset:         56
        .size:           4
        .value_kind:     by_value
      - .offset:         64
        .size:           4
        .value_kind:     hidden_block_count_x
      - .offset:         68
        .size:           4
        .value_kind:     hidden_block_count_y
      - .offset:         72
        .size:           4
        .value_kind:     hidden_block_count_z
      - .offset:         76
        .size:           2
        .value_kind:     hidden_group_size_x
      - .offset:         78
        .size:           2
        .value_kind:     hidden_group_size_y
      - .offset:         80
        .size:           2
        .value_kind:     hidden_group_size_z
      - .offset:         82
        .size:           2
        .value_kind:     hidden_remainder_x
      - .offset:         84
        .size:           2
        .value_kind:     hidden_remainder_y
      - .offset:         86
        .size:           2
        .value_kind:     hidden_remainder_z
      - .offset:         104
        .size:           8
        .value_kind:     hidden_global_offset_x
      - .offset:         112
        .size:           8
        .value_kind:     hidden_global_offset_y
      - .offset:         120
        .size:           8
        .value_kind:     hidden_global_offset_z
      - .offset:         128
        .size:           2
        .value_kind:     hidden_grid_dims
      - .offset:         144
        .size:           8
        .value_kind:     hidden_hostcall_buffer
      - .offset:         152
        .size:           8
        .value_kind:     hidden_multigrid_sync_arg
      - .offset:         160
        .size:           8
        .value_kind:     hidden_heap_v1
      - .offset:         168
        .size:           8
        .value_kind:     hidden_default_queue
      - .offset:         176
        .size:           8
        .value_kind:     hidden_completion_action
      - .offset:         264
        .size:           8
        .value_kind:     hidden_queue_ptr
    .group_segment_fixed_size: 84496
    .kernarg_segment_align: 8
    .kernarg_segment_size: 320
    .max_flat_workgroup_size: 128
    .name:           bmm_a8w8_mxscale_t32x32x512_w1x2_nb5_sk1_b1_s32_32x32_bd2_nt
    .private_segment_fixed_size: 0
    .reqd_workgroup_size:
      - 128
      - 1
      - 1
    .sgpr_count:     37
    .sgpr_spill_count: 0
    .symbol:         bmm_a8w8_mxscale_t32x32x512_w1x2_nb5_sk1_b1_s32_32x32_bd2_nt.kd
    .uniform_work_group_size: 1
    .uses_dynamic_stack: false
    .vgpr_count:     206
    .vgpr_spill_count: 0
    .wavefront_size: 64
amdhsa.target:   amdgcn-amd-amdhsa-unknown-gfx950
amdhsa.version:
  - 1
  - 2
...

	.end_amdgpu_metadata
