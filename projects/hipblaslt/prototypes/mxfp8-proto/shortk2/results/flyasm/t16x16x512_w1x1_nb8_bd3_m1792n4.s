	.amdgcn_target "amdgcn-amd-amdhsa-unknown-gfx950"
	.amdhsa_code_object_version 6
	.text
	.globl	bmm_a8w8_mxscale_t16x16x512_w1x1_nb8_sk1_b1_s32_32x32_bd3_nt_sps
	.p2align	8
	.type	bmm_a8w8_mxscale_t16x16x512_w1x1_nb8_sk1_b1_s32_32x32_bd3_nt_sps,@function
bmm_a8w8_mxscale_t16x16x512_w1x1_nb8_sk1_b1_s32_32x32_bd3_nt_sps:
	s_load_dwordx8 s[12:19], s[4:5], 0x0
	s_load_dwordx2 s[2:3], s[4:5], 0x20
	s_load_dword s11, s[4:5], 0x38
	s_lshl_b32 s8, s8, 4
	s_lshl_b32 s24, s9, 4
	s_mul_i32 s0, s10, 0x1400
	s_mul_hi_i32 s1, s10, 0x1400
	s_waitcnt lgkmcnt(0)
	s_add_u32 s0, s14, s0
	s_addc_u32 s1, s15, s1
	s_mul_i32 s4, s10, 0x8c0000
	s_mul_hi_i32 s5, s10, 0x8c0000
	s_add_u32 s4, s16, s4
	s_addc_u32 s5, s17, s5
	s_mul_i32 s14, s10, 0xa0
	s_mul_hi_i32 s7, s10, 0xa0
	s_add_u32 s16, s18, s14
	s_addc_u32 s7, s19, s7
	s_mul_i32 s15, s10, 0x2300
	s_mul_hi_i32 s14, s10, 0x2300
	s_add_u32 s20, s2, s15
	s_addc_u32 s2, s3, s14
	s_and_b32 s1, s1, 0xffff
	s_and_b32 s17, s7, 0xffff
	s_and_b32 s21, s2, 0xffff
	s_and_b32 s5, s5, 0xffff
	v_and_b32_e32 v1, 15, v0
	v_lshrrev_b32_e32 v2, 4, v0
	s_cmp_lt_i32 s24, 0
	s_mul_i32 s25, s9, 0x14000
	s_cselect_b64 s[14:15], -1, 0
	s_lshr_b32 s2, s25, 2
	v_lshlrev_b32_e32 v3, 6, v2
	v_lshlrev_b32_e32 v4, 2, v1
	v_or3_b32 v5, v3, s2, v4
	s_mov_b32 s3, 0x27000
	v_lshlrev_b32_e32 v5, 2, v5
	s_mov_b32 s6, 0x8c0000
	s_mov_b32 s7, s3
	v_or_b32_e32 v6, 0x1000, v5
	buffer_load_dwordx4 v[104:107], v5, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[108:111], v5, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[120:123], v5, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[124:127], v5, s[4:7], 0 offen offset:3072 nt
	buffer_load_dwordx4 v[128:131], v6, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[132:135], v6, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[96:99], v6, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[100:103], v6, s[4:7], 0 offen offset:3072 nt
	s_movk_i32 s26, 0x1400
	s_movk_i32 s28, 0xa0
	s_movk_i32 s22, 0x2300
	s_mul_i32 s18, s11, 0xa0
	s_mul_i32 s2, s11, 0x1400
	s_mov_b32 s19, s3
	s_mov_b32 s23, s3
	v_or_b32_e32 v6, 0x2000, v5
	v_or_b32_e32 v5, 0x3000, v5
	buffer_load_dwordx4 v[72:75], v6, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[76:79], v6, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[80:83], v6, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[84:87], v6, s[4:7], 0 offen offset:3072 nt
	buffer_load_dwordx4 v[88:91], v5, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[92:95], v5, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[64:67], v5, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[68:71], v5, s[4:7], 0 offen offset:3072 nt
	s_add_i32 s27, s25, 0x4000
	s_lshr_b32 s27, s27, 2
	v_or3_b32 v5, v3, s27, v4
	v_lshlrev_b32_e32 v5, 2, v5
	buffer_load_dwordx4 v[40:43], v5, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[44:47], v5, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[48:51], v5, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[52:55], v5, s[4:7], 0 offen offset:3072 nt
	v_or_b32_e32 v5, 0x1000, v5
	buffer_load_dwordx4 v[56:59], v5, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[60:63], v5, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[32:35], v5, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[36:39], v5, s[4:7], 0 offen offset:3072 nt
	v_lshrrev_b32_e32 v5, 5, v0
	v_or_b32_e32 v8, s8, v5
	v_bitop3_b32 v7, v5, v0, 31 bitop3:0x78
	v_mul_lo_u32 v8, v8, s26
	v_and_b32_e32 v6, 31, v0
	v_lshl_or_b32 v22, v7, 4, v8
	v_or3_b32 v8, v5, 2, s8
	v_bitop3_b32 v7, v5, v6, 2 bitop3:0x36
	v_mul_lo_u32 v8, v8, s26
	v_lshl_or_b32 v23, v7, 4, v8
	v_or3_b32 v8, v5, 4, s8
	v_bitop3_b32 v7, v5, v6, 4 bitop3:0x36
	v_mul_lo_u32 v8, v8, s26
	v_lshl_or_b32 v24, v7, 4, v8
	v_or3_b32 v8, v5, 6, s8
	v_bitop3_b32 v7, v5, v6, 6 bitop3:0x36
	v_mul_lo_u32 v8, v8, s26
	v_lshl_or_b32 v25, v7, 4, v8
	v_or3_b32 v8, v5, 8, s8
	s_mov_b32 m0, 0
	v_bitop3_b32 v7, v5, v6, 8 bitop3:0x36
	v_mul_lo_u32 v8, v8, s26
	s_bfe_i32 s9, s9, 0x1001b
	buffer_load_dwordx4 v22, s[0:3], 0 offen lds
	s_movk_i32 m0, 0x400
	v_lshl_or_b32 v26, v7, 4, v8
	v_or3_b32 v8, v5, 10, s8
	s_lshr_b32 s9, s9, 27
	buffer_load_dwordx4 v23, s[0:3], 0 offen lds
	s_movk_i32 m0, 0x800
	v_bitop3_b32 v7, v5, v6, 10 bitop3:0x36
	v_mul_lo_u32 v8, v8, s26
	s_add_i32 s9, s24, s9
	buffer_load_dwordx4 v24, s[0:3], 0 offen lds
	s_movk_i32 m0, 0xc00
	v_lshl_or_b32 v27, v7, 4, v8
	v_bitop3_b32 v7, v5, v6, 12 bitop3:0x36
	v_or3_b32 v8, v5, 12, s8
	v_bitop3_b32 v6, v5, v6, 14 bitop3:0x36
	v_or3_b32 v5, v5, 14, s8
	s_ashr_i32 s29, s9, 5
	s_andn2_b32 s9, s9, 31
	buffer_load_dwordx4 v25, s[0:3], 0 offen lds
	s_movk_i32 m0, 0x1000
	v_mul_lo_u32 v5, v5, s26
	s_cmp_lg_u32 s24, s9
	buffer_load_dwordx4 v26, s[0:3], 0 offen lds
	s_movk_i32 m0, 0x1400
	v_mul_lo_u32 v8, v8, s26
	v_lshl_or_b32 v29, v6, 4, v5
	s_cselect_b64 s[26:27], -1, 0
	v_lshrrev_b32_e32 v5, 2, v0
	buffer_load_dwordx4 v27, s[0:3], 0 offen lds
	v_lshl_or_b32 v28, v7, 4, v8
	s_movk_i32 m0, 0x1800
	s_and_b64 s[14:15], s[14:15], s[26:27]
	v_sub_u32_e32 v6, v0, v5
	v_or_b32_e32 v5, s8, v5
	buffer_load_dwordx4 v28, s[0:3], 0 offen lds
	s_movk_i32 m0, 0x1c00
	s_subb_u32 s9, s29, 0
	v_mul_lo_u32 v5, v5, s28
	v_lshlrev_b32_e32 v6, 2, v6
	v_lshlrev_b32_e32 v15, 2, v0
	buffer_load_dwordx4 v29, s[0:3], 0 offen lds
	v_and_or_b32 v30, v6, 12, v5
	s_movk_i32 m0, 0x2000
	s_mulk_i32 s9, 0xa0
	v_and_b32_e32 v5, 12, v15
	buffer_load_dword v30, s[16:19], 0 offen lds
	v_or_b32_e32 v6, s9, v5
	s_movk_i32 m0, 0x2100
	v_or_b32_e32 v7, 0x200, v22
	buffer_load_dword v6, s[20:23], 0 offen lds
	s_movk_i32 m0, 0x2400
	v_or_b32_e32 v6, 16, v6
	buffer_load_dwordx4 v7, s[0:3], 0 offen lds
	v_or_b32_e32 v7, 0x200, v23
	s_movk_i32 m0, 0x2800
	s_add_i32 s14, s9, 32
	buffer_load_dwordx4 v7, s[0:3], 0 offen lds
	v_or_b32_e32 v7, 0x200, v24
	s_movk_i32 m0, 0x2c00
	s_nop 0
	buffer_load_dwordx4 v7, s[0:3], 0 offen lds
	v_or_b32_e32 v7, 0x200, v25
	s_movk_i32 m0, 0x3000
	s_nop 0
	buffer_load_dwordx4 v7, s[0:3], 0 offen lds
	v_or_b32_e32 v7, 0x200, v26
	s_movk_i32 m0, 0x3400
	s_nop 0
	buffer_load_dwordx4 v7, s[0:3], 0 offen lds
	v_or_b32_e32 v7, 0x200, v27
	s_movk_i32 m0, 0x3800
	s_nop 0
	buffer_load_dwordx4 v7, s[0:3], 0 offen lds
	v_or_b32_e32 v7, 0x200, v28
	s_movk_i32 m0, 0x3c00
	s_nop 0
	buffer_load_dwordx4 v7, s[0:3], 0 offen lds
	v_or_b32_e32 v7, 0x200, v29
	s_movk_i32 m0, 0x4000
	s_nop 0
	buffer_load_dwordx4 v7, s[0:3], 0 offen lds
	v_or_b32_e32 v7, 16, v30
	s_movk_i32 m0, 0x4400
	s_nop 0
	buffer_load_dword v7, s[16:19], 0 offen lds
	s_movk_i32 m0, 0x4500
	s_nop 0
	buffer_load_dword v6, s[20:23], 0 offen lds
	v_add_u32_e32 v6, 0x400, v22
	s_movk_i32 m0, 0x4800
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x400, v23
	s_movk_i32 m0, 0x4c00
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x400, v24
	s_movk_i32 m0, 0x5000
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x400, v25
	s_movk_i32 m0, 0x5400
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x400, v26
	s_movk_i32 m0, 0x5800
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x400, v27
	s_movk_i32 m0, 0x5c00
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x400, v28
	s_movk_i32 m0, 0x6000
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x400, v29
	s_movk_i32 m0, 0x6400
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 32, v30
	s_movk_i32 m0, 0x6800
	s_nop 0
	buffer_load_dword v6, s[16:19], 0 offen lds
	v_or_b32_e32 v6, s14, v5
	s_movk_i32 m0, 0x6900
	s_add_i32 s14, s9, 48
	buffer_load_dword v6, s[20:23], 0 offen lds
	v_add_u32_e32 v6, 0x600, v22
	s_movk_i32 m0, 0x6c00
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x600, v23
	s_movk_i32 m0, 0x7000
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x600, v24
	s_movk_i32 m0, 0x7400
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x600, v25
	s_movk_i32 m0, 0x7800
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x600, v26
	s_movk_i32 m0, 0x7c00
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x600, v27
	s_mov_b32 m0, 0x8000
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x600, v28
	s_mov_b32 m0, 0x8400
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x600, v29
	s_mov_b32 m0, 0x8800
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 48, v30
	s_mov_b32 m0, 0x8c00
	s_nop 0
	buffer_load_dword v6, s[16:19], 0 offen lds
	v_or_b32_e32 v6, s14, v5
	s_mov_b32 m0, 0x8d00
	s_add_i32 s14, s9, 64
	buffer_load_dword v6, s[20:23], 0 offen lds
	v_add_u32_e32 v6, 0x800, v22
	s_mov_b32 m0, 0x9000
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x800, v23
	s_mov_b32 m0, 0x9400
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x800, v24
	s_mov_b32 m0, 0x9800
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x800, v25
	s_mov_b32 m0, 0x9c00
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x800, v26
	s_mov_b32 m0, 0xa000
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x800, v27
	s_mov_b32 m0, 0xa400
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x800, v28
	s_mov_b32 m0, 0xa800
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x800, v29
	s_mov_b32 m0, 0xac00
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 64, v30
	s_mov_b32 m0, 0xb000
	s_nop 0
	buffer_load_dword v6, s[16:19], 0 offen lds
	v_or_b32_e32 v6, s14, v5
	s_mov_b32 m0, 0xb100
	s_add_i32 s14, s9, 0x50
	buffer_load_dword v6, s[20:23], 0 offen lds
	v_add_u32_e32 v6, 0xa00, v22
	s_mov_b32 m0, 0xb400
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0xa00, v23
	s_mov_b32 m0, 0xb800
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0xa00, v24
	s_mov_b32 m0, 0xbc00
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0xa00, v25
	s_mov_b32 m0, 0xc000
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0xa00, v26
	s_mov_b32 m0, 0xc400
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0xa00, v27
	s_mov_b32 m0, 0xc800
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0xa00, v28
	s_mov_b32 m0, 0xcc00
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0xa00, v29
	s_mov_b32 m0, 0xd000
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x50, v30
	s_mov_b32 m0, 0xd400
	s_nop 0
	buffer_load_dword v6, s[16:19], 0 offen lds
	v_or_b32_e32 v6, s14, v5
	s_mov_b32 m0, 0xd500
	s_add_i32 s14, s9, 0x60
	buffer_load_dword v6, s[20:23], 0 offen lds
	v_add_u32_e32 v6, 0xc00, v22
	s_mov_b32 m0, 0xd800
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0xc00, v23
	s_mov_b32 m0, 0xdc00
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0xc00, v24
	s_mov_b32 m0, 0xe000
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0xc00, v25
	s_mov_b32 m0, 0xe400
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0xc00, v26
	s_mov_b32 m0, 0xe800
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0xc00, v27
	s_mov_b32 m0, 0xec00
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0xc00, v28
	s_mov_b32 m0, 0xf000
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0xc00, v29
	s_mov_b32 m0, 0xf400
	s_nop 0
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x60, v30
	s_mov_b32 m0, 0xf800
	s_nop 0
	buffer_load_dword v6, s[16:19], 0 offen lds
	v_or_b32_e32 v6, s14, v5
	s_add_i32 s14, s25, 0x6000
	s_mov_b32 m0, 0xf900
	s_lshr_b32 s14, s14, 2
	buffer_load_dword v6, s[20:23], 0 offen lds
	v_or3_b32 v6, v3, s14, v4
	v_lshlrev_b32_e32 v6, 2, v6
	s_waitcnt vmcnt(60)
	buffer_load_dwordx4 v[136:139], v6, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[140:143], v6, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[144:147], v6, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[148:151], v6, s[4:7], 0 offen offset:3072 nt
	v_or_b32_e32 v6, 0x1000, v6
	buffer_load_dwordx4 v[152:155], v6, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[156:159], v6, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[112:115], v6, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[116:119], v6, s[4:7], 0 offen offset:3072 nt
	v_add_u32_e32 v6, 0xe00, v22
	s_mov_b32 m0, 0xfc00
	s_add_i32 s14, s9, 0x70
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0xe00, v23
	s_mov_b32 m0, 0x10000
	v_bitop3_b32 v7, v2, v1, 4 bitop3:0x36
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0xe00, v24
	s_mov_b32 m0, 0x10400
	v_lshlrev_b32_e32 v14, 9, v1
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0xe00, v25
	s_mov_b32 m0, 0x10800
	v_lshl_or_b32 v17, v7, 4, v14
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0xe00, v26
	s_mov_b32 m0, 0x10c00
	v_bitop3_b32 v7, v2, v1, 8 bitop3:0x36
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0xe00, v27
	s_mov_b32 m0, 0x11000
	v_bitop3_b32 v9, v2, v1, 12 bitop3:0x36
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0xe00, v28
	s_mov_b32 m0, 0x11400
	v_lshl_or_b32 v8, v7, 4, v14
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0xe00, v29
	s_mov_b32 m0, 0x11800
	v_lshl_or_b32 v7, v9, 4, v14
	buffer_load_dwordx4 v6, s[0:3], 0 offen lds
	v_add_u32_e32 v6, 0x70, v30
	s_mov_b32 m0, 0x11c00
	v_add_u32_e32 v9, 4, v15
	buffer_load_dword v6, s[16:19], 0 offen lds
	v_or_b32_e32 v6, s14, v5
	s_mov_b32 m0, 0x11d00
	v_bitop3_b32 v10, v2, v1, 16 bitop3:0x36
	buffer_load_dword v6, s[20:23], 0 offen lds
	v_bitop3_b32 v6, v2, v0, 15 bitop3:0x78
	v_bitop3_b32 v11, v2, v1, 20 bitop3:0x36
	v_bitop3_b32 v19, v15, 8, 12 bitop3:0x6c
	v_bitop3_b32 v13, v2, v1, 24 bitop3:0x36
	v_bitop3_b32 v20, v2, v1, 28 bitop3:0x36
	v_add_u32_e32 v15, 12, v15
	v_lshl_or_b32 v16, v6, 4, v14
	v_lshlrev_b32_e32 v21, 4, v1
	v_lshl_or_b32 v10, v10, 4, v14
	v_lshl_or_b32 v11, v11, 4, v14
	v_lshl_or_b32 v13, v13, 4, v14
	v_lshl_or_b32 v14, v20, 4, v14
	v_and_b32_e32 v20, 12, v15
	v_or3_b32 v15, v21, v20, v2
	ds_read_b128 v[202:205], v14
	ds_read_u8 v172, v15 offset:8192
	ds_read_u8 v162, v2 offset:8448
	ds_read_u8 v163, v2 offset:8452
	ds_read_u8 v164, v2 offset:8456
	ds_read_u8 v173, v2 offset:8460
	v_or3_b32 v6, v21, v5, v2
	v_and_b32_e32 v18, 12, v9
	v_or3_b32 v12, v21, v19, v2
	ds_read_b128 v[174:177], v16
	ds_read_b128 v[178:181], v17
	ds_read_u8 v31, v6 offset:8192
	ds_read_b128 v[182:185], v8
	v_or3_b32 v9, v21, v18, v2
	ds_read_b128 v[186:189], v7
	ds_read_u8 v160, v9 offset:8192
	ds_read_b128 v[190:193], v10
	ds_read_b128 v[194:197], v11
	ds_read_u8 v161, v12 offset:8192
	ds_read_b128 v[198:201], v13
	s_waitcnt lgkmcnt(7)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[104:107], v[174:181], v[104:111], 0, v31, v162 op_sel_hi:[0,0,0]
	s_add_i32 s14, s25, 0x8000
	s_lshr_b32 s14, s14, 2
	v_or3_b32 v31, v3, s14, v4
	v_lshlrev_b32_e32 v31, 2, v31
	s_waitcnt vmcnt(62) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[104:107], v[182:189], v[120:127], v[104:107], v160, v163 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[190:197], v[128:135], v[104:107], v161, v164 op_sel_hi:[0,0,0]
	buffer_load_dwordx4 v[120:123], v31, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[124:127], v31, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[128:131], v31, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[132:135], v31, s[4:7], 0 offen offset:3072 nt
	v_or_b32_e32 v31, 0x1000, v31
	buffer_load_dwordx4 v[160:163], v31, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[164:167], v31, s[4:7], 0 offen offset:1024 nt
	s_nop 3
	buffer_load_dwordx4 v[104:107], v31, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[108:111], v31, s[4:7], 0 offen offset:3072 nt
	v_mfma_scale_f32_16x16x128_f8f6f4 v[96:99], v[198:205], v[96:103], v[168:171], v172, v173 op_sel_hi:[0,0,0]
	v_add_u32_e32 v31, 0x1000, v22
	s_mov_b32 m0, 0
	s_add_i32 s14, s9, 0x80
	buffer_load_dwordx4 v31, s[0:3], 0 offen lds
	v_add_u32_e32 v31, 0x1000, v23
	s_movk_i32 m0, 0x400
	s_nop 0
	buffer_load_dwordx4 v31, s[0:3], 0 offen lds
	v_add_u32_e32 v31, 0x1000, v24
	s_movk_i32 m0, 0x800
	s_nop 0
	buffer_load_dwordx4 v31, s[0:3], 0 offen lds
	v_add_u32_e32 v31, 0x1000, v25
	s_movk_i32 m0, 0xc00
	s_nop 0
	buffer_load_dwordx4 v31, s[0:3], 0 offen lds
	v_add_u32_e32 v31, 0x1000, v26
	s_movk_i32 m0, 0x1000
	s_nop 0
	buffer_load_dwordx4 v31, s[0:3], 0 offen lds
	v_add_u32_e32 v31, 0x1000, v27
	s_movk_i32 m0, 0x1400
	s_nop 0
	buffer_load_dwordx4 v31, s[0:3], 0 offen lds
	v_add_u32_e32 v31, 0x1000, v28
	s_movk_i32 m0, 0x1800
	s_nop 0
	buffer_load_dwordx4 v31, s[0:3], 0 offen lds
	v_add_u32_e32 v31, 0x1000, v29
	s_movk_i32 m0, 0x1c00
	s_nop 0
	buffer_load_dwordx4 v31, s[0:3], 0 offen lds
	v_add_u32_e32 v31, 0x80, v30
	s_movk_i32 m0, 0x2000
	s_nop 0
	buffer_load_dword v31, s[16:19], 0 offen lds
	v_or_b32_e32 v31, s14, v5
	s_movk_i32 m0, 0x2100
	s_nop 0
	buffer_load_dword v31, s[20:23], 0 offen lds
	ds_read_b128 v[172:175], v16 offset:9216
	ds_read_b128 v[176:179], v17 offset:9216
	ds_read_u8 v31, v6 offset:17408
	ds_read_b128 v[180:183], v8 offset:9216
	ds_read_b128 v[184:187], v7 offset:9216
	ds_read_u8 v100, v9 offset:17408
	ds_read_b128 v[188:191], v10 offset:9216
	ds_read_b128 v[192:195], v11 offset:9216
	ds_read_u8 v101, v12 offset:17408
	ds_read_b128 v[196:199], v13 offset:9216
	ds_read_b128 v[200:203], v14 offset:9216
	ds_read_u8 v102, v15 offset:17408
	ds_read_u8 v103, v2 offset:17664
	ds_read_u8 v168, v2 offset:17668
	ds_read_u8 v169, v2 offset:17672
	ds_read_u8 v170, v2 offset:17676
	s_waitcnt lgkmcnt(3)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[72:75], v[172:179], v[72:79], v[96:99], v31, v103 op_sel_hi:[0,0,0]
	s_add_i32 s14, s25, 0xa000
	s_lshr_b32 s14, s14, 2
	v_or3_b32 v31, v3, s14, v4
	v_lshlrev_b32_e32 v31, 2, v31
	s_waitcnt vmcnt(62) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[72:75], v[180:187], v[80:87], v[72:75], v100, v168 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 v[72:75], v[188:195], v[88:95], v[72:75], v101, v169 op_sel_hi:[0,0,0]
	buffer_load_dwordx4 v[76:79], v31, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[80:83], v31, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[84:87], v31, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[88:91], v31, s[4:7], 0 offen offset:3072 nt
	v_or_b32_e32 v31, 0x1000, v31
	buffer_load_dwordx4 v[92:95], v31, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[96:99], v31, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[172:175], v31, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[176:179], v31, s[4:7], 0 offen offset:3072 nt
	v_mfma_scale_f32_16x16x128_f8f6f4 v[64:67], v[196:203], v[64:71], v[72:75], v102, v170 op_sel_hi:[0,0,0]
	v_add_u32_e32 v22, 0x1200, v22
	s_movk_i32 m0, 0x2400
	s_addk_i32 s9, 0x90
	buffer_load_dwordx4 v22, s[0:3], 0 offen lds
	v_add_u32_e32 v22, 0x1200, v23
	s_movk_i32 m0, 0x2800
	s_nop 0
	buffer_load_dwordx4 v22, s[0:3], 0 offen lds
	v_add_u32_e32 v22, 0x1200, v24
	s_movk_i32 m0, 0x2c00
	s_nop 0
	buffer_load_dwordx4 v22, s[0:3], 0 offen lds
	v_add_u32_e32 v22, 0x1200, v25
	s_movk_i32 m0, 0x3000
	s_nop 0
	buffer_load_dwordx4 v22, s[0:3], 0 offen lds
	v_add_u32_e32 v22, 0x1200, v26
	s_movk_i32 m0, 0x3400
	s_nop 0
	buffer_load_dwordx4 v22, s[0:3], 0 offen lds
	v_add_u32_e32 v22, 0x1200, v27
	s_movk_i32 m0, 0x3800
	s_nop 0
	buffer_load_dwordx4 v22, s[0:3], 0 offen lds
	v_add_u32_e32 v22, 0x1200, v28
	s_movk_i32 m0, 0x3c00
	s_nop 0
	buffer_load_dwordx4 v22, s[0:3], 0 offen lds
	v_add_u32_e32 v22, 0x1200, v29
	s_movk_i32 m0, 0x4000
	s_nop 0
	buffer_load_dwordx4 v22, s[0:3], 0 offen lds
	v_add_u32_e32 v22, 0x90, v30
	s_movk_i32 m0, 0x4400
	s_nop 0
	buffer_load_dword v22, s[16:19], 0 offen lds
	v_or_b32_e32 v22, s9, v5
	s_movk_i32 m0, 0x4500
	s_nop 0
	buffer_load_dword v22, s[20:23], 0 offen lds
	ds_read_b128 v[68:71], v16 offset:18432
	ds_read_b128 v[72:75], v17 offset:18432
	ds_read_u8 v22, v6 offset:26624
	ds_read_b128 v[180:183], v8 offset:18432
	ds_read_b128 v[184:187], v7 offset:18432
	ds_read_u8 v26, v9 offset:26624
	ds_read_b128 v[188:191], v10 offset:18432
	ds_read_b128 v[192:195], v11 offset:18432
	ds_read_u8 v27, v12 offset:26624
	ds_read_b128 v[196:199], v13 offset:18432
	ds_read_b128 v[200:203], v14 offset:18432
	ds_read_u8 v28, v15 offset:26624
	ds_read_u8 v23, v2 offset:26880
	ds_read_u8 v29, v2 offset:26884
	ds_read_u8 v30, v2 offset:26888
	ds_read_u8 v31, v2 offset:26892
	s_waitcnt lgkmcnt(3)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[68:75], v[40:47], v[64:67], v22, v23 op_sel_hi:[0,0,0]
	s_add_i32 s0, s25, 0xc000
	s_lshr_b32 s0, s0, 2
	s_waitcnt lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[180:187], v[48:55], v[22:25], v26, v29 op_sel_hi:[0,0,0]
	v_or3_b32 v26, v3, s0, v4
	v_lshlrev_b32_e32 v26, 2, v26
	buffer_load_dwordx4 v[40:43], v26, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[44:47], v26, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[48:51], v26, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[52:55], v26, s[4:7], 0 offen offset:3072 nt
	v_or_b32_e32 v26, 0x1000, v26
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[188:195], v[56:63], v[22:25], v27, v30 op_sel_hi:[0,0,0]
	buffer_load_dwordx4 v[56:59], v26, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[60:63], v26, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[64:67], v26, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[68:71], v26, s[4:7], 0 offen offset:3072 nt
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[196:203], v[32:39], v[22:25], v28, v31 op_sel_hi:[0,0,0]
	ds_read_b128 v[32:35], v16 offset:27648
	ds_read_b128 v[36:39], v17 offset:27648
	ds_read_u8 v26, v6 offset:35840
	ds_read_b128 v[180:183], v8 offset:27648
	ds_read_u8 v27, v2 offset:36096
	ds_read_b128 v[184:187], v7 offset:27648
	ds_read_u8 v28, v2 offset:36100
	ds_read_u8 v29, v2 offset:36104
	ds_read_u8 v30, v2 offset:36108
	s_waitcnt vmcnt(60) lgkmcnt(4)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[32:39], v[136:143], v[22:25], v26, v27 op_sel_hi:[0,0,0]
	ds_read_u8 v26, v9 offset:35840
	ds_read_b128 v[32:35], v10 offset:27648
	ds_read_b128 v[36:39], v11 offset:27648
	ds_read_u8 v27, v12 offset:35840
	ds_read_b128 v[136:139], v13 offset:27648
	ds_read_b128 v[140:143], v14 offset:27648
	ds_read_u8 v31, v15 offset:35840
	s_add_i32 s0, s25, 0xe000
	s_lshr_b32 s0, s0, 2
	s_waitcnt vmcnt(58) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[180:187], v[144:151], v[22:25], v26, v28 op_sel_hi:[0,0,0]
	v_or3_b32 v26, v3, s0, v4
	v_lshlrev_b32_e32 v26, 2, v26
	s_waitcnt vmcnt(56)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[32:39], v[152:159], v[22:25], v27, v29 op_sel_hi:[0,0,0]
	buffer_load_dwordx4 v[144:147], v26, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[148:151], v26, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[152:155], v26, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[156:159], v26, s[4:7], 0 offen offset:3072 nt
	v_or_b32_e32 v26, 0x1000, v26
	buffer_load_dwordx4 v[180:183], v26, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[184:187], v26, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[188:191], v26, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[192:195], v26, s[4:7], 0 offen offset:3072 nt
	s_waitcnt vmcnt(62)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[136:143], v[112:119], v[22:25], v31, v30 op_sel_hi:[0,0,0]
	ds_read_b128 v[32:35], v16 offset:36864
	ds_read_b128 v[36:39], v17 offset:36864
	ds_read_u8 v26, v6 offset:45056
	ds_read_b128 v[112:115], v8 offset:36864
	ds_read_u8 v27, v2 offset:45312
	ds_read_b128 v[116:119], v7 offset:36864
	ds_read_u8 v28, v2 offset:45316
	ds_read_u8 v29, v2 offset:45320
	ds_read_u8 v30, v2 offset:45324
	s_waitcnt vmcnt(50) lgkmcnt(4)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[32:39], v[120:127], v[22:25], v26, v27 op_sel_hi:[0,0,0]
	ds_read_u8 v26, v9 offset:45056
	ds_read_b128 v[32:35], v10 offset:36864
	ds_read_b128 v[36:39], v11 offset:36864
	ds_read_u8 v27, v12 offset:45056
	ds_read_b128 v[120:123], v13 offset:36864
	ds_read_b128 v[124:127], v14 offset:36864
	ds_read_u8 v31, v15 offset:45056
	s_add_i32 s0, s25, 0x10000
	s_lshr_b32 s0, s0, 2
	s_waitcnt vmcnt(48) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[112:119], v[128:135], v[22:25], v26, v28 op_sel_hi:[0,0,0]
	v_or3_b32 v26, v3, s0, v4
	v_lshlrev_b32_e32 v26, 2, v26
	buffer_load_dwordx4 v[112:115], v26, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[116:119], v26, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[128:131], v26, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[132:135], v26, s[4:7], 0 offen offset:3072 nt
	v_or_b32_e32 v26, 0x1000, v26
	s_waitcnt vmcnt(50)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[32:39], v[160:167], v[22:25], v27, v29 op_sel_hi:[0,0,0]
	buffer_load_dwordx4 v[136:139], v26, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[140:143], v26, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[160:163], v26, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[164:167], v26, s[4:7], 0 offen offset:3072 nt
	s_waitcnt vmcnt(52)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[120:127], v[104:111], v[22:25], v31, v30 op_sel_hi:[0,0,0]
	ds_read_b128 v[32:35], v16 offset:46080
	ds_read_b128 v[36:39], v17 offset:46080
	ds_read_u8 v26, v6 offset:54272
	ds_read_b128 v[100:103], v8 offset:46080
	ds_read_u8 v27, v2 offset:54528
	ds_read_b128 v[104:107], v7 offset:46080
	ds_read_u8 v28, v2 offset:54532
	ds_read_u8 v29, v2 offset:54536
	ds_read_u8 v30, v2 offset:54540
	s_waitcnt vmcnt(40) lgkmcnt(4)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[32:39], v[76:83], v[22:25], v26, v27 op_sel_hi:[0,0,0]
	ds_read_u8 v26, v9 offset:54272
	ds_read_b128 v[32:35], v10 offset:46080
	ds_read_b128 v[36:39], v11 offset:46080
	ds_read_u8 v27, v12 offset:54272
	ds_read_b128 v[72:75], v13 offset:46080
	ds_read_b128 v[76:79], v14 offset:46080
	ds_read_u8 v31, v15 offset:54272
	s_add_i32 s25, s25, 0x12000
	s_lshr_b32 s0, s25, 2
	v_or3_b32 v3, v3, s0, v4
	v_lshlrev_b32_e32 v3, 2, v3
	s_waitcnt vmcnt(38) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[100:107], v[84:91], v[22:25], v26, v28 op_sel_hi:[0,0,0]
	s_waitcnt vmcnt(36)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[32:39], v[92:99], v[22:25], v27, v29 op_sel_hi:[0,0,0]
	buffer_load_dwordx4 v[80:83], v3, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[84:87], v3, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[88:91], v3, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[92:95], v3, s[4:7], 0 offen offset:3072 nt
	v_or_b32_e32 v3, 0x1000, v3
	buffer_load_dwordx4 v[96:99], v3, s[4:7], 0 offen nt
	buffer_load_dwordx4 v[100:103], v3, s[4:7], 0 offen offset:1024 nt
	buffer_load_dwordx4 v[104:107], v3, s[4:7], 0 offen offset:2048 nt
	buffer_load_dwordx4 v[108:111], v3, s[4:7], 0 offen offset:3072 nt
	s_waitcnt vmcnt(42)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[72:79], v[172:179], v[22:25], v31, v30 op_sel_hi:[0,0,0]
	ds_read_b128 v[30:33], v16 offset:55296
	ds_read_b128 v[34:37], v17 offset:55296
	ds_read_u8 v3, v6 offset:63488
	ds_read_b128 v[72:75], v8 offset:55296
	ds_read_u8 v4, v2 offset:63744
	ds_read_b128 v[76:79], v7 offset:55296
	ds_read_u8 v26, v2 offset:63748
	ds_read_u8 v27, v2 offset:63752
	ds_read_u8 v28, v2 offset:63756
	s_waitcnt vmcnt(30) lgkmcnt(4)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[30:37], v[40:47], v[22:25], v3, v4 op_sel_hi:[0,0,0]
	ds_read_u8 v3, v9 offset:63488
	ds_read_b128 v[30:33], v10 offset:55296
	ds_read_b128 v[34:37], v11 offset:55296
	ds_read_u8 v4, v12 offset:63488
	ds_read_b128 v[38:41], v13 offset:55296
	ds_read_b128 v[42:45], v14 offset:55296
	ds_read_u8 v29, v15 offset:63488
	s_waitcnt lgkmcnt(0)
	v_cmp_gt_u32_e32 vcc, 32, v0
	s_waitcnt vmcnt(28)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[72:79], v[48:55], v[22:25], v3, v26 op_sel_hi:[0,0,0]
	v_or_b32_e32 v3, 0x11c00, v21
	v_or3_b32 v5, v3, v5, v2
	ds_read_b128 v[46:49], v16 offset:64512
	ds_read_b128 v[50:53], v17 offset:64512
	v_or_b32_e32 v26, 0x11d00, v2
	s_waitcnt vmcnt(26)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[22:25], v[30:37], v[56:63], v[22:25], v4, v27 op_sel_hi:[0,0,0]
	v_or3_b32 v31, v3, v18, v2
	v_or3_b32 v32, v3, v19, v2
	v_or3_b32 v3, v3, v20, v2
	v_or_b32_e32 v4, 0x11d04, v2
	v_or_b32_e32 v27, 0x11d08, v2
	v_or_b32_e32 v30, 0x11d0c, v2
	s_waitcnt vmcnt(24)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[18:21], v[38:45], v[64:71], v[22:25], v29, v28 op_sel_hi:[0,0,0]
	ds_read_u8 v5, v5
	s_nop 5
	ds_read_u8 v22, v26
	ds_read_u8 v23, v31
	ds_read_u8 v4, v4
	ds_read_u8 v24, v32
	ds_read_u8 v25, v27
	ds_read_u8 v3, v3
	ds_read_u8 v26, v30
	ds_read_b128 v[28:31], v8 offset:64512
	ds_read_b128 v[32:35], v7 offset:64512
	s_waitcnt vmcnt(22) lgkmcnt(8)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[18:21], v[46:53], v[144:151], v[18:21], v5, v22 op_sel_hi:[0,0,0]
	s_waitcnt vmcnt(20) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[18:21], v[28:35], v[152:159], v[18:21], v23, v4 op_sel_hi:[0,0,0]
	ds_read_b128 v[28:31], v10 offset:64512
	ds_read_b128 v[32:35], v11 offset:64512
	s_waitcnt vmcnt(18) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[18:21], v[28:35], v[180:187], v[18:21], v24, v25 op_sel_hi:[0,0,0]
	ds_read_b128 v[28:31], v13 offset:64512
	ds_read_b128 v[32:35], v14 offset:64512
	s_waitcnt vmcnt(16) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[18:21], v[28:35], v[188:195], v[18:21], v3, v26 op_sel_hi:[0,0,0]
	ds_read_b128 v[24:27], v16
	ds_read_b128 v[28:31], v17
	ds_read_u8 v3, v2 offset:8448
	ds_read_u8 v4, v6 offset:8192
	ds_read_b128 v[32:35], v8
	ds_read_u8 v5, v2 offset:8452
	ds_read_u8 v22, v2 offset:8456
	ds_read_u8 v23, v2 offset:8460
	s_waitcnt vmcnt(14) lgkmcnt(4)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[18:21], v[24:31], v[112:119], v[18:21], v4, v3 op_sel_hi:[0,0,0]
	ds_read_b128 v[36:39], v7
	ds_read_u8 v3, v9 offset:8192
	s_waitcnt vmcnt(12) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[18:21], v[32:39], v[128:135], v[18:21], v3, v5 op_sel_hi:[0,0,0]
	ds_read_b128 v[24:27], v10
	ds_read_b128 v[28:31], v11
	ds_read_u8 v3, v12 offset:8192
	ds_read_b128 v[32:35], v13
	s_waitcnt vmcnt(10) lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[18:21], v[24:31], v[136:143], v[18:21], v3, v22 op_sel_hi:[0,0,0]
	ds_read_b128 v[36:39], v14
	ds_read_u8 v3, v15 offset:8192
	s_waitcnt vmcnt(8) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[18:21], v[32:39], v[160:167], v[18:21], v3, v23 op_sel_hi:[0,0,0]
	ds_read_b128 v[24:27], v16 offset:9216
	ds_read_b128 v[28:31], v17 offset:9216
	ds_read_u8 v3, v2 offset:17664
	ds_read_u8 v4, v6 offset:17408
	ds_read_b128 v[32:35], v8 offset:9216
	ds_read_u8 v5, v2 offset:17668
	ds_read_u8 v8, v2 offset:17672
	ds_read_u8 v22, v2 offset:17676
	v_mul_u32_u24_e32 v2, 0xc0, v2
	v_lshl_or_b32 v1, v1, 1, v2
	s_waitcnt vmcnt(6) lgkmcnt(4)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[16:19], v[24:31], v[80:87], v[18:21], v4, v3 op_sel_hi:[0,0,0]
	ds_read_b128 v[36:39], v7 offset:9216
	ds_read_u8 v3, v9 offset:17408
	s_waitcnt vmcnt(4) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[4:7], v[32:39], v[88:95], v[16:19], v3, v5 op_sel_hi:[0,0,0]
	ds_read_b128 v[24:27], v10 offset:9216
	ds_read_b128 v[28:31], v11 offset:9216
	ds_read_u8 v3, v12 offset:17408
	ds_read_b128 v[32:35], v13 offset:9216
	s_waitcnt vmcnt(2) lgkmcnt(1)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[4:7], v[24:31], v[96:103], v[4:7], v3, v8 op_sel_hi:[0,0,0]
	ds_read_b128 v[36:39], v14 offset:9216
	ds_read_u8 v3, v15 offset:17408
	s_waitcnt vmcnt(0) lgkmcnt(0)
	v_mfma_scale_f32_16x16x128_f8f6f4 v[2:5], v[32:39], v[104:111], v[4:7], v3, v22 op_sel_hi:[0,0,0]
	s_nop 11
	v_cvt_pk_bf16_f32 v2, v2, s0
	v_cvt_pk_bf16_f32 v5, v5, s0
	v_cvt_pk_bf16_f32 v4, v4, s0
	v_cvt_pk_bf16_f32 v3, v3, s0
	ds_write_b16 v1, v2
	ds_write_b16 v1, v3 offset:48
	ds_write_b16 v1, v4 offset:96
	ds_write_b16 v1, v5 offset:144
	s_waitcnt lgkmcnt(0)
	s_and_saveexec_b64 s[0:1], vcc
	s_cbranch_execz .LBB0_2
	s_ashr_i32 s0, s10, 31
	s_ashr_i32 s1, s8, 31
	s_add_u32 s2, s8, s10
	s_addc_u32 s0, s1, s0
	s_mulk_i32 s0, 0x700
	s_mul_hi_u32 s1, s2, 0x700
	v_lshrrev_b32_e32 v1, 1, v0
	s_add_i32 s1, s1, s0
	s_mulk_i32 s2, 0x700
	s_ashr_i32 s4, s24, 31
	v_lshlrev_b32_e32 v0, 3, v0
	s_add_u32 s0, s2, s24
	v_mul_u32_u24_e32 v2, 24, v1
	v_and_b32_e32 v0, 8, v0
	s_addc_u32 s1, s1, s4
	v_add_lshl_u32 v2, v2, v0, 1
	s_lshl_b64 s[0:1], s[0:1], 1
	ds_read_b128 v[2:5], v2
	s_add_u32 s0, s0, s12
	s_addc_u32 s1, s1, s13
	s_sub_i32 s2, s11, s8
	v_mul_u32_u24_e32 v1, 0x700, v1
	s_min_i32 s2, s2, 16
	v_or_b32_e32 v0, v1, v0
	s_mulk_i32 s2, 0xe00
	s_and_b32 s1, s1, 0xffff
	v_lshlrev_b32_e32 v0, 1, v0
	s_waitcnt lgkmcnt(0)
	buffer_store_dwordx4 v[2:5], v0, s[0:3], 0 offen
