	.amdgcn_target "amdgcn-amd-amdhsa-unknown-gfx950"
	.amdhsa_code_object_version 6
	.text
	.globl	bmm_a8w8_mxscale_t64x32x128_w2x2_nb6_sk1_b1_s32_32x32
	.p2align	8
	.type	bmm_a8w8_mxscale_t64x32x128_w2x2_nb6_sk1_b1_s32_32x32,@function
bmm_a8w8_mxscale_t64x32x128_w2x2_nb6_sk1_b1_s32_32x32:
	s_load_dwordx8 s[12:19], s[4:5], 0x0
	s_load_dwordx2 s[2:3], s[4:5], 0x20
	s_load_dword s27, s[4:5], 0x38
	v_readfirstlane_b32 s29, v0
	s_lshr_b32 s0, s29, 2
	s_ashr_i32 s25, s10, 31
	s_lshr_b32 s30, s29, 6
	s_and_b32 s11, s0, 32
	s_and_b32 s26, s0, 16
	s_lshl_b32 s28, s8, 6
	s_lshl_b32 s24, s9, 5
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
	s_add_u32 s20, s18, s14
	s_addc_u32 s7, s19, s7
	s_mul_i32 s15, s10, 0x1400
	s_mul_hi_i32 s14, s10, 0x1400
	s_add_u32 s16, s2, s15
	v_lshrrev_b32_e32 v3, 3, v0
	s_addc_u32 s14, s3, s14
	v_mul_u32_u24_e32 v6, 0x500, v3
	v_xor_b32_e32 v3, v3, v0
	s_and_b32 s17, s14, 0xffff
	v_lshlrev_b32_e32 v3, 4, v3
	s_movk_i32 s14, 0x70
	v_and_or_b32 v8, v3, s14, v6
	v_mul_lo_u16_e32 v3, 0xcd, v0
	v_lshrrev_b16_e32 v10, 11, v3
	v_mul_lo_u16_e32 v3, 10, v10
	v_sub_u16_e32 v3, v0, v3
	v_add_u16_e32 v11, 10, v3
	v_mul_lo_u16_e32 v6, 26, v10
	v_mov_b32_e32 v3, 10
	v_mul_lo_u16_sdwa v6, v6, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
	v_sub_u16_e32 v6, v6, v10
	v_add_u16_e32 v6, v11, v6
	v_mov_b32_e32 v20, 2
	v_lshlrev_b32_sdwa v12, v20, v6 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
	v_subrev_u32_e32 v13, 40, v12
	v_cmp_lt_u16_sdwa vcc, v6, v3 src0_sel:BYTE_0 src1_sel:DWORD
	s_mov_b32 s3, 0x27000
	v_or_b32_e32 v7, s28, v10
	v_cndmask_b32_e32 v6, v13, v12, vcc
	s_lshl_b32 s33, s30, 8
	s_mul_i32 s22, s27, 40
	s_and_b32 s21, s7, 0xffff
	s_mov_b32 s23, s3
	v_mad_u64_u32 v[6:7], s[14:15], v7, 40, v[6:7]
	s_add_i32 m0, s33, 0x12000
	s_movk_i32 s14, 0x199a
	buffer_load_dword v6, s[20:23], 0 offen lds
	v_or_b32_e32 v6, 0x100, v0
	v_mul_u32_u24_sdwa v7, v6, s14 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
	v_mul_lo_u16_sdwa v12, v7, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
	v_sub_u16_e32 v6, v6, v12
	v_mov_b32_e32 v12, 26
	v_mul_lo_u16_sdwa v12, v7, v12 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
	v_mul_lo_u16_sdwa v12, v12, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
	v_add_u16_e32 v6, 10, v6
	v_sub_u16_sdwa v12, v7, v12 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
	v_sub_u32_sdwa v6, v6, v12 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
	v_lshlrev_b32_e32 v12, 2, v6
	s_and_b32 s29, s29, 0xc0
	v_subrev_u32_e32 v13, 40, v12
	v_cmp_gt_u32_e32 vcc, 10, v6
	v_or_b32_sdwa v7, s28, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
	s_or_b32 s34, s29, 0x100
	v_cndmask_b32_e32 v6, v13, v12, vcc
	v_mad_u64_u32 v[6:7], s[14:15], v7, 40, v[6:7]
	s_lshl2_add_u32 m0, s34, 0x12000
	s_movk_i32 s14, 0x280
	buffer_load_dword v6, s[20:23], 0 offen lds
	v_or_b32_e32 v6, 0x200, v0
	v_mul_u32_u24_e32 v7, 0x199a, v6
	v_lshrrev_b32_e32 v7, 16, v7
	v_cmp_gt_u32_e32 vcc, s14, v6
	s_lshl2_add_u32 m0, s29, 0x12800
	s_bfe_i32 s31, s9, 0x1b0000
	v_cndmask_b32_e32 v12, 63, v7, vcc
	v_mul_lo_u16_e32 v7, 10, v7
	v_sub_u16_e32 v6, v6, v7
	v_mul_lo_u16_e32 v7, 0xcd, v12
	v_lshrrev_b16_e32 v7, 11, v7
	v_mul_lo_u16_e32 v7, 10, v7
	v_add_u16_e32 v6, 10, v6
	v_sub_u16_e32 v7, v12, v7
	v_sub_u32_sdwa v6, v6, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
	v_add_u32_e32 v7, s28, v12
	v_lshlrev_b32_e32 v12, 2, v6
	v_subrev_u32_e32 v13, 40, v12
	v_cmp_gt_u32_e32 vcc, 10, v6
	s_mul_i32 s8, s8, 0x14000
	s_movk_i32 s18, 0x1400
	v_cndmask_b32_e32 v6, v13, v12, vcc
	v_mad_u64_u32 v[6:7], s[14:15], v7, 40, v[6:7]
	v_cmp_gt_u32_e32 vcc, 10, v0
	buffer_load_dword v6, s[20:23], 0 offen lds
	s_mov_b32 s19, s3
	v_cndmask_b32_e32 v6, 0, v10, vcc
	v_mul_lo_u16_e32 v7, 26, v6
	v_mul_lo_u16_sdwa v7, v7, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
	v_sub_u16_e32 v7, v7, v6
	v_add_u16_e32 v7, v11, v7
	v_add_u32_e32 v10, s31, v6
	v_lshlrev_b32_sdwa v6, v20, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
	v_subrev_u32_e32 v11, 40, v6
	v_cmp_lt_u16_sdwa vcc, v7, v3 src0_sel:BYTE_0 src1_sel:DWORD
	v_lshrrev_b32_e32 v9, 7, v0
	s_add_i32 m0, s33, 0x12c00
	v_cndmask_b32_e32 v6, v11, v6, vcc
	v_mad_u64_u32 v[6:7], s[14:15], v10, 40, v[6:7]
	v_add_u32_e32 v11, s8, v8
	s_lshl_b32 s23, s30, 10
	s_add_i32 s8, s8, 0xa000
	s_and_b32 s1, s1, 0xffff
	s_mul_i32 s2, s27, 0x500
	buffer_load_dword v6, s[16:19], 0 offen lds
	s_mov_b32 m0, s23
	v_add_u32_e32 v21, s8, v8
	s_lshl_b32 s20, s34, 4
	v_lshl_or_b32 v6, s9, 1, v9
	s_movk_i32 s8, 0x5000
	v_lshlrev_b32_e32 v5, 4, v0
	buffer_load_dwordx4 v11, s[0:3], 0 offen lds
	s_mov_b32 m0, s20
	v_mul_lo_u32 v6, v6, s8
	s_movk_i32 s8, 0x7f0
	s_add_i32 s21, s23, 0x2000
	s_mov_b32 s6, 0x500000
	s_and_b32 s5, s5, 0xffff
	s_mov_b32 s7, s3
	buffer_load_dwordx4 v21, s[0:3], 0 offen lds
	v_and_or_b32 v22, v5, s8, v6
	s_mov_b32 m0, s21
	s_add_i32 s22, s23, 0x3000
	buffer_load_dwordx4 v22, s[4:7], 0 offen lds
	v_or_b32_e32 v5, 0x80, v11
	s_mov_b32 m0, s22
	s_add_i32 s17, s20, 0x3000
	buffer_load_dwordx4 v5, s[0:3], 0 offen lds
	v_or_b32_e32 v5, 0x80, v21
	s_mov_b32 m0, s17
	s_add_i32 s18, s23, 0x5000
	buffer_load_dwordx4 v5, s[0:3], 0 offen lds
	v_or_b32_e32 v5, 0x800, v22
	s_mov_b32 m0, s18
	s_add_i32 s19, s23, 0x6000
	buffer_load_dwordx4 v5, s[4:7], 0 offen lds
	v_add_u32_e32 v5, 0x100, v11
	s_mov_b32 m0, s19
	s_add_i32 s14, s20, 0x6000
	buffer_load_dwordx4 v5, s[0:3], 0 offen lds
	v_add_u32_e32 v5, 0x100, v21
	s_mov_b32 m0, s14
	s_add_i32 s15, s23, 0x8000
	buffer_load_dwordx4 v5, s[0:3], 0 offen lds
	v_add_u32_e32 v5, 0x1000, v22
	s_mov_b32 m0, s15
	s_add_i32 s16, s23, 0x9000
	buffer_load_dwordx4 v5, s[4:7], 0 offen lds
	v_add_u32_e32 v5, 0x180, v11
	s_mov_b32 m0, s16
	s_add_i32 s8, s20, 0x9000
	buffer_load_dwordx4 v5, s[0:3], 0 offen lds
	v_add_u32_e32 v5, 0x180, v21
	s_mov_b32 m0, s8
	s_add_i32 s9, s23, 0xb000
	buffer_load_dwordx4 v5, s[0:3], 0 offen lds
	v_add_u32_e32 v5, 0x1800, v22
	s_mov_b32 m0, s9
	v_and_b32_e32 v1, 15, v0
	buffer_load_dwordx4 v5, s[4:7], 0 offen lds
	v_add_u32_e32 v5, 0x200, v11
	s_add_i32 m0, s23, 0xc000
	v_lshrrev_b32_e32 v4, 4, v0
	buffer_load_dwordx4 v5, s[0:3], 0 offen lds
	v_add_u32_e32 v5, 0x200, v21
	s_add_i32 m0, s20, 0xc000
	v_bfe_u32 v2, v0, 4, 2
	buffer_load_dwordx4 v5, s[0:3], 0 offen lds
	v_add_u32_e32 v5, 0x2000, v22
	s_add_i32 m0, s23, 0xe000
	v_and_b32_e32 v6, 7, v0
	buffer_load_dwordx4 v5, s[4:7], 0 offen lds
	v_or_b32_e32 v5, s11, v1
	v_bitop3_b32 v7, v4, v6, 3 bitop3:0x6c
	v_bitop3_b32 v8, v2, v6, 4 bitop3:0x36
	v_lshlrev_b32_e32 v10, 7, v5
	s_lshl_b32 s29, s26, 7
	v_lshlrev_b32_e32 v12, 8, v2
	v_lshlrev_b32_e32 v13, 4, v1
	v_lshl_or_b32 v7, v7, 4, v10
	v_lshl_or_b32 v8, v8, 4, v10
	v_or3_b32 v10, s29, v12, v13
	v_mov_b32_e32 v13, 0x9c
	v_mad_legacy_u16 v13, v5, 26, v13
	v_mul_lo_u16_e32 v12, 26, v5
	v_mul_lo_u16_sdwa v13, v13, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
	v_mul_u32_u24_e32 v6, 40, v5
	v_mul_lo_u16_sdwa v12, v12, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
	v_sub_u16_e32 v13, v5, v13
	v_or_b32_e32 v9, 0x12000, v6
	v_sub_u16_e32 v12, v5, v12
	v_add_u16_e32 v13, 6, v13
	v_or_b32_e32 v6, v9, v2
	v_and_b32_e32 v12, 0xff, v12
	v_lshlrev_b32_sdwa v23, v20, v13 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
	v_lshl_add_u32 v12, v12, 2, v6
	v_add_u32_e32 v13, v6, v23
	s_waitcnt vmcnt(12)
	s_barrier
	v_or_b32_e32 v14, 0x12c00, v2
	ds_read_u8 v12, v12
	ds_read_u8 v16, v13 offset:640
	ds_read_u8 v17, v14
	v_add_u32_e32 v13, 0x280, v11
	s_add_i32 m0, s23, 0xf000
	ds_read_b128 v[24:27], v7
	ds_read_b128 v[32:35], v7 offset:2048
	ds_read_b128 v[28:31], v8
	ds_read_b128 v[36:39], v8 offset:2048
	ds_read_b128 v[40:43], v10 offset:8192
	ds_read_b128 v[44:47], v10 offset:9216
	buffer_load_dwordx4 v13, s[0:3], 0 offen lds
	v_add_u32_e32 v13, 0x280, v21
	s_add_i32 m0, s20, 0xf000
	s_nop 0
	buffer_load_dwordx4 v13, s[0:3], 0 offen lds
	v_add_u32_e32 v13, 0x2800, v22
	s_add_i32 m0, s23, 0x11000
	s_nop 0
	buffer_load_dwordx4 v13, s[4:7], 0 offen lds
	v_mad_legacy_u16 v18, v5, 26, 26
	v_mov_b32_e32 v19, 0xb6
	v_mul_lo_u16_sdwa v18, v18, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
	v_mad_legacy_u16 v19, v5, 26, v19
	v_sub_u16_e32 v18, v5, v18
	v_mul_lo_u16_sdwa v19, v19, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
	v_add_u16_e32 v18, 1, v18
	v_sub_u16_e32 v19, v5, v19
	v_and_b32_e32 v18, 0xff, v18
	v_add_u16_e32 v19, 7, v19
	s_waitcnt lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[12:15], v[24:31], v[40:47], 0, v12, v17 op_sel_hi:[0,0,0]
	v_lshl_add_u32 v18, v18, 2, v6
	v_lshlrev_b32_sdwa v24, v20, v19 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
	v_or_b32_e32 v25, 0x12c04, v2
	s_mov_b32 m0, s23
	s_waitcnt vmcnt(12)
	s_barrier
	v_add_u32_e32 v19, v6, v24
	ds_read_u8 v26, v18
	ds_read_u8 v27, v19 offset:640
	ds_read_u8 v25, v25
	v_add_u32_e32 v18, 0x300, v11
	ds_read_b128 v[48:51], v7 offset:12288
	ds_read_b128 v[56:59], v7 offset:14336
	ds_read_b128 v[52:55], v8 offset:12288
	ds_read_b128 v[60:63], v8 offset:14336
	ds_read_b128 v[64:67], v10 offset:20480
	ds_read_b128 v[68:71], v10 offset:21504
	buffer_load_dwordx4 v18, s[0:3], 0 offen lds
	v_add_u32_e32 v18, 0x300, v21
	s_mov_b32 m0, s20
	s_nop 0
	buffer_load_dwordx4 v18, s[0:3], 0 offen lds
	v_add_u32_e32 v18, 0x3000, v22
	s_mov_b32 m0, s21
	s_nop 0
	buffer_load_dwordx4 v18, s[4:7], 0 offen lds
	v_mfma_scale_f32_16x16x128_f8f6f4 v[16:19], v[32:39], v[40:47], 0, v16, v17 op_sel_hi:[0,0,0]
	v_mov_b32_e32 v28, 0xd0
	s_waitcnt lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[12:15], v[48:55], v[64:71], v[12:15], v26, v25 op_sel_hi:[0,0,0]
	v_mad_legacy_u16 v26, v5, 26, 52
	v_mad_legacy_u16 v28, v5, 26, v28
	v_mul_lo_u16_sdwa v26, v26, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
	v_mul_lo_u16_sdwa v28, v28, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
	v_sub_u16_e32 v26, v5, v26
	v_sub_u16_e32 v28, v5, v28
	v_add_u16_e32 v26, 2, v26
	v_add_u16_e32 v28, 8, v28
	v_and_b32_e32 v26, 0xff, v26
	v_lshlrev_b32_sdwa v28, v20, v28 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
	s_mov_b32 m0, s22
	v_lshl_add_u32 v26, v26, 2, v6
	v_add_u32_e32 v29, v6, v28
	v_or_b32_e32 v30, 0x12c08, v2
	v_add_u32_e32 v31, 0x380, v11
	s_waitcnt vmcnt(12)
	s_barrier
	ds_read_b128 v[32:35], v7 offset:24576
	ds_read_b128 v[40:43], v7 offset:26624
	ds_read_b128 v[36:39], v8 offset:24576
	ds_read_b128 v[44:47], v8 offset:26624
	ds_read_b128 v[48:51], v10 offset:32768
	ds_read_b128 v[52:55], v10 offset:33792
	ds_read_u8 v26, v26
	ds_read_u8 v29, v29 offset:640
	ds_read_u8 v30, v30
	buffer_load_dwordx4 v31, s[0:3], 0 offen lds
	v_add_u32_e32 v31, 0x380, v21
	s_mov_b32 m0, s17
	v_mfma_scale_f32_16x16x128_f8f6f4 v[16:19], v[56:63], v[64:71], v[16:19], v27, v25 op_sel_hi:[0,0,0]
	buffer_load_dwordx4 v31, s[0:3], 0 offen lds
	v_add_u32_e32 v31, 0x3800, v22
	s_mov_b32 m0, s18
	s_nop 0
	buffer_load_dwordx4 v31, s[4:7], 0 offen lds
	s_waitcnt lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[12:15], v[32:39], v[48:55], v[12:15], v26, v30 op_sel_hi:[0,0,0]
	v_mov_b32_e32 v25, 0x4e
	v_mov_b32_e32 v26, 0xea
	v_mad_legacy_u16 v25, v5, 26, v25
	v_mad_legacy_u16 v26, v5, 26, v26
	v_mul_lo_u16_sdwa v25, v25, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
	v_mul_lo_u16_sdwa v26, v26, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
	v_sub_u16_e32 v25, v5, v25
	v_sub_u16_e32 v26, v5, v26
	v_add_u16_e32 v25, 3, v25
	v_add_u16_e32 v26, 9, v26
	v_and_b32_e32 v25, 0xff, v25
	v_lshlrev_b32_sdwa v20, v20, v26 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
	s_mov_b32 m0, s19
	v_lshl_add_u32 v25, v25, 2, v6
	v_add_u32_e32 v26, v6, v20
	v_or_b32_e32 v27, 0x12c0c, v2
	v_add_u32_e32 v31, 0x400, v11
	s_waitcnt vmcnt(12)
	s_barrier
	ds_read_b128 v[32:35], v7 offset:36864
	ds_read_b128 v[56:59], v7 offset:38912
	ds_read_b128 v[36:39], v8 offset:36864
	ds_read_b128 v[60:63], v8 offset:38912
	ds_read_b128 v[64:67], v10 offset:45056
	ds_read_b128 v[68:71], v10 offset:46080
	ds_read_u8 v25, v25
	ds_read_u8 v26, v26 offset:640
	ds_read_u8 v27, v27
	buffer_load_dwordx4 v31, s[0:3], 0 offen lds
	v_add_u32_e32 v31, 0x400, v21
	s_mov_b32 m0, s14
	v_mfma_scale_f32_16x16x128_f8f6f4 v[16:19], v[40:47], v[48:55], v[16:19], v29, v30 op_sel_hi:[0,0,0]
	buffer_load_dwordx4 v31, s[0:3], 0 offen lds
	v_add_u32_e32 v31, 0x4000, v22
	s_mov_b32 m0, s15
	s_nop 0
	buffer_load_dwordx4 v31, s[4:7], 0 offen lds
	s_waitcnt lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[12:15], v[32:39], v[64:71], v[12:15], v25, v27 op_sel_hi:[0,0,0]
	v_mov_b32_e32 v25, 0x68
	v_mov_b32_e32 v29, 0x104
	v_mad_legacy_u16 v25, v5, 26, v25
	v_mad_legacy_u16 v29, v5, 26, v29
	v_mul_lo_u16_sdwa v25, v25, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
	v_mul_lo_u16_sdwa v29, v29, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
	v_sub_u16_e32 v25, v5, v25
	v_sub_u16_e32 v29, v5, v29
	v_add_u16_e32 v25, 4, v25
	v_add_u16_e32 v29, 10, v29
	v_and_b32_e32 v25, 0xff, v25
	v_and_b32_e32 v29, 0xff, v29
	s_mov_b32 m0, s16
	v_lshl_add_u32 v25, v25, 2, v6
	v_lshl_add_u32 v29, v29, 2, v6
	v_or_b32_e32 v30, 0x12c10, v2
	v_add_u32_e32 v11, 0x480, v11
	s_waitcnt vmcnt(12)
	s_barrier
	ds_read_b128 v[32:35], v7 offset:49152
	ds_read_b128 v[40:43], v7 offset:51200
	ds_read_b128 v[36:39], v8 offset:49152
	ds_read_b128 v[44:47], v8 offset:51200
	ds_read_b128 v[48:51], v10 offset:57344
	ds_read_b128 v[52:55], v10 offset:58368
	ds_read_u8 v25, v25
	ds_read_u8 v29, v29 offset:640
	ds_read_u8 v30, v30
	buffer_load_dwordx4 v11, s[0:3], 0 offen lds
	v_add_u32_e32 v11, 0x480, v21
	s_mov_b32 m0, s8
	v_mfma_scale_f32_16x16x128_f8f6f4 v[16:19], v[56:63], v[64:71], v[16:19], v26, v27 op_sel_hi:[0,0,0]
	buffer_load_dwordx4 v11, s[0:3], 0 offen lds
	v_add_u32_e32 v11, 0x4800, v22
	s_mov_b32 m0, s9
	s_nop 0
	buffer_load_dwordx4 v11, s[4:7], 0 offen lds
	v_or_b32_e32 v11, 0x11000, v10
	v_or_b32_e32 v21, 0x11400, v10
	s_waitcnt vmcnt(12) lgkmcnt(0)
	s_barrier
	v_mfma_scale_f32_16x16x128_f8f6f4 v[12:15], v[32:39], v[48:55], v[12:15], v25, v30 op_sel_hi:[0,0,0]
	ds_read_b128 v[32:35], v11
	ds_read_b128 v[36:39], v21
	v_mov_b32_e32 v11, 0x82
	v_mov_b32_e32 v21, 0x11e
	v_mad_legacy_u16 v11, v5, 26, v11
	v_mad_legacy_u16 v21, v5, 26, v21
	v_mul_lo_u16_sdwa v11, v11, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
	v_mul_lo_u16_sdwa v21, v21, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
	v_sub_u16_e32 v11, v5, v11
	v_sub_u16_e32 v21, v5, v21
	v_mfma_scale_f32_16x16x128_f8f6f4 v[16:19], v[40:47], v[48:55], v[16:19], v29, v30 op_sel_hi:[0,0,0]
	v_add_u16_e32 v11, 5, v11
	v_add_u16_e32 v21, 11, v21
	v_and_b32_e32 v11, 0xff, v11
	v_and_b32_e32 v21, 0xff, v21
	v_lshl_add_u32 v11, v11, 2, v6
	v_or_b32_e32 v22, 0x12c14, v2
	v_lshl_add_u32 v21, v21, 2, v6
	ds_read_u8 v11, v11
	ds_read_u8 v22, v22
	ds_read_u8 v21, v21 offset:640
	ds_read_b128 v[40:43], v7 offset:63488
	ds_read_b128 v[44:47], v8 offset:63488
	ds_read_b128 v[56:59], v7 offset:61440
	ds_read_b128 v[60:63], v8 offset:61440
	s_waitcnt lgkmcnt(2)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[16:19], v[40:47], v[32:39], v[16:19], v21, v22 op_sel_hi:[0,0,0]
	v_mov_b32_e32 v21, 0x138
	v_mad_legacy_u16 v21, v5, 26, v21
	v_mul_lo_u16_sdwa v21, v21, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
	v_sub_u16_e32 v21, v5, v21
	v_add_u16_e32 v21, 12, v21
	v_and_b32_e32 v21, 0xff, v21
	v_lshl_add_u32 v21, v21, 2, v6
	s_waitcnt lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[12:15], v[56:63], v[32:39], v[12:15], v11, v22 op_sel_hi:[0,0,0]
	v_add_u32_e32 v11, v9, v23
	v_or_b32_e32 v11, v11, v2
	v_or_b32_e32 v22, 0x12c18, v2
	s_waitcnt vmcnt(9)
	s_barrier
	ds_read_b128 v[30:33], v7
	ds_read_b128 v[34:37], v8
	ds_read_b128 v[38:41], v10 offset:8192
	ds_read_b128 v[42:45], v10 offset:9216
	ds_read_u8 v11, v11
	ds_read_u8 v22, v22
	ds_read_u8 v21, v21 offset:640
	ds_read_b128 v[46:49], v7 offset:2048
	ds_read_b128 v[50:53], v8 offset:2048
	s_waitcnt lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[16:19], v[46:53], v[38:45], v[16:19], v21, v22 op_sel_hi:[0,0,0]
	v_mov_b32_e32 v21, 0x152
	v_mad_legacy_u16 v21, v5, 26, v21
	v_mul_lo_u16_sdwa v21, v21, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
	v_sub_u16_e32 v21, v5, v21
	v_add_u16_e32 v21, 13, v21
	v_and_b32_e32 v21, 0xff, v21
	v_or_b32_e32 v4, 0x12c1c, v4
	v_mfma_scale_f32_16x16x128_f8f6f4 v[12:15], v[30:37], v[38:45], v[12:15], v11, v22 op_sel_hi:[0,0,0]
	v_add_u32_e32 v11, v9, v24
	v_or_b32_e32 v11, v11, v2
	s_waitcnt vmcnt(6)
	s_barrier
	ds_read_b128 v[30:33], v7 offset:12288
	ds_read_b128 v[34:37], v8 offset:12288
	ds_read_b128 v[38:41], v10 offset:20480
	ds_read_b128 v[42:45], v10 offset:21504
	ds_read_u8 v11, v11
	ds_read_u8 v4, v4
	v_lshl_add_u32 v21, v21, 2, v6
	ds_read_u8 v21, v21 offset:640
	ds_read_b128 v[46:49], v7 offset:14336
	ds_read_b128 v[50:53], v8 offset:14336
	s_waitcnt lgkmcnt(3)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[12:15], v[30:37], v[38:45], v[12:15], v11, v4 op_sel_hi:[0,0,0]
	v_mov_b32_e32 v11, 0x16c
	v_mad_legacy_u16 v11, v5, 26, v11
	v_mul_lo_u16_sdwa v11, v11, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
	s_waitcnt vmcnt(3) lgkmcnt(0)
	s_barrier
	v_mfma_scale_f32_16x16x128_f8f6f4 v[16:19], v[46:53], v[38:45], v[16:19], v21, v4 op_sel_hi:[0,0,0]
	v_add_u32_e32 v4, v9, v28
	v_or_b32_e32 v4, v4, v2
	v_or_b32_e32 v21, 0x12c20, v2
	ds_read_b128 v[30:33], v7 offset:24576
	ds_read_b128 v[34:37], v8 offset:24576
	ds_read_b128 v[38:41], v10 offset:32768
	ds_read_b128 v[42:45], v10 offset:33792
	v_sub_u16_e32 v11, v5, v11
	ds_read_u8 v4, v4
	ds_read_u8 v21, v21
	v_add_u16_e32 v11, 14, v11
	v_and_b32_e32 v11, 0xff, v11
	v_lshl_add_u32 v11, v11, 2, v6
	ds_read_u8 v11, v11 offset:640
	ds_read_b128 v[22:25], v7 offset:26624
	ds_read_b128 v[26:29], v8 offset:26624
	s_waitcnt lgkmcnt(3)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[12:15], v[30:37], v[38:45], v[12:15], v4, v21 op_sel_hi:[0,0,0]
	v_add_u32_e32 v4, v9, v20
	v_mov_b32_e32 v9, 0x186
	v_mad_legacy_u16 v9, v5, 26, v9
	v_mul_lo_u16_sdwa v3, v9, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
	v_sub_u16_e32 v3, v5, v3
	v_add_u16_e32 v3, 15, v3
	v_or_b32_e32 v4, v4, v2
	s_waitcnt lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[16:19], v[22:29], v[38:45], v[16:19], v11, v21 op_sel_hi:[0,0,0]
	v_and_b32_e32 v3, 0xff, v3
	s_waitcnt vmcnt(0)
	s_barrier
	ds_read_b128 v[22:25], v7 offset:36864
	ds_read_b128 v[26:29], v8 offset:36864
	ds_read_b128 v[30:33], v10 offset:45056
	ds_read_b128 v[34:37], v10 offset:46080
	v_or_b32_e32 v5, 0x12c24, v2
	ds_read_u8 v4, v4
	ds_read_u8 v9, v5
	v_lshl_add_u32 v3, v3, 2, v6
	ds_read_u8 v3, v3 offset:640
	ds_read_b128 v[38:41], v7 offset:38912
	ds_read_b128 v[42:45], v8 offset:38912
	s_waitcnt lgkmcnt(3)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[4:7], v[22:29], v[30:37], v[12:15], v4, v9 op_sel_hi:[0,0,0]
	s_sub_i32 s0, s27, s28
	s_min_i32 s2, s0, 64
	s_ashr_i32 s1, s28, 31
	s_add_u32 s0, s28, s10
	s_addc_u32 s1, s1, s25
	s_ashr_i32 s25, s24, 31
	s_lshl_b64 s[0:1], s[0:1], 13
	s_waitcnt lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[8:11], v[38:45], v[30:37], v[16:19], v3, v9 op_sel_hi:[0,0,0]
	s_lshl_b64 s[4:5], s[24:25], 1
	s_add_u32 s4, s4, s12
	s_addc_u32 s5, s5, s13
	v_lshl_or_b32 v2, v2, 2, s11
	s_add_u32 s0, s4, s0
	v_or_b32_e32 v1, s26, v1
	v_mul_u32_u24_e32 v2, 0x50, v2
	v_cvt_pk_bf16_f32 v5, v5, s0
	v_cvt_pk_bf16_f32 v4, v4, s0
	v_lshl_or_b32 v1, v1, 1, v2
	s_barrier
	v_cvt_pk_bf16_f32 v3, v7, s0
	v_cvt_pk_bf16_f32 v6, v6, s0
	ds_write_b16 v1, v4
	ds_write_b16 v1, v5 offset:80
	ds_write_b16 v1, v6 offset:160
	ds_write_b16 v1, v3 offset:240
	v_cvt_pk_bf16_f32 v5, v8, s0
	v_cvt_pk_bf16_f32 v2, v11, s0
	v_cvt_pk_bf16_f32 v3, v10, s0
	v_cvt_pk_bf16_f32 v4, v9, s0
	ds_write_b16 v1, v5 offset:1280
	ds_write_b16 v1, v4 offset:1360
	ds_write_b16 v1, v3 offset:1440
	ds_write_b16 v1, v2 offset:1520
	v_lshrrev_b32_e32 v1, 2, v0
	v_lshlrev_b32_e32 v0, 3, v0
	v_mul_u32_u24_e32 v2, 40, v1
	v_and_b32_e32 v0, 24, v0
	v_add_lshl_u32 v2, v2, v0, 1
	s_waitcnt lgkmcnt(0)
	s_barrier
	ds_read_b128 v[2:5], v2
	s_addc_u32 s1, s5, s1
	v_lshlrev_b32_e32 v1, 13, v1
	s_and_b32 s1, s1, 0xffff
	s_lshl_b32 s2, s2, 13
	v_lshl_or_b32 v0, v0, 1, v1
	s_waitcnt lgkmcnt(0)
	buffer_store_dwordx4 v[2:5], v0, s[0:3], 0 offen
	s_endpgm
