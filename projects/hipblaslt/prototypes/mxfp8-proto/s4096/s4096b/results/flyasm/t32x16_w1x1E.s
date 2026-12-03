	.amdgcn_target "amdgcn-amd-amdhsa-unknown-gfx950"
	.amdhsa_code_object_version 6
	.text
	.globl	bmm_a8w8_mxscale_t32x16x256_w1x1_nb6_sk1_b1_s32_32x32_bd3_nt_sps
	.p2align	8
	.type	bmm_a8w8_mxscale_t32x16x256_w1x1_nb6_sk1_b1_s32_32x32_bd3_nt_sps,@function
bmm_a8w8_mxscale_t32x16x256_w1x1_nb6_sk1_b1_s32_32x32_bd3_nt_sps:
	s_endpgm
	s_load_dwordx8 s[12:19], s[4:5], 0x0
	s_load_dwordx2 s[2:3], s[4:5], 0x20
	s_load_dword s11, s[4:5], 0x38
	s_ashr_i32 s25, s10, 31
	s_lshl_b32 s24, s8, 5
	s_lshl_b32 s8, s9, 4
	s_mul_i32 s0, s10, 0x500
	s_mul_hi_i32 s1, s10, 0x500
	s_waitcnt lgkmcnt(0)
	s_add_u32 s0, s14, s0
	s_addc_u32 s1, s15, s1
	s_mul_i32 s4, s10, 0x500000
	s_mul_hi_i32 s5, s10, 0x500000
	s_add_u32 s4, s16, s4
	s_addc_u32 s5, s17, s5
	s_mul_i32 s14, s10, 40
	s_mul_hi_i32 s7, s10, 40
	s_add_u32 s16, s18, s14
	s_addc_u32 s7, s19, s7
	s_mul_i32 s15, s10, 0x1400
	s_mul_hi_i32 s14, s10, 0x1400
	s_add_u32 s20, s2, s15
	s_addc_u32 s2, s3, s14
	s_and_b32 s1, s1, 0xffff
	s_and_b32 s17, s7, 0xffff
	s_and_b32 s21, s2, 0xffff
	s_and_b32 s5, s5, 0xffff
	v_and_b32_e32 v1, 15, v0
	v_lshrrev_b32_e32 v2, 4, v0
	s_cmp_lt_i32 s8, 0
	s_mul_i32 s26, s9, 0x5000
	s_cselect_b64 s[14:15], -1, 0
	s_lshr_b32 s2, s26, 2
	v_lshlrev_b32_e32 v5, 6, v2
	v_lshlrev_b32_e32 v14, 2, v1
	s_mov_b32 s3, 0x27000
	v_or3_b32 v3, v5, s2, v14
	s_mov_b32 s6, 0x500000
	s_mov_b32 s7, s3
	v_lshlrev_b32_e32 v3, 2, v3
	buffer_load_dwordx4 v[24:27], v3, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[28:31], v3, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[32:35], v3, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[36:39], v3, s[4:7], 0 offen offset:3072 nt
	s_movk_i32 s27, 0x500
	s_movk_i32 s22, 0x1400
	s_mul_i32 s18, s11, 40
	s_mul_i32 s2, s11, 0x500
	s_mov_b32 s19, s3
	s_mov_b32 s23, s3
	s_add_i32 s28, s26, 0x1000
	s_lshr_b32 s28, s28, 2
	v_or3_b32 v3, v5, s28, v14
	v_lshlrev_b32_e32 v3, 2, v3
	buffer_load_dwordx4 v[40:43], v3, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[44:47], v3, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[48:51], v3, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[52:55], v3, s[4:7], 0 offen offset:3072 nt
	s_add_i32 s28, s26, 0x2000
	s_lshr_b32 s28, s28, 2
	v_or3_b32 v3, v5, s28, v14
	v_lshlrev_b32_e32 v3, 2, v3
	buffer_load_dwordx4 v[56:59], v3, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[60:63], v3, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[64:67], v3, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[68:71], v3, s[4:7], 0 offen offset:3072 nt
	v_lshlrev_b32_e32 v3, 4, v0
	v_or_b32_e32 v6, s24, v2
	v_and_b32_e32 v3, 0xf0, v3
	v_and_b32_e32 v4, 48, v0
	v_mul_lo_u32 v6, v6, s27
	v_bitop3_b32 v6, v6, v3, v4 bitop3:0xf6
	v_bitop3_b32 v4, v2, v1, 4 bitop3:0x36
	v_lshlrev_b32_e32 v7, 4, v4
	v_or3_b32 v4, v2, 4, s24
	v_mul_lo_u32 v4, v4, s27
	v_or_b32_e32 v8, v4, v7
	v_bitop3_b32 v4, v2, v1, 8 bitop3:0x36
	v_lshlrev_b32_e32 v10, 4, v4
	v_or3_b32 v4, v2, 8, s24
	v_mul_lo_u32 v4, v4, s27
	s_mov_b32 m0, 0
	v_or_b32_e32 v9, v4, v10
	v_bitop3_b32 v4, v2, v1, 12 bitop3:0x36
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	s_movk_i32 m0, 0x400
	v_lshlrev_b32_e32 v11, 4, v4
	v_or3_b32 v4, v2, 12, s24
	buffer_load_dwordx4 v8, s[0:3], 0 offen lds
	s_movk_i32 m0, 0x800
	v_mul_lo_u32 v4, v4, s27
	buffer_load_dwordx4 v9, s[0:3], 0 offen lds
	v_or_b32_e32 v12, v4, v11
	s_movk_i32 m0, 0xc00
	v_add_u32_e32 v4, 0x5000, v6
	buffer_load_dwordx4 v12, s[0:3], 0 offen lds
	s_movk_i32 m0, 0x1000
	s_bfe_i32 s9, s9, 0x1001b
	buffer_load_dwordx4 v4, s[0:3], 0 offen lds
	v_or_b32_e32 v4, 20, v2
	v_lshlrev_b32_e32 v13, 4, v4
	v_or_b32_e32 v4, s24, v4
	v_and_b32_e32 v13, 0x70, v13
	v_mul_lo_u32 v4, v4, s27
	v_bitop3_b32 v13, v13, v4, v3 bitop3:0xde
	v_or_b32_e32 v4, 24, v2
	v_lshlrev_b32_e32 v15, 4, v4
	v_or_b32_e32 v4, s24, v4
	v_and_b32_e32 v15, 0xb0, v15
	v_mul_lo_u32 v4, v4, s27
	s_lshr_b32 s9, s9, 27
	v_bitop3_b32 v15, v15, v4, v3 bitop3:0xde
	v_or3_b32 v4, v2, 28, s24
	s_add_i32 s9, s8, s9
	v_bitop3_b32 v3, v2, v0, 28 bitop3:0x36
	v_mul_lo_u32 v4, v4, s27
	s_ashr_i32 s27, s9, 5
	s_andn2_b32 s9, s9, 31
	s_movk_i32 s28, 0xf0
	v_lshlrev_b32_e32 v3, 4, v3
	s_cmp_lg_u32 s8, s9
	s_movk_i32 m0, 0x1400
	v_and_or_b32 v16, v3, s28, v4
	s_cselect_b64 s[28:29], -1, 0
	v_lshrrev_b32_e32 v3, 1, v0
	buffer_load_dwordx4 v13, s[0:3], 0 offen lds
	s_movk_i32 m0, 0x1800
	s_and_b64 s[14:15], s[14:15], s[28:29]
	v_sub_u32_e32 v17, v0, v3
	v_or_b32_e32 v18, s24, v3
	buffer_load_dwordx4 v15, s[0:3], 0 offen lds
	s_movk_i32 m0, 0x1c00
	s_subb_u32 s9, s27, 0
	v_and_b32_e32 v4, 1, v0
	v_mul_lo_u32 v18, v18, 40
	v_lshlrev_b32_e32 v17, 2, v17
	buffer_load_dwordx4 v16, s[0:3], 0 offen lds
	v_and_or_b32 v17, v17, 4, v18
	s_movk_i32 m0, 0x2000
	s_mul_i32 s9, s9, 40
	v_lshlrev_b32_e32 v18, 2, v4
	buffer_load_dword v17, s[16:19], 0 offen lds
	v_or_b32_e32 v19, s9, v18
	s_movk_i32 m0, 0x2100
	s_add_i32 s14, s9, 8
	buffer_load_dword v19, s[20:23], 0 offen lds
	v_add_u32_e32 v19, 0x100, v6
	s_movk_i32 m0, 0x2400
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 0x100, v8
	s_movk_i32 m0, 0x2800
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 0x100, v9
	s_movk_i32 m0, 0x2c00
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 0x100, v12
	s_movk_i32 m0, 0x3000
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 0x5100, v6
	s_movk_i32 m0, 0x3400
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 0x100, v13
	s_movk_i32 m0, 0x3800
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 0x100, v15
	s_movk_i32 m0, 0x3c00
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 0x100, v16
	s_movk_i32 m0, 0x4000
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 8, v17
	s_movk_i32 m0, 0x4400
	s_nop 0
	buffer_load_dword v19, s[16:19], 0 offen lds
	v_or_b32_e32 v19, s14, v18
	s_movk_i32 m0, 0x4500
	s_add_i32 s14, s9, 16
	buffer_load_dword v19, s[20:23], 0 offen lds
	v_add_u32_e32 v19, 0x200, v6
	s_movk_i32 m0, 0x4800
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 0x200, v8
	s_movk_i32 m0, 0x4c00
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 0x200, v9
	s_movk_i32 m0, 0x5000
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 0x200, v12
	s_movk_i32 m0, 0x5400
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 0x5200, v6
	s_movk_i32 m0, 0x5800
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 0x200, v13
	s_movk_i32 m0, 0x5c00
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 0x200, v15
	s_movk_i32 m0, 0x6000
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 0x200, v16
	s_movk_i32 m0, 0x6400
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 16, v17
	s_movk_i32 m0, 0x6800
	s_nop 0
	buffer_load_dword v19, s[16:19], 0 offen lds
	v_or_b32_e32 v19, s14, v18
	s_movk_i32 m0, 0x6900
	s_add_i32 s14, s9, 24
	buffer_load_dword v19, s[20:23], 0 offen lds
	v_add_u32_e32 v19, 0x300, v6
	s_movk_i32 m0, 0x6c00
	s_add_i32 s9, s9, 32
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 0x300, v8
	s_movk_i32 m0, 0x7000
	v_add_u32_e32 v8, 0x400, v8
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 0x300, v9
	s_movk_i32 m0, 0x7400
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 0x300, v12
	s_movk_i32 m0, 0x7800
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 0x5300, v6
	s_movk_i32 m0, 0x7c00
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 0x300, v13
	s_mov_b32 m0, 0x8000
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 0x300, v15
	s_mov_b32 m0, 0x8400
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 0x300, v16
	s_mov_b32 m0, 0x8800
	s_nop 0
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	v_add_u32_e32 v19, 24, v17
	s_mov_b32 m0, 0x8c00
	s_nop 0
	buffer_load_dword v19, s[16:19], 0 offen lds
	v_or_b32_e32 v19, s14, v18
	s_mov_b32 m0, 0x8d00
	s_nop 0
	buffer_load_dword v19, s[20:23], 0 offen lds
	v_add_u32_e32 v19, 0x400, v6
	s_mov_b32 m0, 0x9000
	v_add_u32_e32 v6, 0x5400, v6
	buffer_load_dwordx4 v19, s[0:3], 0 offen lds
	s_mov_b32 m0, 0x9400
	s_nop 0
	buffer_load_dwordx4 v8, s[0:3], 0 offen lds
	v_add_u32_e32 v8, 0x400, v9
	s_mov_b32 m0, 0x9800
	s_nop 0
	buffer_load_dwordx4 v8, s[0:3], 0 offen lds
	v_add_u32_e32 v8, 0x400, v12
	s_mov_b32 m0, 0x9c00
	s_nop 0
	buffer_load_dwordx4 v8, s[0:3], 0 offen lds
	s_mov_b32 m0, 0xa000
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x400, v13
	s_mov_b32 m0, 0xa400
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x400, v15
	s_mov_b32 m0, 0xa800
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x400, v16
	s_mov_b32 m0, 0xac00
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 32, v17
	s_mov_b32 m0, 0xb000
	s_add_i32 s0, s26, 0x3000
	buffer_load_dword v6, s[16:19], 0 offen lds
	v_or_b32_e32 v6, s9, v18
	s_mov_b32 m0, 0xb100
	s_lshr_b32 s0, s0, 2
	buffer_load_dword v6, s[20:23], 0 offen lds
	v_or3_b32 v6, v5, s0, v14
	v_lshlrev_b32_e32 v6, 2, v6
	s_waitcnt vmcnt(40)
	buffer_load_dwordx4 v[72:75], v6, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[76:79], v6, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[80:83], v6, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[84:87], v6, s[4:7], 0 offen offset:3072 nt
	v_bitop3_b32 v6, v2, v0, 15 bitop3:0x78
	v_lshlrev_b32_e32 v12, 8, v1
	v_lshl_or_b32 v15, v6, 4, v12
	v_or_b32_e32 v16, v12, v7
	ds_read_b128 v[88:91], v15
	ds_read_b128 v[92:95], v16
	v_lshlrev_b32_e32 v0, 2, v0
	v_lshlrev_b32_e32 v17, 3, v1
	v_and_b32_e32 v6, 4, v0
	v_or3_b32 v18, v17, v6, v2
	ds_read_u8 v6, v18 offset:8192
	ds_read_u8 v13, v2 offset:8448
	ds_read_b128 v[96:99], v15 offset:4096
	ds_read_u8 v19, v18 offset:8320
	ds_read_u8 v20, v2 offset:8452
	ds_read_b128 v[100:103], v16 offset:4096
	v_or_b32_e32 v21, v12, v10
	v_or_b32_e32 v22, v12, v11
	s_waitcnt lgkmcnt(4)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[88:95], v[24:31], 0, v6, v13 op_sel_hi:[0,0,0]
	ds_read_b128 v[88:91], v21
	ds_read_b128 v[92:95], v22
	v_bitop3_b32 v0, v0, 4, v0 bitop3:0xc
	s_addk_i32 s26, 0x4000
	v_or3_b32 v0, v17, v0, v2
	s_lshr_b32 s0, s26, 2
	v_or3_b32 v5, v5, s0, v14
	s_waitcnt lgkmcnt(2)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[96:103], v[24:31], 0, v19, v13 op_sel_hi:[0,0,0]
	ds_read_u8 v17, v0 offset:8192
	ds_read_b128 v[24:27], v21 offset:4096
	ds_read_b128 v[28:31], v22 offset:4096
	ds_read_u8 v19, v0 offset:8320
	v_lshlrev_b32_e32 v5, 2, v5
	s_waitcnt vmcnt(34) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[88:95], v[32:39], v[6:9], v17, v20 op_sel_hi:[0,0,0]
	buffer_load_dwordx4 v[88:91], v5, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[92:95], v5, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[96:99], v5, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[100:103], v5, s[4:7], 0 offen offset:3072 nt
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[24:31], v[32:39], v[10:13], v19, v20 op_sel_hi:[0,0,0]
	ds_read_b128 v[24:27], v15 offset:9216
	ds_read_u8 v5, v2 offset:17664
	ds_read_u8 v14, v2 offset:17668
	ds_read_b128 v[28:31], v16 offset:9216
	ds_read_b128 v[32:35], v15 offset:13312
	ds_read_b128 v[36:39], v16 offset:13312
	ds_read_u8 v17, v18 offset:17408
	ds_read_u8 v19, v18 offset:17536
	s_ashr_i32 s1, s24, 31
	s_waitcnt lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[24:31], v[40:47], v[6:9], v17, v5 op_sel_hi:[0,0,0]
	s_waitcnt lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[32:39], v[40:47], v[10:13], v19, v5 op_sel_hi:[0,0,0]
	ds_read_b128 v[24:27], v21 offset:9216
	ds_read_b128 v[32:35], v21 offset:13312
	ds_read_b128 v[28:31], v22 offset:9216
	ds_read_b128 v[36:39], v22 offset:13312
	ds_read_u8 v5, v0 offset:17408
	ds_read_u8 v17, v0 offset:17536
	s_waitcnt vmcnt(28) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[24:31], v[48:55], v[6:9], v5, v14 op_sel_hi:[0,0,0]
	ds_read_b128 v[24:27], v15 offset:18432
	ds_read_u8 v5, v2 offset:26880
	ds_read_u8 v19, v2 offset:26884
	ds_read_b128 v[28:31], v16 offset:18432
	ds_read_b128 v[40:43], v15 offset:22528
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[32:39], v[48:55], v[10:13], v17, v14 op_sel_hi:[0,0,0]
	ds_read_b128 v[44:47], v16 offset:22528
	ds_read_u8 v14, v18 offset:26624
	ds_read_u8 v17, v18 offset:26752
	ds_read_b128 v[32:35], v21 offset:18432
	ds_read_b128 v[48:51], v21 offset:22528
	ds_read_b128 v[36:39], v22 offset:18432
	ds_read_b128 v[52:55], v22 offset:22528
	s_waitcnt lgkmcnt(5)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[24:31], v[56:63], v[6:9], v14, v5 op_sel_hi:[0,0,0]
	ds_read_u8 v14, v0 offset:26624
	ds_read_u8 v20, v0 offset:26752
	s_waitcnt vmcnt(18) lgkmcnt(0)
	ds_read_b128 v[104:107], v15 offset:27648
	ds_read_u8 v23, v2 offset:36096
	ds_read_u8 v24, v2 offset:36100
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[32:39], v[64:71], v[6:9], v14, v19 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[40:47], v[56:63], v[10:13], v17, v5 op_sel_hi:[0,0,0]
	ds_read_b128 v[108:111], v16 offset:27648
	ds_read_b128 v[40:43], v15 offset:31744
	ds_read_b128 v[44:47], v16 offset:31744
	ds_read_u8 v5, v18 offset:35840
	ds_read_u8 v17, v18 offset:35968
	ds_read_b128 v[56:59], v21 offset:27648
	s_waitcnt vmcnt(6) lgkmcnt(2)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[104:111], v[72:79], v[6:9], v5, v23 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[48:55], v[64:71], v[10:13], v20, v19 op_sel_hi:[0,0,0]
	ds_read_b128 v[60:63], v22 offset:27648
	ds_read_b128 v[52:55], v22 offset:31744
	ds_read_b128 v[48:51], v21 offset:31744
	ds_read_u8 v20, v0 offset:35840
	ds_read_u8 v25, v0 offset:35968
	s_waitcnt lgkmcnt(0)
	ds_read_b128 v[26:29], v15 offset:36864
	ds_read_u8 v14, v2 offset:45312
	ds_read_u8 v19, v2 offset:45316
	ds_read_b128 v[30:33], v16 offset:36864
	ds_read_b128 v[64:67], v15 offset:40960
	ds_read_b128 v[68:71], v16 offset:40960
	ds_read_u8 v15, v18 offset:45056
	ds_read_u8 v16, v18 offset:45184
	ds_read_b128 v[104:107], v21 offset:36864
	ds_read_b128 v[112:115], v21 offset:40960
	ds_read_b128 v[108:111], v22 offset:36864
	ds_read_b128 v[116:119], v22 offset:40960
	ds_read_u8 v5, v0 offset:45056
	ds_read_u8 v0, v0 offset:45184
	s_waitcnt vmcnt(4)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[56:63], v[80:87], v[6:9], v20, v24 op_sel_hi:[0,0,0]
	v_mul_u32_u24_e32 v2, 0xc0, v2
	v_lshl_or_b32 v1, v1, 1, v2
	s_waitcnt lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[40:47], v[72:79], v[10:13], v17, v23 op_sel_hi:[0,0,0]
	s_waitcnt vmcnt(2)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[26:33], v[88:95], v[6:9], v15, v14 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[48:55], v[80:87], v[10:13], v25, v24 op_sel_hi:[0,0,0]
	s_waitcnt vmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[104:111], v[96:103], v[6:9], v5, v19 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[64:71], v[88:95], v[10:13], v16, v14 op_sel_hi:[0,0,0]
	s_nop 10
	v_cvt_pk_bf16_f32 v7, v7, s0
	v_cvt_pk_bf16_f32 v6, v6, s0
	v_cvt_pk_bf16_f32 v2, v9, s0
	v_cvt_pk_bf16_f32 v5, v8, s0
	ds_write_b16 v1, v6
	ds_write_b16 v1, v7 offset:48
	ds_write_b16 v1, v5 offset:96
	ds_write_b16 v1, v2 offset:144
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[112:119], v[96:103], v[10:13], v0, v19 op_sel_hi:[0,0,0]
	s_nop 11
	v_cvt_pk_bf16_f32 v0, v9, s0
	v_cvt_pk_bf16_f32 v2, v8, s0
	v_cvt_pk_bf16_f32 v5, v7, s0
	v_cvt_pk_bf16_f32 v6, v6, s0
	s_add_u32 s0, s24, s10
	s_addc_u32 s1, s1, s25
	s_ashr_i32 s9, s8, 31
	ds_write_b16 v1, v6 offset:768
	ds_write_b16 v1, v5 offset:816
	ds_write_b16 v1, v2 offset:864
	ds_write_b16 v1, v0 offset:912
	s_lshl_b64 s[0:1], s[0:1], 13
	s_lshl_b64 s[4:5], s[8:9], 1
	v_mul_u32_u24_e32 v0, 24, v3
	v_lshlrev_b32_e32 v1, 3, v4
	s_add_u32 s2, s4, s12
	v_add_lshl_u32 v0, v0, v1, 1
	s_waitcnt lgkmcnt(0)
	s_addc_u32 s4, s5, s13
	ds_read_b128 v[6:9], v0
	s_add_u32 s0, s2, s0
	s_addc_u32 s1, s4, s1
	s_sub_i32 s2, s11, s24
	s_min_i32 s2, s2, 32
	v_lshlrev_b32_e32 v0, 4, v4
	s_and_b32 s1, s1, 0xffff
	s_lshl_b32 s2, s2, 13
	v_lshl_or_b32 v0, v3, 13, v0
	s_waitcnt lgkmcnt(0)
	buffer_store_dwordx4 v[6:9], v0, s[0:3], 0 offen
	s_endpgm
