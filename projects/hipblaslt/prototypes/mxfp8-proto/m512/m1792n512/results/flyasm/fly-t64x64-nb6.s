	.amdgcn_target "amdgcn-amd-amdhsa-unknown-gfx950"
	.amdhsa_code_object_version 6
	.text
	.globl	bmm_a8w8_mxscale_t64x64x256_w1x4_nb6_sk1_b1_s32_32x32_bd2
	.p2align	8
	.type	bmm_a8w8_mxscale_t64x64x256_w1x4_nb6_sk1_b1_s32_32x32_bd2,@function
bmm_a8w8_mxscale_t64x64x256_w1x4_nb6_sk1_b1_s32_32x32_bd2:
	s_load_dwordx8 s[12:19], s[4:5], 0x0
	s_load_dwordx2 s[2:3], s[4:5], 0x20
	s_load_dword s28, s[4:5], 0x38
	v_readfirstlane_b32 s37, v0
	s_lshr_b32 s35, s37, 2
	s_ashr_i32 s29, s10, 31
	s_lshr_b32 s36, s37, 6
	s_and_b32 s11, s35, 48
	s_lshl_b32 s31, s8, 6
	s_lshl_b32 s30, s9, 6
	s_mul_i32 s1, s10, 0x1400
	s_mul_hi_i32 s0, s10, 0x1400
	s_waitcnt lgkmcnt(0)
	s_add_u32 s4, s14, s1
	s_addc_u32 s5, s15, s0
	s_mul_i32 s0, s10, 0x8c0000
	s_mul_hi_i32 s1, s10, 0x8c0000
	s_add_u32 s0, s16, s0
	s_addc_u32 s1, s17, s1
	s_mul_i32 s7, s10, 0xa0
	s_mul_hi_i32 s6, s10, 0xa0
	s_add_u32 s20, s18, s7
	s_addc_u32 s15, s19, s6
	s_mul_i32 s7, s10, 0x2300
	s_mul_hi_i32 s6, s10, 0x2300
	s_add_u32 s16, s2, s7
	s_addc_u32 s2, s3, s6
	s_or_b32 s3, s11, s30
	s_lshr_b32 s33, s3, 4
	v_and_b32_e32 v18, 15, v0
	v_bfe_u32 v1, v0, 4, 2
	s_mul_i32 s33, s33, 0x14000
	s_lshr_b32 s3, s33, 2
	v_lshlrev_b32_e32 v22, 6, v1
	v_lshlrev_b32_e32 v23, 2, v18
	s_mov_b32 s7, 0x27000
	s_and_b32 s1, s1, 0xffff
	v_or3_b32 v2, v23, s3, v22
	s_mov_b32 s26, 0x8c0000
	s_mov_b32 s24, s0
	s_mov_b32 s25, s1
	s_mov_b32 s27, s7
	v_lshlrev_b32_e32 v2, 2, v2
	buffer_load_dwordx4 v[66:69], v2, s[24:27], 0 offen
	buffer_load_dwordx4 v[70:73], v2, s[24:27], 0 offen offset:1024
	buffer_load_dwordx4 v[58:61], v2, s[24:27], 0 offen offset:2048
	buffer_load_dwordx4 v[62:65], v2, s[24:27], 0 offen offset:3072
	v_lshrrev_b32_e32 v19, 4, v0
	v_lshlrev_b32_e32 v3, 4, v0
	s_and_b32 s17, s2, 0xffff
	v_mul_u32_u24_e32 v4, 0x1400, v19
	v_xor_b32_e32 v3, v3, v0
	s_movk_i32 s2, 0xf0
	s_movk_i32 s14, 0xa0
	s_movk_i32 s18, 0x2300
	s_and_b32 s5, s5, 0xffff
	s_mul_i32 s6, s28, 0x1400
	v_and_or_b32 v4, v3, s2, v4
	s_mov_b32 s2, s26
	s_mov_b32 s3, s7
	s_mov_b32 s34, 0
	s_mul_i32 s22, s28, 0xa0
	s_and_b32 s21, s15, 0xffff
	s_mov_b32 s23, s7
	s_mov_b32 s19, s7
	v_or_b32_e32 v2, 0x1000, v2
	buffer_load_dwordx4 v[50:53], v2, s[24:27], 0 offen
	buffer_load_dwordx4 v[54:57], v2, s[24:27], 0 offen offset:1024
	buffer_load_dwordx4 v[42:45], v2, s[24:27], 0 offen offset:2048
	buffer_load_dwordx4 v[46:49], v2, s[24:27], 0 offen offset:3072
	v_mul_lo_u16_e32 v2, 0xcd, v0
	v_lshrrev_b16_e32 v5, 13, v2
	v_mul_lo_u16_e32 v2, 40, v5
	v_sub_u16_e32 v2, v0, v2
	v_add_u16_e32 v6, 40, v2
	v_sub_u32_sdwa v2, v6, v5 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_0 src1_sel:DWORD
	v_lshlrev_b32_e32 v7, 2, v2
	v_add_u32_e32 v8, 0xffffff60, v7
	v_cmp_gt_u32_e32 vcc, 40, v2
	v_or_b32_e32 v3, s31, v5
	s_lshl_b32 s26, s36, 8
	v_cndmask_b32_e32 v2, v8, v7, vcc
	v_mad_u64_u32 v[2:3], s[24:25], v3, s14, v[2:3]
	s_add_i32 m0, s26, 0x18000
	v_or_b32_e32 v20, 0x100, v0
	buffer_load_dword v2, s[20:23], 0 offen lds
	v_mul_u32_u24_e32 v2, 0x667, v20
	v_mov_b32_e32 v7, 40
	v_mul_lo_u16_sdwa v3, v2, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
	v_sub_u16_e32 v3, v20, v3
	v_sub_u16_sdwa v3, v3, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
	v_add_u16_e32 v3, 40, v3
	v_or_b32_sdwa v8, s31, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
	v_lshlrev_b32_e32 v2, 2, v3
	s_and_b32 s15, s37, 0xc0
	v_add_u32_e32 v9, 0xffffff60, v2
	v_cmp_gt_u16_e32 vcc, 40, v3
	s_or_b32 s37, s15, 0x100
	s_lshl2_add_u32 m0, s37, 0x18000
	v_cndmask_b32_e32 v2, v9, v2, vcc
	v_mad_u64_u32 v[2:3], s[24:25], v8, s14, v[2:3]
	s_movk_i32 s27, 0x667
	buffer_load_dword v2, s[20:23], 0 offen lds
	v_or_b32_e32 v2, 0x200, v0
	v_mul_u32_u24_sdwa v3, v2, s27 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
	v_mul_lo_u16_sdwa v8, v3, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
	v_sub_u16_e32 v2, v2, v8
	v_sub_u16_sdwa v2, v2, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
	v_add_u16_e32 v2, 40, v2
	v_lshlrev_b32_e32 v8, 2, v2
	v_add_u32_e32 v9, 0xffffff60, v8
	v_cmp_gt_u16_e32 vcc, 40, v2
	v_or_b32_sdwa v3, s31, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
	s_or_b32 s38, s15, 0x200
	v_cndmask_b32_e32 v2, v9, v8, vcc
	v_mad_u64_u32 v[2:3], s[24:25], v3, s14, v[2:3]
	s_lshl2_add_u32 m0, s38, 0x18000
	s_or_b32 s39, s15, 0x300
	buffer_load_dword v2, s[20:23], 0 offen lds
	v_or_b32_e32 v2, 0x300, v0
	v_mul_u32_u24_sdwa v3, v2, s27 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
	v_mul_lo_u16_sdwa v8, v3, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
	v_sub_u16_e32 v2, v2, v8
	v_sub_u16_sdwa v2, v2, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
	v_add_u16_e32 v2, 40, v2
	v_lshlrev_b32_e32 v8, 2, v2
	v_add_u32_e32 v9, 0xffffff60, v8
	v_cmp_gt_u16_e32 vcc, 40, v2
	v_or_b32_sdwa v3, s31, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
	s_lshl2_add_u32 m0, s39, 0x18000
	v_cndmask_b32_e32 v2, v9, v8, vcc
	v_mad_u64_u32 v[2:3], s[24:25], v3, s14, v[2:3]
	buffer_load_dword v2, s[20:23], 0 offen lds
	v_or_b32_e32 v2, 0x400, v0
	v_mul_u32_u24_sdwa v3, v2, s27 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
	v_mul_lo_u16_sdwa v8, v3, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
	v_sub_u16_e32 v2, v2, v8
	v_sub_u16_sdwa v2, v2, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
	v_add_u16_e32 v2, 40, v2
	v_lshlrev_b32_e32 v8, 2, v2
	v_add_u32_e32 v9, 0xffffff60, v8
	v_cmp_gt_u16_e32 vcc, 40, v2
	v_or_b32_sdwa v3, s31, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
	s_lshl_b32 s15, s15, 2
	v_cndmask_b32_e32 v2, v9, v8, vcc
	v_mad_u64_u32 v[2:3], s[24:25], v3, s14, v[2:3]
	s_add_i32 m0, s15, 0x19000
	s_movk_i32 s40, 0xccd
	buffer_load_dword v2, s[20:23], 0 offen lds
	v_or_b32_e32 v2, 0x500, v0
	v_mul_u32_u24_sdwa v3, v2, s27 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
	v_mul_lo_u16_sdwa v8, v3, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
	v_sub_u16_e32 v2, v2, v8
	v_sub_u16_sdwa v2, v2, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
	v_add_u16_e32 v2, 40, v2
	v_lshlrev_b32_e32 v8, 2, v2
	v_add_u32_e32 v9, 0xffffff60, v8
	v_cmp_gt_u16_e32 vcc, 40, v2
	v_or_b32_sdwa v3, s31, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
	s_add_i32 m0, s15, 0x19400
	v_cndmask_b32_e32 v2, v9, v8, vcc
	v_mad_u64_u32 v[2:3], s[24:25], v3, s14, v[2:3]
	buffer_load_dword v2, s[20:23], 0 offen lds
	v_or_b32_e32 v2, 0x600, v0
	v_mul_u32_u24_e32 v3, 0x667, v2
	v_lshrrev_b32_e32 v3, 16, v3
	v_mul_lo_u16_e32 v8, 40, v3
	s_movk_i32 s24, 0x640
	v_sub_u16_e32 v8, v2, v8
	v_subrev_u32_e32 v9, 40, v3
	v_cmp_gt_u32_e32 vcc, s24, v2
	v_add_u16_e32 v8, 40, v8
	s_add_i32 m0, s15, 0x19800
	v_cndmask_b32_e32 v2, v9, v3, vcc
	v_sub_u32_e32 v2, v8, v2
	v_lshlrev_b32_e32 v8, 2, v2
	v_add_u32_e32 v9, 0xffffff60, v8
	v_cmp_gt_u32_e32 vcc, 40, v2
	v_or_b32_e32 v3, s31, v3
	s_mul_i32 s8, s8, 0x50000
	v_cndmask_b32_e32 v2, v9, v8, vcc
	v_mad_u64_u32 v[2:3], s[24:25], v3, s14, v[2:3]
	buffer_load_dword v2, s[20:23], 0 offen lds
	v_or_b32_e32 v2, 0x700, v0
	v_mul_u32_u24_sdwa v3, v2, s27 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
	v_mul_lo_u16_sdwa v7, v3, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
	v_sub_u16_e32 v2, v2, v7
	v_add_u16_e32 v2, 40, v2
	v_sub_u32_sdwa v2, v2, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
	s_movk_i32 s27, 0xffd7
	v_lshlrev_b32_e32 v7, 2, v2
	v_add_u32_e32 v8, 0xa0, v7
	v_cmp_lt_u32_e32 vcc, s27, v2
	v_or_b32_sdwa v3, s31, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
	s_add_i32 m0, s15, 0x19c00
	v_cndmask_b32_e32 v2, v7, v8, vcc
	v_mad_u64_u32 v[2:3], s[24:25], v3, s14, v[2:3]
	buffer_load_dword v2, s[20:23], 0 offen lds
	v_or_b32_e32 v2, 0x800, v0
	v_mul_u32_u24_sdwa v3, v2, s40 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
	v_lshrrev_b32_e32 v3, 17, v3
	v_mul_lo_u16_e32 v7, 40, v3
	v_sub_u16_e32 v2, v2, v7
	v_add_u16_e32 v2, 40, v2
	v_sub_u32_e32 v2, v2, v3
	v_lshlrev_b32_e32 v7, 2, v2
	v_add_u32_e32 v8, 0xa0, v7
	v_cmp_lt_u32_e32 vcc, s27, v2
	v_or_b32_e32 v3, s31, v3
	s_add_i32 m0, s15, 0x1a000
	v_cndmask_b32_e32 v2, v7, v8, vcc
	v_mad_u64_u32 v[2:3], s[24:25], v3, s14, v[2:3]
	buffer_load_dword v2, s[20:23], 0 offen lds
	v_or_b32_e32 v2, 0x900, v0
	v_mul_u32_u24_sdwa v3, v2, s40 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
	v_lshrrev_b32_e32 v3, 17, v3
	v_mul_lo_u16_e32 v7, 40, v3
	v_sub_u16_e32 v2, v2, v7
	v_add_u16_e32 v2, 40, v2
	v_sub_u32_e32 v2, v2, v3
	v_lshlrev_b32_e32 v7, 2, v2
	v_add_u32_e32 v8, 0xa0, v7
	v_cmp_lt_u32_e32 vcc, s27, v2
	v_or_b32_e32 v3, s31, v3
	s_add_i32 m0, s15, 0x1a400
	v_cndmask_b32_e32 v2, v7, v8, vcc
	s_movk_i32 s15, 0x50
	v_mad_u64_u32 v[2:3], s[24:25], v3, s14, v[2:3]
	v_cmp_gt_u32_e32 vcc, s15, v0
	buffer_load_dword v2, s[20:23], 0 offen lds
	s_add_i32 m0, s26, 0x1a800
	v_cndmask_b32_e32 v2, 1, v5, vcc
	v_sub_u32_sdwa v3, v6, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_0 src1_sel:DWORD
	v_lshl_add_u32 v5, s9, 1, v2
	v_lshlrev_b32_e32 v2, 2, v3
	v_add_u32_e32 v6, 0xffffff60, v2
	v_cmp_gt_u32_e32 vcc, 40, v3
	s_add_i32 s9, s8, 0x14000
	v_add_u32_e32 v27, s8, v4
	v_cndmask_b32_e32 v2, v6, v2, vcc
	v_mad_u64_u32 v[2:3], s[14:15], v5, s14, v[2:3]
	buffer_load_dword v2, s[16:19], 0 offen lds
	s_lshl_b32 s16, s36, 10
	s_mov_b32 m0, s16
	v_add_u32_e32 v28, s9, v4
	s_lshl_b32 s9, s37, 4
	s_add_i32 s14, s8, 0x28000
	buffer_load_dwordx4 v27, s[4:7], 0 offen lds
	s_mov_b32 m0, s9
	v_add_u32_e32 v29, s14, v4
	s_lshl_b32 s14, s38, 4
	s_add_i32 s8, s8, 0x3c000
	buffer_load_dwordx4 v28, s[4:7], 0 offen lds
	s_mov_b32 m0, s14
	v_add_u32_e32 v30, s8, v4
	s_lshl_b32 s8, s39, 4
	buffer_load_dwordx4 v29, s[4:7], 0 offen lds
	s_mov_b32 m0, s8
	v_or_b32_e32 v2, 0x100, v27
	buffer_load_dwordx4 v30, s[4:7], 0 offen lds
	s_add_i32 m0, s16, 0x4000
	v_mov_b32_e32 v10, 0
	buffer_load_dwordx4 v2, s[4:7], 0 offen lds
	v_or_b32_e32 v2, 0x100, v28
	s_add_i32 m0, s9, 0x4000
	v_lshlrev_b32_e32 v24, 8, v18
	buffer_load_dwordx4 v2, s[4:7], 0 offen lds
	v_or_b32_e32 v2, 0x100, v29
	s_add_i32 m0, s14, 0x4000
	s_or_b32 s17, s33, 0x3000
	buffer_load_dwordx4 v2, s[4:7], 0 offen lds
	v_or_b32_e32 v2, 0x100, v30
	s_add_i32 m0, s8, 0x4000
	v_or_b32_e32 v35, v22, v23
	buffer_load_dwordx4 v2, s[4:7], 0 offen lds
	v_or_b32_e32 v2, 0x200, v27
	s_add_i32 m0, s16, 0x8000
	s_mov_b32 s18, 0xcccccccd
	buffer_load_dwordx4 v2, s[4:7], 0 offen lds
	v_or_b32_e32 v2, 0x200, v28
	s_add_i32 m0, s9, 0x8000
	v_mov_b32_e32 v11, v10
	buffer_load_dwordx4 v2, s[4:7], 0 offen lds
	v_or_b32_e32 v2, 0x200, v29
	s_add_i32 m0, s14, 0x8000
	v_mov_b32_e32 v12, v10
	buffer_load_dwordx4 v2, s[4:7], 0 offen lds
	v_or_b32_e32 v2, 0x200, v30
	s_add_i32 m0, s8, 0x8000
	v_mov_b32_e32 v13, v10
	buffer_load_dwordx4 v2, s[4:7], 0 offen lds
	v_or_b32_e32 v2, 0x300, v27
	s_add_i32 m0, s16, 0xc000
	v_mov_b32_e32 v6, v10
	buffer_load_dwordx4 v2, s[4:7], 0 offen lds
	v_or_b32_e32 v2, 0x300, v28
	s_add_i32 m0, s9, 0xc000
	v_mov_b32_e32 v7, v10
	buffer_load_dwordx4 v2, s[4:7], 0 offen lds
	v_or_b32_e32 v2, 0x300, v29
	s_add_i32 m0, s14, 0xc000
	v_mov_b32_e32 v8, v10
	buffer_load_dwordx4 v2, s[4:7], 0 offen lds
	v_or_b32_e32 v2, 0x300, v30
	s_add_i32 m0, s8, 0xc000
	v_mov_b32_e32 v9, v10
	buffer_load_dwordx4 v2, s[4:7], 0 offen lds
	v_add_u32_e32 v2, 0x400, v27
	s_add_i32 m0, s16, 0x10000
	v_mov_b32_e32 v3, v10
	buffer_load_dwordx4 v2, s[4:7], 0 offen lds
	v_add_u32_e32 v2, 0x400, v28
	s_add_i32 m0, s9, 0x10000
	v_mov_b32_e32 v4, v10
	buffer_load_dwordx4 v2, s[4:7], 0 offen lds
	v_add_u32_e32 v2, 0x400, v29
	s_add_i32 m0, s14, 0x10000
	s_add_i32 s14, s33, 0x4000
	buffer_load_dwordx4 v2, s[4:7], 0 offen lds
	v_add_u32_e32 v2, 0x400, v30
	s_add_i32 m0, s8, 0x10000
	s_bfe_u32 s8, s35, 0x10005
	buffer_load_dwordx4 v2, s[4:7], 0 offen lds
	v_bitop3_b32 v2, v19, v18, 3 bitop3:0x6c
	v_lshlrev_b32_e32 v31, 2, v2
	v_bitop3_b32 v2, v1, v18, 4 bitop3:0x36
	v_lshlrev_b32_e32 v32, 2, v2
	v_mul_u32_u24_e32 v2, 0xa0, v18
	v_or_b32_e32 v21, 0x18000, v2
	s_mul_i32 s9, s8, 0xa0
	v_bitop3_b32 v2, v1, v18, 8 bitop3:0x36
	s_or_b32 s9, s9, 0x1a800
	v_lshlrev_b32_e32 v25, 2, v2
	v_bitop3_b32 v2, v19, v18, 12 bitop3:0x36
	v_or_b32_e32 v33, v21, v1
	v_or_b32_e32 v34, s9, v1
	v_lshlrev_b32_e32 v26, 2, v2
	v_mov_b32_e32 v2, v10
	v_mov_b32_e32 v5, v10
	v_mov_b32_e32 v14, v10
	v_mov_b32_e32 v15, v10
	v_mov_b32_e32 v16, v10
	v_mov_b32_e32 v17, v10