.LBB0_2:
	s_endpgm
.Lfunc_end0:
	.size	bmm_a8w8_mxscale_t16x16x512_w1x1_nb8_sk1_b1_s32_32x32_bd3_nt_sps, .Lfunc_end0-bmm_a8w8_mxscale_t16x16x512_w1x1_nb8_sk1_b1_s32_32x32_bd3_nt_sps
	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
	.amdhsa_kernel bmm_a8w8_mxscale_t16x16x512_w1x1_nb8_sk1_b1_s32_32x32_bd3_nt_sps
		.amdhsa_group_segment_fixed_size 73744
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

	.set .Lbmm_a8w8_mxscale_t16x16x512_w1x1_nb8_sk1_b1_s32_32x32_bd3_nt_sps.num_vgpr, 206
	.set .Lbmm_a8w8_mxscale_t16x16x512_w1x1_nb8_sk1_b1_s32_32x32_bd3_nt_sps.num_agpr, 0
	.set .Lbmm_a8w8_mxscale_t16x16x512_w1x1_nb8_sk1_b1_s32_32x32_bd3_nt_sps.numbered_sgpr, 30
	.set .Lbmm_a8w8_mxscale_t16x16x512_w1x1_nb8_sk1_b1_s32_32x32_bd3_nt_sps.num_named_barrier, 0
	.set .Lbmm_a8w8_mxscale_t16x16x512_w1x1_nb8_sk1_b1_s32_32x32_bd3_nt_sps.private_seg_size, 0
	.set .Lbmm_a8w8_mxscale_t16x16x512_w1x1_nb8_sk1_b1_s32_32x32_bd3_nt_sps.uses_vcc, 1
	.set .Lbmm_a8w8_mxscale_t16x16x512_w1x1_nb8_sk1_b1_s32_32x32_bd3_nt_sps.uses_flat_scratch, 0
	.set .Lbmm_a8w8_mxscale_t16x16x512_w1x1_nb8_sk1_b1_s32_32x32_bd3_nt_sps.has_dyn_sized_stack, 0
	.set .Lbmm_a8w8_mxscale_t16x16x512_w1x1_nb8_sk1_b1_s32_32x32_bd3_nt_sps.has_recursion, 0
	.set .Lbmm_a8w8_mxscale_t16x16x512_w1x1_nb8_sk1_b1_s32_32x32_bd3_nt_sps.has_indirect_call, 0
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
    .group_segment_fixed_size: 73744
    .kernarg_segment_align: 8
    .kernarg_segment_size: 320
    .max_flat_workgroup_size: 64
    .name:           bmm_a8w8_mxscale_t16x16x512_w1x1_nb8_sk1_b1_s32_32x32_bd3_nt_sps
    .private_segment_fixed_size: 0
    .reqd_workgroup_size:
      - 64
      - 1
      - 1
    .sgpr_count:     36
    .sgpr_spill_count: 0
    .symbol:         bmm_a8w8_mxscale_t16x16x512_w1x1_nb8_sk1_b1_s32_32x32_bd3_nt_sps.kd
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