.Lfunc_end0:
	.size	bmm_a8w8_mxscale_t32x16x256_w1x1_nb6_sk1_b1_s32_32x32_bd3_nt_sps, .Lfunc_end0-bmm_a8w8_mxscale_t32x16x256_w1x1_nb6_sk1_b1_s32_32x32_bd3_nt_sps
	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
	.amdhsa_kernel bmm_a8w8_mxscale_t32x16x256_w1x1_nb6_sk1_b1_s32_32x32_bd3_nt_sps
		.amdhsa_group_segment_fixed_size 55312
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
		.amdhsa_accum_offset 120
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

	.set .Lbmm_a8w8_mxscale_t32x16x256_w1x1_nb6_sk1_b1_s32_32x32_bd3_nt_sps.num_vgpr, 120
	.set .Lbmm_a8w8_mxscale_t32x16x256_w1x1_nb6_sk1_b1_s32_32x32_bd3_nt_sps.num_agpr, 0
	.set .Lbmm_a8w8_mxscale_t32x16x256_w1x1_nb6_sk1_b1_s32_32x32_bd3_nt_sps.numbered_sgpr, 30
	.set .Lbmm_a8w8_mxscale_t32x16x256_w1x1_nb6_sk1_b1_s32_32x32_bd3_nt_sps.num_named_barrier, 0
	.set .Lbmm_a8w8_mxscale_t32x16x256_w1x1_nb6_sk1_b1_s32_32x32_bd3_nt_sps.private_seg_size, 0
	.set .Lbmm_a8w8_mxscale_t32x16x256_w1x1_nb6_sk1_b1_s32_32x32_bd3_nt_sps.uses_vcc, 0
	.set .Lbmm_a8w8_mxscale_t32x16x256_w1x1_nb6_sk1_b1_s32_32x32_bd3_nt_sps.uses_flat_scratch, 0
	.set .Lbmm_a8w8_mxscale_t32x16x256_w1x1_nb6_sk1_b1_s32_32x32_bd3_nt_sps.has_dyn_sized_stack, 0
	.set .Lbmm_a8w8_mxscale_t32x16x256_w1x1_nb6_sk1_b1_s32_32x32_bd3_nt_sps.has_recursion, 0
	.set .Lbmm_a8w8_mxscale_t32x16x256_w1x1_nb6_sk1_b1_s32_32x32_bd3_nt_sps.has_indirect_call, 0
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
    .group_segment_fixed_size: 55312
    .kernarg_segment_align: 8
    .kernarg_segment_size: 320
    .max_flat_workgroup_size: 64
    .name:           bmm_a8w8_mxscale_t32x16x256_w1x1_nb6_sk1_b1_s32_32x32_bd3_nt_sps
    .private_segment_fixed_size: 0
    .reqd_workgroup_size:
      - 64
      - 1
      - 1
    .sgpr_count:     36
    .sgpr_spill_count: 0
    .symbol:         bmm_a8w8_mxscale_t32x16x256_w1x1_nb6_sk1_b1_s32_32x32_bd3_nt_sps.kd
    .uniform_work_group_size: 1
    .uses_dynamic_stack: false
    .vgpr_count:     120
    .vgpr_spill_count: 0
    .wavefront_size: 64
amdhsa.target:   amdgcn-amd-amdhsa-unknown-gfx950
amdhsa.version:
  - 1
  - 2
...

	.end_amdgpu_metadata