.LBB0_1:
	s_mul_i32 s20, s34, 3
	s_add_i32 s19, s20, 2
	s_lshl_b32 s15, s19, 12
	s_add_i32 s15, s15, s33
	s_lshr_b32 s15, s15, 2
	v_or_b32_e32 v36, s15, v35
	v_lshlrev_b32_e32 v36, 2, v36
	v_or_b32_e32 v37, 0x400, v36
	s_waitcnt vmcnt(16)
	s_barrier
	buffer_load_dwordx4 v[82:85], v36, s[0:3], 0 offen
	buffer_load_dwordx4 v[86:89], v37, s[0:3], 0 offen
	v_or_b32_e32 v37, 0x800, v36
	v_or_b32_e32 v36, 0xc00, v36
	buffer_load_dwordx4 v[74:77], v37, s[0:3], 0 offen
	buffer_load_dwordx4 v[78:81], v36, s[0:3], 0 offen
	s_mul_i32 s15, s34, 0x201
	s_bfe_u32 s15, s15, 0x6000a
	s_mul_i32 s15, s15, 6
	s_sub_i32 s15, s20, s15
	s_and_b32 s15, s15, 0xff
	v_lshl_or_b32 v39, s15, 14, v24
	s_mul_i32 s15, s34, 6
	v_add_u32_e32 v36, s15, v18
	v_add_u32_e32 v37, 16, v36
	v_mul_hi_u32 v38, v37, s18
	v_lshrrev_b32_e32 v38, 5, v38
	v_mul_lo_u32 v38, v38, 40
	v_sub_u32_e32 v37, v37, v38
	v_lshl_add_u32 v91, v37, 2, v33
	v_add_u32_e32 v37, 32, v36
	v_mul_hi_u32 v38, v37, s18
	v_lshrrev_b32_e32 v38, 5, v38
	v_mul_lo_u32 v38, v38, 40
	v_sub_u32_e32 v37, v37, v38
	v_add_u32_e32 v94, 1, v36
	v_lshl_add_u32 v92, v37, 2, v33
	v_add_u32_e32 v37, 8, v36
	v_lshlrev_b32_e32 v95, 2, v94
	v_cmp_ne_u32_e32 vcc, 40, v94
	v_mul_hi_u32 v38, v37, s18
	v_lshrrev_b32_e32 v38, 5, v38
	v_cndmask_b32_e32 v94, 0, v95, vcc
	v_add_u32_e32 v95, 17, v36
	v_mul_hi_u32 v96, v95, s18
	v_mul_lo_u32 v38, v38, 40
	v_lshrrev_b32_e32 v96, 5, v96
	v_sub_u32_e32 v37, v37, v38
	s_or_b32 s15, s15, s8
	v_mul_lo_u32 v96, v96, 40
	v_lshl_add_u32 v93, v37, 2, v33
	v_lshl_add_u32 v37, s15, 2, v34
	v_sub_u32_e32 v95, v95, v96
	v_add_u32_e32 v96, 33, v36
	s_add_i32 s15, s20, 5
	v_mul_hi_u32 v97, v96, s18
	s_and_b32 s21, s15, 0xff
	v_lshrrev_b32_e32 v97, 5, v97
	s_mulk_i32 s21, 0xab
	v_mul_lo_u32 v97, v97, 40
	s_lshr_b32 s21, s21, 10
	v_sub_u32_e32 v96, v96, v97
	v_add_u32_e32 v97, 9, v36
	s_mul_i32 s21, s21, 6
	v_mul_hi_u32 v98, v97, s18
	s_sub_i32 s21, s15, s21
	v_lshrrev_b32_e32 v98, 5, v98
	s_and_b32 s21, s21, 0xff
	v_mul_lo_u32 v98, v98, 40
	s_lshl_b32 s21, s21, 14
	v_sub_u32_e32 v97, v97, v98
	s_lshl_b32 s15, s15, 8
	s_add_i32 s21, s21, s16
	v_lshl_add_u32 v40, v31, 2, v39
	v_lshl_add_u32 v90, v36, 2, v33
	v_lshl_add_u32 v38, v25, 2, v39
	v_add_u32_e32 v94, v33, v94
	v_lshl_add_u32 v95, v95, 2, v33
	v_lshl_add_u32 v96, v96, 2, v33
	v_lshl_add_u32 v97, v97, 2, v33
	v_add_u32_e32 v100, s15, v27
	s_mov_b32 m0, s21
	s_add_i32 s22, s21, 0x1000
	v_lshl_add_u32 v41, v32, 2, v39
	ds_read_b128 v[102:105], v40
	ds_read_b128 v[110:113], v40 offset:4096
	ds_read_b128 v[106:109], v41
	ds_read_b128 v[114:117], v41 offset:4096
	ds_read_b128 v[118:121], v40 offset:8192
	ds_read_b128 v[126:129], v40 offset:12288
	ds_read_b128 v[122:125], v41 offset:8192
	ds_read_b128 v[130:133], v41 offset:12288
	v_lshl_add_u32 v39, v26, 2, v39
	ds_read_b128 v[134:137], v38
	ds_read_b128 v[142:145], v38 offset:4096
	ds_read_b128 v[138:141], v39
	ds_read_b128 v[146:149], v39 offset:4096
	ds_read_b128 v[150:153], v38 offset:8192
	ds_read_b128 v[158:161], v38 offset:12288
	ds_read_b128 v[154:157], v39 offset:8192
	ds_read_b128 v[162:165], v39 offset:12288
	ds_read_u8 v94, v94
	ds_read_u8 v95, v95 offset:2560
	ds_read_u8 v96, v96 offset:5120
	ds_read_u8 v97, v97 offset:7680
	ds_read_u8 v90, v90
	ds_read_u8 v91, v91 offset:2560
	ds_read_u8 v92, v92 offset:5120
	ds_read_u8 v93, v93 offset:7680
	ds_read_u8 v98, v37
	ds_read_u8 v99, v37 offset:4
	buffer_load_dwordx4 v100, s[4:7], 0 offen lds
	v_add_u32_e32 v100, s15, v28
	s_mov_b32 m0, s22
	s_add_i32 s22, s21, 0x2000
	buffer_load_dwordx4 v100, s[4:7], 0 offen lds
	v_add_u32_e32 v100, s15, v29
	s_mov_b32 m0, s22
	s_nop 0
	buffer_load_dwordx4 v100, s[4:7], 0 offen lds
	v_add_u32_e32 v100, s15, v30
	s_add_i32 s15, s21, 0x3000
	s_mov_b32 m0, s15
	s_nop 0
	buffer_load_dwordx4 v100, s[4:7], 0 offen lds
	s_waitcnt vmcnt(22) lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[102:109], v[66:73], v[10:13], v90, v98 op_sel_hi:[0,0,0]
	s_mul_i32 s21, s34, 0x3000
	s_add_i32 s15, s17, s21
	s_lshr_b32 s15, s15, 2
	v_or_b32_e32 v90, s15, v35
	s_waitcnt vmcnt(20) lgkmcnt(0)
	s_barrier
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[110:117], v[66:73], v[6:9], v91, v98 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[2:5], v[118:125], v[66:73], v[2:5], v92, v98 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[14:17], v[126:133], v[66:73], v[14:17], v93, v98 op_sel_hi:[0,0,0]
	v_lshlrev_b32_e32 v66, 2, v90
	v_or_b32_e32 v70, 0x400, v66
	v_or_b32_e32 v90, 0x800, v66
	v_or_b32_e32 v91, 0xc00, v66
	buffer_load_dwordx4 v[66:69], v66, s[0:3], 0 offen
	s_nop 0
	buffer_load_dwordx4 v[70:73], v70, s[0:3], 0 offen
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[134:141], v[58:65], v[10:13], v94, v99 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[142:149], v[58:65], v[6:9], v95, v99 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[2:5], v[150:157], v[58:65], v[2:5], v96, v99 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[14:17], v[158:165], v[58:65], v[14:17], v97, v99 op_sel_hi:[0,0,0]
	buffer_load_dwordx4 v[58:61], v90, s[0:3], 0 offen
	buffer_load_dwordx4 v[62:65], v91, s[0:3], 0 offen
	v_add_u32_e32 v90, 2, v36
	v_mul_hi_u32 v91, v90, s18
	v_lshrrev_b32_e32 v91, 5, v91
	v_mul_lo_u32 v91, v91, 40
	v_sub_u32_e32 v90, v90, v91
	v_add_u32_e32 v91, 18, v36
	v_mul_hi_u32 v92, v91, s18
	v_lshrrev_b32_e32 v92, 5, v92
	v_mul_lo_u32 v92, v92, 40
	v_add_u32_e32 v96, 3, v36
	v_sub_u32_e32 v91, v91, v92
	v_add_u32_e32 v92, 34, v36
	v_mul_hi_u32 v97, v96, s18
	v_mul_hi_u32 v93, v92, s18
	v_lshrrev_b32_e32 v97, 5, v97
	v_lshrrev_b32_e32 v93, 5, v93
	v_mul_lo_u32 v97, v97, 40
	v_mul_lo_u32 v93, v93, 40
	v_sub_u32_e32 v96, v96, v97
	v_add_u32_e32 v97, 19, v36
	v_sub_u32_e32 v92, v92, v93
	v_add_u32_e32 v93, 10, v36
	v_mul_hi_u32 v98, v97, s18
	v_mul_hi_u32 v94, v93, s18
	v_lshrrev_b32_e32 v98, 5, v98
	v_lshrrev_b32_e32 v94, 5, v94
	s_lshl_b32 s15, s8, 2
	s_lshl_b32 s22, s19, 3
	v_mul_lo_u32 v98, v98, 40
	v_mul_lo_u32 v94, v94, 40
	s_or_b32 s22, s22, s15
	v_sub_u32_e32 v97, v97, v98
	v_add_u32_e32 v98, 35, v36
	s_add_i32 s20, s20, 6
	v_sub_u32_e32 v93, v93, v94
	v_add_u32_e32 v94, s22, v34
	v_mul_hi_u32 v99, v98, s18
	s_and_b32 s22, s20, 0xff
	v_lshrrev_b32_e32 v99, 5, v99
	s_mulk_i32 s22, 0xab
	v_mul_lo_u32 v99, v99, 40
	s_lshr_b32 s22, s22, 10
	v_sub_u32_e32 v98, v98, v99
	v_add_u32_e32 v99, 11, v36
	s_mul_i32 s22, s22, 6
	v_mul_hi_u32 v100, v99, s18
	s_sub_i32 s22, s20, s22
	v_lshrrev_b32_e32 v100, 5, v100
	s_and_b32 s22, s22, 0xff
	v_mul_lo_u32 v100, v100, 40
	s_lshl_b32 s22, s22, 14
	v_sub_u32_e32 v99, v99, v100
	s_lshl_b32 s23, s20, 8
	s_add_i32 s20, s22, s16
	v_lshl_add_u32 v90, v90, 2, v33
	v_lshl_add_u32 v91, v91, 2, v33
	v_lshl_add_u32 v92, v92, 2, v33
	v_lshl_add_u32 v93, v93, 2, v33
	v_add_u32_e32 v95, -8, v94
	v_lshl_add_u32 v96, v96, 2, v33
	v_lshl_add_u32 v97, v97, 2, v33
	v_lshl_add_u32 v98, v98, 2, v33
	v_lshl_add_u32 v99, v99, 2, v33
	v_add_u32_e32 v101, s23, v27
	s_mov_b32 m0, s20
	s_add_i32 s22, s20, 0x1000
	ds_read_b128 v[102:105], v40 offset:16384
	ds_read_b128 v[110:113], v40 offset:20480
	ds_read_b128 v[106:109], v41 offset:16384
	ds_read_b128 v[114:117], v41 offset:20480
	ds_read_b128 v[118:121], v40 offset:24576
	ds_read_b128 v[126:129], v40 offset:28672
	ds_read_b128 v[122:125], v41 offset:24576
	ds_read_b128 v[130:133], v41 offset:28672
	ds_read_b128 v[134:137], v38 offset:20480
	ds_read_b128 v[142:145], v38 offset:24576
	ds_read_b128 v[138:141], v39 offset:20480
	ds_read_b128 v[146:149], v39 offset:24576
	ds_read_b128 v[154:157], v39 offset:16384
	ds_read_b128 v[158:161], v38 offset:28672
	ds_read_u8 v90, v90
	ds_read_u8 v91, v91 offset:2560
	ds_read_u8 v92, v92 offset:5120
	ds_read_b128 v[162:165], v39 offset:28672
	ds_read_u8 v93, v93 offset:7680
	ds_read_u8 v95, v95
	ds_read_u8 v96, v96
	ds_read_u8 v97, v97 offset:2560
	ds_read_u8 v98, v98 offset:5120
	ds_read_u8 v99, v99 offset:7680
	ds_read_b128 v[150:153], v38 offset:16384
	ds_read_u8 v100, v37 offset:12
	buffer_load_dwordx4 v101, s[4:7], 0 offen lds
	v_add_u32_e32 v101, s23, v28
	s_mov_b32 m0, s22
	s_add_i32 s22, s20, 0x2000
	buffer_load_dwordx4 v101, s[4:7], 0 offen lds
	v_add_u32_e32 v101, s23, v29
	s_mov_b32 m0, s22
	s_add_i32 s22, s20, 0x3000
	buffer_load_dwordx4 v101, s[4:7], 0 offen lds
	v_add_u32_e32 v101, s23, v30
	s_mov_b32 m0, s22
	s_nop 0
	buffer_load_dwordx4 v101, s[4:7], 0 offen lds
	s_waitcnt vmcnt(22) lgkmcnt(6)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[102:109], v[50:57], v[10:13], v90, v95 op_sel_hi:[0,0,0]
	s_add_i32 s21, s14, s21
	s_lshr_b32 s21, s21, 2
	v_or_b32_e32 v90, s21, v35
	s_waitcnt vmcnt(24) lgkmcnt(0)
	s_barrier
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[110:117], v[50:57], v[6:9], v91, v95 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[2:5], v[118:125], v[50:57], v[2:5], v92, v95 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[14:17], v[126:133], v[50:57], v[14:17], v93, v95 op_sel_hi:[0,0,0]
	v_lshlrev_b32_e32 v50, 2, v90
	v_or_b32_e32 v54, 0x400, v50
	v_or_b32_e32 v90, 0x800, v50
	v_or_b32_e32 v91, 0xc00, v50
	buffer_load_dwordx4 v[50:53], v50, s[0:3], 0 offen
	s_nop 0
	buffer_load_dwordx4 v[54:57], v54, s[0:3], 0 offen
	s_waitcnt vmcnt(22)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[150:157], v[42:49], v[10:13], v96, v100 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[134:141], v[42:49], v[6:9], v97, v100 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[2:5], v[142:149], v[42:49], v[2:5], v98, v100 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[14:17], v[158:165], v[42:49], v[14:17], v99, v100 op_sel_hi:[0,0,0]
	buffer_load_dwordx4 v[42:45], v90, s[0:3], 0 offen
	buffer_load_dwordx4 v[46:49], v91, s[0:3], 0 offen
	ds_read_b128 v[96:99], v40 offset:32768
	ds_read_b128 v[104:107], v40 offset:36864
	ds_read_b128 v[100:103], v41 offset:32768
	ds_read_b128 v[108:111], v41 offset:36864
	ds_read_b128 v[112:115], v40 offset:40960
	ds_read_b128 v[120:123], v40 offset:45056
	ds_read_b128 v[116:119], v41 offset:40960
	ds_read_b128 v[124:127], v41 offset:45056
	v_add_u32_e32 v40, 4, v36
	v_mul_hi_u32 v41, v40, s18
	v_lshrrev_b32_e32 v41, 5, v41
	v_mul_lo_u32 v41, v41, 40
	v_sub_u32_e32 v40, v40, v41
	v_add_u32_e32 v41, 20, v36
	v_mul_hi_u32 v90, v41, s18
	v_lshrrev_b32_e32 v90, 5, v90
	v_mul_lo_u32 v90, v90, 40
	v_sub_u32_e32 v41, v41, v90
	v_add_u32_e32 v90, 36, v36
	v_mul_hi_u32 v91, v90, s18
	v_lshrrev_b32_e32 v91, 5, v91
	v_mul_lo_u32 v91, v91, 40
	v_sub_u32_e32 v90, v90, v91
	v_add_u32_e32 v91, 12, v36
	v_mul_hi_u32 v92, v91, s18
	v_lshrrev_b32_e32 v92, 5, v92
	v_lshl_add_u32 v40, v40, 2, v33
	v_lshl_add_u32 v41, v41, 2, v33
	v_mul_lo_u32 v92, v92, 40
	v_sub_u32_e32 v91, v91, v92
	ds_read_b128 v[128:131], v38 offset:36864
	ds_read_b128 v[136:139], v38 offset:40960
	ds_read_b128 v[132:135], v39 offset:36864
	ds_read_b128 v[140:143], v39 offset:40960
	ds_read_b128 v[148:151], v39 offset:32768
	ds_read_b128 v[152:155], v38 offset:45056
	ds_read_u8 v40, v40
	ds_read_u8 v41, v41 offset:2560
	ds_read_u8 v92, v94
	ds_read_b128 v[156:159], v39 offset:45056
	v_add_u32_e32 v39, 5, v36
	v_mul_hi_u32 v93, v39, s18
	v_lshrrev_b32_e32 v93, 5, v93
	v_mul_lo_u32 v93, v93, 40
	v_sub_u32_e32 v39, v39, v93
	v_add_u32_e32 v93, 21, v36
	v_mul_hi_u32 v94, v93, s18
	v_lshrrev_b32_e32 v94, 5, v94
	v_mul_lo_u32 v94, v94, 40
	v_sub_u32_e32 v93, v93, v94
	v_add_u32_e32 v94, 37, v36
	v_mul_hi_u32 v95, v94, s18
	v_lshrrev_b32_e32 v95, 5, v95
	v_mul_lo_u32 v95, v95, 40
	v_add_u32_e32 v36, 13, v36
	v_sub_u32_e32 v94, v94, v95
	v_mul_hi_u32 v95, v36, s18
	v_lshrrev_b32_e32 v95, 5, v95
	v_mul_lo_u32 v95, v95, 40
	v_sub_u32_e32 v36, v36, v95
	s_lshl_b32 s19, s19, 8
	v_lshl_add_u32 v90, v90, 2, v33
	v_lshl_add_u32 v91, v91, 2, v33
	v_lshl_add_u32 v39, v39, 2, v33
	v_lshl_add_u32 v93, v93, 2, v33
	v_lshl_add_u32 v94, v94, 2, v33
	v_lshl_add_u32 v36, v36, 2, v33
	s_addk_i32 s19, 0x500
	s_add_i32 s21, s20, 0x4000
	ds_read_u8 v90, v90 offset:5120
	ds_read_u8 v91, v91 offset:7680
	ds_read_u8 v39, v39
	ds_read_u8 v93, v93 offset:2560
	ds_read_u8 v94, v94 offset:5120
	ds_read_u8 v36, v36 offset:7680
	ds_read_b128 v[144:147], v38 offset:32768
	ds_read_u8 v37, v37 offset:20
	v_add_u32_e32 v38, s19, v27
	s_mov_b32 m0, s21
	s_add_i32 s21, s20, 0x5000
	buffer_load_dwordx4 v38, s[4:7], 0 offen lds
	v_add_u32_e32 v38, s19, v28
	s_mov_b32 m0, s21
	s_add_i32 s21, s20, 0x6000
	buffer_load_dwordx4 v38, s[4:7], 0 offen lds
	v_add_u32_e32 v38, s19, v29
	s_mov_b32 m0, s21
	s_nop 0
	buffer_load_dwordx4 v38, s[4:7], 0 offen lds
	v_add_u32_e32 v38, s19, v30
	s_add_i32 s19, s20, 0x7000
	s_mov_b32 m0, s19
	s_nop 0
	buffer_load_dwordx4 v38, s[4:7], 0 offen lds
	s_waitcnt vmcnt(22) lgkmcnt(9)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[96:103], v[82:89], v[10:13], v40, v92 op_sel_hi:[0,0,0]
	s_add_i32 s34, s34, 1
	s_cmp_lg_u32 s34, 5
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[104:111], v[82:89], v[6:9], v41, v92 op_sel_hi:[0,0,0]
	s_waitcnt lgkmcnt(7)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[2:5], v[112:119], v[82:89], v[2:5], v90, v92 op_sel_hi:[0,0,0]
	s_waitcnt lgkmcnt(6)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[14:17], v[120:127], v[82:89], v[14:17], v91, v92 op_sel_hi:[0,0,0]
	s_waitcnt vmcnt(20) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[144:151], v[74:81], v[10:13], v39, v37 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[128:135], v[74:81], v[6:9], v93, v37 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[2:5], v[136:143], v[74:81], v[2:5], v94, v37 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[14:17], v[152:159], v[74:81], v[14:17], v36, v37 op_sel_hi:[0,0,0]
	s_cbranch_scc1 .LBB0_1
	s_add_i32 s4, s14, 0xd000
	s_lshr_b32 s4, s4, 2
	v_or3_b32 v27, v23, s4, v22
	v_lshlrev_b32_e32 v27, 2, v27
	v_or_b32_e32 v28, 0x400, v27
	s_barrier
	buffer_load_dwordx4 v[74:77], v27, s[0:3], 0 offen
	buffer_load_dwordx4 v[78:81], v28, s[0:3], 0 offen
	v_or_b32_e32 v28, 0x800, v27
	v_or_b32_e32 v27, 0xc00, v27
	buffer_load_dwordx4 v[34:37], v28, s[0:3], 0 offen
	buffer_load_dwordx4 v[38:41], v27, s[0:3], 0 offen
	v_lshl_add_u32 v28, v31, 2, v24
	v_cmp_gt_u32_e32 vcc, 10, v18
	v_lshl_add_u32 v29, v32, 2, v24
	ds_read_b128 v[82:85], v28 offset:49152
	ds_read_b128 v[90:93], v28 offset:53248
	ds_read_b128 v[86:89], v29 offset:49152
	ds_read_b128 v[94:97], v29 offset:53248
	v_cndmask_b32_e64 v27, -10, 30, vcc
	v_add_lshl_u32 v27, v18, v27, 2
	v_add3_u32 v31, v21, v27, v1
	s_add_i32 s4, s9, s15
	v_add3_u32 v27, v21, v23, v1
	v_add_u32_e32 v30, s4, v1
	ds_read_u8 v31, v31
	ds_read_u8 v32, v30 offset:120
	ds_read_u8 v33, v27 offset:2584
	ds_read_u8 v98, v30 offset:124
	ds_read_u8 v99, v27 offset:5212
	ds_read_u8 v100, v27 offset:2588
	ds_read_b128 v[102:105], v28 offset:57344
	ds_read_b128 v[106:109], v29 offset:57344
	v_cmp_gt_u32_e32 vcc, 2, v18
	s_waitcnt vmcnt(18) lgkmcnt(6)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[82:89], v[66:73], v[10:13], v31, v32 op_sel_hi:[0,0,0]
	s_add_i32 s4, s14, 0xe000
	v_cndmask_b32_e64 v31, -2, 38, vcc
	v_add_lshl_u32 v31, v18, v31, 2
	v_cmp_gt_u32_e32 vcc, 9, v18
	s_lshr_b32 s4, s4, 2
	s_waitcnt lgkmcnt(5)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[82:85], v[90:97], v[66:73], v[6:9], v33, v32 op_sel_hi:[0,0,0]
	s_nop 6
	v_add3_u32 v8, v21, v31, v1
	ds_read_u8 v9, v27 offset:5208
	ds_read_u8 v31, v8 offset:7680
	ds_read_b128 v[90:93], v28 offset:61440
	ds_read_b128 v[94:97], v29 offset:61440
	s_waitcnt lgkmcnt(3)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[86:89], v[102:109], v[66:73], v[2:5], v9, v32 op_sel_hi:[0,0,0]
	v_lshl_add_u32 v7, v26, 2, v24
	v_lshl_add_u32 v6, v25, 2, v24
	ds_read_b128 v[102:105], v6 offset:49152
	ds_read_b128 v[110:113], v6 offset:53248
	ds_read_b128 v[106:109], v7 offset:49152
	ds_read_b128 v[114:117], v7 offset:53248
	s_nop 0
	v_cndmask_b32_e64 v2, -9, 31, vcc
	v_add_lshl_u32 v2, v18, v2, 2
	v_add3_u32 v2, v21, v2, v1
	ds_read_u8 v3, v2
	s_waitcnt lgkmcnt(5)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[90:93], v[90:97], v[66:73], v[14:17], v31, v32 op_sel_hi:[0,0,0]
	v_mov_b32_e32 v4, 0x9c
	v_cmp_ne_u32_e32 vcc, 0, v18
	s_nop 4
	ds_read_b128 v[14:17], v7 offset:57344
	v_add_u32_e32 v2, -4, v23
	s_waitcnt vmcnt(16) lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[94:97], v[102:109], v[58:65], v[10:13], v3, v98 op_sel_hi:[0,0,0]
	v_or3_b32 v3, v23, s4, v22
	v_cndmask_b32_e32 v2, v4, v2, vcc
	v_lshlrev_b32_e32 v3, 2, v3
	v_add3_u32 v2, v21, v2, v1
	v_or_b32_e32 v5, 0x400, v3
	ds_read_u8 v4, v2 offset:7680
	v_mfma_scale_f32_16x16x128_f8f6f4 v[82:85], v[110:117], v[58:65], v[82:85], v100, v98 op_sel_hi:[0,0,0]
	ds_read_b128 v[10:13], v6 offset:57344
	ds_read_b128 v[100:103], v6 offset:61440
	ds_read_b128 v[104:107], v7 offset:61440
	s_waitcnt lgkmcnt(0)
	s_barrier
	v_mfma_scale_f32_16x16x128_f8f6f4 v[86:89], v[10:17], v[58:65], v[86:89], v99, v98 op_sel_hi:[0,0,0]
	buffer_load_dwordx4 v[10:13], v3, s[0:3], 0 offen
	buffer_load_dwordx4 v[14:17], v5, s[0:3], 0 offen
	v_or_b32_e32 v5, 0x800, v3
	v_or_b32_e32 v3, 0xc00, v3
	buffer_load_dwordx4 v[66:69], v5, s[0:3], 0 offen
	buffer_load_dwordx4 v[70:73], v3, s[0:3], 0 offen
	v_mfma_scale_f32_16x16x128_f8f6f4 v[58:61], v[100:107], v[58:65], v[90:93], v4, v98 op_sel_hi:[0,0,0]
	v_or_b32_e32 v3, 0x10000, v28
	v_or_b32_e32 v4, 0x10000, v29
	ds_read_b128 v[98:101], v3
	ds_read_b128 v[102:105], v4
	v_add_u32_e32 v3, 0x11000, v28
	v_add_u32_e32 v4, 0x11000, v29
	ds_read_b128 v[106:109], v3
	ds_read_b128 v[110:113], v4
	v_or_b32_e32 v3, 0x12000, v28
	v_or_b32_e32 v4, 0x12000, v29
	ds_read_b128 v[114:117], v3
	ds_read_b128 v[118:121], v4
	v_or_b32_e32 v4, 32, v18
	v_add_u32_e32 v5, -8, v18
	v_cmp_gt_u32_e32 vcc, 40, v4
	v_add_u32_e32 v3, 0x13000, v28
	v_add_u32_e32 v9, 0x13000, v29
	v_cndmask_b32_e32 v4, v5, v4, vcc
	v_lshlrev_b32_e32 v4, 2, v4
	v_add3_u32 v4, v21, v4, v1
	ds_read_u8 v4, v4
	ds_read_u8 v5, v30 offset:128
	s_waitcnt vmcnt(14) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[62:65], v[98:105], v[50:57], v[94:97], v4, v5 op_sel_hi:[0,0,0]
	ds_read_b128 v[98:101], v3
	ds_read_b128 v[102:105], v9
	ds_read_u8 v3, v27 offset:2592
	ds_read_u8 v4, v27 offset:5216
	ds_read_u8 v9, v27 offset:7680
	ds_read_u8 v25, v27 offset:7684
	ds_read_u8 v26, v27 offset:2596
	v_add_u32_e32 v31, 0x11000, v6
	v_cmp_gt_u32_e32 vcc, 7, v18
	s_movk_i32 s4, 0x67
	v_or_b32_e32 v24, 0x10000, v6
	ds_read_b128 v[90:93], v24
	ds_read_u8 v24, v30 offset:132
	s_add_i32 s14, s14, 0xf000
	s_waitcnt lgkmcnt(6)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[82:85], v[106:113], v[50:57], v[82:85], v3, v5 op_sel_hi:[0,0,0]
	v_or_b32_e32 v3, 0x10000, v7
	ds_read_b128 v[94:97], v3
	ds_read_b128 v[106:109], v31
	v_cndmask_b32_e64 v31, -7, 33, vcc
	v_add_u32_e32 v3, 0x11000, v7
	ds_read_b128 v[110:113], v3
	v_or_b32_e32 v3, 0x12000, v6
	s_lshr_b32 s5, s14, 2
	s_waitcnt lgkmcnt(8)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[86:89], v[114:121], v[50:57], v[86:89], v4, v5 op_sel_hi:[0,0,0]
	v_add_lshl_u32 v4, v18, v31, 2
	v_mov_b32_e32 v31, 0x1a27
	v_mad_legacy_u16 v31, v18, s4, v31
	v_add3_u32 v4, v21, v4, v1
	v_lshrrev_b16_e32 v31, 12, v31
	ds_read_u8 v4, v4
	s_waitcnt lgkmcnt(8)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[50:53], v[98:105], v[50:57], v[58:61], v9, v5 op_sel_hi:[0,0,0]
	v_mul_lo_u16_e32 v5, 40, v31
	v_sub_u16_e32 v5, v18, v5
	v_add_u16_e32 v5, 0x41, v5
	v_mov_b32_e32 v9, 2
	v_lshlrev_b32_sdwa v5, v9, v5 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
	v_add3_u32 v5, v21, v5, v1
	ds_read_u8 v5, v5 offset:5120
	s_waitcnt vmcnt(12) lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[54:57], v[90:97], v[42:49], v[62:65], v4, v24 op_sel_hi:[0,0,0]
	ds_read_b128 v[90:93], v3
	v_or_b32_e32 v3, 0x12000, v7
	ds_read_b128 v[94:97], v3
	v_add_u32_e32 v3, 0x13000, v7
	ds_read_b128 v[102:105], v3
	v_add_u32_e32 v3, 0x13000, v6
	ds_read_b128 v[98:101], v3
	v_or3_b32 v3, v23, s5, v22
	v_lshlrev_b32_e32 v3, 2, v3
	v_or_b32_e32 v4, 0x400, v3
	v_mfma_scale_f32_16x16x128_f8f6f4 v[58:61], v[106:113], v[42:49], v[82:85], v26, v24 op_sel_hi:[0,0,0]
	s_waitcnt lgkmcnt(0)
	s_barrier
	v_mfma_scale_f32_16x16x128_f8f6f4 v[62:65], v[90:97], v[42:49], v[86:89], v5, v24 op_sel_hi:[0,0,0]
	s_nop 3
	buffer_load_dwordx4 v[82:85], v3, s[0:3], 0 offen
	s_nop 1
	buffer_load_dwordx4 v[86:89], v4, s[0:3], 0 offen
	v_or_b32_e32 v4, 0x800, v3
	v_or_b32_e32 v3, 0xc00, v3
	buffer_load_dwordx4 v[90:93], v4, s[0:3], 0 offen
	buffer_load_dwordx4 v[94:97], v3, s[0:3], 0 offen
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[98:105], v[42:49], v[50:53], v25, v24 op_sel_hi:[0,0,0]
	v_cmp_gt_u32_e32 vcc, 6, v18
	v_or_b32_e32 v3, 0x14000, v28
	v_or_b32_e32 v4, 0x14000, v29
	v_cndmask_b32_e64 v5, -6, 34, vcc
	ds_read_b128 v[42:45], v3
	ds_read_b128 v[46:49], v4
	v_add_u32_e32 v3, 0x15000, v28
	v_add_u32_e32 v4, 0x15000, v29
	v_add_lshl_u32 v5, v18, v5, 2
	v_mov_b32_e32 v26, 0x1a8e
	ds_read_b128 v[98:101], v3
	ds_read_b128 v[102:105], v4
	v_or_b32_e32 v3, 0x16000, v28
	v_or_b32_e32 v4, 0x16000, v29
	v_add3_u32 v5, v21, v5, v1
	v_mad_legacy_u16 v26, v18, s4, v26
	ds_read_u8 v5, v5
	ds_read_u8 v31, v30 offset:136
	v_lshrrev_b16_e32 v26, 12, v26
	ds_read_b128 v[114:117], v3
	ds_read_b128 v[118:121], v4
	ds_read_u8 v4, v27 offset:2600
	v_mul_lo_u16_e32 v26, 40, v26
	v_sub_u16_e32 v26, v18, v26
	v_add_u16_e32 v26, 0x42, v26
	v_lshlrev_b32_sdwa v26, v9, v26 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
	v_add_u32_e32 v3, 0x17000, v28
	v_add3_u32 v26, v21, v26, v1
	v_or_b32_e32 v32, 0x14000, v6
	s_waitcnt vmcnt(10) lgkmcnt(3)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[42:45], v[42:49], v[74:81], v[54:57], v5, v31 op_sel_hi:[0,0,0]
	v_add_u32_e32 v5, 0x17000, v29
	v_cmp_gt_u32_e32 vcc, 5, v18
	ds_read_u8 v26, v26 offset:5120
	ds_read_b128 v[106:109], v32
	ds_read_u8 v32, v30 offset:140
	ds_read_u8 v33, v27 offset:7688
	s_nop 0
	ds_read_u8 v54, v27 offset:7692
	ds_read_u8 v55, v27 offset:2604
	s_add_i32 s15, s15, -4
	s_cmp_lg_u32 s8, 0
	s_cselect_b32 s0, s15, 0x9c
	s_waitcnt lgkmcnt(6)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[46:49], v[98:105], v[74:81], v[58:61], v4, v31 op_sel_hi:[0,0,0]
	ds_read_b128 v[98:101], v3
	ds_read_b128 v[102:105], v5
	v_or_b32_e32 v3, 0x14000, v7
	v_add_u32_e32 v4, 0x15000, v6
	ds_read_b128 v[110:113], v3
	s_nop 1
	ds_read_b128 v[56:59], v4
	v_cndmask_b32_e64 v4, -5, 35, vcc
	v_add_lshl_u32 v4, v18, v4, 2
	v_add_u32_e32 v3, 0x15000, v7
	v_add3_u32 v4, v21, v4, v1
	v_mov_b32_e32 v5, 0x1af5
	s_waitcnt lgkmcnt(9)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[50:53], v[114:121], v[74:81], v[62:65], v26, v31 op_sel_hi:[0,0,0]
	ds_read_u8 v4, v4
	v_mad_legacy_u16 v5, v18, s4, v5
	v_lshrrev_b16_e32 v5, 12, v5
	v_mul_lo_u16_e32 v5, 40, v5
	v_sub_u16_e32 v5, v18, v5
	s_nop 1
	ds_read_b128 v[60:63], v3
	v_add_u16_e32 v5, 0x43, v5
	v_lshlrev_b32_sdwa v5, v9, v5 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
	v_add3_u32 v5, v21, v5, v1
	v_or_b32_e32 v3, 0x16000, v6
	s_waitcnt lgkmcnt(4)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[98:105], v[74:81], v[22:25], v33, v31 op_sel_hi:[0,0,0]
	ds_read_u8 v5, v5 offset:5120
	ds_read_b128 v[74:77], v3
	v_or_b32_e32 v3, 0x16000, v7
	ds_read_b128 v[78:81], v3
	v_add_u32_e32 v3, 0x17000, v6
	v_mov_b32_e32 v26, 0x1bc3
	v_mad_legacy_u16 v26, v18, s4, v26
	s_waitcnt vmcnt(8) lgkmcnt(3)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[46:49], v[56:63], v[34:41], v[46:49], v55, v32 op_sel_hi:[0,0,0]
	ds_read_b128 v[56:59], v3
	v_add_u32_e32 v3, 0x17000, v7
	ds_read_b128 v[60:63], v3
	v_lshrrev_b16_e32 v26, 12, v26
	v_cmp_gt_u32_e32 vcc, 4, v18
	v_mul_lo_u16_e32 v26, 40, v26
	v_sub_u16_e32 v26, v18, v26
	v_mfma_scale_f32_16x16x128_f8f6f4 v[42:45], v[106:113], v[34:41], v[42:45], v4, v32 op_sel_hi:[0,0,0]
	v_mov_b32_e32 v4, 0x1b5c
	v_mad_legacy_u16 v4, v18, s4, v4
	v_lshrrev_b16_e32 v4, 12, v4
	v_mul_lo_u16_e32 v4, 40, v4
	v_cndmask_b32_e64 v3, -4, 36, vcc
	v_sub_u16_e32 v4, v18, v4
	v_cmp_gt_u32_e32 vcc, 3, v18
	s_waitcnt lgkmcnt(2)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[50:53], v[74:81], v[34:41], v[50:53], v5, v32 op_sel_hi:[0,0,0]
	s_waitcnt lgkmcnt(0)
	s_barrier
	v_add_u16_e32 v4, 0x44, v4
	v_cndmask_b32_e64 v5, -3, 37, vcc
	v_add_u16_e32 v26, 0x45, v26
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[56:63], v[34:41], v[22:25], v54, v32 op_sel_hi:[0,0,0]
	ds_read_b128 v[32:35], v28
	ds_read_b128 v[56:59], v28 offset:4096
	ds_read_b128 v[36:39], v29
	ds_read_b128 v[60:63], v29 offset:4096
	v_add_lshl_u32 v3, v18, v3, 2
	v_lshlrev_b32_sdwa v4, v9, v4 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
	v_add_lshl_u32 v5, v18, v5, 2
	v_lshlrev_b32_sdwa v26, v9, v26 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
	v_add3_u32 v3, v21, v3, v1
	v_add3_u32 v4, v21, v4, v1
	v_add3_u32 v5, v21, v5, v1
	v_add3_u32 v26, v21, v26, v1
	ds_read_u8 v31, v30 offset:144
	ds_read_u8 v3, v3
	ds_read_u8 v4, v4 offset:5120
	ds_read_u8 v5, v5
	ds_read_u8 v26, v26 offset:5120
	ds_read_u8 v54, v30 offset:148
	s_waitcnt vmcnt(6) lgkmcnt(4)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[32:39], v[10:17], v[42:45], v3, v31 op_sel_hi:[0,0,0]
	ds_read_u8 v3, v27 offset:2608
	ds_read_b128 v[78:81], v29 offset:8192
	s_nop 4
	ds_read_u8 v44, v27 offset:7700
	ds_read_u8 v45, v27 offset:2612
	s_add_i32 s9, s9, s0
	s_sub_i32 s0, s28, s31
	s_min_i32 s2, s0, 64
	s_ashr_i32 s0, s31, 31
	s_add_u32 s1, s31, s10
	s_addc_u32 s0, s0, s29
	s_waitcnt lgkmcnt(3)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[56:63], v[10:17], v[46:49], v3, v31 op_sel_hi:[0,0,0]
	ds_read_b128 v[74:77], v28 offset:8192
	ds_read_b128 v[56:59], v28 offset:12288
	ds_read_b128 v[60:63], v29 offset:12288
	s_mulk_i32 s0, 0x700
	s_mul_hi_u32 s3, s1, 0x700
	s_add_i32 s3, s3, s0
	s_mulk_i32 s1, 0x700
	s_mulk_i32 s2, 0xe00
	s_waitcnt lgkmcnt(2)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[74:81], v[10:17], v[50:53], v4, v31 op_sel_hi:[0,0,0]
	ds_read_u8 v3, v27 offset:7696
	s_nop 5
	ds_read_b128 v[50:53], v7
	s_waitcnt lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[56:63], v[10:17], v[22:25], v3, v31 op_sel_hi:[0,0,0]
	ds_read_b128 v[46:49], v6
	ds_read_b128 v[56:59], v6 offset:4096
	ds_read_b128 v[60:63], v7 offset:4096
	v_mov_b32_e32 v3, 0x1c2a
	v_mad_legacy_u16 v3, v18, s4, v3
	v_lshrrev_b16_e32 v3, 12, v3
	v_mul_lo_u16_e32 v3, 40, v3
	v_sub_u16_e32 v3, v18, v3
	v_add_u16_e32 v3, 0x46, v3
	s_waitcnt vmcnt(4) lgkmcnt(2)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[14:17], v[46:53], v[66:73], v[32:35], v5, v54 op_sel_hi:[0,0,0]
	ds_read_b128 v[50:53], v7 offset:8192
	v_lshlrev_b32_sdwa v3, v9, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
	v_add3_u32 v3, v21, v3, v1
	s_waitcnt lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[56:63], v[66:73], v[36:39], v45, v54 op_sel_hi:[0,0,0]
	ds_read_b128 v[46:49], v6 offset:8192
	ds_read_b128 v[56:59], v6 offset:12288
	ds_read_b128 v[60:63], v7 offset:12288
	s_waitcnt lgkmcnt(0)
	s_barrier
	v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[46:53], v[66:73], v[40:43], v26, v54 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[10:13], v[56:63], v[66:73], v[10:13], v44, v54 op_sel_hi:[0,0,0]
	ds_read_b128 v[36:39], v28 offset:16384
	ds_read_b128 v[44:47], v28 offset:20480
	s_nop 3
	ds_read_b128 v[40:43], v29 offset:16384
	ds_read_b128 v[48:51], v29 offset:20480
	ds_read_b128 v[52:55], v28 offset:24576
	ds_read_b128 v[60:63], v28 offset:28672
	ds_read_b128 v[56:59], v29 offset:24576
	ds_read_b128 v[64:67], v29 offset:28672
	ds_read_u8 v3, v3 offset:5120
	ds_read_u8 v4, v8
	ds_read_u8 v8, v30 offset:152
	ds_read_u8 v5, v27 offset:2616
	ds_read_u8 v26, v27 offset:7708
	ds_read_u8 v28, v27 offset:2620
	v_mov_b32_e32 v29, 0x1c91
	v_mad_legacy_u16 v29, v18, s4, v29
	s_ashr_i32 s4, s30, 31
	s_add_u32 s0, s1, s30
	s_addc_u32 s1, s3, s4
	s_waitcnt vmcnt(2) lgkmcnt(3)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[14:17], v[36:43], v[82:89], v[14:17], v4, v8 op_sel_hi:[0,0,0]
	v_lshrrev_b16_e32 v4, 12, v29
	v_mul_lo_u16_e32 v4, 40, v4
	v_sub_u16_e32 v4, v18, v4
	v_add_u16_e32 v4, 0x47, v4
	v_lshlrev_b32_sdwa v4, v9, v4 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
	v_add3_u32 v4, v21, v4, v1
	ds_read_u8 v9, v27 offset:7704
	ds_read_b128 v[36:39], v7 offset:16384
	s_waitcnt lgkmcnt(4)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[44:51], v[82:89], v[22:25], v5, v8 op_sel_hi:[0,0,0]
	v_add_u32_e32 v5, s9, v1
	ds_read_u8 v21, v4 offset:5120
	ds_read_u8 v29, v5
	ds_read_u8 v30, v2
	s_lshl_b64 s[0:1], s[0:1], 1
	s_add_u32 s0, s0, s12
	s_movk_i32 s4, 0x240
	s_addc_u32 s1, s1, s13
	s_and_b32 s1, s1, 0xffff
	v_mfma_scale_f32_16x16x128_f8f6f4 v[2:5], v[52:59], v[82:89], v[32:35], v3, v8 op_sel_hi:[0,0,0]
	s_nop 6
	ds_read_b128 v[32:35], v6 offset:16384
	ds_read_b128 v[40:43], v6 offset:20480
	ds_read_b128 v[44:47], v7 offset:20480
	s_mov_b32 s3, 0x27000
	s_waitcnt lgkmcnt(7)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[8:11], v[60:67], v[82:89], v[10:13], v9, v8 op_sel_hi:[0,0,0]
	s_waitcnt vmcnt(0) lgkmcnt(2)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[12:15], v[32:39], v[90:97], v[14:17], v30, v29 op_sel_hi:[0,0,0]
	ds_read_b128 v[34:37], v7 offset:24576
	s_waitcnt lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[40:47], v[90:97], v[22:25], v28, v29 op_sel_hi:[0,0,0]
	ds_read_b128 v[30:33], v6 offset:24576
	ds_read_b128 v[38:41], v6 offset:28672
	ds_read_b128 v[42:45], v7 offset:28672
	s_nop 5
	v_cvt_pk_bf16_f32 v13, v13, s0
	v_cvt_pk_bf16_f32 v12, v12, s0
	s_waitcnt lgkmcnt(0)
	s_barrier
	v_mfma_scale_f32_16x16x128_f8f6f4 v[2:5], v[30:37], v[90:97], v[2:5], v21, v29 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[6:9], v[38:45], v[90:97], v[8:11], v26, v29 op_sel_hi:[0,0,0]
	s_nop 10
	v_cvt_pk_bf16_f32 v5, v5, s0
	v_cvt_pk_bf16_f32 v2, v2, s0
	v_cvt_pk_bf16_f32 v4, v4, s0
	v_cvt_pk_bf16_f32 v3, v3, s0
	v_cvt_pk_bf16_f32 v11, v14, s0
	v_or_b32_e32 v14, s11, v18
	v_lshlrev_b32_e32 v14, 1, v14
	v_mad_u32_u24 v1, v1, s4, v14
	v_cvt_pk_bf16_f32 v10, v15, s0
	ds_write_b16 v1, v12
	ds_write_b16 v1, v13 offset:144
	ds_write_b16 v1, v11 offset:288
	ds_write_b16 v1, v10 offset:432
	v_cvt_pk_bf16_f32 v13, v22, s0
	ds_write_b16 v1, v2 offset:4608
	ds_write_b16 v1, v3 offset:4752
	ds_write_b16 v1, v4 offset:4896
	ds_write_b16 v1, v5 offset:5040
	v_cvt_pk_bf16_f32 v5, v6, s0
	v_cvt_pk_bf16_f32 v10, v25, s0
	v_cvt_pk_bf16_f32 v11, v24, s0
	v_cvt_pk_bf16_f32 v12, v23, s0
	ds_write_b16 v1, v13 offset:2304
	ds_write_b16 v1, v12 offset:2448
	ds_write_b16 v1, v11 offset:2592
	ds_write_b16 v1, v10 offset:2736
	v_cvt_pk_bf16_f32 v3, v8, s0
	v_cvt_pk_bf16_f32 v4, v7, s0
	ds_write_b16 v1, v5 offset:6912
	ds_write_b16 v1, v4 offset:7056
	ds_write_b16 v1, v3 offset:7200
	v_lshl_or_b32 v1, v19, 2, 51
	s_movk_i32 s4, 0x90
	v_cvt_pk_bf16_f32 v2, v9, s0
	v_mad_u32_u24 v1, v1, s4, v14
	ds_write_b16 v1, v2
	v_lshrrev_b32_e32 v1, 3, v0
	v_lshlrev_b32_e32 v0, 3, v0
	v_mul_u32_u24_e32 v2, 0x48, v1
	v_and_b32_e32 v0, 56, v0
	v_add_lshl_u32 v2, v2, v0, 1
	s_waitcnt lgkmcnt(0)
	s_barrier
	ds_read_b128 v[4:7], v2
	v_lshrrev_b32_e32 v2, 3, v20
	v_mul_u32_u24_e32 v3, 0x48, v2
	v_mul_u32_u24_e32 v1, 0x700, v1
	v_add_lshl_u32 v3, v3, v0, 1
	v_or_b32_e32 v1, v1, v0
	ds_read_b128 v[8:11], v3
	v_lshlrev_b32_e32 v1, 1, v1
	s_waitcnt lgkmcnt(1)
	buffer_store_dwordx4 v[4:7], v1, s[0:3], 0 offen
	v_mul_u32_u24_e32 v1, 0x700, v2
	v_or_b32_e32 v0, v1, v0
	v_lshlrev_b32_e32 v0, 1, v0
	s_waitcnt lgkmcnt(0)
	buffer_store_dwordx4 v[8:11], v0, s[0:3], 0 offen
	s_endpgm