.Lfunc_end0:
	.size	bmm_a8w8_mxscale_t64x32x128_w2x2_nb6_sk1_b1_s32_32x32, .Lfunc_end0-bmm_a8w8_mxscale_t64x32x128_w2x2_nb6_sk1_b1_s32_32x32
	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
	.amdhsa_kernel bmm_a8w8_mxscale_t64x32x128_w2x2_nb6_sk1_b1_s32_32x32
		.amdhsa_group_segment_fixed_size 77840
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
		.amdhsa_next_free_vgpr 169
		.amdhsa_next_free_sgpr 96
		.amdhsa_accum_offset 72
		.amdhsa_reserve_vcc 1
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

	.set .Lbmm_a8w8_mxscale_t64x32x128_w2x2_nb6_sk1_b1_s32_32x32.num_vgpr, 72
	.set .Lbmm_a8w8_mxscale_t64x32x128_w2x2_nb6_sk1_b1_s32_32x32.num_agpr, 0
	.set .Lbmm_a8w8_mxscale_t64x32x128_w2x2_nb6_sk1_b1_s32_32x32.numbered_sgpr, 35
	.set .Lbmm_a8w8_mxscale_t64x32x128_w2x2_nb6_sk1_b1_s32_32x32.num_named_barrier, 0
	.set .Lbmm_a8w8_mxscale_t64x32x128_w2x2_nb6_sk1_b1_s32_32x32.private_seg_size, 0
	.set .Lbmm_a8w8_mxscale_t64x32x128_w2x2_nb6_sk1_b1_s32_32x32.uses_vcc, 1
	.set .Lbmm_a8w8_mxscale_t64x32x128_w2x2_nb6_sk1_b1_s32_32x32.uses_flat_scratch, 0
	.set .Lbmm_a8w8_mxscale_t64x32x128_w2x2_nb6_sk1_b1_s32_32x32.has_dyn_sized_stack, 0
	.set .Lbmm_a8w8_mxscale_t64x32x128_w2x2_nb6_sk1_b1_s32_32x32.has_recursion, 0
	.set .Lbmm_a8w8_mxscale_t64x32x128_w2x2_nb6_sk1_b1_s32_32x32.has_indirect_call, 0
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
    .group_segment_fixed_size: 77840
    .kernarg_segment_align: 8
    .kernarg_segment_size: 320
    .max_flat_workgroup_size: 256
    .name:           bmm_a8w8_mxscale_t64x32x128_w2x2_nb6_sk1_b1_s32_32x32
    .private_segment_fixed_size: 0
    .reqd_workgroup_size:
      - 256
      - 1
      - 1
    .sgpr_count:     41
    .sgpr_spill_count: 0
    .symbol:         bmm_a8w8_mxscale_t64x32x128_w2x2_nb6_sk1_b1_s32_32x32.kd
    .uniform_work_group_size: 1
    .uses_dynamic_stack: false
    .vgpr_count:     72
    .vgpr_spill_count: 0
    .wavefront_size: 64
amdhsa.target:   amdgcn-amd-amdhsa-unknown-gfx950
amdhsa.version:
  - 1
  - 2
...

	.end_amdgpu_metadata
