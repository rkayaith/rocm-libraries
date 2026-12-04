
/******************************************/
/* Begin Kernel                           */
/******************************************/
.amdgcn_target "amdgcn-amd-amdhsa--gfx950"
.text
.protected m1792n512_mxfp8_t64x64x256
.globl m1792n512_mxfp8_t64x64x256
.p2align 8
.type m1792n512_mxfp8_t64x64x256,@function
.section .rodata,#alloc
.p2align 6
.amdhsa_kernel m1792n512_mxfp8_t64x64x256
  .amdhsa_user_sgpr_kernarg_segment_ptr 1
  .amdhsa_accum_offset 256 // accvgpr offset
  .amdhsa_next_free_vgpr 384 // vgprs
  .amdhsa_next_free_sgpr 100 // sgprs
  .amdhsa_group_segment_fixed_size 118784 // lds bytes
  .amdhsa_private_segment_fixed_size 0
  .amdhsa_system_sgpr_workgroup_id_x 1
  .amdhsa_system_sgpr_workgroup_id_y 1
  .amdhsa_system_sgpr_workgroup_id_z 1
  .amdhsa_system_vgpr_workitem_id 0
  .amdhsa_float_denorm_mode_32 3
  .amdhsa_float_denorm_mode_16_64 3
  .amdhsa_user_sgpr_count 13
  .amdhsa_user_sgpr_kernarg_preload_length 11
  .amdhsa_user_sgpr_kernarg_preload_offset 0
.end_amdhsa_kernel
.text
/* Num VGPR   =192 */
/* Num AccVGPR=64 */
/* Num SGPR   =100 */

/******************************************/
/* Optimizations and Config:              */
/******************************************/
/* ThreadTile= 8 x 8 */
/* SubGroup= 16 x 16 */
/* VectorWidthA=1 */
/* VectorWidthB=1 */
/* GlobalReadVectorWidthA=16, GlobalReadVectorWidthB=16 */
/* DirectToLdsA=True */
/* DirectToLdsB=True */
/* UseSgprForGRO=False */
.amdgpu_metadata
---
custom.config:
  InternalSupportParams:
    KernArgsVersion: 3
amdhsa.version:
  - 1
  - 1
amdhsa.kernels:
  - .name: m1792n512_mxfp8_t64x64x256
    .symbol: 'm1792n512_mxfp8_t64x64x256.kd'
    .language:                   OpenCL C
    .language_version:
      - 2
      - 0
    .args:
      - .name:            Gemm info
        .size:            4
        .offset:          0
        .value_kind:      by_value
        .value_type:      u32
      - .name:            kernel info0
        .size:            4
        .offset:          4
        .value_kind:      by_value
        .value_type:      u32
      - .name:            kernel info1
        .size:            4
        .offset:          8
        .value_kind:      by_value
        .value_type:      u32
      - .name:            numWG
        .size:            4
        .offset:          12
        .value_kind:      by_value
        .value_type:      u32
      - .name:            SizesFree0
        .size:            4
        .offset:          16
        .value_kind:      by_value
        .value_type:      u32
      - .name:            SizesFree1
        .size:            4
        .offset:          20
        .value_kind:      by_value
        .value_type:      u32
      - .name:            SizesFree2
        .size:            4
        .offset:          24
        .value_kind:      by_value
        .value_type:      u32
      - .name:            SizesSum0
        .size:            4
        .offset:          28
        .value_kind:      by_value
        .value_type:      u32
      - .name:            A
        .size:            8
        .offset:          32
        .value_kind:      global_buffer
        .value_type:      fp8
        .address_space:   generic
      - .name:            MXSA
        .size:            8
        .offset:          40
        .value_kind:      global_buffer
        .value_type:      void
        .address_space:   generic
      - .name:            B
        .size:            8
        .offset:          48
        .value_kind:      global_buffer
        .value_type:      fp8
        .address_space:   generic
      - .name:            MXSB
        .size:            8
        .offset:          56
        .value_kind:      global_buffer
        .value_type:      void
        .address_space:   generic
      - .name:            strideA0
        .size:            4
        .offset:          64
        .value_kind:      by_value
        .value_type:      u32
      - .name:            strideA1
        .size:            4
        .offset:          68
        .value_kind:      by_value
        .value_type:      u32
      - .name:            strideMXSA0
        .size:            4
        .offset:          72
        .value_kind:      by_value
        .value_type:      u32
      - .name:            strideMXSA1
        .size:            4
        .offset:          76
        .value_kind:      by_value
        .value_type:      u32
      - .name:            strideB0
        .size:            4
        .offset:          80
        .value_kind:      by_value
        .value_type:      u32
      - .name:            strideB1
        .size:            4
        .offset:          84
        .value_kind:      by_value
        .value_type:      u32
      - .name:            strideMXSB0
        .size:            4
        .offset:          88
        .value_kind:      by_value
        .value_type:      u32
      - .name:            strideMXSB1
        .size:            4
        .offset:          92
        .value_kind:      by_value
        .value_type:      u32
      - .name:            AddressFlags
        .size:            8
        .offset:          96
        .value_kind:      global_buffer
        .value_type:      bf16
        .address_space:   generic
      - .name:            ItersPerTile
        .size:            4
        .offset:          104
        .value_kind:      by_value
        .value_type:      u32
      - .name:            MagicNumberItersPerTile
        .size:            4
        .offset:          108
        .value_kind:      by_value
        .value_type:      u32
      - .name:            MagicShiftItersPerTile
        .size:            4
        .offset:          112
        .value_kind:      by_value
        .value_type:      u32
      - .name:            SKItersPerWG
        .size:            4
        .offset:          116
        .value_kind:      by_value
        .value_type:      u32
      - .name:            skGrid
        .size:            4
        .offset:          120
        .value_kind:      by_value
        .value_type:      u32
      - .name:            skTiles
        .size:            4
        .offset:          124
        .value_kind:      by_value
        .value_type:      u32
      - .name:            alpha
        .size:            4
        .offset:          128
        .value_kind:      by_value
        .value_type:      f32
      - .name:            beta
        .size:            4
        .offset:          132
        .value_kind:      by_value
        .value_type:      f32
      - .name:            AddressWS
        .size:            8
        .offset:          136
        .value_kind:      global_buffer
        .value_type:      f32
        .address_space:   generic
      - .name:            D
        .size:            8
        .offset:          144
        .value_kind:      global_buffer
        .value_type:      bf16
        .address_space:   generic
      - .name:            C
        .size:            8
        .offset:          152
        .value_kind:      global_buffer
        .value_type:      bf16
        .address_space:   generic
      - .name:            strideD0
        .size:            4
        .offset:          160
        .value_kind:      by_value
        .value_type:      u32
      - .name:            strideD1
        .size:            4
        .offset:          164
        .value_kind:      by_value
        .value_type:      u32
      - .name:            strideC0
        .size:            4
        .offset:          168
        .value_kind:      by_value
        .value_type:      u32
      - .name:            strideC1
        .size:            4
        .offset:          172
        .value_kind:      by_value
        .value_type:      u32
      - .name:            AddressScaleA
        .size:            8
        .offset:          176
        .value_kind:      global_buffer
        .value_type:      f32
        .address_space:   generic
      - .name:            AddressScaleB
        .size:            8
        .offset:          184
        .value_kind:      global_buffer
        .value_type:      f32
        .address_space:   generic
      - .name:            AddressScaleAlphaVec
        .size:            8
        .offset:          192
        .value_kind:      global_buffer
        .value_type:      f32
        .address_space:   generic
      - .name:            bias
        .size:            8
        .offset:          200
        .value_kind:      global_buffer
        .value_type:      void
        .address_space:   generic
      - .name:            biasType
        .size:            4
        .offset:          208
        .value_kind:      by_value
        .value_type:      u32
      - .name:            StrideBias
        .size:            4
        .offset:          212
        .value_kind:      by_value
        .value_type:      u32
      - .name:            activationAlpha
        .size:            4
        .offset:          216
        .value_kind:      by_value
        .value_type:      f32
      - .name:            activationBeta
        .size:            4
        .offset:          220
        .value_kind:      by_value
        .value_type:      f32
      - .name:            activationType
        .size:            4
        .offset:          224
        .value_kind:      by_value
        .value_type:      u32
      - .name:            batchOffsetD
        .size:            8
        .offset:          228
        .value_kind:      by_value
        .value_type:      u64
      - .name:            batchOffsetC
        .size:            8
        .offset:          236
        .value_kind:      by_value
        .value_type:      u64
      - .name:            batchOffsetA
        .size:            8
        .offset:          244
        .value_kind:      by_value
        .value_type:      u64
      - .name:            batchOffsetB
        .size:            8
        .offset:          252
        .value_kind:      by_value
        .value_type:      u64
    .group_segment_fixed_size:   118784
    .kernarg_segment_align:      8
    .kernarg_segment_size:       264
    .max_flat_workgroup_size:    256
    .private_segment_fixed_size: 0
    .sgpr_count:                 100
    .sgpr_spill_count:           0
    .vgpr_count:                 384
    .vgpr_spill_count:           0
    .wavefront_size:             64