.Lfunc_end0:
	.size	bmm_a8w8_mxscale_t64x64x256_w1x4_nb6_sk1_b1_s32_32x32_bd2, .Lfunc_end0-bmm_a8w8_mxscale_t64x64x256_w1x4_nb6_sk1_b1_s32_32x32_bd2
	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
	.amdhsa_kernel bmm_a8w8_mxscale_t64x64x256_w1x4_nb6_sk1_b1_s32_32x32_bd2
		.amdhsa_group_segment_fixed_size 109584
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
		.amdhsa_accum_offset 168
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

	.set .Lbmm_a8w8_mxscale_t64x64x256_w1x4_nb6_sk1_b1_s32_32x32_bd2.num_vgpr, 166
	.set .Lbmm_a8w8_mxscale_t64x64x256_w1x4_nb6_sk1_b1_s32_32x32_bd2.num_agpr, 0
	.set .Lbmm_a8w8_mxscale_t64x64x256_w1x4_nb6_sk1_b1_s32_32x32_bd2.numbered_sgpr, 41
	.set .Lbmm_a8w8_mxscale_t64x64x256_w1x4_nb6_sk1_b1_s32_32x32_bd2.num_named_barrier, 0
	.set .Lbmm_a8w8_mxscale_t64x64x256_w1x4_nb6_sk1_b1_s32_32x32_bd2.private_seg_size, 0
	.set .Lbmm_a8w8_mxscale_t64x64x256_w1x4_nb6_sk1_b1_s32_32x32_bd2.uses_vcc, 1
	.set .Lbmm_a8w8_mxscale_t64x64x256_w1x4_nb6_sk1_b1_s32_32x32_bd2.uses_flat_scratch, 0
	.set .Lbmm_a8w8_mxscale_t64x64x256_w1x4_nb6_sk1_b1_s32_32x32_bd2.has_dyn_sized_stack, 0
	.set .Lbmm_a8w8_mxscale_t64x64x256_w1x4_nb6_sk1_b1_s32_32x32_bd2.has_recursion, 0
	.set .Lbmm_a8w8_mxscale_t64x64x256_w1x4_nb6_sk1_b1_s32_32x32_bd2.has_indirect_call, 0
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
    .group_segment_fixed_size: 109584
    .kernarg_segment_align: 8
    .kernarg_segment_size: 320
    .max_flat_workgroup_size: 256
    .name:           bmm_a8w8_mxscale_t64x64x256_w1x4_nb6_sk1_b1_s32_32x32_bd2
    .private_segment_fixed_size: 0
    .reqd_workgroup_size:
      - 256
      - 1
      - 1
    .sgpr_count:     47
    .sgpr_spill_count: 0
    .symbol:         bmm_a8w8_mxscale_t64x64x256_w1x4_nb6_sk1_b1_s32_32x32_bd2.kd
    .uniform_work_group_size: 1
    .uses_dynamic_stack: false
    .vgpr_count:     166
    .vgpr_spill_count: 0
    .wavefront_size: 64
amdhsa.target:   amdgcn-amd-amdhsa-unknown-gfx950
amdhsa.version:
  - 1
  - 2
...

	.end_amdgpu_metadata