...
.end_amdgpu_metadata
m1792n512_mxfp8_t64x64x256:
/* m1792n512 hand-written kernel: BPAIR=2 CS=1 D=3 EPO=1 INTER=LBW LRP=1 NTD=1 S=6 SAI=1 SC=pre STORE=stage TMAP=x74 */
s_load_dwordx2 s[2:3], s[0:1], 0
s_load_dwordx8 s[4:11], s[0:1], 8
s_load_dword s12, s[0:1], 40
s_waitcnt lgkmcnt(0)
s_branch label_m1792_entry
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
s_nop 0
label_m1792_preload:
label_m1792_entry:
s_load_dwordx8 s[16:23], s[0:1], 40              // MXSA, B, MXSB, strideA
s_load_dwordx2 s[24:25], s[0:1], 144             // D
s_load_dword s26, s[0:1], 128                    // alpha
v_readfirstlane_b32 s48, v0
s_lshr_b32 s48, s48, 6               // wave w
s_mov_b32 s51, s13
s_and_b32 s60, s13, 7
s_lshr_b32 s61, s13, 3
s_and_b32 s62, s60, 3
s_mul_i32 s62, s62, 7
s_lshr_b32 s63, s61, 2
s_add_u32 s49, s62, s63
s_lshr_b32 s62, s60, 2
s_lshl_b32 s62, s62, 2
s_and_b32 s63, s61, 3
s_add_u32 s50, s62, s63
v_and_b32 v22, 63, v0
v_lshlrev_b32 v1, 4, v22                 // 16*l
s_lshl_b32 s60, s49, 2
s_add_u32 s60, s60, s48
s_mul_i32 s60, s60, 81920                // (4m + w) * 16K
s_add_u32 s28, s10, s60
s_addc_u32 s29, s11, 0
s_mov_b32 s30, 0xffffffff
s_mov_b32 s31, 0x20000
buffer_load_dwordx4 v[48:51], v1, s[28:31], 0 offen offset:0   // W(0) part 0
buffer_load_dwordx4 v[52:55], v1, s[28:31], 0 offen offset:1024   // W(0) part 1
buffer_load_dwordx4 v[56:59], v1, s[28:31], 0 offen offset:2048   // W(0) part 2
buffer_load_dwordx4 v[60:63], v1, s[28:31], 0 offen offset:3072   // W(0) part 3
s_add_u32 s28, s28, 4096
s_addc_u32 s29, s29, 0
buffer_load_dwordx4 v[64:67], v1, s[28:31], 0 offen offset:0   // W(1) part 0
buffer_load_dwordx4 v[68:71], v1, s[28:31], 0 offen offset:1024   // W(1) part 1
buffer_load_dwordx4 v[72:75], v1, s[28:31], 0 offen offset:2048   // W(1) part 2
buffer_load_dwordx4 v[76:79], v1, s[28:31], 0 offen offset:3072   // W(1) part 3
s_add_u32 s28, s28, 4096
s_addc_u32 s29, s29, 0
buffer_load_dwordx4 v[80:83], v1, s[28:31], 0 offen offset:0   // W(2) part 0
buffer_load_dwordx4 v[84:87], v1, s[28:31], 0 offen offset:1024   // W(2) part 1
buffer_load_dwordx4 v[88:91], v1, s[28:31], 0 offen offset:2048   // W(2) part 2
buffer_load_dwordx4 v[92:95], v1, s[28:31], 0 offen offset:3072   // W(2) part 3
s_add_u32 s28, s28, 4096
s_addc_u32 s29, s29, 0
v_bfe_u32 v23, v0, 4, 2                       // g = (l / 16) % 4
v_and_b32 v24, 15, v0                         // m16 = l % 16
v_xor_b32 v25, v24, v23                       // m16 ^ g
s_lshl_b32 s60, s48, 4
v_add_u32 v26, s60, v23              // row 16w + g
v_mul_u32_u24 v26, 5120, v26
v_xor_b32 v27, 0, v25
v_lshlrev_b32 v27, 4, v27
v_add_u32 v2, v26, v27
v_xor_b32 v27, 4, v25
v_lshlrev_b32 v27, 4, v27
v_add_u32 v3, v26, v27
v_add_u32 v3, 20480, v3       // GFX9 VOP3 takes no literal
v_xor_b32 v27, 8, v25
v_lshlrev_b32 v27, 4, v27
v_add_u32 v4, v26, v27
v_add_u32 v4, 40960, v4       // GFX9 VOP3 takes no literal
v_xor_b32 v27, 12, v25
v_lshlrev_b32 v27, 4, v27
v_add_u32 v5, v26, v27
v_add_u32 v5, 61440, v5       // GFX9 VOP3 takes no literal
s_lshl_b32 s56, s48, 12                   // DMA wave base: rows 16w.. -> 4096 w
v_or_b32 v27, 0, v23
v_xor_b32 v27, v27, v24
v_lshlrev_b32 v27, 4, v27
v_lshl_add_u32 v176, v24, 8, v27        // 256 m16 + 16 ((8kh + 4q + g) ^ m16)
v_or_b32 v27, 4, v23
v_xor_b32 v27, v27, v24
v_lshlrev_b32 v27, 4, v27
v_lshl_add_u32 v177, v24, 8, v27        // 256 m16 + 16 ((8kh + 4q + g) ^ m16)
v_or_b32 v27, 8, v23
v_xor_b32 v27, v27, v24
v_lshlrev_b32 v27, 4, v27
v_lshl_add_u32 v178, v24, 8, v27        // 256 m16 + 16 ((8kh + 4q + g) ^ m16)
v_or_b32 v27, 12, v23
v_xor_b32 v27, v27, v24
v_lshlrev_b32 v27, 4, v27
v_lshl_add_u32 v179, v24, 8, v27        // 256 m16 + 16 ((8kh + 4q + g) ^ m16)
v_or_b32 v27, 0, v23
v_xor_b32 v27, v27, v24
v_lshlrev_b32 v27, 4, v27
v_lshl_add_u32 v180, v24, 8, v27        // 256 m16 + 16 ((8kh + 4q + g) ^ m16)
v_add_u32 v180, 65536, v180
v_or_b32 v27, 4, v23
v_xor_b32 v27, v27, v24
v_lshlrev_b32 v27, 4, v27
v_lshl_add_u32 v181, v24, 8, v27        // 256 m16 + 16 ((8kh + 4q + g) ^ m16)
v_add_u32 v181, 65536, v181
v_or_b32 v27, 8, v23
v_xor_b32 v27, v27, v24
v_lshlrev_b32 v27, 4, v27
v_lshl_add_u32 v182, v24, 8, v27        // 256 m16 + 16 ((8kh + 4q + g) ^ m16)
v_add_u32 v182, 65536, v182
v_or_b32 v27, 12, v23
v_xor_b32 v27, v27, v24
v_lshlrev_b32 v27, 4, v27
v_lshl_add_u32 v183, v24, 8, v27        // 256 m16 + 16 ((8kh + 4q + g) ^ m16)
v_add_u32 v183, 65536, v183
v_lshlrev_b32 v27, 2, v22                     // 4*l
s_and_b32 s60, s48, 1
s_lshr_b32 s61, s48, 1
s_mul_i32 s61, s61, 5120
s_add_u32 s60, s60, s61
s_add_u32 s60, s60, 98304
s_and_b32 s57, s48, 1
s_lshl_b32 s57, s57, 3
s_and_b32 s61, s48, 1
s_sub_u32 s60, s60, s61
v_add_u32 v14, s60, v27                // PA + (w/2)*K + 4l (+ (w%2) without SAI: odd waves read the 16-row half at byte 1)
v_add_u32 v15, 108544, v27
v_mov_b32 v12, v27
s_lshr_b32 s58, s48, 1
s_lshl_b32 s58, s58, 8
v_lshrrev_b32 v14, 4, v22
v_add_u32 v14, s58, v14
v_add_u32 v14, 98304, v14
s_lshr_b32 s59, s48, 1
s_mul_i32 s59, s59, 160
v_add_u32 v202, s59, v27
s_waitcnt lgkmcnt(0)
s_mul_i32 s60, s50, 327680
s_add_u32 s32, s18, s60
s_addc_u32 s33, s19, 0
s_mov_b32 s34, 0xffffffff
s_mov_b32 s35, 0x20000
s_mul_i32 s60, s49, 320
s_add_u32 s36, s16, s60
s_addc_u32 s37, s17, 0
s_mov_b32 s38, 320
s_mov_b32 s39, 0x20000
s_mul_i32 s60, s50, 10240
s_add_u32 s40, s20, s60
s_addc_u32 s41, s21, 0
s_mov_b32 s42, 10240
s_mov_b32 s43, 0x20000
s_lshl_b32 s60, s48, 10
s_add_u32 s61, s60, 4096
s_cmp_lt_u32 s48, 2
s_mov_b32 s62, 4096
s_cmov_b32 s62, 8192
s_add_u32 s62, s60, s62
s_add_u32 m0, s58, 98304
s_nop 0
buffer_load_dword v202, s[36:39], 0 offen offset:0 lds   // SA compact rows
s_add_u32 m0, s60, 108544
s_nop 0
buffer_load_dwordx4 v1, s[40:43], s60 offen offset:0 lds   // SB panel chunk 0
s_add_u32 m0, s61, 108544
s_nop 0
buffer_load_dwordx4 v1, s[40:43], s61 offen offset:0 lds   // SB panel chunk 1
s_add_u32 m0, s62, 108544
s_nop 0
buffer_load_dwordx4 v1, s[40:43], s62 offen offset:0 lds   // SB panel chunk 2
s_add_u32 m0, s56, 0
s_nop 0
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(0) copy 0 -> stage 0
s_add_u32 m0, s56, 1024
s_nop 0
buffer_load_dwordx4 v3, s[32:35], 0 offen offset:0 lds   // B(0) copy 1 -> stage 0
s_add_u32 m0, s56, 2048
s_nop 0
buffer_load_dwordx4 v4, s[32:35], 0 offen offset:0 lds   // B(0) copy 2 -> stage 0
s_add_u32 m0, s56, 3072
s_nop 0
buffer_load_dwordx4 v5, s[32:35], 0 offen offset:0 lds   // B(0) copy 3 -> stage 0
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
s_add_u32 m0, s56, 16384
s_nop 0
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(1) copy 0 -> stage 1
s_add_u32 m0, s56, 17408
s_nop 0
buffer_load_dwordx4 v3, s[32:35], 0 offen offset:0 lds   // B(1) copy 1 -> stage 1
s_add_u32 m0, s56, 18432
s_nop 0
buffer_load_dwordx4 v4, s[32:35], 0 offen offset:0 lds   // B(1) copy 2 -> stage 1
s_add_u32 m0, s56, 19456
s_nop 0
buffer_load_dwordx4 v5, s[32:35], 0 offen offset:0 lds   // B(1) copy 3 -> stage 1
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
s_add_u32 m0, s56, 32768
s_nop 0
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(2) copy 0 -> stage 2
s_add_u32 m0, s56, 33792
s_nop 0
buffer_load_dwordx4 v3, s[32:35], 0 offen offset:0 lds   // B(2) copy 1 -> stage 2
s_add_u32 m0, s56, 34816
s_nop 0
buffer_load_dwordx4 v4, s[32:35], 0 offen offset:0 lds   // B(2) copy 2 -> stage 2
s_add_u32 m0, s56, 35840
s_nop 0
buffer_load_dwordx4 v5, s[32:35], 0 offen offset:0 lds   // B(2) copy 3 -> stage 2
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
s_add_u32 m0, s56, 49152
s_nop 0
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(3) copy 0 -> stage 3
s_add_u32 m0, s56, 50176
s_nop 0
buffer_load_dwordx4 v3, s[32:35], 0 offen offset:0 lds   // B(3) copy 1 -> stage 3
s_add_u32 m0, s56, 51200
s_nop 0
buffer_load_dwordx4 v4, s[32:35], 0 offen offset:0 lds   // B(3) copy 2 -> stage 3
s_add_u32 m0, s56, 52224
s_nop 0
buffer_load_dwordx4 v5, s[32:35], 0 offen offset:0 lds   // B(3) copy 3 -> stage 3
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
s_add_u32 m0, s56, 65536
s_nop 0
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(4) copy 0 -> stage 4
s_add_u32 m0, s56, 66560
s_nop 0
buffer_load_dwordx4 v3, s[32:35], 0 offen offset:0 lds   // B(4) copy 1 -> stage 4
s_add_u32 m0, s56, 67584
s_nop 0
buffer_load_dwordx4 v4, s[32:35], 0 offen offset:0 lds   // B(4) copy 2 -> stage 4
s_add_u32 m0, s56, 68608
s_nop 0
buffer_load_dwordx4 v5, s[32:35], 0 offen offset:0 lds   // B(4) copy 3 -> stage 4
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
s_add_u32 m0, s56, 81920
s_nop 0
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(5) copy 0 -> stage 5
s_add_u32 m0, s56, 82944
s_nop 0
buffer_load_dwordx4 v3, s[32:35], 0 offen offset:0 lds   // B(5) copy 1 -> stage 5
s_add_u32 m0, s56, 83968
s_nop 0
buffer_load_dwordx4 v4, s[32:35], 0 offen offset:0 lds   // B(5) copy 2 -> stage 5
s_add_u32 m0, s56, 84992
s_nop 0
buffer_load_dwordx4 v5, s[32:35], 0 offen offset:0 lds   // B(5) copy 3 -> stage 5
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
s_waitcnt vmcnt(20)   // B(0), panels
s_barrier
ds_read_b128 a[0:3], v176 offset:0   // B(0) j0 kh0 q0
ds_read_b128 a[4:7], v177 offset:0   // B(0) j0 kh0 q1
ds_read_b128 a[8:11], v178 offset:0   // B(0) j0 kh1 q0
ds_read_b128 a[12:15], v179 offset:0   // B(0) j0 kh1 q1
ds_read_b128 a[16:19], v176 offset:4096   // B(0) j1 kh0 q0
ds_read_b128 a[20:23], v177 offset:4096   // B(0) j1 kh0 q1
ds_read_b128 a[24:27], v178 offset:4096   // B(0) j1 kh1 q0
ds_read_b128 a[28:31], v179 offset:4096   // B(0) j1 kh1 q1
ds_read_b128 a[32:35], v176 offset:8192   // B(0) j2 kh0 q0
ds_read_b128 a[36:39], v177 offset:8192   // B(0) j2 kh0 q1
ds_read_b128 a[40:43], v178 offset:8192   // B(0) j2 kh1 q0
ds_read_b128 a[44:47], v179 offset:8192   // B(0) j2 kh1 q1
ds_read_b128 a[48:51], v176 offset:12288   // B(0) j3 kh0 q0
ds_read_b128 a[52:55], v177 offset:12288   // B(0) j3 kh0 q1
ds_read_b128 a[56:59], v178 offset:12288   // B(0) j3 kh1 q0
ds_read_b128 a[60:63], v179 offset:12288   // B(0) j3 kh1 q1
ds_read_u8 v16, v14 offset:0   // SA(0) K half 0 (compact)
ds_read_u8 v200, v14 offset:4   // SA(0) K half 1 (compact)
ds_read_b32 v18, v15 offset:0   // SB(0) group 0
ds_read_b32 v19, v15 offset:5120   // SB(0) group 1
/* K tile 0 */
s_waitcnt vmcnt(16) lgkmcnt(0)   // B(1) landed, RB(0) read
s_barrier
s_waitcnt vmcnt(36)   // W(0) landed
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[48:55], a[0:7], 0, v16, v18 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 0 kh0 j0
ds_read_b128 a[64:67], v176 offset:16384   // B(1) j0 kh0 q0
ds_read_b128 a[68:71], v177 offset:16384   // B(1) j0 kh0 q1
ds_read_b128 a[72:75], v178 offset:16384   // B(1) j0 kh1 q0
ds_read_b128 a[76:79], v179 offset:16384   // B(1) j0 kh1 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[48:55], a[16:23], 0, v16, v18 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 0 kh0 j1
ds_read_b128 a[80:83], v176 offset:20480   // B(1) j1 kh0 q0
ds_read_b128 a[84:87], v177 offset:20480   // B(1) j1 kh0 q1
ds_read_b128 a[88:91], v178 offset:20480   // B(1) j1 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[48:55], a[32:39], 0, v16, v19 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 0 kh0 j2
ds_read_b128 a[92:95], v179 offset:20480   // B(1) j1 kh1 q1
ds_read_b128 a[96:99], v176 offset:24576   // B(1) j2 kh0 q0
ds_read_b128 a[100:103], v177 offset:24576   // B(1) j2 kh0 q1
ds_read_b128 a[104:107], v178 offset:24576   // B(1) j2 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[48:55], a[48:55], 0, v16, v19 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 0 kh0 j3
ds_read_b128 a[108:111], v179 offset:24576   // B(1) j2 kh1 q1
ds_read_b128 a[112:115], v176 offset:28672   // B(1) j3 kh0 q0
ds_read_b128 a[116:119], v177 offset:28672   // B(1) j3 kh0 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[56:63], a[8:15], v[32:35], v200, v18 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 0 kh1 j0
ds_read_b128 a[120:123], v178 offset:28672   // B(1) j3 kh1 q0
ds_read_b128 a[124:127], v179 offset:28672   // B(1) j3 kh1 q1
ds_read_u8 v17, v14 offset:8   // SA(1) K half 0 (compact)
ds_read_u8 v201, v14 offset:12   // SA(1) K half 1 (compact)
ds_read_b32 v20, v15 offset:256   // SB(1) group 0
ds_read_b32 v21, v15 offset:5376   // SB(1) group 1
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[56:63], a[24:31], v[36:39], v200, v18 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 0 kh1 j1
s_add_u32 m0, s56, 0
s_nop 0
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(6) copy 0 -> stage 0
s_add_u32 m0, s56, 1024
s_nop 0
buffer_load_dwordx4 v3, s[32:35], 0 offen offset:0 lds   // B(6) copy 1 -> stage 0
s_add_u32 m0, s56, 2048
s_nop 0
buffer_load_dwordx4 v4, s[32:35], 0 offen offset:0 lds   // B(6) copy 2 -> stage 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[56:63], a[40:47], v[40:43], v200, v19 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 0 kh1 j2
s_add_u32 m0, s56, 3072
s_nop 0
buffer_load_dwordx4 v5, s[32:35], 0 offen offset:0 lds   // B(6) copy 3 -> stage 0
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
buffer_load_dwordx4 v[96:99], v1, s[28:31], 0 offen offset:0   // W(3) part 0
buffer_load_dwordx4 v[100:103], v1, s[28:31], 0 offen offset:1024   // W(3) part 1
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[56:63], a[56:63], v[44:47], v200, v19 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 0 kh1 j3
buffer_load_dwordx4 v[104:107], v1, s[28:31], 0 offen offset:2048   // W(3) part 2
buffer_load_dwordx4 v[108:111], v1, s[28:31], 0 offen offset:3072   // W(3) part 3
s_add_u32 s28, s28, 4096
s_addc_u32 s29, s29, 0
/* K tile 1 */
s_waitcnt vmcnt(20) lgkmcnt(0)   // B(2) landed, RB(1) read
s_barrier
s_waitcnt vmcnt(40)   // W(1) landed
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[64:71], a[64:71], v[32:35], v17, v20 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 1 kh0 j0
ds_read_b128 a[0:3], v176 offset:32768   // B(2) j0 kh0 q0
ds_read_b128 a[4:7], v177 offset:32768   // B(2) j0 kh0 q1
ds_read_b128 a[8:11], v178 offset:32768   // B(2) j0 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[64:71], a[80:87], v[36:39], v17, v20 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 1 kh0 j1
ds_read_b128 a[12:15], v179 offset:32768   // B(2) j0 kh1 q1
ds_read_b128 a[16:19], v176 offset:36864   // B(2) j1 kh0 q0
ds_read_b128 a[20:23], v177 offset:36864   // B(2) j1 kh0 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[64:71], a[96:103], v[40:43], v17, v21 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 1 kh0 j2
ds_read_b128 a[24:27], v178 offset:36864   // B(2) j1 kh1 q0
ds_read_b128 a[28:31], v179 offset:36864   // B(2) j1 kh1 q1
ds_read_b128 a[32:35], v176 offset:40960   // B(2) j2 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[64:71], a[112:119], v[44:47], v17, v21 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 1 kh0 j3
ds_read_b128 a[36:39], v177 offset:40960   // B(2) j2 kh0 q1
ds_read_b128 a[40:43], v178 offset:40960   // B(2) j2 kh1 q0
ds_read_b128 a[44:47], v179 offset:40960   // B(2) j2 kh1 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[72:79], a[72:79], v[32:35], v201, v20 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 1 kh1 j0
ds_read_b128 a[48:51], v176 offset:45056   // B(2) j3 kh0 q0
ds_read_b128 a[52:55], v177 offset:45056   // B(2) j3 kh0 q1
ds_read_b128 a[56:59], v178 offset:45056   // B(2) j3 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[72:79], a[88:95], v[36:39], v201, v20 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 1 kh1 j1
ds_read_b128 a[60:63], v179 offset:45056   // B(2) j3 kh1 q1
ds_read_u8 v16, v14 offset:16   // SA(2) K half 0 (compact)
ds_read_u8 v200, v14 offset:20   // SA(2) K half 1 (compact)
ds_read_b32 v18, v15 offset:512   // SB(2) group 0
ds_read_b32 v19, v15 offset:5632   // SB(2) group 1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[72:79], a[104:111], v[40:43], v201, v21 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 1 kh1 j2
buffer_load_dwordx4 v[48:51], v1, s[28:31], 0 offen offset:0   // W(4) part 0
buffer_load_dwordx4 v[52:55], v1, s[28:31], 0 offen offset:1024   // W(4) part 1
buffer_load_dwordx4 v[56:59], v1, s[28:31], 0 offen offset:2048   // W(4) part 2
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[72:79], a[120:127], v[44:47], v201, v21 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 1 kh1 j3
buffer_load_dwordx4 v[60:63], v1, s[28:31], 0 offen offset:3072   // W(4) part 3
s_add_u32 s28, s28, 4096
s_addc_u32 s29, s29, 0
/* K tile 2 */
s_waitcnt vmcnt(20) lgkmcnt(0)   // B(3) landed, RB(2) read
s_barrier
s_waitcnt vmcnt(40)   // W(2) landed
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[80:87], a[0:7], v[32:35], v16, v18 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 2 kh0 j0
ds_read_b128 a[64:67], v176 offset:49152   // B(3) j0 kh0 q0
ds_read_b128 a[68:71], v177 offset:49152   // B(3) j0 kh0 q1
ds_read_b128 a[72:75], v178 offset:49152   // B(3) j0 kh1 q0
ds_read_b128 a[76:79], v179 offset:49152   // B(3) j0 kh1 q1
ds_read_b128 a[80:83], v176 offset:53248   // B(3) j1 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[80:87], a[16:23], v[36:39], v16, v18 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 2 kh0 j1
ds_read_b128 a[84:87], v177 offset:53248   // B(3) j1 kh0 q1
ds_read_b128 a[88:91], v178 offset:53248   // B(3) j1 kh1 q0
ds_read_b128 a[92:95], v179 offset:53248   // B(3) j1 kh1 q1
ds_read_b128 a[96:99], v176 offset:57344   // B(3) j2 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[80:87], a[32:39], v[40:43], v16, v19 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 2 kh0 j2
ds_read_b128 a[100:103], v177 offset:57344   // B(3) j2 kh0 q1
ds_read_b128 a[104:107], v178 offset:57344   // B(3) j2 kh1 q0
ds_read_b128 a[108:111], v179 offset:57344   // B(3) j2 kh1 q1
ds_read_b128 a[112:115], v176 offset:61440   // B(3) j3 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[80:87], a[48:55], v[44:47], v16, v19 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 2 kh0 j3
ds_read_b128 a[116:119], v177 offset:61440   // B(3) j3 kh0 q1
ds_read_b128 a[120:123], v178 offset:61440   // B(3) j3 kh1 q0
ds_read_b128 a[124:127], v179 offset:61440   // B(3) j3 kh1 q1
ds_read_u8 v17, v14 offset:24   // SA(3) K half 0 (compact)
ds_read_u8 v201, v14 offset:28   // SA(3) K half 1 (compact)
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[88:95], a[8:15], v[32:35], v200, v18 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 2 kh1 j0
ds_read_b32 v20, v15 offset:768   // SB(3) group 0
ds_read_b32 v21, v15 offset:5888   // SB(3) group 1
s_add_u32 m0, s56, 16384
s_nop 0
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(7) copy 0 -> stage 1
s_add_u32 m0, s56, 17408
s_nop 0
buffer_load_dwordx4 v3, s[32:35], 0 offen offset:0 lds   // B(7) copy 1 -> stage 1
s_add_u32 m0, s56, 18432
s_nop 0
buffer_load_dwordx4 v4, s[32:35], 0 offen offset:0 lds   // B(7) copy 2 -> stage 1
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[88:95], a[24:31], v[36:39], v200, v18 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 2 kh1 j1
s_add_u32 m0, s56, 19456
s_nop 0
buffer_load_dwordx4 v5, s[32:35], 0 offen offset:0 lds   // B(7) copy 3 -> stage 1
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
s_add_u32 m0, s56, 32768
s_nop 0
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(8) copy 0 -> stage 2
s_add_u32 m0, s56, 33792
s_nop 0
buffer_load_dwordx4 v3, s[32:35], 0 offen offset:0 lds   // B(8) copy 1 -> stage 2
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[88:95], a[40:47], v[40:43], v200, v19 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 2 kh1 j2
s_add_u32 m0, s56, 34816
s_nop 0
buffer_load_dwordx4 v4, s[32:35], 0 offen offset:0 lds   // B(8) copy 2 -> stage 2
s_add_u32 m0, s56, 35840
s_nop 0
buffer_load_dwordx4 v5, s[32:35], 0 offen offset:0 lds   // B(8) copy 3 -> stage 2
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
buffer_load_dwordx4 v[64:67], v1, s[28:31], 0 offen offset:0   // W(5) part 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[88:95], a[56:63], v[44:47], v200, v19 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 2 kh1 j3
buffer_load_dwordx4 v[68:71], v1, s[28:31], 0 offen offset:1024   // W(5) part 1
buffer_load_dwordx4 v[72:75], v1, s[28:31], 0 offen offset:2048   // W(5) part 2
buffer_load_dwordx4 v[76:79], v1, s[28:31], 0 offen offset:3072   // W(5) part 3
s_add_u32 s28, s28, 4096
s_addc_u32 s29, s29, 0
/* K tile 3 */
s_waitcnt vmcnt(28) lgkmcnt(0)   // B(4) landed, RB(3) read
s_barrier
s_waitcnt vmcnt(16)   // W(3) landed
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[96:103], a[64:71], v[32:35], v17, v20 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 3 kh0 j0
ds_read_b128 a[0:3], v180 offset:0   // B(4) j0 kh0 q0
ds_read_b128 a[4:7], v181 offset:0   // B(4) j0 kh0 q1
ds_read_b128 a[8:11], v182 offset:0   // B(4) j0 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[96:103], a[80:87], v[36:39], v17, v20 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 3 kh0 j1
ds_read_b128 a[12:15], v183 offset:0   // B(4) j0 kh1 q1
ds_read_b128 a[16:19], v180 offset:4096   // B(4) j1 kh0 q0
ds_read_b128 a[20:23], v181 offset:4096   // B(4) j1 kh0 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[96:103], a[96:103], v[40:43], v17, v21 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 3 kh0 j2
ds_read_b128 a[24:27], v182 offset:4096   // B(4) j1 kh1 q0
ds_read_b128 a[28:31], v183 offset:4096   // B(4) j1 kh1 q1
ds_read_b128 a[32:35], v180 offset:8192   // B(4) j2 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[96:103], a[112:119], v[44:47], v17, v21 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 3 kh0 j3
ds_read_b128 a[36:39], v181 offset:8192   // B(4) j2 kh0 q1
ds_read_b128 a[40:43], v182 offset:8192   // B(4) j2 kh1 q0
ds_read_b128 a[44:47], v183 offset:8192   // B(4) j2 kh1 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[104:111], a[72:79], v[32:35], v201, v20 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 3 kh1 j0
ds_read_b128 a[48:51], v180 offset:12288   // B(4) j3 kh0 q0
ds_read_b128 a[52:55], v181 offset:12288   // B(4) j3 kh0 q1
ds_read_b128 a[56:59], v182 offset:12288   // B(4) j3 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[104:111], a[88:95], v[36:39], v201, v20 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 3 kh1 j1
ds_read_b128 a[60:63], v183 offset:12288   // B(4) j3 kh1 q1
ds_read_u8 v16, v14 offset:32   // SA(4) K half 0 (compact)
ds_read_u8 v200, v14 offset:36   // SA(4) K half 1 (compact)
ds_read_b32 v18, v15 offset:1024   // SB(4) group 0
ds_read_b32 v19, v15 offset:6144   // SB(4) group 1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[104:111], a[104:111], v[40:43], v201, v21 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 3 kh1 j2
buffer_load_dwordx4 v[80:83], v1, s[28:31], 0 offen offset:0   // W(6) part 0
buffer_load_dwordx4 v[84:87], v1, s[28:31], 0 offen offset:1024   // W(6) part 1
buffer_load_dwordx4 v[88:91], v1, s[28:31], 0 offen offset:2048   // W(6) part 2
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[104:111], a[120:127], v[44:47], v201, v21 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 3 kh1 j3
buffer_load_dwordx4 v[92:95], v1, s[28:31], 0 offen offset:3072   // W(6) part 3
s_add_u32 s28, s28, 4096
s_addc_u32 s29, s29, 0
/* K tile 4 */
s_waitcnt vmcnt(28) lgkmcnt(0)   // B(5) landed, RB(4) read
s_barrier
s_waitcnt vmcnt(16)   // W(4) landed
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[48:55], a[0:7], v[32:35], v16, v18 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 4 kh0 j0
ds_read_b128 a[64:67], v180 offset:16384   // B(5) j0 kh0 q0
ds_read_b128 a[68:71], v181 offset:16384   // B(5) j0 kh0 q1
ds_read_b128 a[72:75], v182 offset:16384   // B(5) j0 kh1 q0
ds_read_b128 a[76:79], v183 offset:16384   // B(5) j0 kh1 q1
ds_read_b128 a[80:83], v180 offset:20480   // B(5) j1 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[48:55], a[16:23], v[36:39], v16, v18 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 4 kh0 j1
ds_read_b128 a[84:87], v181 offset:20480   // B(5) j1 kh0 q1
ds_read_b128 a[88:91], v182 offset:20480   // B(5) j1 kh1 q0
ds_read_b128 a[92:95], v183 offset:20480   // B(5) j1 kh1 q1
ds_read_b128 a[96:99], v180 offset:24576   // B(5) j2 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[48:55], a[32:39], v[40:43], v16, v19 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 4 kh0 j2
ds_read_b128 a[100:103], v181 offset:24576   // B(5) j2 kh0 q1
ds_read_b128 a[104:107], v182 offset:24576   // B(5) j2 kh1 q0
ds_read_b128 a[108:111], v183 offset:24576   // B(5) j2 kh1 q1
ds_read_b128 a[112:115], v180 offset:28672   // B(5) j3 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[48:55], a[48:55], v[44:47], v16, v19 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 4 kh0 j3
ds_read_b128 a[116:119], v181 offset:28672   // B(5) j3 kh0 q1
ds_read_b128 a[120:123], v182 offset:28672   // B(5) j3 kh1 q0
ds_read_b128 a[124:127], v183 offset:28672   // B(5) j3 kh1 q1
ds_read_u8 v17, v14 offset:40   // SA(5) K half 0 (compact)
ds_read_u8 v201, v14 offset:44   // SA(5) K half 1 (compact)
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[56:63], a[8:15], v[32:35], v200, v18 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 4 kh1 j0
ds_read_b32 v20, v15 offset:1280   // SB(5) group 0
ds_read_b32 v21, v15 offset:6400   // SB(5) group 1
s_add_u32 m0, s56, 49152
s_nop 0
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(9) copy 0 -> stage 3
s_add_u32 m0, s56, 50176
s_nop 0
buffer_load_dwordx4 v3, s[32:35], 0 offen offset:0 lds   // B(9) copy 1 -> stage 3
s_add_u32 m0, s56, 51200
s_nop 0
buffer_load_dwordx4 v4, s[32:35], 0 offen offset:0 lds   // B(9) copy 2 -> stage 3
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[56:63], a[24:31], v[36:39], v200, v18 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 4 kh1 j1
s_add_u32 m0, s56, 52224
s_nop 0
buffer_load_dwordx4 v5, s[32:35], 0 offen offset:0 lds   // B(9) copy 3 -> stage 3
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
s_add_u32 m0, s56, 65536
s_nop 0
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(10) copy 0 -> stage 4
s_add_u32 m0, s56, 66560
s_nop 0
buffer_load_dwordx4 v3, s[32:35], 0 offen offset:0 lds   // B(10) copy 1 -> stage 4
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[56:63], a[40:47], v[40:43], v200, v19 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 4 kh1 j2
s_add_u32 m0, s56, 67584
s_nop 0
buffer_load_dwordx4 v4, s[32:35], 0 offen offset:0 lds   // B(10) copy 2 -> stage 4
s_add_u32 m0, s56, 68608
s_nop 0
buffer_load_dwordx4 v5, s[32:35], 0 offen offset:0 lds   // B(10) copy 3 -> stage 4
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
buffer_load_dwordx4 v[96:99], v1, s[28:31], 0 offen offset:0   // W(7) part 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[56:63], a[56:63], v[44:47], v200, v19 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 4 kh1 j3
buffer_load_dwordx4 v[100:103], v1, s[28:31], 0 offen offset:1024   // W(7) part 1
buffer_load_dwordx4 v[104:107], v1, s[28:31], 0 offen offset:2048   // W(7) part 2
buffer_load_dwordx4 v[108:111], v1, s[28:31], 0 offen offset:3072   // W(7) part 3
s_add_u32 s28, s28, 4096
s_addc_u32 s29, s29, 0
/* K tile 5 */
s_waitcnt vmcnt(36) lgkmcnt(0)   // B(6) landed, RB(5) read
s_barrier
s_waitcnt vmcnt(16)   // W(5) landed
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[64:71], a[64:71], v[32:35], v17, v20 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 5 kh0 j0
ds_read_b128 a[0:3], v176 offset:0   // B(6) j0 kh0 q0
ds_read_b128 a[4:7], v177 offset:0   // B(6) j0 kh0 q1
ds_read_b128 a[8:11], v178 offset:0   // B(6) j0 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[64:71], a[80:87], v[36:39], v17, v20 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 5 kh0 j1
ds_read_b128 a[12:15], v179 offset:0   // B(6) j0 kh1 q1
ds_read_b128 a[16:19], v176 offset:4096   // B(6) j1 kh0 q0
ds_read_b128 a[20:23], v177 offset:4096   // B(6) j1 kh0 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[64:71], a[96:103], v[40:43], v17, v21 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 5 kh0 j2
ds_read_b128 a[24:27], v178 offset:4096   // B(6) j1 kh1 q0
ds_read_b128 a[28:31], v179 offset:4096   // B(6) j1 kh1 q1
ds_read_b128 a[32:35], v176 offset:8192   // B(6) j2 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[64:71], a[112:119], v[44:47], v17, v21 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 5 kh0 j3
ds_read_b128 a[36:39], v177 offset:8192   // B(6) j2 kh0 q1
ds_read_b128 a[40:43], v178 offset:8192   // B(6) j2 kh1 q0
ds_read_b128 a[44:47], v179 offset:8192   // B(6) j2 kh1 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[72:79], a[72:79], v[32:35], v201, v20 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 5 kh1 j0
ds_read_b128 a[48:51], v176 offset:12288   // B(6) j3 kh0 q0
ds_read_b128 a[52:55], v177 offset:12288   // B(6) j3 kh0 q1
ds_read_b128 a[56:59], v178 offset:12288   // B(6) j3 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[72:79], a[88:95], v[36:39], v201, v20 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 5 kh1 j1
ds_read_b128 a[60:63], v179 offset:12288   // B(6) j3 kh1 q1
ds_read_u8 v16, v14 offset:48   // SA(6) K half 0 (compact)
ds_read_u8 v200, v14 offset:52   // SA(6) K half 1 (compact)
ds_read_b32 v18, v15 offset:1536   // SB(6) group 0
ds_read_b32 v19, v15 offset:6656   // SB(6) group 1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[72:79], a[104:111], v[40:43], v201, v21 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 5 kh1 j2
buffer_load_dwordx4 v[48:51], v1, s[28:31], 0 offen offset:0   // W(8) part 0
buffer_load_dwordx4 v[52:55], v1, s[28:31], 0 offen offset:1024   // W(8) part 1
buffer_load_dwordx4 v[56:59], v1, s[28:31], 0 offen offset:2048   // W(8) part 2
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[72:79], a[120:127], v[44:47], v201, v21 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 5 kh1 j3
buffer_load_dwordx4 v[60:63], v1, s[28:31], 0 offen offset:3072   // W(8) part 3
s_add_u32 s28, s28, 4096
s_addc_u32 s29, s29, 0
/* K tile 6 */
s_waitcnt vmcnt(28) lgkmcnt(0)   // B(7) landed, RB(6) read
s_barrier
s_waitcnt vmcnt(16)   // W(6) landed
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[80:87], a[0:7], v[32:35], v16, v18 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 6 kh0 j0
ds_read_b128 a[64:67], v176 offset:16384   // B(7) j0 kh0 q0
ds_read_b128 a[68:71], v177 offset:16384   // B(7) j0 kh0 q1
ds_read_b128 a[72:75], v178 offset:16384   // B(7) j0 kh1 q0
ds_read_b128 a[76:79], v179 offset:16384   // B(7) j0 kh1 q1
ds_read_b128 a[80:83], v176 offset:20480   // B(7) j1 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[80:87], a[16:23], v[36:39], v16, v18 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 6 kh0 j1
ds_read_b128 a[84:87], v177 offset:20480   // B(7) j1 kh0 q1
ds_read_b128 a[88:91], v178 offset:20480   // B(7) j1 kh1 q0
ds_read_b128 a[92:95], v179 offset:20480   // B(7) j1 kh1 q1
ds_read_b128 a[96:99], v176 offset:24576   // B(7) j2 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[80:87], a[32:39], v[40:43], v16, v19 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 6 kh0 j2
ds_read_b128 a[100:103], v177 offset:24576   // B(7) j2 kh0 q1
ds_read_b128 a[104:107], v178 offset:24576   // B(7) j2 kh1 q0
ds_read_b128 a[108:111], v179 offset:24576   // B(7) j2 kh1 q1
ds_read_b128 a[112:115], v176 offset:28672   // B(7) j3 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[80:87], a[48:55], v[44:47], v16, v19 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 6 kh0 j3
ds_read_b128 a[116:119], v177 offset:28672   // B(7) j3 kh0 q1
ds_read_b128 a[120:123], v178 offset:28672   // B(7) j3 kh1 q0
ds_read_b128 a[124:127], v179 offset:28672   // B(7) j3 kh1 q1
ds_read_u8 v17, v14 offset:56   // SA(7) K half 0 (compact)
ds_read_u8 v201, v14 offset:60   // SA(7) K half 1 (compact)
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[88:95], a[8:15], v[32:35], v200, v18 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 6 kh1 j0
ds_read_b32 v20, v15 offset:1792   // SB(7) group 0
ds_read_b32 v21, v15 offset:6912   // SB(7) group 1
s_add_u32 m0, s56, 81920
s_nop 0
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(11) copy 0 -> stage 5
s_add_u32 m0, s56, 82944
s_nop 0
buffer_load_dwordx4 v3, s[32:35], 0 offen offset:0 lds   // B(11) copy 1 -> stage 5
s_add_u32 m0, s56, 83968
s_nop 0
buffer_load_dwordx4 v4, s[32:35], 0 offen offset:0 lds   // B(11) copy 2 -> stage 5
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[88:95], a[24:31], v[36:39], v200, v18 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 6 kh1 j1
s_add_u32 m0, s56, 84992
s_nop 0
buffer_load_dwordx4 v5, s[32:35], 0 offen offset:0 lds   // B(11) copy 3 -> stage 5
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
s_add_u32 m0, s56, 0
s_nop 0
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(12) copy 0 -> stage 0
s_add_u32 m0, s56, 1024
s_nop 0
buffer_load_dwordx4 v3, s[32:35], 0 offen offset:0 lds   // B(12) copy 1 -> stage 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[88:95], a[40:47], v[40:43], v200, v19 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 6 kh1 j2
s_add_u32 m0, s56, 2048
s_nop 0
buffer_load_dwordx4 v4, s[32:35], 0 offen offset:0 lds   // B(12) copy 2 -> stage 0
s_add_u32 m0, s56, 3072
s_nop 0
buffer_load_dwordx4 v5, s[32:35], 0 offen offset:0 lds   // B(12) copy 3 -> stage 0
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
buffer_load_dwordx4 v[64:67], v1, s[28:31], 0 offen offset:0   // W(9) part 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[88:95], a[56:63], v[44:47], v200, v19 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 6 kh1 j3
buffer_load_dwordx4 v[68:71], v1, s[28:31], 0 offen offset:1024   // W(9) part 1
buffer_load_dwordx4 v[72:75], v1, s[28:31], 0 offen offset:2048   // W(9) part 2
buffer_load_dwordx4 v[76:79], v1, s[28:31], 0 offen offset:3072   // W(9) part 3
s_add_u32 s28, s28, 4096
s_addc_u32 s29, s29, 0
/* K tile 7 */
s_waitcnt vmcnt(36) lgkmcnt(0)   // B(8) landed, RB(7) read
s_barrier
s_waitcnt vmcnt(16)   // W(7) landed
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[96:103], a[64:71], v[32:35], v17, v20 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 7 kh0 j0
ds_read_b128 a[0:3], v176 offset:32768   // B(8) j0 kh0 q0
ds_read_b128 a[4:7], v177 offset:32768   // B(8) j0 kh0 q1
ds_read_b128 a[8:11], v178 offset:32768   // B(8) j0 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[96:103], a[80:87], v[36:39], v17, v20 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 7 kh0 j1
ds_read_b128 a[12:15], v179 offset:32768   // B(8) j0 kh1 q1
ds_read_b128 a[16:19], v176 offset:36864   // B(8) j1 kh0 q0
ds_read_b128 a[20:23], v177 offset:36864   // B(8) j1 kh0 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[96:103], a[96:103], v[40:43], v17, v21 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 7 kh0 j2
ds_read_b128 a[24:27], v178 offset:36864   // B(8) j1 kh1 q0
ds_read_b128 a[28:31], v179 offset:36864   // B(8) j1 kh1 q1
ds_read_b128 a[32:35], v176 offset:40960   // B(8) j2 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[96:103], a[112:119], v[44:47], v17, v21 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 7 kh0 j3
ds_read_b128 a[36:39], v177 offset:40960   // B(8) j2 kh0 q1
ds_read_b128 a[40:43], v178 offset:40960   // B(8) j2 kh1 q0
ds_read_b128 a[44:47], v179 offset:40960   // B(8) j2 kh1 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[104:111], a[72:79], v[32:35], v201, v20 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 7 kh1 j0
ds_read_b128 a[48:51], v176 offset:45056   // B(8) j3 kh0 q0
ds_read_b128 a[52:55], v177 offset:45056   // B(8) j3 kh0 q1
ds_read_b128 a[56:59], v178 offset:45056   // B(8) j3 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[104:111], a[88:95], v[36:39], v201, v20 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 7 kh1 j1
ds_read_b128 a[60:63], v179 offset:45056   // B(8) j3 kh1 q1
ds_read_u8 v16, v14 offset:64   // SA(8) K half 0 (compact)
ds_read_u8 v200, v14 offset:68   // SA(8) K half 1 (compact)
ds_read_b32 v18, v15 offset:2048   // SB(8) group 0
ds_read_b32 v19, v15 offset:7168   // SB(8) group 1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[104:111], a[104:111], v[40:43], v201, v21 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 7 kh1 j2
buffer_load_dwordx4 v[80:83], v1, s[28:31], 0 offen offset:0   // W(10) part 0
buffer_load_dwordx4 v[84:87], v1, s[28:31], 0 offen offset:1024   // W(10) part 1
buffer_load_dwordx4 v[88:91], v1, s[28:31], 0 offen offset:2048   // W(10) part 2
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[104:111], a[120:127], v[44:47], v201, v21 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 7 kh1 j3
buffer_load_dwordx4 v[92:95], v1, s[28:31], 0 offen offset:3072   // W(10) part 3
s_add_u32 s28, s28, 4096
s_addc_u32 s29, s29, 0
/* K tile 8 */
s_waitcnt vmcnt(28) lgkmcnt(0)   // B(9) landed, RB(8) read
s_barrier
s_waitcnt vmcnt(16)   // W(8) landed
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[48:55], a[0:7], v[32:35], v16, v18 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 8 kh0 j0
ds_read_b128 a[64:67], v176 offset:49152   // B(9) j0 kh0 q0
ds_read_b128 a[68:71], v177 offset:49152   // B(9) j0 kh0 q1
ds_read_b128 a[72:75], v178 offset:49152   // B(9) j0 kh1 q0
ds_read_b128 a[76:79], v179 offset:49152   // B(9) j0 kh1 q1
ds_read_b128 a[80:83], v176 offset:53248   // B(9) j1 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[48:55], a[16:23], v[36:39], v16, v18 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 8 kh0 j1
ds_read_b128 a[84:87], v177 offset:53248   // B(9) j1 kh0 q1
ds_read_b128 a[88:91], v178 offset:53248   // B(9) j1 kh1 q0
ds_read_b128 a[92:95], v179 offset:53248   // B(9) j1 kh1 q1
ds_read_b128 a[96:99], v176 offset:57344   // B(9) j2 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[48:55], a[32:39], v[40:43], v16, v19 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 8 kh0 j2
ds_read_b128 a[100:103], v177 offset:57344   // B(9) j2 kh0 q1
ds_read_b128 a[104:107], v178 offset:57344   // B(9) j2 kh1 q0
ds_read_b128 a[108:111], v179 offset:57344   // B(9) j2 kh1 q1
ds_read_b128 a[112:115], v176 offset:61440   // B(9) j3 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[48:55], a[48:55], v[44:47], v16, v19 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 8 kh0 j3
ds_read_b128 a[116:119], v177 offset:61440   // B(9) j3 kh0 q1
ds_read_b128 a[120:123], v178 offset:61440   // B(9) j3 kh1 q0
ds_read_b128 a[124:127], v179 offset:61440   // B(9) j3 kh1 q1
ds_read_u8 v17, v14 offset:72   // SA(9) K half 0 (compact)
ds_read_u8 v201, v14 offset:76   // SA(9) K half 1 (compact)
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[56:63], a[8:15], v[32:35], v200, v18 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 8 kh1 j0
ds_read_b32 v20, v15 offset:2304   // SB(9) group 0
ds_read_b32 v21, v15 offset:7424   // SB(9) group 1
s_add_u32 m0, s56, 16384
s_nop 0
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(13) copy 0 -> stage 1
s_add_u32 m0, s56, 17408
s_nop 0
buffer_load_dwordx4 v3, s[32:35], 0 offen offset:0 lds   // B(13) copy 1 -> stage 1
s_add_u32 m0, s56, 18432
s_nop 0
buffer_load_dwordx4 v4, s[32:35], 0 offen offset:0 lds   // B(13) copy 2 -> stage 1
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[56:63], a[24:31], v[36:39], v200, v18 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 8 kh1 j1
s_add_u32 m0, s56, 19456
s_nop 0
buffer_load_dwordx4 v5, s[32:35], 0 offen offset:0 lds   // B(13) copy 3 -> stage 1
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
s_add_u32 m0, s56, 32768
s_nop 0
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(14) copy 0 -> stage 2
s_add_u32 m0, s56, 33792
s_nop 0
buffer_load_dwordx4 v3, s[32:35], 0 offen offset:0 lds   // B(14) copy 1 -> stage 2
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[56:63], a[40:47], v[40:43], v200, v19 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 8 kh1 j2
s_add_u32 m0, s56, 34816
s_nop 0
buffer_load_dwordx4 v4, s[32:35], 0 offen offset:0 lds   // B(14) copy 2 -> stage 2
s_add_u32 m0, s56, 35840
s_nop 0
buffer_load_dwordx4 v5, s[32:35], 0 offen offset:0 lds   // B(14) copy 3 -> stage 2
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
buffer_load_dwordx4 v[96:99], v1, s[28:31], 0 offen offset:0   // W(11) part 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[56:63], a[56:63], v[44:47], v200, v19 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 8 kh1 j3
buffer_load_dwordx4 v[100:103], v1, s[28:31], 0 offen offset:1024   // W(11) part 1
buffer_load_dwordx4 v[104:107], v1, s[28:31], 0 offen offset:2048   // W(11) part 2
buffer_load_dwordx4 v[108:111], v1, s[28:31], 0 offen offset:3072   // W(11) part 3
s_add_u32 s28, s28, 4096
s_addc_u32 s29, s29, 0
/* K tile 9 */
s_waitcnt vmcnt(36) lgkmcnt(0)   // B(10) landed, RB(9) read
s_barrier
s_waitcnt vmcnt(16)   // W(9) landed
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[64:71], a[64:71], v[32:35], v17, v20 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 9 kh0 j0
ds_read_b128 a[0:3], v180 offset:0   // B(10) j0 kh0 q0
ds_read_b128 a[4:7], v181 offset:0   // B(10) j0 kh0 q1
ds_read_b128 a[8:11], v182 offset:0   // B(10) j0 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[64:71], a[80:87], v[36:39], v17, v20 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 9 kh0 j1
ds_read_b128 a[12:15], v183 offset:0   // B(10) j0 kh1 q1
ds_read_b128 a[16:19], v180 offset:4096   // B(10) j1 kh0 q0
ds_read_b128 a[20:23], v181 offset:4096   // B(10) j1 kh0 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[64:71], a[96:103], v[40:43], v17, v21 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 9 kh0 j2
ds_read_b128 a[24:27], v182 offset:4096   // B(10) j1 kh1 q0
ds_read_b128 a[28:31], v183 offset:4096   // B(10) j1 kh1 q1
ds_read_b128 a[32:35], v180 offset:8192   // B(10) j2 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[64:71], a[112:119], v[44:47], v17, v21 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 9 kh0 j3
ds_read_b128 a[36:39], v181 offset:8192   // B(10) j2 kh0 q1
ds_read_b128 a[40:43], v182 offset:8192   // B(10) j2 kh1 q0
ds_read_b128 a[44:47], v183 offset:8192   // B(10) j2 kh1 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[72:79], a[72:79], v[32:35], v201, v20 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 9 kh1 j0
ds_read_b128 a[48:51], v180 offset:12288   // B(10) j3 kh0 q0
ds_read_b128 a[52:55], v181 offset:12288   // B(10) j3 kh0 q1
ds_read_b128 a[56:59], v182 offset:12288   // B(10) j3 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[72:79], a[88:95], v[36:39], v201, v20 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 9 kh1 j1
ds_read_b128 a[60:63], v183 offset:12288   // B(10) j3 kh1 q1
ds_read_u8 v16, v14 offset:80   // SA(10) K half 0 (compact)
ds_read_u8 v200, v14 offset:84   // SA(10) K half 1 (compact)
ds_read_b32 v18, v15 offset:2560   // SB(10) group 0
ds_read_b32 v19, v15 offset:7680   // SB(10) group 1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[72:79], a[104:111], v[40:43], v201, v21 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 9 kh1 j2
buffer_load_dwordx4 v[48:51], v1, s[28:31], 0 offen offset:0   // W(12) part 0
buffer_load_dwordx4 v[52:55], v1, s[28:31], 0 offen offset:1024   // W(12) part 1
buffer_load_dwordx4 v[56:59], v1, s[28:31], 0 offen offset:2048   // W(12) part 2
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[72:79], a[120:127], v[44:47], v201, v21 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 9 kh1 j3
buffer_load_dwordx4 v[60:63], v1, s[28:31], 0 offen offset:3072   // W(12) part 3
s_add_u32 s28, s28, 4096
s_addc_u32 s29, s29, 0
/* K tile 10 */
s_waitcnt vmcnt(28) lgkmcnt(0)   // B(11) landed, RB(10) read
s_barrier
s_waitcnt vmcnt(16)   // W(10) landed
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[80:87], a[0:7], v[32:35], v16, v18 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 10 kh0 j0
ds_read_b128 a[64:67], v180 offset:16384   // B(11) j0 kh0 q0
ds_read_b128 a[68:71], v181 offset:16384   // B(11) j0 kh0 q1
ds_read_b128 a[72:75], v182 offset:16384   // B(11) j0 kh1 q0
ds_read_b128 a[76:79], v183 offset:16384   // B(11) j0 kh1 q1
ds_read_b128 a[80:83], v180 offset:20480   // B(11) j1 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[80:87], a[16:23], v[36:39], v16, v18 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 10 kh0 j1
ds_read_b128 a[84:87], v181 offset:20480   // B(11) j1 kh0 q1
ds_read_b128 a[88:91], v182 offset:20480   // B(11) j1 kh1 q0
ds_read_b128 a[92:95], v183 offset:20480   // B(11) j1 kh1 q1
ds_read_b128 a[96:99], v180 offset:24576   // B(11) j2 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[80:87], a[32:39], v[40:43], v16, v19 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 10 kh0 j2
ds_read_b128 a[100:103], v181 offset:24576   // B(11) j2 kh0 q1
ds_read_b128 a[104:107], v182 offset:24576   // B(11) j2 kh1 q0
ds_read_b128 a[108:111], v183 offset:24576   // B(11) j2 kh1 q1
ds_read_b128 a[112:115], v180 offset:28672   // B(11) j3 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[80:87], a[48:55], v[44:47], v16, v19 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 10 kh0 j3
ds_read_b128 a[116:119], v181 offset:28672   // B(11) j3 kh0 q1
ds_read_b128 a[120:123], v182 offset:28672   // B(11) j3 kh1 q0
ds_read_b128 a[124:127], v183 offset:28672   // B(11) j3 kh1 q1
ds_read_u8 v17, v14 offset:88   // SA(11) K half 0 (compact)
ds_read_u8 v201, v14 offset:92   // SA(11) K half 1 (compact)
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[88:95], a[8:15], v[32:35], v200, v18 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 10 kh1 j0
ds_read_b32 v20, v15 offset:2816   // SB(11) group 0
ds_read_b32 v21, v15 offset:7936   // SB(11) group 1
s_add_u32 m0, s56, 49152
s_nop 0
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(15) copy 0 -> stage 3
s_add_u32 m0, s56, 50176
s_nop 0
buffer_load_dwordx4 v3, s[32:35], 0 offen offset:0 lds   // B(15) copy 1 -> stage 3
s_add_u32 m0, s56, 51200
s_nop 0
buffer_load_dwordx4 v4, s[32:35], 0 offen offset:0 lds   // B(15) copy 2 -> stage 3
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[88:95], a[24:31], v[36:39], v200, v18 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 10 kh1 j1
s_add_u32 m0, s56, 52224
s_nop 0
buffer_load_dwordx4 v5, s[32:35], 0 offen offset:0 lds   // B(15) copy 3 -> stage 3
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
s_add_u32 m0, s56, 65536
s_nop 0
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(16) copy 0 -> stage 4
s_add_u32 m0, s56, 66560
s_nop 0
buffer_load_dwordx4 v3, s[32:35], 0 offen offset:0 lds   // B(16) copy 1 -> stage 4
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[88:95], a[40:47], v[40:43], v200, v19 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 10 kh1 j2
s_add_u32 m0, s56, 67584
s_nop 0
buffer_load_dwordx4 v4, s[32:35], 0 offen offset:0 lds   // B(16) copy 2 -> stage 4
s_add_u32 m0, s56, 68608
s_nop 0
buffer_load_dwordx4 v5, s[32:35], 0 offen offset:0 lds   // B(16) copy 3 -> stage 4
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
buffer_load_dwordx4 v[64:67], v1, s[28:31], 0 offen offset:0   // W(13) part 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[88:95], a[56:63], v[44:47], v200, v19 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 10 kh1 j3
buffer_load_dwordx4 v[68:71], v1, s[28:31], 0 offen offset:1024   // W(13) part 1
buffer_load_dwordx4 v[72:75], v1, s[28:31], 0 offen offset:2048   // W(13) part 2
buffer_load_dwordx4 v[76:79], v1, s[28:31], 0 offen offset:3072   // W(13) part 3
s_add_u32 s28, s28, 4096
s_addc_u32 s29, s29, 0
/* K tile 11 */
s_waitcnt vmcnt(36) lgkmcnt(0)   // B(12) landed, RB(11) read
s_barrier
s_waitcnt vmcnt(16)   // W(11) landed
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[96:103], a[64:71], v[32:35], v17, v20 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 11 kh0 j0
ds_read_b128 a[0:3], v176 offset:0   // B(12) j0 kh0 q0
ds_read_b128 a[4:7], v177 offset:0   // B(12) j0 kh0 q1
ds_read_b128 a[8:11], v178 offset:0   // B(12) j0 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[96:103], a[80:87], v[36:39], v17, v20 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 11 kh0 j1
ds_read_b128 a[12:15], v179 offset:0   // B(12) j0 kh1 q1
ds_read_b128 a[16:19], v176 offset:4096   // B(12) j1 kh0 q0
ds_read_b128 a[20:23], v177 offset:4096   // B(12) j1 kh0 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[96:103], a[96:103], v[40:43], v17, v21 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 11 kh0 j2
ds_read_b128 a[24:27], v178 offset:4096   // B(12) j1 kh1 q0
ds_read_b128 a[28:31], v179 offset:4096   // B(12) j1 kh1 q1
ds_read_b128 a[32:35], v176 offset:8192   // B(12) j2 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[96:103], a[112:119], v[44:47], v17, v21 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 11 kh0 j3
ds_read_b128 a[36:39], v177 offset:8192   // B(12) j2 kh0 q1
ds_read_b128 a[40:43], v178 offset:8192   // B(12) j2 kh1 q0
ds_read_b128 a[44:47], v179 offset:8192   // B(12) j2 kh1 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[104:111], a[72:79], v[32:35], v201, v20 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 11 kh1 j0
ds_read_b128 a[48:51], v176 offset:12288   // B(12) j3 kh0 q0
ds_read_b128 a[52:55], v177 offset:12288   // B(12) j3 kh0 q1
ds_read_b128 a[56:59], v178 offset:12288   // B(12) j3 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[104:111], a[88:95], v[36:39], v201, v20 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 11 kh1 j1
ds_read_b128 a[60:63], v179 offset:12288   // B(12) j3 kh1 q1
ds_read_u8 v16, v14 offset:96   // SA(12) K half 0 (compact)
ds_read_u8 v200, v14 offset:100   // SA(12) K half 1 (compact)
ds_read_b32 v18, v15 offset:3072   // SB(12) group 0
ds_read_b32 v19, v15 offset:8192   // SB(12) group 1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[104:111], a[104:111], v[40:43], v201, v21 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 11 kh1 j2
buffer_load_dwordx4 v[80:83], v1, s[28:31], 0 offen offset:0   // W(14) part 0
buffer_load_dwordx4 v[84:87], v1, s[28:31], 0 offen offset:1024   // W(14) part 1
buffer_load_dwordx4 v[88:91], v1, s[28:31], 0 offen offset:2048   // W(14) part 2
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[104:111], a[120:127], v[44:47], v201, v21 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 11 kh1 j3
buffer_load_dwordx4 v[92:95], v1, s[28:31], 0 offen offset:3072   // W(14) part 3
s_add_u32 s28, s28, 4096
s_addc_u32 s29, s29, 0
/* K tile 12 */
s_waitcnt vmcnt(28) lgkmcnt(0)   // B(13) landed, RB(12) read
s_barrier
s_waitcnt vmcnt(16)   // W(12) landed
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[48:55], a[0:7], v[32:35], v16, v18 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 12 kh0 j0
ds_read_b128 a[64:67], v176 offset:16384   // B(13) j0 kh0 q0
ds_read_b128 a[68:71], v177 offset:16384   // B(13) j0 kh0 q1
ds_read_b128 a[72:75], v178 offset:16384   // B(13) j0 kh1 q0
ds_read_b128 a[76:79], v179 offset:16384   // B(13) j0 kh1 q1
ds_read_b128 a[80:83], v176 offset:20480   // B(13) j1 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[48:55], a[16:23], v[36:39], v16, v18 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 12 kh0 j1
ds_read_b128 a[84:87], v177 offset:20480   // B(13) j1 kh0 q1
ds_read_b128 a[88:91], v178 offset:20480   // B(13) j1 kh1 q0
ds_read_b128 a[92:95], v179 offset:20480   // B(13) j1 kh1 q1
ds_read_b128 a[96:99], v176 offset:24576   // B(13) j2 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[48:55], a[32:39], v[40:43], v16, v19 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 12 kh0 j2
ds_read_b128 a[100:103], v177 offset:24576   // B(13) j2 kh0 q1
ds_read_b128 a[104:107], v178 offset:24576   // B(13) j2 kh1 q0
ds_read_b128 a[108:111], v179 offset:24576   // B(13) j2 kh1 q1
ds_read_b128 a[112:115], v176 offset:28672   // B(13) j3 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[48:55], a[48:55], v[44:47], v16, v19 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 12 kh0 j3
ds_read_b128 a[116:119], v177 offset:28672   // B(13) j3 kh0 q1
ds_read_b128 a[120:123], v178 offset:28672   // B(13) j3 kh1 q0
ds_read_b128 a[124:127], v179 offset:28672   // B(13) j3 kh1 q1
ds_read_u8 v17, v14 offset:104   // SA(13) K half 0 (compact)
ds_read_u8 v201, v14 offset:108   // SA(13) K half 1 (compact)
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[56:63], a[8:15], v[32:35], v200, v18 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 12 kh1 j0
ds_read_b32 v20, v15 offset:3328   // SB(13) group 0
ds_read_b32 v21, v15 offset:8448   // SB(13) group 1
s_add_u32 m0, s56, 81920
s_nop 0
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(17) copy 0 -> stage 5
s_add_u32 m0, s56, 82944
s_nop 0
buffer_load_dwordx4 v3, s[32:35], 0 offen offset:0 lds   // B(17) copy 1 -> stage 5
s_add_u32 m0, s56, 83968
s_nop 0
buffer_load_dwordx4 v4, s[32:35], 0 offen offset:0 lds   // B(17) copy 2 -> stage 5
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[56:63], a[24:31], v[36:39], v200, v18 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 12 kh1 j1
s_add_u32 m0, s56, 84992
s_nop 0
buffer_load_dwordx4 v5, s[32:35], 0 offen offset:0 lds   // B(17) copy 3 -> stage 5
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
s_add_u32 m0, s56, 0
s_nop 0
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(18) copy 0 -> stage 0
s_add_u32 m0, s56, 1024
s_nop 0
buffer_load_dwordx4 v3, s[32:35], 0 offen offset:0 lds   // B(18) copy 1 -> stage 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[56:63], a[40:47], v[40:43], v200, v19 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 12 kh1 j2
s_add_u32 m0, s56, 2048
s_nop 0
buffer_load_dwordx4 v4, s[32:35], 0 offen offset:0 lds   // B(18) copy 2 -> stage 0
s_add_u32 m0, s56, 3072
s_nop 0
buffer_load_dwordx4 v5, s[32:35], 0 offen offset:0 lds   // B(18) copy 3 -> stage 0
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
buffer_load_dwordx4 v[96:99], v1, s[28:31], 0 offen offset:0   // W(15) part 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[56:63], a[56:63], v[44:47], v200, v19 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 12 kh1 j3
buffer_load_dwordx4 v[100:103], v1, s[28:31], 0 offen offset:1024   // W(15) part 1
buffer_load_dwordx4 v[104:107], v1, s[28:31], 0 offen offset:2048   // W(15) part 2
buffer_load_dwordx4 v[108:111], v1, s[28:31], 0 offen offset:3072   // W(15) part 3
s_add_u32 s28, s28, 4096
s_addc_u32 s29, s29, 0
/* K tile 13 */
s_waitcnt vmcnt(36) lgkmcnt(0)   // B(14) landed, RB(13) read
s_barrier
s_waitcnt vmcnt(16)   // W(13) landed
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[64:71], a[64:71], v[32:35], v17, v20 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 13 kh0 j0
ds_read_b128 a[0:3], v176 offset:32768   // B(14) j0 kh0 q0
ds_read_b128 a[4:7], v177 offset:32768   // B(14) j0 kh0 q1
ds_read_b128 a[8:11], v178 offset:32768   // B(14) j0 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[64:71], a[80:87], v[36:39], v17, v20 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 13 kh0 j1
ds_read_b128 a[12:15], v179 offset:32768   // B(14) j0 kh1 q1
ds_read_b128 a[16:19], v176 offset:36864   // B(14) j1 kh0 q0
ds_read_b128 a[20:23], v177 offset:36864   // B(14) j1 kh0 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[64:71], a[96:103], v[40:43], v17, v21 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 13 kh0 j2
ds_read_b128 a[24:27], v178 offset:36864   // B(14) j1 kh1 q0
ds_read_b128 a[28:31], v179 offset:36864   // B(14) j1 kh1 q1
ds_read_b128 a[32:35], v176 offset:40960   // B(14) j2 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[64:71], a[112:119], v[44:47], v17, v21 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 13 kh0 j3
ds_read_b128 a[36:39], v177 offset:40960   // B(14) j2 kh0 q1
ds_read_b128 a[40:43], v178 offset:40960   // B(14) j2 kh1 q0
ds_read_b128 a[44:47], v179 offset:40960   // B(14) j2 kh1 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[72:79], a[72:79], v[32:35], v201, v20 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 13 kh1 j0
ds_read_b128 a[48:51], v176 offset:45056   // B(14) j3 kh0 q0
ds_read_b128 a[52:55], v177 offset:45056   // B(14) j3 kh0 q1
ds_read_b128 a[56:59], v178 offset:45056   // B(14) j3 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[72:79], a[88:95], v[36:39], v201, v20 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 13 kh1 j1
ds_read_b128 a[60:63], v179 offset:45056   // B(14) j3 kh1 q1
ds_read_u8 v16, v14 offset:112   // SA(14) K half 0 (compact)
ds_read_u8 v200, v14 offset:116   // SA(14) K half 1 (compact)
ds_read_b32 v18, v15 offset:3584   // SB(14) group 0
ds_read_b32 v19, v15 offset:8704   // SB(14) group 1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[72:79], a[104:111], v[40:43], v201, v21 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 13 kh1 j2
buffer_load_dwordx4 v[48:51], v1, s[28:31], 0 offen offset:0   // W(16) part 0
buffer_load_dwordx4 v[52:55], v1, s[28:31], 0 offen offset:1024   // W(16) part 1
buffer_load_dwordx4 v[56:59], v1, s[28:31], 0 offen offset:2048   // W(16) part 2
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[72:79], a[120:127], v[44:47], v201, v21 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 13 kh1 j3
buffer_load_dwordx4 v[60:63], v1, s[28:31], 0 offen offset:3072   // W(16) part 3
s_add_u32 s28, s28, 4096
s_addc_u32 s29, s29, 0
/* K tile 14 */
s_waitcnt vmcnt(28) lgkmcnt(0)   // B(15) landed, RB(14) read
s_barrier
s_waitcnt vmcnt(16)   // W(14) landed
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[80:87], a[0:7], v[32:35], v16, v18 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 14 kh0 j0
ds_read_b128 a[64:67], v176 offset:49152   // B(15) j0 kh0 q0
ds_read_b128 a[68:71], v177 offset:49152   // B(15) j0 kh0 q1
ds_read_b128 a[72:75], v178 offset:49152   // B(15) j0 kh1 q0
ds_read_b128 a[76:79], v179 offset:49152   // B(15) j0 kh1 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[80:87], a[16:23], v[36:39], v16, v18 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 14 kh0 j1
ds_read_b128 a[80:83], v176 offset:53248   // B(15) j1 kh0 q0
ds_read_b128 a[84:87], v177 offset:53248   // B(15) j1 kh0 q1
ds_read_b128 a[88:91], v178 offset:53248   // B(15) j1 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[80:87], a[32:39], v[40:43], v16, v19 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 14 kh0 j2
ds_read_b128 a[92:95], v179 offset:53248   // B(15) j1 kh1 q1
ds_read_b128 a[96:99], v176 offset:57344   // B(15) j2 kh0 q0
ds_read_b128 a[100:103], v177 offset:57344   // B(15) j2 kh0 q1
ds_read_b128 a[104:107], v178 offset:57344   // B(15) j2 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[80:87], a[48:55], v[44:47], v16, v19 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 14 kh0 j3
ds_read_b128 a[108:111], v179 offset:57344   // B(15) j2 kh1 q1
ds_read_b128 a[112:115], v176 offset:61440   // B(15) j3 kh0 q0
ds_read_b128 a[116:119], v177 offset:61440   // B(15) j3 kh0 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[88:95], a[8:15], v[32:35], v200, v18 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 14 kh1 j0
ds_read_b128 a[120:123], v178 offset:61440   // B(15) j3 kh1 q0
ds_read_b128 a[124:127], v179 offset:61440   // B(15) j3 kh1 q1
ds_read_u8 v17, v14 offset:120   // SA(15) K half 0 (compact)
ds_read_u8 v201, v14 offset:124   // SA(15) K half 1 (compact)
ds_read_b32 v20, v15 offset:3840   // SB(15) group 0
ds_read_b32 v21, v15 offset:8960   // SB(15) group 1
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[88:95], a[24:31], v[36:39], v200, v18 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 14 kh1 j1
s_add_u32 m0, s56, 16384
s_nop 0
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(19) copy 0 -> stage 1
s_add_u32 m0, s56, 17408
s_nop 0
buffer_load_dwordx4 v3, s[32:35], 0 offen offset:0 lds   // B(19) copy 1 -> stage 1
s_add_u32 m0, s56, 18432
s_nop 0
buffer_load_dwordx4 v4, s[32:35], 0 offen offset:0 lds   // B(19) copy 2 -> stage 1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[88:95], a[40:47], v[40:43], v200, v19 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 14 kh1 j2
s_add_u32 m0, s56, 19456
s_nop 0
buffer_load_dwordx4 v5, s[32:35], 0 offen offset:0 lds   // B(19) copy 3 -> stage 1
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
buffer_load_dwordx4 v[64:67], v1, s[28:31], 0 offen offset:0   // W(17) part 0
buffer_load_dwordx4 v[68:71], v1, s[28:31], 0 offen offset:1024   // W(17) part 1
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[88:95], a[56:63], v[44:47], v200, v19 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 14 kh1 j3
buffer_load_dwordx4 v[72:75], v1, s[28:31], 0 offen offset:2048   // W(17) part 2
buffer_load_dwordx4 v[76:79], v1, s[28:31], 0 offen offset:3072   // W(17) part 3
s_add_u32 s28, s28, 4096
s_addc_u32 s29, s29, 0
/* K tile 15 */
s_waitcnt vmcnt(32) lgkmcnt(0)   // B(16) landed, RB(15) read
s_barrier
s_waitcnt vmcnt(12)   // W(15) landed
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[96:103], a[64:71], v[32:35], v17, v20 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 15 kh0 j0
ds_read_b128 a[0:3], v180 offset:0   // B(16) j0 kh0 q0
ds_read_b128 a[4:7], v181 offset:0   // B(16) j0 kh0 q1
ds_read_b128 a[8:11], v182 offset:0   // B(16) j0 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[96:103], a[80:87], v[36:39], v17, v20 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 15 kh0 j1
ds_read_b128 a[12:15], v183 offset:0   // B(16) j0 kh1 q1
ds_read_b128 a[16:19], v180 offset:4096   // B(16) j1 kh0 q0
ds_read_b128 a[20:23], v181 offset:4096   // B(16) j1 kh0 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[96:103], a[96:103], v[40:43], v17, v21 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 15 kh0 j2
ds_read_b128 a[24:27], v182 offset:4096   // B(16) j1 kh1 q0
ds_read_b128 a[28:31], v183 offset:4096   // B(16) j1 kh1 q1
ds_read_b128 a[32:35], v180 offset:8192   // B(16) j2 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[96:103], a[112:119], v[44:47], v17, v21 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 15 kh0 j3
ds_read_b128 a[36:39], v181 offset:8192   // B(16) j2 kh0 q1
ds_read_b128 a[40:43], v182 offset:8192   // B(16) j2 kh1 q0
ds_read_b128 a[44:47], v183 offset:8192   // B(16) j2 kh1 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[104:111], a[72:79], v[32:35], v201, v20 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 15 kh1 j0
ds_read_b128 a[48:51], v180 offset:12288   // B(16) j3 kh0 q0
ds_read_b128 a[52:55], v181 offset:12288   // B(16) j3 kh0 q1
ds_read_b128 a[56:59], v182 offset:12288   // B(16) j3 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[104:111], a[88:95], v[36:39], v201, v20 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 15 kh1 j1
ds_read_b128 a[60:63], v183 offset:12288   // B(16) j3 kh1 q1
ds_read_u8 v16, v14 offset:128   // SA(16) K half 0 (compact)
ds_read_u8 v200, v14 offset:132   // SA(16) K half 1 (compact)
ds_read_b32 v18, v15 offset:4096   // SB(16) group 0
ds_read_b32 v19, v15 offset:9216   // SB(16) group 1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[104:111], a[104:111], v[40:43], v201, v21 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 15 kh1 j2
buffer_load_dwordx4 v[80:83], v1, s[28:31], 0 offen offset:0   // W(18) part 0
buffer_load_dwordx4 v[84:87], v1, s[28:31], 0 offen offset:1024   // W(18) part 1
buffer_load_dwordx4 v[88:91], v1, s[28:31], 0 offen offset:2048   // W(18) part 2
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[104:111], a[120:127], v[44:47], v201, v21 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 15 kh1 j3
buffer_load_dwordx4 v[92:95], v1, s[28:31], 0 offen offset:3072   // W(18) part 3
s_add_u32 s28, s28, 4096
s_addc_u32 s29, s29, 0
/* K tile 16 */
s_waitcnt vmcnt(24) lgkmcnt(0)   // B(17) landed, RB(16) read
s_barrier
s_waitcnt vmcnt(12)   // W(16) landed
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[48:55], a[0:7], v[32:35], v16, v18 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 16 kh0 j0
ds_read_b128 a[64:67], v180 offset:16384   // B(17) j0 kh0 q0
ds_read_b128 a[68:71], v181 offset:16384   // B(17) j0 kh0 q1
ds_read_b128 a[72:75], v182 offset:16384   // B(17) j0 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[48:55], a[16:23], v[36:39], v16, v18 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 16 kh0 j1
ds_read_b128 a[76:79], v183 offset:16384   // B(17) j0 kh1 q1
ds_read_b128 a[80:83], v180 offset:20480   // B(17) j1 kh0 q0
ds_read_b128 a[84:87], v181 offset:20480   // B(17) j1 kh0 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[48:55], a[32:39], v[40:43], v16, v19 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 16 kh0 j2
ds_read_b128 a[88:91], v182 offset:20480   // B(17) j1 kh1 q0
ds_read_b128 a[92:95], v183 offset:20480   // B(17) j1 kh1 q1
ds_read_b128 a[96:99], v180 offset:24576   // B(17) j2 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[48:55], a[48:55], v[44:47], v16, v19 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 16 kh0 j3
ds_read_b128 a[100:103], v181 offset:24576   // B(17) j2 kh0 q1
ds_read_b128 a[104:107], v182 offset:24576   // B(17) j2 kh1 q0
ds_read_b128 a[108:111], v183 offset:24576   // B(17) j2 kh1 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[56:63], a[8:15], v[32:35], v200, v18 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 16 kh1 j0
ds_read_b128 a[112:115], v180 offset:28672   // B(17) j3 kh0 q0
ds_read_b128 a[116:119], v181 offset:28672   // B(17) j3 kh0 q1
ds_read_b128 a[120:123], v182 offset:28672   // B(17) j3 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[56:63], a[24:31], v[36:39], v200, v18 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 16 kh1 j1
ds_read_b128 a[124:127], v183 offset:28672   // B(17) j3 kh1 q1
ds_read_u8 v17, v14 offset:136   // SA(17) K half 0 (compact)
ds_read_u8 v201, v14 offset:140   // SA(17) K half 1 (compact)
ds_read_b32 v20, v15 offset:4352   // SB(17) group 0
ds_read_b32 v21, v15 offset:9472   // SB(17) group 1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[56:63], a[40:47], v[40:43], v200, v19 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 16 kh1 j2
buffer_load_dwordx4 v[96:99], v1, s[28:31], 0 offen offset:0   // W(19) part 0
buffer_load_dwordx4 v[100:103], v1, s[28:31], 0 offen offset:1024   // W(19) part 1
buffer_load_dwordx4 v[104:107], v1, s[28:31], 0 offen offset:2048   // W(19) part 2
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[56:63], a[56:63], v[44:47], v200, v19 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 16 kh1 j3
buffer_load_dwordx4 v[108:111], v1, s[28:31], 0 offen offset:3072   // W(19) part 3
s_add_u32 s28, s28, 4096
s_addc_u32 s29, s29, 0
/* K tile 17 */
s_waitcnt vmcnt(24) lgkmcnt(0)   // B(18) landed, RB(17) read
s_barrier
s_waitcnt vmcnt(8)   // W(17) landed
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[64:71], a[64:71], v[32:35], v17, v20 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 17 kh0 j0
ds_read_b128 a[0:3], v176 offset:0   // B(18) j0 kh0 q0
ds_read_b128 a[4:7], v177 offset:0   // B(18) j0 kh0 q1
ds_read_b128 a[8:11], v178 offset:0   // B(18) j0 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[64:71], a[80:87], v[36:39], v17, v20 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 17 kh0 j1
ds_read_b128 a[12:15], v179 offset:0   // B(18) j0 kh1 q1
ds_read_b128 a[16:19], v176 offset:4096   // B(18) j1 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[64:71], a[96:103], v[40:43], v17, v21 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 17 kh0 j2
ds_read_b128 a[20:23], v177 offset:4096   // B(18) j1 kh0 q1
ds_read_b128 a[24:27], v178 offset:4096   // B(18) j1 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[64:71], a[112:119], v[44:47], v17, v21 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 17 kh0 j3
ds_read_b128 a[28:31], v179 offset:4096   // B(18) j1 kh1 q1
ds_read_b128 a[32:35], v176 offset:8192   // B(18) j2 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[72:79], a[72:79], v[32:35], v201, v20 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 17 kh1 j0
ds_read_b128 a[36:39], v177 offset:8192   // B(18) j2 kh0 q1
ds_read_b128 a[40:43], v178 offset:8192   // B(18) j2 kh1 q0
ds_read_b128 a[44:47], v179 offset:8192   // B(18) j2 kh1 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[72:79], a[88:95], v[36:39], v201, v20 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 17 kh1 j1
ds_read_b128 a[48:51], v176 offset:12288   // B(18) j3 kh0 q0
ds_read_b128 a[52:55], v177 offset:12288   // B(18) j3 kh0 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[72:79], a[104:111], v[40:43], v201, v21 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 17 kh1 j2
ds_read_b128 a[56:59], v178 offset:12288   // B(18) j3 kh1 q0
ds_read_b128 a[60:63], v179 offset:12288   // B(18) j3 kh1 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[72:79], a[120:127], v[44:47], v201, v21 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 17 kh1 j3
ds_read_u8 v16, v14 offset:144   // SA(18) K half 0 (compact)
ds_read_u8 v200, v14 offset:148   // SA(18) K half 1 (compact)
ds_read_b32 v18, v15 offset:4608   // SB(18) group 0
ds_read_b32 v19, v15 offset:9728   // SB(18) group 1
/* K tile 18 */
s_waitcnt vmcnt(12) lgkmcnt(0)   // B(19) landed, RB(18) read
s_barrier
s_waitcnt vmcnt(4)   // W(18) landed
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[80:87], a[0:7], v[32:35], v16, v18 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 18 kh0 j0
ds_read_b128 a[64:67], v176 offset:16384   // B(19) j0 kh0 q0
ds_read_b128 a[68:71], v177 offset:16384   // B(19) j0 kh0 q1
ds_read_b128 a[72:75], v178 offset:16384   // B(19) j0 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[80:87], a[16:23], v[36:39], v16, v18 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 18 kh0 j1
ds_read_b128 a[76:79], v179 offset:16384   // B(19) j0 kh1 q1
ds_read_b128 a[80:83], v176 offset:20480   // B(19) j1 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[80:87], a[32:39], v[40:43], v16, v19 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 18 kh0 j2
ds_read_b128 a[84:87], v177 offset:20480   // B(19) j1 kh0 q1
ds_read_b128 a[88:91], v178 offset:20480   // B(19) j1 kh1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[80:87], a[48:55], v[44:47], v16, v19 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 18 kh0 j3
ds_read_b128 a[92:95], v179 offset:20480   // B(19) j1 kh1 q1
ds_read_b128 a[96:99], v176 offset:24576   // B(19) j2 kh0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[88:95], a[8:15], v[32:35], v200, v18 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 18 kh1 j0
ds_read_b128 a[100:103], v177 offset:24576   // B(19) j2 kh0 q1
ds_read_b128 a[104:107], v178 offset:24576   // B(19) j2 kh1 q0
ds_read_b128 a[108:111], v179 offset:24576   // B(19) j2 kh1 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[88:95], a[24:31], v[36:39], v200, v18 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 18 kh1 j1
ds_read_b128 a[112:115], v176 offset:28672   // B(19) j3 kh0 q0
ds_read_b128 a[116:119], v177 offset:28672   // B(19) j3 kh0 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[88:95], a[40:47], v[40:43], v200, v19 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 18 kh1 j2
ds_read_b128 a[120:123], v178 offset:28672   // B(19) j3 kh1 q0
ds_read_b128 a[124:127], v179 offset:28672   // B(19) j3 kh1 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[88:95], a[56:63], v[44:47], v200, v19 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 18 kh1 j3
ds_read_u8 v17, v14 offset:152   // SA(19) K half 0 (compact)
ds_read_u8 v201, v14 offset:156   // SA(19) K half 1 (compact)
ds_read_b32 v20, v15 offset:4864   // SB(19) group 0
ds_read_b32 v21, v15 offset:9984   // SB(19) group 1
/* K tile 19 */
s_waitcnt lgkmcnt(0)
s_waitcnt vmcnt(0)   // W(19) landed
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[96:103], a[64:71], v[32:35], v17, v20 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 19 kh0 j0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[96:103], a[80:87], v[36:39], v17, v20 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 19 kh0 j1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[96:103], a[96:103], v[40:43], v17, v21 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 19 kh0 j2
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[96:103], a[112:119], v[44:47], v17, v21 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0   // tile 19 kh0 j3
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[104:111], a[72:79], v[32:35], v201, v20 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 19 kh1 j0
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[104:111], a[88:95], v[36:39], v201, v20 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 19 kh1 j1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[104:111], a[104:111], v[40:43], v201, v21 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 19 kh1 j2
v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[104:111], a[120:127], v[44:47], v201, v21 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0   // tile 19 kh1 j3
/* epilogue addresses under the last MFMAs */
s_lshl_b32 s60, s50, 6
s_mul_i32 s60, s60, 3584
s_lshl_b32 s61, s49, 7
s_add_u32 s60, s60, s61            // 64n * LDD + 128m
s_add_u32 s44, s24, s60
s_addc_u32 s45, s25, 0
s_mov_b32 s46, 0xffffffff
s_mov_b32 s47, 0x20000
s_mov_b32 s62, 114688
v_mul_u32_u24 v28, 144, v24
v_lshl_add_u32 v28, v23, 3, v28
s_lshl_b32 s60, s48, 5
v_add_u32 v28, s60, v28
v_add_u32 v28, 0, v28          // staging write: token m16, rows 16w + 4g
v_lshrrev_b32 v29, 3, v0
v_and_b32 v30, 7, v0
v_mul_u32_u24 v31, 144, v29
v_lshl_add_u32 v31, v30, 4, v31
v_add_u32 v31, 0, v31                // staging read: row tid/8, chunk tid%8
v_mul_u32_u24 v29, 3584, v29
v_lshl_add_u32 v29, v30, 4, v29       // D offset
s_nop 15
v_pk_mul_f32 v[32:33], s[26:27], v[32:33] op_sel_hi:[0,1,1]
v_pk_mul_f32 v[34:35], s[26:27], v[34:35] op_sel_hi:[0,1,1]
v_pk_add_f32 v[32:33], v[32:33], 0
v_pk_add_f32 v[34:35], v[34:35], 0
v_cvt_pk_bf16_f32 v160, v32, v33
v_cvt_pk_bf16_f32 v161, v34, v35
v_pk_mul_f32 v[36:37], s[26:27], v[36:37] op_sel_hi:[0,1,1]
v_pk_mul_f32 v[38:39], s[26:27], v[38:39] op_sel_hi:[0,1,1]
v_pk_add_f32 v[36:37], v[36:37], 0
v_pk_add_f32 v[38:39], v[38:39], 0
v_cvt_pk_bf16_f32 v162, v36, v37
v_cvt_pk_bf16_f32 v163, v38, v39
v_pk_mul_f32 v[40:41], s[26:27], v[40:41] op_sel_hi:[0,1,1]
v_pk_mul_f32 v[42:43], s[26:27], v[42:43] op_sel_hi:[0,1,1]
v_pk_add_f32 v[40:41], v[40:41], 0
v_pk_add_f32 v[42:43], v[42:43], 0
v_cvt_pk_bf16_f32 v164, v40, v41
v_cvt_pk_bf16_f32 v165, v42, v43
v_pk_mul_f32 v[44:45], s[26:27], v[44:45] op_sel_hi:[0,1,1]
v_pk_mul_f32 v[46:47], s[26:27], v[46:47] op_sel_hi:[0,1,1]
v_pk_add_f32 v[44:45], v[44:45], 0
v_pk_add_f32 v[46:47], v[46:47], 0
v_cvt_pk_bf16_f32 v166, v44, v45
v_cvt_pk_bf16_f32 v167, v46, v47
ds_write_b64 v28, v[160:161] offset:0
ds_write_b64 v28, v[162:163] offset:2304
ds_write_b64 v28, v[164:165] offset:4608
ds_write_b64 v28, v[166:167] offset:6912
s_waitcnt lgkmcnt(0)
s_barrier
ds_read_b128 v[168:171], v31
ds_read_b128 v[172:175], v31 offset:4608
s_waitcnt lgkmcnt(1)
buffer_store_dwordx4 v[168:171], v29, s[44:47], 0 offen offset:0 sc1
s_waitcnt lgkmcnt(0)
buffer_store_dwordx4 v[172:175], v29, s[44:47], s62 offen offset:0 sc1
s_endpgm
