
/******************************************/
/* Begin Kernel                           */
/******************************************/
.amdgcn_target "amdgcn-amd-amdhsa--gfx950"
.text
.protected Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_Bias_HA_S_SAB_SAV_UserArgs_MT32x64x256_MI16x16x1_SN_LDSB0_AFC1_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV1_MIWT1_4_MXLIBL_MXSFHPS_MO40_MGRIPM3_NTn1_NTA4_NTB0_NTC0_NTD4_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PLSIN1_PAP0_PGL0_PGR2_PLR1_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG32_4_1_WGMXCC1_WQS0
.globl Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_Bias_HA_S_SAB_SAV_UserArgs_MT32x64x256_MI16x16x1_SN_LDSB0_AFC1_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV1_MIWT1_4_MXLIBL_MXSFHPS_MO40_MGRIPM3_NTn1_NTA4_NTB0_NTC0_NTD4_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PLSIN1_PAP0_PGL0_PGR2_PLR1_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG32_4_1_WGMXCC1_WQS0
.p2align 8
.type Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_Bias_HA_S_SAB_SAV_UserArgs_MT32x64x256_MI16x16x1_SN_LDSB0_AFC1_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV1_MIWT1_4_MXLIBL_MXSFHPS_MO40_MGRIPM3_NTn1_NTA4_NTB0_NTC0_NTD4_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PLSIN1_PAP0_PGL0_PGR2_PLR1_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG32_4_1_WGMXCC1_WQS0,@function
.section .rodata,#alloc
.p2align 6
.amdhsa_kernel Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_Bias_HA_S_SAB_SAV_UserArgs_MT32x64x256_MI16x16x1_SN_LDSB0_AFC1_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV1_MIWT1_4_MXLIBL_MXSFHPS_MO40_MGRIPM3_NTn1_NTA4_NTB0_NTC0_NTD4_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PLSIN1_PAP0_PGL0_PGR2_PLR1_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG32_4_1_WGMXCC1_WQS0
  .amdhsa_user_sgpr_kernarg_segment_ptr 1
  .amdhsa_accum_offset 256 // accvgpr offset
  .amdhsa_next_free_vgpr 256 // vgprs
  .amdhsa_next_free_sgpr 96 // sgprs
  .amdhsa_group_segment_fixed_size 57344 // lds bytes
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
/* Num VGPR   =256 */
/* Num AccVGPR=0 */
/* Num SGPR   =96 */

/******************************************/
/* Optimizations and Config:              */
/******************************************/
/* ThreadTile= 4 x 4 */
/* SubGroup= 8 x 16 */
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
  - .name: Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_Bias_HA_S_SAB_SAV_UserArgs_MT32x64x256_MI16x16x1_SN_LDSB0_AFC1_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV1_MIWT1_4_MXLIBL_MXSFHPS_MO40_MGRIPM3_NTn1_NTA4_NTB0_NTC0_NTD4_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PLSIN1_PAP0_PGL0_PGR2_PLR1_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG32_4_1_WGMXCC1_WQS0
    .symbol: 'Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_Bias_HA_S_SAB_SAV_UserArgs_MT32x64x256_MI16x16x1_SN_LDSB0_AFC1_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV1_MIWT1_4_MXLIBL_MXSFHPS_MO40_MGRIPM3_NTn1_NTA4_NTB0_NTC0_NTD4_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PLSIN1_PAP0_PGL0_PGR2_PLR1_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG32_4_1_WGMXCC1_WQS0.kd'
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
    .group_segment_fixed_size:   57344
    .kernarg_segment_align:      8
    .kernarg_segment_size:       264
    .max_flat_workgroup_size:    128
    .private_segment_fixed_size: 0
    .sgpr_count:                 96
    .sgpr_spill_count:           0
    .vgpr_count:                 256
    .vgpr_spill_count:           0
    .wavefront_size:             64
...
.end_amdgpu_metadata
Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_Bias_HA_S_SAB_SAV_UserArgs_MT32x64x256_MI16x16x1_SN_LDSB0_AFC1_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV1_MIWT1_4_MXLIBL_MXSFHPS_MO40_MGRIPM3_NTn1_NTA4_NTB0_NTC0_NTD4_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PLSIN1_PAP0_PGL0_PGR2_PLR1_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG32_4_1_WGMXCC1_WQS0:
label_ASM_Start:  /// Main body of the asm kernel
.macro V_MAGIC_DIV vgprDstIdx:req, dividend:req, magicNumber:req, magicShift:req, magicA:req
    v_mul_hi_u32 v[\vgprDstIdx+1], \dividend, \magicNumber
    v_mul_lo_u32 v[\vgprDstIdx+0], \dividend, \magicA
    v_add_u32 v[\vgprDstIdx+0], v[\vgprDstIdx+0], v[\vgprDstIdx+1]
    v_lshrrev_b32 v[\vgprDstIdx+0], \magicShift, v[\vgprDstIdx+0]
.endm
.set vgprSerial, 0

/******************************************/
/* SGPR Assignments                       */
/******************************************/
.set sgprKernArgAddress, 0
.set sgprWorkGroup0, 2
.set sgprWorkGroup1, 3
.set sgprWorkGroup2, 4
.set sgprArgType, 5
.set sgprStaggerU, 6
.set sgprWGM, 7
.set sgprLoopCounterL, 8
.set sgprOrigLoopCounter, 9
.set sgprPostLoopFusedStore, 10
.set sgprNumWorkGroups0, 11
.set sgprNumWorkGroups1, 12
.set sgprSizesFree, 16
.set sgprSizesSum, 19
.set sgprAddressA, 20
.set sgprAddressMXSA, 22
.set sgprAddressB, 24
.set sgprAddressMXSB, 26
.set sgprStridesA, 28
.set sgprStridesMXSA, 30
.set sgprStridesB, 32
.set sgprStridesMXSB, 34
.set sgprAddressFlags, 36
.set sgprItersPerTile, 38
.set sgprMagicNumberItersPerTile, 39
.set sgprMagicShiftItersPerTile, 40
.set sgprSKItersPerWG, 41
.set sgprskGrid, 42
.set sgprskTiles, 43
.set sgprAlpha, 44
.set sgprBeta, 45
.set sgprAddressWS, 46
.set sgprAddressD, 48
.set sgprAddressC, 50
.set sgprStridesD, 52
.set sgprStridesC, 54
.set sgprSrdWS, 56
.set sgprSwapMXSB, 60
.set sgprSwapMXSA, 61
.set sgprSwapB, 62
.set sgprSwapA, 63
.set sgprLocalWriteBaseAddrMXSB, 64
.set sgprLocalWriteBaseAddrMXSA, 65
.set sgprLocalWriteBaseAddrB, 66
.set sgprLocalWriteBaseAddrA, 67
.set sgprStreamKLocalEnd, 68
.set sgprStreamKLocalStart, 69
.set sgprPersistentIterationEnd, 70
.set sgprPersistentIteration, 71

/* MX scale group span (Strides<tc> renamed after the prologue rewrites it) */
.set sgprScaleGroupSpanMXSA, sgprStridesMXSA+0
.set sgprScaleGroupSpanMXSB, sgprStridesMXSB+0

/* StreamK Parallel Reduction Assignments */
.set sgprSkSplit, sgprskTiles+0
.set sgprSkPartialIdx, sgprBeta+0

/* Size Assignments */
.set sgprSizeI, sgprSizesFree+0
.set sgprSizeJ, sgprSizesFree+1
.set sgprSizeK, sgprSizesFree+2
.set sgprSizeL, sgprSizesSum+0

/* Stride Assignments */
.set constStrideD0I, 1
.set sgprStrideD1J, sgprStridesD+0
.set sgprStrideDK, sgprStridesD+1
.set constStrideC0I, 1
.set sgprStrideC1J, sgprStridesC+0
.set sgprStrideCK, sgprStridesC+1
.set constStrideAL, 1
.set sgprStrideA0I, sgprStridesA+0
.set sgprStrideAK, sgprStridesA+1
.set constStrideBL, 1
.set sgprStrideB1J, sgprStridesB+0
.set sgprStrideBK, sgprStridesB+1
.set constStrideMXSAL, 1
.set sgprStrideMXSA0I, sgprStridesMXSA+0
.set sgprStrideMXSAK, sgprStridesMXSA+1
.set constStrideMXSBL, 1
.set sgprStrideMXSB1J, sgprStridesMXSB+0
.set sgprStrideMXSBK, sgprStridesMXSB+1

.set MT0, 32
.set MT1, 64
.set DepthU, 256
/* Number of elements to shift-left SRD */
.set SrdShiftLeftA, 0
.set SrdShiftLeftMXSA, 16
.set SrdShiftLeftB, 0
.set SrdShiftLeftMXSB, 16
/* 2GB limit - set offsets to -1 to exceed this and clamp */
.set BufferLimit, 0xffffffff
.set BufferOOB, 0xfffff000

/******************************************/
/* Bits 127:96 of SRD.                    */
/* hex: 0x20000                           */
/* dst_sel_x (3b): 0                      */
/* dst_sel_y (3b): 0                      */
/* dst_sel_z (3b): 0                      */
/* dst_sel_w (3b): 0                      */
/* num_format (3b): 0                     */
/* data_format (4b): 4                    */
/* user_vm_enable (1b): 0                 */
/* user_vm_mode (1b): 0                   */
/* index_stride (2b): 0                   */
/* add_tid_enable (1b): 0                 */
/* _unusedA (3b): 0                       */
/* nv (1b): 0                             */
/* _unusedB (2b): 0                       */
/* type (2b): 0                           */
/******************************************/
.set Srd127_96, 0x20000
/* 2 LDS Blocks for PGR 2 */
.set LdsOneBlockSize, 25344
.set LdsBlockEndSize, 50688

/******************************************/
/* Allocate Resources                     */
/******************************************/

/* Load num of Gemms */
s_load_dword s56, s[sgprKernArgAddress:sgprKernArgAddress+1], 0

/* Load packed kernel args (StaggerU/GSU) */
s_load_dword s58, s[sgprKernArgAddress:sgprKernArgAddress+1], 4

/* Load WGM data */
s_load_dword s[sgprWGM], s[sgprKernArgAddress:sgprKernArgAddress+1], 8

/* Load num of WGs */
s_load_dword s59, s[sgprKernArgAddress:sgprKernArgAddress+1], 12
s_waitcnt lgkmcnt(0)                               // load args
s_lshr_b32 s57, s56, 0x1e                          // Get arg type
s_and_b32 s56, 0x3fffffff, s56                     // Get nums of gemm
s_cmp_eq_u32 s57, 3                                // Is kernel argType == 3
s_cbranch_scc1 label_Bypass_ArgType3_to_ArgType0_Instance1
s_cmp_eq_u32 s57, 0                                // Is kernel args
s_cbranch_scc0 label_HBMArgs
label_Bypass_ArgType3_to_ArgType0_Instance1:
s_add_u32 s[sgprKernArgAddress], s[sgprKernArgAddress], 0x10 // Shift common args
s_addc_u32 s[sgprKernArgAddress+1], s[sgprKernArgAddress+1], 0

/* Load Kernel Args */
s_load_dwordx16 s[16:31], s[sgprKernArgAddress:sgprKernArgAddress+1], 0 // 0
s_load_dwordx16 s[32:47], s[sgprKernArgAddress:sgprKernArgAddress+1], 64 // 64
s_load_dwordx8 s[48:55], s[sgprKernArgAddress:sgprKernArgAddress+1], 128 // 128
s_waitcnt lgkmcnt(0)                               // preload
s_branch label_LoadArgsEnd
label_HBMArgs:

/* Load address of kernel arguments */
s_load_dwordx2 s[sgprKernArgAddress:sgprKernArgAddress+1], s[sgprKernArgAddress:sgprKernArgAddress+1], 16
s_waitcnt lgkmcnt(0)                               // wait for args to load
label_LoadArgsEnd:
s_branch label_specfirst_invalid

/* pad 35 snops to satisfy 0x100 code size for Preload Backward Compatibility Prologue */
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
label_Preload_Offset_Start:
/* specfirst: closed-form single-GEMM dispatch/tile setup */
s_add_u32 s0, s0, 16
s_addc_u32 s1, s1, 0
/* Load Kernel Args */
s_load_dword s23, s[sgprKernArgAddress:sgprKernArgAddress+1], 28 // 28
s_load_dwordx16 s[24:39], s[sgprKernArgAddress:sgprKernArgAddress+1], 32 // 32
s_load_dwordx16 s[40:55], s[sgprKernArgAddress:sgprKernArgAddress+1], 96 // 96
s_mov_b64 s[16:17], s[6:7]                         // move preload data to correct sgpr
s_mov_b64 s[18:19], s[8:9]                         // move preload data to correct sgpr
s_mov_b64 s[20:21], s[10:11]                       // move preload data to correct sgpr
s_mov_b32 s22, s12                                 // move preload data to correct sgpr

s_waitcnt lgkmcnt(0)
s_mov_b32 s87, s13
v_mov_b32 v[vgprSerial], v0
s_mov_b32 s84, 1
s_cmp_eq_u32 s2, s84
s_cbranch_scc0 label_specfirst_invalid
s_mov_b32 s84, 0x40010001
s_cmp_eq_u32 s4, s84
s_cbranch_scc0 label_specfirst_invalid
s_mov_b32 s84, 256
s_cmp_eq_u32 s5, s84
s_cbranch_scc0 label_specfirst_invalid
s_mov_b32 s84, 0
s_cmp_eq_u32 s14, s84
s_cbranch_scc0 label_specfirst_invalid
s_mov_b32 s84, 0
s_cmp_eq_u32 s15, s84
s_cbranch_scc0 label_specfirst_invalid
s_mov_b32 s84, 4096
s_cmp_eq_u32 s16, s84
s_cbranch_scc0 label_specfirst_invalid
s_mov_b32 s84, 128
s_cmp_eq_u32 s17, s84
s_cbranch_scc0 label_specfirst_invalid
s_mov_b32 s84, 1
s_cmp_eq_u32 s18, s84
s_cbranch_scc0 label_specfirst_invalid
s_mov_b32 s84, 1280
s_cmp_eq_u32 s19, s84
s_cbranch_scc0 label_specfirst_invalid
s_mov_b32 s84, 1280
s_cmp_eq_u32 s28, s84
s_cbranch_scc0 label_specfirst_invalid
s_mov_b32 s84, 1280
s_cmp_eq_u32 s32, s84
s_cbranch_scc0 label_specfirst_invalid
s_mov_b32 s84, 0x3f800000
s_cmp_eq_u32 s44, s84
s_cbranch_scc0 label_specfirst_invalid
s_mov_b32 s84, 0
s_cmp_eq_u32 s45, s84
s_cbranch_scc0 label_specfirst_invalid
s_mov_b32 s84, 4096
s_cmp_eq_u32 s52, s84
s_cbranch_scc0 label_specfirst_invalid
s_cmp_lt_u32 s87, 256
s_cbranch_scc0 label_specfirst_invalid
v_mov_b32 v1, s38
v_mov_b32 v2, s39
v_mov_b32 v3, s40
v_mov_b32 v4, s41
v_mov_b32 v5, s42
v_mov_b32 v6, s43
v_mov_b32 v7, s87
s_mul_i32 s[sgprPersistentIterationEnd], s87, 5
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], 5
s_mov_b32 s[sgprPersistentIteration], s[sgprPersistentIterationEnd]
s_lshr_b32 s[sgprWorkGroup0], s87, 1
s_and_b32 s[sgprWorkGroup1], s87, 1
s_mov_b32 s[sgprWorkGroup2], 0
s_mov_b32 s[sgprArgType], 0
s_mov_b32 s[sgprStaggerU], 0
s_mov_b32 s[sgprWGM], 0x40010001
s_mov_b32 s[sgprNumWorkGroups0], 128
s_mov_b32 s[sgprNumWorkGroups1], 2
s_mov_b32 s[sgprStreamKLocalStart], 0
s_mov_b32 s[sgprStreamKLocalEnd], 5
s_mov_b32 s[sgprPostLoopFusedStore], 0
s_mov_b32 s[sgprStridesMXSA], 1280
s_mov_b32 s[sgprStridesMXSB], 1280
.set sgprItersPerTile, UNDEF
.set sgprMagicNumberItersPerTile, UNDEF
.set sgprMagicShiftItersPerTile, UNDEF
.set sgprSKItersPerWG, UNDEF
.set sgprskGrid, UNDEF
.set sgprskTiles, UNDEF
.set sgprSrdA, 40
.set sgprSrdB, 72
.set sgprSrdMXSA, 76
.set sgprSrdMXSB, 80
/* Compute shared offsets used by m0 in DTL loads */
v_lshrrev_b32 v8, 0x6, v[vgprSerial]               // Wave Id
s_mov_b32 s13, 16                                  // A: row offset
v_mov_b32 v11, 0                                   // A: one wave per partition
v_mov_b32 v12, v8                                  // A: partition = waveId
v_lshlrev_b32 v11, 0x3, v11                        // A: local row offset
v_mul_lo_u32 v12, s13, v12                         // A: wave row offset
v_add_u32 v9, v11, v12                             // A: row offset
s_mov_b32 s13, 64                                  // B: row offset
v_and_b32 v11, 0x1, v8                             // B: waveId % 2
v_lshrrev_b32 v12, 0x1, v8                         // B: waveId / 2
v_lshlrev_b32 v11, 0x3, v11                        // B: local row offset
v_mul_lo_u32 v12, s13, v12                         // B: wave row offset
v_add_u32 v10, v11, v12                            // B: row offset
v_lshlrev_b32 v9, 0x7, v9                          // Apply wave-specific offset for A
v_lshlrev_b32 v10, 0x7, v10                        // Apply wave-specific offset for B
s_nop 0                                            // Wait for VGPR to be ready
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrA], v9 // Store base LDS offset, will be modified
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrB], v10 // Store base LDS offset, will be modified
s_add_u32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], 0x2000
s_add_u32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], 28672
s_xor_b32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSwapB], s[sgprLocalWriteBaseAddrB], 28672
s_xor_b32 s[sgprSwapB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Compute shared offsets used by m0 in DTL loads */
v_lshrrev_b32 v8, 0x6, v[vgprSerial]               // Wave Id
v_lshlrev_b32 v8, 0xa, v8                          // Apply wave-specific common offset (1024) for A/B
s_nop 0                                            // Wait for VGPR to be ready
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrMXSA], v8 // Store base LDS offset, will be modified
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrMXSB], v8 // Store base LDS offset, will be modified
s_add_u32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], 0x6000
s_add_u32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], 0x6800
s_add_u32 s[sgprSwapMXSA], s[sgprLocalWriteBaseAddrMXSA], 28672
s_xor_b32 s[sgprSwapMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
s_add_u32 s[sgprSwapMXSB], s[sgprLocalWriteBaseAddrMXSB], 28672
s_xor_b32 s[sgprSwapMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]


s_mul_i32 s86, s[sgprWorkGroup0], 40960
s_add_u32 s[sgprSrdA], s[sgprAddressA], s86
s_addc_u32 s[sgprSrdA+1], s[sgprAddressA+1], 0
s_mov_b32 s[sgprSrdA+2], 39936
s_mov_b32 s[sgprSrdA+3], Srd127_96
s_mul_i32 s86, s[sgprWorkGroup0], 1280
s_add_u32 s[sgprSrdMXSA], s[sgprAddressMXSA], s86
s_addc_u32 s[sgprSrdMXSA+1], s[sgprAddressMXSA+1], 0
s_mov_b32 s[sgprSrdMXSA+2], 256
s_mov_b32 s[sgprSrdMXSA+3], Srd127_96
s_mul_i32 s86, s[sgprWorkGroup1], 81920
s_add_u32 s[sgprSrdB], s[sgprAddressB], s86
s_addc_u32 s[sgprSrdB+1], s[sgprAddressB+1], 0
s_mov_b32 s[sgprSrdB+2], 80896
s_mov_b32 s[sgprSrdB+3], Srd127_96
s_mul_i32 s86, s[sgprWorkGroup1], 2560
s_add_u32 s[sgprSrdMXSB], s[sgprAddressMXSB], s86
s_addc_u32 s[sgprSrdMXSB+1], s[sgprAddressMXSB+1], 0
s_mov_b32 s[sgprSrdMXSB+2], 1536
s_mov_b32 s[sgprSrdMXSB+3], Srd127_96
/* TileInfo(tc=A, geometry=ABTilePair, mmaTileShape=[16, 128], localMMATileGrid=[1, 2], localSubtileGrid=[1, 2]) */
/* TileInfo(tc=B, geometry=ABTilePair, mmaTileShape=[16, 128], localMMATileGrid=[4, 2], localSubtileGrid=[4, 2]) */
/* TileInfo(tc=MXSA, geometry=MXScaleTilePair, mmaTileShape=[16, 4], localMMATileGrid=[1, 2], localSubtileGrid=[1, 1]) */
/* TileInfo(tc=MXSB, geometry=MXScaleTilePair, mmaTileShape=[16, 4], localMMATileGrid=[4, 2], localSubtileGrid=[1, 1]) */
/* TileInfo(tc=D, geometry=CDTile_1x1, mmaTileShape=[16, 16], localMMATileGrid=[1, 4], localSubtileGrid=[1.0, 4.0]) */
// Allocating v[8, 9] for A GR
// Allocating v[10, 12] for A LR
// Allocating v[11, 13] for A LR Swap
// Allocating v[14] for B GR
// Allocating v[15, 17] for B LR
// Allocating v[16, 18] for B LR Swap
// Allocating v[19] for MXSA GR
// Allocating v[21] for MXSA LR
// Allocating v[22] for MXSA LR Swap
// Allocating v[23] for MXSB GR
// Allocating v[24] for MXSB LR
// Allocating v[25] for MXSB LR Swap
/* GR Offset Calculation for Subtile Based Tiling */
v_lshrrev_b32 v31, 0x6, v[vgprSerial]              // Wave Id
v_and_b32 v32, v[vgprSerial], 63
v_and_b32 v26, v[vgprSerial], 7                    // get col_id in wave for 16B load
v_lshrrev_b32 v28, 0x3, v32                        // row id within wave
/* Swizzling */
v_lshrrev_b32 v33, 0x3, v32                        // row id within wave
v_lshrrev_b32 v33, 0x1, v33                        // lds row id
v_and_b32 v34, v33, 0x1                            // swap_bit = ldsRowId & 1
v_lshlrev_b32 v34, 0x2, v34                        // swap_bit * 4
v_xor_b32 v26, v26, v34                            // FP8 step1: block-swap colIdA
v_mov_b32 v27, v26                                 // colIdB = colIdA
v_and_b32 v34, v31, 0x1                            // wave_half = waveId & 1
v_lshlrev_b32 v34, 0x1, v34                        // rotation = wave_half * 2
v_and_b32 v35, v27, 0x4                            // FP8 step2: block_bit = colId & 4
v_and_b32 v27, v27, 0x3                            // K_group = colId & 3
v_add_u32 v27, v27, v34                            // K_group + rotation
v_and_b32 v27, v27, 0x3                            // (K_group+rotation) % 4
v_add_u32 v27, v27, v35                            // K_group_rot + block_bit
s_mov_b32 s38, 16                                  // A: row offset
v_mov_b32 v33, 0                                   // A: one wave per partition
v_mov_b32 v34, v31                                 // A: partition = waveId
v_lshlrev_b32 v33, 0x3, v33                        // A: local row offset
v_mul_lo_u32 v34, s38, v34                         // A: wave row offset
v_add_u32 v29, v33, v34                            // A: row offset
s_mov_b32 s38, 64                                  // B: row offset
v_and_b32 v33, 0x1, v31                            // B: waveId % 2
v_lshrrev_b32 v34, 0x1, v31                        // B: waveId / 2
v_lshlrev_b32 v33, 0x3, v33                        // B: local row offset
v_mul_lo_u32 v34, s38, v34                         // B: wave row offset
v_add_u32 v30, v33, v34                            // B: row offset
v_add_u32 v29, v28, v29                            // A: row offset
v_lshlrev_b32 v34, 0x4, v26                        // scale col_id by load_width
v_mul_lo_u32 v33, s[sgprStrideA0I], v29            // A: rowId * stride
v_lshlrev_b32 v33, 0x3, v33                        // A: rowId*stride*bpe
v_lshrrev_b32 v33, 0x3, v33                        // to bytes
v_add_u32 v8, v34, v33                             // A: GR row_offset
v_add_u32 v29, 8, v29                              // A: advance row for GR offset 1
v_and_b32 v34, v26, 0x4                            // A: block_bit = colId & 4
v_and_b32 v33, v26, 0x3                            // A: K_group = colId & 3
v_add_u32 v33, v33, 0x2                            // A: K_group + 2
v_and_b32 v33, v33, 0x3                            // A: (K_group+2) % 4
v_add_u32 v33, v33, v34                            // A: K_group_rot + block_bit
v_lshlrev_b32 v35, 0x4, v33                        // scale col_id by load_width
v_mul_lo_u32 v34, s[sgprStrideA0I], v29            // A: rowId * stride
v_lshlrev_b32 v34, 0x3, v34                        // A: rowId*stride*bpe
v_lshrrev_b32 v34, 0x3, v34                        // to bytes
v_add_u32 v9, v35, v34                             // A: GR row_offset
v_add_u32 v30, v28, v30                            // B: row offset
v_lshlrev_b32 v34, 0x4, v27                        // scale col_id by load_width
v_mul_lo_u32 v33, s[sgprStrideB1J], v30            // B: rowId * stride
v_lshlrev_b32 v33, 0x3, v33                        // B: rowId*stride*bpe
v_lshrrev_b32 v33, 0x3, v33                        // to bytes
v_add_u32 v14, v34, v33                            // B: GR row_offset
s_mul_i32 s13, 0x10, s[sgprStrideB1J]              // B: 16 rows offset, stride 16, 1
s_mul_i32 s14, 0x20, s[sgprStrideB1J]              // B: 16 rows offset, stride 16, 2
s_mul_i32 s15, 0x30, s[sgprStrideB1J]              // B: 16 rows offset, stride 16, 3
/* LR Offset Calculation for Subtile Based Tiling */
v_and_b32 v26, v[vgprSerial], 15                   // lane16 = laneId % 16
v_and_b32 v27, v[vgprSerial], 63                   // laneId
v_lshrrev_b32 v27, 0x4, v27                        // lane16Group = laneId // 16
v_lshrrev_b32 v28, 0x3, v26                        // lane16 >> 3 (1 if M-row >= 8)
v_lshlrev_b32 v28, 0x1, v28                        // rotation = 2 * (lane16 >> 3)
v_add_u32 v30, v27, v28                            // lane16Group + rotation
v_and_b32 v30, v30, 0x3                            // finalColId = (lane16Group + rotation) % 4
v_lshrrev_b32 v28, 0x1, v26                        // lane16 >> 1
v_and_b32 v28, v28, 0x1                            // swap_bit
v_lshlrev_b32 v28, 0x2, v28                        // swap_val = swap_bit * 4
v_add_u32 v30, v30, v28                            // colOffset_0 = finalColId + swap_val
v_xor_b32 v31, v30, 0x4                            // colOffset_1 = colOffset_0 ^ 4
v_lshlrev_b32 v29, 0x7, v26                        // rowOffset = lane16 * 128
v_lshlrev_b32 v10, 0x4, v30                        // A: col0 * 16
v_add_u32 v10, v10, v29                            // A: offset[0]
v_lshlrev_b32 v12, 0x4, v31                        // A: col1 * 16
v_add_u32 v12, v12, v29                            // A: offset[1]
v_lshlrev_b32 v15, 0x4, v30                        // B: col0 * 16
v_add_u32 v15, v15, v29                            // B: offset[0]
v_lshlrev_b32 v17, 0x4, v31                        // B: col1 * 16
v_add_u32 v17, v17, v29                            // B: offset[1]
v_lshrrev_b32 v26, 0x6, v[vgprSerial]              // waveId
s_mov_b32 s38, 0x800                               // A: interleave stride
v_mul_lo_u32 v26, s38, v26
v_add_u32 v10, v10, v26                            // A: wave partition LR offset
v_add_u32 v12, v12, v26                            // A: wave partition LR offset
v_lshrrev_b32 v26, 0x6, v[vgprSerial]              // waveId
v_lshrrev_b32 v26, 0x1, v26                        // B: waveId / 2
s_mov_b32 s38, 0x2000                              // B: interleave stride
v_mul_lo_u32 v26, s38, v26
v_add_u32 v15, v15, v26                            // B: wave partition LR offset
v_add_u32 v17, v17, v26                            // B: wave partition LR offset
s_mov_b32 s38, 8192                                // ldsStartOffsetB
v_add_u32 v15, s38, v15                            // B matrix offset in LDS
v_add_u32 v17, s38, v17                            // B matrix offset in LDS
s_mov_b32 s38, 28672                               // Store Total Lds Size for one buffer
v_add_u32 v11, v10, s38
v_xor_b32 v11, v10, v11
v_add_u32 v13, v12, s38
v_xor_b32 v13, v12, v13
v_add_u32 v16, v15, s38
v_xor_b32 v16, v15, v16
v_add_u32 v18, v17, s38
v_xor_b32 v18, v17, v18
// Computing GR Offset for MXSA
v_lshrrev_b32 v26, 0x4, v[vgprSerial]              // MXSA: groupId = serial / 16, threadId = serial % 16
v_and_b32 v19, 0xf, v[vgprSerial]                  // MXSA: groupId = serial / 16, threadId = serial % 16
s_lshl_b32 s38, s[sgprScaleGroupSpanMXSA], 0       // *= bpe (1)
v_mul_lo_u32 v26, s38, v26                         // Apply scaleMXSA stride to each group
v_lshlrev_b32 v19, 0x4, v19                        // Scale by load width for each thread in group
v_add_u32 v19, v19, v26                            // Final offset calc
// Computing GR Offset for MXSB
v_lshrrev_b32 v26, 0x4, v[vgprSerial]              // MXSB: groupId = serial / 16, threadId = serial % 16
v_and_b32 v23, 0xf, v[vgprSerial]                  // MXSB: groupId = serial / 16, threadId = serial % 16
s_lshl_b32 s38, s[sgprScaleGroupSpanMXSB], 0       // *= bpe (1)
v_mul_lo_u32 v26, s38, v26                         // Apply scaleMXSB stride to each group
v_lshlrev_b32 v23, 0x4, v23                        // Scale by load width for each thread in group
v_add_u32 v23, v23, v26                            // Final offset calc
/* LR Offset Calculation for Scale Tensors */
v_lshrrev_b32 v26, 0x6, v[vgprSerial]              // scale: waveId
v_and_b32 v27, 1, v26                              // scaleMXSA: waveId % 2
s_mov_b32 s38, 1                                   // scaleMXSA: MMA tiles per wave
v_mul_lo_u32 v27, s38, v27                         // scaleMXSA: wave's first tile in the macrotile
v_and_b32 v20, 1, v27                              // scaleMXSA: wave starts in the 2nd half of a swizzle group?
v_lshrrev_b32 v27, 0x1, v27                        // scaleMXSA: wave's first swizzle group
s_mov_b32 s38, 256                                 // scaleMXSA: LDS bytes per swizzle group
v_mul_lo_u32 v21, s38, v27                         // scaleMXSA: partition offset
v_lshrrev_b32 v27, 1, v26                          // scaleMXSB: waveId / numWavesM
s_mov_b32 s38, 512                                 // scaleMXSB: scale region
v_mul_lo_u32 v24, s38, v27                         // scaleMXSB: partition offset
v_and_b32 v26, v[vgprSerial], 63                   // scale: laneId
v_lshlrev_b32 v26, 0x2, v26                        // scale: laneId * 4
v_add_u32 v21, v26, v21                            // scaleA: lrOffset = laneId * 4
v_add_u32 v24, v26, v24                            // scaleB: lrOffset = laneId * 4
s_mov_b32 s38, 0x6000                              // scale: LDS offset for A scale
v_add_u32 v21, v21, s38                            // scaleA: +=LDS offset
s_mov_b32 s38, 0x6800                              // scale: LDS offset for B scale
v_add_u32 v24, v24, s38                            // scaleB: +=LDS offset
s_mov_b32 s38, 28672                               // scale: total LDS size for swap
v_add_u32 v25, v24, s38                            // scaleMXSB: LR swap
v_xor_b32 v25, v24, v25                            // scaleMXSB: LR swap
v_mov_b32 v22, 0x3010301                           // scaleMXSA: selector delta for a start mid-group
v_mul_lo_u32 v20, v22, v20                         // scaleMXSA: p * delta
v_mov_b32 v22, 0x3020100                           // scaleMXSA: identity byte selector
v_add_u32 v20, v20, v22                            // scaleMXSA: v_perm selector
v_mov_b32 v22, 0x7000                              // scaleMXSA: total LDS size for swap
v_add_u32 v22, v21, v22                            // scaleMXSA: LR swap
v_xor_b32 v22, v21, v22                            // scaleMXSA: LR swap
s_sub_u32 s[sgprLoopCounterL], s[sgprStreamKLocalEnd], s[sgprStreamKLocalStart] // StreamK loop counter = localEnd - localStart
v_cmp_eq_f32 vcc, s[sgprAlpha], 0.0                // s[Alpha] == 0.0f ?
s_cbranch_vccz label_SKAlphaCheck_1                // branch if s[Alpha] != 0
s_mov_b32 s[sgprLoopCounterL], 0                   // Skip iterations
label_SKAlphaCheck_1:
s_and_b32 s57, 255, s[sgprSizesSum+0]              // s57 = s[sgprSizesSum+0] % 256
s_cmp_eq_u32 s57, 0                                // numIterL == 0
s_cselect_b32 s56, 0, 1                            // check if size uses tail loop
v_readfirstlane_b32 s38, v1
s_cmp_eq_u32 s[sgprStreamKLocalEnd], s38           // Check if WG processes final iteration of tile
s_cselect_b32 s56, s56, 0                          // this WG runs tail loop
s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], s56 // Adjust loop counter for tail loop
s_max_i32 s[sgprLoopCounterL], s[sgprLoopCounterL], 0 // Avoid setting negative value to loopCounter
s_mov_b32 s[sgprOrigLoopCounter], s[sgprLoopCounterL] // copy loop counter
// Vgprs used for D mma tile 0: [28, 29, 30, 31]
// Vgprs used for D mma tile 1: [32, 33, 34, 35]
// Vgprs used for D mma tile 2: [36, 37, 38, 39]
// Vgprs used for D mma tile 3: [40, 41, 42, 43]
s_cmp_eq_u32 s[sgprLoopCounterL], 0                // K < DepthU? skip prefetch GR to initC
s_cbranch_scc1 label_SkipPreloopGR                 // K < DepthU: skip prefetch GR, still run initC
/* PRELOOP start */
/* partition=0 subIterK=0 */
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v8, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 nt lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 1024
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v9, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 nt lds // grBaseId = 0, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 3968
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v8, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 nt lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4992
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v9, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 nt lds // grBaseId = 2, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8064
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], 0 offen offset:128 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s13 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 10112
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s13 offen offset:128 lds // grBaseId = 5, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s14 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12160
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s14 offen offset:128 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s15 offen offset:0 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 14208
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s15 offen offset:128 lds // grBaseId = 7, i= 0
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v19, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v23, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
s_add_u32 s[sgprSrdA], s[sgprSrdA], 256            // A: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
/* Emit code to swap A GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Scale SRD update: MXSA += 256 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
/* Scale SRD update: MXSB += 256 */
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
/* Emit code to swap MXSB GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
label_SkipPreloopGR:
/* Init D vgprTiles to zero */
v_mov_b32 v28, 0                                   // initD zero-src v28
v_mov_b32 v29, 0                                   // initD zero-src v29
v_mov_b32 v30, 0                                   // initD zero-src v30
v_mov_b32 v31, 0                                   // initD zero-src v31
v_mov_b32 v32, 0                                   // initD zero-src v32
v_mov_b32 v33, 0                                   // initD zero-src v33
v_mov_b32 v34, 0                                   // initD zero-src v34
v_mov_b32 v35, 0                                   // initD zero-src v35
v_mov_b32 v36, 0                                   // initD zero-src v36
v_mov_b32 v37, 0                                   // initD zero-src v37
v_mov_b32 v38, 0                                   // initD zero-src v38
v_mov_b32 v39, 0                                   // initD zero-src v39
v_mov_b32 v40, 0                                   // initD zero-src v40
v_mov_b32 v41, 0                                   // initD zero-src v41
v_mov_b32 v42, 0                                   // initD zero-src v42
v_mov_b32 v43, 0                                   // initD zero-src v43
s_cmp_eq_u32 s[sgprLoopCounterL], 0                // K < DepthU? initC done, run tail only
s_cbranch_scc0 label_NoBranch_10                   // Only branch on scc1
// K < DepthU: jump to tail loop (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_SkipToEnd, 4                  // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_SkipToEnd
label_NoBranch_10:

/* PLSIN: precompute fused full-tile eligibility -> PostLoopFusedStore */

/* PLSIN guard-hoist: fold no-tail into PostLoopFusedStore (pre-loop shadow) */
s_and_b32 s38, s[sgprSizesSum+0], 255              // bad = SizesSum %% DepthU (0 => NLL terminal, no tail)

/* PLSIN guard-hoist: fold beta==0 into PostLoopFusedStore (pre-loop shadow) */
s_or_b32 s38, s[sgprBeta+0], s38                   // bad |= Beta[0] (beta != 0 -> not fused)

/* PLSIN guard-hoist: runtime AddressScaleAlphaVec -> PLAIN NLL */
s_and_b32 s56, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s56, 2                                // ArgType == 2 uses external epilogue struct
s_cbranch_scc1 label_LoadExternalAddressScaleAlphaVec
s_load_dword s[sgprPostLoopFusedStore], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xb0
s_load_dword s39, s[sgprKernArgAddress:sgprKernArgAddress+1], 0xb4
s_branch label_LoadAddressScaleAlphaVecDone
label_LoadExternalAddressScaleAlphaVec:
s_load_dword s[sgprPostLoopFusedStore], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xd8
s_load_dword s39, s[sgprKernArgAddress:sgprKernArgAddress+1], 0xdc
label_LoadAddressScaleAlphaVecDone:
s_waitcnt lgkmcnt(0)                               // wait for runtime AddressScaleAlphaVec
s_or_b32 s38, s[sgprPostLoopFusedStore], s38       // bad |= AddressScaleAlphaVec[0]
s_or_b32 s38, s39, s38                             // bad |= AddressScaleAlphaVec[1] (non-null -> plain)

/* PLSIN guard-hoist: runtime AddressBias -> PLAIN NLL */
s_and_b32 s56, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s56, 2                                // ArgType == 2 uses external epilogue struct
s_cbranch_scc1 label_LoadExternalAddressBias
s_load_dword s[sgprPostLoopFusedStore], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xb8
s_load_dword s39, s[sgprKernArgAddress:sgprKernArgAddress+1], 0xbc
s_branch label_LoadAddressBiasDone
label_LoadExternalAddressBias:
s_load_dword s[sgprPostLoopFusedStore], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xe0
s_load_dword s39, s[sgprKernArgAddress:sgprKernArgAddress+1], 0xe4
label_LoadAddressBiasDone:
s_waitcnt lgkmcnt(0)                               // wait for runtime AddressBias
s_or_b32 s38, s[sgprPostLoopFusedStore], s38       // bad |= AddressBias[0]
s_or_b32 s38, s39, s38                             // bad |= AddressBias[1] (non-null -> plain)
s_or_b32 s38, s[sgprStreamKLocalStart], s38        // bad |= StreamKLocalStart (not start -> split contributor, not fused)
v_readfirstlane_b32 s56, v1                        // ItersPerTile const -> sgpr
s_cmp_lg_u32 s[sgprStreamKLocalEnd], s56           // wg did not finish this tile ?
s_cselect_b32 s38, 1, s38                          // bad |= (not finish) -> split contributor, not fused
s_cmp_eq_u32 s38, 0                                // every folded sub-guard passed ?
s_cselect_b32 s[sgprPostLoopFusedStore], 1, 0      // tentatively fuse-eligible

/* PLSIN guard-hoist: fold alpha==1 into PostLoopFusedStore */
s_cmp_eq_u32 s[sgprAlpha], 1.0                     // Alpha == 1.0 ?
s_cselect_b32 s[sgprPostLoopFusedStore], s[sgprPostLoopFusedStore], 0 // alpha != 1 -> not fused

/* PLSIN guard-hoist: fold full-tile M (WorkGroup0 < SizeX / 32) into PostLoopFusedStore */
s_lshr_b32 s39, s[sgprSizeI], 5                    // s39 = s[sgprSizeI] / 32
s_cmp_lt_u32 s[sgprWorkGroup0], s39                // full-tile in M ?
s_cselect_b32 s[sgprPostLoopFusedStore], s[sgprPostLoopFusedStore], 0 // partial M tile -> not fused

/* PLSIN guard-hoist: fold full-tile N (WorkGroup1 < SizeX / 64) into PostLoopFusedStore */
s_lshr_b32 s39, s[sgprSizeJ], 6                    // s39 = s[sgprSizeJ] / 64
s_cmp_lt_u32 s[sgprWorkGroup1], s39                // full-tile in N ?
s_cselect_b32 s[sgprPostLoopFusedStore], s[sgprPostLoopFusedStore], 0 // partial N tile -> not fused
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[44:47], v10 offset:0                // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[48:51], v12 offset:0                // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v15 offset:0                // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v17 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v15 offset:2048             // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v17 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v15 offset:4096             // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v17 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v15 offset:6144             // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[88:91], v17 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
ds_read_b32 v26, v21 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
ds_read_b32 v124, v24 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
ds_read_b32 v125, v24 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
s_cmp_le_u32 s[sgprLoopCounterL], 1                // LoopCounter LE 1?
s_cbranch_scc0 label_NoBranch_6                    // Only branch on scc1
// skip to NLL (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_SkipToNLL, 4                  // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_SkipToNLL
label_NoBranch_6:
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v8, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 nt lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 1024
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v9, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 nt lds // grBaseId = 0, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s13 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s14 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s15 offen offset:0 lds // grBaseId = 3, i= 0
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v19, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v23, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 3968
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v8, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 nt lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4992
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v9, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 nt lds // grBaseId = 2, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8064
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], 0 offen offset:128 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 10112
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s13 offen offset:128 lds // grBaseId = 5, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12160
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s14 offen offset:128 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 14208
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s15 offen offset:128 lds // grBaseId = 7, i= 0
s_cmp_le_u32 s[sgprLoopCounterL], 2                // LoopCounter LE 2?
s_cbranch_scc0 label_NoBranch_8                    // Only branch on scc1
// skip to NGLL (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_SkipToNGLL, 4                 // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_SkipToNGLL
label_NoBranch_8:
/* PRELOOP end */
/* MAINLOOP */
.align 16
label_LoopBeginL:
/* MAINLOOP_C0 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v26, v26, v26, v20                      // scaleMXSA[group0]: start-parity byte fix-up
s_nop 1 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[60:67], v[28:31], v26, v124 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(14)                                // Wait GR (per-subIterK): A=2 B=8 SA=1 SB=1
s_barrier                                          // Barrier
ds_read_b128 v[52:55], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[92:95], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[96:99], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v15 offset:10240          // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v17 offset:10240          // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[68:75], v[32:35], v26, v124 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
ds_read_b128 v[108:111], v15 offset:12288          // SubtileB[2, 1] subIterK=0 read=0
s_add_u32 s[sgprSrdA], s[sgprSrdA], 256            // A: advance SRD by 256 bytes
ds_read_b128 v[112:115], v17 offset:12288          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[76:83], v[36:39], v26, v125 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
ds_read_b128 v[116:119], v15 offset:14336          // SubtileB[3, 1] subIterK=0 read=0
/* Emit code to swap A GR m0 offsets */
ds_read_b128 v[120:123], v17 offset:14336          // SubtileB[3, 1] subIterK=0 read=1
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v8, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 nt lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 1024
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v9, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 nt lds // grBaseId = 0, i= 1
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s13 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s14 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s15 offen offset:0 lds // grBaseId = 3, i= 0
/* Scale SRD update: MXSA += 256 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v19, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[84:91], v[40:43], v26, v125 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[52:59], v[92:99], v[28:31], v26, v124 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(13)                                // Wait GR (per-subIterK): A=2 B=8 SA=1 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v10, v10, v11
v_xor_b32 v12, v12, v13
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v15, v15, v16
v_xor_b32 v17, v17, v18
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v21, v21, v22
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v24, v24, v25
ds_read_b128 v[44:47], v10 offset:0                // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[48:51], v12 offset:0                // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v15 offset:0                // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v17 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v15 offset:2048             // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v17 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v15 offset:4096             // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v17 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v15 offset:6144             // SubtileB[3, 0] subIterK=0 read=0
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[52:59], v[100:107], v[32:35], v26, v124 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
ds_read_b128 v[88:91], v17 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b32 v27, v21 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[52:59], v[108:115], v[36:39], v26, v125 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
ds_read_b32 v126, v24 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
/* Emit code to swap MXSB GR m0 offsets */
ds_read_b32 v127, v24 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v23, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
s_barrier                                          // Barrier
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 3968
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v8, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 nt lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4992
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v9, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 nt lds // grBaseId = 2, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8064
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], 0 offen offset:128 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 10112
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s13 offen offset:128 lds // grBaseId = 5, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12160
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s14 offen offset:128 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 14208
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s15 offen offset:128 lds // grBaseId = 7, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[52:59], v[116:123], v[40:43], v26, v125 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
/* MAINLOOP_C0 end */
s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], 1 // dec counterL (copy 0)
s_cmp_eq_u32 s[sgprLoopCounterL], 2                // counterL == 2? (copy 0 exit)
s_cbranch_scc0 label_NoBranch_12                   // Only branch on scc1
// copy 0 exit → NGLL_C0 (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_ExitC0, 4                     // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_ExitC0
label_NoBranch_12:
/* MAINLOOP_C1 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v27, v27, v27, v20                      // scaleMXSA[group0]: start-parity byte fix-up
s_nop 1 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[60:67], v[28:31], v27, v126 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(14)                                // Wait GR (per-subIterK): A=2 B=8 SA=1 SB=1
s_barrier                                          // Barrier
ds_read_b128 v[52:55], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[92:95], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[96:99], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v15 offset:10240          // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v17 offset:10240          // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[68:75], v[32:35], v27, v126 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
ds_read_b128 v[108:111], v15 offset:12288          // SubtileB[2, 1] subIterK=0 read=0
s_add_u32 s[sgprSrdA], s[sgprSrdA], 256            // A: advance SRD by 256 bytes
ds_read_b128 v[112:115], v17 offset:12288          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[76:83], v[36:39], v27, v127 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
ds_read_b128 v[116:119], v15 offset:14336          // SubtileB[3, 1] subIterK=0 read=0
/* Emit code to swap A GR m0 offsets */
ds_read_b128 v[120:123], v17 offset:14336          // SubtileB[3, 1] subIterK=0 read=1
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v8, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 nt lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 1024
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v9, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 nt lds // grBaseId = 0, i= 1
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s13 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s14 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s15 offen offset:0 lds // grBaseId = 3, i= 0
/* Scale SRD update: MXSA += 256 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v19, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[84:91], v[40:43], v27, v127 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[52:59], v[92:99], v[28:31], v27, v126 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(13)                                // Wait GR (per-subIterK): A=2 B=8 SA=1 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v10, v10, v11
v_xor_b32 v12, v12, v13
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v15, v15, v16
v_xor_b32 v17, v17, v18
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v21, v21, v22
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v24, v24, v25
ds_read_b128 v[44:47], v10 offset:0                // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[48:51], v12 offset:0                // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v15 offset:0                // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v17 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v15 offset:2048             // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v17 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v15 offset:4096             // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v17 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v15 offset:6144             // SubtileB[3, 0] subIterK=0 read=0
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[52:59], v[100:107], v[32:35], v27, v126 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
ds_read_b128 v[88:91], v17 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b32 v26, v21 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[52:59], v[108:115], v[36:39], v27, v127 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
ds_read_b32 v124, v24 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
/* Emit code to swap MXSB GR m0 offsets */
ds_read_b32 v125, v24 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v23, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
s_barrier                                          // Barrier
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 3968
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v8, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 nt lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4992
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v9, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 nt lds // grBaseId = 2, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8064
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], 0 offen offset:128 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 10112
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s13 offen offset:128 lds // grBaseId = 5, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12160
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s14 offen offset:128 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 14208
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s15 offen offset:128 lds // grBaseId = 7, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[52:59], v[116:123], v[40:43], v27, v127 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
/* MAINLOOP_C1 end */
s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], 1 // dec counterL (copy 1)
s_cmp_eq_u32 s[sgprLoopCounterL], 2                // counterL == 2? (copy 1 exit)
s_cbranch_scc0 label_LoopBeginL                    // restart mainloop
label_SkipMainloop:
label_SkipToNGLL:
/* NGLL_C1 */

/* PostLoopStoreInNll front guard: FUSED iff (no tail) && beta==0 && full-tile, else PLAIN */

/* Fused-store guard: FULL eligibility hoisted (no-tail && beta==0 && full-tile(M,N) && SK-owner && alpha==1 && SAV==null) -> PostLoopFusedStore, else -> label_NGLL_C1_PlainNGLL */
s_cmp_eq_u32 s[sgprPostLoopFusedStore], 1          // fused guard: hoisted full eligibility == 1?
s_cbranch_scc1 label_NoBranch_14                   // Only branch on scc0
// not eligible -> not fused (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_NGLL_C1_PlainNGLL, 4          // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_NGLL_C1_PlainNGLL
label_NoBranch_14:
/* NGLL_C1_PostLoopInitInNGLL */
/* NGLL_C1_INIT start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v26, v26, v26, v20                      // scaleMXSA[group0]: start-parity byte fix-up
s_nop 1 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[60:67], v[28:31], v26, v124 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
/* computeStoreVgprs */
v_lshrrev_b32 v132, 6, v[vgprSerial]               // 132 = Serial / 64
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[52:55], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[92:95], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[96:99], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v15 offset:10240          // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v17 offset:10240          // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[68:75], v[32:35], v26, v124 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_lshrrev_b32 v133, 1, v132                        // 133 = 132 / 2
v_lshlrev_b32 v129, 6, v133                        // wave coordination offset 1
ds_read_b128 v[108:111], v15 offset:12288          // SubtileB[2, 1] subIterK=0 read=0
s_add_u32 s[sgprSrdA], s[sgprSrdA], 256            // A: advance SRD by 256 bytes
ds_read_b128 v[112:115], v17 offset:12288          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[76:83], v[36:39], v26, v125 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_and_b32 v133, 15, v[vgprSerial]                  // v133 = v[vgprSerial] % 16
v_add_lshl_u32 v129, v133, v129, 0                 // coordination 1 = vwB *(wave_id1 + tid1)
ds_read_b128 v[116:119], v15 offset:14336          // SubtileB[3, 1] subIterK=0 read=0
/* Emit code to swap A GR m0 offsets */
ds_read_b128 v[120:123], v17 offset:14336          // SubtileB[3, 1] subIterK=0 read=1
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Scale SRD update: MXSA += 256 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[84:91], v[40:43], v26, v125 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
v_mul_lo_u32 v130, v129, s[sgprStrideC1J]          //  offset 1
v_mul_lo_u32 v131, v129, s[sgprStrideD1J]          //  offset 1
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[52:59], v[92:99], v[28:31], v26, v124 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_and_b32 v133, 1, v132                            // v133 = v132 % 2
v_lshlrev_b32 v133, 4, v133                        // wave coordination offset 0
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v10, v10, v11
v_xor_b32 v12, v12, v13
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v15, v15, v16
v_xor_b32 v17, v17, v18
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v21, v21, v22
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v24, v24, v25
ds_read_b128 v[44:47], v10 offset:0                // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[48:51], v12 offset:0                // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v15 offset:0                // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v17 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v15 offset:2048             // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v17 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v15 offset:4096             // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v17 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v15 offset:6144             // SubtileB[3, 0] subIterK=0 read=0
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[52:59], v[100:107], v[32:35], v26, v124 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_and_b32 v128, 63, v[vgprSerial]                  // v128 = v[vgprSerial] % 64
v_lshrrev_b32 v128, 4, v128                        // 128 = 128 / 16
ds_read_b128 v[88:91], v17 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b32 v27, v21 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[52:59], v[108:115], v[36:39], v26, v125 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
v_lshlrev_b32 v128, 2, v128                        // thread0 * continuous_output
v_add_lshl_u32 v128, v133, v128, 0                 // coordination 0 = vwA *(wave_id0 + tid0)
ds_read_b32 v126, v24 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
/* Emit code to swap MXSB GR m0 offsets */
ds_read_b32 v127, v24 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[52:59], v[116:123], v[40:43], v26, v125 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
s_mul_i32 s38, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v128, s38, v128                          // coord 0 = (tid0/MI_m)*4 + waveG0*MIB_m + MT0*SG0
/* NGLL_C1_INIT end */
s_mul_i32 s38, 64, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v129, s38, v129                          // coord 1 = (tid0%MI_m) + waveG1*MIB_n + MT1*SG1
s_branch label_NGLL_C1_PostInitNGLL                // PostLoopStoreInNll: PostLoopInitInNGLL done, skip plainNGLL
label_NGLL_C1_PlainNGLL:
/* NGLL_C1 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v26, v26, v26, v20                      // scaleMXSA[group0]: start-parity byte fix-up
s_nop 1 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[60:67], v[28:31], v26, v124 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[52:55], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[92:95], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[96:99], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v15 offset:10240          // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v17 offset:10240          // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[68:75], v[32:35], v26, v124 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
ds_read_b128 v[108:111], v15 offset:12288          // SubtileB[2, 1] subIterK=0 read=0
s_add_u32 s[sgprSrdA], s[sgprSrdA], 256            // A: advance SRD by 256 bytes
ds_read_b128 v[112:115], v17 offset:12288          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[76:83], v[36:39], v26, v125 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
ds_read_b128 v[116:119], v15 offset:14336          // SubtileB[3, 1] subIterK=0 read=0
/* Emit code to swap A GR m0 offsets */
ds_read_b128 v[120:123], v17 offset:14336          // SubtileB[3, 1] subIterK=0 read=1
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Scale SRD update: MXSA += 256 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[84:91], v[40:43], v26, v125 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[52:59], v[92:99], v[28:31], v26, v124 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v10, v10, v11
v_xor_b32 v12, v12, v13
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v15, v15, v16
v_xor_b32 v17, v17, v18
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v21, v21, v22
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v24, v24, v25
ds_read_b128 v[44:47], v10 offset:0                // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[48:51], v12 offset:0                // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v15 offset:0                // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v17 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v15 offset:2048             // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v17 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v15 offset:4096             // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v17 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v15 offset:6144             // SubtileB[3, 0] subIterK=0 read=0
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[52:59], v[100:107], v[32:35], v26, v124 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
ds_read_b128 v[88:91], v17 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b32 v27, v21 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[52:59], v[108:115], v[36:39], v26, v125 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
ds_read_b32 v126, v24 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
/* Emit code to swap MXSB GR m0 offsets */
ds_read_b32 v127, v24 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[52:59], v[116:123], v[40:43], v26, v125 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
/* NGLL_C1 end */
label_NGLL_C1_PostInitNGLL:
/* NLL_C1 */

/* PostLoopStoreInNll front guard: FUSED iff (no tail) && beta==0 && full-tile, else PLAIN */

/* Fused-store guard: FULL eligibility hoisted (no-tail && beta==0 && full-tile(M,N) && SK-owner && alpha==1 && SAV==null) -> PostLoopFusedStore, else -> label_NLL_C1_PlainNLL */
s_cmp_eq_u32 s[sgprPostLoopFusedStore], 1          // fused guard: hoisted full eligibility == 1?
s_cbranch_scc1 label_NoBranch_16                   // Only branch on scc0
// not eligible -> not fused (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_NLL_C1_PlainNLL, 4            // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_NLL_C1_PlainNLL
label_NoBranch_16:
/* NLL_C1_FUSED start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v27, v27, v27, v20                      // scaleMXSA[group0]: start-parity byte fix-up
s_nop 1 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[60:67], v[28:31], v27, v126 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
.set sgprSrdD, 72
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[52:55], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[92:95], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[96:99], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v15 offset:10240          // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v17 offset:10240          // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[68:75], v[32:35], v27, v126 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
s_nop 1                                            // alpha >= numSgprPreload, wait for kern args before
ds_read_b128 v[108:111], v15 offset:12288          // SubtileB[2, 1] subIterK=0 read=0
ds_read_b128 v[112:115], v17 offset:12288          // SubtileB[2, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[76:83], v[36:39], v27, v127 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
s_and_b32 s38, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
ds_read_b128 v[116:119], v15 offset:14336          // SubtileB[3, 1] subIterK=0 read=0
ds_read_b128 v[120:123], v17 offset:14336          // SubtileB[3, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[84:91], v[40:43], v27, v127 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
s_cmp_eq_u32 s38, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_RegularSrdInitializationDFused1
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_GeneralBatchedGemmSrdInitiationDFused1 // Parallel Reduction for General Batched GEMM, Srd initialized to workspace
label_RegularSrdInitializationDFused1:  /// Regular SRD initialization for non-General Batched GEMM for D
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], s[sgprAddressD+0:sgprAddressD+0+1] // init SRD base address
s_branch label_GeneralBatchedGemmSrdInitiationDFused1_End
label_GeneralBatchedGemmSrdInitiationDFused1:  /// Handling General Batched GEMM SRD initialization
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], 0            // init SRD to 0
label_GeneralBatchedGemmSrdInitiationDFused1_End:  /// End of handling General Batched GEMM SRD initialization
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[52:59], v[92:99], v[28:31], v27, v126 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_mov_b32 s[sgprSrdD+2], BufferOOB
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v10, v10, v11
v_xor_b32 v12, v12, v13
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v15, v15, v16
v_xor_b32 v17, v17, v18
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[52:59], v[100:107], v[32:35], v27, v126 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
s_mov_b32 s[sgprSrdD+3], Srd127_96                 // Set bits 127_96 in post-loop SRD
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v21, v21, v22
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[52:59], v[108:115], v[36:39], v27, v127 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]

/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v24, v24, v25
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[52:59], v[116:123], v[40:43], v27, v127 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]

/* NLL_C1_FUSED end */
s_mul_i32 s78, MT1, s[sgprWorkGroup1]              // <- wg1*MT1
s_mul_hi_u32 s77, s78, s[sgprStrideD1J]            // ScaleD s78 by Stride
s_mul_i32 s76, s78, s[sgprStrideD1J]               // ScaleD s78 by Stride
s_lshl_b64 s[76:77], s[76:77], 1                   // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s76        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s77       // add hi to SRD

s_and_b32 s38, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
/* PostLoopStoreInNll 4d-3a: beta0/NonEdge D store inside FUSED NLL */
.set vgprValuC, 132
.set sgprAddressScaleA, 40
.set sgprAddressScaleB, 42
.set sgprAddressScaleAlphaVec, 56
.set sgprAddressBias, 60
.set sgprBiasType, 62
.set sgprBiasStride, 63
.set sgpractivationAlpha, 64
.set sgpractivationBeta, 65
.set sgprActivationType, 66
/* Check if custom structure pointer is null */
s_and_b32 s38, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s38, 2                                // ArgType == 2 ?
s_cbranch_scc1 label_LoadExternalEpilogueStruct    // branch if ArgType == 2
s_load_dwordx4 s[40:43], s[sgprKernArgAddress:sgprKernArgAddress+1], 160 // 160
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 176 // 176
s_load_dwordx4 s[60:63], s[sgprKernArgAddress:sgprKernArgAddress+1], 184 // 184
s_load_dwordx2 s[64:65], s[sgprKernArgAddress:sgprKernArgAddress+1], 200 // 200
s_load_dword s66, s[sgprKernArgAddress:sgprKernArgAddress+1], 208 // 208
s_branch label_LoadExternalEpilogueStructEnd
label_LoadExternalEpilogueStruct:
s_load_dwordx4 s[40:43], s[sgprKernArgAddress:sgprKernArgAddress+1], 184 // 184
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 216 // 216
s_load_dwordx4 s[60:63], s[sgprKernArgAddress:sgprKernArgAddress+1], 224 // 224
s_load_dwordx2 s[64:65], s[sgprKernArgAddress:sgprKernArgAddress+1], 256 // 256
s_load_dword s66, s[sgprKernArgAddress:sgprKernArgAddress+1], 264 // 264
label_LoadExternalEpilogueStructEnd:
s_cmp_eq_u32 s38, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadDFused1
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_GeneralBatchedGemmLoadDFused1
label_StridedBatchedGemmLoadDFused1:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s77, s[sgprWorkGroup2], s[sgprStrideDK] // ScaleD s[sgprWorkGroup2] by Stride
s_mul_i32 s76, s[sgprWorkGroup2], s[sgprStrideDK]  // ScaleD s[sgprWorkGroup2] by Stride
s_lshl_b64 s[76:77], s[76:77], 1                   // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s76        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s77       // add hi to SRD
s_branch label_GeneralBatchedGemmLoadDFused1_End
label_GeneralBatchedGemmLoadDFused1:  /// Computing the Batch Matrix's base address for General Batched GEMM
s_mul_i32 s76, 8, s[sgprWorkGroup2]                // Compute stride in bytes into Pointer Array
s_add_u32 s76, s76, s[sgprAddressD+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s77, s[sgprAddressD+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[76:77], s[76:77], 0               // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for the Matrix Address Load from the Pointer Array
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s76        // Offsetting within the Batch Matrix [Lower half of address]
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s77       // Offsetting within the Batch Matrix [Higher half of address]
s_load_dwordx2 s[76:77], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xd4 // Load batchOffsetD from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s76        // Add matrix address to SRD (low)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s77       // Add matrix address to SRD (high)
label_GeneralBatchedGemmLoadDFused1_End:  /// End of label GeneralBatchedGemmLoadDFused1

.set sgprSrdBias, 76
s_waitcnt 0                                        // PostLoopStoreInNll: drain NLL DS/global traffic before fused store
/* PostLoopStoreInNll init-hoist: reuse coord0/1/coutRowPtrD from PostLoopInitInNGLL */

/* PLSIN numIter<PGR: refill hoisted store coords when NGLL was skipped */
s_lshr_b32 s38, s[sgprSizesSum+0], 0x8             // numIter = SizesSum / DepthU
s_cmp_ge_u32 s38, 2                                // numIter >= PGR? (NGLL ran -> hoisted coords valid)
s_cbranch_scc1 label_PLSIN_coordsValid             // coords already computed by NGLL init-hoist -> skip recompute
/* computeStoreVgprs */
v_lshrrev_b32 v133, 6, v[vgprSerial]               // 133 = Serial / 64
v_lshrrev_b32 v134, 1, v133                        // 134 = 133 / 2
v_lshlrev_b32 v129, 6, v134                        // wave coordination offset 1
v_and_b32 v134, 15, v[vgprSerial]                  // v134 = v[vgprSerial] % 16
v_add_lshl_u32 v129, v134, v129, 0                 // coordination 1 = vwB *(wave_id1 + tid1)
v_mul_lo_u32 v130, v129, s[sgprStrideC1J]          //  offset 1
v_mul_lo_u32 v131, v129, s[sgprStrideD1J]          //  offset 1
v_and_b32 v134, 1, v133                            // v134 = v133 % 2
v_lshlrev_b32 v134, 4, v134                        // wave coordination offset 0
v_and_b32 v128, 63, v[vgprSerial]                  // v128 = v[vgprSerial] % 64
v_lshrrev_b32 v128, 4, v128                        // 128 = 128 / 16
v_lshlrev_b32 v128, 2, v128                        // thread0 * continuous_output
v_add_lshl_u32 v128, v134, v128, 0                 // coordination 0 = vwA *(wave_id0 + tid0)
s_mul_i32 s38, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v128, s38, v128                          // coord 0 = (tid0/MI_m)*4 + waveG0*MIB_m + MT0*SG0
s_mul_i32 s38, 64, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v129, s38, v129                          // coord 1 = (tid0%MI_m) + waveG1*MIB_n + MT1*SG1
label_PLSIN_coordsValid:

/******************************************/
/* Global Write Elements                  */
/******************************************/
s_waitcnt lgkmcnt(0)                               // wait for 52 bytes of kern args.
s_add_u32 s38, s[sgprWorkGroup2], 0x1
s_mul_i32 s38, s[sgprBiasStride], s38              // stride * (wg+1)
s_cmp_eq_u32 s38, 0                                // bias stride = 0?
s_cselect_b32 s38, s[sgprSizeI], s38
s_mov_b64 s[sgprSrdBias+0:sgprSrdBias+0+1], s[sgprAddressBias+0:sgprAddressBias+0+1] // init SRD base address
s_mov_b32 s[sgprSrdBias+3], Srd127_96              // Set bits 127_96 in post-loop SRD
s_cmp_eq_u64 s[sgprAddressBias+0:sgprAddressBias+0+1], 0 // AddressBias == 0 (null) ?
s_cselect_b32 s[sgprSrdBias+2], 0, s38             // num_records = (Address == 0) ? 0 : len

label_Load_Biasf32_0:
s_cmpk_lg_u32 s[sgprBiasType], 0                   // BiasType != 0
s_cbranch_scc1 label_Load_Biasbf16_0               // Branch if true

/******************************************/
/* Read vector to LDS                     */
/******************************************/
s_mul_i32 s38, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v133, s38, v[vgprSerial]                 // coord 0 = wgp0 * MT0 + thread offset
s_mul_i32 s[sgprSrdBias+2], 0x4, s[sgprSrdBias+2]  // scaled by BPE
s_mul_i32 s38, s[sgprBiasStride], s[sgprWorkGroup2] // Stride * WG
v_add_u32 v135, s38, v133                          // coord 0 = wgp0 * MT0 + thread offset + Stride * WG
v_lshlrev_b32 v135, 0x2, v135                      // Global bias address scaled by BPE
s_mul_i32 s38, 64, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v133, s38, v[vgprSerial]                 // coord 1 = wgp1 * MT1 + thread offset
buffer_load_dword v134, v135, s[sgprSrdBias:sgprSrdBias+3], 0 offen offset:0 // Load Bias
v_lshlrev_b32 v133, 0x2, v[vgprSerial]             // Local address scaled by BPE
s_barrier                                          // wait for all global loads.
s_waitcnt vmcnt(0)                                 // wait for global load
ds_write_b32 v133, v134 offset:0                   // store bias
s_branch label_Load_Bias_End                       // Branch to load bias end
label_Load_Biasbf16_0:
s_cmpk_lg_u32 s[sgprBiasType], 7                   // BiasType != 7
s_cbranch_scc1 label_Load_Bias_End                 // Branch if true

/******************************************/
/* Read vector to LDS                     */
/******************************************/
s_mul_i32 s38, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v133, s38, v[vgprSerial]                 // coord 0 = wgp0 * MT0 + thread offset
s_mul_i32 s[sgprSrdBias+2], 0x2, s[sgprSrdBias+2]  // scaled by BPE
s_mul_i32 s38, s[sgprBiasStride], s[sgprWorkGroup2] // Stride * WG
v_add_u32 v135, s38, v133                          // coord 0 = wgp0 * MT0 + thread offset + Stride * WG
v_lshlrev_b32 v135, 0x1, v135                      // Global bias address scaled by BPE
s_mul_i32 s38, 64, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v133, s38, v[vgprSerial]                 // coord 1 = wgp1 * MT1 + thread offset
buffer_load_short_d16 v134, v135, s[sgprSrdBias:sgprSrdBias+3], 0 offen offset:0 // Load Bias
v_lshlrev_b32 v133, 0x2, v[vgprSerial]             // Local address scaled by BPE
s_barrier                                          // wait for all global loads.
s_waitcnt vmcnt(0)                                 // wait for global load
v_cvt_f32_bf16 v134, v134 src0_sel:WORD_0          // cvt bf16 to fp32. 
ds_write_b32 v133, v134 offset:0                   // store bias
s_branch label_Load_Bias_End                       // Branch to load bias end
label_Load_Bias_End:

/* hoisted 16bit dwordx4 store lane math (wave-invariant, once per store) */
v_and_b32 v145, 63, v[vgprSerial]                  // lane_id = Serial & (WS-1)
v_lshrrev_b32 v145, 4, v145                        // lane_group = lane_id >> 4
v_lshlrev_b32 v145, 3, v145                        // vgprLaneGroupDelta = lane_group * 8
v_lshrrev_b32 v144, 3, v145                        // lane_group = vgprLaneGroupDelta >> 3
v_and_b32 v144, 1, v144                            // lane_group & 1
v_mul_lo_u32 v144, v144, 24                        // (lane_group&1)*12 rows = permlane16 row-byte delta
s_cmpk_eq_u32 s[sgprActivationType], 3             // activationType == 3
s_cbranch_scc1 label_To_Activation_Gelu_VW4        // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 5             // activationType == 5
s_cbranch_scc1 label_To_Activation_Relu_VW4        // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 6             // activationType == 6
s_cbranch_scc1 label_To_Activation_Sigmoid_VW4     // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 11            // activationType == 11
s_cbranch_scc1 label_To_Activation_Silu_VW4        // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 13            // activationType == 13
s_cbranch_scc1 label_To_Activation_Clamp_VW4       // Branch if true
label_To_Activation_None_VW4:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_None_VW4, 4        // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd
label_To_Activation_Gelu_VW4:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_Gelu_VW4, 4        // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd
label_To_Activation_Relu_VW4:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_Relu_VW4, 4        // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd
label_To_Activation_Sigmoid_VW4:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_Sigmoid_VW4, 4     // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd
label_To_Activation_Silu_VW4:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_Silu_VW4, 4        // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd
label_To_Activation_Clamp_VW4:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_Clamp_VW4, 4       // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd
label_ActivationSetPCAddrEnd:
label_GW_B0_GSU1:
label_GW_B0_FD0_GSU1:
label_GW_B0_FD0_VW4_GSU1_Then:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=4 */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4); (2,0,0,0:vw4); (3,0,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
s_mul_i32 s80, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v147, v128, s80
v_lshlrev_b32 v147, 0x2, v147                      // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b128 v[164:167], v147 offset:0             // load Bias
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_lshl_u32 v133, v131, v128, 1                 // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=128, coord0Vgpr=128 (multiple bpe)

/* apply mask, calc new C and issue writes */

/* permlane16 row-byte delta already hoisted out of the batch preamble */

/* 16bit dwordx4: lane_group*8 already hoisted out of the batch preamble */

s_waitcnt lgkmcnt(0)                               // dscnt(0) = 1 - 1 (bias) (interleaved)
v_mov_b32 v[vgprValuC+16], v28                     // copy MI out reg to vreg[0]
v_mov_b32 v[vgprValuC+17], v29                     // copy MI out reg to vreg[1]
v_mov_b32 v[vgprValuC+18], v30                     // copy MI out reg to vreg[2]
v_mov_b32 v[vgprValuC+19], v31                     // copy MI out reg to vreg[3]
v_pk_add_f32 v[134:135], v[164:165], v[vgprValuC+16:vgprValuC+16+1] // C += bias
v_pk_add_f32 v[136:137], v[166:167], v[vgprValuC+18:vgprValuC+18+1] // C += bias
s_swappc_b64 s[58:59], s[38:39]
v_mov_b64 v[148:149], v[134:135]
v_mov_b64 v[150:151], v[136:137]

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v142, 15, v[vgprSerial]                  // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v143, v142, s[sgprStrideD1J]          // col_in_wave * StrideD1J
v_lshlrev_b32 v142, 1, v143                        // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v142, v142, v145                         // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s80, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v142, v142, s80                          // vaddr += wg0_M_off
v_lshrrev_b32 v143, 6, v[vgprSerial]               // waveId = Serial >> 6
v_and_b32 v143, 1, v143                            // waveId0 = waveId & 1
s_mov_b32 s80, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v143, v143, s80                       // wave_M_off = waveId0 * 32
v_add_u32 v142, v142, v143                         // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v140, v[vgprValuC+16], v[vgprValuC+17] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v141, v[vgprValuC+18], v[vgprValuC+19] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[140:141], v142, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N0_end:  /// end of N group blockIdxN=0 (M cbranch target)
v_mov_b32 v[vgprValuC+20], v32                     // copy MI out reg to vreg[4]
v_mov_b32 v[vgprValuC+21], v33                     // copy MI out reg to vreg[5]
v_mov_b32 v[vgprValuC+22], v34                     // copy MI out reg to vreg[6]
v_mov_b32 v[vgprValuC+23], v35                     // copy MI out reg to vreg[7]
v_pk_add_f32 v[134:135], v[164:165], v[vgprValuC+20:vgprValuC+20+1] // C += bias
v_pk_add_f32 v[136:137], v[166:167], v[vgprValuC+22:vgprValuC+22+1] // C += bias
s_swappc_b64 s[58:59], s[38:39]
v_mov_b64 v[152:153], v[134:135]
v_mov_b64 v[154:155], v[136:137]
s_mul_i32 s80, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s80        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v142, 15, v[vgprSerial]                  // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v143, v142, s[sgprStrideD1J]          // col_in_wave * StrideD1J
v_lshlrev_b32 v142, 1, v143                        // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v142, v142, v145                         // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s80, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v142, v142, s80                          // vaddr += wg0_M_off
v_lshrrev_b32 v143, 6, v[vgprSerial]               // waveId = Serial >> 6
v_and_b32 v143, 1, v143                            // waveId0 = waveId & 1
s_mov_b32 s80, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v143, v143, s80                       // wave_M_off = waveId0 * 32
v_add_u32 v142, v142, v143                         // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v140, v[vgprValuC+20], v[vgprValuC+21] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v141, v[vgprValuC+22], v[vgprValuC+23] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[140:141], v142, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N1_end:  /// end of N group blockIdxN=1 (M cbranch target)
v_mov_b32 v[vgprValuC+24], v36                     // copy MI out reg to vreg[8]
v_mov_b32 v[vgprValuC+25], v37                     // copy MI out reg to vreg[9]
v_mov_b32 v[vgprValuC+26], v38                     // copy MI out reg to vreg[10]
v_mov_b32 v[vgprValuC+27], v39                     // copy MI out reg to vreg[11]
v_pk_add_f32 v[134:135], v[164:165], v[vgprValuC+24:vgprValuC+24+1] // C += bias
v_pk_add_f32 v[136:137], v[166:167], v[vgprValuC+26:vgprValuC+26+1] // C += bias
s_swappc_b64 s[58:59], s[38:39]
v_mov_b64 v[156:157], v[134:135]
v_mov_b64 v[158:159], v[136:137]
s_mul_i32 s80, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s80        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v142, 15, v[vgprSerial]                  // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v143, v142, s[sgprStrideD1J]          // col_in_wave * StrideD1J
v_lshlrev_b32 v142, 1, v143                        // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v142, v142, v145                         // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s80, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v142, v142, s80                          // vaddr += wg0_M_off
v_lshrrev_b32 v143, 6, v[vgprSerial]               // waveId = Serial >> 6
v_and_b32 v143, 1, v143                            // waveId0 = waveId & 1
s_mov_b32 s80, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v143, v143, s80                       // wave_M_off = waveId0 * 32
v_add_u32 v142, v142, v143                         // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v140, v[vgprValuC+24], v[vgprValuC+25] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v141, v[vgprValuC+26], v[vgprValuC+27] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[140:141], v142, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N2_end:  /// end of N group blockIdxN=2 (M cbranch target)
v_mov_b32 v[vgprValuC+28], v40                     // copy MI out reg to vreg[12]
v_mov_b32 v[vgprValuC+29], v41                     // copy MI out reg to vreg[13]
v_mov_b32 v[vgprValuC+30], v42                     // copy MI out reg to vreg[14]
v_mov_b32 v[vgprValuC+31], v43                     // copy MI out reg to vreg[15]
v_pk_add_f32 v[134:135], v[164:165], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[136:137], v[166:167], v[vgprValuC+30:vgprValuC+30+1] // C += bias
s_swappc_b64 s[58:59], s[38:39]
v_mov_b64 v[160:161], v[134:135]
v_mov_b64 v[162:163], v[136:137]
s_mul_i32 s80, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s80        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v142, 15, v[vgprSerial]                  // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v143, v142, s[sgprStrideD1J]          // col_in_wave * StrideD1J
v_lshlrev_b32 v142, 1, v143                        // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v142, v142, v145                         // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s80, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v142, v142, s80                          // vaddr += wg0_M_off
v_lshrrev_b32 v143, 6, v[vgprSerial]               // waveId = Serial >> 6
v_and_b32 v143, 1, v143                            // waveId0 = waveId & 1
s_mov_b32 s80, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v143, v143, s80                       // wave_M_off = waveId0 * 32
v_add_u32 v142, v142, v143                         // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v140, v[vgprValuC+28], v[vgprValuC+29] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v141, v[vgprValuC+30], v[vgprValuC+31] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[140:141], v142, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N3_end:  /// end of N group blockIdxN=3 (M cbranch target)
label_subtile_all_stores_end:  /// end of all subtile NonEdge D stores
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End                              // jump to end
label_GW_End:
.set sgprSrdD, UNDEF
.set sgprSrdBias, UNDEF
.set sgprActivationType, UNDEF
.set sgpractivationBeta, UNDEF
.set sgpractivationAlpha, UNDEF
.set sgprBiasStride, UNDEF
.set sgprBiasType, UNDEF
.set sgprAddressBias, UNDEF
.set sgprAddressScaleAlphaVec, UNDEF
.set sgprAddressScaleB, UNDEF
.set sgprAddressScaleA, UNDEF
// PostLoopStoreInNll: FUSED done, skip PLAIN NLL + exit paths -> label_SkipPostLoopStore (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_SkipPostLoopStore, 4          // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_SkipPostLoopStore
label_NLL_C1_PlainNLL:
s_trap 2 // PLSKEEP diagnostic: generic store reached for eligible benchmark
/* NLL_C1 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v27, v27, v27, v20                      // scaleMXSA[group0]: start-parity byte fix-up
s_nop 1 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[60:67], v[28:31], v27, v126 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[52:55], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[92:95], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[96:99], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v15 offset:10240          // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v17 offset:10240          // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[68:75], v[32:35], v27, v126 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
ds_read_b128 v[108:111], v15 offset:12288          // SubtileB[2, 1] subIterK=0 read=0
ds_read_b128 v[112:115], v17 offset:12288          // SubtileB[2, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[76:83], v[36:39], v27, v127 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
ds_read_b128 v[116:119], v15 offset:14336          // SubtileB[3, 1] subIterK=0 read=0
ds_read_b128 v[120:123], v17 offset:14336          // SubtileB[3, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[84:91], v[40:43], v27, v127 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[52:59], v[92:99], v[28:31], v27, v126 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v10, v10, v11
v_xor_b32 v12, v12, v13
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v15, v15, v16
v_xor_b32 v17, v17, v18
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[52:59], v[100:107], v[32:35], v27, v126 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v21, v21, v22
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[52:59], v[108:115], v[36:39], v27, v127 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v24, v24, v25
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[52:59], v[116:123], v[40:43], v27, v127 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
/* NLL_C1 end */
label_NLL_C1_PostFusedNLL:
// skip other exit paths (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_SkipToEnd, 4                  // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_SkipToEnd
label_ExitC0:
/* NGLL_C0 */

/* PostLoopStoreInNll front guard: FUSED iff (no tail) && beta==0 && full-tile, else PLAIN */

/* Fused-store guard: FULL eligibility hoisted (no-tail && beta==0 && full-tile(M,N) && SK-owner && alpha==1 && SAV==null) -> PostLoopFusedStore, else -> label_NGLL_C0_PlainNGLL */
s_cmp_eq_u32 s[sgprPostLoopFusedStore], 1          // fused guard: hoisted full eligibility == 1?
s_cbranch_scc1 label_NoBranch_18                   // Only branch on scc0
// not eligible -> not fused (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_NGLL_C0_PlainNGLL, 4          // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_NGLL_C0_PlainNGLL
label_NoBranch_18:
/* NGLL_C0_PostLoopInitInNGLL */
/* NGLL_C0_INIT start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v27, v27, v27, v20                      // scaleMXSA[group0]: start-parity byte fix-up
s_nop 1 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[60:67], v[28:31], v27, v126 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
/* computeStoreVgprs */
v_lshrrev_b32 v132, 6, v[vgprSerial]               // 132 = Serial / 64
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[52:55], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[92:95], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[96:99], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v15 offset:10240          // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v17 offset:10240          // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[68:75], v[32:35], v27, v126 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_lshrrev_b32 v133, 1, v132                        // 133 = 132 / 2
v_lshlrev_b32 v129, 6, v133                        // wave coordination offset 1
ds_read_b128 v[108:111], v15 offset:12288          // SubtileB[2, 1] subIterK=0 read=0
s_add_u32 s[sgprSrdA], s[sgprSrdA], 256            // A: advance SRD by 256 bytes
ds_read_b128 v[112:115], v17 offset:12288          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[76:83], v[36:39], v27, v127 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_and_b32 v133, 15, v[vgprSerial]                  // v133 = v[vgprSerial] % 16
v_add_lshl_u32 v129, v133, v129, 0                 // coordination 1 = vwB *(wave_id1 + tid1)
ds_read_b128 v[116:119], v15 offset:14336          // SubtileB[3, 1] subIterK=0 read=0
/* Emit code to swap A GR m0 offsets */
ds_read_b128 v[120:123], v17 offset:14336          // SubtileB[3, 1] subIterK=0 read=1
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Scale SRD update: MXSA += 256 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[84:91], v[40:43], v27, v127 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
v_mul_lo_u32 v130, v129, s[sgprStrideC1J]          //  offset 1
v_mul_lo_u32 v131, v129, s[sgprStrideD1J]          //  offset 1
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[52:59], v[92:99], v[28:31], v27, v126 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_and_b32 v133, 1, v132                            // v133 = v132 % 2
v_lshlrev_b32 v133, 4, v133                        // wave coordination offset 0
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v10, v10, v11
v_xor_b32 v12, v12, v13
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v15, v15, v16
v_xor_b32 v17, v17, v18
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v21, v21, v22
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v24, v24, v25
ds_read_b128 v[44:47], v10 offset:0                // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[48:51], v12 offset:0                // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v15 offset:0                // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v17 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v15 offset:2048             // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v17 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v15 offset:4096             // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v17 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v15 offset:6144             // SubtileB[3, 0] subIterK=0 read=0
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[52:59], v[100:107], v[32:35], v27, v126 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_and_b32 v128, 63, v[vgprSerial]                  // v128 = v[vgprSerial] % 64
v_lshrrev_b32 v128, 4, v128                        // 128 = 128 / 16
ds_read_b128 v[88:91], v17 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b32 v26, v21 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[52:59], v[108:115], v[36:39], v27, v127 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
v_lshlrev_b32 v128, 2, v128                        // thread0 * continuous_output
v_add_lshl_u32 v128, v133, v128, 0                 // coordination 0 = vwA *(wave_id0 + tid0)
ds_read_b32 v124, v24 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
/* Emit code to swap MXSB GR m0 offsets */
ds_read_b32 v125, v24 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[52:59], v[116:123], v[40:43], v27, v127 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
s_mul_i32 s38, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v128, s38, v128                          // coord 0 = (tid0/MI_m)*4 + waveG0*MIB_m + MT0*SG0
/* NGLL_C0_INIT end */
s_mul_i32 s38, 64, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v129, s38, v129                          // coord 1 = (tid0%MI_m) + waveG1*MIB_n + MT1*SG1
s_branch label_NGLL_C0_PostInitNGLL                // PostLoopStoreInNll: PostLoopInitInNGLL done, skip plainNGLL
label_NGLL_C0_PlainNGLL:
/* NGLL_C0 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v27, v27, v27, v20                      // scaleMXSA[group0]: start-parity byte fix-up
s_nop 1 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[60:67], v[28:31], v27, v126 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[52:55], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[92:95], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[96:99], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v15 offset:10240          // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v17 offset:10240          // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[68:75], v[32:35], v27, v126 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
ds_read_b128 v[108:111], v15 offset:12288          // SubtileB[2, 1] subIterK=0 read=0
s_add_u32 s[sgprSrdA], s[sgprSrdA], 256            // A: advance SRD by 256 bytes
ds_read_b128 v[112:115], v17 offset:12288          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[76:83], v[36:39], v27, v127 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
ds_read_b128 v[116:119], v15 offset:14336          // SubtileB[3, 1] subIterK=0 read=0
/* Emit code to swap A GR m0 offsets */
ds_read_b128 v[120:123], v17 offset:14336          // SubtileB[3, 1] subIterK=0 read=1
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Scale SRD update: MXSA += 256 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[84:91], v[40:43], v27, v127 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[52:59], v[92:99], v[28:31], v27, v126 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v10, v10, v11
v_xor_b32 v12, v12, v13
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v15, v15, v16
v_xor_b32 v17, v17, v18
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v21, v21, v22
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v24, v24, v25
ds_read_b128 v[44:47], v10 offset:0                // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[48:51], v12 offset:0                // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v15 offset:0                // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v17 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v15 offset:2048             // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v17 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v15 offset:4096             // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v17 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v15 offset:6144             // SubtileB[3, 0] subIterK=0 read=0
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[52:59], v[100:107], v[32:35], v27, v126 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
ds_read_b128 v[88:91], v17 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b32 v26, v21 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[52:59], v[108:115], v[36:39], v27, v127 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
ds_read_b32 v124, v24 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
/* Emit code to swap MXSB GR m0 offsets */
ds_read_b32 v125, v24 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[52:59], v[116:123], v[40:43], v27, v127 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
/* NGLL_C0 end */
label_NGLL_C0_PostInitNGLL:
label_SkipToNLL:
/* NLL_C0 */

/* PostLoopStoreInNll front guard: FUSED iff (no tail) && beta==0 && full-tile, else PLAIN */

/* Fused-store guard: FULL eligibility hoisted (no-tail && beta==0 && full-tile(M,N) && SK-owner && alpha==1 && SAV==null) -> PostLoopFusedStore, else -> label_NLL_C0_PlainNLL */
s_cmp_eq_u32 s[sgprPostLoopFusedStore], 1          // fused guard: hoisted full eligibility == 1?
s_cbranch_scc1 label_NoBranch_20                   // Only branch on scc0
// not eligible -> not fused (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_NLL_C0_PlainNLL, 4            // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_NLL_C0_PlainNLL
label_NoBranch_20:
/* NLL_C0_FUSED start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v26, v26, v26, v20                      // scaleMXSA[group0]: start-parity byte fix-up
s_nop 1 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[60:67], v[28:31], v26, v124 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
.set sgprSrdD, 72
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[52:55], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[92:95], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[96:99], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v15 offset:10240          // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v17 offset:10240          // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[68:75], v[32:35], v26, v124 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
s_nop 1                                            // alpha >= numSgprPreload, wait for kern args before
ds_read_b128 v[108:111], v15 offset:12288          // SubtileB[2, 1] subIterK=0 read=0
ds_read_b128 v[112:115], v17 offset:12288          // SubtileB[2, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[76:83], v[36:39], v26, v125 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
s_and_b32 s38, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
ds_read_b128 v[116:119], v15 offset:14336          // SubtileB[3, 1] subIterK=0 read=0
ds_read_b128 v[120:123], v17 offset:14336          // SubtileB[3, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[84:91], v[40:43], v26, v125 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
s_cmp_eq_u32 s38, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_RegularSrdInitializationDFused2
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_GeneralBatchedGemmSrdInitiationDFused2 // Parallel Reduction for General Batched GEMM, Srd initialized to workspace
label_RegularSrdInitializationDFused2:  /// Regular SRD initialization for non-General Batched GEMM for D
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], s[sgprAddressD+0:sgprAddressD+0+1] // init SRD base address
s_branch label_GeneralBatchedGemmSrdInitiationDFused2_End
label_GeneralBatchedGemmSrdInitiationDFused2:  /// Handling General Batched GEMM SRD initialization
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], 0            // init SRD to 0
label_GeneralBatchedGemmSrdInitiationDFused2_End:  /// End of handling General Batched GEMM SRD initialization
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[52:59], v[92:99], v[28:31], v26, v124 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_mov_b32 s[sgprSrdD+2], BufferOOB
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v10, v10, v11
v_xor_b32 v12, v12, v13
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v15, v15, v16
v_xor_b32 v17, v17, v18
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[52:59], v[100:107], v[32:35], v26, v124 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
s_mov_b32 s[sgprSrdD+3], Srd127_96                 // Set bits 127_96 in post-loop SRD
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v21, v21, v22
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[52:59], v[108:115], v[36:39], v26, v125 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]

/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v24, v24, v25
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[52:59], v[116:123], v[40:43], v26, v125 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]

/* NLL_C0_FUSED end */
s_mul_i32 s78, MT1, s[sgprWorkGroup1]              // <- wg1*MT1
s_mul_hi_u32 s77, s78, s[sgprStrideD1J]            // ScaleD s78 by Stride
s_mul_i32 s76, s78, s[sgprStrideD1J]               // ScaleD s78 by Stride
s_lshl_b64 s[76:77], s[76:77], 1                   // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s76        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s77       // add hi to SRD

s_and_b32 s38, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
/* PostLoopStoreInNll 4d-3a: beta0/NonEdge D store inside FUSED NLL */
.set vgprValuC, 132
.set sgprAddressScaleA, 40
.set sgprAddressScaleB, 42
.set sgprAddressScaleAlphaVec, 56
.set sgprAddressBias, 60
.set sgprBiasType, 62
.set sgprBiasStride, 63
.set sgpractivationAlpha, 64
.set sgpractivationBeta, 65
.set sgprActivationType, 66
/* Check if custom structure pointer is null */
s_and_b32 s38, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s38, 2                                // ArgType == 2 ?
s_cbranch_scc1 label_LoadExternalEpilogueStruct_1  // branch if ArgType == 2
s_load_dwordx4 s[40:43], s[sgprKernArgAddress:sgprKernArgAddress+1], 160 // 160
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 176 // 176
s_load_dwordx4 s[60:63], s[sgprKernArgAddress:sgprKernArgAddress+1], 184 // 184
s_load_dwordx2 s[64:65], s[sgprKernArgAddress:sgprKernArgAddress+1], 200 // 200
s_load_dword s66, s[sgprKernArgAddress:sgprKernArgAddress+1], 208 // 208
s_branch label_LoadExternalEpilogueStructEnd_1
label_LoadExternalEpilogueStruct_1:
s_load_dwordx4 s[40:43], s[sgprKernArgAddress:sgprKernArgAddress+1], 184 // 184
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 216 // 216
s_load_dwordx4 s[60:63], s[sgprKernArgAddress:sgprKernArgAddress+1], 224 // 224
s_load_dwordx2 s[64:65], s[sgprKernArgAddress:sgprKernArgAddress+1], 256 // 256
s_load_dword s66, s[sgprKernArgAddress:sgprKernArgAddress+1], 264 // 264
label_LoadExternalEpilogueStructEnd_1:
s_cmp_eq_u32 s38, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadDFused2
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_GeneralBatchedGemmLoadDFused2
label_StridedBatchedGemmLoadDFused2:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s77, s[sgprWorkGroup2], s[sgprStrideDK] // ScaleD s[sgprWorkGroup2] by Stride
s_mul_i32 s76, s[sgprWorkGroup2], s[sgprStrideDK]  // ScaleD s[sgprWorkGroup2] by Stride
s_lshl_b64 s[76:77], s[76:77], 1                   // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s76        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s77       // add hi to SRD
s_branch label_GeneralBatchedGemmLoadDFused2_End
label_GeneralBatchedGemmLoadDFused2:  /// Computing the Batch Matrix's base address for General Batched GEMM
s_mul_i32 s76, 8, s[sgprWorkGroup2]                // Compute stride in bytes into Pointer Array
s_add_u32 s76, s76, s[sgprAddressD+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s77, s[sgprAddressD+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[76:77], s[76:77], 0               // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for the Matrix Address Load from the Pointer Array
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s76        // Offsetting within the Batch Matrix [Lower half of address]
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s77       // Offsetting within the Batch Matrix [Higher half of address]
s_load_dwordx2 s[76:77], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xd4 // Load batchOffsetD from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s76        // Add matrix address to SRD (low)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s77       // Add matrix address to SRD (high)
label_GeneralBatchedGemmLoadDFused2_End:  /// End of label GeneralBatchedGemmLoadDFused2

.set sgprSrdBias, 76
s_waitcnt 0                                        // PostLoopStoreInNll: drain NLL DS/global traffic before fused store
/* PostLoopStoreInNll init-hoist: reuse coord0/1/coutRowPtrD from PostLoopInitInNGLL */

/* PLSIN numIter<PGR: refill hoisted store coords when NGLL was skipped */
s_lshr_b32 s38, s[sgprSizesSum+0], 0x8             // numIter = SizesSum / DepthU
s_cmp_ge_u32 s38, 2                                // numIter >= PGR? (NGLL ran -> hoisted coords valid)
s_cbranch_scc1 label_PLSIN_coordsValid_1           // coords already computed by NGLL init-hoist -> skip recompute
/* computeStoreVgprs */
v_lshrrev_b32 v133, 6, v[vgprSerial]               // 133 = Serial / 64
v_lshrrev_b32 v134, 1, v133                        // 134 = 133 / 2
v_lshlrev_b32 v129, 6, v134                        // wave coordination offset 1
v_and_b32 v134, 15, v[vgprSerial]                  // v134 = v[vgprSerial] % 16
v_add_lshl_u32 v129, v134, v129, 0                 // coordination 1 = vwB *(wave_id1 + tid1)
v_mul_lo_u32 v130, v129, s[sgprStrideC1J]          //  offset 1
v_mul_lo_u32 v131, v129, s[sgprStrideD1J]          //  offset 1
v_and_b32 v134, 1, v133                            // v134 = v133 % 2
v_lshlrev_b32 v134, 4, v134                        // wave coordination offset 0
v_and_b32 v128, 63, v[vgprSerial]                  // v128 = v[vgprSerial] % 64
v_lshrrev_b32 v128, 4, v128                        // 128 = 128 / 16
v_lshlrev_b32 v128, 2, v128                        // thread0 * continuous_output
v_add_lshl_u32 v128, v134, v128, 0                 // coordination 0 = vwA *(wave_id0 + tid0)
s_mul_i32 s38, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v128, s38, v128                          // coord 0 = (tid0/MI_m)*4 + waveG0*MIB_m + MT0*SG0
s_mul_i32 s38, 64, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v129, s38, v129                          // coord 1 = (tid0%MI_m) + waveG1*MIB_n + MT1*SG1
label_PLSIN_coordsValid_1:

/******************************************/
/* Global Write Elements                  */
/******************************************/
s_waitcnt lgkmcnt(0)                               // wait for 52 bytes of kern args.
s_add_u32 s38, s[sgprWorkGroup2], 0x1
s_mul_i32 s38, s[sgprBiasStride], s38              // stride * (wg+1)
s_cmp_eq_u32 s38, 0                                // bias stride = 0?
s_cselect_b32 s38, s[sgprSizeI], s38
s_mov_b64 s[sgprSrdBias+0:sgprSrdBias+0+1], s[sgprAddressBias+0:sgprAddressBias+0+1] // init SRD base address
s_mov_b32 s[sgprSrdBias+3], Srd127_96              // Set bits 127_96 in post-loop SRD
s_cmp_eq_u64 s[sgprAddressBias+0:sgprAddressBias+0+1], 0 // AddressBias == 0 (null) ?
s_cselect_b32 s[sgprSrdBias+2], 0, s38             // num_records = (Address == 0) ? 0 : len

label_Load_Biasf32_0_1:
s_cmpk_lg_u32 s[sgprBiasType], 0                   // BiasType != 0
s_cbranch_scc1 label_Load_Biasbf16_0_1             // Branch if true

/******************************************/
/* Read vector to LDS                     */
/******************************************/
s_mul_i32 s38, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v133, s38, v[vgprSerial]                 // coord 0 = wgp0 * MT0 + thread offset
s_mul_i32 s[sgprSrdBias+2], 0x4, s[sgprSrdBias+2]  // scaled by BPE
s_mul_i32 s38, s[sgprBiasStride], s[sgprWorkGroup2] // Stride * WG
v_add_u32 v135, s38, v133                          // coord 0 = wgp0 * MT0 + thread offset + Stride * WG
v_lshlrev_b32 v135, 0x2, v135                      // Global bias address scaled by BPE
s_mul_i32 s38, 64, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v133, s38, v[vgprSerial]                 // coord 1 = wgp1 * MT1 + thread offset
buffer_load_dword v134, v135, s[sgprSrdBias:sgprSrdBias+3], 0 offen offset:0 // Load Bias
v_lshlrev_b32 v133, 0x2, v[vgprSerial]             // Local address scaled by BPE
s_barrier                                          // wait for all global loads.
s_waitcnt vmcnt(0)                                 // wait for global load
ds_write_b32 v133, v134 offset:0                   // store bias
s_branch label_Load_Bias_End_1                     // Branch to load bias end
label_Load_Biasbf16_0_1:
s_cmpk_lg_u32 s[sgprBiasType], 7                   // BiasType != 7
s_cbranch_scc1 label_Load_Bias_End_1               // Branch if true

/******************************************/
/* Read vector to LDS                     */
/******************************************/
s_mul_i32 s38, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v133, s38, v[vgprSerial]                 // coord 0 = wgp0 * MT0 + thread offset
s_mul_i32 s[sgprSrdBias+2], 0x2, s[sgprSrdBias+2]  // scaled by BPE
s_mul_i32 s38, s[sgprBiasStride], s[sgprWorkGroup2] // Stride * WG
v_add_u32 v135, s38, v133                          // coord 0 = wgp0 * MT0 + thread offset + Stride * WG
v_lshlrev_b32 v135, 0x1, v135                      // Global bias address scaled by BPE
s_mul_i32 s38, 64, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v133, s38, v[vgprSerial]                 // coord 1 = wgp1 * MT1 + thread offset
buffer_load_short_d16 v134, v135, s[sgprSrdBias:sgprSrdBias+3], 0 offen offset:0 // Load Bias
v_lshlrev_b32 v133, 0x2, v[vgprSerial]             // Local address scaled by BPE
s_barrier                                          // wait for all global loads.
s_waitcnt vmcnt(0)                                 // wait for global load
v_cvt_f32_bf16 v134, v134 src0_sel:WORD_0          // cvt bf16 to fp32. 
ds_write_b32 v133, v134 offset:0                   // store bias
s_branch label_Load_Bias_End_1                     // Branch to load bias end
label_Load_Bias_End_1:

/* hoisted 16bit dwordx4 store lane math (wave-invariant, once per store) */
v_and_b32 v145, 63, v[vgprSerial]                  // lane_id = Serial & (WS-1)
v_lshrrev_b32 v145, 4, v145                        // lane_group = lane_id >> 4
v_lshlrev_b32 v145, 3, v145                        // vgprLaneGroupDelta = lane_group * 8
v_lshrrev_b32 v144, 3, v145                        // lane_group = vgprLaneGroupDelta >> 3
v_and_b32 v144, 1, v144                            // lane_group & 1
v_mul_lo_u32 v144, v144, 24                        // (lane_group&1)*12 rows = permlane16 row-byte delta
s_cmpk_eq_u32 s[sgprActivationType], 3             // activationType == 3
s_cbranch_scc1 label_To_Activation_Gelu_VW4_1      // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 5             // activationType == 5
s_cbranch_scc1 label_To_Activation_Relu_VW4_1      // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 6             // activationType == 6
s_cbranch_scc1 label_To_Activation_Sigmoid_VW4_1   // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 11            // activationType == 11
s_cbranch_scc1 label_To_Activation_Silu_VW4_1      // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 13            // activationType == 13
s_cbranch_scc1 label_To_Activation_Clamp_VW4_1     // Branch if true
label_To_Activation_None_VW4_1:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_None_VW4_1, 4      // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd_1
label_To_Activation_Gelu_VW4_1:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_Gelu_VW4_1, 4      // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd_1
label_To_Activation_Relu_VW4_1:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_Relu_VW4_1, 4      // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd_1
label_To_Activation_Sigmoid_VW4_1:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_Sigmoid_VW4_1, 4   // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd_1
label_To_Activation_Silu_VW4_1:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_Silu_VW4_1, 4      // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd_1
label_To_Activation_Clamp_VW4_1:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_Clamp_VW4_1, 4     // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd_1
label_ActivationSetPCAddrEnd_1:
label_GW_B0_GSU1_1:
label_GW_B0_FD0_GSU1_1:
label_GW_B0_FD0_VW4_GSU1_Then_1:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=4 */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4); (2,0,0,0:vw4); (3,0,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
s_mul_i32 s80, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v147, v128, s80
v_lshlrev_b32 v147, 0x2, v147                      // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b128 v[164:167], v147 offset:0             // load Bias
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_lshl_u32 v133, v131, v128, 1                 // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=128, coord0Vgpr=128 (multiple bpe)

/* apply mask, calc new C and issue writes */

/* permlane16 row-byte delta already hoisted out of the batch preamble */

/* 16bit dwordx4: lane_group*8 already hoisted out of the batch preamble */

s_waitcnt lgkmcnt(0)                               // dscnt(0) = 1 - 1 (bias) (interleaved)
v_mov_b32 v[vgprValuC+16], v28                     // copy MI out reg to vreg[0]
v_mov_b32 v[vgprValuC+17], v29                     // copy MI out reg to vreg[1]
v_mov_b32 v[vgprValuC+18], v30                     // copy MI out reg to vreg[2]
v_mov_b32 v[vgprValuC+19], v31                     // copy MI out reg to vreg[3]
v_pk_add_f32 v[134:135], v[164:165], v[vgprValuC+16:vgprValuC+16+1] // C += bias
v_pk_add_f32 v[136:137], v[166:167], v[vgprValuC+18:vgprValuC+18+1] // C += bias
s_swappc_b64 s[58:59], s[38:39]
v_mov_b64 v[148:149], v[134:135]
v_mov_b64 v[150:151], v[136:137]

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v142, 15, v[vgprSerial]                  // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v143, v142, s[sgprStrideD1J]          // col_in_wave * StrideD1J
v_lshlrev_b32 v142, 1, v143                        // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v142, v142, v145                         // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s80, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v142, v142, s80                          // vaddr += wg0_M_off
v_lshrrev_b32 v143, 6, v[vgprSerial]               // waveId = Serial >> 6
v_and_b32 v143, 1, v143                            // waveId0 = waveId & 1
s_mov_b32 s80, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v143, v143, s80                       // wave_M_off = waveId0 * 32
v_add_u32 v142, v142, v143                         // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v140, v[vgprValuC+16], v[vgprValuC+17] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v141, v[vgprValuC+18], v[vgprValuC+19] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[140:141], v142, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N0_end_1:  /// end of N group blockIdxN=0 (M cbranch target)
v_mov_b32 v[vgprValuC+20], v32                     // copy MI out reg to vreg[4]
v_mov_b32 v[vgprValuC+21], v33                     // copy MI out reg to vreg[5]
v_mov_b32 v[vgprValuC+22], v34                     // copy MI out reg to vreg[6]
v_mov_b32 v[vgprValuC+23], v35                     // copy MI out reg to vreg[7]
v_pk_add_f32 v[134:135], v[164:165], v[vgprValuC+20:vgprValuC+20+1] // C += bias
v_pk_add_f32 v[136:137], v[166:167], v[vgprValuC+22:vgprValuC+22+1] // C += bias
s_swappc_b64 s[58:59], s[38:39]
v_mov_b64 v[152:153], v[134:135]
v_mov_b64 v[154:155], v[136:137]
s_mul_i32 s80, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s80        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v142, 15, v[vgprSerial]                  // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v143, v142, s[sgprStrideD1J]          // col_in_wave * StrideD1J
v_lshlrev_b32 v142, 1, v143                        // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v142, v142, v145                         // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s80, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v142, v142, s80                          // vaddr += wg0_M_off
v_lshrrev_b32 v143, 6, v[vgprSerial]               // waveId = Serial >> 6
v_and_b32 v143, 1, v143                            // waveId0 = waveId & 1
s_mov_b32 s80, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v143, v143, s80                       // wave_M_off = waveId0 * 32
v_add_u32 v142, v142, v143                         // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v140, v[vgprValuC+20], v[vgprValuC+21] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v141, v[vgprValuC+22], v[vgprValuC+23] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[140:141], v142, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N1_end_1:  /// end of N group blockIdxN=1 (M cbranch target)
v_mov_b32 v[vgprValuC+24], v36                     // copy MI out reg to vreg[8]
v_mov_b32 v[vgprValuC+25], v37                     // copy MI out reg to vreg[9]
v_mov_b32 v[vgprValuC+26], v38                     // copy MI out reg to vreg[10]
v_mov_b32 v[vgprValuC+27], v39                     // copy MI out reg to vreg[11]
v_pk_add_f32 v[134:135], v[164:165], v[vgprValuC+24:vgprValuC+24+1] // C += bias
v_pk_add_f32 v[136:137], v[166:167], v[vgprValuC+26:vgprValuC+26+1] // C += bias
s_swappc_b64 s[58:59], s[38:39]
v_mov_b64 v[156:157], v[134:135]
v_mov_b64 v[158:159], v[136:137]
s_mul_i32 s80, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s80        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v142, 15, v[vgprSerial]                  // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v143, v142, s[sgprStrideD1J]          // col_in_wave * StrideD1J
v_lshlrev_b32 v142, 1, v143                        // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v142, v142, v145                         // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s80, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v142, v142, s80                          // vaddr += wg0_M_off
v_lshrrev_b32 v143, 6, v[vgprSerial]               // waveId = Serial >> 6
v_and_b32 v143, 1, v143                            // waveId0 = waveId & 1
s_mov_b32 s80, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v143, v143, s80                       // wave_M_off = waveId0 * 32
v_add_u32 v142, v142, v143                         // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v140, v[vgprValuC+24], v[vgprValuC+25] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v141, v[vgprValuC+26], v[vgprValuC+27] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[140:141], v142, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N2_end_1:  /// end of N group blockIdxN=2 (M cbranch target)
v_mov_b32 v[vgprValuC+28], v40                     // copy MI out reg to vreg[12]
v_mov_b32 v[vgprValuC+29], v41                     // copy MI out reg to vreg[13]
v_mov_b32 v[vgprValuC+30], v42                     // copy MI out reg to vreg[14]
v_mov_b32 v[vgprValuC+31], v43                     // copy MI out reg to vreg[15]
v_pk_add_f32 v[134:135], v[164:165], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[136:137], v[166:167], v[vgprValuC+30:vgprValuC+30+1] // C += bias
s_swappc_b64 s[58:59], s[38:39]
v_mov_b64 v[160:161], v[134:135]
v_mov_b64 v[162:163], v[136:137]
s_mul_i32 s80, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s80        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v142, 15, v[vgprSerial]                  // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v143, v142, s[sgprStrideD1J]          // col_in_wave * StrideD1J
v_lshlrev_b32 v142, 1, v143                        // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v142, v142, v145                         // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s80, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v142, v142, s80                          // vaddr += wg0_M_off
v_lshrrev_b32 v143, 6, v[vgprSerial]               // waveId = Serial >> 6
v_and_b32 v143, 1, v143                            // waveId0 = waveId & 1
s_mov_b32 s80, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v143, v143, s80                       // wave_M_off = waveId0 * 32
v_add_u32 v142, v142, v143                         // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v140, v[vgprValuC+28], v[vgprValuC+29] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v141, v[vgprValuC+30], v[vgprValuC+31] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[140:141], v142, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N3_end_1:  /// end of N group blockIdxN=3 (M cbranch target)
label_subtile_all_stores_end_1:  /// end of all subtile NonEdge D stores
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End_1                            // jump to end
label_GW_End_1:
.set sgprSrdD, UNDEF
.set sgprSrdBias, UNDEF
.set sgprActivationType, UNDEF
.set sgpractivationBeta, UNDEF
.set sgpractivationAlpha, UNDEF
.set sgprBiasStride, UNDEF
.set sgprBiasType, UNDEF
.set sgprAddressBias, UNDEF
.set sgprAddressScaleAlphaVec, UNDEF
.set sgprAddressScaleB, UNDEF
.set sgprAddressScaleA, UNDEF
// PostLoopStoreInNll: FUSED done, skip PLAIN NLL + exit paths -> label_SkipPostLoopStore (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_SkipPostLoopStore, 4          // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_SkipPostLoopStore
label_NLL_C0_PlainNLL:
s_trap 2 // PLSKEEP diagnostic: generic store reached for eligible benchmark
/* NLL_C0 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v26, v26, v26, v20                      // scaleMXSA[group0]: start-parity byte fix-up
s_nop 1 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[60:67], v[28:31], v26, v124 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[52:55], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[92:95], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[96:99], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v15 offset:10240          // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v17 offset:10240          // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[68:75], v[32:35], v26, v124 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
ds_read_b128 v[108:111], v15 offset:12288          // SubtileB[2, 1] subIterK=0 read=0
ds_read_b128 v[112:115], v17 offset:12288          // SubtileB[2, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[76:83], v[36:39], v26, v125 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
ds_read_b128 v[116:119], v15 offset:14336          // SubtileB[3, 1] subIterK=0 read=0
ds_read_b128 v[120:123], v17 offset:14336          // SubtileB[3, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[84:91], v[40:43], v26, v125 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[52:59], v[92:99], v[28:31], v26, v124 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v10, v10, v11
v_xor_b32 v12, v12, v13
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v15, v15, v16
v_xor_b32 v17, v17, v18
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[52:59], v[100:107], v[32:35], v26, v124 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v21, v21, v22
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[52:59], v[108:115], v[36:39], v26, v125 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v24, v24, v25
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[52:59], v[116:123], v[40:43], v26, v125 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
/* NLL_C0 end */
label_NLL_C0_PostFusedNLL:
label_SkipToEnd:

// numIterL = LOCAL_SPLITU * min(sizeL % LOCAL_DEPTHU, DEPTHU / LOCAL_SPLITU)
s_and_b32 s[sgprLoopCounterL], 255, s[sgprSizesSum+0] // s[sgprLoopCounterL] = s[sgprSizesSum+0] % 256
v_readfirstlane_b32 s38, v1
s_cmp_lt_u32 s[sgprStreamKLocalEnd], s38           // Check if WG processes final iteration of tile
s_cmov_b32 s[sgprLoopCounterL], 0                  // This WG not completing tile
s_cmp_eq_u32 s[sgprLoopCounterL], 0                // numIterL == 0
s_mov_b32 s[sgprOrigLoopCounter], 0                // repurpose to count each localRead increment
s_cbranch_scc1 label_SkipTailLoopL                 // skip to end of tail loop b/c numIter==0

/* Tighten Srd{A,B}+2 for tail loop: -= (DepthU - roundUp(K_rem,1)) * bpe (* K-row stride when TLU=1) */
s_sub_u32 s56, 256, s[sgprLoopCounterL]            // delta_K = DepthU - K_rem
s_lshl_b32 s57, s56, 0                             // delta_bytes (multiple bpe)
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], s57        // SrdA+2 -= delta_bytes (tail-loop tight)
s_lshl_b32 s57, s56, 0                             // delta_bytes (multiple bpe)
s_sub_u32 s[sgprSrdB+2], s[sgprSrdB+2], s57        // SrdB+2 -= delta_bytes (tail-loop tight)
/* TAILLOOP */
v_and_b32 v85, 63, v[vgprSerial]                   // tail_kReg = Serial & 63 (Serial % 64)
v_lshrrev_b32 v85, 4, v85                          // tail_kReg >>= 4 (tail_kReg / 16)
v_lshlrev_b32 v86, 5, v85                          // laneK_0 = tail_kReg << 5 (tail_kReg * 32)
v_sub_i32 v87, s[sgprLoopCounterL], v86            // diff = rem - laneK_0 (shared across all subIterK)
/* TAILLOOP start */
/* partition=0 subIterK=0 */
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v8, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 nt lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 1024
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v9, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 nt lds // grBaseId = 0, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 3968
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v8, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 nt lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4992
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v9, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 nt lds // grBaseId = 2, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8064
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], 0 offen offset:128 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s13 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 10112
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s13 offen offset:128 lds // grBaseId = 5, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s14 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12160
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s14 offen offset:128 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s15 offen offset:0 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 14208
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s15 offen offset:128 lds // grBaseId = 7, i= 0
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v19, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v23, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* partition=0 subIterK=1 */
ds_read_b128 v[44:47], v10 offset:0                // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[48:51], v12 offset:0                // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[52:55], v15 offset:0                // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v17 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v15 offset:2048             // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v17 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v15 offset:4096             // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v17 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v15 offset:6144             // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v17 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
ds_read_b32 v26, v21 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
ds_read_b32 v27, v24 offset:0                      // scaleMXSB[group0,K=0]: load 4B from LDS
ds_read_b32 v84, v24 offset:256                    // scaleMXSB[group1,K=0]: load 4B from LDS
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v26, v26, v26, v20                      // scaleMXSA[group0]: start-parity byte fix-up
v_cmp_lt_i32 s[38:39], v87, 1                      // mask: diff < 1 (laneK_0 >= rem)
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v85, -1, 0, s[38:39]                 // mask = (diff < 1) ? 0 : -1
v_and_b32 v26, v26, v85                            // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v27, v27, v85                            // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v84, v84, v85                            // mask scale vgpr (reuse A/B mask, subIterK=0)
s_nop 0 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[52:59], v[28:31], v26, v27 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[60:67], v[32:35], v26, v27 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[68:75], v[36:39], v26, v84 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[76:83], v[40:43], v26, v84 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
s_mov_b32 s38, 0x80                                // stage literal 128 (non-inline) for cmp src1
s_cmp_le_u32 s[sgprLoopCounterL], s38              // LoopCounter LE 128?
s_cbranch_scc0 label_NoBranch_22                   // Only branch on scc1
// early-exit tail after subIterK=0 (no valid K left) (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_SkipTailLoopL, 4              // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_SkipTailLoopL
label_NoBranch_22:
/* partition=0 subIterK=2 */
ds_read_b128 v[44:47], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[48:51], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[52:55], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[60:63], v15 offset:10240            // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[64:67], v17 offset:10240            // SubtileB[1, 1] subIterK=0 read=1
ds_read_b128 v[68:71], v15 offset:12288            // SubtileB[2, 1] subIterK=0 read=0
ds_read_b128 v[72:75], v17 offset:12288            // SubtileB[2, 1] subIterK=0 read=1
ds_read_b128 v[76:79], v15 offset:14336            // SubtileB[3, 1] subIterK=0 read=0
ds_read_b128 v[80:83], v17 offset:14336            // SubtileB[3, 1] subIterK=0 read=1
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
s_mov_b32 s56, 0x81                                // stage literal 129 (non-inline)
v_cmp_lt_i32 s[38:39], v87, s56                    // mask: diff < 129 (laneK_1 >= rem)
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v85, -1, 0, s[38:39]                 // mask = (diff < 129) ? 0 : -1
v_and_b32 v26, v26, v85                            // mask scale vgpr (reuse A/B mask, subIterK=1)
v_and_b32 v27, v27, v85                            // mask scale vgpr (reuse A/B mask, subIterK=1)
v_and_b32 v84, v84, v85                            // mask scale vgpr (reuse A/B mask, subIterK=1)
s_nop 0 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[52:59], v[28:31], v26, v27 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[60:67], v[32:35], v26, v27 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[68:75], v[36:39], v26, v84 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[76:83], v[40:43], v26, v84 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
/* TAILLOOP end */
label_SkipTailLoopL:
.set sgprLocalWriteBaseAddrA, UNDEF
.set sgprLocalWriteBaseAddrB, UNDEF
.set sgprLocalWriteBaseAddrMXSA, UNDEF
.set sgprLocalWriteBaseAddrMXSB, UNDEF
.set sgprSwapA, UNDEF
.set sgprSwapB, UNDEF
.set sgprSwapMXSA, UNDEF
.set sgprSwapMXSB, UNDEF
.set sgprSubtileMGuard, 13
.set sgprSubtileNGuard, 14
/*  ===============================================================  */
/*  =================== Start of post-loop code ===================  */
/*  ===============================================================  */
/* ValuC range: [28-44),  */
.set vgprValuC, 28
label_Summation_End_24:
.set sgprLoopCounterL, UNDEF
.set sgprOrigLoopCounter, UNDEF
.set sgprSrdA, UNDEF
.set sgprSrdB, UNDEF
.set sgprSrdMXSA, UNDEF
.set sgprSrdMXSB, UNDEF
/* load store sgprs */
.set sgprAddressScaleA, 72
.set sgprAddressScaleB, 74
.set sgprAddressScaleAlphaVec, 76
.set sgprAddressBias, 78
.set sgprBiasType, 80
.set sgprBiasStride, 81
.set sgpractivationAlpha, 82
.set sgpractivationBeta, 83
.set sgprActivationType, 84
s_cmp_eq_u32 s[sgprPostLoopFusedStore], 1          // PostLoopStoreInNll: fused owner already loaded store kernargs?
s_cbranch_scc1 label_SkipStoreSgprLoad             // PostLoopStoreInNll: skip redundant store-kernarg reload for fused owner
/* Check if custom structure pointer is null */
s_and_b32 s8, s[sgprArgType], 0xff                 // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s8, 2                                 // ArgType == 2 ?
s_cbranch_scc1 label_LoadExternalEpilogueStruct_2  // branch if ArgType == 2
s_load_dwordx8 s[72:79], s[sgprKernArgAddress:sgprKernArgAddress+1], 160 // 160
s_load_dwordx4 s[80:83], s[sgprKernArgAddress:sgprKernArgAddress+1], 192 // 192
s_load_dword s84, s[sgprKernArgAddress:sgprKernArgAddress+1], 208 // 208
s_branch label_LoadExternalEpilogueStructEnd_2
label_LoadExternalEpilogueStruct_2:
s_load_dwordx4 s[72:75], s[sgprKernArgAddress:sgprKernArgAddress+1], 184 // 184
s_load_dwordx4 s[76:79], s[sgprKernArgAddress:sgprKernArgAddress+1], 216 // 216
s_load_dwordx2 s[80:81], s[sgprKernArgAddress:sgprKernArgAddress+1], 232 // 232
s_load_dwordx2 s[82:83], s[sgprKernArgAddress:sgprKernArgAddress+1], 256 // 256
s_load_dword s84, s[sgprKernArgAddress:sgprKernArgAddress+1], 264 // 264
label_LoadExternalEpilogueStructEnd_2:
label_SkipStoreSgprLoad:
.set sgprSrdC, 60
.set sgprSrdD, 40
.set sgprSrdScaleAlphaVec, 64
.set sgprSrdBias, 88

/* Mapping of Acc register -> C Vgpr register */

/* Multiply MI out register with Alpha -> C Vgpr register */

/* Fused-store guard: FULL eligibility hoisted (no-tail && beta==0 && full-tile(M,N) && SK-owner && alpha==1 && SAV==null) -> PostLoopFusedStore, else -> label_DoPostLoopStore */
s_cmp_eq_u32 s[sgprPostLoopFusedStore], 1          // fused guard: hoisted full eligibility == 1?
s_cbranch_scc0 label_DoPostLoopStore               // not eligible -> not fused

/* FUSED NLL already stored D -> skip redundant post-loop store-init + store */
s_branch label_SkipPostLoopStore
label_DoPostLoopStore:
s_trap 2 // PLSKEEP diagnostic: generic store reached for eligible benchmark
s_nop 1                                            // alpha >= numSgprPreload, wait for kern args before
s_and_b32 s8, s[sgprArgType], 0xff                 // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s8, 3                                 // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_RegularSrdInitializationD
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_GeneralBatchedGemmSrdInitiationD // Parallel Reduction for General Batched GEMM, Srd initialized to workspace
label_RegularSrdInitializationD:  /// Regular SRD initialization for non-General Batched GEMM for D
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], s[sgprAddressD+0:sgprAddressD+0+1] // init SRD base address
s_branch label_GeneralBatchedGemmSrdInitiationD_End
label_GeneralBatchedGemmSrdInitiationD:  /// Handling General Batched GEMM SRD initialization
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], 0            // init SRD to 0
label_GeneralBatchedGemmSrdInitiationD_End:  /// End of handling General Batched GEMM SRD initialization
s_mov_b32 s[sgprSrdD+2], BufferOOB
s_mov_b32 s[sgprSrdD+3], Srd127_96                 // Set bits 127_96 in post-loop SRD

s_and_b32 s8, s[sgprArgType], 0xff                 // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s8, 3                                 // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_RegularSrdInitializationC
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_GeneralBatchedGemmSrdInitiationC // Parallel Reduction for General Batched GEMM, Srd initialized to workspace
label_RegularSrdInitializationC:  /// Regular SRD initialization for non-General Batched GEMM for C
s_mov_b64 s[sgprSrdC+0:sgprSrdC+0+1], s[sgprAddressC+0:sgprAddressC+0+1] // init SRD base address
s_branch label_GeneralBatchedGemmSrdInitiationC_End
label_GeneralBatchedGemmSrdInitiationC:  /// Handling General Batched GEMM SRD initialization
s_mov_b64 s[sgprSrdC+0:sgprSrdC+0+1], 0            // init SRD to 0
label_GeneralBatchedGemmSrdInitiationC_End:  /// End of handling General Batched GEMM SRD initialization
s_mov_b32 s[sgprSrdC+2], BufferOOB
s_mov_b32 s[sgprSrdC+3], Srd127_96                 // Set bits 127_96 in post-loop SRD

s_mov_b32 s8, 1
s_mov_b32 s9, 1
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_BPEDone                       // If synchronizer, use regular output BPE
v_readfirstlane_b32 s15, v6
s_cmp_eq_u32 s15, 1                                // split == 1 ?
s_cbranch_scc1 label_BPEDone                       // If split == 1, use reguler output BPE
s_mov_b32 s8, 1
s_mov_b32 s9, 2
label_BPEDone:

s_mul_i32 s58, MT1, s[sgprWorkGroup1]              // <- wg1*MT1
s_mul_hi_u32 s57, s58, s[sgprStrideC1J]            // ScaleC s58 by Stride
s_mul_i32 s56, s58, s[sgprStrideC1J]               // ScaleC s58 by Stride
s_lshl_b64 s[56:57], s[56:57], s8                  // scale by bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s56        // add lo to SRD
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], s57       // add hi to SRD
s_mul_hi_u32 s57, s58, s[sgprStrideD1J]            // ScaleD s58 by Stride
s_mul_i32 s56, s58, s[sgprStrideD1J]               // ScaleD s58 by Stride
s_lshl_b64 s[56:57], s[56:57], s9                  // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s56        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s57       // add hi to SRD

s_and_b32 s15, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s15, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadC
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_GeneralBatchedGemmLoadC
label_StridedBatchedGemmLoadC:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s57, s[sgprWorkGroup2], s[sgprStrideCK] // ScaleC s[sgprWorkGroup2] by Stride
s_mul_i32 s56, s[sgprWorkGroup2], s[sgprStrideCK]  // ScaleC s[sgprWorkGroup2] by Stride
s_lshl_b64 s[56:57], s[56:57], s8                  // scale by bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s56        // add lo to SRD
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], s57       // add hi to SRD
s_branch label_GeneralBatchedGemmLoadC_End
label_GeneralBatchedGemmLoadC:  /// Computing the Batch Matrix's base address for General Batched GEMM
s_mul_i32 s56, 8, s[sgprWorkGroup2]                // Compute stride in bytes into Pointer Array
s_add_u32 s56, s56, s[sgprAddressC+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s57, s[sgprAddressC+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[56:57], s[56:57], 0               // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for the Matrix Address Load from the Pointer Array
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s56        // Offsetting within the Batch Matrix [Lower half of address]
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], s57       // Offsetting within the Batch Matrix [Higher half of address]
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xdc // Load batchOffsetC from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s56        // Add matrix address to SRD (low)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], s57       // Add matrix address to SRD (high)
label_GeneralBatchedGemmLoadC_End:  /// End of label GeneralBatchedGemmLoadC
s_and_b32 s15, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s15, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadD
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_GeneralBatchedGemmLoadD
label_StridedBatchedGemmLoadD:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s57, s[sgprWorkGroup2], s[sgprStrideDK] // ScaleD s[sgprWorkGroup2] by Stride
s_mul_i32 s56, s[sgprWorkGroup2], s[sgprStrideDK]  // ScaleD s[sgprWorkGroup2] by Stride
s_lshl_b64 s[56:57], s[56:57], s9                  // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s56        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s57       // add hi to SRD
s_branch label_GeneralBatchedGemmLoadD_End
label_GeneralBatchedGemmLoadD:  /// Computing the Batch Matrix's base address for General Batched GEMM
s_mul_i32 s56, 8, s[sgprWorkGroup2]                // Compute stride in bytes into Pointer Array
s_add_u32 s56, s56, s[sgprAddressD+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s57, s[sgprAddressD+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[56:57], s[56:57], 0               // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for the Matrix Address Load from the Pointer Array
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s56        // Offsetting within the Batch Matrix [Lower half of address]
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s57       // Offsetting within the Batch Matrix [Higher half of address]
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xd4 // Load batchOffsetD from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s56        // Add matrix address to SRD (low)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s57       // Add matrix address to SRD (high)
label_GeneralBatchedGemmLoadD_End:  /// End of label GeneralBatchedGemmLoadD

s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_SK_SplitSrd                   // Skip this block if using single-kernel stream-k fixup
v_readfirstlane_b32 s15, v6
s_cmp_eq_u32 s15, 1                                // split == 1 ?
s_cbranch_scc1 label_SK_SplitSrd                   // branch if split == 1
// Split Output Buffer offset: Free0 + (Free1-1)*StrideC1J + (Free2-1)*StrideCK * SplitIdx * bpe%s
s_mul_hi_u32 s57, s[sgprSizesFree+0], s[sgprSkPartialIdx] // Free0
s_mul_i32 s56, s[sgprSizesFree+0], s[sgprSkPartialIdx] // Free0
s_sub_u32 s58, s[sgprSizesFree+1], 1               // Free1
s_mul_i32 s58, s58, s[sgprSkPartialIdx]            // Free1
s_mul_hi_u32 s59, s58, s[sgprStrideC1J]            // Free1
s_mul_i32 s58, s58, s[sgprStrideC1J]               // Free1
s_add_u32 s56, s56, s58                            // Free1
s_addc_u32 s57, s57, s59                           // Free1
s_sub_u32 s58, s[sgprSizesFree+2], 1               // Free2
s_mul_i32 s58, s58, s[sgprSkPartialIdx]            // Free2
s_mul_hi_u32 s59, s58, s[sgprStrideCK]             // Free2
s_mul_i32 s58, s58, s[sgprStrideCK]                // Free2
s_add_u32 s56, s56, s58                            // Free2
s_addc_u32 s57, s57, s59                           // Free2
s_lshl_b64 s[56:57], s[56:57], 2                   // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s56        // add lo GSU offset to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s57       // add hi GSU offset to SRD
label_SK_SplitSrd:

/* not-LocalSplitU: global write indices */
/* computeStoreVgprs */
v_lshrrev_b32 v12, 6, v[vgprSerial]                // 12 = Serial / 64
v_lshrrev_b32 v13, 1, v12                          // 13 = 12 / 2
v_lshlrev_b32 v9, 6, v13                           // wave coordination offset 1
v_and_b32 v13, 15, v[vgprSerial]                   // v13 = v[vgprSerial] % 16
v_add_lshl_u32 v9, v13, v9, 0                      // coordination 1 = vwB *(wave_id1 + tid1)
v_mul_lo_u32 v10, v9, s[sgprStrideC1J]             //  offset 1
v_mul_lo_u32 v11, v9, s[sgprStrideD1J]             //  offset 1
v_and_b32 v13, 1, v12                              // v13 = v12 % 2
v_lshlrev_b32 v13, 4, v13                          // wave coordination offset 0
v_and_b32 v8, 63, v[vgprSerial]                    // v8 = v[vgprSerial] % 64
v_lshrrev_b32 v8, 4, v8                            // 8 = 8 / 16
v_lshlrev_b32 v8, 2, v8                            // thread0 * continuous_output
v_add_lshl_u32 v8, v13, v8, 0                      // coordination 0 = vwA *(wave_id0 + tid0)
s_mul_i32 s8, 32, s[sgprWorkGroup0]                // wgp0 * MT0
v_add_u32 v8, s8, v8                               // coord 0 = (tid0/MI_m)*4 + waveG0*MIB_m + MT0*SG0
s_mul_i32 s8, 64, s[sgprWorkGroup1]                // wgp1 * MT1
v_add_u32 v9, s8, v9                               // coord 1 = (tid0%MI_m) + waveG1*MIB_n + MT1*SG1

/******************************************/
/* Global Write Elements                  */
/******************************************/
s_waitcnt lgkmcnt(0)                               // wait for 52 bytes of kern args.
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_GSU                           // Branch to stream-k store code
v_readfirstlane_b32 s8, v6
s_cmp_eq_u32 s8, 1                                 // split == 1 ?
s_cbranch_scc1 label_GSU                           // branch if split == 1
label_GW_B0_2:
// GSU0 reduction (deferred)
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s15, label_GW_B0_Deferred, 4             // target branch offset
s_add_u32 s8, s8, s15                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_B0_Deferred
/* ============================================================ */
/*  GSU0 reduction block deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_Deferred_Return:
// GSU0 done, skip to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_KernelEnd, 4                  // target branch offset
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_KernelEnd
label_GSU:
.set sgprAddressScaleA, 72
.set sgprAddressScaleB, 74
.set sgprAddressScaleAlphaVec, 76
.set sgprSrdScaleAlphaVec, 64
s_mov_b32 s8, 1.0                                  // init as 1
s_cmp_eq_u64 s[sgprAddressScaleA:sgprAddressScaleA+1], 0 // s[AddressScaleA] == 0 ?
s_cbranch_scc1 label_ScaleAValid                   // branch if s[AddressScaleA] == 0
s_load_dword s8, s[sgprAddressScaleA:sgprAddressScaleA+1], 0 // load scaleA
label_ScaleAValid:
s_mov_b32 s9, 1.0                                  // init as 1
s_cmp_eq_u64 s[sgprAddressScaleB:sgprAddressScaleB+1], 0 // s[AddressScaleB] == 0 ?
s_cbranch_scc1 label_ScaleBValid                   // branch if s[AddressScaleB] == 0
s_load_dword s9, s[sgprAddressScaleB:sgprAddressScaleB+1], 0 // load scaleB
label_ScaleBValid:
s_mov_b64 s[sgprSrdScaleAlphaVec+0:sgprSrdScaleAlphaVec+0+1], s[sgprAddressScaleAlphaVec+0:sgprAddressScaleAlphaVec+0+1] // init SRD base address
s_mov_b32 s[sgprSrdScaleAlphaVec+3], Srd127_96     // Set bits 127_96 in post-loop SRD
s_cmp_eq_u64 s[sgprAddressScaleAlphaVec+0:sgprAddressScaleAlphaVec+0+1], 0 // AddressScaleAlphaVec == 0 (null) ?
s_cselect_b32 s[sgprSrdScaleAlphaVec+2], 0, s[sgprSizeI] // num_records = (Address == 0) ? 0 : len

s_mul_i32 s[sgprSrdScaleAlphaVec+2], 0x4, s[sgprSrdScaleAlphaVec+2] // ScaleAlphaVec scaled by BPE
s_add_u32 s15, s[sgprWorkGroup2], 0x1
s_mul_i32 s15, s[sgprBiasStride], s15              // stride * (wg+1)
s_cmp_eq_u32 s15, 0                                // bias stride = 0?
s_cselect_b32 s15, s[sgprSizeI], s15
s_mov_b64 s[sgprSrdBias+0:sgprSrdBias+0+1], s[sgprAddressBias+0:sgprAddressBias+0+1] // init SRD base address
s_mov_b32 s[sgprSrdBias+3], Srd127_96              // Set bits 127_96 in post-loop SRD
s_cmp_eq_u64 s[sgprAddressBias+0:sgprAddressBias+0+1], 0 // AddressBias == 0 (null) ?
s_cselect_b32 s[sgprSrdBias+2], 0, s15             // num_records = (Address == 0) ? 0 : len

label_Load_Biasf32_0_2:
s_cmpk_lg_u32 s[sgprBiasType], 0                   // BiasType != 0
s_cbranch_scc1 label_Load_Biasbf16_0_2             // Branch if true

/******************************************/
/* Read vector to LDS                     */
/******************************************/
s_mul_i32 s15, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v16, s15, v[vgprSerial]                  // coord 0 = wgp0 * MT0 + thread offset
s_mul_i32 s[sgprSrdBias+2], 0x4, s[sgprSrdBias+2]  // scaled by BPE
s_mul_i32 s15, s[sgprBiasStride], s[sgprWorkGroup2] // Stride * WG
v_add_u32 v14, s15, v16                            // coord 0 = wgp0 * MT0 + thread offset + Stride * WG
v_lshlrev_b32 v14, 0x2, v14                        // Global bias address scaled by BPE
v_lshlrev_b32 v15, 0x2, v16                        // Global scaleAlpha address scaled by BPE
s_mul_i32 s15, 64, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v16, s15, v[vgprSerial]                  // coord 1 = wgp1 * MT1 + thread offset
buffer_load_dword v12, v14, s[sgprSrdBias:sgprSrdBias+3], 0 offen offset:0 // Load Bias
buffer_load_dword v13, v15, s[sgprSrdScaleAlphaVec:sgprSrdScaleAlphaVec+3], 0 offen offset:0 // Load ScaleAlphaVec
v_lshlrev_b32 v16, 0x2, v[vgprSerial]              // Local address scaled by BPE
s_barrier                                          // wait for all global loads.
s_waitcnt vmcnt(1)                                 // wait for global load
ds_write_b32 v16, v12 offset:0                     // store bias
v_cmp_gt_u32 s[sgprAddressScaleAlphaVec:sgprAddressScaleAlphaVec+1], s[sgprSrdScaleAlphaVec+2], 0 //  == 0 ?
s_waitcnt vmcnt(0)                                 // wait for global load
s_nop 0 // hazscan: valu-sgpr-valu
v_cndmask_b32 v13, 1.0, v13, s[sgprAddressScaleAlphaVec:sgprAddressScaleAlphaVec+1] // 1. mul 1 if 0
ds_write_b32 v16, v13 offset:512                   // store scaleAlpha
s_branch label_Load_Bias_End_2                     // Branch to load bias end
label_Load_Biasbf16_0_2:
s_cmpk_lg_u32 s[sgprBiasType], 7                   // BiasType != 7
s_cbranch_scc1 label_Load_Bias_End_2               // Branch if true

/******************************************/
/* Read vector to LDS                     */
/******************************************/
s_mul_i32 s15, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v16, s15, v[vgprSerial]                  // coord 0 = wgp0 * MT0 + thread offset
s_mul_i32 s[sgprSrdBias+2], 0x2, s[sgprSrdBias+2]  // scaled by BPE
s_mul_i32 s15, s[sgprBiasStride], s[sgprWorkGroup2] // Stride * WG
v_add_u32 v14, s15, v16                            // coord 0 = wgp0 * MT0 + thread offset + Stride * WG
v_lshlrev_b32 v14, 0x1, v14                        // Global bias address scaled by BPE
v_lshlrev_b32 v15, 0x2, v16                        // Global scaleAlpha address scaled by BPE
s_mul_i32 s15, 64, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v16, s15, v[vgprSerial]                  // coord 1 = wgp1 * MT1 + thread offset
buffer_load_short_d16 v12, v14, s[sgprSrdBias:sgprSrdBias+3], 0 offen offset:0 // Load Bias
buffer_load_dword v13, v15, s[sgprSrdScaleAlphaVec:sgprSrdScaleAlphaVec+3], 0 offen offset:0 // Load ScaleAlphaVec
v_lshlrev_b32 v16, 0x2, v[vgprSerial]              // Local address scaled by BPE
s_barrier                                          // wait for all global loads.
s_waitcnt vmcnt(1)                                 // wait for global load
v_cvt_f32_bf16 v12, v12 src0_sel:WORD_0            // cvt bf16 to fp32. 
ds_write_b32 v16, v12 offset:0                     // store bias
v_cmp_gt_u32 s[sgprAddressScaleAlphaVec:sgprAddressScaleAlphaVec+1], s[sgprSrdScaleAlphaVec+2], 0 //  == 0 ?
s_waitcnt vmcnt(0)                                 // wait for global load
s_nop 0 // hazscan: valu-sgpr-valu
v_cndmask_b32 v13, 1.0, v13, s[sgprAddressScaleAlphaVec:sgprAddressScaleAlphaVec+1] // 1. mul 1 if 0
ds_write_b32 v16, v13 offset:512                   // store scaleAlpha
s_branch label_Load_Bias_End_2                     // Branch to load bias end
label_Load_Bias_End_2:
.set sgprAddressScaleA, UNDEF
.set sgprAddressScaleB, UNDEF
.set sgprAddressScaleAlphaVec, UNDEF
.set sgprSrdScaleAlphaVec, UNDEF
v_mov_b32 v12, s[sgprAlpha]
s_waitcnt lgkmcnt(0)                               // wait for scaleAB load
v_mul_f32 v12, v12, s8
v_mul_f32 v12, v12, s9
s_nop 0                                            // 1 wait states
s_mov_b32 s15, s[sgprAlpha]                        // Save alpha value
v_readfirstlane_b32 s[sgprAlpha], v12              // Update Alpha

/* hoisted 16bit dwordx4 store lane math (wave-invariant, once per store) */
v_and_b32 v23, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v23, 4, v23                          // lane_group = lane_id >> 4
v_lshlrev_b32 v23, 3, v23                          // vgprLaneGroupDelta = lane_group * 8
v_lshrrev_b32 v22, 3, v23                          // lane_group = vgprLaneGroupDelta >> 3
v_and_b32 v22, 1, v22                              // lane_group & 1
v_mul_lo_u32 v22, v22, 24                          // (lane_group&1)*12 rows = permlane16 row-byte delta
s_cmp_eq_u32 s[sgprStreamKLocalStart], 0           // does wg start tile?
s_cbranch_scc1 label_NoBranch_25                   // Only branch on scc0
s_getpc_b64 s[72:73]                               // addr of next instr
s_add_i32 s74, label_SK_Partials_3, 4              // target branch offset
s_add_u32 s72, s72, s74                            // add target branch offset
s_addc_u32 s73, s73, 0                             // add high and carry
s_setpc_b64 s[72:73]                               // branch to label_SK_Partials_3
label_NoBranch_25:
v_readfirstlane_b32 s72, v1
s_cmp_eq_u32 s[sgprStreamKLocalEnd], s72           // does wg finish tile?
s_cbranch_scc1 label_SK_Store                      // Branch if started and finished tile, go to regular store code
v_readfirstlane_b32 s74, v7
s_add_u32 s73, s74, 1                              // input partial tile index
v_readfirstlane_b32 s75, v2
v_readfirstlane_b32 s76, v3
s_mul_hi_u32 s65, s[sgprPersistentIterationEnd], s75 // s_magic mul, div alg 2
s_lshr_b32 s66, s76, 31                            // tmpS = extract abit
s_mul_i32 s64, s[sgprPersistentIterationEnd], s66  // s_magic mul, div alg 2
s_add_u32 s64, s64, s65
s_and_b32 s66, s76, 2147483647                     // tmpS = remove abit to final shift
s_lshr_b32 s64, s64, s66                           // sMagicDiv Alg 2
s_mul_i32 s64, s64, s72                            // start iteration of partial tile
s_sub_u32 s74, s[sgprPersistentIterationEnd], s64  // calc iterations completed by this WG
label_SK_Fixup:
s_lshl_b32 s64, s73, 2                             // flag offset based on physical partial slot
s_waitcnt vmcnt(0)                                 // acquire: drain before reading partials
v_mov_b32 v25, 0                                   // zero vaddr offset
s_mov_b64 s[92:93], s[sgprAddressFlags:sgprAddressFlags+1]
s_mov_b32 s94, BufferOOB
s_mov_b32 s95, Srd127_96
buffer_load_dword v17, v25, s[92:95], s64 offen offset:0 sc0 sc1 // acquire: get flag (VMEM)
s_waitcnt vmcnt(0)                                 // acquire: wait VMEM flag load
v_readfirstlane_b32 s66, v17                       // move VMEM flag to SGPR for compare
s_cmp_eq_u32 s66, 1                                // check if ready
s_cbranch_scc0 label_SK_Fixup                      // if flag not set, wait and check again
s_waitcnt vmcnt(0)                                 // acquire: drain before reading partials
s_barrier                                          // wait for all workgroups before resetting flag
v_readfirstlane_b32 s66, v[vgprSerial]             // Wave 0 updates flags
s_cmp_eq_u32 s66, 0                                // Check for wave 0
s_cbranch_scc0 label_SK_SkipFlagReset              // Skip flag reset
v_mov_b32 v17, s66                                 // move flag value to vgpr
v_mov_b32 v25, 0                                   // zero vaddr offset
s_mov_b64 s[92:93], s[sgprAddressFlags:sgprAddressFlags+1]
s_mov_b32 s94, BufferOOB
s_mov_b32 s95, Srd127_96
s_sub_u32 s76, 0, exec_lo
s_subb_u32 s77, 0, exec_hi
s_and_saveexec_b64 s[76:77], s[76:77]
buffer_store_dword v17, v25, s[92:95], s64 offen offset:0 sc0 sc1 // reset flag
s_waitcnt vmcnt(0)                                 // release: wait for partials stores before flag
s_mov_b64 exec, s[76:77]
label_SK_SkipFlagReset:
label_Fixup_E0:
// jump to deferred fixup block
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_Fixup_E0_Deferred, 4          // target branch offset
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_Fixup_E0_Deferred
/* ============================================================ */
/*  Fixup block deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_Fixup_E0_Deferred_Return:
v_readfirstlane_b32 s64, v6
v_readfirstlane_b32 s66, v1
s_mul_i32 s64, s64, s66
v_readfirstlane_b32 s65, v4
v_readfirstlane_b32 s66, v5
s_mul_i32 s65, s65, s66
s_sub_u32 s64, s64, s65                            // skTiles * ItersPerTile - SKItersPerWG * skGrid
v_readfirstlane_b32 s66, v3                        // USO: read MagicShiftItersPerTile from VGPR cache
s_bitcmp1_b32 s66, 29                              // USO on? (bit 29 of MagicShiftItersPerTile); off -> historical global peer size
s_cbranch_scc0 label_SK_PeerGlobal                 // USO off -> historical global mapping
v_readfirstlane_b32 s66, v6
v_readfirstlane_b32 s67, v5
s_cmp_eq_u32 s66, 0                                // skTiles == 0?
s_cbranch_scc1 label_SK_PeerNoTiles                // global peer size
v_cvt_f32_u32 v25, s66                             // skGrid % skTiles
v_rcp_iflag_f32 v25, v25                           // skGrid % skTiles
v_mov_b32 v26, 0x4f7ffffe                          // 2^32 - 512
v_mul_f32 v25, v26, v25                            // 2^32 / divisor
v_cvt_u32_f32 v25, v25                             // skGrid % skTiles
v_mul_lo_u32 v26, v25, s66                         // refine 2^32 / divisor
v_sub_u32 v26, 0, v26                              // refine 2^32 / divisor
v_mul_hi_u32 v26, v25, v26                         // refine 2^32 / divisor
v_add_u32 v25, v25, v26                            // refine 2^32 / divisor
v_mul_hi_u32 v25, s67, v25                         // skGrid % skTiles
v_mul_lo_u32 v26, v25, s66                         // skGrid % skTiles
v_sub_u32 v26, s67, v26                            // skGrid % skTiles
v_cmpx_ge_u32 exec, v26, s66                       // remainder >= divisor?
v_add_u32 v25, 1, v25                              // quotient + 1
v_sub_u32 v26, v26, s66                            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v26, s66                       // remainder >= divisor?
v_add_u32 v25, 1, v25                              // quotient + 1
v_sub_u32 v26, v26, s66                            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s65, v25                       // quotient
v_readfirstlane_b32 s65, v26                       // remainder
s_cmp_eq_u32 s65, 0                                // skGrid % skTiles == 0?
s_cbranch_scc0 label_SK_PeerGlobal                 // ragged -> global peer
label_SK_PeerPerTile:
v_readfirstlane_b32 s66, v6
v_readfirstlane_b32 s67, v5
s_nop 0 // hazscan: valu-sgpr-valu
v_cvt_f32_u32 v25, s66                             // F = skGrid / skTiles
v_rcp_iflag_f32 v25, v25                           // F = skGrid / skTiles
v_mov_b32 v26, 0x4f7ffffe                          // 2^32 - 512
v_mul_f32 v25, v26, v25                            // 2^32 / divisor
v_cvt_u32_f32 v25, v25                             // F = skGrid / skTiles
v_mul_lo_u32 v26, v25, s66                         // refine 2^32 / divisor
v_sub_u32 v26, 0, v26                              // refine 2^32 / divisor
v_mul_hi_u32 v26, v25, v26                         // refine 2^32 / divisor
v_add_u32 v25, v25, v26                            // refine 2^32 / divisor
v_mul_hi_u32 v25, s67, v25                         // F = skGrid / skTiles
v_mul_lo_u32 v26, v25, s66                         // F = skGrid / skTiles
v_sub_u32 v26, s67, v26                            // F = skGrid / skTiles
v_cmpx_ge_u32 exec, v26, s66                       // remainder >= divisor?
v_add_u32 v25, 1, v25                              // quotient + 1
v_sub_u32 v26, v26, s66                            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v26, s66                       // remainder >= divisor?
v_add_u32 v25, 1, v25                              // quotient + 1
v_sub_u32 v26, v26, s66                            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s65, v25                       // quotient
s_mov_b32 s64, s65                                 // F = skGrid / skTiles
v_readfirstlane_b32 s66, v4
v_cvt_f32_u32 v25, s64                             // s = cta % F
v_rcp_iflag_f32 v25, v25                           // s = cta % F
v_mov_b32 v26, 0x4f7ffffe                          // 2^32 - 512
v_mul_f32 v25, v26, v25                            // 2^32 / divisor
v_cvt_u32_f32 v25, v25                             // s = cta % F
v_mul_lo_u32 v26, v25, s64                         // refine 2^32 / divisor
v_sub_u32 v26, 0, v26                              // refine 2^32 / divisor
v_mul_hi_u32 v26, v25, v26                         // refine 2^32 / divisor
v_add_u32 v25, v25, v26                            // refine 2^32 / divisor
v_mul_hi_u32 v25, s73, v25                         // s = cta % F
v_mul_lo_u32 v26, v25, s64                         // s = cta % F
v_sub_u32 v26, s73, v26                            // s = cta % F
v_cmpx_ge_u32 exec, v26, s64                       // remainder >= divisor?
v_add_u32 v25, 1, v25                              // quotient + 1
v_sub_u32 v26, v26, s64                            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v26, s64                       // remainder >= divisor?
v_add_u32 v25, 1, v25                              // quotient + 1
v_sub_u32 v26, v26, s64                            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s65, v25                       // quotient
v_readfirstlane_b32 s65, v26                       // remainder
v_readfirstlane_b32 s67, v1
s_mul_i32 s64, s64, s66                            // F * SKItersPerWG
s_sub_u32 s64, s67, s64                            // remI = ItersPerTile - F*W
s_cmp_lt_u32 s65, s64                              // s < remI?
s_cselect_b32 s65, 1, 0                            // extra iter within tile
s_add_u32 s65, s66, s65                            // chunk = W + (s < remI)
s_branch label_SK_PeerDone                         // skip global peer
label_SK_PeerNoTiles:
label_SK_PeerGlobal:
v_readfirstlane_b32 s66, v4
s_add_u32 s65, s66, 1                              // Add extra iter
s_cmp_lt_u32 s73, s64                              // Check if next WG had an extra iteration
s_cselect_b32 s65, s65, s66                        // Select correct number of iterations for next WG
label_SK_PeerDone:
s_add_u32 s74, s74, s65                            // next partial tile iteration
s_add_u32 s73, s73, 1                              // next partial tile index
v_readfirstlane_b32 s64, v1
s_cmp_lt_u32 s74, s64                              // done loading partial tiles?
s_cbranch_scc1 label_SK_Fixup                      // Branch to continue fixup loop
label_SK_Store:
s_cmpk_eq_u32 s[sgprBeta], 0                       // Beta == 0
s_cbranch_scc0 label_GW_B1_GSU1                    // Branch if Beta is not zero

label_GW_B0_GSU1_2:
label_GW_B0_FD0_GSU1_2:

/* Edge/NonEdge store path check (M): subtile-aligned remainder -> NonEdge paired store; unaligned -> Edge scalar store */
s_and_b32 s64, 31, s[sgprSizeI]                    // s64 = s[sgprSizeI] % 32
s_add_u32 s65, -0x1, s[sgprNumWorkGroups0]
s_cmp_ge_u32 s[sgprWorkGroup0], s65                // wg0 >= nwg0-1 ?
s_cselect_b32 s64, s64, 0                          // myRem = last WG ? rem : 0
s_and_b32 s64, s64, 7                              // myRem % 8 (subtile alignment check)
s_cmpk_gt_u32 s64, 0                               // not subtile-aligned → edge
s_cbranch_scc1 label_GW_B0_FD0_VW4_GSU1_Else_2     // jump to edge if not subtile-aligned

/* Edge/NonEdge store path check (N (isSize1)): subtile-aligned remainder -> NonEdge paired store; unaligned -> Edge scalar store */
s_and_b32 s64, 63, s[sgprSizeJ]                    // s64 = s[sgprSizeJ] % 64
s_add_u32 s65, -0x1, s[sgprNumWorkGroups1]
s_cmp_ge_u32 s[sgprWorkGroup1], s65                // wg1 >= nwg1-1 ?
s_cselect_b32 s64, s64, 0                          // myRem = last WG ? rem : 0
s_and_b32 s64, s64, 0                              // myRem % 1 (subtile alignment check)
s_cmpk_gt_u32 s64, 0                               // not subtile-aligned → edge
s_cbranch_scc1 label_GW_B0_FD0_VW4_GSU1_Then_2     // jump to edge if not subtile-aligned
label_GW_B0_FD0_VW4_GSU1_NonEdge_2:
s_cmpk_eq_u32 s[sgprActivationType], 3             // activationType == 3
s_cbranch_scc1 label_To_Activation_Gelu_VW4_2_beta_0_1 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 5             // activationType == 5
s_cbranch_scc1 label_To_Activation_Relu_VW4_2_beta_0_1 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 6             // activationType == 6
s_cbranch_scc1 label_To_Activation_Sigmoid_VW4_2_beta_0_1 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 11            // activationType == 11
s_cbranch_scc1 label_To_Activation_Silu_VW4_2_beta_0_1 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 13            // activationType == 13
s_cbranch_scc1 label_To_Activation_Clamp_VW4_2_beta_0_1 // Branch if true
label_To_Activation_None_VW4_2_beta_0_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_None_VW4_2, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_7
label_To_Activation_Gelu_VW4_2_beta_0_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Gelu_VW4_2, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_7
label_To_Activation_Relu_VW4_2_beta_0_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Relu_VW4_2, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_7
label_To_Activation_Sigmoid_VW4_2_beta_0_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Sigmoid_VW4_2, 4   // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_7
label_To_Activation_Silu_VW4_2_beta_0_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Silu_VW4_2, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_7
label_To_Activation_Clamp_VW4_2_beta_0_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Clamp_VW4_2, 4     // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_7
label_ActivationSetPCAddrEnd_7:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=4 */

/* UseSubtileImpl NonEdge guards: numValidD1Steps (MatrixInstM=16) and numValid16NBlocks */
v_readfirstlane_b32 s64, v[vgprSerial]             // lane 0 serial of this wave
s_lshr_b32 s64, s64, 6                             // waveId = serial >> 6
s_and_b32 s64, s64, 1                              // waveIdM = waveId & (numWavesM-1=1)
/* M-guard: numValidD1Steps = min(ceil(max(validM-waveBase,0)/16), MIWaveTile[0]=1) */
s_mul_i32 s[sgprSubtileMGuard], s[sgprWorkGroup0], 32 // WG0 * MT0
s_mul_i32 s64, s64, 16                             // waveBase = waveIdM * waveGroupM(16)
s_add_u32 s64, s64, s[sgprSubtileMGuard]           // totalMOffset = waveBase + WG0*MT0
s_sub_u32 s[sgprSubtileMGuard], s[sgprSizeI], s64  // validM_wave = SizeI - totalMOffset; SCC=1 if OOB
s_cselect_b32 s[sgprSubtileMGuard], 0, s[sgprSubtileMGuard] // remainder = 0 if OOB
s_min_u32 s64, s[sgprSubtileMGuard], 16            // validM_wave = min(remainder, waveGroupM=16) (precomputed for exec mask)
s_add_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 15 // ceil: remainder + (16-1)
s_lshr_b32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 4 // numValidD1Steps = ceil(remainder / 16)
s_min_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 1 // clamp to MIWaveTile[0]=1
/* N-guard: numValid16NBlocks = min(max(validN-waveBaseN,0), waveSpanN=64) >> 4 */
s_mul_i32 s[sgprSubtileNGuard], s[sgprWorkGroup1], 64 // WG1 * MT1
s_sub_u32 s[sgprSubtileNGuard], s[sgprSizeJ], s[sgprSubtileNGuard] // validN = SizeJ - WG1*MT1
s_sub_u32 s65, s[sgprSubtileNGuard], 64            // validN_wave - waveSpanN; SCC=1 if validN_wave < waveSpanN
s_cselect_b32 s[sgprSubtileNGuard], s[sgprSubtileNGuard], 64 // min(validN_wave, waveSpanN)
/* SubtileStoreAlign8: SubtileNGuard stores clamped (not >>4) for arbitrary N mask */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4); (2,0,0,0:vw4); (3,0,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v26, v8, s72
v_lshlrev_b32 v26, 0x2, v26                        // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b128 v[60:63], v26 offset:0                // load Bias
ds_read_b128 v[64:67], v26 offset:512              // load scaleAlpha
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_lshl_u32 v17, v11, v8, 1                     // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=8, coord0Vgpr=8 (multiple bpe)

/* rC *= alpha batchElements=[(0, 0, 0, 0), (1, 0, 0, 0), (2, 0, 0, 0), (3, 0, 0, 0)] */
v_mul_f32 v[vgprValuC+16], s[sgprAlpha], v[vgprValuC+0] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+17], s[sgprAlpha], v[vgprValuC+1] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+18], s[sgprAlpha], v[vgprValuC+2] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+19], s[sgprAlpha], v[vgprValuC+3] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+20], s[sgprAlpha], v[vgprValuC+4] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+21], s[sgprAlpha], v[vgprValuC+5] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+22], s[sgprAlpha], v[vgprValuC+6] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+23], s[sgprAlpha], v[vgprValuC+7] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+24], s[sgprAlpha], v[vgprValuC+8] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+25], s[sgprAlpha], v[vgprValuC+9] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+26], s[sgprAlpha], v[vgprValuC+10] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+27], s[sgprAlpha], v[vgprValuC+11] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+28], s[sgprAlpha], v[vgprValuC+12] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+29], s[sgprAlpha], v[vgprValuC+13] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+30], s[sgprAlpha], v[vgprValuC+14] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+31], s[sgprAlpha], v[vgprValuC+15] // Multiply MI out reg with alpha

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16

/* permlane16 row-byte delta already hoisted out of the batch preamble */

/* 16bit dwordx4: lane_group*8 already hoisted out of the batch preamble */

s_waitcnt lgkmcnt(0)                               // dscnt(0) = 2 - 1 (bias) - 1 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], v[64:65], v[vgprValuC+16:vgprValuC+16+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], v[66:67], v[vgprValuC+18:vgprValuC+18+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+16:vgprValuC+16+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+18:vgprValuC+18+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[44:45], v[12:13]
v_mov_b64 v[46:47], v[14:15]
s_cmpk_gt_u32 s[sgprSubtileNGuard], 0              // quick-exit: clamped > 0? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_3      // quick-exit: N OOB at blockIdxN=0, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N0_end_3  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v20, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v21, v20, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v20, 1, v21                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v20, v20, v23                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s72, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v20, v20, s72                            // vaddr += wg0_M_off
v_lshrrev_b32 v21, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v21, 1, v21                              // waveId0 = waveId & 1
s_mov_b32 s72, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v21, v21, s72                         // wave_M_off = waveId0 * 32
v_add_u32 v20, v20, v21                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v18, v[vgprValuC+16], v[vgprValuC+17] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v19, v[vgprValuC+18], v[vgprValuC+19] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[72:73], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_4               // interior M block -> mask stays -1
s_lshl_b32 s74, s64, 2                             // validM_wave * 4
s_sub_u32 s74, 64, s74                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[72:73], -1, s74                       // M mask = -1 >> shiftAmt
label_align8_m_done_4:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_4               // interior N block -> mask unchanged
s_and_b32 s74, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_4               // partialN==0 -> full 16-col block
s_lshl_b32 s74, 1, s74                             // 1 << partialN
s_sub_u32 s74, s74, 1                              // (1 << partialN) - 1
s_lshl_b32 s75, s74, 16                            // replicate to hi16
s_or_b32 s74, s74, s75                             // N mask word = lo16 | hi16
s_and_b32 s72, s72, s74                            // mask_lo &= N mask
s_and_b32 s73, s73, s74                            // mask_hi &= N mask
label_align8_n_full_4:
label_align8_n_done_4:
s_mov_b64 exec, s[72:73]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[18:19], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N0_end_3:  /// end of N group blockIdxN=0 (M cbranch target)
v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], v[64:65], v[vgprValuC+20:vgprValuC+20+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], v[66:67], v[vgprValuC+22:vgprValuC+22+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+20:vgprValuC+20+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+22:vgprValuC+22+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[48:49], v[12:13]
v_mov_b64 v[50:51], v[14:15]
s_mul_i32 s72, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s72        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // quick-exit: clamped > 16? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_3      // quick-exit: N OOB at blockIdxN=1, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N1_end_3  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v20, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v21, v20, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v20, 1, v21                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v20, v20, v23                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s72, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v20, v20, s72                            // vaddr += wg0_M_off
v_lshrrev_b32 v21, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v21, 1, v21                              // waveId0 = waveId & 1
s_mov_b32 s72, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v21, v21, s72                         // wave_M_off = waveId0 * 32
v_add_u32 v20, v20, v21                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v18, v[vgprValuC+20], v[vgprValuC+21] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v19, v[vgprValuC+22], v[vgprValuC+23] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[72:73], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_5               // interior M block -> mask stays -1
s_lshl_b32 s74, s64, 2                             // validM_wave * 4
s_sub_u32 s74, 64, s74                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[72:73], -1, s74                       // M mask = -1 >> shiftAmt
label_align8_m_done_5:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_5               // interior N block -> mask unchanged
s_and_b32 s74, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_5               // partialN==0 -> full 16-col block
s_lshl_b32 s74, 1, s74                             // 1 << partialN
s_sub_u32 s74, s74, 1                              // (1 << partialN) - 1
s_lshl_b32 s75, s74, 16                            // replicate to hi16
s_or_b32 s74, s74, s75                             // N mask word = lo16 | hi16
s_and_b32 s72, s72, s74                            // mask_lo &= N mask
s_and_b32 s73, s73, s74                            // mask_hi &= N mask
label_align8_n_full_5:
label_align8_n_done_5:
s_mov_b64 exec, s[72:73]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[18:19], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N1_end_3:  /// end of N group blockIdxN=1 (M cbranch target)
v_pk_mul_f32 v[vgprValuC+24:vgprValuC+24+1], v[64:65], v[vgprValuC+24:vgprValuC+24+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+26:vgprValuC+26+1], v[66:67], v[vgprValuC+26:vgprValuC+26+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+24:vgprValuC+24+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+26:vgprValuC+26+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[52:53], v[12:13]
v_mov_b64 v[54:55], v[14:15]
s_mul_i32 s72, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s72        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // quick-exit: clamped > 32? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_3      // quick-exit: N OOB at blockIdxN=2, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N2_end_3  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v20, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v21, v20, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v20, 1, v21                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v20, v20, v23                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s72, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v20, v20, s72                            // vaddr += wg0_M_off
v_lshrrev_b32 v21, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v21, 1, v21                              // waveId0 = waveId & 1
s_mov_b32 s72, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v21, v21, s72                         // wave_M_off = waveId0 * 32
v_add_u32 v20, v20, v21                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v18, v[vgprValuC+24], v[vgprValuC+25] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v19, v[vgprValuC+26], v[vgprValuC+27] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[72:73], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_6               // interior M block -> mask stays -1
s_lshl_b32 s74, s64, 2                             // validM_wave * 4
s_sub_u32 s74, 64, s74                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[72:73], -1, s74                       // M mask = -1 >> shiftAmt
label_align8_m_done_6:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_6               // interior N block -> mask unchanged
s_and_b32 s74, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_6               // partialN==0 -> full 16-col block
s_lshl_b32 s74, 1, s74                             // 1 << partialN
s_sub_u32 s74, s74, 1                              // (1 << partialN) - 1
s_lshl_b32 s75, s74, 16                            // replicate to hi16
s_or_b32 s74, s74, s75                             // N mask word = lo16 | hi16
s_and_b32 s72, s72, s74                            // mask_lo &= N mask
s_and_b32 s73, s73, s74                            // mask_hi &= N mask
label_align8_n_full_6:
label_align8_n_done_6:
s_mov_b64 exec, s[72:73]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[18:19], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N2_end_3:  /// end of N group blockIdxN=2 (M cbranch target)
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[64:65], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[66:67], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+30:vgprValuC+30+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[56:57], v[12:13]
v_mov_b64 v[58:59], v[14:15]
s_mul_i32 s72, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s72        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // quick-exit: clamped > 48? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_3      // quick-exit: N OOB at blockIdxN=3, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N3_end_3  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v20, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v21, v20, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v20, 1, v21                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v20, v20, v23                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s72, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v20, v20, s72                            // vaddr += wg0_M_off
v_lshrrev_b32 v21, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v21, 1, v21                              // waveId0 = waveId & 1
s_mov_b32 s72, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v21, v21, s72                         // wave_M_off = waveId0 * 32
v_add_u32 v20, v20, v21                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v18, v[vgprValuC+28], v[vgprValuC+29] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v19, v[vgprValuC+30], v[vgprValuC+31] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[72:73], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_7               // interior M block -> mask stays -1
s_lshl_b32 s74, s64, 2                             // validM_wave * 4
s_sub_u32 s74, 64, s74                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[72:73], -1, s74                       // M mask = -1 >> shiftAmt
label_align8_m_done_7:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // clamped > 64? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_7               // interior N block -> mask unchanged
s_and_b32 s74, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_7               // partialN==0 -> full 16-col block
s_lshl_b32 s74, 1, s74                             // 1 << partialN
s_sub_u32 s74, s74, 1                              // (1 << partialN) - 1
s_lshl_b32 s75, s74, 16                            // replicate to hi16
s_or_b32 s74, s74, s75                             // N mask word = lo16 | hi16
s_and_b32 s72, s72, s74                            // mask_lo &= N mask
s_and_b32 s73, s73, s74                            // mask_hi &= N mask
label_align8_n_full_7:
label_align8_n_done_7:
s_mov_b64 exec, s[72:73]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[18:19], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N3_end_3:  /// end of N group blockIdxN=3 (M cbranch target)
label_subtile_all_stores_end_3:  /// end of all subtile NonEdge D stores
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End_3                            // jump to end
label_GW_B0_FD0_VW4_GSU1_NonEdgeEnd_2:
label_GW_B0_FD0_VW4_GSU1_Then_2:
// edge store (deferred)
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B0_FD0_VW4_Then_Deferred_3, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_5             // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_3
label_ThenDeferredDir_5:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_3
/* ============================================================ */
/*  Edge store B0 FD0 VW4 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_FD0_VW4_Then_Deferred_Return_3:
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_End_3, 4                   // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_5       // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_End_3
label_ThenDeferredReturnDir_5:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_End_3
label_GW_B0_FD0_VW4_GSU1_Else_2:
label_GW_B0_FD0_VW1_GSU1_Else:
label_GW_B0_FD0_VW1_GSU1_Then:
// edge store (deferred)
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B0_FD0_VW1_Then_Deferred_1, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_4             // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_1
label_ThenDeferredDir_4:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_1
/* ============================================================ */
/*  Edge store B0 FD0 VW1 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_FD0_VW1_Then_Deferred_Return_1:
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_End_3, 4                   // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_4       // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_End_3
label_ThenDeferredReturnDir_4:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_End_3
label_GW_B1_GSU1:
label_GW_B1_FD0_GSU1:

/* Edge/NonEdge store path check (M): subtile-aligned remainder -> NonEdge paired store; unaligned -> Edge scalar store */
s_and_b32 s64, 31, s[sgprSizeI]                    // s64 = s[sgprSizeI] % 32
s_add_u32 s65, -0x1, s[sgprNumWorkGroups0]
s_cmp_ge_u32 s[sgprWorkGroup0], s65                // wg0 >= nwg0-1 ?
s_cselect_b32 s64, s64, 0                          // myRem = last WG ? rem : 0
s_and_b32 s64, s64, 7                              // myRem % 8 (subtile alignment check)
s_cmpk_gt_u32 s64, 0                               // not subtile-aligned → edge
s_cbranch_scc1 label_GW_B1_FD0_VW4_GSU1_Else       // jump to edge if not subtile-aligned

/* Edge/NonEdge store path check (N (isSize1)): subtile-aligned remainder -> NonEdge paired store; unaligned -> Edge scalar store */
s_and_b32 s64, 63, s[sgprSizeJ]                    // s64 = s[sgprSizeJ] % 64
s_add_u32 s65, -0x1, s[sgprNumWorkGroups1]
s_cmp_ge_u32 s[sgprWorkGroup1], s65                // wg1 >= nwg1-1 ?
s_cselect_b32 s64, s64, 0                          // myRem = last WG ? rem : 0
s_and_b32 s64, s64, 0                              // myRem % 1 (subtile alignment check)
s_cmpk_gt_u32 s64, 0                               // not subtile-aligned → edge
s_cbranch_scc1 label_GW_B1_FD0_VW4_GSU1_Then       // jump to edge if not subtile-aligned
label_GW_B1_FD0_VW4_GSU1_NonEdge:
s_cmpk_eq_u32 s[sgprActivationType], 3             // activationType == 3
s_cbranch_scc1 label_To_Activation_Gelu_VW4_2_beta_1_1 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 5             // activationType == 5
s_cbranch_scc1 label_To_Activation_Relu_VW4_2_beta_1_1 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 6             // activationType == 6
s_cbranch_scc1 label_To_Activation_Sigmoid_VW4_2_beta_1_1 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 11            // activationType == 11
s_cbranch_scc1 label_To_Activation_Silu_VW4_2_beta_1_1 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 13            // activationType == 13
s_cbranch_scc1 label_To_Activation_Clamp_VW4_2_beta_1_1 // Branch if true
label_To_Activation_None_VW4_2_beta_1_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_None_VW4_2, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_4
label_To_Activation_Gelu_VW4_2_beta_1_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Gelu_VW4_2, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_4
label_To_Activation_Relu_VW4_2_beta_1_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Relu_VW4_2, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_4
label_To_Activation_Sigmoid_VW4_2_beta_1_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Sigmoid_VW4_2, 4   // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_4
label_To_Activation_Silu_VW4_2_beta_1_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Silu_VW4_2, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_4
label_To_Activation_Clamp_VW4_2_beta_1_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Clamp_VW4_2, 4     // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_4
label_ActivationSetPCAddrEnd_4:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=4 */

/* UseSubtileImpl NonEdge guards: numValidD1Steps (MatrixInstM=16) and numValid16NBlocks */
v_readfirstlane_b32 s64, v[vgprSerial]             // lane 0 serial of this wave
s_lshr_b32 s64, s64, 6                             // waveId = serial >> 6
s_and_b32 s64, s64, 1                              // waveIdM = waveId & (numWavesM-1=1)
/* M-guard: numValidD1Steps = min(ceil(max(validM-waveBase,0)/16), MIWaveTile[0]=1) */
s_mul_i32 s[sgprSubtileMGuard], s[sgprWorkGroup0], 32 // WG0 * MT0
s_mul_i32 s64, s64, 16                             // waveBase = waveIdM * waveGroupM(16)
s_add_u32 s64, s64, s[sgprSubtileMGuard]           // totalMOffset = waveBase + WG0*MT0
s_sub_u32 s[sgprSubtileMGuard], s[sgprSizeI], s64  // validM_wave = SizeI - totalMOffset; SCC=1 if OOB
s_cselect_b32 s[sgprSubtileMGuard], 0, s[sgprSubtileMGuard] // remainder = 0 if OOB
s_min_u32 s64, s[sgprSubtileMGuard], 16            // validM_wave = min(remainder, waveGroupM=16) (precomputed for exec mask)
s_add_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 15 // ceil: remainder + (16-1)
s_lshr_b32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 4 // numValidD1Steps = ceil(remainder / 16)
s_min_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 1 // clamp to MIWaveTile[0]=1
/* N-guard: numValid16NBlocks = min(max(validN-waveBaseN,0), waveSpanN=64) >> 4 */
s_mul_i32 s[sgprSubtileNGuard], s[sgprWorkGroup1], 64 // WG1 * MT1
s_sub_u32 s[sgprSubtileNGuard], s[sgprSizeJ], s[sgprSubtileNGuard] // validN = SizeJ - WG1*MT1
s_sub_u32 s65, s[sgprSubtileNGuard], 64            // validN_wave - waveSpanN; SCC=1 if validN_wave < waveSpanN
s_cselect_b32 s[sgprSubtileNGuard], s[sgprSubtileNGuard], 64 // min(validN_wave, waveSpanN)
/* SubtileStoreAlign8: SubtileNGuard stores clamped (not >>4) for arbitrary N mask */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4); (2,0,0,0:vw4); (3,0,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_add_lshl_u32 v25, v10, v8, 1                     // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=8, coord0Vgpr=8 (multiple bpe)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 0              // subtile C load: clamped > 0?
s_cselect_b32 s[sgprSrdC+2], BufferOOB, 0          // SrdC+2 = BufferOOB if N valid, else 0
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // subtile C load: numMBlocks > d0=0?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
buffer_load_dwordx2 v[60:61], v25, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v26, v8, s72
v_lshlrev_b32 v26, 0x2, v26                        // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b128 v[64:67], v26 offset:0                // load Bias
ds_read_b128 v[68:71], v26 offset:512              // load scaleAlpha
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // subtile C load: clamped > 16?
s_cselect_b32 s[sgprSrdC+2], BufferOOB, 0          // SrdC+2 = BufferOOB if N valid, else 0
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // subtile C load: numMBlocks > d0=0?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
s_mul_i32 s72, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s72        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_dwordx2 v[62:63], v25, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // subtile C load: clamped > 32?
s_cselect_b32 s[sgprSrdC+2], BufferOOB, 0          // SrdC+2 = BufferOOB if N valid, else 0
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // subtile C load: numMBlocks > d0=0?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
s_mul_i32 s72, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s72        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_dwordx2 v[72:73], v25, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // subtile C load: clamped > 48?
s_cselect_b32 s[sgprSrdC+2], BufferOOB, 0          // SrdC+2 = BufferOOB if N valid, else 0
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // subtile C load: numMBlocks > d0=0?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
s_mul_i32 s72, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s72        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_dwordx2 v[74:75], v25, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
v_add_lshl_u32 v17, v11, v8, 1                     // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=8, coord0Vgpr=8 (multiple bpe)
s_mov_b32 s[sgprSrdC+2], BufferOOB                 // restore SrdC+2 after subtile NonEdge C-load OOB gating

/* rC *= alpha batchElements=[(0, 0, 0, 0), (1, 0, 0, 0), (2, 0, 0, 0), (3, 0, 0, 0)] */
v_mul_f32 v[vgprValuC+16], s[sgprAlpha], v[vgprValuC+0] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+17], s[sgprAlpha], v[vgprValuC+1] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+18], s[sgprAlpha], v[vgprValuC+2] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+19], s[sgprAlpha], v[vgprValuC+3] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+20], s[sgprAlpha], v[vgprValuC+4] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+21], s[sgprAlpha], v[vgprValuC+5] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+22], s[sgprAlpha], v[vgprValuC+6] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+23], s[sgprAlpha], v[vgprValuC+7] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+24], s[sgprAlpha], v[vgprValuC+8] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+25], s[sgprAlpha], v[vgprValuC+9] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+26], s[sgprAlpha], v[vgprValuC+10] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+27], s[sgprAlpha], v[vgprValuC+11] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+28], s[sgprAlpha], v[vgprValuC+12] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+29], s[sgprAlpha], v[vgprValuC+13] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+30], s[sgprAlpha], v[vgprValuC+14] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+31], s[sgprAlpha], v[vgprValuC+15] // Multiply MI out reg with alpha

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16

/* permlane16 row-byte delta already hoisted out of the batch preamble */

/* 16bit dwordx4: lane_group*8 already hoisted out of the batch preamble */

s_waitcnt lgkmcnt(0), vmcnt(3)                     // vlcnt(3) = 4 - 1 (beta) vscnt(0) dscnt(0) = 2 - 1 (bias) - 1 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], v[68:69], v[vgprValuC+16:vgprValuC+16+1] // *= ScaleAlphaVecVMulPK(68)(0)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], v[70:71], v[vgprValuC+18:vgprValuC+18+1] // *= ScaleAlphaVecVMulPK(68)(2)
v_cvt_f32_bf16 v12, v60 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+16], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v60 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+17], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v61 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+18], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v61 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+19], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[12:13], v[64:65], v[vgprValuC+16:vgprValuC+16+1] // C += bias
v_pk_add_f32 v[14:15], v[66:67], v[vgprValuC+18:vgprValuC+18+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[44:45], v[12:13]
v_mov_b64 v[46:47], v[14:15]
s_cmpk_gt_u32 s[sgprSubtileNGuard], 0              // quick-exit: clamped > 0? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_2      // quick-exit: N OOB at blockIdxN=0, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N0_end_2  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v20, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v21, v20, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v20, 1, v21                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v20, v20, v23                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s72, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v20, v20, s72                            // vaddr += wg0_M_off
v_lshrrev_b32 v21, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v21, 1, v21                              // waveId0 = waveId & 1
s_mov_b32 s72, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v21, v21, s72                         // wave_M_off = waveId0 * 32
v_add_u32 v20, v20, v21                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v18, v[vgprValuC+16], v[vgprValuC+17] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v19, v[vgprValuC+18], v[vgprValuC+19] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[72:73], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done                 // interior M block -> mask stays -1
s_lshl_b32 s74, s64, 2                             // validM_wave * 4
s_sub_u32 s74, 64, s74                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[72:73], -1, s74                       // M mask = -1 >> shiftAmt
label_align8_m_done:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done                 // interior N block -> mask unchanged
s_and_b32 s74, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full                 // partialN==0 -> full 16-col block
s_lshl_b32 s74, 1, s74                             // 1 << partialN
s_sub_u32 s74, s74, 1                              // (1 << partialN) - 1
s_lshl_b32 s75, s74, 16                            // replicate to hi16
s_or_b32 s74, s74, s75                             // N mask word = lo16 | hi16
s_and_b32 s72, s72, s74                            // mask_lo &= N mask
s_and_b32 s73, s73, s74                            // mask_hi &= N mask
label_align8_n_full:
label_align8_n_done:
s_mov_b64 exec, s[72:73]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[18:19], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N0_end_2:  /// end of N group blockIdxN=0 (M cbranch target)

s_waitcnt vmcnt(2)                                 // vlcnt(2) = 4 - 2 (beta) vscnt(0) (interleaved)
v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], v[68:69], v[vgprValuC+20:vgprValuC+20+1] // *= ScaleAlphaVecVMulPK(68)(0)
v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], v[70:71], v[vgprValuC+22:vgprValuC+22+1] // *= ScaleAlphaVecVMulPK(68)(2)
v_cvt_f32_bf16 v12, v62 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+20], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v62 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+21], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v63 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+22], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v63 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+23], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[12:13], v[64:65], v[vgprValuC+20:vgprValuC+20+1] // C += bias
v_pk_add_f32 v[14:15], v[66:67], v[vgprValuC+22:vgprValuC+22+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[48:49], v[12:13]
v_mov_b64 v[50:51], v[14:15]
s_mul_i32 s72, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s72        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // quick-exit: clamped > 16? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_2      // quick-exit: N OOB at blockIdxN=1, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N1_end_2  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v20, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v21, v20, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v20, 1, v21                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v20, v20, v23                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s72, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v20, v20, s72                            // vaddr += wg0_M_off
v_lshrrev_b32 v21, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v21, 1, v21                              // waveId0 = waveId & 1
s_mov_b32 s72, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v21, v21, s72                         // wave_M_off = waveId0 * 32
v_add_u32 v20, v20, v21                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v18, v[vgprValuC+20], v[vgprValuC+21] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v19, v[vgprValuC+22], v[vgprValuC+23] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[72:73], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_1               // interior M block -> mask stays -1
s_lshl_b32 s74, s64, 2                             // validM_wave * 4
s_sub_u32 s74, 64, s74                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[72:73], -1, s74                       // M mask = -1 >> shiftAmt
label_align8_m_done_1:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_1               // interior N block -> mask unchanged
s_and_b32 s74, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_1               // partialN==0 -> full 16-col block
s_lshl_b32 s74, 1, s74                             // 1 << partialN
s_sub_u32 s74, s74, 1                              // (1 << partialN) - 1
s_lshl_b32 s75, s74, 16                            // replicate to hi16
s_or_b32 s74, s74, s75                             // N mask word = lo16 | hi16
s_and_b32 s72, s72, s74                            // mask_lo &= N mask
s_and_b32 s73, s73, s74                            // mask_hi &= N mask
label_align8_n_full_1:
label_align8_n_done_1:
s_mov_b64 exec, s[72:73]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[18:19], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N1_end_2:  /// end of N group blockIdxN=1 (M cbranch target)

s_waitcnt vmcnt(1)                                 // vlcnt(1) = 4 - 3 (beta) vscnt(0) (interleaved)
v_pk_mul_f32 v[vgprValuC+24:vgprValuC+24+1], v[68:69], v[vgprValuC+24:vgprValuC+24+1] // *= ScaleAlphaVecVMulPK(68)(0)
v_pk_mul_f32 v[vgprValuC+26:vgprValuC+26+1], v[70:71], v[vgprValuC+26:vgprValuC+26+1] // *= ScaleAlphaVecVMulPK(68)(2)
v_cvt_f32_bf16 v12, v72 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+24], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v72 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+25], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v73 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+26], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v73 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+27], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[12:13], v[64:65], v[vgprValuC+24:vgprValuC+24+1] // C += bias
v_pk_add_f32 v[14:15], v[66:67], v[vgprValuC+26:vgprValuC+26+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[52:53], v[12:13]
v_mov_b64 v[54:55], v[14:15]
s_mul_i32 s72, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s72        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // quick-exit: clamped > 32? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_2      // quick-exit: N OOB at blockIdxN=2, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N2_end_2  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v20, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v21, v20, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v20, 1, v21                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v20, v20, v23                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s72, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v20, v20, s72                            // vaddr += wg0_M_off
v_lshrrev_b32 v21, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v21, 1, v21                              // waveId0 = waveId & 1
s_mov_b32 s72, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v21, v21, s72                         // wave_M_off = waveId0 * 32
v_add_u32 v20, v20, v21                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v18, v[vgprValuC+24], v[vgprValuC+25] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v19, v[vgprValuC+26], v[vgprValuC+27] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[72:73], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_2               // interior M block -> mask stays -1
s_lshl_b32 s74, s64, 2                             // validM_wave * 4
s_sub_u32 s74, 64, s74                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[72:73], -1, s74                       // M mask = -1 >> shiftAmt
label_align8_m_done_2:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_2               // interior N block -> mask unchanged
s_and_b32 s74, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_2               // partialN==0 -> full 16-col block
s_lshl_b32 s74, 1, s74                             // 1 << partialN
s_sub_u32 s74, s74, 1                              // (1 << partialN) - 1
s_lshl_b32 s75, s74, 16                            // replicate to hi16
s_or_b32 s74, s74, s75                             // N mask word = lo16 | hi16
s_and_b32 s72, s72, s74                            // mask_lo &= N mask
s_and_b32 s73, s73, s74                            // mask_hi &= N mask
label_align8_n_full_2:
label_align8_n_done_2:
s_mov_b64 exec, s[72:73]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[18:19], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N2_end_2:  /// end of N group blockIdxN=2 (M cbranch target)

s_waitcnt vmcnt(0)                                 // vlcnt(0) = 4 - 4 (beta) vscnt(0) (interleaved)
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[68:69], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(68)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[70:71], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(68)(2)
v_cvt_f32_bf16 v12, v74 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v74 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v75 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v75 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[12:13], v[64:65], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[14:15], v[66:67], v[vgprValuC+30:vgprValuC+30+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[56:57], v[12:13]
v_mov_b64 v[58:59], v[14:15]
s_mul_i32 s72, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s72        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // quick-exit: clamped > 48? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_2      // quick-exit: N OOB at blockIdxN=3, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N3_end_2  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v20, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v21, v20, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v20, 1, v21                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v20, v20, v23                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s72, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v20, v20, s72                            // vaddr += wg0_M_off
v_lshrrev_b32 v21, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v21, 1, v21                              // waveId0 = waveId & 1
s_mov_b32 s72, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v21, v21, s72                         // wave_M_off = waveId0 * 32
v_add_u32 v20, v20, v21                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v18, v[vgprValuC+28], v[vgprValuC+29] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v19, v[vgprValuC+30], v[vgprValuC+31] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[72:73], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_3               // interior M block -> mask stays -1
s_lshl_b32 s74, s64, 2                             // validM_wave * 4
s_sub_u32 s74, 64, s74                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[72:73], -1, s74                       // M mask = -1 >> shiftAmt
label_align8_m_done_3:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // clamped > 64? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_3               // interior N block -> mask unchanged
s_and_b32 s74, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_3               // partialN==0 -> full 16-col block
s_lshl_b32 s74, 1, s74                             // 1 << partialN
s_sub_u32 s74, s74, 1                              // (1 << partialN) - 1
s_lshl_b32 s75, s74, 16                            // replicate to hi16
s_or_b32 s74, s74, s75                             // N mask word = lo16 | hi16
s_and_b32 s72, s72, s74                            // mask_lo &= N mask
s_and_b32 s73, s73, s74                            // mask_hi &= N mask
label_align8_n_full_3:
label_align8_n_done_3:
s_mov_b64 exec, s[72:73]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[18:19], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N3_end_2:  /// end of N group blockIdxN=3 (M cbranch target)
label_subtile_all_stores_end_2:  /// end of all subtile NonEdge D stores
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End_3                            // jump to end
label_GW_B1_FD0_VW4_GSU1_NonEdgeEnd:
label_GW_B1_FD0_VW4_GSU1_Then:
// edge store (deferred)
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B1_FD0_VW4_Then_Deferred, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_3             // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B1_FD0_VW4_Then_Deferred
label_ThenDeferredDir_3:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B1_FD0_VW4_Then_Deferred
/* ============================================================ */
/*  Edge store B1 FD0 VW4 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B1_FD0_VW4_Then_Deferred_Return:
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_End_3, 4                   // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_3       // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_End_3
label_ThenDeferredReturnDir_3:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_End_3
label_GW_B1_FD0_VW4_GSU1_Else:
label_GW_B1_FD0_VW1_GSU1_Else:
label_GW_B1_FD0_VW1_GSU1_Then:
// edge store (deferred)
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B1_FD0_VW1_Then_Deferred, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_2             // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B1_FD0_VW1_Then_Deferred
label_ThenDeferredDir_2:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B1_FD0_VW1_Then_Deferred
/* ============================================================ */
/*  Edge store B1 FD0 VW1 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B1_FD0_VW1_Then_Deferred_Return:
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_End_3, 4                   // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_2       // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_End_3
label_ThenDeferredReturnDir_2:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_End_3
label_SK_Partials_3:
label_GW_Partials_E0:
// writePartials (deferred)
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_Partials_E0_Deferred, 4    // target branch offset
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_Partials_E0_Deferred
/* ============================================================ */
/*  WritePartials block deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_Partials_E0_Deferred_Return:
s_branch label_GW_End_3                            // jump to end
label_GW_End_3:
s_mov_b32 s[sgprAlpha], s15                        // Restore alpha value
label_SkipPostLoopStore:
label_PersistentLoopClose:
s_cmp_ge_u32 s[sgprPersistentIteration], s[sgprPersistentIterationEnd] // Check whether assigned work is exhausted
s_cbranch_scc1 label_StaticGrid_CloseDone
s_waitcnt lgkmcnt(0)                               // finish LDS reads before next persistent tile
s_barrier                                          // Sync before persistent re-entry
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_PersistentLoopStart, 4        // target branch offset
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_PersistentLoopStart
label_StaticGrid_CloseDone:
// persistent loop done, skip deferred blocks
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_KernelEnd, 4                  // target branch offset
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_KernelEnd
/* ############################################################ */
/* ############################################################ */
/* ## */
/* ##  DEFERRED BLOCKS START */
/* ##  The following code blocks have been moved here from their */
/* ##  original inline positions to keep the optimized NonEdge */
/* ##  beta=0 store path close to the main loop. */
/* ##  Each block is reached via unconditional branch from its */
/* ##  original label stub and returns via branch-back. */
/* ## */
/* ############################################################ */
/* ############################################################ */
label_Fixup_E0_Deferred:
label_Fixup_E0_1:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=26 */
s_mov_b64 s[sgprSrdWS:sgprSrdWS+1], s[sgprAddressWS:sgprAddressWS+1]
s_mov_b32 s[sgprSrdWS+2], BufferOOB
s_mov_b32 s[sgprSrdWS+3], Srd127_96

s_mul_i32 s64, 0x2000, s73                         // Offset to correct partials tile (low word)
s_mul_hi_u32 s72, 0x2000, s73                      // partials tile offset (high word) for 64-bit SRD
s_add_u32 s[sgprSrdWS+0], s[sgprSrdWS+0], s64      // add lo to SRD
s_addc_u32 s[sgprSrdWS+1], s[sgprSrdWS+1], s72     // add hi (offset high word + lo carry) to SRD
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 */

/******************************************/
/* Fixup Batch #0 (d1,d0,vc1,vc0) =       */
/*      (0,0,0,0:vw4); (1,0,0,0:vw4); (2,0,0,0:vw4); (3,0,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_lshlrev_b32 v25, 4, v[vgprSerial]                // v25 = v[vgprSerial] * 16
s_mov_b32 s64, 0                                   // Init sgpr offset
buffer_load_dwordx4 v[60:63], v25, s[sgprSrdWS:sgprSrdWS+3], s64 offen offset:0 sc0 sc1 // load WS
s_add_u32 s64, s64, 2048                           // Inc sgpr offset
buffer_load_dwordx4 v[64:67], v25, s[sgprSrdWS:sgprSrdWS+3], s64 offen offset:0 sc0 sc1 // load WS
s_add_u32 s64, s64, 2048                           // Inc sgpr offset
buffer_load_dwordx4 v[68:71], v25, s[sgprSrdWS:sgprSrdWS+3], s64 offen offset:0 sc0 sc1 // load WS
s_add_u32 s64, s64, 2048                           // Inc sgpr offset
buffer_load_dwordx4 v[72:75], v25, s[sgprSrdWS:sgprSrdWS+3], s64 offen offset:0 sc0 sc1 // load WS
v_mov_b32 v[vgprValuC+16], v28                     // copy MI out reg to vreg[0]
v_mov_b32 v[vgprValuC+17], v29                     // copy MI out reg to vreg[1]
v_mov_b32 v[vgprValuC+18], v30                     // copy MI out reg to vreg[2]
v_mov_b32 v[vgprValuC+19], v31                     // copy MI out reg to vreg[3]
v_mov_b32 v[vgprValuC+20], v32                     // copy MI out reg to vreg[4]
v_mov_b32 v[vgprValuC+21], v33                     // copy MI out reg to vreg[5]
v_mov_b32 v[vgprValuC+22], v34                     // copy MI out reg to vreg[6]
v_mov_b32 v[vgprValuC+23], v35                     // copy MI out reg to vreg[7]
v_mov_b32 v[vgprValuC+24], v36                     // copy MI out reg to vreg[8]
v_mov_b32 v[vgprValuC+25], v37                     // copy MI out reg to vreg[9]
v_mov_b32 v[vgprValuC+26], v38                     // copy MI out reg to vreg[10]
v_mov_b32 v[vgprValuC+27], v39                     // copy MI out reg to vreg[11]
v_mov_b32 v[vgprValuC+28], v40                     // copy MI out reg to vreg[12]
v_mov_b32 v[vgprValuC+29], v41                     // copy MI out reg to vreg[13]
v_mov_b32 v[vgprValuC+30], v42                     // copy MI out reg to vreg[14]
v_mov_b32 v[vgprValuC+31], v43                     // copy MI out reg to vreg[15]

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16

s_waitcnt vmcnt(3)                                 // wait C (interleaved) 3 = 4 - 0 + 0 - 1
v_add_f32 v[vgprValuC+16], v[vgprValuC+16], v60    // accum partials
v_add_f32 v[vgprValuC+17], v[vgprValuC+17], v61    // accum partials
v_add_f32 v[vgprValuC+18], v[vgprValuC+18], v62    // accum partials
v_add_f32 v[vgprValuC+19], v[vgprValuC+19], v63    // accum partials

s_waitcnt vmcnt(2)                                 // wait C (interleaved) 2 = 4 - 1 + 0 - 1
v_add_f32 v[vgprValuC+20], v[vgprValuC+20], v64    // accum partials
v_add_f32 v[vgprValuC+21], v[vgprValuC+21], v65    // accum partials
v_add_f32 v[vgprValuC+22], v[vgprValuC+22], v66    // accum partials
v_add_f32 v[vgprValuC+23], v[vgprValuC+23], v67    // accum partials

s_waitcnt vmcnt(1)                                 // wait C (interleaved) 1 = 4 - 2 + 0 - 1
v_add_f32 v[vgprValuC+24], v[vgprValuC+24], v68    // accum partials
v_add_f32 v[vgprValuC+25], v[vgprValuC+25], v69    // accum partials
v_add_f32 v[vgprValuC+26], v[vgprValuC+26], v70    // accum partials
v_add_f32 v[vgprValuC+27], v[vgprValuC+27], v71    // accum partials

s_waitcnt vmcnt(0)                                 // wait C (interleaved) 0 = 4 - 3 + 0 - 1
v_add_f32 v[vgprValuC+28], v[vgprValuC+28], v72    // accum partials
v_add_f32 v[vgprValuC+29], v[vgprValuC+29], v73    // accum partials
v_add_f32 v[vgprValuC+30], v[vgprValuC+30], v74    // accum partials
v_add_f32 v[vgprValuC+31], v[vgprValuC+31], v75    // accum partials
v_mov_b32 v28, v[vgprValuC+16]                     // copy vreg[0] to MI out reg
v_mov_b32 v29, v[vgprValuC+17]                     // copy vreg[1] to MI out reg
v_mov_b32 v30, v[vgprValuC+18]                     // copy vreg[2] to MI out reg
v_mov_b32 v31, v[vgprValuC+19]                     // copy vreg[3] to MI out reg
v_mov_b32 v32, v[vgprValuC+20]                     // copy vreg[4] to MI out reg
v_mov_b32 v33, v[vgprValuC+21]                     // copy vreg[5] to MI out reg
v_mov_b32 v34, v[vgprValuC+22]                     // copy vreg[6] to MI out reg
v_mov_b32 v35, v[vgprValuC+23]                     // copy vreg[7] to MI out reg
v_mov_b32 v36, v[vgprValuC+24]                     // copy vreg[8] to MI out reg
v_mov_b32 v37, v[vgprValuC+25]                     // copy vreg[9] to MI out reg
v_mov_b32 v38, v[vgprValuC+26]                     // copy vreg[10] to MI out reg
v_mov_b32 v39, v[vgprValuC+27]                     // copy vreg[11] to MI out reg
v_mov_b32 v40, v[vgprValuC+28]                     // copy vreg[12] to MI out reg
v_mov_b32 v41, v[vgprValuC+29]                     // copy vreg[13] to MI out reg
v_mov_b32 v42, v[vgprValuC+30]                     // copy vreg[14] to MI out reg
v_mov_b32 v43, v[vgprValuC+31]                     // copy vreg[15] to MI out reg
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// return from deferred fixup block
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_Fixup_E0_Deferred_Return, 4   // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_FixupDeferredReturnDir        // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_Fixup_E0_Deferred_Return
label_FixupDeferredReturnDir:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_Fixup_E0_Deferred_Return
label_GW_B0_FD0_VW1_Then_Deferred:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=4 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw1); (0,0,0,1:vw1); (0,0,0,2:vw1); (0,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v14, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v26, v11, v8, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v14, v26, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v27, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v27, v14, v27, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v44, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v44, v14, v44, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v45, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v45, v14, v45, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 0, 0, 1), (0, 0, 0, 2), (0, 0, 0, 3)] */
v_mov_b32 v[vgprValuC+-13], v[vgprValuC+0]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-5], v[vgprValuC+1]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-4], v[vgprValuC+2]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-3], v[vgprValuC+3]          // Rearrange MI out reg

/* apply mask, calc new C and issue writes */
buffer_store_dword v15, v26, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v23, v27, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v24, v44, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v25, v45, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (1,0,0,0:vw1); (1,0,0,1:vw1); (1,0,0,2:vw1); (1,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v14, BufferOOB
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v26, v11, v8, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v14, v26, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v27, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v27, v14, v27, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v44, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v44, v14, v44, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v45, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v45, v14, v45, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(1, 0, 0, 0), (1, 0, 0, 1), (1, 0, 0, 2), (1, 0, 0, 3)] */
v_mov_b32 v[vgprValuC+-13], v[vgprValuC+4]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-5], v[vgprValuC+5]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-4], v[vgprValuC+6]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-3], v[vgprValuC+7]          // Rearrange MI out reg

/* apply mask, calc new C and issue writes */
buffer_store_dword v15, v26, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v23, v27, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v24, v44, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v25, v45, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #2 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw1); (2,0,0,1:vw1); (2,0,0,2:vw1); (2,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v14, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v26, v11, v8, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v14, v26, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v27, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v27, v14, v27, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v44, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v44, v14, v44, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v45, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v45, v14, v45, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 0, 0, 1), (2, 0, 0, 2), (2, 0, 0, 3)] */
v_mov_b32 v[vgprValuC+-13], v[vgprValuC+8]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-5], v[vgprValuC+9]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-4], v[vgprValuC+10]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-3], v[vgprValuC+11]         // Rearrange MI out reg

/* apply mask, calc new C and issue writes */
buffer_store_dword v15, v26, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v23, v27, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v24, v44, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v25, v45, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #3 (d1,d0,vc1,vc0) = */
/*    (3,0,0,0:vw1); (3,0,0,1:vw1); (3,0,0,2:vw1); (3,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v14, BufferOOB
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v26, v11, v8, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v14, v26, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v27, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v27, v14, v27, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v44, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v44, v14, v44, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v45, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v45, v14, v45, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(3, 0, 0, 0), (3, 0, 0, 1), (3, 0, 0, 2), (3, 0, 0, 3)] */
v_mov_b32 v[vgprValuC+-13], v[vgprValuC+12]        // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-5], v[vgprValuC+13]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-4], v[vgprValuC+14]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-3], v[vgprValuC+15]         // Rearrange MI out reg

/* apply mask, calc new C and issue writes */
buffer_store_dword v15, v26, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v23, v27, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v24, v44, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v25, v45, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B0_FD0_VW1_Then_Deferred_Return, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir             // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_Return
label_DeferredReturnDir:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_Return
label_GW_B0_FD0_VW4_Then_Deferred_2:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=4 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4); (2,0,0,0:vw4); (3,0,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v14, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v15, v11, v8, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v15, v14, v15, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v23, v11, v8, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v23, v14, v23, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v56, v11, v8, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v56, v14, v56, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v57, v11, v8, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v14, v57, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(0, 0, 0, 0), (1, 0, 0, 0), (2, 0, 0, 0), (3, 0, 0, 0)] */
v_mov_b32 v[vgprValuC+-4], v[vgprValuC+0]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-3], v[vgprValuC+1]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-2], v[vgprValuC+2]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-1], v[vgprValuC+3]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+16], v[vgprValuC+4]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+17], v[vgprValuC+5]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+18], v[vgprValuC+6]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+19], v[vgprValuC+7]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+20], v[vgprValuC+8]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+21], v[vgprValuC+9]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+22], v[vgprValuC+10]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+23], v[vgprValuC+11]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+24], v[vgprValuC+12]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+25], v[vgprValuC+13]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+26], v[vgprValuC+14]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+27], v[vgprValuC+15]         // Rearrange MI out reg

/* apply mask, calc new C and issue writes */
buffer_store_dwordx4 v[24:27], v15, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dwordx4 v[44:47], v23, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dwordx4 v[48:51], v56, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dwordx4 v[52:55], v57, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B0_FD0_VW4_Then_Deferred_Return_2, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_1           // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_Return_2
label_DeferredReturnDir_1:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_Return_2
label_GW_B1_FD0_VW1_Then_Deferred:
s_cmpk_eq_u32 s[sgprActivationType], 3             // activationType == 3
s_cbranch_scc1 label_To_Activation_Gelu_VW1_beta_1 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 5             // activationType == 5
s_cbranch_scc1 label_To_Activation_Relu_VW1_beta_1 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 6             // activationType == 6
s_cbranch_scc1 label_To_Activation_Sigmoid_VW1_beta_1 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 11            // activationType == 11
s_cbranch_scc1 label_To_Activation_Silu_VW1_beta_1 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 13            // activationType == 13
s_cbranch_scc1 label_To_Activation_Clamp_VW1_beta_1 // Branch if true
label_To_Activation_None_VW1_beta_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_None_VW1, 4        // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_2
label_To_Activation_Gelu_VW1_beta_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Gelu_VW1, 4        // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_2
label_To_Activation_Relu_VW1_beta_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Relu_VW1, 4        // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_2
label_To_Activation_Sigmoid_VW1_beta_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Sigmoid_VW1, 4     // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_2
label_To_Activation_Silu_VW1_beta_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Silu_VW1, 4        // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_2
label_To_Activation_Clamp_VW1_beta_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Clamp_VW1, 4       // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_2
label_ActivationSetPCAddrEnd_2:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=4 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw1); (0,0,0,1:vw1); (0,0,0,2:vw1); (0,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v16, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v47, v10, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v47, v16, v47, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v44, v47, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v48, v8, s72
v_lshlrev_b32 v48, 0x2, v48                        // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b32 v45, v48 offset:0                      // load Bias
ds_read_b32 v46, v48 offset:512                    // load scaleAlpha
v_add_lshl_u32 v47, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v47, v16, v47, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v52, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v16, v52, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v49, v52, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v53, v12, s72
v_lshlrev_b32 v53, 0x2, v53                        // Bias address scaled by BPE
ds_read_b32 v50, v53 offset:0                      // load Bias
ds_read_b32 v51, v53 offset:512                    // load scaleAlpha
v_add_lshl_u32 v52, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v16, v52, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v57, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v16, v57, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v54, v57, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v58, v12, s72
v_lshlrev_b32 v58, 0x2, v58                        // Bias address scaled by BPE
ds_read_b32 v55, v58 offset:0                      // load Bias
ds_read_b32 v56, v58 offset:512                    // load scaleAlpha
v_add_lshl_u32 v57, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v16, v57, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v62, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v16, v62, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v59, v62, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v63, v12, s72
v_lshlrev_b32 v63, 0x2, v63                        // Bias address scaled by BPE
ds_read_b32 v60, v63 offset:0                      // load Bias
ds_read_b32 v61, v63 offset:512                    // load scaleAlpha
v_add_lshl_u32 v62, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v16, v62, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 0, 0, 1), (0, 0, 0, 2), (0, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+-11], s[sgprAlpha], v[vgprValuC+0] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-3], s[sgprAlpha], v[vgprValuC+1] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-2], s[sgprAlpha], v[vgprValuC+2] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-1], s[sgprAlpha], v[vgprValuC+3] // Multiply MI out reg with alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+-11], v46, v[vgprValuC+-11]  // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v44 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-11], v12, s[sgprBeta]      // finalSum = sum*alpha + C*beta
v_add_f32 v12, v45, v[vgprValuC+-11]               // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v17, v12
v_cvt_pk_bf16_f32 v17, v[vgprValuC+-11], v[vgprValuC+-11] // convert C to bf16 in gwvw==1
buffer_store_short v17, v47, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-3], v51, v[vgprValuC+-3]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v49 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-3], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v50, v[vgprValuC+-3]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v25, v12
v_cvt_pk_bf16_f32 v25, v[vgprValuC+-3], v[vgprValuC+-3] // convert C to bf16 in gwvw==1
buffer_store_short v25, v52, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-2], v56, v[vgprValuC+-2]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v54 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-2], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v55, v[vgprValuC+-2]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v26, v12
v_cvt_pk_bf16_f32 v26, v[vgprValuC+-2], v[vgprValuC+-2] // convert C to bf16 in gwvw==1
buffer_store_short v26, v57, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-1], v61, v[vgprValuC+-1]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v59 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-1], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v60, v[vgprValuC+-1]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v27, v12
v_cvt_pk_bf16_f32 v27, v[vgprValuC+-1], v[vgprValuC+-1] // convert C to bf16 in gwvw==1
buffer_store_short v27, v62, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (1,0,0,0:vw1); (1,0,0,1:vw1); (1,0,0,2:vw1); (1,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v16, BufferOOB
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v47, v10, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v47, v16, v47, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v44, v47, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v48, v8, s72
v_lshlrev_b32 v48, 0x2, v48                        // Bias address scaled by BPE
ds_read_b32 v45, v48 offset:0                      // load Bias
ds_read_b32 v46, v48 offset:512                    // load scaleAlpha
v_add_lshl_u32 v47, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v47, v16, v47, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v52, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v16, v52, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v49, v52, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v53, v12, s72
v_lshlrev_b32 v53, 0x2, v53                        // Bias address scaled by BPE
ds_read_b32 v50, v53 offset:0                      // load Bias
ds_read_b32 v51, v53 offset:512                    // load scaleAlpha
v_add_lshl_u32 v52, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v16, v52, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v57, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v16, v57, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v54, v57, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v58, v12, s72
v_lshlrev_b32 v58, 0x2, v58                        // Bias address scaled by BPE
ds_read_b32 v55, v58 offset:0                      // load Bias
ds_read_b32 v56, v58 offset:512                    // load scaleAlpha
v_add_lshl_u32 v57, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v16, v57, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v62, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v16, v62, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v59, v62, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v63, v12, s72
v_lshlrev_b32 v63, 0x2, v63                        // Bias address scaled by BPE
ds_read_b32 v60, v63 offset:0                      // load Bias
ds_read_b32 v61, v63 offset:512                    // load scaleAlpha
v_add_lshl_u32 v62, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v16, v62, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(1, 0, 0, 0), (1, 0, 0, 1), (1, 0, 0, 2), (1, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+-11], s[sgprAlpha], v[vgprValuC+4] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-3], s[sgprAlpha], v[vgprValuC+5] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-2], s[sgprAlpha], v[vgprValuC+6] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-1], s[sgprAlpha], v[vgprValuC+7] // Multiply MI out reg with alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+-11], v46, v[vgprValuC+-11]  // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v44 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-11], v12, s[sgprBeta]      // finalSum = sum*alpha + C*beta
v_add_f32 v12, v45, v[vgprValuC+-11]               // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v17, v12
v_cvt_pk_bf16_f32 v17, v[vgprValuC+-11], v[vgprValuC+-11] // convert C to bf16 in gwvw==1
buffer_store_short v17, v47, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-3], v51, v[vgprValuC+-3]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v49 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-3], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v50, v[vgprValuC+-3]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v25, v12
v_cvt_pk_bf16_f32 v25, v[vgprValuC+-3], v[vgprValuC+-3] // convert C to bf16 in gwvw==1
buffer_store_short v25, v52, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-2], v56, v[vgprValuC+-2]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v54 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-2], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v55, v[vgprValuC+-2]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v26, v12
v_cvt_pk_bf16_f32 v26, v[vgprValuC+-2], v[vgprValuC+-2] // convert C to bf16 in gwvw==1
buffer_store_short v26, v57, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-1], v61, v[vgprValuC+-1]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v59 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-1], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v60, v[vgprValuC+-1]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v27, v12
v_cvt_pk_bf16_f32 v27, v[vgprValuC+-1], v[vgprValuC+-1] // convert C to bf16 in gwvw==1
buffer_store_short v27, v62, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #2 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw1); (2,0,0,1:vw1); (2,0,0,2:vw1); (2,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v16, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v47, v10, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v47, v16, v47, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v44, v47, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v48, v8, s72
v_lshlrev_b32 v48, 0x2, v48                        // Bias address scaled by BPE
ds_read_b32 v45, v48 offset:0                      // load Bias
ds_read_b32 v46, v48 offset:512                    // load scaleAlpha
v_add_lshl_u32 v47, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v47, v16, v47, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v52, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v16, v52, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v49, v52, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v53, v12, s72
v_lshlrev_b32 v53, 0x2, v53                        // Bias address scaled by BPE
ds_read_b32 v50, v53 offset:0                      // load Bias
ds_read_b32 v51, v53 offset:512                    // load scaleAlpha
v_add_lshl_u32 v52, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v16, v52, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v57, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v16, v57, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v54, v57, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v58, v12, s72
v_lshlrev_b32 v58, 0x2, v58                        // Bias address scaled by BPE
ds_read_b32 v55, v58 offset:0                      // load Bias
ds_read_b32 v56, v58 offset:512                    // load scaleAlpha
v_add_lshl_u32 v57, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v16, v57, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v62, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v16, v62, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v59, v62, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v63, v12, s72
v_lshlrev_b32 v63, 0x2, v63                        // Bias address scaled by BPE
ds_read_b32 v60, v63 offset:0                      // load Bias
ds_read_b32 v61, v63 offset:512                    // load scaleAlpha
v_add_lshl_u32 v62, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v16, v62, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 0, 0, 1), (2, 0, 0, 2), (2, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+-11], s[sgprAlpha], v[vgprValuC+8] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-3], s[sgprAlpha], v[vgprValuC+9] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-2], s[sgprAlpha], v[vgprValuC+10] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-1], s[sgprAlpha], v[vgprValuC+11] // Multiply MI out reg with alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+-11], v46, v[vgprValuC+-11]  // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v44 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-11], v12, s[sgprBeta]      // finalSum = sum*alpha + C*beta
v_add_f32 v12, v45, v[vgprValuC+-11]               // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v17, v12
v_cvt_pk_bf16_f32 v17, v[vgprValuC+-11], v[vgprValuC+-11] // convert C to bf16 in gwvw==1
buffer_store_short v17, v47, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-3], v51, v[vgprValuC+-3]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v49 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-3], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v50, v[vgprValuC+-3]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v25, v12
v_cvt_pk_bf16_f32 v25, v[vgprValuC+-3], v[vgprValuC+-3] // convert C to bf16 in gwvw==1
buffer_store_short v25, v52, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-2], v56, v[vgprValuC+-2]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v54 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-2], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v55, v[vgprValuC+-2]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v26, v12
v_cvt_pk_bf16_f32 v26, v[vgprValuC+-2], v[vgprValuC+-2] // convert C to bf16 in gwvw==1
buffer_store_short v26, v57, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-1], v61, v[vgprValuC+-1]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v59 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-1], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v60, v[vgprValuC+-1]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v27, v12
v_cvt_pk_bf16_f32 v27, v[vgprValuC+-1], v[vgprValuC+-1] // convert C to bf16 in gwvw==1
buffer_store_short v27, v62, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #3 (d1,d0,vc1,vc0) = */
/*    (3,0,0,0:vw1); (3,0,0,1:vw1); (3,0,0,2:vw1); (3,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v16, BufferOOB
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v47, v10, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v47, v16, v47, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v44, v47, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v48, v8, s72
v_lshlrev_b32 v48, 0x2, v48                        // Bias address scaled by BPE
ds_read_b32 v45, v48 offset:0                      // load Bias
ds_read_b32 v46, v48 offset:512                    // load scaleAlpha
v_add_lshl_u32 v47, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v47, v16, v47, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v52, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v16, v52, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v49, v52, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v53, v12, s72
v_lshlrev_b32 v53, 0x2, v53                        // Bias address scaled by BPE
ds_read_b32 v50, v53 offset:0                      // load Bias
ds_read_b32 v51, v53 offset:512                    // load scaleAlpha
v_add_lshl_u32 v52, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v16, v52, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v57, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v16, v57, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v54, v57, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v58, v12, s72
v_lshlrev_b32 v58, 0x2, v58                        // Bias address scaled by BPE
ds_read_b32 v55, v58 offset:0                      // load Bias
ds_read_b32 v56, v58 offset:512                    // load scaleAlpha
v_add_lshl_u32 v57, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v16, v57, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v62, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v16, v62, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v59, v62, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v63, v12, s72
v_lshlrev_b32 v63, 0x2, v63                        // Bias address scaled by BPE
ds_read_b32 v60, v63 offset:0                      // load Bias
ds_read_b32 v61, v63 offset:512                    // load scaleAlpha
v_add_lshl_u32 v62, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v16, v62, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(3, 0, 0, 0), (3, 0, 0, 1), (3, 0, 0, 2), (3, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+-11], s[sgprAlpha], v[vgprValuC+12] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-3], s[sgprAlpha], v[vgprValuC+13] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-2], s[sgprAlpha], v[vgprValuC+14] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-1], s[sgprAlpha], v[vgprValuC+15] // Multiply MI out reg with alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+-11], v46, v[vgprValuC+-11]  // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v44 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-11], v12, s[sgprBeta]      // finalSum = sum*alpha + C*beta
v_add_f32 v12, v45, v[vgprValuC+-11]               // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v17, v12
v_cvt_pk_bf16_f32 v17, v[vgprValuC+-11], v[vgprValuC+-11] // convert C to bf16 in gwvw==1
buffer_store_short v17, v47, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-3], v51, v[vgprValuC+-3]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v49 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-3], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v50, v[vgprValuC+-3]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v25, v12
v_cvt_pk_bf16_f32 v25, v[vgprValuC+-3], v[vgprValuC+-3] // convert C to bf16 in gwvw==1
buffer_store_short v25, v52, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-2], v56, v[vgprValuC+-2]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v54 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-2], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v55, v[vgprValuC+-2]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v26, v12
v_cvt_pk_bf16_f32 v26, v[vgprValuC+-2], v[vgprValuC+-2] // convert C to bf16 in gwvw==1
buffer_store_short v26, v57, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-1], v61, v[vgprValuC+-1]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v59 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-1], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v60, v[vgprValuC+-1]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v27, v12
v_cvt_pk_bf16_f32 v27, v[vgprValuC+-1], v[vgprValuC+-1] // convert C to bf16 in gwvw==1
buffer_store_short v27, v62, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B1_FD0_VW1_Then_Deferred_Return, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_2           // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B1_FD0_VW1_Then_Deferred_Return
label_DeferredReturnDir_2:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B1_FD0_VW1_Then_Deferred_Return
label_GW_B1_FD0_VW4_Then_Deferred:
s_cmpk_eq_u32 s[sgprActivationType], 3             // activationType == 3
s_cbranch_scc1 label_To_Activation_Gelu_VW4_2_beta_1 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 5             // activationType == 5
s_cbranch_scc1 label_To_Activation_Relu_VW4_2_beta_1 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 6             // activationType == 6
s_cbranch_scc1 label_To_Activation_Sigmoid_VW4_2_beta_1 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 11            // activationType == 11
s_cbranch_scc1 label_To_Activation_Silu_VW4_2_beta_1 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 13            // activationType == 13
s_cbranch_scc1 label_To_Activation_Clamp_VW4_2_beta_1 // Branch if true
label_To_Activation_None_VW4_2_beta_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_None_VW4_2, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_3
label_To_Activation_Gelu_VW4_2_beta_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Gelu_VW4_2, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_3
label_To_Activation_Relu_VW4_2_beta_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Relu_VW4_2, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_3
label_To_Activation_Sigmoid_VW4_2_beta_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Sigmoid_VW4_2, 4   // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_3
label_To_Activation_Silu_VW4_2_beta_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Silu_VW4_2, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_3
label_To_Activation_Clamp_VW4_2_beta_1:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Clamp_VW4_2, 4     // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_3
label_ActivationSetPCAddrEnd_3:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=4 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4); (2,0,0,0:vw4); (3,0,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v16, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v17, v10, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v17, v16, v17, s[76:77]              // LDC clip if OOB. offset
buffer_load_dwordx2 v[26:27], v17, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v25, v8, s72
v_lshlrev_b32 v25, 0x2, v25                        // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b128 v[60:63], v25 offset:0                // load Bias
ds_read_b128 v[64:67], v25 offset:512              // load scaleAlpha
v_add_lshl_u32 v17, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v17, v16, v17, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v70, v10, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v16, v70, s[76:77]              // LDC clip if OOB. offset
buffer_load_dwordx2 v[68:69], v70, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v71, v8, s72
v_lshlrev_b32 v71, 0x2, v71                        // Bias address scaled by BPE
v_add_lshl_u32 v70, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v16, v70, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v74, v10, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v74, v16, v74, s[76:77]              // LDC clip if OOB. offset
buffer_load_dwordx2 v[72:73], v74, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v75, v8, s72
v_lshlrev_b32 v75, 0x2, v75                        // Bias address scaled by BPE
v_add_lshl_u32 v74, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v74, v16, v74, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v78, v10, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v78, v16, v78, s[76:77]              // LDC clip if OOB. offset
buffer_load_dwordx2 v[76:77], v78, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v79, v8, s72
v_lshlrev_b32 v79, 0x2, v79                        // Bias address scaled by BPE
v_add_lshl_u32 v78, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v78, v16, v78, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(0, 0, 0, 0), (1, 0, 0, 0), (2, 0, 0, 0), (3, 0, 0, 0)] */
v_mul_f32 v[vgprValuC+16], s[sgprAlpha], v[vgprValuC+0] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+17], s[sgprAlpha], v[vgprValuC+1] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+18], s[sgprAlpha], v[vgprValuC+2] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+19], s[sgprAlpha], v[vgprValuC+3] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+20], s[sgprAlpha], v[vgprValuC+4] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+21], s[sgprAlpha], v[vgprValuC+5] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+22], s[sgprAlpha], v[vgprValuC+6] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+23], s[sgprAlpha], v[vgprValuC+7] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+24], s[sgprAlpha], v[vgprValuC+8] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+25], s[sgprAlpha], v[vgprValuC+9] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+26], s[sgprAlpha], v[vgprValuC+10] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+27], s[sgprAlpha], v[vgprValuC+11] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+28], s[sgprAlpha], v[vgprValuC+12] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+29], s[sgprAlpha], v[vgprValuC+13] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+30], s[sgprAlpha], v[vgprValuC+14] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+31], s[sgprAlpha], v[vgprValuC+15] // Multiply MI out reg with alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], v[64:65], v[vgprValuC+16:vgprValuC+16+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], v[66:67], v[vgprValuC+18:vgprValuC+18+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_cvt_f32_bf16 v12, v26 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+16], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v26 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+17], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v27 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+18], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v27 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+19], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+16:vgprValuC+16+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+18:vgprValuC+18+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[44:45], v[12:13]
v_mov_b64 v[46:47], v[14:15]
v_cvt_pk_bf16_f32 v44, v[vgprValuC+16], v[vgprValuC+17] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v45, v[vgprValuC+18], v[vgprValuC+19] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[44:45], v17, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], v[64:65], v[vgprValuC+20:vgprValuC+20+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], v[66:67], v[vgprValuC+22:vgprValuC+22+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_cvt_f32_bf16 v12, v68 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+20], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v68 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+21], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v69 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+22], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v69 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+23], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+20:vgprValuC+20+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+22:vgprValuC+22+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[48:49], v[12:13]
v_mov_b64 v[50:51], v[14:15]
v_cvt_pk_bf16_f32 v48, v[vgprValuC+20], v[vgprValuC+21] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v49, v[vgprValuC+22], v[vgprValuC+23] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[48:49], v70, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_pk_mul_f32 v[vgprValuC+24:vgprValuC+24+1], v[64:65], v[vgprValuC+24:vgprValuC+24+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+26:vgprValuC+26+1], v[66:67], v[vgprValuC+26:vgprValuC+26+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_cvt_f32_bf16 v12, v72 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+24], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v72 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+25], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v73 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+26], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v73 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+27], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+24:vgprValuC+24+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+26:vgprValuC+26+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[52:53], v[12:13]
v_mov_b64 v[54:55], v[14:15]
v_cvt_pk_bf16_f32 v52, v[vgprValuC+24], v[vgprValuC+25] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v53, v[vgprValuC+26], v[vgprValuC+27] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[52:53], v74, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[64:65], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[66:67], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_cvt_f32_bf16 v12, v76 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v76 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v77 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v77 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+30:vgprValuC+30+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[56:57], v[12:13]
v_mov_b64 v[58:59], v[14:15]
v_cvt_pk_bf16_f32 v56, v[vgprValuC+28], v[vgprValuC+29] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v57, v[vgprValuC+30], v[vgprValuC+31] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[56:57], v78, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B1_FD0_VW4_Then_Deferred_Return, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_3           // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B1_FD0_VW4_Then_Deferred_Return
label_DeferredReturnDir_3:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B1_FD0_VW4_Then_Deferred_Return
label_GW_B0_FD0_VW1_Then_Deferred_1:
s_cmpk_eq_u32 s[sgprActivationType], 3             // activationType == 3
s_cbranch_scc1 label_To_Activation_Gelu_VW1_beta_0 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 5             // activationType == 5
s_cbranch_scc1 label_To_Activation_Relu_VW1_beta_0 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 6             // activationType == 6
s_cbranch_scc1 label_To_Activation_Sigmoid_VW1_beta_0 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 11            // activationType == 11
s_cbranch_scc1 label_To_Activation_Silu_VW1_beta_0 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 13            // activationType == 13
s_cbranch_scc1 label_To_Activation_Clamp_VW1_beta_0 // Branch if true
label_To_Activation_None_VW1_beta_0:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_None_VW1, 4        // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_5
label_To_Activation_Gelu_VW1_beta_0:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Gelu_VW1, 4        // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_5
label_To_Activation_Relu_VW1_beta_0:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Relu_VW1, 4        // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_5
label_To_Activation_Sigmoid_VW1_beta_0:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Sigmoid_VW1, 4     // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_5
label_To_Activation_Silu_VW1_beta_0:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Silu_VW1, 4        // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_5
label_To_Activation_Clamp_VW1_beta_0:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Clamp_VW1, 4       // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_5
label_ActivationSetPCAddrEnd_5:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=4 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw1); (0,0,0,1:vw1); (0,0,0,2:vw1); (0,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v16, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v47, v8, s72
v_lshlrev_b32 v47, 0x2, v47                        // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b32 v44, v47 offset:0                      // load Bias
ds_read_b32 v45, v47 offset:512                    // load scaleAlpha
v_add_lshl_u32 v46, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v46, v16, v46, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v51, v12, s72
v_lshlrev_b32 v51, 0x2, v51                        // Bias address scaled by BPE
ds_read_b32 v48, v51 offset:0                      // load Bias
ds_read_b32 v49, v51 offset:512                    // load scaleAlpha
v_add_lshl_u32 v50, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v16, v50, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v55, v12, s72
v_lshlrev_b32 v55, 0x2, v55                        // Bias address scaled by BPE
ds_read_b32 v52, v55 offset:0                      // load Bias
ds_read_b32 v53, v55 offset:512                    // load scaleAlpha
v_add_lshl_u32 v54, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v54, v16, v54, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v59, v12, s72
v_lshlrev_b32 v59, 0x2, v59                        // Bias address scaled by BPE
ds_read_b32 v56, v59 offset:0                      // load Bias
ds_read_b32 v57, v59 offset:512                    // load scaleAlpha
v_add_lshl_u32 v58, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v58, v16, v58, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 0, 0, 1), (0, 0, 0, 2), (0, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+-11], s[sgprAlpha], v[vgprValuC+0] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-3], s[sgprAlpha], v[vgprValuC+1] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-2], s[sgprAlpha], v[vgprValuC+2] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-1], s[sgprAlpha], v[vgprValuC+3] // Multiply MI out reg with alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+-11], v45, v[vgprValuC+-11]  // *= ScaleAlphaVecVMul
v_add_f32 v12, v44, v[vgprValuC+-11]               // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v17, v12
v_cvt_pk_bf16_f32 v17, v[vgprValuC+-11], v[vgprValuC+-11] // convert C to bf16 in gwvw==1
buffer_store_short v17, v46, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-3], v49, v[vgprValuC+-3]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v48, v[vgprValuC+-3]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v25, v12
v_cvt_pk_bf16_f32 v25, v[vgprValuC+-3], v[vgprValuC+-3] // convert C to bf16 in gwvw==1
buffer_store_short v25, v50, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-2], v53, v[vgprValuC+-2]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v52, v[vgprValuC+-2]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v26, v12
v_cvt_pk_bf16_f32 v26, v[vgprValuC+-2], v[vgprValuC+-2] // convert C to bf16 in gwvw==1
buffer_store_short v26, v54, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-1], v57, v[vgprValuC+-1]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v56, v[vgprValuC+-1]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v27, v12
v_cvt_pk_bf16_f32 v27, v[vgprValuC+-1], v[vgprValuC+-1] // convert C to bf16 in gwvw==1
buffer_store_short v27, v58, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (1,0,0,0:vw1); (1,0,0,1:vw1); (1,0,0,2:vw1); (1,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v16, BufferOOB
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v47, v8, s72
v_lshlrev_b32 v47, 0x2, v47                        // Bias address scaled by BPE
ds_read_b32 v44, v47 offset:0                      // load Bias
ds_read_b32 v45, v47 offset:512                    // load scaleAlpha
v_add_lshl_u32 v46, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v46, v16, v46, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v51, v12, s72
v_lshlrev_b32 v51, 0x2, v51                        // Bias address scaled by BPE
ds_read_b32 v48, v51 offset:0                      // load Bias
ds_read_b32 v49, v51 offset:512                    // load scaleAlpha
v_add_lshl_u32 v50, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v16, v50, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v55, v12, s72
v_lshlrev_b32 v55, 0x2, v55                        // Bias address scaled by BPE
ds_read_b32 v52, v55 offset:0                      // load Bias
ds_read_b32 v53, v55 offset:512                    // load scaleAlpha
v_add_lshl_u32 v54, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v54, v16, v54, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v59, v12, s72
v_lshlrev_b32 v59, 0x2, v59                        // Bias address scaled by BPE
ds_read_b32 v56, v59 offset:0                      // load Bias
ds_read_b32 v57, v59 offset:512                    // load scaleAlpha
v_add_lshl_u32 v58, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v58, v16, v58, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(1, 0, 0, 0), (1, 0, 0, 1), (1, 0, 0, 2), (1, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+-11], s[sgprAlpha], v[vgprValuC+4] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-3], s[sgprAlpha], v[vgprValuC+5] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-2], s[sgprAlpha], v[vgprValuC+6] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-1], s[sgprAlpha], v[vgprValuC+7] // Multiply MI out reg with alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+-11], v45, v[vgprValuC+-11]  // *= ScaleAlphaVecVMul
v_add_f32 v12, v44, v[vgprValuC+-11]               // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v17, v12
v_cvt_pk_bf16_f32 v17, v[vgprValuC+-11], v[vgprValuC+-11] // convert C to bf16 in gwvw==1
buffer_store_short v17, v46, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-3], v49, v[vgprValuC+-3]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v48, v[vgprValuC+-3]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v25, v12
v_cvt_pk_bf16_f32 v25, v[vgprValuC+-3], v[vgprValuC+-3] // convert C to bf16 in gwvw==1
buffer_store_short v25, v50, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-2], v53, v[vgprValuC+-2]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v52, v[vgprValuC+-2]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v26, v12
v_cvt_pk_bf16_f32 v26, v[vgprValuC+-2], v[vgprValuC+-2] // convert C to bf16 in gwvw==1
buffer_store_short v26, v54, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-1], v57, v[vgprValuC+-1]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v56, v[vgprValuC+-1]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v27, v12
v_cvt_pk_bf16_f32 v27, v[vgprValuC+-1], v[vgprValuC+-1] // convert C to bf16 in gwvw==1
buffer_store_short v27, v58, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #2 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw1); (2,0,0,1:vw1); (2,0,0,2:vw1); (2,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v16, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v47, v8, s72
v_lshlrev_b32 v47, 0x2, v47                        // Bias address scaled by BPE
ds_read_b32 v44, v47 offset:0                      // load Bias
ds_read_b32 v45, v47 offset:512                    // load scaleAlpha
v_add_lshl_u32 v46, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v46, v16, v46, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v51, v12, s72
v_lshlrev_b32 v51, 0x2, v51                        // Bias address scaled by BPE
ds_read_b32 v48, v51 offset:0                      // load Bias
ds_read_b32 v49, v51 offset:512                    // load scaleAlpha
v_add_lshl_u32 v50, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v16, v50, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v55, v12, s72
v_lshlrev_b32 v55, 0x2, v55                        // Bias address scaled by BPE
ds_read_b32 v52, v55 offset:0                      // load Bias
ds_read_b32 v53, v55 offset:512                    // load scaleAlpha
v_add_lshl_u32 v54, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v54, v16, v54, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v59, v12, s72
v_lshlrev_b32 v59, 0x2, v59                        // Bias address scaled by BPE
ds_read_b32 v56, v59 offset:0                      // load Bias
ds_read_b32 v57, v59 offset:512                    // load scaleAlpha
v_add_lshl_u32 v58, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v58, v16, v58, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 0, 0, 1), (2, 0, 0, 2), (2, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+-11], s[sgprAlpha], v[vgprValuC+8] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-3], s[sgprAlpha], v[vgprValuC+9] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-2], s[sgprAlpha], v[vgprValuC+10] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-1], s[sgprAlpha], v[vgprValuC+11] // Multiply MI out reg with alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+-11], v45, v[vgprValuC+-11]  // *= ScaleAlphaVecVMul
v_add_f32 v12, v44, v[vgprValuC+-11]               // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v17, v12
v_cvt_pk_bf16_f32 v17, v[vgprValuC+-11], v[vgprValuC+-11] // convert C to bf16 in gwvw==1
buffer_store_short v17, v46, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-3], v49, v[vgprValuC+-3]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v48, v[vgprValuC+-3]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v25, v12
v_cvt_pk_bf16_f32 v25, v[vgprValuC+-3], v[vgprValuC+-3] // convert C to bf16 in gwvw==1
buffer_store_short v25, v50, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-2], v53, v[vgprValuC+-2]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v52, v[vgprValuC+-2]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v26, v12
v_cvt_pk_bf16_f32 v26, v[vgprValuC+-2], v[vgprValuC+-2] // convert C to bf16 in gwvw==1
buffer_store_short v26, v54, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-1], v57, v[vgprValuC+-1]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v56, v[vgprValuC+-1]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v27, v12
v_cvt_pk_bf16_f32 v27, v[vgprValuC+-1], v[vgprValuC+-1] // convert C to bf16 in gwvw==1
buffer_store_short v27, v58, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #3 (d1,d0,vc1,vc0) = */
/*    (3,0,0,0:vw1); (3,0,0,1:vw1); (3,0,0,2:vw1); (3,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v16, BufferOOB
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v47, v8, s72
v_lshlrev_b32 v47, 0x2, v47                        // Bias address scaled by BPE
ds_read_b32 v44, v47 offset:0                      // load Bias
ds_read_b32 v45, v47 offset:512                    // load scaleAlpha
v_add_lshl_u32 v46, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v46, v16, v46, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v51, v12, s72
v_lshlrev_b32 v51, 0x2, v51                        // Bias address scaled by BPE
ds_read_b32 v48, v51 offset:0                      // load Bias
ds_read_b32 v49, v51 offset:512                    // load scaleAlpha
v_add_lshl_u32 v50, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v16, v50, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v55, v12, s72
v_lshlrev_b32 v55, 0x2, v55                        // Bias address scaled by BPE
ds_read_b32 v52, v55 offset:0                      // load Bias
ds_read_b32 v53, v55 offset:512                    // load scaleAlpha
v_add_lshl_u32 v54, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v54, v16, v54, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v59, v12, s72
v_lshlrev_b32 v59, 0x2, v59                        // Bias address scaled by BPE
ds_read_b32 v56, v59 offset:0                      // load Bias
ds_read_b32 v57, v59 offset:512                    // load scaleAlpha
v_add_lshl_u32 v58, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v58, v16, v58, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(3, 0, 0, 0), (3, 0, 0, 1), (3, 0, 0, 2), (3, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+-11], s[sgprAlpha], v[vgprValuC+12] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-3], s[sgprAlpha], v[vgprValuC+13] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-2], s[sgprAlpha], v[vgprValuC+14] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-1], s[sgprAlpha], v[vgprValuC+15] // Multiply MI out reg with alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+-11], v45, v[vgprValuC+-11]  // *= ScaleAlphaVecVMul
v_add_f32 v12, v44, v[vgprValuC+-11]               // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v17, v12
v_cvt_pk_bf16_f32 v17, v[vgprValuC+-11], v[vgprValuC+-11] // convert C to bf16 in gwvw==1
buffer_store_short v17, v46, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-3], v49, v[vgprValuC+-3]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v48, v[vgprValuC+-3]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v25, v12
v_cvt_pk_bf16_f32 v25, v[vgprValuC+-3], v[vgprValuC+-3] // convert C to bf16 in gwvw==1
buffer_store_short v25, v50, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-2], v53, v[vgprValuC+-2]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v52, v[vgprValuC+-2]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v26, v12
v_cvt_pk_bf16_f32 v26, v[vgprValuC+-2], v[vgprValuC+-2] // convert C to bf16 in gwvw==1
buffer_store_short v26, v54, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-1], v57, v[vgprValuC+-1]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v56, v[vgprValuC+-1]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v27, v12
v_cvt_pk_bf16_f32 v27, v[vgprValuC+-1], v[vgprValuC+-1] // convert C to bf16 in gwvw==1
buffer_store_short v27, v58, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B0_FD0_VW1_Then_Deferred_Return_1, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_4           // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_Return_1
label_DeferredReturnDir_4:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_Return_1
label_GW_B0_FD0_VW4_Then_Deferred_3:
s_cmpk_eq_u32 s[sgprActivationType], 3             // activationType == 3
s_cbranch_scc1 label_To_Activation_Gelu_VW4_2_beta_0 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 5             // activationType == 5
s_cbranch_scc1 label_To_Activation_Relu_VW4_2_beta_0 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 6             // activationType == 6
s_cbranch_scc1 label_To_Activation_Sigmoid_VW4_2_beta_0 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 11            // activationType == 11
s_cbranch_scc1 label_To_Activation_Silu_VW4_2_beta_0 // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 13            // activationType == 13
s_cbranch_scc1 label_To_Activation_Clamp_VW4_2_beta_0 // Branch if true
label_To_Activation_None_VW4_2_beta_0:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_None_VW4_2, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_6
label_To_Activation_Gelu_VW4_2_beta_0:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Gelu_VW4_2, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_6
label_To_Activation_Relu_VW4_2_beta_0:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Relu_VW4_2, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_6
label_To_Activation_Sigmoid_VW4_2_beta_0:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Sigmoid_VW4_2, 4   // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_6
label_To_Activation_Silu_VW4_2_beta_0:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Silu_VW4_2, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_6
label_To_Activation_Clamp_VW4_2_beta_0:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Clamp_VW4_2, 4     // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_6
label_ActivationSetPCAddrEnd_6:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=4 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4); (2,0,0,0:vw4); (3,0,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v16, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v25, v8, s72
v_lshlrev_b32 v25, 0x2, v25                        // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b128 v[60:63], v25 offset:0                // load Bias
ds_read_b128 v[64:67], v25 offset:512              // load scaleAlpha
v_add_lshl_u32 v17, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v17, v16, v17, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v27, v8, s72
v_lshlrev_b32 v27, 0x2, v27                        // Bias address scaled by BPE
v_add_lshl_u32 v26, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v16, v26, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v69, v8, s72
v_lshlrev_b32 v69, 0x2, v69                        // Bias address scaled by BPE
v_add_lshl_u32 v68, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v68, v16, v68, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v71, v8, s72
v_lshlrev_b32 v71, 0x2, v71                        // Bias address scaled by BPE
v_add_lshl_u32 v70, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v16, v70, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(0, 0, 0, 0), (1, 0, 0, 0), (2, 0, 0, 0), (3, 0, 0, 0)] */
v_mul_f32 v[vgprValuC+16], s[sgprAlpha], v[vgprValuC+0] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+17], s[sgprAlpha], v[vgprValuC+1] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+18], s[sgprAlpha], v[vgprValuC+2] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+19], s[sgprAlpha], v[vgprValuC+3] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+20], s[sgprAlpha], v[vgprValuC+4] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+21], s[sgprAlpha], v[vgprValuC+5] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+22], s[sgprAlpha], v[vgprValuC+6] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+23], s[sgprAlpha], v[vgprValuC+7] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+24], s[sgprAlpha], v[vgprValuC+8] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+25], s[sgprAlpha], v[vgprValuC+9] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+26], s[sgprAlpha], v[vgprValuC+10] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+27], s[sgprAlpha], v[vgprValuC+11] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+28], s[sgprAlpha], v[vgprValuC+12] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+29], s[sgprAlpha], v[vgprValuC+13] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+30], s[sgprAlpha], v[vgprValuC+14] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+31], s[sgprAlpha], v[vgprValuC+15] // Multiply MI out reg with alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], v[64:65], v[vgprValuC+16:vgprValuC+16+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], v[66:67], v[vgprValuC+18:vgprValuC+18+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+16:vgprValuC+16+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+18:vgprValuC+18+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[44:45], v[12:13]
v_mov_b64 v[46:47], v[14:15]
v_cvt_pk_bf16_f32 v44, v[vgprValuC+16], v[vgprValuC+17] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v45, v[vgprValuC+18], v[vgprValuC+19] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[44:45], v17, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], v[64:65], v[vgprValuC+20:vgprValuC+20+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], v[66:67], v[vgprValuC+22:vgprValuC+22+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+20:vgprValuC+20+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+22:vgprValuC+22+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[48:49], v[12:13]
v_mov_b64 v[50:51], v[14:15]
v_cvt_pk_bf16_f32 v48, v[vgprValuC+20], v[vgprValuC+21] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v49, v[vgprValuC+22], v[vgprValuC+23] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[48:49], v26, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_pk_mul_f32 v[vgprValuC+24:vgprValuC+24+1], v[64:65], v[vgprValuC+24:vgprValuC+24+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+26:vgprValuC+26+1], v[66:67], v[vgprValuC+26:vgprValuC+26+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+24:vgprValuC+24+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+26:vgprValuC+26+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[52:53], v[12:13]
v_mov_b64 v[54:55], v[14:15]
v_cvt_pk_bf16_f32 v52, v[vgprValuC+24], v[vgprValuC+25] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v53, v[vgprValuC+26], v[vgprValuC+27] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[52:53], v68, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[64:65], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[66:67], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+30:vgprValuC+30+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[56:57], v[12:13]
v_mov_b64 v[58:59], v[14:15]
v_cvt_pk_bf16_f32 v56, v[vgprValuC+28], v[vgprValuC+29] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v57, v[vgprValuC+30], v[vgprValuC+31] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[56:57], v70, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B0_FD0_VW4_Then_Deferred_Return_3, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_5           // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_Return_3
label_DeferredReturnDir_5:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_Return_3
label_GW_Partials_E0_Deferred:
v_readfirstlane_b32 s8, v7
s_mov_b64 s[sgprSrdWS:sgprSrdWS+1], s[sgprAddressWS:sgprAddressWS+1]
s_mov_b32 s[sgprSrdWS+2], BufferOOB
s_mov_b32 s[sgprSrdWS+3], Srd127_96

s_mul_i32 s9, 0x2000, s8                           // Offset to correct partials tile (low word)
s_mul_hi_u32 s38, 0x2000, s8                       // partials tile offset (high word) for 64-bit SRD
s_add_u32 s[sgprSrdWS+0], s[sgprSrdWS+0], s9       // add lo to SRD
s_addc_u32 s[sgprSrdWS+1], s[sgprSrdWS+1], s38     // add hi (offset high word + lo carry) to SRD

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=4 */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 */

/******************************************/
/* Partials Write Batch #0 (d1,d0,vc1,vc0) = */
/*      (0,0,0,0:vw4); (1,0,0,0:vw4); (2,0,0,0:vw4); (3,0,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v[vgprValuC+44], v28                     // copy MI out reg to vreg[0]
v_mov_b32 v[vgprValuC+45], v29                     // copy MI out reg to vreg[1]
v_mov_b32 v[vgprValuC+46], v30                     // copy MI out reg to vreg[2]
v_mov_b32 v[vgprValuC+47], v31                     // copy MI out reg to vreg[3]
v_mov_b32 v[vgprValuC+48], v32                     // copy MI out reg to vreg[4]
v_mov_b32 v[vgprValuC+49], v33                     // copy MI out reg to vreg[5]
v_mov_b32 v[vgprValuC+50], v34                     // copy MI out reg to vreg[6]
v_mov_b32 v[vgprValuC+51], v35                     // copy MI out reg to vreg[7]
v_mov_b32 v[vgprValuC+52], v36                     // copy MI out reg to vreg[8]
v_mov_b32 v[vgprValuC+53], v37                     // copy MI out reg to vreg[9]
v_mov_b32 v[vgprValuC+54], v38                     // copy MI out reg to vreg[10]
v_mov_b32 v[vgprValuC+55], v39                     // copy MI out reg to vreg[11]
v_mov_b32 v[vgprValuC+56], v40                     // copy MI out reg to vreg[12]
v_mov_b32 v[vgprValuC+57], v41                     // copy MI out reg to vreg[13]
v_mov_b32 v[vgprValuC+58], v42                     // copy MI out reg to vreg[14]
v_mov_b32 v[vgprValuC+59], v43                     // copy MI out reg to vreg[15]

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_lshlrev_b32 v17, 4, v[vgprSerial]                // v17 = v[vgprSerial] * 16
s_mov_b32 s64, 0                                   // Init sgpr offset
buffer_store_dwordx4 v[72:75], v17, s[sgprSrdWS:sgprSrdWS+3], s64 offen offset:0 sc0 sc1 // addStore
s_add_u32 s64, s64, 2048                           // Inc sgpr offset
buffer_store_dwordx4 v[76:79], v17, s[sgprSrdWS:sgprSrdWS+3], s64 offen offset:0 sc0 sc1 // addStore
s_add_u32 s64, s64, 2048                           // Inc sgpr offset
buffer_store_dwordx4 v[80:83], v17, s[sgprSrdWS:sgprSrdWS+3], s64 offen offset:0 sc0 sc1 // addStore
s_add_u32 s64, s64, 2048                           // Inc sgpr offset
buffer_store_dwordx4 v[84:87], v17, s[sgprSrdWS:sgprSrdWS+3], s64 offen offset:0 sc0 sc1 // addStore
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_waitcnt vmcnt(0)                                 // release: wait for partials stores before flag
s_barrier                                          // store all data before setting flag
v_readfirstlane_b32 s8, v7
s_lshl_b32 s64, s8, 2                              // flag offset based on physical partial slot
v_readfirstlane_b32 s8, v[vgprSerial]              // Wave 0 updates flags
s_cmp_eq_u32 s8, 0                                 // Check for wave 0
s_cbranch_scc0 label_SK_SkipFlagSet                // Skip flag set
s_mov_b32 s8, 1                                    // flag data
v_mov_b32 v26, s8                                  // move flag value to vgpr
v_mov_b32 v27, 0                                   // zero vaddr offset
s_mov_b64 s[72:73], s[sgprAddressFlags:sgprAddressFlags+1]
s_mov_b32 s74, BufferOOB
s_mov_b32 s75, Srd127_96
s_sub_u32 s38, 0, exec_lo
s_subb_u32 s39, 0, exec_hi
s_and_saveexec_b64 s[38:39], s[38:39]
buffer_store_dword v26, v27, s[72:75], s64 offen offset:0 sc0 sc1 // set flag
s_waitcnt vmcnt(0)                                 // release: wait for partials stores before flag
s_mov_b64 exec, s[38:39]
label_SK_SkipFlagSet:
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_Partials_E0_Deferred_Return, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_PartialsDeferredReturnDir     // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_Partials_E0_Deferred_Return
label_PartialsDeferredReturnDir:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_Partials_E0_Deferred_Return
label_GW_B0_Deferred:
.set sgprAddressScaleA, UNDEF
.set sgprAddressScaleB, UNDEF
.set sgprAddressScaleAlphaVec, UNDEF
.set sgprSrdScaleAlphaVec, UNDEF

/* hoisted 16bit dwordx4 store lane math (wave-invariant, once per store) */
v_and_b32 v21, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v21, 4, v21                          // lane_group = lane_id >> 4
v_lshlrev_b32 v21, 3, v21                          // vgprLaneGroupDelta = lane_group * 8
v_lshrrev_b32 v20, 3, v21                          // lane_group = vgprLaneGroupDelta >> 3
v_and_b32 v20, 1, v20                              // lane_group & 1
v_mul_lo_u32 v20, v20, 24                          // (lane_group&1)*12 rows = permlane16 row-byte delta
label_GW_B0_MB:
label_GW_B0_FD0_MB:

/* Edge/NonEdge store path check (M): Size % 32 > 0 -> Edge store; else -> NonEdge store */
s_and_b32 s64, 31, s[sgprSizeI]                    // s64 = s[sgprSizeI] % 32
s_add_u32 s65, -0x1, s[sgprNumWorkGroups0]
s_cmp_ge_u32 s[sgprWorkGroup0], s65                // wg0 >= nwg0-1 ?
s_cselect_b32 s64, s64, 0                          // set rem
s_cmpk_gt_u32 s64, 0                               // rem > 0
s_cbranch_scc1 label_GW_B0_FD0_VW4_MB_Else         // jump if edges required

/* Edge/NonEdge store path check (N (isSize1)): Size % 64 > 0 -> Edge store; else -> NonEdge store */
s_and_b32 s64, 63, s[sgprSizeJ]                    // s64 = s[sgprSizeJ] % 64
s_add_u32 s65, -0x1, s[sgprNumWorkGroups1]
s_cmp_ge_u32 s[sgprWorkGroup1], s65                // wg1 >= nwg1-1
s_cselect_b32 s64, s64, 0                          // set rem
s_cmpk_gt_u32 s64, 0                               // rem > 0
s_cbranch_scc1 label_GW_B0_FD0_VW4_MB_Then         // jump if edges required
label_GW_B0_FD0_VW4_MB_NonEdge:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=4 */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4); (2,0,0,0:vw4); (3,0,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_lshl_u32 v15, v11, v8, 2                     // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=8, coord0Vgpr=8 (multiple bpe)

/* rC *= alpha batchElements=[(0, 0, 0, 0), (1, 0, 0, 0), (2, 0, 0, 0), (3, 0, 0, 0)] */
v_mov_b32 v[vgprValuC+-4], v[vgprValuC+0]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-3], v[vgprValuC+1]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-2], v[vgprValuC+2]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-1], v[vgprValuC+3]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+16], v[vgprValuC+4]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+17], v[vgprValuC+5]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+18], v[vgprValuC+6]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+19], v[vgprValuC+7]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+20], v[vgprValuC+8]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+21], v[vgprValuC+9]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+22], v[vgprValuC+10]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+23], v[vgprValuC+11]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+24], v[vgprValuC+12]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+25], v[vgprValuC+13]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+26], v[vgprValuC+14]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+27], v[vgprValuC+15]         // Rearrange MI out reg

/* apply mask, calc new C and issue writes */
buffer_store_dwordx4 v[24:27], v15, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_mul_i32 s64, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s64        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_store_dwordx4 v[44:47], v15, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_mul_i32 s64, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s64        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_store_dwordx4 v[48:51], v15, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_mul_i32 s64, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s64        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_store_dwordx4 v[52:55], v15, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End_2                            // jump to end
label_GW_B0_FD0_VW4_MB_NonEdgeEnd:
label_GW_B0_FD0_VW4_MB_Then:
// edge store (deferred)
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B0_FD0_VW4_Then_Deferred_2, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_1             // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_2
label_ThenDeferredDir_1:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_2
/* ============================================================ */
/*  Edge store B0 FD0 VW4 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_FD0_VW4_Then_Deferred_Return_2:
// jump to end
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s15, label_GW_End_2, 4                   // target branch offset
s_cmp_ge_i32 s15, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_1       // jump when positive
s_abs_i32 s15, s15                                 // abs offset
s_sub_u32 s8, s8, s15                              // sub target branch offset
s_subb_u32 s9, s9, 0                               // sub high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End_2
label_ThenDeferredReturnDir_1:
s_add_u32 s8, s8, s15                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End_2
label_GW_B0_FD0_VW4_MB_Else:
label_GW_B0_FD0_VW1_MB_Else:
label_GW_B0_FD0_VW1_MB_Then:
// edge store (deferred)
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B0_FD0_VW1_Then_Deferred, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir               // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred
label_ThenDeferredDir:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred
/* ============================================================ */
/*  Edge store B0 FD0 VW1 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_FD0_VW1_Then_Deferred_Return:
// jump to end
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s15, label_GW_End_2, 4                   // target branch offset
s_cmp_ge_i32 s15, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir         // jump when positive
s_abs_i32 s15, s15                                 // abs offset
s_sub_u32 s8, s8, s15                              // sub target branch offset
s_subb_u32 s9, s9, 0                               // sub high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End_2
label_ThenDeferredReturnDir:
s_add_u32 s8, s8, s15                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End_2
label_GW_End_2:
s_branch label_KernelEnd                           // skip over activation functions
label_Activation_None_VW4:
s_setpc_b64 s[58:59]
label_Activation_Gelu_VW4:
v_mul_f32 v138, 0x3d372713, v134                   // k1 * x
v_fma_f32 v138, v134, v138, 1.0                    // 1 + (k1 * x * x)
v_mul_f32 v138, v134, v138                         // x * (1 + k1 * x * x)
v_mul_f32 v138, 0x40135761, v138                   //  (fused 2.302208)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // e^2x + 1
v_rcp_f32 v138, v138                               // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v138, -2.0, v138, 2.0                    //  ( + 1 (fused))
v_mul_f32 v138, v134, v138                         // x * (1 + tanh(...))
v_mul_f32 v134, 0.5, v138                          // 0.5 * x * (1 + tanh(...))
v_mul_f32 v138, 0x3d372713, v135                   // k1 * x
v_fma_f32 v138, v135, v138, 1.0                    // 1 + (k1 * x * x)
v_mul_f32 v138, v135, v138                         // x * (1 + k1 * x * x)
v_mul_f32 v138, 0x40135761, v138                   //  (fused 2.302208)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // e^2x + 1
v_rcp_f32 v138, v138                               // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v138, -2.0, v138, 2.0                    //  ( + 1 (fused))
v_mul_f32 v138, v135, v138                         // x * (1 + tanh(...))
v_mul_f32 v135, 0.5, v138                          // 0.5 * x * (1 + tanh(...))
v_mul_f32 v138, 0x3d372713, v136                   // k1 * x
v_fma_f32 v138, v136, v138, 1.0                    // 1 + (k1 * x * x)
v_mul_f32 v138, v136, v138                         // x * (1 + k1 * x * x)
v_mul_f32 v138, 0x40135761, v138                   //  (fused 2.302208)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // e^2x + 1
v_rcp_f32 v138, v138                               // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v138, -2.0, v138, 2.0                    //  ( + 1 (fused))
v_mul_f32 v138, v136, v138                         // x * (1 + tanh(...))
v_mul_f32 v136, 0.5, v138                          // 0.5 * x * (1 + tanh(...))
v_mul_f32 v138, 0x3d372713, v137                   // k1 * x
v_fma_f32 v138, v137, v138, 1.0                    // 1 + (k1 * x * x)
v_mul_f32 v138, v137, v138                         // x * (1 + k1 * x * x)
v_mul_f32 v138, 0x40135761, v138                   //  (fused 2.302208)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // e^2x + 1
v_rcp_f32 v138, v138                               // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v138, -2.0, v138, 2.0                    //  ( + 1 (fused))
v_mul_f32 v138, v137, v138                         // x * (1 + tanh(...))
v_mul_f32 v137, 0.5, v138                          // 0.5 * x * (1 + tanh(...))
s_setpc_b64 s[58:59]
label_Activation_Relu_VW4:
v_max_f32 v134, v134, 0                            // x = max(0, x)
v_max_f32 v135, v135, 0                            // x = max(0, x)
v_max_f32 v136, v136, 0                            // x = max(0, x)
v_max_f32 v137, v137, 0                            // x = max(0, x)
s_setpc_b64 s[58:59]
label_Activation_Sigmoid_VW4:
v_mul_f32 v134, 0xbfb8aa3b, v134                   //  (fused -1.442695)
v_exp_f32 v134, v134                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v134, 1.0, v134                          // 1 + exp(-x)
v_rcp_f32 v134, v134                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v135, 0xbfb8aa3b, v135                   //  (fused -1.442695)
v_exp_f32 v135, v135                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v135, 1.0, v135                          // 1 + exp(-x)
v_rcp_f32 v135, v135                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v136, 0xbfb8aa3b, v136                   //  (fused -1.442695)
v_exp_f32 v136, v136                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v136, 1.0, v136                          // 1 + exp(-x)
v_rcp_f32 v136, v136                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v137, 0xbfb8aa3b, v137                   //  (fused -1.442695)
v_exp_f32 v137, v137                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v137, 1.0, v137                          // 1 + exp(-x)
v_rcp_f32 v137, v137                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
s_setpc_b64 s[58:59]
label_Activation_Silu_VW4:
v_mul_f32 v138, -1.4426950408889634, v134          //  (fused -1.442695)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // 1 + exp(-x)
v_rcp_f32 v138, v138                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v134, v134, v138                         // x / (1 + exp(-x))
v_mul_f32 v138, -1.4426950408889634, v135          //  (fused -1.442695)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // 1 + exp(-x)
v_rcp_f32 v138, v138                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v135, v135, v138                         // x / (1 + exp(-x))
v_mul_f32 v138, -1.4426950408889634, v136          //  (fused -1.442695)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // 1 + exp(-x)
v_rcp_f32 v138, v138                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v136, v136, v138                         // x / (1 + exp(-x))
v_mul_f32 v138, -1.4426950408889634, v137          //  (fused -1.442695)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // 1 + exp(-x)
v_rcp_f32 v138, v138                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v137, v137, v138                         // x / (1 + exp(-x))
s_setpc_b64 s[58:59]
label_Activation_Clamp_VW4:
v_min_f32 v134, s[sgpractivationBeta], v134        // min(x, beta)
v_max_f32 v134, s[sgpractivationAlpha], v134       // max(alpha, min(x, beta))
v_min_f32 v135, s[sgpractivationBeta], v135        // min(x, beta)
v_max_f32 v135, s[sgpractivationAlpha], v135       // max(alpha, min(x, beta))
v_min_f32 v136, s[sgpractivationBeta], v136        // min(x, beta)
v_max_f32 v136, s[sgpractivationAlpha], v136       // max(alpha, min(x, beta))
v_min_f32 v137, s[sgpractivationBeta], v137        // min(x, beta)
v_max_f32 v137, s[sgpractivationAlpha], v137       // max(alpha, min(x, beta))
s_setpc_b64 s[58:59]
label_Activation_None_VW4_1:
s_setpc_b64 s[58:59]
label_Activation_Gelu_VW4_1:
v_mul_f32 v138, 0x3d372713, v134                   // k1 * x
v_fma_f32 v138, v134, v138, 1.0                    // 1 + (k1 * x * x)
v_mul_f32 v138, v134, v138                         // x * (1 + k1 * x * x)
v_mul_f32 v138, 0x40135761, v138                   //  (fused 2.302208)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // e^2x + 1
v_rcp_f32 v138, v138                               // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v138, -2.0, v138, 2.0                    //  ( + 1 (fused))
v_mul_f32 v138, v134, v138                         // x * (1 + tanh(...))
v_mul_f32 v134, 0.5, v138                          // 0.5 * x * (1 + tanh(...))
v_mul_f32 v138, 0x3d372713, v135                   // k1 * x
v_fma_f32 v138, v135, v138, 1.0                    // 1 + (k1 * x * x)
v_mul_f32 v138, v135, v138                         // x * (1 + k1 * x * x)
v_mul_f32 v138, 0x40135761, v138                   //  (fused 2.302208)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // e^2x + 1
v_rcp_f32 v138, v138                               // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v138, -2.0, v138, 2.0                    //  ( + 1 (fused))
v_mul_f32 v138, v135, v138                         // x * (1 + tanh(...))
v_mul_f32 v135, 0.5, v138                          // 0.5 * x * (1 + tanh(...))
v_mul_f32 v138, 0x3d372713, v136                   // k1 * x
v_fma_f32 v138, v136, v138, 1.0                    // 1 + (k1 * x * x)
v_mul_f32 v138, v136, v138                         // x * (1 + k1 * x * x)
v_mul_f32 v138, 0x40135761, v138                   //  (fused 2.302208)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // e^2x + 1
v_rcp_f32 v138, v138                               // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v138, -2.0, v138, 2.0                    //  ( + 1 (fused))
v_mul_f32 v138, v136, v138                         // x * (1 + tanh(...))
v_mul_f32 v136, 0.5, v138                          // 0.5 * x * (1 + tanh(...))
v_mul_f32 v138, 0x3d372713, v137                   // k1 * x
v_fma_f32 v138, v137, v138, 1.0                    // 1 + (k1 * x * x)
v_mul_f32 v138, v137, v138                         // x * (1 + k1 * x * x)
v_mul_f32 v138, 0x40135761, v138                   //  (fused 2.302208)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // e^2x + 1
v_rcp_f32 v138, v138                               // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v138, -2.0, v138, 2.0                    //  ( + 1 (fused))
v_mul_f32 v138, v137, v138                         // x * (1 + tanh(...))
v_mul_f32 v137, 0.5, v138                          // 0.5 * x * (1 + tanh(...))
s_setpc_b64 s[58:59]
label_Activation_Relu_VW4_1:
v_max_f32 v134, v134, 0                            // x = max(0, x)
v_max_f32 v135, v135, 0                            // x = max(0, x)
v_max_f32 v136, v136, 0                            // x = max(0, x)
v_max_f32 v137, v137, 0                            // x = max(0, x)
s_setpc_b64 s[58:59]
label_Activation_Sigmoid_VW4_1:
v_mul_f32 v134, 0xbfb8aa3b, v134                   //  (fused -1.442695)
v_exp_f32 v134, v134                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v134, 1.0, v134                          // 1 + exp(-x)
v_rcp_f32 v134, v134                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v135, 0xbfb8aa3b, v135                   //  (fused -1.442695)
v_exp_f32 v135, v135                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v135, 1.0, v135                          // 1 + exp(-x)
v_rcp_f32 v135, v135                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v136, 0xbfb8aa3b, v136                   //  (fused -1.442695)
v_exp_f32 v136, v136                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v136, 1.0, v136                          // 1 + exp(-x)
v_rcp_f32 v136, v136                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v137, 0xbfb8aa3b, v137                   //  (fused -1.442695)
v_exp_f32 v137, v137                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v137, 1.0, v137                          // 1 + exp(-x)
v_rcp_f32 v137, v137                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
s_setpc_b64 s[58:59]
label_Activation_Silu_VW4_1:
v_mul_f32 v138, -1.4426950408889634, v134          //  (fused -1.442695)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // 1 + exp(-x)
v_rcp_f32 v138, v138                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v134, v134, v138                         // x / (1 + exp(-x))
v_mul_f32 v138, -1.4426950408889634, v135          //  (fused -1.442695)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // 1 + exp(-x)
v_rcp_f32 v138, v138                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v135, v135, v138                         // x / (1 + exp(-x))
v_mul_f32 v138, -1.4426950408889634, v136          //  (fused -1.442695)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // 1 + exp(-x)
v_rcp_f32 v138, v138                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v136, v136, v138                         // x / (1 + exp(-x))
v_mul_f32 v138, -1.4426950408889634, v137          //  (fused -1.442695)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // 1 + exp(-x)
v_rcp_f32 v138, v138                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v137, v137, v138                         // x / (1 + exp(-x))
s_setpc_b64 s[58:59]
label_Activation_Clamp_VW4_1:
v_min_f32 v134, s[sgpractivationBeta], v134        // min(x, beta)
v_max_f32 v134, s[sgpractivationAlpha], v134       // max(alpha, min(x, beta))
v_min_f32 v135, s[sgpractivationBeta], v135        // min(x, beta)
v_max_f32 v135, s[sgpractivationAlpha], v135       // max(alpha, min(x, beta))
v_min_f32 v136, s[sgpractivationBeta], v136        // min(x, beta)
v_max_f32 v136, s[sgpractivationAlpha], v136       // max(alpha, min(x, beta))
v_min_f32 v137, s[sgpractivationBeta], v137        // min(x, beta)
v_max_f32 v137, s[sgpractivationAlpha], v137       // max(alpha, min(x, beta))
s_setpc_b64 s[58:59]
label_Activation_None_VW4_2:
s_setpc_b64 s[38:39]
label_Activation_Gelu_VW4_2:
v_mul_f32 v16, 0x3d372713, v12                     // k1 * x
v_fma_f32 v16, v12, v16, 1.0                       // 1 + (k1 * x * x)
v_mul_f32 v16, v12, v16                            // x * (1 + k1 * x * x)
v_mul_f32 v16, 0x40135761, v16                     //  (fused 2.302208)
v_exp_f32 v16, v16                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v16, 1.0, v16                            // e^2x + 1
v_rcp_f32 v16, v16                                 // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v16, -2.0, v16, 2.0                      //  ( + 1 (fused))
v_mul_f32 v16, v12, v16                            // x * (1 + tanh(...))
v_mul_f32 v12, 0.5, v16                            // 0.5 * x * (1 + tanh(...))
v_mul_f32 v16, 0x3d372713, v13                     // k1 * x
v_fma_f32 v16, v13, v16, 1.0                       // 1 + (k1 * x * x)
v_mul_f32 v16, v13, v16                            // x * (1 + k1 * x * x)
v_mul_f32 v16, 0x40135761, v16                     //  (fused 2.302208)
v_exp_f32 v16, v16                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v16, 1.0, v16                            // e^2x + 1
v_rcp_f32 v16, v16                                 // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v16, -2.0, v16, 2.0                      //  ( + 1 (fused))
v_mul_f32 v16, v13, v16                            // x * (1 + tanh(...))
v_mul_f32 v13, 0.5, v16                            // 0.5 * x * (1 + tanh(...))
v_mul_f32 v16, 0x3d372713, v14                     // k1 * x
v_fma_f32 v16, v14, v16, 1.0                       // 1 + (k1 * x * x)
v_mul_f32 v16, v14, v16                            // x * (1 + k1 * x * x)
v_mul_f32 v16, 0x40135761, v16                     //  (fused 2.302208)
v_exp_f32 v16, v16                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v16, 1.0, v16                            // e^2x + 1
v_rcp_f32 v16, v16                                 // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v16, -2.0, v16, 2.0                      //  ( + 1 (fused))
v_mul_f32 v16, v14, v16                            // x * (1 + tanh(...))
v_mul_f32 v14, 0.5, v16                            // 0.5 * x * (1 + tanh(...))
v_mul_f32 v16, 0x3d372713, v15                     // k1 * x
v_fma_f32 v16, v15, v16, 1.0                       // 1 + (k1 * x * x)
v_mul_f32 v16, v15, v16                            // x * (1 + k1 * x * x)
v_mul_f32 v16, 0x40135761, v16                     //  (fused 2.302208)
v_exp_f32 v16, v16                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v16, 1.0, v16                            // e^2x + 1
v_rcp_f32 v16, v16                                 // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v16, -2.0, v16, 2.0                      //  ( + 1 (fused))
v_mul_f32 v16, v15, v16                            // x * (1 + tanh(...))
v_mul_f32 v15, 0.5, v16                            // 0.5 * x * (1 + tanh(...))
s_setpc_b64 s[38:39]
label_Activation_Relu_VW4_2:
v_max_f32 v12, v12, 0                              // x = max(0, x)
v_max_f32 v13, v13, 0                              // x = max(0, x)
v_max_f32 v14, v14, 0                              // x = max(0, x)
v_max_f32 v15, v15, 0                              // x = max(0, x)
s_setpc_b64 s[38:39]
label_Activation_Sigmoid_VW4_2:
v_mul_f32 v12, 0xbfb8aa3b, v12                     //  (fused -1.442695)
v_exp_f32 v12, v12                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v12, 1.0, v12                            // 1 + exp(-x)
v_rcp_f32 v12, v12                                 // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v13, 0xbfb8aa3b, v13                     //  (fused -1.442695)
v_exp_f32 v13, v13                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v13, 1.0, v13                            // 1 + exp(-x)
v_rcp_f32 v13, v13                                 // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v14, 0xbfb8aa3b, v14                     //  (fused -1.442695)
v_exp_f32 v14, v14                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v14, 1.0, v14                            // 1 + exp(-x)
v_rcp_f32 v14, v14                                 // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v15, 0xbfb8aa3b, v15                     //  (fused -1.442695)
v_exp_f32 v15, v15                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v15, 1.0, v15                            // 1 + exp(-x)
v_rcp_f32 v15, v15                                 // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
s_setpc_b64 s[38:39]
label_Activation_Silu_VW4_2:
v_mul_f32 v16, -1.4426950408889634, v12            //  (fused -1.442695)
v_exp_f32 v16, v16                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v16, 1.0, v16                            // 1 + exp(-x)
v_rcp_f32 v16, v16                                 // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v12, v12, v16                            // x / (1 + exp(-x))
v_mul_f32 v16, -1.4426950408889634, v13            //  (fused -1.442695)
v_exp_f32 v16, v16                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v16, 1.0, v16                            // 1 + exp(-x)
v_rcp_f32 v16, v16                                 // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v13, v13, v16                            // x / (1 + exp(-x))
v_mul_f32 v16, -1.4426950408889634, v14            //  (fused -1.442695)
v_exp_f32 v16, v16                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v16, 1.0, v16                            // 1 + exp(-x)
v_rcp_f32 v16, v16                                 // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v14, v14, v16                            // x / (1 + exp(-x))
v_mul_f32 v16, -1.4426950408889634, v15            //  (fused -1.442695)
v_exp_f32 v16, v16                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v16, 1.0, v16                            // 1 + exp(-x)
v_rcp_f32 v16, v16                                 // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v15, v15, v16                            // x / (1 + exp(-x))
s_setpc_b64 s[38:39]
label_Activation_Clamp_VW4_2:
v_min_f32 v12, s[sgpractivationBeta], v12          // min(x, beta)
v_max_f32 v12, s[sgpractivationAlpha], v12         // max(alpha, min(x, beta))
v_min_f32 v13, s[sgpractivationBeta], v13          // min(x, beta)
v_max_f32 v13, s[sgpractivationAlpha], v13         // max(alpha, min(x, beta))
v_min_f32 v14, s[sgpractivationBeta], v14          // min(x, beta)
v_max_f32 v14, s[sgpractivationAlpha], v14         // max(alpha, min(x, beta))
v_min_f32 v15, s[sgpractivationBeta], v15          // min(x, beta)
v_max_f32 v15, s[sgpractivationAlpha], v15         // max(alpha, min(x, beta))
s_setpc_b64 s[38:39]
label_Activation_None_VW1:
s_setpc_b64 s[38:39]
label_Activation_Gelu_VW1:
v_mul_f32 v16, 0x3d372713, v12                     // k1 * x
v_fma_f32 v16, v12, v16, 1.0                       // 1 + (k1 * x * x)
v_mul_f32 v16, v12, v16                            // x * (1 + k1 * x * x)
v_mul_f32 v16, 0x40135761, v16                     //  (fused 2.302208)
v_exp_f32 v16, v16                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v16, 1.0, v16                            // e^2x + 1
v_rcp_f32 v16, v16                                 // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v16, -2.0, v16, 2.0                      //  ( + 1 (fused))
v_mul_f32 v16, v12, v16                            // x * (1 + tanh(...))
v_mul_f32 v12, 0.5, v16                            // 0.5 * x * (1 + tanh(...))
s_setpc_b64 s[38:39]
label_Activation_Relu_VW1:
v_max_f32 v12, v12, 0                              // x = max(0, x)
s_setpc_b64 s[38:39]
label_Activation_Sigmoid_VW1:
v_mul_f32 v12, 0xbfb8aa3b, v12                     //  (fused -1.442695)
v_exp_f32 v12, v12                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v12, 1.0, v12                            // 1 + exp(-x)
v_rcp_f32 v12, v12                                 // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
s_setpc_b64 s[38:39]
label_Activation_Silu_VW1:
v_mul_f32 v16, -1.4426950408889634, v12            //  (fused -1.442695)
v_exp_f32 v16, v16                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v16, 1.0, v16                            // 1 + exp(-x)
v_rcp_f32 v16, v16                                 // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v12, v12, v16                            // x / (1 + exp(-x))
s_setpc_b64 s[38:39]
label_Activation_Clamp_VW1:
v_min_f32 v12, s[sgpractivationBeta], v12          // min(x, beta)
v_max_f32 v12, s[sgpractivationAlpha], v12         // max(alpha, min(x, beta))
s_setpc_b64 s[38:39]
label_KernelEnd:
s_endpgm                                           // Kernel End
label_specfirst_invalid:
s_trap 2 // PLSKEEP diagnostic: generic store reached for eligible benchmark
/* PLSKEEP original generated prologue fallback for specialized guard failure */
s_sub_u32 s0, s0, 16
s_subb_u32 s1, s1, 0
s_load_dwordx2 s[2:3], s[0:1], 0
s_load_dwordx8 s[4:11], s[0:1], 8
s_load_dword s12, s[0:1], 40
s_waitcnt lgkmcnt(0)
s_branch label_Preload_Offset_Start_StockFallback

label_PersistentLoopStart:
s_endpgm
label_ASM_End:  /// The end of the kernel

.set vgprSerial, 0
.set sgprKernArgAddress, 0
.set sgprWorkGroup0, 2
.set sgprWorkGroup1, 3
.set sgprWorkGroup2, 4
.set sgprArgType, 5
.set sgprStaggerU, 6
.set sgprWGM, 7
.set sgprLoopCounterL, 8
.set sgprOrigLoopCounter, 9
.set sgprPostLoopFusedStore, 10
.set sgprNumWorkGroups0, 11
.set sgprNumWorkGroups1, 12
.set sgprSizesFree, 16
.set sgprSizesSum, 19
.set sgprAddressA, 20
.set sgprAddressMXSA, 22
.set sgprAddressB, 24
.set sgprAddressMXSB, 26
.set sgprStridesA, 28
.set sgprStridesMXSA, 30
.set sgprStridesB, 32
.set sgprStridesMXSB, 34
.set sgprAddressFlags, 36
.set sgprItersPerTile, 38
.set sgprMagicNumberItersPerTile, 39
.set sgprMagicShiftItersPerTile, 40
.set sgprSKItersPerWG, 41
.set sgprskGrid, 42
.set sgprskTiles, 43
.set sgprAlpha, 44
.set sgprBeta, 45
.set sgprAddressWS, 46
.set sgprAddressD, 48
.set sgprAddressC, 50
.set sgprStridesD, 52
.set sgprStridesC, 54
.set sgprSrdWS, 56
.set sgprSwapMXSB, 60
.set sgprSwapMXSA, 61
.set sgprSwapB, 62
.set sgprSwapA, 63
.set sgprLocalWriteBaseAddrMXSB, 64
.set sgprLocalWriteBaseAddrMXSA, 65
.set sgprLocalWriteBaseAddrB, 66
.set sgprLocalWriteBaseAddrA, 67
.set sgprStreamKLocalEnd, 68
.set sgprStreamKLocalStart, 69
.set sgprPersistentIterationEnd, 70
.set sgprPersistentIteration, 71
.set sgprScaleGroupSpanMXSA, sgprStridesMXSA+0
.set sgprScaleGroupSpanMXSB, sgprStridesMXSB+0
.set sgprSkSplit, sgprskTiles+0
.set sgprSkPartialIdx, sgprBeta+0
.set sgprSizeI, sgprSizesFree+0
.set sgprSizeJ, sgprSizesFree+1
.set sgprSizeK, sgprSizesFree+2
.set sgprSizeL, sgprSizesSum+0
.set constStrideD0I, 1
.set sgprStrideD1J, sgprStridesD+0
.set sgprStrideDK, sgprStridesD+1
.set constStrideC0I, 1
.set sgprStrideC1J, sgprStridesC+0
.set sgprStrideCK, sgprStridesC+1
.set constStrideAL, 1
.set sgprStrideA0I, sgprStridesA+0
.set sgprStrideAK, sgprStridesA+1
.set constStrideBL, 1
.set sgprStrideB1J, sgprStridesB+0
.set sgprStrideBK, sgprStridesB+1
.set constStrideMXSAL, 1
.set sgprStrideMXSA0I, sgprStridesMXSA+0
.set sgprStrideMXSAK, sgprStridesMXSA+1
.set constStrideMXSBL, 1
.set sgprStrideMXSB1J, sgprStridesMXSB+0
.set sgprStrideMXSBK, sgprStridesMXSB+1
.set MT0, 32
.set MT1, 64
.set DepthU, 256
.set SrdShiftLeftA, 0
.set SrdShiftLeftMXSA, 16
.set SrdShiftLeftB, 0
.set SrdShiftLeftMXSB, 16
.set BufferLimit, 0xffffffff
.set BufferOOB, 0xfffff000
.set Srd127_96, 0x20000
.set LdsOneBlockSize, 25344
.set LdsBlockEndSize, 50688
label_Preload_Offset_Start_StockFallback:
s_and_b32 s56, 0x3fffffff, s2                      // Get nums of gemm
s_lshr_b32 s57, s2, 0x1e                           // Get arg type
s_mov_b32 s58, s3                                  // Preload internal args
s_cmp_eq_u32 s57, 3                                // Is kernel argType == 3
s_cbranch_scc1 label_Bypass_ArgType3_to_ArgType0_Instance2_StockFallback
s_cmp_eq_u32 s57, 0                                // Is kernel args
s_cbranch_scc0 label_Preload_HBMArgs_StockFallback
label_Bypass_ArgType3_to_ArgType0_Instance2_StockFallback:
s_add_u32 s[sgprKernArgAddress], s[sgprKernArgAddress], 0x10 // Shift common args
s_addc_u32 s[sgprKernArgAddress+1], s[sgprKernArgAddress+1], 0

/* Load Kernel Args */
s_load_dword s23, s[sgprKernArgAddress:sgprKernArgAddress+1], 28 // 28
s_load_dwordx16 s[24:39], s[sgprKernArgAddress:sgprKernArgAddress+1], 32 // 32
s_load_dwordx16 s[40:55], s[sgprKernArgAddress:sgprKernArgAddress+1], 96 // 96
s_mov_b64 s[16:17], s[6:7]                         // move preload data to correct sgpr
s_mov_b64 s[18:19], s[8:9]                         // move preload data to correct sgpr
s_mov_b64 s[20:21], s[10:11]                       // move preload data to correct sgpr
s_mov_b32 s22, s12                                 // move preload data to correct sgpr
s_branch label_Preload_LoadArgsEnd_StockFallback
label_Preload_HBMArgs_StockFallback:
s_mov_b64 s[sgprKernArgAddress:sgprKernArgAddress+1], s[6:7] // Load address of kernel arguments
label_Preload_LoadArgsEnd_StockFallback:
s_mov_b32 s[sgprWGM], s4                           // Preload internal args2
s_mov_b32 s59, s5                                  // Load num of WGs
label_common_kernel_entry_StockFallback:  /// for both preload/non-preload common code
s_mov_b32 s[sgprWorkGroup0+0], s13                 // restore workgroup id
s_mov_b32 s[sgprWorkGroup0+1], s14                 // restore workgroup id
s_mov_b32 s[sgprWorkGroup0+2], s15                 // restore workgroup id
s_and_b32 s[sgprStaggerU], s58, 0xffff0000         // Restore StaggerU related vars
s_lshr_b32 s[sgprStaggerU], s[sgprStaggerU], 0x10
s_mov_b32 s[sgprArgType], s57
s_mov_b32 m0, 0xe000                               // LDS clamp at 57344 bytes
v_mov_b32 v[vgprSerial], v0                        // thread serial id

/* remap workgroup to XCCs */
s_lshr_b32 s76, s[sgprWGM], 0x10                   // Get WGMXCC
s_ff1_i32_b32 s76, s76                             // Get log(WGMXCC)
s_lshr_b32 s77, s[sgprWGM], 0x16                   // Get CU_Count
/* remap WGs if WGMXCC > 1 ( log(WGMXCC) > 0 ) */
s_cmp_gt_i32 s76, 0
s_cbranch_scc0 label_skip_WGMXCC_StockFallback
/* only remap WGs in the range */
s_lshr_b32 s73, s59, s76
s_lshl_b32 s73, s73, s76
s_cmp_ge_u32 s[sgprWorkGroup0], s73
s_cbranch_scc1 label_skip_WGMXCC_StockFallback
s_cmp_eq_u32 s77, 0                                // CU_Count == 0 ?
s_cbranch_scc0 label_XCCG_nonzero_StockFallback
s_lshr_b32 s73, s[sgprWorkGroup0], s76
s_bfm_b32 s74, s76, 0
s_and_b32 s74, s[sgprWorkGroup0], s74
s_lshr_b32 s75, s59, s76
s_mul_i32 s74, s74, s75
s_add_u32 s[sgprWorkGroup0], s73, s74
s_branch label_skip_WGMXCC_StockFallback
label_XCCG_nonzero_StockFallback:
/* temp0 = (wg//CU_Count)*CU_Count */
v_cvt_f64_u32 v[8:9], s77                          // s73 = s[sgprWorkGroup0] / s77
v_rcp_f64 v[8:9], v[8:9]                           // s73 = s[sgprWorkGroup0] / s77
v_cvt_f64_u32 v[10:11], s[sgprWorkGroup0]          // s73 = s[sgprWorkGroup0] / s77
v_mul_f64 v[8:9], v[8:9], v[10:11]                 // s73 = s[sgprWorkGroup0] / s77
v_cvt_u32_f64 v8, v[8:9]                           // s73 = s[sgprWorkGroup0] / s77
v_mul_lo_u32 v9, v8, s77                           // s73 = s[sgprWorkGroup0] / s77
v_sub_u32 v10, s[sgprWorkGroup0], v9               // s73 = s[sgprWorkGroup0] / s77
v_cmpx_ge_u32 exec, v10, s77                       // s73 = s[sgprWorkGroup0] / s77
v_add_u32 v8, v8, 1                                // s73 = s[sgprWorkGroup0] / s77
s_mov_b64 exec, -1                                 // Reset exec
v_mul_lo_u32 v9, v8, s77                           // s73 = s[sgprWorkGroup0] / s77
v_sub_u32 v10, s[sgprWorkGroup0], v9               // s73 = s[sgprWorkGroup0] / s77
v_readfirstlane_b32 s73, v8                        // quotient
v_readfirstlane_b32 s74, v10                       // remainder
s_mul_i32 s73, s73, s77
/* temp1 = (wg%CU_Count)//WGMXCC */
s_lshr_b32 s74, s74, s76
/* temp0 = temp0 + temp1 */
s_add_u32 s73, s73, s74
/* temp1 = (wg%WGMXCC) * ((WGs - (WGs//CU_Count) * CU_Count) if (wg > (WGs//CU_Count) * CU_Count) else CU_Count)//WGMXCC */
v_cvt_f64_u32 v[8:9], s77                          // s74 = s59 / s77
v_rcp_f64 v[8:9], v[8:9]                           // s74 = s59 / s77
v_cvt_f64_u32 v[10:11], s59                        // s74 = s59 / s77
v_mul_f64 v[8:9], v[8:9], v[10:11]                 // s74 = s59 / s77
v_cvt_u32_f64 v8, v[8:9]                           // s74 = s59 / s77
v_mul_lo_u32 v9, v8, s77                           // s74 = s59 / s77
v_sub_u32 v10, s59, v9                             // s74 = s59 / s77
v_cmpx_ge_u32 exec, v10, s77                       // s74 = s59 / s77
v_add_u32 v8, v8, 1                                // s74 = s59 / s77
s_mov_b64 exec, -1                                 // Reset exec
s_nop 1 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s74, v8                        // quotient
s_mul_i32 s74, s74, s77
s_sub_u32 s75, s59, s74
s_cmp_gt_u32 s[sgprWorkGroup0], s74
s_cselect_b32 s74, s75, s77
s_lshr_b32 s74, s74, s76
s_bfm_b32 s75, s76, 0
s_and_b32 s75, s[sgprWorkGroup0], s75
s_mul_i32 s74, s74, s75
/* WorkGroup0 = temp0 + temp1 */
s_add_u32 s[sgprWorkGroup0], s73, s74
label_skip_WGMXCC_StockFallback:  /// skip WGMXCC if no enough WGs to remap
s_cmp_eq_u32 s57, 3
s_cbranch_scc1 label_ArgType3_Routed_To_ArgType0_StockFallback
s_cmp_eq_u32 s57, 0
s_cbranch_scc0 label_MultiGemm_StockFallback
label_ArgType3_Routed_To_ArgType0_StockFallback:
s_lshr_b32 s[sgprNumWorkGroups0], s[sgprSizesFree+0], 5 // s[sgprNumWorkGroups0] = s[sgprSizesFree+0] / 32
s_and_b32 s58, 31, s[sgprSizesFree+0]              // s58 = s[sgprSizesFree+0] % 32
s_cmp_gt_u32 s58, 0                                // Check if remainder > 0
s_addc_u32 s[sgprNumWorkGroups0], s[sgprNumWorkGroups0], 0 // Increment if remainder > 0
s_lshr_b32 s[sgprNumWorkGroups1], s[sgprSizesFree+1], 6 // s[sgprNumWorkGroups1] = s[sgprSizesFree+1] / 64
s_and_b32 s58, 63, s[sgprSizesFree+1]              // s58 = s[sgprSizesFree+1] % 64
s_cmp_gt_u32 s58, 0                                // Check if remainder > 0
s_addc_u32 s[sgprNumWorkGroups1], s[sgprNumWorkGroups1], 0 // Increment if remainder > 0
s_waitcnt lgkmcnt(0)                               // wait for 132/0 bytes of kern args over preload
s_branch label_MultiGemmEnd_StockFallback
label_MultiGemm_StockFallback:

/* Check if custom structure pointer is null */
s_and_b32 s13, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s13, 2                                // ArgType == 2 ?
s_cbranch_scc1 label_IsExternalValid_StockFallback               // branch if ArgType == 2
s_mov_b32 s12, 212                                 // KernArgAddressOffset
s_mul_i32 s78, s56, 4
s_mov_b64 s[72:73], s[sgprKernArgAddress:sgprKernArgAddress+1]
s_branch label_IsExternalValidEnd_StockFallback
label_IsExternalValid_StockFallback:
s_mov_b32 s12, 284
s_mov_b32 s78, 0
s_mov_b64 s[72:73], s[sgprKernArgAddress:sgprKernArgAddress+1]
label_IsExternalValidEnd_StockFallback:
s_cmpk_eq_u32 s56, 1                               // if gemm_count is 1?
s_cbranch_scc1 label_GG_WaveSearch_OneGemm_StockFallback         // one gemm: the scalar path below

/* Grouped Gemm:: wave-parallel search, 64 gemms per chunk, 6 chunks per load */
s_waitcnt lgkmcnt(0)
v_and_b32 v32, 63, v[vgprSerial]                   // lane id
s_mov_b32 s11, 0                                   // first gemm of the load
s_mov_b32 s79, 0                                   // tiles before the chunk
label_GG_WaveSearch_Loop_StockFallback:
v_add_u32 v33, s11, v32                            // gemm index
v_cmp_gt_u32 s[74:75], s56, v33                    // index < gemm count
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, 0, v33, s[74:75]                // out-of-range lanes read gemm 0
v_mul_lo_u32 v33, v33, s12                         // gemm index * arg stride
v_add_u32 v33, s78, v33                            // + offset of the first gemm
global_load_dwordx4 v[8:11], v33, s[72:73]         // chunk 0: load M, N, B, K
s_add_u32 s76, s11, 64
s_cmp_ge_u32 s76, s56                              // chunk 1 past the last gemm?
s_cbranch_scc1 label_GG_WaveSearch_LoadsDone_StockFallback
v_add_u32 v33, s11, v32                            // gemm index
v_add_u32 v33, 64, v33
v_cmp_gt_u32 s[74:75], s56, v33                    // index < gemm count
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, 0, v33, s[74:75]                // out-of-range lanes read gemm 0
v_mul_lo_u32 v33, v33, s12                         // gemm index * arg stride
v_add_u32 v33, s78, v33                            // + offset of the first gemm
global_load_dwordx4 v[12:15], v33, s[72:73]        // chunk 1: load M, N, B, K
s_add_u32 s76, s11, 128
s_cmp_ge_u32 s76, s56                              // chunk 2 past the last gemm?
s_cbranch_scc1 label_GG_WaveSearch_LoadsDone_StockFallback
v_add_u32 v33, s11, v32                            // gemm index
v_add_u32 v33, 128, v33
v_cmp_gt_u32 s[74:75], s56, v33                    // index < gemm count
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, 0, v33, s[74:75]                // out-of-range lanes read gemm 0
v_mul_lo_u32 v33, v33, s12                         // gemm index * arg stride
v_add_u32 v33, s78, v33                            // + offset of the first gemm
global_load_dwordx4 v[16:19], v33, s[72:73]        // chunk 2: load M, N, B, K
s_add_u32 s76, s11, 192
s_cmp_ge_u32 s76, s56                              // chunk 3 past the last gemm?
s_cbranch_scc1 label_GG_WaveSearch_LoadsDone_StockFallback
v_add_u32 v33, s11, v32                            // gemm index
v_add_u32 v33, 192, v33
v_cmp_gt_u32 s[74:75], s56, v33                    // index < gemm count
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, 0, v33, s[74:75]                // out-of-range lanes read gemm 0
v_mul_lo_u32 v33, v33, s12                         // gemm index * arg stride
v_add_u32 v33, s78, v33                            // + offset of the first gemm
global_load_dwordx4 v[20:23], v33, s[72:73]        // chunk 3: load M, N, B, K
s_add_u32 s76, s11, 256
s_cmp_ge_u32 s76, s56                              // chunk 4 past the last gemm?
s_cbranch_scc1 label_GG_WaveSearch_LoadsDone_StockFallback
v_add_u32 v33, s11, v32                            // gemm index
v_add_u32 v33, 256, v33
v_cmp_gt_u32 s[74:75], s56, v33                    // index < gemm count
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, 0, v33, s[74:75]                // out-of-range lanes read gemm 0
v_mul_lo_u32 v33, v33, s12                         // gemm index * arg stride
v_add_u32 v33, s78, v33                            // + offset of the first gemm
global_load_dwordx4 v[24:27], v33, s[72:73]        // chunk 4: load M, N, B, K
s_add_u32 s76, s11, 320
s_cmp_ge_u32 s76, s56                              // chunk 5 past the last gemm?
s_cbranch_scc1 label_GG_WaveSearch_LoadsDone_StockFallback
v_add_u32 v33, s11, v32                            // gemm index
v_add_u32 v33, 320, v33
v_cmp_gt_u32 s[74:75], s56, v33                    // index < gemm count
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, 0, v33, s[74:75]                // out-of-range lanes read gemm 0
v_mul_lo_u32 v33, v33, s12                         // gemm index * arg stride
v_add_u32 v33, s78, v33                            // + offset of the first gemm
global_load_dwordx4 v[28:31], v33, s[72:73]        // chunk 5: load M, N, B, K
label_GG_WaveSearch_LoadsDone_StockFallback:
s_waitcnt vmcnt(0)
/* chunk 0 */
v_add_u32 v33, s11, v32                            // gemm index
v_cmp_gt_u32 s[74:75], s56, v33                    // index < gemm count
v_lshrrev_b32 v34, 5, v8
v_and_b32 v36, 31, v8
v_cmp_lt_u32 vcc, 0, v36
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v34, vcc, v34, 0, vcc                // ceil(size / MT)
v_lshrrev_b32 v36, 6, v9
v_and_b32 v33, 63, v9
v_cmp_lt_u32 vcc, 0, v33
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v36, vcc, v36, 0, vcc                // ceil(size / MT)
v_mul_lo_u32 v34, v34, v36
v_mul_lo_u32 v34, v34, v10                         // * batch
v_cndmask_b32 v34, 0, v34, s[74:75]                // out-of-range lanes own no tiles
/* inclusive scan within each row of 16 lanes */
v_mov_b32 v35, v34
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:1 bound_ctrl:0
v_add_u32 v35, v35, v36
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:2 bound_ctrl:0
v_add_u32 v35, v35, v36
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:4 bound_ctrl:0
v_add_u32 v35, v35, v36
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:8 bound_ctrl:0
v_add_u32 v35, v35, v36
s_nop 1
v_readlane_b32 s16, v35, 15                        // row 0 total
v_readlane_b32 s17, v35, 31                        // row 1 total
v_readlane_b32 s18, v35, 47                        // row 2 total
v_readlane_b32 s19, v35, 63                        // row 3 total
s_nop 4
s_add_u32 s16, s16, s79
s_add_u32 s17, s17, s16                            // tiles through row 1
s_add_u32 s18, s18, s17                            // tiles through row 2
s_add_u32 s19, s19, s18                            // tiles through row 3
v_mov_b32 v33, s79                                 // tiles before this lane's row
v_mov_b32 v36, s16
v_cmp_lt_u32 s[74:75], 15, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, v33, v36, s[74:75]
v_mov_b32 v36, s17
v_cmp_lt_u32 s[74:75], 31, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, v33, v36, s[74:75]
v_mov_b32 v36, s18
v_cmp_lt_u32 s[74:75], 47, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, v33, v36, s[74:75]
v_add_u32 v35, v35, v33                            // inclusive tile prefix
v_cmp_lt_u32 s[74:75], s[sgprWorkGroup0], v35      // wg < prefix
s_or_b32 s76, s74, s75
s_cbranch_scc1 label_GG_WaveSearch_Hit0_StockFallback
s_mov_b32 s79, s19
s_add_u32 s76, s11, 64
s_cmp_ge_u32 s76, s56                              // last chunk?
s_cbranch_scc1 label_GG_WaveSearch_Last0_StockFallback
/* chunk 1 */
v_add_u32 v33, s11, v32                            // gemm index
v_add_u32 v33, 64, v33
v_cmp_gt_u32 s[74:75], s56, v33                    // index < gemm count
v_lshrrev_b32 v34, 5, v12
v_and_b32 v36, 31, v12
v_cmp_lt_u32 vcc, 0, v36
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v34, vcc, v34, 0, vcc                // ceil(size / MT)
v_lshrrev_b32 v36, 6, v13
v_and_b32 v33, 63, v13
v_cmp_lt_u32 vcc, 0, v33
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v36, vcc, v36, 0, vcc                // ceil(size / MT)
v_mul_lo_u32 v34, v34, v36
v_mul_lo_u32 v34, v34, v14                         // * batch
v_cndmask_b32 v34, 0, v34, s[74:75]                // out-of-range lanes own no tiles
/* inclusive scan within each row of 16 lanes */
v_mov_b32 v35, v34
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:1 bound_ctrl:0
v_add_u32 v35, v35, v36
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:2 bound_ctrl:0
v_add_u32 v35, v35, v36
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:4 bound_ctrl:0
v_add_u32 v35, v35, v36
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:8 bound_ctrl:0
v_add_u32 v35, v35, v36
s_nop 1
v_readlane_b32 s16, v35, 15                        // row 0 total
v_readlane_b32 s17, v35, 31                        // row 1 total
v_readlane_b32 s18, v35, 47                        // row 2 total
v_readlane_b32 s19, v35, 63                        // row 3 total
s_nop 4
s_add_u32 s16, s16, s79
s_add_u32 s17, s17, s16                            // tiles through row 1
s_add_u32 s18, s18, s17                            // tiles through row 2
s_add_u32 s19, s19, s18                            // tiles through row 3
v_mov_b32 v33, s79                                 // tiles before this lane's row
v_mov_b32 v36, s16
v_cmp_lt_u32 s[74:75], 15, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, v33, v36, s[74:75]
v_mov_b32 v36, s17
v_cmp_lt_u32 s[74:75], 31, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, v33, v36, s[74:75]
v_mov_b32 v36, s18
v_cmp_lt_u32 s[74:75], 47, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, v33, v36, s[74:75]
v_add_u32 v35, v35, v33                            // inclusive tile prefix
v_cmp_lt_u32 s[74:75], s[sgprWorkGroup0], v35      // wg < prefix
s_or_b32 s76, s74, s75
s_cbranch_scc1 label_GG_WaveSearch_Hit1_StockFallback
s_mov_b32 s79, s19
s_add_u32 s76, s11, 128
s_cmp_ge_u32 s76, s56                              // last chunk?
s_cbranch_scc1 label_GG_WaveSearch_Last1_StockFallback
/* chunk 2 */
v_add_u32 v33, s11, v32                            // gemm index
v_add_u32 v33, 128, v33
v_cmp_gt_u32 s[74:75], s56, v33                    // index < gemm count
v_lshrrev_b32 v34, 5, v16
v_and_b32 v36, 31, v16
v_cmp_lt_u32 vcc, 0, v36
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v34, vcc, v34, 0, vcc                // ceil(size / MT)
v_lshrrev_b32 v36, 6, v17
v_and_b32 v33, 63, v17
v_cmp_lt_u32 vcc, 0, v33
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v36, vcc, v36, 0, vcc                // ceil(size / MT)
v_mul_lo_u32 v34, v34, v36
v_mul_lo_u32 v34, v34, v18                         // * batch
v_cndmask_b32 v34, 0, v34, s[74:75]                // out-of-range lanes own no tiles
/* inclusive scan within each row of 16 lanes */
v_mov_b32 v35, v34
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:1 bound_ctrl:0
v_add_u32 v35, v35, v36
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:2 bound_ctrl:0
v_add_u32 v35, v35, v36
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:4 bound_ctrl:0
v_add_u32 v35, v35, v36
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:8 bound_ctrl:0
v_add_u32 v35, v35, v36
s_nop 1
v_readlane_b32 s16, v35, 15                        // row 0 total
v_readlane_b32 s17, v35, 31                        // row 1 total
v_readlane_b32 s18, v35, 47                        // row 2 total
v_readlane_b32 s19, v35, 63                        // row 3 total
s_nop 4
s_add_u32 s16, s16, s79
s_add_u32 s17, s17, s16                            // tiles through row 1
s_add_u32 s18, s18, s17                            // tiles through row 2
s_add_u32 s19, s19, s18                            // tiles through row 3
v_mov_b32 v33, s79                                 // tiles before this lane's row
v_mov_b32 v36, s16
v_cmp_lt_u32 s[74:75], 15, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, v33, v36, s[74:75]
v_mov_b32 v36, s17
v_cmp_lt_u32 s[74:75], 31, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, v33, v36, s[74:75]
v_mov_b32 v36, s18
v_cmp_lt_u32 s[74:75], 47, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, v33, v36, s[74:75]
v_add_u32 v35, v35, v33                            // inclusive tile prefix
v_cmp_lt_u32 s[74:75], s[sgprWorkGroup0], v35      // wg < prefix
s_or_b32 s76, s74, s75
s_cbranch_scc1 label_GG_WaveSearch_Hit2_StockFallback
s_mov_b32 s79, s19
s_add_u32 s76, s11, 192
s_cmp_ge_u32 s76, s56                              // last chunk?
s_cbranch_scc1 label_GG_WaveSearch_Last2_StockFallback
/* chunk 3 */
v_add_u32 v33, s11, v32                            // gemm index
v_add_u32 v33, 192, v33
v_cmp_gt_u32 s[74:75], s56, v33                    // index < gemm count
v_lshrrev_b32 v34, 5, v20
v_and_b32 v36, 31, v20
v_cmp_lt_u32 vcc, 0, v36
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v34, vcc, v34, 0, vcc                // ceil(size / MT)
v_lshrrev_b32 v36, 6, v21
v_and_b32 v33, 63, v21
v_cmp_lt_u32 vcc, 0, v33
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v36, vcc, v36, 0, vcc                // ceil(size / MT)
v_mul_lo_u32 v34, v34, v36
v_mul_lo_u32 v34, v34, v22                         // * batch
v_cndmask_b32 v34, 0, v34, s[74:75]                // out-of-range lanes own no tiles
/* inclusive scan within each row of 16 lanes */
v_mov_b32 v35, v34
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:1 bound_ctrl:0
v_add_u32 v35, v35, v36
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:2 bound_ctrl:0
v_add_u32 v35, v35, v36
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:4 bound_ctrl:0
v_add_u32 v35, v35, v36
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:8 bound_ctrl:0
v_add_u32 v35, v35, v36
s_nop 1
v_readlane_b32 s16, v35, 15                        // row 0 total
v_readlane_b32 s17, v35, 31                        // row 1 total
v_readlane_b32 s18, v35, 47                        // row 2 total
v_readlane_b32 s19, v35, 63                        // row 3 total
s_nop 4
s_add_u32 s16, s16, s79
s_add_u32 s17, s17, s16                            // tiles through row 1
s_add_u32 s18, s18, s17                            // tiles through row 2
s_add_u32 s19, s19, s18                            // tiles through row 3
v_mov_b32 v33, s79                                 // tiles before this lane's row
v_mov_b32 v36, s16
v_cmp_lt_u32 s[74:75], 15, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, v33, v36, s[74:75]
v_mov_b32 v36, s17
v_cmp_lt_u32 s[74:75], 31, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, v33, v36, s[74:75]
v_mov_b32 v36, s18
v_cmp_lt_u32 s[74:75], 47, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, v33, v36, s[74:75]
v_add_u32 v35, v35, v33                            // inclusive tile prefix
v_cmp_lt_u32 s[74:75], s[sgprWorkGroup0], v35      // wg < prefix
s_or_b32 s76, s74, s75
s_cbranch_scc1 label_GG_WaveSearch_Hit3_StockFallback
s_mov_b32 s79, s19
s_add_u32 s76, s11, 256
s_cmp_ge_u32 s76, s56                              // last chunk?
s_cbranch_scc1 label_GG_WaveSearch_Last3_StockFallback
/* chunk 4 */
v_add_u32 v33, s11, v32                            // gemm index
v_add_u32 v33, 256, v33
v_cmp_gt_u32 s[74:75], s56, v33                    // index < gemm count
v_lshrrev_b32 v34, 5, v24
v_and_b32 v36, 31, v24
v_cmp_lt_u32 vcc, 0, v36
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v34, vcc, v34, 0, vcc                // ceil(size / MT)
v_lshrrev_b32 v36, 6, v25
v_and_b32 v33, 63, v25
v_cmp_lt_u32 vcc, 0, v33
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v36, vcc, v36, 0, vcc                // ceil(size / MT)
v_mul_lo_u32 v34, v34, v36
v_mul_lo_u32 v34, v34, v26                         // * batch
v_cndmask_b32 v34, 0, v34, s[74:75]                // out-of-range lanes own no tiles
/* inclusive scan within each row of 16 lanes */
v_mov_b32 v35, v34
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:1 bound_ctrl:0
v_add_u32 v35, v35, v36
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:2 bound_ctrl:0
v_add_u32 v35, v35, v36
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:4 bound_ctrl:0
v_add_u32 v35, v35, v36
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:8 bound_ctrl:0
v_add_u32 v35, v35, v36
s_nop 1
v_readlane_b32 s16, v35, 15                        // row 0 total
v_readlane_b32 s17, v35, 31                        // row 1 total
v_readlane_b32 s18, v35, 47                        // row 2 total
v_readlane_b32 s19, v35, 63                        // row 3 total
s_nop 4
s_add_u32 s16, s16, s79
s_add_u32 s17, s17, s16                            // tiles through row 1
s_add_u32 s18, s18, s17                            // tiles through row 2
s_add_u32 s19, s19, s18                            // tiles through row 3
v_mov_b32 v33, s79                                 // tiles before this lane's row
v_mov_b32 v36, s16
v_cmp_lt_u32 s[74:75], 15, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, v33, v36, s[74:75]
v_mov_b32 v36, s17
v_cmp_lt_u32 s[74:75], 31, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, v33, v36, s[74:75]
v_mov_b32 v36, s18
v_cmp_lt_u32 s[74:75], 47, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, v33, v36, s[74:75]
v_add_u32 v35, v35, v33                            // inclusive tile prefix
v_cmp_lt_u32 s[74:75], s[sgprWorkGroup0], v35      // wg < prefix
s_or_b32 s76, s74, s75
s_cbranch_scc1 label_GG_WaveSearch_Hit4_StockFallback
s_mov_b32 s79, s19
s_add_u32 s76, s11, 320
s_cmp_ge_u32 s76, s56                              // last chunk?
s_cbranch_scc1 label_GG_WaveSearch_Last4_StockFallback
/* chunk 5 */
v_add_u32 v33, s11, v32                            // gemm index
v_add_u32 v33, 320, v33
v_cmp_gt_u32 s[74:75], s56, v33                    // index < gemm count
v_lshrrev_b32 v34, 5, v28
v_and_b32 v36, 31, v28
v_cmp_lt_u32 vcc, 0, v36
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v34, vcc, v34, 0, vcc                // ceil(size / MT)
v_lshrrev_b32 v36, 6, v29
v_and_b32 v33, 63, v29
v_cmp_lt_u32 vcc, 0, v33
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v36, vcc, v36, 0, vcc                // ceil(size / MT)
v_mul_lo_u32 v34, v34, v36
v_mul_lo_u32 v34, v34, v30                         // * batch
v_cndmask_b32 v34, 0, v34, s[74:75]                // out-of-range lanes own no tiles
/* inclusive scan within each row of 16 lanes */
v_mov_b32 v35, v34
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:1 bound_ctrl:0
v_add_u32 v35, v35, v36
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:2 bound_ctrl:0
v_add_u32 v35, v35, v36
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:4 bound_ctrl:0
v_add_u32 v35, v35, v36
v_mov_b32 v36, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v36, v35 row_shr:8 bound_ctrl:0
v_add_u32 v35, v35, v36
s_nop 1
v_readlane_b32 s16, v35, 15                        // row 0 total
v_readlane_b32 s17, v35, 31                        // row 1 total
v_readlane_b32 s18, v35, 47                        // row 2 total
v_readlane_b32 s19, v35, 63                        // row 3 total
s_nop 4
s_add_u32 s16, s16, s79
s_add_u32 s17, s17, s16                            // tiles through row 1
s_add_u32 s18, s18, s17                            // tiles through row 2
s_add_u32 s19, s19, s18                            // tiles through row 3
v_mov_b32 v33, s79                                 // tiles before this lane's row
v_mov_b32 v36, s16
v_cmp_lt_u32 s[74:75], 15, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, v33, v36, s[74:75]
v_mov_b32 v36, s17
v_cmp_lt_u32 s[74:75], 31, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, v33, v36, s[74:75]
v_mov_b32 v36, s18
v_cmp_lt_u32 s[74:75], 47, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v33, v33, v36, s[74:75]
v_add_u32 v35, v35, v33                            // inclusive tile prefix
v_cmp_lt_u32 s[74:75], s[sgprWorkGroup0], v35      // wg < prefix
s_or_b32 s76, s74, s75
s_cbranch_scc1 label_GG_WaveSearch_Hit5_StockFallback
s_mov_b32 s79, s19
s_add_u32 s76, s11, 384
s_cmp_ge_u32 s76, s56                              // last chunk?
s_cbranch_scc1 label_GG_WaveSearch_Last5_StockFallback
s_add_u32 s11, s11, 384
s_branch label_GG_WaveSearch_Loop_StockFallback
label_GG_WaveSearch_Last0_StockFallback:
s_sub_u32 s77, s56, 1
s_sub_u32 s77, s77, s11                            // past the last tile: last gemm
s_branch label_GG_WaveSearch_Select0_StockFallback
label_GG_WaveSearch_Hit0_StockFallback:
s_ff1_i32_b32 s76, s75                             // ff1(cmp_hi)
s_add_u32 s76, s76, 32
s_ff1_i32_b32 s77, s74                             // ff1(cmp_lo)
s_cmp_eq_i32 s77, -1
s_cselect_b32 s77, s76, s77
label_GG_WaveSearch_Select0_StockFallback:
v_readlane_b32 s16, v8, s77
v_readlane_b32 s17, v9, s77
v_readlane_b32 s18, v10, s77
v_readlane_b32 s19, v11, s77
v_readlane_b32 s76, v34, s77                       // tiles of the gemm
v_readlane_b32 s79, v35, s77                       // inclusive tile prefix
s_add_u32 s11, s11, s77
s_add_u32 s11, s11, 1                              // gemm index + 1
s_nop 4
s_branch label_FOUND_StockFallback
label_GG_WaveSearch_Last1_StockFallback:
s_sub_u32 s77, s56, 65
s_sub_u32 s77, s77, s11                            // past the last tile: last gemm
s_branch label_GG_WaveSearch_Select1_StockFallback
label_GG_WaveSearch_Hit1_StockFallback:
s_ff1_i32_b32 s76, s75                             // ff1(cmp_hi)
s_add_u32 s76, s76, 32
s_ff1_i32_b32 s77, s74                             // ff1(cmp_lo)
s_cmp_eq_i32 s77, -1
s_cselect_b32 s77, s76, s77
label_GG_WaveSearch_Select1_StockFallback:
v_readlane_b32 s16, v12, s77
v_readlane_b32 s17, v13, s77
v_readlane_b32 s18, v14, s77
v_readlane_b32 s19, v15, s77
v_readlane_b32 s76, v34, s77                       // tiles of the gemm
v_readlane_b32 s79, v35, s77                       // inclusive tile prefix
s_add_u32 s11, s11, s77
s_add_u32 s11, s11, 65                             // gemm index + 1
s_nop 4
s_branch label_FOUND_StockFallback
label_GG_WaveSearch_Last2_StockFallback:
s_sub_u32 s77, s56, 129
s_sub_u32 s77, s77, s11                            // past the last tile: last gemm
s_branch label_GG_WaveSearch_Select2_StockFallback
label_GG_WaveSearch_Hit2_StockFallback:
s_ff1_i32_b32 s76, s75                             // ff1(cmp_hi)
s_add_u32 s76, s76, 32
s_ff1_i32_b32 s77, s74                             // ff1(cmp_lo)
s_cmp_eq_i32 s77, -1
s_cselect_b32 s77, s76, s77
label_GG_WaveSearch_Select2_StockFallback:
v_readlane_b32 s16, v16, s77
v_readlane_b32 s17, v17, s77
v_readlane_b32 s18, v18, s77
v_readlane_b32 s19, v19, s77
v_readlane_b32 s76, v34, s77                       // tiles of the gemm
v_readlane_b32 s79, v35, s77                       // inclusive tile prefix
s_add_u32 s11, s11, s77
s_add_u32 s11, s11, 129                            // gemm index + 1
s_nop 4
s_branch label_FOUND_StockFallback
label_GG_WaveSearch_Last3_StockFallback:
s_sub_u32 s77, s56, 193
s_sub_u32 s77, s77, s11                            // past the last tile: last gemm
s_branch label_GG_WaveSearch_Select3_StockFallback
label_GG_WaveSearch_Hit3_StockFallback:
s_ff1_i32_b32 s76, s75                             // ff1(cmp_hi)
s_add_u32 s76, s76, 32
s_ff1_i32_b32 s77, s74                             // ff1(cmp_lo)
s_cmp_eq_i32 s77, -1
s_cselect_b32 s77, s76, s77
label_GG_WaveSearch_Select3_StockFallback:
v_readlane_b32 s16, v20, s77
v_readlane_b32 s17, v21, s77
v_readlane_b32 s18, v22, s77
v_readlane_b32 s19, v23, s77
v_readlane_b32 s76, v34, s77                       // tiles of the gemm
v_readlane_b32 s79, v35, s77                       // inclusive tile prefix
s_add_u32 s11, s11, s77
s_add_u32 s11, s11, 193                            // gemm index + 1
s_nop 4
s_branch label_FOUND_StockFallback
label_GG_WaveSearch_Last4_StockFallback:
s_sub_u32 s77, s56, 257
s_sub_u32 s77, s77, s11                            // past the last tile: last gemm
s_branch label_GG_WaveSearch_Select4_StockFallback
label_GG_WaveSearch_Hit4_StockFallback:
s_ff1_i32_b32 s76, s75                             // ff1(cmp_hi)
s_add_u32 s76, s76, 32
s_ff1_i32_b32 s77, s74                             // ff1(cmp_lo)
s_cmp_eq_i32 s77, -1
s_cselect_b32 s77, s76, s77
label_GG_WaveSearch_Select4_StockFallback:
v_readlane_b32 s16, v24, s77
v_readlane_b32 s17, v25, s77
v_readlane_b32 s18, v26, s77
v_readlane_b32 s19, v27, s77
v_readlane_b32 s76, v34, s77                       // tiles of the gemm
v_readlane_b32 s79, v35, s77                       // inclusive tile prefix
s_add_u32 s11, s11, s77
s_add_u32 s11, s11, 257                            // gemm index + 1
s_nop 4
s_branch label_FOUND_StockFallback
label_GG_WaveSearch_Last5_StockFallback:
s_sub_u32 s77, s56, 321
s_sub_u32 s77, s77, s11                            // past the last tile: last gemm
s_branch label_GG_WaveSearch_Select5_StockFallback
label_GG_WaveSearch_Hit5_StockFallback:
s_ff1_i32_b32 s76, s75                             // ff1(cmp_hi)
s_add_u32 s76, s76, 32
s_ff1_i32_b32 s77, s74                             // ff1(cmp_lo)
s_cmp_eq_i32 s77, -1
s_cselect_b32 s77, s76, s77
label_GG_WaveSearch_Select5_StockFallback:
v_readlane_b32 s16, v28, s77
v_readlane_b32 s17, v29, s77
v_readlane_b32 s18, v30, s77
v_readlane_b32 s19, v31, s77
v_readlane_b32 s76, v34, s77                       // tiles of the gemm
v_readlane_b32 s79, v35, s77                       // inclusive tile prefix
s_add_u32 s11, s11, s77
s_add_u32 s11, s11, 321                            // gemm index + 1
s_nop 4
s_branch label_FOUND_StockFallback
label_GG_WaveSearch_OneGemm_StockFallback:

/* Grouped Gemm:: prefetch 1 arg load */
s_mov_b32 s11, 1
s_mov_b32 s79, 0
s_load_dwordx4 s[16:19], s[72:73], s78

/* Grouped Gemm:: noLoadLoop */
label_wgTable_noLoadLoop_StockFallback:
s_waitcnt lgkmcnt(0)
s_lshr_b32 s76, s16, 5                             // s76 = s16 / 32
s_and_b32 s74, 31, s16                             // s74 = s16 % 32
s_addc_u32 s76, s76, 0
s_lshr_b32 s77, s17, 6                             // s77 = s17 / 64
s_and_b32 s74, 63, s17                             // s74 = s17 % 64
s_addc_u32 s77, s77, 0
s_mul_i32 s76, s76, s77
s_mul_i32 s76, s76, s18
s_add_u32 s79, s79, s76

/* Grouped Gemm:: gemmIndex found */
label_FOUND_StockFallback:
s_sub_u32 s73, s11, 1
s_sub_u32 s72, s79, s76
s_sub_u32 s[sgprWorkGroup0], s[sgprWorkGroup0], s72
/* Check if custom structure pointer is null */
s_and_b32 s13, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s13, 2                                // ArgType == 2 ?
s_cbranch_scc1 label_LoadExternalStruct_StockFallback            // branch if ArgType == 2

/* Grouped Gemm: offset argument address to gemm */
/* Grouped Gemm: offset address from wg_table_start to args_start */
s_lshl2_add_u32 s[sgprKernArgAddress], s56, s[sgprKernArgAddress]
s_addc_u32 s[sgprKernArgAddress+1], s[sgprKernArgAddress+1], 0
/* Grouped Gemm: offset address from args_start to gemm_start */
s_mul_i32 s73, s73, 212                            // KernArgAddressOffset
s_add_u32 s[sgprKernArgAddress], s[sgprKernArgAddress], s73
s_addc_u32 s[sgprKernArgAddress+1], s[sgprKernArgAddress+1], 0

/* Load Kernel Args */
s_load_dwordx16 s[20:35], s[sgprKernArgAddress:sgprKernArgAddress+1], 16 // 16
s_load_dwordx16 s[36:51], s[sgprKernArgAddress:sgprKernArgAddress+1], 80 // 80
s_load_dwordx4 s[52:55], s[sgprKernArgAddress:sgprKernArgAddress+1], 144 // 144
s_branch label_LoadExternalStructEnd_StockFallback
label_LoadExternalStruct_StockFallback:
/* Grouped Gemm: offset address from args_start to gemm_start */
s_mul_i32 s73, s73, 284
s_add_u32 s[sgprKernArgAddress], s[sgprKernArgAddress], s73
s_addc_u32 s[sgprKernArgAddress+1], s[sgprKernArgAddress+1], 0
s_load_dwordx2 s[sgprAddressD:sgprAddressD+1], s[sgprKernArgAddress:sgprKernArgAddress+1], 0x10
s_load_dwordx2 s[sgprAddressC:sgprAddressC+1], s[sgprKernArgAddress:sgprKernArgAddress+1], 0x18
s_load_dwordx2 s[sgprAddressA:sgprAddressA+1], s[sgprKernArgAddress:sgprKernArgAddress+1], 0x20
s_load_dwordx2 s[sgprAddressMXSA:sgprAddressMXSA+1], s[sgprKernArgAddress:sgprKernArgAddress+1], 0x28
s_load_dwordx2 s[sgprAddressB:sgprAddressB+1], s[sgprKernArgAddress:sgprKernArgAddress+1], 0x30
s_load_dwordx2 s[sgprAddressMXSB:sgprAddressMXSB+1], s[sgprKernArgAddress:sgprKernArgAddress+1], 0x38
s_load_dwordx2 s[sgprStridesD:sgprStridesD+1], s[sgprKernArgAddress:sgprKernArgAddress+1], 0x40
s_load_dwordx2 s[sgprStridesC:sgprStridesC+1], s[sgprKernArgAddress:sgprKernArgAddress+1], 0x48
s_load_dwordx2 s[sgprStridesA:sgprStridesA+1], s[sgprKernArgAddress:sgprKernArgAddress+1], 0x50
s_load_dwordx2 s[sgprStridesMXSA:sgprStridesMXSA+1], s[sgprKernArgAddress:sgprKernArgAddress+1], 0x58
s_load_dwordx2 s[sgprStridesB:sgprStridesB+1], s[sgprKernArgAddress:sgprKernArgAddress+1], 0x60
s_load_dwordx2 s[sgprStridesMXSB:sgprStridesMXSB+1], s[sgprKernArgAddress:sgprKernArgAddress+1], 0x68
s_load_dword s[sgprAlpha], s[sgprKernArgAddress:sgprKernArgAddress+1], 0x70
// Read Beta
s_load_dword s45, s[sgprKernArgAddress:sgprKernArgAddress+1], 168 // 168
label_LoadExternalStructEnd_StockFallback:
s_lshr_b32 s[sgprNumWorkGroups0], s[sgprSizesFree+0], 5 // s[sgprNumWorkGroups0] = s[sgprSizesFree+0] / 32
s_and_b32 s58, 31, s[sgprSizesFree+0]              // s58 = s[sgprSizesFree+0] % 32
s_cmp_gt_u32 s58, 0                                // Check if remainder > 0
s_addc_u32 s[sgprNumWorkGroups0], s[sgprNumWorkGroups0], 0 // Increment if remainder > 0
s_lshr_b32 s[sgprNumWorkGroups1], s[sgprSizesFree+1], 6 // s[sgprNumWorkGroups1] = s[sgprSizesFree+1] / 64
s_and_b32 s58, 63, s[sgprSizesFree+1]              // s58 = s[sgprSizesFree+1] % 64
s_cmp_gt_u32 s58, 0                                // Check if remainder > 0
s_addc_u32 s[sgprNumWorkGroups1], s[sgprNumWorkGroups1], 0 // Increment if remainder > 0
s_waitcnt lgkmcnt(0)                               // wait for 132/0 bytes of kern args over preload

/* Early stop if N(SizeFreeJ) == 0 */
s_cmp_eq_u32 s[sgprSizeJ], 0
s_cbranch_scc0 label_NoEarlyStop_N0_StockFallback
label_EarlyStop_if_N_is_0_StockFallback:
s_endpgm
label_NoEarlyStop_N0_StockFallback:

label_MultiGemmEnd_StockFallback:
v_mov_b32 v1, s[sgprItersPerTile]                  // Save ItersPerTile to VGPR v1
v_mov_b32 v2, s[sgprMagicNumberItersPerTile]       // Save MagicNumberItersPerTile to VGPR v2
v_mov_b32 v3, s[sgprMagicShiftItersPerTile]        // Save MagicShiftItersPerTile to VGPR v3
v_mov_b32 v4, s[sgprSKItersPerWG]                  // Save SKItersPerWG to VGPR v4
v_mov_b32 v5, s[sgprskGrid]                        // Save skGrid to VGPR v5
v_mov_b32 v6, s[sgprskTiles]                       // Save skTiles to VGPR v6
.set sgprItersPerTile, UNDEF
.set sgprMagicNumberItersPerTile, UNDEF
.set sgprMagicShiftItersPerTile, UNDEF
.set sgprSKItersPerWG, UNDEF
.set sgprskGrid, UNDEF
.set sgprskTiles, UNDEF
.set sgprSrdA, 40
.set sgprSrdB, 72
.set sgprSrdMXSA, 76
.set sgprSrdMXSB, 80

/* Short circuit condition if Alpha == 0, then sumDims=0 */
v_cmp_eq_f32 vcc, s[sgprAlpha], 0.0                // s[Alpha] == 0.0f ?
s_cbranch_vccz label_AlphaNonZero_StockFallback                  // branch if s[Alpha] != 0
s_mov_b32 s[sgprSizesSum+0], 0                     // Set summation dim=0 if Alpha == 0
label_AlphaNonZero_StockFallback:
v_mov_b32 v7, s[sgprWorkGroup0]                    // Save mapped persistent rank to VGPR
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_SK_SplitInit_StockFallback                  // Jump to single kernel init
v_readfirstlane_b32 s15, v6
v_readfirstlane_b32 s38, v7
s_nop 0 // hazscan: valu-sgpr-valu
v_cvt_f32_u32 v8, s15                              // TileIdx = SKIdx // WGsPerTile, PartialIdx = SKIdx % WGsPerTile
v_rcp_iflag_f32 v8, v8                             // TileIdx = SKIdx // WGsPerTile, PartialIdx = SKIdx % WGsPerTile
v_mov_b32 v9, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v8, v9, v8                               // 2^32 / divisor
v_cvt_u32_f32 v8, v8                               // TileIdx = SKIdx // WGsPerTile, PartialIdx = SKIdx % WGsPerTile
v_mul_lo_u32 v9, v8, s15                           // refine 2^32 / divisor
v_sub_u32 v9, 0, v9                                // refine 2^32 / divisor
v_mul_hi_u32 v9, v8, v9                            // refine 2^32 / divisor
v_add_u32 v8, v8, v9                               // refine 2^32 / divisor
v_mul_hi_u32 v8, s38, v8                           // TileIdx = SKIdx // WGsPerTile, PartialIdx = SKIdx % WGsPerTile
v_mul_lo_u32 v9, v8, s15                           // TileIdx = SKIdx // WGsPerTile, PartialIdx = SKIdx % WGsPerTile
v_sub_u32 v9, s38, v9                              // TileIdx = SKIdx // WGsPerTile, PartialIdx = SKIdx % WGsPerTile
v_cmpx_ge_u32 exec, v9, s15                        // remainder >= divisor?
v_add_u32 v8, 1, v8                                // quotient + 1
v_sub_u32 v9, v9, s15                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v9, s15                        // remainder >= divisor?
v_add_u32 v8, 1, v8                                // quotient + 1
v_sub_u32 v9, v9, s15                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s13, v8                        // quotient
v_readfirstlane_b32 s14, v9                        // remainder
v_readfirstlane_b32 s39, v4
v_readfirstlane_b32 s40, v1
s_mul_i32 s38, s15, s39
s_sub_u32 s38, s40, s38                            // extraIters = itersPerTile - SkSplit * skItersPerWG
s_mul_i32 s[sgprPersistentIteration], s14, s39     // StreamK starting iteration (case: after extra iters)
s_cmp_lt_u32 s14, s38                              // Check if WG gets an extra iteration
s_cbranch_scc1 label_SK_HasExtra_StockFallback                   // Has extra iter
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s38 // This WG does not have an extra iteration
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIteration], s39 // StreamK ending iteration (case: after extra iters)
s_branch label_SK_DoneExtra_StockFallback                        // Done init for parallel reduction
label_SK_HasExtra_StockFallback:
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s14 // This WG has an extra iteration
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIteration], s39 // StreamK ending iteration (case: after extra iters)
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], 1 // StreamK ending iteration (case: after extra iters)
label_SK_DoneExtra_StockFallback:
s_mul_i32 s13, s13, s40                            // Tile offset = tilesIdx * itersPerTile
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s13 // Offset to correct tile
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], s13 // Offset to correct tile
s_mov_b32 s[sgprSkPartialIdx], s14                 // Save partial idx for SrdD calculation
s_branch label_SK_InitDone_StockFallback                         // Done init for parallel reduction
label_SK_SplitInit_StockFallback:
v_readfirstlane_b32 s13, v7
v_readfirstlane_b32 s14, v1
s_mul_i32 s[sgprPersistentIteration], s13, s14     // DP starting iteration (case: DP work to do)
s_mul_i32 s13, s[sgprNumWorkGroups0], s[sgprNumWorkGroups1] // totalTiles = nwg0 * nwg1
s_mul_i32 s13, s13, s[sgprSizesFree+2]             // totalTiles *= batch dim 0
v_readfirstlane_b32 s15, v1
s_mul_i32 s13, s13, s15                            // totalIters = totalTiles * itersPerTile
s_mov_b32 s[sgprPersistentIterationEnd], s13       // DP ending iteration (case: only DP work to do)
v_readfirstlane_b32 s15, v6
s_mul_i32 s13, s15, s14                            // Total SK iters
s_cmp_lt_u32 s13, s[sgprPersistentIterationEnd]    // Check if there are DP tiles to do
s_cbranch_scc1 label_SK_InitDone_StockFallback                   // Done init
v_readfirstlane_b32 s13, v6
v_readfirstlane_b32 s38, v1
s_mul_i32 s13, s13, s38
v_readfirstlane_b32 s14, v4
v_readfirstlane_b32 s38, v5
s_mul_i32 s14, s14, s38
s_sub_u32 s13, s13, s14                            // skTiles * ItersPerTile - SKItersPerWG * skGrid
v_readfirstlane_b32 s38, v3                        // USO: read MagicShiftItersPerTile from VGPR cache
s_bitcmp1_b32 s38, 29                              // USO on? (bit 29 of MagicShiftItersPerTile); off -> historical global first-E mapping
s_cbranch_scc0 label_SK_GlobalExtraIters_StockFallback           // USO off -> historical global mapping
v_readfirstlane_b32 s38, v6
v_readfirstlane_b32 s39, v5
s_cmp_eq_u32 s38, 0                                // skTiles == 0?
s_cbranch_scc1 label_SK_AssignNoTiles_StockFallback              // no SK tiles -> global mapping
v_cvt_f32_u32 v8, s38                              // F = skGrid / skTiles, rem = skGrid % skTiles
v_rcp_iflag_f32 v8, v8                             // F = skGrid / skTiles, rem = skGrid % skTiles
v_mov_b32 v9, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v8, v9, v8                               // 2^32 / divisor
v_cvt_u32_f32 v8, v8                               // F = skGrid / skTiles, rem = skGrid % skTiles
v_mul_lo_u32 v9, v8, s38                           // refine 2^32 / divisor
v_sub_u32 v9, 0, v9                                // refine 2^32 / divisor
v_mul_hi_u32 v9, v8, v9                            // refine 2^32 / divisor
v_add_u32 v8, v8, v9                               // refine 2^32 / divisor
v_mul_hi_u32 v8, s39, v8                           // F = skGrid / skTiles, rem = skGrid % skTiles
v_mul_lo_u32 v9, v8, s38                           // F = skGrid / skTiles, rem = skGrid % skTiles
v_sub_u32 v9, s39, v9                              // F = skGrid / skTiles, rem = skGrid % skTiles
v_cmpx_ge_u32 exec, v9, s38                        // remainder >= divisor?
v_add_u32 v8, 1, v8                                // quotient + 1
v_sub_u32 v9, v9, s38                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v9, s38                        // remainder >= divisor?
v_add_u32 v8, 1, v8                                // quotient + 1
v_sub_u32 v9, v9, s38                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s14, v8                        // quotient
v_readfirstlane_b32 s15, v9                        // remainder
s_cmp_eq_u32 s15, 0                                // skGrid % skTiles == 0?
s_cbranch_scc1 label_SK_PerTileExtraIters_StockFallback          // all-partial -> per-tile extras
s_branch label_SK_GlobalExtraIters_StockFallback                 // ragged -> global mapping
label_SK_AssignNoTiles_StockFallback:
label_SK_GlobalExtraIters_StockFallback:
v_readfirstlane_b32 s38, v7
v_readfirstlane_b32 s14, v4
s_mul_i32 s[sgprPersistentIteration], s38, s14     // StreamK starting iteration (case: after extra iters)
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s13 // Add extra iters
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIteration], s14 // StreamK ending iteration (case: after extra iters)
s_add_u32 s15, s14, 1                              // Spread out extra iterations
s_mul_i32 s14, s38, s15                            // StreamK starting iteration (case: before extra iters)
s_add_u32 s15, s14, s15                            // StreamK ending iteration (case: before extra iters)
s_cmp_lt_u32 s38, s13                              // Check if lane gets an extra iteration
s_cselect_b32 s[sgprPersistentIteration], s14, s[sgprPersistentIteration] // Set start iter
s_cselect_b32 s[sgprPersistentIterationEnd], s15, s[sgprPersistentIterationEnd] // Set end iter
s_branch label_SK_AssignItersDone_StockFallback                  // skip per-tile path
label_SK_PerTileExtraIters_StockFallback:
s_mov_b32 s13, s14                                 // F = skGrid / skTiles
v_readfirstlane_b32 s38, v4
s_mov_b32 s[sgprPersistentIterationEnd], s38       // park W
v_readfirstlane_b32 s38, v7
v_cvt_f32_u32 v8, s13                              // q = w/F, s = w%F
v_rcp_iflag_f32 v8, v8                             // q = w/F, s = w%F
v_mov_b32 v9, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v8, v9, v8                               // 2^32 / divisor
v_cvt_u32_f32 v8, v8                               // q = w/F, s = w%F
v_mul_lo_u32 v9, v8, s13                           // refine 2^32 / divisor
v_sub_u32 v9, 0, v9                                // refine 2^32 / divisor
v_mul_hi_u32 v9, v8, v9                            // refine 2^32 / divisor
v_add_u32 v8, v8, v9                               // refine 2^32 / divisor
v_mul_hi_u32 v8, s38, v8                           // q = w/F, s = w%F
v_mul_lo_u32 v9, v8, s13                           // q = w/F, s = w%F
v_sub_u32 v9, s38, v9                              // q = w/F, s = w%F
v_cmpx_ge_u32 exec, v9, s13                        // remainder >= divisor?
v_add_u32 v8, 1, v8                                // quotient + 1
v_sub_u32 v9, v9, s13                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v9, s13                        // remainder >= divisor?
v_add_u32 v8, 1, v8                                // quotient + 1
v_sub_u32 v9, v9, s13                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s14, v8                        // quotient
v_readfirstlane_b32 s15, v9                        // remainder
v_readfirstlane_b32 s38, v1
s_mul_i32 s[sgprPersistentIteration], s14, s38     // q * ItersPerTile
s_mul_i32 s14, s15, s[sgprPersistentIterationEnd]  // s * SKItersPerWG
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s14 // q*I + s*W
s_mul_i32 s14, s13, s[sgprPersistentIterationEnd]  // F * SKItersPerWG
s_sub_u32 s14, s38, s14                            // remI = ItersPerTile - F*SKItersPerWG
s_min_u32 s13, s15, s14                            // min(s, remI)
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s13 // start = q*I + s*W + min(s, remI)
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIteration], s[sgprPersistentIterationEnd] // start + SKItersPerWG
s_cmp_lt_u32 s15, s14                              // s < remI?
s_cselect_b32 s13, 1, 0                            // extra iter within tile
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], s13 // end = start + W + (s < remI)
label_SK_AssignItersDone_StockFallback:
v_readfirstlane_b32 s14, v6
v_readfirstlane_b32 s15, v1
s_mul_i32 s13, s14, s15                            // Total SK iters
s_min_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], s13 // Cap ending iter at total SK iters
label_SK_InitDone_StockFallback:
s_mul_i32 s13, s[sgprNumWorkGroups0], s[sgprNumWorkGroups1] // totalTiles = nwg0 * nwg1
s_mul_i32 s13, s13, s[sgprSizesFree+2]             // totalTiles *= batch dim 0
v_readfirstlane_b32 s14, v1
s_mul_i32 s13, s13, s14                            // totalIters = totalTiles * itersPerTile
s_cmp_lt_u32 s[sgprPersistentIteration], s13       // Make sure there's work to do
s_cbranch_scc1 label_NoBranch_0_StockFallback                    // Only branch on scc0
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s40, label_KernelEnd_StockFallback, 4                  // target branch offset
s_add_u32 s38, s38, s40                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_setpc_b64 s[38:39]                               // branch to label_KernelEnd_StockFallback
label_NoBranch_0_StockFallback:
// MXSA group span = roundUp(ceil(K/32), 8) * 32
s_add_u32 s[sgprStridesMXSA], s[sgprSizesSum], 31  // K + 32 - 1
s_lshr_b32 s[sgprStridesMXSA], s[sgprStridesMXSA], 5 // ceil(K/32) = K blocks
s_add_u32 s[sgprStridesMXSA], s[sgprStridesMXSA], 7 // + 8 - 1
s_lshr_b32 s[sgprStridesMXSA], s[sgprStridesMXSA], 3 // roundUp(K blocks, 8) / 8
s_lshl_b32 s[sgprStridesMXSA], s[sgprStridesMXSA], 8 // * 8 blocks * 32 bytes
// MXSB group span = roundUp(ceil(K/32), 8) * 32
s_add_u32 s[sgprStridesMXSB], s[sgprSizesSum], 31  // K + 32 - 1
s_lshr_b32 s[sgprStridesMXSB], s[sgprStridesMXSB], 5 // ceil(K/32) = K blocks
s_add_u32 s[sgprStridesMXSB], s[sgprStridesMXSB], 7 // + 8 - 1
s_lshr_b32 s[sgprStridesMXSB], s[sgprStridesMXSB], 3 // roundUp(K blocks, 8) / 8
s_lshl_b32 s[sgprStridesMXSB], s[sgprStridesMXSB], 8 // * 8 blocks * 32 bytes

/******************************************/
/* Persistent Loop Start                  */
/******************************************/
label_PersistentLoopStart_StockFallback:
/* Number of subtiles for A: 0 */
/* Number of subtiles for B: 0 */

/******************************************/
/* Begin setupNewTile                     */
/******************************************/

/* global read addresses: work-group */
/* graWorkGroup mapping */
/* REMOVE WHEN IMPLEMNTED: Placeholder for subtile based LR offset reset code */
// 
// 
// 
// 
// 
// 
// 
// 
/* StreamK calculate tile idx and map to WG */
v_readfirstlane_b32 s13, v2
v_readfirstlane_b32 s14, v3
s_mul_hi_u32 s39, s[sgprPersistentIteration], s13  // s_magic mul, div alg 2
s_lshr_b32 s40, s14, 31                            // tmpS = extract abit
s_mul_i32 s38, s[sgprPersistentIteration], s40     // s_magic mul, div alg 2
s_add_u32 s38, s38, s39
s_and_b32 s40, s14, 2147483647                     // tmpS = remove abit to final shift
s_lshr_b32 s38, s38, s40                           // sMagicDiv Alg 2
v_readfirstlane_b32 s13, v1
s_mul_i32 s39, s38, s13                            // Tile start iteration
s_add_u32 s40, s39, s13                            // Tile end iteration
s_sub_u32 s[sgprStreamKLocalStart], s[sgprPersistentIteration], s39 // Local iteration start
s_min_u32 s[sgprStreamKLocalEnd], s[sgprPersistentIterationEnd], s40 // 1. (Local) iteration end (SK tile)
s_sub_u32 s[sgprStreamKLocalEnd], s[sgprStreamKLocalEnd], s39 // 2. Local iteration end (SK tile)
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_SK_SplitUpdate_StockFallback                // Jump to single kernel update
s_mov_b32 s39, s[sgprPersistentIterationEnd]       // Parallel reduction, work contained to single partial tile
s_branch label_SK_UpdateDone_StockFallback                       // Done update for parallel reduction
label_SK_SplitUpdate_StockFallback:
s_mul_i32 s41, s[sgprNumWorkGroups0], s[sgprNumWorkGroups1] // totalTiles = nwg0 * nwg1
s_mul_i32 s41, s41, s[sgprSizesFree+2]             // totalTiles *= batch dim 0
v_readfirstlane_b32 s13, v6
s_sub_u32 s41, s41, s13                            // dpTiles = totalTiles - skTiles
v_readfirstlane_b32 s13, v1
v_readfirstlane_b32 s14, v5
s_mul_i32 s41, s41, s13                            // dpSectionSize = dpTiles * ItersPerTile
s_mul_i32 s39, s14, s13                            // DP iterations shift
s_add_u32 s39, s39, s[sgprPersistentIteration]     // Add DP shift
s_cmp_lt_u32 s39, s41                              // Check if still in DP section
s_cbranch_scc1 label_SK_UpdateDone_StockFallback                 // Done update
s_mov_b32 s39, s40                                 // SK iterations shift
s_cmp_le_u32 s41, s[sgprPersistentIteration]       // Check if continuing in SK section
s_cbranch_scc1 label_SK_UpdateDone_StockFallback                 // Done update
s_mov_b32 s14, s41                                 // park dpSectionSize
s_mov_b32 s15, s38                                 // park current tile idx
v_readfirstlane_b32 s13, v6
v_readfirstlane_b32 s40, v1
s_mul_i32 s13, s13, s40
v_readfirstlane_b32 s38, v4
v_readfirstlane_b32 s40, v5
s_mul_i32 s38, s38, s40
s_sub_u32 s13, s13, s38                            // skTiles * ItersPerTile - SKItersPerWG * skGrid
v_readfirstlane_b32 s40, v3                        // USO: read MagicShiftItersPerTile from VGPR cache
s_bitcmp1_b32 s40, 29                              // USO on? (bit 29 of MagicShiftItersPerTile); off -> historical global first-E mapping
s_cbranch_scc0 label_SK_GlobalExtraIters_1_StockFallback         // USO off -> historical global mapping
v_readfirstlane_b32 s40, v6
v_readfirstlane_b32 s41, v5
s_cmp_eq_u32 s40, 0                                // skTiles == 0?
s_cbranch_scc1 label_SK_AssignNoTiles_1_StockFallback            // no SK tiles -> global mapping
v_cvt_f32_u32 v8, s40                              // F = skGrid / skTiles, rem = skGrid % skTiles
v_rcp_iflag_f32 v8, v8                             // F = skGrid / skTiles, rem = skGrid % skTiles
v_mov_b32 v9, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v8, v9, v8                               // 2^32 / divisor
v_cvt_u32_f32 v8, v8                               // F = skGrid / skTiles, rem = skGrid % skTiles
v_mul_lo_u32 v9, v8, s40                           // refine 2^32 / divisor
v_sub_u32 v9, 0, v9                                // refine 2^32 / divisor
v_mul_hi_u32 v9, v8, v9                            // refine 2^32 / divisor
v_add_u32 v8, v8, v9                               // refine 2^32 / divisor
v_mul_hi_u32 v8, s41, v8                           // F = skGrid / skTiles, rem = skGrid % skTiles
v_mul_lo_u32 v9, v8, s40                           // F = skGrid / skTiles, rem = skGrid % skTiles
v_sub_u32 v9, s41, v9                              // F = skGrid / skTiles, rem = skGrid % skTiles
v_cmpx_ge_u32 exec, v9, s40                        // remainder >= divisor?
v_add_u32 v8, 1, v8                                // quotient + 1
v_sub_u32 v9, v9, s40                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v9, s40                        // remainder >= divisor?
v_add_u32 v8, 1, v8                                // quotient + 1
v_sub_u32 v9, v9, s40                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s38, v8                        // quotient
v_readfirstlane_b32 s39, v9                        // remainder
s_cmp_eq_u32 s39, 0                                // skGrid % skTiles == 0?
s_cbranch_scc1 label_SK_PerTileExtraIters_1_StockFallback        // all-partial -> per-tile extras
s_branch label_SK_GlobalExtraIters_1_StockFallback               // ragged -> global mapping
label_SK_AssignNoTiles_1_StockFallback:
label_SK_GlobalExtraIters_1_StockFallback:
v_readfirstlane_b32 s40, v7
v_readfirstlane_b32 s38, v4
s_mul_i32 s[sgprPersistentIteration], s40, s38     // StreamK starting iteration (case: after extra iters)
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s13 // Add extra iters
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIteration], s38 // StreamK ending iteration (case: after extra iters)
s_add_u32 s39, s38, 1                              // Spread out extra iterations
s_mul_i32 s38, s40, s39                            // StreamK starting iteration (case: before extra iters)
s_add_u32 s39, s38, s39                            // StreamK ending iteration (case: before extra iters)
s_cmp_lt_u32 s40, s13                              // Check if lane gets an extra iteration
s_cselect_b32 s[sgprPersistentIteration], s38, s[sgprPersistentIteration] // Set start iter
s_cselect_b32 s[sgprPersistentIterationEnd], s39, s[sgprPersistentIterationEnd] // Set end iter
s_branch label_SK_AssignItersDone_1_StockFallback                // skip per-tile path
label_SK_PerTileExtraIters_1_StockFallback:
s_mov_b32 s13, s38                                 // F = skGrid / skTiles
v_readfirstlane_b32 s40, v4
s_mov_b32 s[sgprPersistentIterationEnd], s40       // park W
v_readfirstlane_b32 s40, v7
v_cvt_f32_u32 v8, s13                              // q = w/F, s = w%F
v_rcp_iflag_f32 v8, v8                             // q = w/F, s = w%F
v_mov_b32 v9, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v8, v9, v8                               // 2^32 / divisor
v_cvt_u32_f32 v8, v8                               // q = w/F, s = w%F
v_mul_lo_u32 v9, v8, s13                           // refine 2^32 / divisor
v_sub_u32 v9, 0, v9                                // refine 2^32 / divisor
v_mul_hi_u32 v9, v8, v9                            // refine 2^32 / divisor
v_add_u32 v8, v8, v9                               // refine 2^32 / divisor
v_mul_hi_u32 v8, s40, v8                           // q = w/F, s = w%F
v_mul_lo_u32 v9, v8, s13                           // q = w/F, s = w%F
v_sub_u32 v9, s40, v9                              // q = w/F, s = w%F
v_cmpx_ge_u32 exec, v9, s13                        // remainder >= divisor?
v_add_u32 v8, 1, v8                                // quotient + 1
v_sub_u32 v9, v9, s13                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v9, s13                        // remainder >= divisor?
v_add_u32 v8, 1, v8                                // quotient + 1
v_sub_u32 v9, v9, s13                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s38, v8                        // quotient
v_readfirstlane_b32 s39, v9                        // remainder
v_readfirstlane_b32 s40, v1
s_mul_i32 s[sgprPersistentIteration], s38, s40     // q * ItersPerTile
s_mul_i32 s38, s39, s[sgprPersistentIterationEnd]  // s * SKItersPerWG
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s38 // q*I + s*W
s_mul_i32 s38, s13, s[sgprPersistentIterationEnd]  // F * SKItersPerWG
s_sub_u32 s38, s40, s38                            // remI = ItersPerTile - F*SKItersPerWG
s_min_u32 s13, s39, s38                            // min(s, remI)
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s13 // start = q*I + s*W + min(s, remI)
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIteration], s[sgprPersistentIterationEnd] // start + SKItersPerWG
s_cmp_lt_u32 s39, s38                              // s < remI?
s_cselect_b32 s13, 1, 0                            // extra iter within tile
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], s13 // end = start + W + (s < remI)
label_SK_AssignItersDone_1_StockFallback:
s_mov_b32 s38, s15                                 // restore current tile idx
s_add_u32 s39, s[sgprPersistentIteration], s14     // Offset to start of SK section
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], s14 // Offset to start of SK section
s_mul_i32 s13, s[sgprNumWorkGroups0], s[sgprNumWorkGroups1] // totalTiles = nwg0 * nwg1
s_mul_i32 s13, s13, s[sgprSizesFree+2]             // totalTiles *= batch dim 0
v_readfirstlane_b32 s14, v1
s_mul_i32 s13, s13, s14                            // totalIters = totalTiles * itersPerTile
s_min_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], s13 // Cap ending iter at total SK iters
s_cmp_lt_u32 s[sgprPersistentIteration], s13       // Make sure there's work to do
s_cbranch_scc1 label_NoBranch_2_StockFallback                    // Only branch on scc0
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_KernelEnd_StockFallback, 4                  // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_KernelEnd_StockFallback
label_NoBranch_2_StockFallback:
label_SK_UpdateDone_StockFallback:
s_mov_b32 s[sgprPersistentIteration], s39          // Store current iteration
/* Map persistent tile index to wg0/1/2 */
s_mul_i32 s39, s[sgprNumWorkGroups0], s[sgprNumWorkGroups1] // Total tiles
v_cvt_f32_u32 v8, s39                              // TileID // nWG0*nWG1
v_rcp_iflag_f32 v8, v8                             // TileID // nWG0*nWG1
v_mov_b32 v9, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v8, v9, v8                               // 2^32 / divisor
v_cvt_u32_f32 v8, v8                               // TileID // nWG0*nWG1
v_mul_lo_u32 v9, v8, s39                           // refine 2^32 / divisor
v_sub_u32 v9, 0, v9                                // refine 2^32 / divisor
v_mul_hi_u32 v9, v8, v9                            // refine 2^32 / divisor
v_add_u32 v8, v8, v9                               // refine 2^32 / divisor
v_mul_hi_u32 v8, s38, v8                           // TileID // nWG0*nWG1
v_mul_lo_u32 v9, v8, s39                           // TileID // nWG0*nWG1
v_sub_u32 v9, s38, v9                              // TileID // nWG0*nWG1
v_cmpx_ge_u32 exec, v9, s39                        // remainder >= divisor?
v_add_u32 v8, 1, v8                                // quotient + 1
v_sub_u32 v9, v9, s39                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v9, s39                        // remainder >= divisor?
v_add_u32 v8, 1, v8                                // quotient + 1
v_sub_u32 v9, v9, s39                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s[sgprWorkGroup2], v8          // quotient
v_readfirstlane_b32 s40, v9                        // remainder
v_cvt_f32_u32 v8, s[sgprNumWorkGroups0]            // TileID // nWG0
v_rcp_iflag_f32 v8, v8                             // TileID // nWG0
v_mov_b32 v9, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v8, v9, v8                               // 2^32 / divisor
v_cvt_u32_f32 v8, v8                               // TileID // nWG0
v_mul_lo_u32 v9, v8, s[sgprNumWorkGroups0]         // refine 2^32 / divisor
v_sub_u32 v9, 0, v9                                // refine 2^32 / divisor
v_mul_hi_u32 v9, v8, v9                            // refine 2^32 / divisor
v_add_u32 v8, v8, v9                               // refine 2^32 / divisor
v_mul_hi_u32 v8, s40, v8                           // TileID // nWG0
v_mul_lo_u32 v9, v8, s[sgprNumWorkGroups0]         // TileID // nWG0
v_sub_u32 v9, s40, v9                              // TileID // nWG0
v_cmpx_ge_u32 exec, v9, s[sgprNumWorkGroups0]      // remainder >= divisor?
v_add_u32 v8, 1, v8                                // quotient + 1
v_sub_u32 v9, v9, s[sgprNumWorkGroups0]            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v9, s[sgprNumWorkGroups0]      // remainder >= divisor?
v_add_u32 v8, 1, v8                                // quotient + 1
v_sub_u32 v9, v9, s[sgprNumWorkGroups0]            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s[sgprWorkGroup1], v8          // quotient
v_readfirstlane_b32 s[sgprWorkGroup0], v9          // remainder

v_cmp_eq_f32 vcc, s[sgprAlpha], 0.0                // s[Alpha] == 0.0f ?
s_cbranch_vccz label_SKAlphaCheck_StockFallback                  // branch if s[Alpha] != 0
s_cmp_eq_u32 s[sgprStreamKLocalStart], 0           // does wg start tile?
s_cbranch_scc1 label_NoBranch_4_StockFallback                    // Only branch on scc0
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_PersistentLoopClose_StockFallback, 4        // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_PersistentLoopClose_StockFallback
label_NoBranch_4_StockFallback:
v_readfirstlane_b32 s13, v1
s_mov_b32 s[sgprStreamKLocalEnd], s13              // Skip iterations
label_SKAlphaCheck_StockFallback:
/* WGM Calculation */
s_mov_b32 s13, s[sgprWGM]                          // Restore WGM
s_sext_i32_i16 s13, s13                            // Restore WGM
s_cmp_gt_i32 s13, 1                                // WGM > 1 ?
s_cbranch_scc1 label_WGMPositive_StockFallback                   // branch if WGM > 1
s_cmp_ge_i32 s13, 0                                // WGM >= 0 ?
s_cbranch_scc1 label_WGM_StockFallback                           // branch if WGM >= 0
s_abs_i32 s13, s13                                 // abs(WGM)
v_cvt_f64_u32 v[8:9], s13                          // s38 = s[sgprWorkGroup0] / s13
v_rcp_f64 v[8:9], v[8:9]                           // s38 = s[sgprWorkGroup0] / s13
v_cvt_f64_u32 v[10:11], s[sgprWorkGroup0]          // s38 = s[sgprWorkGroup0] / s13
v_mul_f64 v[8:9], v[8:9], v[10:11]                 // s38 = s[sgprWorkGroup0] / s13
v_cvt_u32_f64 v8, v[8:9]                           // s38 = s[sgprWorkGroup0] / s13
v_mul_lo_u32 v9, v8, s13                           // s38 = s[sgprWorkGroup0] / s13
v_sub_u32 v10, s[sgprWorkGroup0], v9               // s38 = s[sgprWorkGroup0] / s13
v_cmpx_ge_u32 exec, v10, s13                       // s38 = s[sgprWorkGroup0] / s13
v_add_u32 v8, v8, 1                                // s38 = s[sgprWorkGroup0] / s13
s_mov_b64 exec, -1                                 // Reset exec
s_nop 1 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s38, v8                        // quotient
s_mul_i32 s39, s38, s13                            // quotient * non-magic divisor
s_sub_u32 s39, s[sgprWorkGroup0], s39              // WorkGroup0=remainder
s_mul_i32 s39, s39, s[sgprNumWorkGroups1]          // (wg1 % WGM)*NumWorkGroups1
s_add_u32 s39, s39, s[sgprWorkGroup1]              // wgSerial = wg0 + (wg1 % WGM)*NumWorkGroups1
v_cvt_f64_u32 v[8:9], s13                          // s14 = s[sgprNumWorkGroups0] / s13
v_rcp_f64 v[8:9], v[8:9]                           // s14 = s[sgprNumWorkGroups0] / s13
v_cvt_f64_u32 v[10:11], s[sgprNumWorkGroups0]      // s14 = s[sgprNumWorkGroups0] / s13
v_mul_f64 v[8:9], v[8:9], v[10:11]                 // s14 = s[sgprNumWorkGroups0] / s13
v_cvt_u32_f64 v8, v[8:9]                           // s14 = s[sgprNumWorkGroups0] / s13
v_mul_lo_u32 v9, v8, s13                           // s14 = s[sgprNumWorkGroups0] / s13
v_sub_u32 v10, s[sgprNumWorkGroups0], v9           // s14 = s[sgprNumWorkGroups0] / s13
v_cmpx_ge_u32 exec, v10, s13                       // s14 = s[sgprNumWorkGroups0] / s13
v_add_u32 v8, v8, 1                                // s14 = s[sgprNumWorkGroups0] / s13
s_mov_b64 exec, -1                                 // Reset exec
s_nop 1 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s14, v8                        // quotient
s_mul_i32 s15, s13, s14                            // quotient * non-magic divisor
s_sub_u32 s15, s[sgprNumWorkGroups0], s15          // NumWorkGroups0=remainder
s_cmp_eq_u32 s15, 0                                // remainder == 0 ?
s_cmov_b32 s15, s13                                // remainder = WGM if remainder == 0
s_cmp_ge_u32 s38, s14                              // blockId >= numFullBlocks ?
s_cselect_b32 s14, s15, s13
v_cvt_f64_u32 v[8:9], s14                          // s[sgprWorkGroup1] = s39 / s14
v_rcp_f64 v[8:9], v[8:9]                           // s[sgprWorkGroup1] = s39 / s14
v_cvt_f64_u32 v[10:11], s39                        // s[sgprWorkGroup1] = s39 / s14
v_mul_f64 v[8:9], v[8:9], v[10:11]                 // s[sgprWorkGroup1] = s39 / s14
v_cvt_u32_f64 v8, v[8:9]                           // s[sgprWorkGroup1] = s39 / s14
v_mul_lo_u32 v9, v8, s14                           // s[sgprWorkGroup1] = s39 / s14
v_sub_u32 v10, s39, v9                             // s[sgprWorkGroup1] = s39 / s14
v_cmpx_ge_u32 exec, v10, s14                       // s[sgprWorkGroup1] = s39 / s14
v_add_u32 v8, v8, 1                                // s[sgprWorkGroup1] = s39 / s14
s_mov_b64 exec, -1                                 // Reset exec
v_mul_lo_u32 v9, v8, s14                           // s[sgprWorkGroup1] = s39 / s14
v_sub_u32 v10, s39, v9                             // s[sgprWorkGroup1] = s39 / s14
v_readfirstlane_b32 s[sgprWorkGroup1], v8          // quotient
v_readfirstlane_b32 s[sgprWorkGroup0], v10         // remainder
s_mul_i32 s[sgprWorkGroup0], s[sgprWorkGroup1], s14 // quotient * non-magic divisor
s_sub_u32 s[sgprWorkGroup0], s39, s[sgprWorkGroup0] // WorkGroup0=remainder
s_mul_i32 s38, s38, s13                            // blockId * WGM
s_add_u32 s[sgprWorkGroup0], s[sgprWorkGroup0], s38 // wg1 += blockId * WGM
s_branch label_WGM_StockFallback
label_WGMPositive_StockFallback:
s_mov_b32 s13, s13                                 // WGM
v_cvt_f64_u32 v[8:9], s13                          // s38 = s[sgprWorkGroup1] / s13
v_rcp_f64 v[8:9], v[8:9]                           // s38 = s[sgprWorkGroup1] / s13
v_cvt_f64_u32 v[10:11], s[sgprWorkGroup1]          // s38 = s[sgprWorkGroup1] / s13
v_mul_f64 v[8:9], v[8:9], v[10:11]                 // s38 = s[sgprWorkGroup1] / s13
v_cvt_u32_f64 v8, v[8:9]                           // s38 = s[sgprWorkGroup1] / s13
v_mul_lo_u32 v9, v8, s13                           // s38 = s[sgprWorkGroup1] / s13
v_sub_u32 v10, s[sgprWorkGroup1], v9               // s38 = s[sgprWorkGroup1] / s13
v_cmpx_ge_u32 exec, v10, s13                       // s38 = s[sgprWorkGroup1] / s13
v_add_u32 v8, v8, 1                                // s38 = s[sgprWorkGroup1] / s13
s_mov_b64 exec, -1                                 // Reset exec
s_nop 1 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s38, v8                        // quotient
s_mul_i32 s39, s38, s13                            // quotient * non-magic divisor
s_sub_u32 s39, s[sgprWorkGroup1], s39              // WorkGroup1=remainder
s_mul_i32 s39, s39, s[sgprNumWorkGroups0]          // (wg1 % WGM)*NumWorkGroups0
s_add_u32 s39, s39, s[sgprWorkGroup0]              // wgSerial = wg0 + (wg1 % WGM)*NumWorkGroups0
v_cvt_f64_u32 v[8:9], s13                          // s14 = s[sgprNumWorkGroups1] / s13
v_rcp_f64 v[8:9], v[8:9]                           // s14 = s[sgprNumWorkGroups1] / s13
v_cvt_f64_u32 v[10:11], s[sgprNumWorkGroups1]      // s14 = s[sgprNumWorkGroups1] / s13
v_mul_f64 v[8:9], v[8:9], v[10:11]                 // s14 = s[sgprNumWorkGroups1] / s13
v_cvt_u32_f64 v8, v[8:9]                           // s14 = s[sgprNumWorkGroups1] / s13
v_mul_lo_u32 v9, v8, s13                           // s14 = s[sgprNumWorkGroups1] / s13
v_sub_u32 v10, s[sgprNumWorkGroups1], v9           // s14 = s[sgprNumWorkGroups1] / s13
v_cmpx_ge_u32 exec, v10, s13                       // s14 = s[sgprNumWorkGroups1] / s13
v_add_u32 v8, v8, 1                                // s14 = s[sgprNumWorkGroups1] / s13
s_mov_b64 exec, -1                                 // Reset exec
s_nop 1 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s14, v8                        // quotient
s_mul_i32 s15, s13, s14                            // quotient * non-magic divisor
s_sub_u32 s15, s[sgprNumWorkGroups1], s15          // NumWorkGroups1=remainder
s_cmp_eq_u32 s15, 0                                // remainder == 0 ?
s_cmov_b32 s15, s13                                // remainder = WGM if remainder == 0
s_cmp_ge_u32 s38, s14                              // blockId >= numFullBlocks ?
s_cselect_b32 s14, s15, s13
v_cvt_f64_u32 v[8:9], s14                          // s[sgprWorkGroup0] = s39 / s14
v_rcp_f64 v[8:9], v[8:9]                           // s[sgprWorkGroup0] = s39 / s14
v_cvt_f64_u32 v[10:11], s39                        // s[sgprWorkGroup0] = s39 / s14
v_mul_f64 v[8:9], v[8:9], v[10:11]                 // s[sgprWorkGroup0] = s39 / s14
v_cvt_u32_f64 v8, v[8:9]                           // s[sgprWorkGroup0] = s39 / s14
v_mul_lo_u32 v9, v8, s14                           // s[sgprWorkGroup0] = s39 / s14
v_sub_u32 v10, s39, v9                             // s[sgprWorkGroup0] = s39 / s14
v_cmpx_ge_u32 exec, v10, s14                       // s[sgprWorkGroup0] = s39 / s14
v_add_u32 v8, v8, 1                                // s[sgprWorkGroup0] = s39 / s14
s_mov_b64 exec, -1                                 // Reset exec
v_mul_lo_u32 v9, v8, s14                           // s[sgprWorkGroup0] = s39 / s14
v_sub_u32 v10, s39, v9                             // s[sgprWorkGroup0] = s39 / s14
v_readfirstlane_b32 s[sgprWorkGroup0], v8          // quotient
v_readfirstlane_b32 s[sgprWorkGroup1], v10         // remainder
s_mul_i32 s[sgprWorkGroup1], s[sgprWorkGroup0], s14 // quotient * non-magic divisor
s_sub_u32 s[sgprWorkGroup1], s39, s[sgprWorkGroup1] // WorkGroup1=remainder
s_mul_i32 s38, s38, s13                            // blockId * WGM
s_add_u32 s[sgprWorkGroup1], s[sgprWorkGroup1], s38 // wg1 += blockId * WGM
label_WGM_StockFallback:

/******************************************/
/* End setupNewTile                       */
/******************************************/
/* Compute shared offsets used by m0 in DTL loads */
v_lshrrev_b32 v8, 0x6, v[vgprSerial]               // Wave Id
s_mov_b32 s13, 16                                  // A: row offset
v_mov_b32 v11, 0                                   // A: one wave per partition
v_mov_b32 v12, v8                                  // A: partition = waveId
v_lshlrev_b32 v11, 0x3, v11                        // A: local row offset
v_mul_lo_u32 v12, s13, v12                         // A: wave row offset
v_add_u32 v9, v11, v12                             // A: row offset
s_mov_b32 s13, 64                                  // B: row offset
v_and_b32 v11, 0x1, v8                             // B: waveId % 2
v_lshrrev_b32 v12, 0x1, v8                         // B: waveId / 2
v_lshlrev_b32 v11, 0x3, v11                        // B: local row offset
v_mul_lo_u32 v12, s13, v12                         // B: wave row offset
v_add_u32 v10, v11, v12                            // B: row offset
v_lshlrev_b32 v9, 0x7, v9                          // Apply wave-specific offset for A
v_lshlrev_b32 v10, 0x7, v10                        // Apply wave-specific offset for B
s_nop 0                                            // Wait for VGPR to be ready
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrA], v9 // Store base LDS offset, will be modified
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrB], v10 // Store base LDS offset, will be modified
s_add_u32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], 0x2000
s_add_u32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], 28672
s_xor_b32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSwapB], s[sgprLocalWriteBaseAddrB], 28672
s_xor_b32 s[sgprSwapB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Compute shared offsets used by m0 in DTL loads */
v_lshrrev_b32 v8, 0x6, v[vgprSerial]               // Wave Id
v_lshlrev_b32 v8, 0xa, v8                          // Apply wave-specific common offset (1024) for A/B
s_nop 0                                            // Wait for VGPR to be ready
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrMXSA], v8 // Store base LDS offset, will be modified
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrMXSB], v8 // Store base LDS offset, will be modified
s_add_u32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], 0x6000
s_add_u32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], 0x6800
s_add_u32 s[sgprSwapMXSA], s[sgprLocalWriteBaseAddrMXSA], 28672
s_xor_b32 s[sgprSwapMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
s_add_u32 s[sgprSwapMXSB], s[sgprLocalWriteBaseAddrMXSB], 28672
s_xor_b32 s[sgprSwapMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]

/* global read addresses: addresses a */
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s87, s[sgprWorkGroup0], 32            // WorkGroup[01] * roundup(MT/1)
s_mul_i32 s86, s[sgprWorkGroup0], 32               // WorkGroup[01] * roundup(MT/1)
s_sub_u32 s84, s[sgprSizeI], s86                   // numToEnd = size - WG*MT
s_min_u32 s84, s84, 32                             // min (numBlkToEnd, roundup(MT/1))
s_sub_u32 s84, s84, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s85, s84, s[sgprStrideA0I]            // numLine * stride
s_mul_i32 s84, s84, s[sgprStrideA0I]               // numLine * stride
s_add_u32 s84, s84, 256                            // + DepthU (one K step)
s_lshl_b32 s[sgprSrdA+2], s84, 0                   // buffer_load limit for A (tile-boundary, avoids 32-bit overflow) (multiple bpe)
s_mul_hi_u32 s87, s86, s[sgprStrideA0I]            // tlu=0, scaled tile-offset by stride
s_mul_i32 s86, s86, s[sgprStrideA0I]               // tlu=0, scaled tile-offset by stride
s_mul_i32 s84, s[sgprStreamKLocalStart], 256       // StreamK tile start offset
s_mul_hi_u32 s85, s84, constStrideAL               // StreamK tile start offset
s_mul_i32 s84, s84, constStrideAL                  // StreamK tile start offset
s_add_u32 s86, s86, s84                            // accum GsuOffset term to tilestart
s_addc_u32 s87, s87, s85                           // accum GsuOffset term to tilestart
s_and_b32 s13, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s13, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadA_StockFallback
s_mul_i32 s84, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadA_End_StockFallback
s_add_u32 s84, s84, s[sgprAddressA+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s85, s[sgprAddressA+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdA:sgprSrdA+1], s[84:85], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[84:85], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xe4 // Load batchOffsetA from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdA+0], s[sgprSrdA+0], s84        // Add batch offset to A address (low)
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], s85       // Add batch offset to A address (high)
s_sub_u32 s[sgprSrdA+0], s[sgprSrdA+0], 0          // pre-pad to make room for possible pointer shift
s_subb_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // pre-pad to make room for possible pointer shift
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdA+0], s86, s[sgprSrdA+0]        // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdA+1], s87, s[sgprSrdA+1]       // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadA_End_StockFallback
label_StridedBatchedGemmLoadA_StockFallback:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s85, s[sgprStrideAK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s84, s[sgprStrideAK], s[sgprWorkGroup2]  // Stride*WG
s_add_u32 s86, s86, s84                            // accum wg term to tilestart
s_addc_u32 s87, s87, s85                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdA+0], s[sgprAddressA+0], s86    // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdA+1], s[sgprAddressA+1], s87   // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadA_End_StockFallback:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdA+3], Srd127_96                 // Set bits 127_96 in SRD

/* global read addresses: addresses mxsa */
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s87, s[sgprWorkGroup0], 1             // WorkGroup[01] * roundup(MT/32)
s_mul_i32 s86, s[sgprWorkGroup0], 1                // WorkGroup[01] * roundup(MT/32)
s_add_u32 s84, s[sgprSizeI], 31                    // size + 32 - 1
s_lshr_b32 s84, s84, 5                             // roundup(size/32)
s_sub_u32 s84, s84, s86                            // numBlkToEnd = roundUp(size/32) - tileStart_blk
s_min_u32 s84, s84, 1                              // min (numBlkToEnd, roundup(MT/32))
s_sub_u32 s84, s84, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s85, s84, s[sgprStrideMXSA0I]         // numLine * stride
s_mul_i32 s84, s84, s[sgprStrideMXSA0I]            // numLine * stride
s_add_u32 s[sgprSrdMXSA+2], s84, 256               // buffer_load limit for MXSA
s_mul_hi_u32 s87, s86, s[sgprStrideMXSA0I]         // tlu=0, scaled tile-offset by stride
s_mul_i32 s86, s86, s[sgprStrideMXSA0I]            // tlu=0, scaled tile-offset by stride
s_mul_i32 s84, s[sgprStreamKLocalStart], 256       // StreamK tile start offset
s_mul_hi_u32 s85, s84, 1                           // StreamK tile start offset
s_mul_i32 s84, s84, 1                              // StreamK tile start offset
s_add_u32 s86, s86, s84                            // accum GsuOffset term to tilestart
s_addc_u32 s87, s87, s85                           // accum GsuOffset term to tilestart
s_and_b32 s13, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s13, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadMXSA_StockFallback
s_mul_i32 s84, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadMXSA_End_StockFallback
s_add_u32 s84, s84, s[sgprAddressMXSA+0]           // Offsetting to the location [Lower half of address]
s_addc_u32 s85, s[sgprAddressMXSA+1], 0            // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdMXSA:sgprSrdMXSA+1], s[84:85], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[84:85], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xec // Load batchOffsetMXSA from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdMXSA+0], s[sgprSrdMXSA+0], s84  // Add batch offset to MXSA address (low)
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], s85 // Add batch offset to MXSA address (high)
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSA+0], s86, s[sgprSrdMXSA+0]  // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSA+1], s87, s[sgprSrdMXSA+1] // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadMXSA_End_StockFallback
label_StridedBatchedGemmLoadMXSA_StockFallback:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s85, s[sgprStrideMXSAK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s84, s[sgprStrideMXSAK], s[sgprWorkGroup2] // Stride*WG
s_add_u32 s86, s86, s84                            // accum wg term to tilestart
s_addc_u32 s87, s87, s85                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSA+0], s[sgprAddressMXSA+0], s86 // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSA+1], s[sgprAddressMXSA+1], s87 // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadMXSA_End_StockFallback:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdMXSA+3], Srd127_96              // Set bits 127_96 in SRD

/* global read addresses: addresses b */
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s87, s[sgprWorkGroup1], 64            // WorkGroup[01] * roundup(MT/1)
s_mul_i32 s86, s[sgprWorkGroup1], 64               // WorkGroup[01] * roundup(MT/1)
s_sub_u32 s84, s[sgprSizeJ], s86                   // numToEnd = size - WG*MT
s_min_u32 s84, s84, 64                             // min (numBlkToEnd, roundup(MT/1))
s_sub_u32 s84, s84, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s85, s84, s[sgprStrideB1J]            // numLine * stride
s_mul_i32 s84, s84, s[sgprStrideB1J]               // numLine * stride
s_add_u32 s84, s84, 256                            // + DepthU (one K step)
s_lshl_b32 s[sgprSrdB+2], s84, 0                   // buffer_load limit for B (tile-boundary, avoids 32-bit overflow) (multiple bpe)
s_mul_hi_u32 s87, s86, s[sgprStrideB1J]            // tlu=0, scaled tile-offset by stride
s_mul_i32 s86, s86, s[sgprStrideB1J]               // tlu=0, scaled tile-offset by stride
s_mul_i32 s84, s[sgprStreamKLocalStart], 256       // StreamK tile start offset
s_mul_hi_u32 s85, s84, constStrideBL               // StreamK tile start offset
s_mul_i32 s84, s84, constStrideBL                  // StreamK tile start offset
s_add_u32 s86, s86, s84                            // accum GsuOffset term to tilestart
s_addc_u32 s87, s87, s85                           // accum GsuOffset term to tilestart
s_and_b32 s13, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s13, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadB_StockFallback
s_mul_i32 s84, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadB_End_StockFallback
s_add_u32 s84, s84, s[sgprAddressB+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s85, s[sgprAddressB+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdB:sgprSrdB+1], s[84:85], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[84:85], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xec // Load batchOffsetB from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdB+0], s[sgprSrdB+0], s84        // Add batch offset to B address (low)
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], s85       // Add batch offset to B address (high)
s_sub_u32 s[sgprSrdB+0], s[sgprSrdB+0], 0          // pre-pad to make room for possible pointer shift
s_subb_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // pre-pad to make room for possible pointer shift
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdB+0], s86, s[sgprSrdB+0]        // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdB+1], s87, s[sgprSrdB+1]       // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadB_End_StockFallback
label_StridedBatchedGemmLoadB_StockFallback:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s85, s[sgprStrideBK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s84, s[sgprStrideBK], s[sgprWorkGroup2]  // Stride*WG
s_add_u32 s86, s86, s84                            // accum wg term to tilestart
s_addc_u32 s87, s87, s85                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdB+0], s[sgprAddressB+0], s86    // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdB+1], s[sgprAddressB+1], s87   // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadB_End_StockFallback:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdB+3], Srd127_96                 // Set bits 127_96 in SRD

/* global read addresses: addresses mxsb */
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s87, s[sgprWorkGroup1], 2             // WorkGroup[01] * roundup(MT/32)
s_mul_i32 s86, s[sgprWorkGroup1], 2                // WorkGroup[01] * roundup(MT/32)
s_add_u32 s84, s[sgprSizeJ], 31                    // size + 32 - 1
s_lshr_b32 s84, s84, 5                             // roundup(size/32)
s_sub_u32 s84, s84, s86                            // numBlkToEnd = roundUp(size/32) - tileStart_blk
s_min_u32 s84, s84, 2                              // min (numBlkToEnd, roundup(MT/32))
s_sub_u32 s84, s84, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s85, s84, s[sgprStrideMXSB1J]         // numLine * stride
s_mul_i32 s84, s84, s[sgprStrideMXSB1J]            // numLine * stride
s_add_u32 s[sgprSrdMXSB+2], s84, 256               // buffer_load limit for MXSB
s_mul_hi_u32 s87, s86, s[sgprStrideMXSB1J]         // tlu=0, scaled tile-offset by stride
s_mul_i32 s86, s86, s[sgprStrideMXSB1J]            // tlu=0, scaled tile-offset by stride
s_mul_i32 s84, s[sgprStreamKLocalStart], 256       // StreamK tile start offset
s_mul_hi_u32 s85, s84, 1                           // StreamK tile start offset
s_mul_i32 s84, s84, 1                              // StreamK tile start offset
s_add_u32 s86, s86, s84                            // accum GsuOffset term to tilestart
s_addc_u32 s87, s87, s85                           // accum GsuOffset term to tilestart
s_and_b32 s13, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s13, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadMXSB_StockFallback
s_mul_i32 s84, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadMXSB_End_StockFallback
s_add_u32 s84, s84, s[sgprAddressMXSB+0]           // Offsetting to the location [Lower half of address]
s_addc_u32 s85, s[sgprAddressMXSB+1], 0            // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdMXSB:sgprSrdMXSB+1], s[84:85], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[84:85], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xec // Load batchOffsetMXSB from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdMXSB+0], s[sgprSrdMXSB+0], s84  // Add batch offset to MXSB address (low)
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], s85 // Add batch offset to MXSB address (high)
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSB+0], s86, s[sgprSrdMXSB+0]  // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSB+1], s87, s[sgprSrdMXSB+1] // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadMXSB_End_StockFallback
label_StridedBatchedGemmLoadMXSB_StockFallback:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s85, s[sgprStrideMXSBK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s84, s[sgprStrideMXSBK], s[sgprWorkGroup2] // Stride*WG
s_add_u32 s86, s86, s84                            // accum wg term to tilestart
s_addc_u32 s87, s87, s85                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSB+0], s[sgprAddressMXSB+0], s86 // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSB+1], s[sgprAddressMXSB+1], s87 // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadMXSB_End_StockFallback:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdMXSB+3], Srd127_96              // Set bits 127_96 in SRD
/* TileInfo(tc=A, geometry=ABTilePair, mmaTileShape=[16, 128], localMMATileGrid=[1, 2], localSubtileGrid=[1, 2]) */
/* TileInfo(tc=B, geometry=ABTilePair, mmaTileShape=[16, 128], localMMATileGrid=[4, 2], localSubtileGrid=[4, 2]) */
/* TileInfo(tc=MXSA, geometry=MXScaleTilePair, mmaTileShape=[16, 4], localMMATileGrid=[1, 2], localSubtileGrid=[1, 1]) */
/* TileInfo(tc=MXSB, geometry=MXScaleTilePair, mmaTileShape=[16, 4], localMMATileGrid=[4, 2], localSubtileGrid=[1, 1]) */
/* TileInfo(tc=D, geometry=CDTile_1x1, mmaTileShape=[16, 16], localMMATileGrid=[1, 4], localSubtileGrid=[1.0, 4.0]) */
// Allocating v[8, 9] for A GR
// Allocating v[10, 12] for A LR
// Allocating v[11, 13] for A LR Swap
// Allocating v[14] for B GR
// Allocating v[15, 17] for B LR
// Allocating v[16, 18] for B LR Swap
// Allocating v[19] for MXSA GR
// Allocating v[21] for MXSA LR
// Allocating v[22] for MXSA LR Swap
// Allocating v[23] for MXSB GR
// Allocating v[24] for MXSB LR
// Allocating v[25] for MXSB LR Swap
/* GR Offset Calculation for Subtile Based Tiling */
v_lshrrev_b32 v31, 0x6, v[vgprSerial]              // Wave Id
v_and_b32 v32, v[vgprSerial], 63
v_and_b32 v26, v[vgprSerial], 7                    // get col_id in wave for 16B load
v_lshrrev_b32 v28, 0x3, v32                        // row id within wave
/* Swizzling */
v_lshrrev_b32 v33, 0x3, v32                        // row id within wave
v_lshrrev_b32 v33, 0x1, v33                        // lds row id
v_and_b32 v34, v33, 0x1                            // swap_bit = ldsRowId & 1
v_lshlrev_b32 v34, 0x2, v34                        // swap_bit * 4
v_xor_b32 v26, v26, v34                            // FP8 step1: block-swap colIdA
v_mov_b32 v27, v26                                 // colIdB = colIdA
v_and_b32 v34, v31, 0x1                            // wave_half = waveId & 1
v_lshlrev_b32 v34, 0x1, v34                        // rotation = wave_half * 2
v_and_b32 v35, v27, 0x4                            // FP8 step2: block_bit = colId & 4
v_and_b32 v27, v27, 0x3                            // K_group = colId & 3
v_add_u32 v27, v27, v34                            // K_group + rotation
v_and_b32 v27, v27, 0x3                            // (K_group+rotation) % 4
v_add_u32 v27, v27, v35                            // K_group_rot + block_bit
s_mov_b32 s38, 16                                  // A: row offset
v_mov_b32 v33, 0                                   // A: one wave per partition
v_mov_b32 v34, v31                                 // A: partition = waveId
v_lshlrev_b32 v33, 0x3, v33                        // A: local row offset
v_mul_lo_u32 v34, s38, v34                         // A: wave row offset
v_add_u32 v29, v33, v34                            // A: row offset
s_mov_b32 s38, 64                                  // B: row offset
v_and_b32 v33, 0x1, v31                            // B: waveId % 2
v_lshrrev_b32 v34, 0x1, v31                        // B: waveId / 2
v_lshlrev_b32 v33, 0x3, v33                        // B: local row offset
v_mul_lo_u32 v34, s38, v34                         // B: wave row offset
v_add_u32 v30, v33, v34                            // B: row offset
v_add_u32 v29, v28, v29                            // A: row offset
v_lshlrev_b32 v34, 0x4, v26                        // scale col_id by load_width
v_mul_lo_u32 v33, s[sgprStrideA0I], v29            // A: rowId * stride
v_lshlrev_b32 v33, 0x3, v33                        // A: rowId*stride*bpe
v_lshrrev_b32 v33, 0x3, v33                        // to bytes
v_add_u32 v8, v34, v33                             // A: GR row_offset
v_add_u32 v29, 8, v29                              // A: advance row for GR offset 1
v_and_b32 v34, v26, 0x4                            // A: block_bit = colId & 4
v_and_b32 v33, v26, 0x3                            // A: K_group = colId & 3
v_add_u32 v33, v33, 0x2                            // A: K_group + 2
v_and_b32 v33, v33, 0x3                            // A: (K_group+2) % 4
v_add_u32 v33, v33, v34                            // A: K_group_rot + block_bit
v_lshlrev_b32 v35, 0x4, v33                        // scale col_id by load_width
v_mul_lo_u32 v34, s[sgprStrideA0I], v29            // A: rowId * stride
v_lshlrev_b32 v34, 0x3, v34                        // A: rowId*stride*bpe
v_lshrrev_b32 v34, 0x3, v34                        // to bytes
v_add_u32 v9, v35, v34                             // A: GR row_offset
v_add_u32 v30, v28, v30                            // B: row offset
v_lshlrev_b32 v34, 0x4, v27                        // scale col_id by load_width
v_mul_lo_u32 v33, s[sgprStrideB1J], v30            // B: rowId * stride
v_lshlrev_b32 v33, 0x3, v33                        // B: rowId*stride*bpe
v_lshrrev_b32 v33, 0x3, v33                        // to bytes
v_add_u32 v14, v34, v33                            // B: GR row_offset
s_mul_i32 s13, 0x10, s[sgprStrideB1J]              // B: 16 rows offset, stride 16, 1
s_mul_i32 s14, 0x20, s[sgprStrideB1J]              // B: 16 rows offset, stride 16, 2
s_mul_i32 s15, 0x30, s[sgprStrideB1J]              // B: 16 rows offset, stride 16, 3
/* LR Offset Calculation for Subtile Based Tiling */
v_and_b32 v26, v[vgprSerial], 15                   // lane16 = laneId % 16
v_and_b32 v27, v[vgprSerial], 63                   // laneId
v_lshrrev_b32 v27, 0x4, v27                        // lane16Group = laneId // 16
v_lshrrev_b32 v28, 0x3, v26                        // lane16 >> 3 (1 if M-row >= 8)
v_lshlrev_b32 v28, 0x1, v28                        // rotation = 2 * (lane16 >> 3)
v_add_u32 v30, v27, v28                            // lane16Group + rotation
v_and_b32 v30, v30, 0x3                            // finalColId = (lane16Group + rotation) % 4
v_lshrrev_b32 v28, 0x1, v26                        // lane16 >> 1
v_and_b32 v28, v28, 0x1                            // swap_bit
v_lshlrev_b32 v28, 0x2, v28                        // swap_val = swap_bit * 4
v_add_u32 v30, v30, v28                            // colOffset_0 = finalColId + swap_val
v_xor_b32 v31, v30, 0x4                            // colOffset_1 = colOffset_0 ^ 4
v_lshlrev_b32 v29, 0x7, v26                        // rowOffset = lane16 * 128
v_lshlrev_b32 v10, 0x4, v30                        // A: col0 * 16
v_add_u32 v10, v10, v29                            // A: offset[0]
v_lshlrev_b32 v12, 0x4, v31                        // A: col1 * 16
v_add_u32 v12, v12, v29                            // A: offset[1]
v_lshlrev_b32 v15, 0x4, v30                        // B: col0 * 16
v_add_u32 v15, v15, v29                            // B: offset[0]
v_lshlrev_b32 v17, 0x4, v31                        // B: col1 * 16
v_add_u32 v17, v17, v29                            // B: offset[1]
v_lshrrev_b32 v26, 0x6, v[vgprSerial]              // waveId
s_mov_b32 s38, 0x800                               // A: interleave stride
v_mul_lo_u32 v26, s38, v26
v_add_u32 v10, v10, v26                            // A: wave partition LR offset
v_add_u32 v12, v12, v26                            // A: wave partition LR offset
v_lshrrev_b32 v26, 0x6, v[vgprSerial]              // waveId
v_lshrrev_b32 v26, 0x1, v26                        // B: waveId / 2
s_mov_b32 s38, 0x2000                              // B: interleave stride
v_mul_lo_u32 v26, s38, v26
v_add_u32 v15, v15, v26                            // B: wave partition LR offset
v_add_u32 v17, v17, v26                            // B: wave partition LR offset
s_mov_b32 s38, 8192                                // ldsStartOffsetB
v_add_u32 v15, s38, v15                            // B matrix offset in LDS
v_add_u32 v17, s38, v17                            // B matrix offset in LDS
s_mov_b32 s38, 28672                               // Store Total Lds Size for one buffer
v_add_u32 v11, v10, s38
v_xor_b32 v11, v10, v11
v_add_u32 v13, v12, s38
v_xor_b32 v13, v12, v13
v_add_u32 v16, v15, s38
v_xor_b32 v16, v15, v16
v_add_u32 v18, v17, s38
v_xor_b32 v18, v17, v18
// Computing GR Offset for MXSA
v_lshrrev_b32 v26, 0x4, v[vgprSerial]              // MXSA: groupId = serial / 16, threadId = serial % 16
v_and_b32 v19, 0xf, v[vgprSerial]                  // MXSA: groupId = serial / 16, threadId = serial % 16
s_lshl_b32 s38, s[sgprScaleGroupSpanMXSA], 0       // *= bpe (1)
v_mul_lo_u32 v26, s38, v26                         // Apply scaleMXSA stride to each group
v_lshlrev_b32 v19, 0x4, v19                        // Scale by load width for each thread in group
v_add_u32 v19, v19, v26                            // Final offset calc
// Computing GR Offset for MXSB
v_lshrrev_b32 v26, 0x4, v[vgprSerial]              // MXSB: groupId = serial / 16, threadId = serial % 16
v_and_b32 v23, 0xf, v[vgprSerial]                  // MXSB: groupId = serial / 16, threadId = serial % 16
s_lshl_b32 s38, s[sgprScaleGroupSpanMXSB], 0       // *= bpe (1)
v_mul_lo_u32 v26, s38, v26                         // Apply scaleMXSB stride to each group
v_lshlrev_b32 v23, 0x4, v23                        // Scale by load width for each thread in group
v_add_u32 v23, v23, v26                            // Final offset calc
/* LR Offset Calculation for Scale Tensors */
v_lshrrev_b32 v26, 0x6, v[vgprSerial]              // scale: waveId
v_and_b32 v27, 1, v26                              // scaleMXSA: waveId % 2
s_mov_b32 s38, 1                                   // scaleMXSA: MMA tiles per wave
v_mul_lo_u32 v27, s38, v27                         // scaleMXSA: wave's first tile in the macrotile
v_and_b32 v20, 1, v27                              // scaleMXSA: wave starts in the 2nd half of a swizzle group?
v_lshrrev_b32 v27, 0x1, v27                        // scaleMXSA: wave's first swizzle group
s_mov_b32 s38, 256                                 // scaleMXSA: LDS bytes per swizzle group
v_mul_lo_u32 v21, s38, v27                         // scaleMXSA: partition offset
v_lshrrev_b32 v27, 1, v26                          // scaleMXSB: waveId / numWavesM
s_mov_b32 s38, 512                                 // scaleMXSB: scale region
v_mul_lo_u32 v24, s38, v27                         // scaleMXSB: partition offset
v_and_b32 v26, v[vgprSerial], 63                   // scale: laneId
v_lshlrev_b32 v26, 0x2, v26                        // scale: laneId * 4
v_add_u32 v21, v26, v21                            // scaleA: lrOffset = laneId * 4
v_add_u32 v24, v26, v24                            // scaleB: lrOffset = laneId * 4
s_mov_b32 s38, 0x6000                              // scale: LDS offset for A scale
v_add_u32 v21, v21, s38                            // scaleA: +=LDS offset
s_mov_b32 s38, 0x6800                              // scale: LDS offset for B scale
v_add_u32 v24, v24, s38                            // scaleB: +=LDS offset
s_mov_b32 s38, 28672                               // scale: total LDS size for swap
v_add_u32 v25, v24, s38                            // scaleMXSB: LR swap
v_xor_b32 v25, v24, v25                            // scaleMXSB: LR swap
v_mov_b32 v22, 0x3010301                           // scaleMXSA: selector delta for a start mid-group
v_mul_lo_u32 v20, v22, v20                         // scaleMXSA: p * delta
v_mov_b32 v22, 0x3020100                           // scaleMXSA: identity byte selector
v_add_u32 v20, v20, v22                            // scaleMXSA: v_perm selector
v_mov_b32 v22, 0x7000                              // scaleMXSA: total LDS size for swap
v_add_u32 v22, v21, v22                            // scaleMXSA: LR swap
v_xor_b32 v22, v21, v22                            // scaleMXSA: LR swap
s_sub_u32 s[sgprLoopCounterL], s[sgprStreamKLocalEnd], s[sgprStreamKLocalStart] // StreamK loop counter = localEnd - localStart
v_cmp_eq_f32 vcc, s[sgprAlpha], 0.0                // s[Alpha] == 0.0f ?
s_cbranch_vccz label_SKAlphaCheck_1_StockFallback                // branch if s[Alpha] != 0
s_mov_b32 s[sgprLoopCounterL], 0                   // Skip iterations
label_SKAlphaCheck_1_StockFallback:
s_and_b32 s57, 255, s[sgprSizesSum+0]              // s57 = s[sgprSizesSum+0] % 256
s_cmp_eq_u32 s57, 0                                // numIterL == 0
s_cselect_b32 s56, 0, 1                            // check if size uses tail loop
v_readfirstlane_b32 s38, v1
s_cmp_eq_u32 s[sgprStreamKLocalEnd], s38           // Check if WG processes final iteration of tile
s_cselect_b32 s56, s56, 0                          // this WG runs tail loop
s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], s56 // Adjust loop counter for tail loop
s_max_i32 s[sgprLoopCounterL], s[sgprLoopCounterL], 0 // Avoid setting negative value to loopCounter
s_mov_b32 s[sgprOrigLoopCounter], s[sgprLoopCounterL] // copy loop counter
// Vgprs used for D mma tile 0: [28, 29, 30, 31]
// Vgprs used for D mma tile 1: [32, 33, 34, 35]
// Vgprs used for D mma tile 2: [36, 37, 38, 39]
// Vgprs used for D mma tile 3: [40, 41, 42, 43]
s_cmp_eq_u32 s[sgprLoopCounterL], 0                // K < DepthU? skip prefetch GR to initC
s_cbranch_scc1 label_SkipPreloopGR_StockFallback                 // K < DepthU: skip prefetch GR, still run initC
/* PRELOOP start */
/* partition=0 subIterK=0 */
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v8, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 nt lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 1024
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v9, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 nt lds // grBaseId = 0, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 3968
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v8, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 nt lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4992
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v9, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 nt lds // grBaseId = 2, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8064
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], 0 offen offset:128 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s13 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 10112
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s13 offen offset:128 lds // grBaseId = 5, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s14 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12160
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s14 offen offset:128 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s15 offen offset:0 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 14208
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s15 offen offset:128 lds // grBaseId = 7, i= 0
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v19, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v23, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
s_add_u32 s[sgprSrdA], s[sgprSrdA], 256            // A: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
/* Emit code to swap A GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Scale SRD update: MXSA += 256 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
/* Scale SRD update: MXSB += 256 */
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
/* Emit code to swap MXSB GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
label_SkipPreloopGR_StockFallback:
/* Init D vgprTiles to zero */
v_mov_b32 v28, 0                                   // initD zero-src v28
v_mov_b32 v29, 0                                   // initD zero-src v29
v_mov_b32 v30, 0                                   // initD zero-src v30
v_mov_b32 v31, 0                                   // initD zero-src v31
v_mov_b32 v32, 0                                   // initD zero-src v32
v_mov_b32 v33, 0                                   // initD zero-src v33
v_mov_b32 v34, 0                                   // initD zero-src v34
v_mov_b32 v35, 0                                   // initD zero-src v35
v_mov_b32 v36, 0                                   // initD zero-src v36
v_mov_b32 v37, 0                                   // initD zero-src v37
v_mov_b32 v38, 0                                   // initD zero-src v38
v_mov_b32 v39, 0                                   // initD zero-src v39
v_mov_b32 v40, 0                                   // initD zero-src v40
v_mov_b32 v41, 0                                   // initD zero-src v41
v_mov_b32 v42, 0                                   // initD zero-src v42
v_mov_b32 v43, 0                                   // initD zero-src v43
s_cmp_eq_u32 s[sgprLoopCounterL], 0                // K < DepthU? initC done, run tail only
s_cbranch_scc0 label_NoBranch_10_StockFallback                   // Only branch on scc1
// K < DepthU: jump to tail loop (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_SkipToEnd_StockFallback, 4                  // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_SkipToEnd_StockFallback
label_NoBranch_10_StockFallback:

/* PLSIN: precompute fused full-tile eligibility -> PostLoopFusedStore */

/* PLSIN guard-hoist: fold no-tail into PostLoopFusedStore (pre-loop shadow) */
s_and_b32 s38, s[sgprSizesSum+0], 255              // bad = SizesSum %% DepthU (0 => NLL terminal, no tail)

/* PLSIN guard-hoist: fold beta==0 into PostLoopFusedStore (pre-loop shadow) */
s_or_b32 s38, s[sgprBeta+0], s38                   // bad |= Beta[0] (beta != 0 -> not fused)

/* PLSIN guard-hoist: runtime AddressScaleAlphaVec -> PLAIN NLL */
s_and_b32 s56, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s56, 2                                // ArgType == 2 uses external epilogue struct
s_cbranch_scc1 label_LoadExternalAddressScaleAlphaVec_StockFallback
s_load_dword s[sgprPostLoopFusedStore], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xb0
s_load_dword s39, s[sgprKernArgAddress:sgprKernArgAddress+1], 0xb4
s_branch label_LoadAddressScaleAlphaVecDone_StockFallback
label_LoadExternalAddressScaleAlphaVec_StockFallback:
s_load_dword s[sgprPostLoopFusedStore], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xd8
s_load_dword s39, s[sgprKernArgAddress:sgprKernArgAddress+1], 0xdc
label_LoadAddressScaleAlphaVecDone_StockFallback:
s_waitcnt lgkmcnt(0)                               // wait for runtime AddressScaleAlphaVec
s_or_b32 s38, s[sgprPostLoopFusedStore], s38       // bad |= AddressScaleAlphaVec[0]
s_or_b32 s38, s39, s38                             // bad |= AddressScaleAlphaVec[1] (non-null -> plain)

/* PLSIN guard-hoist: runtime AddressBias -> PLAIN NLL */
s_and_b32 s56, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s56, 2                                // ArgType == 2 uses external epilogue struct
s_cbranch_scc1 label_LoadExternalAddressBias_StockFallback
s_load_dword s[sgprPostLoopFusedStore], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xb8
s_load_dword s39, s[sgprKernArgAddress:sgprKernArgAddress+1], 0xbc
s_branch label_LoadAddressBiasDone_StockFallback
label_LoadExternalAddressBias_StockFallback:
s_load_dword s[sgprPostLoopFusedStore], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xe0
s_load_dword s39, s[sgprKernArgAddress:sgprKernArgAddress+1], 0xe4
label_LoadAddressBiasDone_StockFallback:
s_waitcnt lgkmcnt(0)                               // wait for runtime AddressBias
s_or_b32 s38, s[sgprPostLoopFusedStore], s38       // bad |= AddressBias[0]
s_or_b32 s38, s39, s38                             // bad |= AddressBias[1] (non-null -> plain)
s_or_b32 s38, s[sgprStreamKLocalStart], s38        // bad |= StreamKLocalStart (not start -> split contributor, not fused)
v_readfirstlane_b32 s56, v1                        // ItersPerTile const -> sgpr
s_cmp_lg_u32 s[sgprStreamKLocalEnd], s56           // wg did not finish this tile ?
s_cselect_b32 s38, 1, s38                          // bad |= (not finish) -> split contributor, not fused
s_cmp_eq_u32 s38, 0                                // every folded sub-guard passed ?
s_cselect_b32 s[sgprPostLoopFusedStore], 1, 0      // tentatively fuse-eligible

/* PLSIN guard-hoist: fold alpha==1 into PostLoopFusedStore */
s_cmp_eq_u32 s[sgprAlpha], 1.0                     // Alpha == 1.0 ?
s_cselect_b32 s[sgprPostLoopFusedStore], s[sgprPostLoopFusedStore], 0 // alpha != 1 -> not fused

/* PLSIN guard-hoist: fold full-tile M (WorkGroup0 < SizeX / 32) into PostLoopFusedStore */
s_lshr_b32 s39, s[sgprSizeI], 5                    // s39 = s[sgprSizeI] / 32
s_cmp_lt_u32 s[sgprWorkGroup0], s39                // full-tile in M ?
s_cselect_b32 s[sgprPostLoopFusedStore], s[sgprPostLoopFusedStore], 0 // partial M tile -> not fused

/* PLSIN guard-hoist: fold full-tile N (WorkGroup1 < SizeX / 64) into PostLoopFusedStore */
s_lshr_b32 s39, s[sgprSizeJ], 6                    // s39 = s[sgprSizeJ] / 64
s_cmp_lt_u32 s[sgprWorkGroup1], s39                // full-tile in N ?
s_cselect_b32 s[sgprPostLoopFusedStore], s[sgprPostLoopFusedStore], 0 // partial N tile -> not fused
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[44:47], v10 offset:0                // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[48:51], v12 offset:0                // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v15 offset:0                // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v17 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v15 offset:2048             // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v17 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v15 offset:4096             // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v17 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v15 offset:6144             // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[88:91], v17 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
ds_read_b32 v26, v21 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
ds_read_b32 v124, v24 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
ds_read_b32 v125, v24 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
s_cmp_le_u32 s[sgprLoopCounterL], 1                // LoopCounter LE 1?
s_cbranch_scc0 label_NoBranch_6_StockFallback                    // Only branch on scc1
// skip to NLL (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_SkipToNLL_StockFallback, 4                  // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_SkipToNLL_StockFallback
label_NoBranch_6_StockFallback:
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v8, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 nt lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 1024
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v9, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 nt lds // grBaseId = 0, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s13 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s14 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s15 offen offset:0 lds // grBaseId = 3, i= 0
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v19, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v23, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 3968
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v8, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 nt lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4992
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v9, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 nt lds // grBaseId = 2, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8064
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], 0 offen offset:128 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 10112
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s13 offen offset:128 lds // grBaseId = 5, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12160
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s14 offen offset:128 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 14208
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s15 offen offset:128 lds // grBaseId = 7, i= 0
s_cmp_le_u32 s[sgprLoopCounterL], 2                // LoopCounter LE 2?
s_cbranch_scc0 label_NoBranch_8_StockFallback                    // Only branch on scc1
// skip to NGLL (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_SkipToNGLL_StockFallback, 4                 // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_SkipToNGLL_StockFallback
label_NoBranch_8_StockFallback:
/* PRELOOP end */
/* MAINLOOP */
.align 16
label_LoopBeginL_StockFallback:
/* MAINLOOP_C0 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v26, v26, v26, v20                      // scaleMXSA[group0]: start-parity byte fix-up
s_nop 1 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[60:67], v[28:31], v26, v124 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(14)                                // Wait GR (per-subIterK): A=2 B=8 SA=1 SB=1
s_barrier                                          // Barrier
ds_read_b128 v[52:55], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[92:95], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[96:99], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v15 offset:10240          // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v17 offset:10240          // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[68:75], v[32:35], v26, v124 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
ds_read_b128 v[108:111], v15 offset:12288          // SubtileB[2, 1] subIterK=0 read=0
s_add_u32 s[sgprSrdA], s[sgprSrdA], 256            // A: advance SRD by 256 bytes
ds_read_b128 v[112:115], v17 offset:12288          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[76:83], v[36:39], v26, v125 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
ds_read_b128 v[116:119], v15 offset:14336          // SubtileB[3, 1] subIterK=0 read=0
/* Emit code to swap A GR m0 offsets */
ds_read_b128 v[120:123], v17 offset:14336          // SubtileB[3, 1] subIterK=0 read=1
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v8, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 nt lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 1024
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v9, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 nt lds // grBaseId = 0, i= 1
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s13 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s14 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s15 offen offset:0 lds // grBaseId = 3, i= 0
/* Scale SRD update: MXSA += 256 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v19, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[84:91], v[40:43], v26, v125 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[52:59], v[92:99], v[28:31], v26, v124 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(13)                                // Wait GR (per-subIterK): A=2 B=8 SA=1 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v10, v10, v11
v_xor_b32 v12, v12, v13
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v15, v15, v16
v_xor_b32 v17, v17, v18
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v21, v21, v22
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v24, v24, v25
ds_read_b128 v[44:47], v10 offset:0                // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[48:51], v12 offset:0                // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v15 offset:0                // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v17 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v15 offset:2048             // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v17 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v15 offset:4096             // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v17 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v15 offset:6144             // SubtileB[3, 0] subIterK=0 read=0
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[52:59], v[100:107], v[32:35], v26, v124 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
ds_read_b128 v[88:91], v17 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b32 v27, v21 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[52:59], v[108:115], v[36:39], v26, v125 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
ds_read_b32 v126, v24 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
/* Emit code to swap MXSB GR m0 offsets */
ds_read_b32 v127, v24 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v23, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
s_barrier                                          // Barrier
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 3968
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v8, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 nt lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4992
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v9, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 nt lds // grBaseId = 2, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8064
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], 0 offen offset:128 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 10112
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s13 offen offset:128 lds // grBaseId = 5, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12160
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s14 offen offset:128 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 14208
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s15 offen offset:128 lds // grBaseId = 7, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[52:59], v[116:123], v[40:43], v26, v125 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
/* MAINLOOP_C0 end */
s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], 1 // dec counterL (copy 0)
s_cmp_eq_u32 s[sgprLoopCounterL], 2                // counterL == 2? (copy 0 exit)
s_cbranch_scc0 label_NoBranch_12_StockFallback                   // Only branch on scc1
// copy 0 exit → NGLL_C0 (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_ExitC0_StockFallback, 4                     // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_ExitC0_StockFallback
label_NoBranch_12_StockFallback:
/* MAINLOOP_C1 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v27, v27, v27, v20                      // scaleMXSA[group0]: start-parity byte fix-up
s_nop 1 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[60:67], v[28:31], v27, v126 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(14)                                // Wait GR (per-subIterK): A=2 B=8 SA=1 SB=1
s_barrier                                          // Barrier
ds_read_b128 v[52:55], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[92:95], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[96:99], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v15 offset:10240          // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v17 offset:10240          // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[68:75], v[32:35], v27, v126 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
ds_read_b128 v[108:111], v15 offset:12288          // SubtileB[2, 1] subIterK=0 read=0
s_add_u32 s[sgprSrdA], s[sgprSrdA], 256            // A: advance SRD by 256 bytes
ds_read_b128 v[112:115], v17 offset:12288          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[76:83], v[36:39], v27, v127 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
ds_read_b128 v[116:119], v15 offset:14336          // SubtileB[3, 1] subIterK=0 read=0
/* Emit code to swap A GR m0 offsets */
ds_read_b128 v[120:123], v17 offset:14336          // SubtileB[3, 1] subIterK=0 read=1
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v8, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 nt lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 1024
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v9, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 nt lds // grBaseId = 0, i= 1
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s13 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s14 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s15 offen offset:0 lds // grBaseId = 3, i= 0
/* Scale SRD update: MXSA += 256 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v19, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[84:91], v[40:43], v27, v127 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[52:59], v[92:99], v[28:31], v27, v126 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(13)                                // Wait GR (per-subIterK): A=2 B=8 SA=1 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v10, v10, v11
v_xor_b32 v12, v12, v13
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v15, v15, v16
v_xor_b32 v17, v17, v18
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v21, v21, v22
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v24, v24, v25
ds_read_b128 v[44:47], v10 offset:0                // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[48:51], v12 offset:0                // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v15 offset:0                // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v17 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v15 offset:2048             // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v17 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v15 offset:4096             // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v17 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v15 offset:6144             // SubtileB[3, 0] subIterK=0 read=0
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[52:59], v[100:107], v[32:35], v27, v126 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
ds_read_b128 v[88:91], v17 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b32 v26, v21 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[52:59], v[108:115], v[36:39], v27, v127 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
ds_read_b32 v124, v24 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
/* Emit code to swap MXSB GR m0 offsets */
ds_read_b32 v125, v24 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v23, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
s_barrier                                          // Barrier
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 3968
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v8, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 nt lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4992
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v9, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 nt lds // grBaseId = 2, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8064
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], 0 offen offset:128 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 10112
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s13 offen offset:128 lds // grBaseId = 5, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12160
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s14 offen offset:128 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 14208
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s15 offen offset:128 lds // grBaseId = 7, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[52:59], v[116:123], v[40:43], v27, v127 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
/* MAINLOOP_C1 end */
s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], 1 // dec counterL (copy 1)
s_cmp_eq_u32 s[sgprLoopCounterL], 2                // counterL == 2? (copy 1 exit)
s_cbranch_scc0 label_LoopBeginL_StockFallback                    // restart mainloop
label_SkipMainloop_StockFallback:
label_SkipToNGLL_StockFallback:
/* NGLL_C1 */

/* PostLoopStoreInNll front guard: FUSED iff (no tail) && beta==0 && full-tile, else PLAIN */

/* Fused-store guard: FULL eligibility hoisted (no-tail && beta==0 && full-tile(M,N) && SK-owner && alpha==1 && SAV==null) -> PostLoopFusedStore, else -> label_NGLL_C1_PlainNGLL_StockFallback */
s_cmp_eq_u32 s[sgprPostLoopFusedStore], 1          // fused guard: hoisted full eligibility == 1?
s_cbranch_scc1 label_NoBranch_14_StockFallback                   // Only branch on scc0
// not eligible -> not fused (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_NGLL_C1_PlainNGLL_StockFallback, 4          // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_NGLL_C1_PlainNGLL_StockFallback
label_NoBranch_14_StockFallback:
/* NGLL_C1_PostLoopInitInNGLL */
/* NGLL_C1_INIT start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v26, v26, v26, v20                      // scaleMXSA[group0]: start-parity byte fix-up
s_nop 1 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[60:67], v[28:31], v26, v124 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
/* computeStoreVgprs */
v_lshrrev_b32 v132, 6, v[vgprSerial]               // 132 = Serial / 64
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[52:55], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[92:95], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[96:99], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v15 offset:10240          // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v17 offset:10240          // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[68:75], v[32:35], v26, v124 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_lshrrev_b32 v133, 1, v132                        // 133 = 132 / 2
v_lshlrev_b32 v129, 6, v133                        // wave coordination offset 1
ds_read_b128 v[108:111], v15 offset:12288          // SubtileB[2, 1] subIterK=0 read=0
s_add_u32 s[sgprSrdA], s[sgprSrdA], 256            // A: advance SRD by 256 bytes
ds_read_b128 v[112:115], v17 offset:12288          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[76:83], v[36:39], v26, v125 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_and_b32 v133, 15, v[vgprSerial]                  // v133 = v[vgprSerial] % 16
v_add_lshl_u32 v129, v133, v129, 0                 // coordination 1 = vwB *(wave_id1 + tid1)
ds_read_b128 v[116:119], v15 offset:14336          // SubtileB[3, 1] subIterK=0 read=0
/* Emit code to swap A GR m0 offsets */
ds_read_b128 v[120:123], v17 offset:14336          // SubtileB[3, 1] subIterK=0 read=1
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Scale SRD update: MXSA += 256 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[84:91], v[40:43], v26, v125 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
v_mul_lo_u32 v130, v129, s[sgprStrideC1J]          //  offset 1
v_mul_lo_u32 v131, v129, s[sgprStrideD1J]          //  offset 1
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[52:59], v[92:99], v[28:31], v26, v124 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_and_b32 v133, 1, v132                            // v133 = v132 % 2
v_lshlrev_b32 v133, 4, v133                        // wave coordination offset 0
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v10, v10, v11
v_xor_b32 v12, v12, v13
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v15, v15, v16
v_xor_b32 v17, v17, v18
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v21, v21, v22
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v24, v24, v25
ds_read_b128 v[44:47], v10 offset:0                // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[48:51], v12 offset:0                // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v15 offset:0                // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v17 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v15 offset:2048             // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v17 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v15 offset:4096             // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v17 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v15 offset:6144             // SubtileB[3, 0] subIterK=0 read=0
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[52:59], v[100:107], v[32:35], v26, v124 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_and_b32 v128, 63, v[vgprSerial]                  // v128 = v[vgprSerial] % 64
v_lshrrev_b32 v128, 4, v128                        // 128 = 128 / 16
ds_read_b128 v[88:91], v17 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b32 v27, v21 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[52:59], v[108:115], v[36:39], v26, v125 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
v_lshlrev_b32 v128, 2, v128                        // thread0 * continuous_output
v_add_lshl_u32 v128, v133, v128, 0                 // coordination 0 = vwA *(wave_id0 + tid0)
ds_read_b32 v126, v24 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
/* Emit code to swap MXSB GR m0 offsets */
ds_read_b32 v127, v24 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[52:59], v[116:123], v[40:43], v26, v125 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
s_mul_i32 s38, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v128, s38, v128                          // coord 0 = (tid0/MI_m)*4 + waveG0*MIB_m + MT0*SG0
/* NGLL_C1_INIT end */
s_mul_i32 s38, 64, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v129, s38, v129                          // coord 1 = (tid0%MI_m) + waveG1*MIB_n + MT1*SG1
s_branch label_NGLL_C1_PostInitNGLL_StockFallback                // PostLoopStoreInNll: PostLoopInitInNGLL done, skip plainNGLL
label_NGLL_C1_PlainNGLL_StockFallback:
/* NGLL_C1 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v26, v26, v26, v20                      // scaleMXSA[group0]: start-parity byte fix-up
s_nop 1 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[60:67], v[28:31], v26, v124 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[52:55], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[92:95], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[96:99], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v15 offset:10240          // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v17 offset:10240          // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[68:75], v[32:35], v26, v124 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
ds_read_b128 v[108:111], v15 offset:12288          // SubtileB[2, 1] subIterK=0 read=0
s_add_u32 s[sgprSrdA], s[sgprSrdA], 256            // A: advance SRD by 256 bytes
ds_read_b128 v[112:115], v17 offset:12288          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[76:83], v[36:39], v26, v125 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
ds_read_b128 v[116:119], v15 offset:14336          // SubtileB[3, 1] subIterK=0 read=0
/* Emit code to swap A GR m0 offsets */
ds_read_b128 v[120:123], v17 offset:14336          // SubtileB[3, 1] subIterK=0 read=1
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Scale SRD update: MXSA += 256 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[84:91], v[40:43], v26, v125 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[52:59], v[92:99], v[28:31], v26, v124 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v10, v10, v11
v_xor_b32 v12, v12, v13
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v15, v15, v16
v_xor_b32 v17, v17, v18
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v21, v21, v22
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v24, v24, v25
ds_read_b128 v[44:47], v10 offset:0                // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[48:51], v12 offset:0                // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v15 offset:0                // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v17 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v15 offset:2048             // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v17 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v15 offset:4096             // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v17 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v15 offset:6144             // SubtileB[3, 0] subIterK=0 read=0
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[52:59], v[100:107], v[32:35], v26, v124 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
ds_read_b128 v[88:91], v17 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b32 v27, v21 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[52:59], v[108:115], v[36:39], v26, v125 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
ds_read_b32 v126, v24 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
/* Emit code to swap MXSB GR m0 offsets */
ds_read_b32 v127, v24 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[52:59], v[116:123], v[40:43], v26, v125 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
/* NGLL_C1 end */
label_NGLL_C1_PostInitNGLL_StockFallback:
/* NLL_C1 */

/* PostLoopStoreInNll front guard: FUSED iff (no tail) && beta==0 && full-tile, else PLAIN */

/* Fused-store guard: FULL eligibility hoisted (no-tail && beta==0 && full-tile(M,N) && SK-owner && alpha==1 && SAV==null) -> PostLoopFusedStore, else -> label_NLL_C1_PlainNLL_StockFallback */
s_cmp_eq_u32 s[sgprPostLoopFusedStore], 1          // fused guard: hoisted full eligibility == 1?
s_cbranch_scc1 label_NoBranch_16_StockFallback                   // Only branch on scc0
// not eligible -> not fused (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_NLL_C1_PlainNLL_StockFallback, 4            // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_NLL_C1_PlainNLL_StockFallback
label_NoBranch_16_StockFallback:
/* NLL_C1_FUSED start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v27, v27, v27, v20                      // scaleMXSA[group0]: start-parity byte fix-up
s_nop 1 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[60:67], v[28:31], v27, v126 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
.set sgprSrdD, 72
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[52:55], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[92:95], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[96:99], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v15 offset:10240          // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v17 offset:10240          // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[68:75], v[32:35], v27, v126 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
s_nop 1                                            // alpha >= numSgprPreload, wait for kern args before
ds_read_b128 v[108:111], v15 offset:12288          // SubtileB[2, 1] subIterK=0 read=0
ds_read_b128 v[112:115], v17 offset:12288          // SubtileB[2, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[76:83], v[36:39], v27, v127 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
s_and_b32 s38, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
ds_read_b128 v[116:119], v15 offset:14336          // SubtileB[3, 1] subIterK=0 read=0
ds_read_b128 v[120:123], v17 offset:14336          // SubtileB[3, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[84:91], v[40:43], v27, v127 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
s_cmp_eq_u32 s38, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_RegularSrdInitializationDFused1_StockFallback
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_GeneralBatchedGemmSrdInitiationDFused1_StockFallback // Parallel Reduction for General Batched GEMM, Srd initialized to workspace
label_RegularSrdInitializationDFused1_StockFallback:  /// Regular SRD initialization for non-General Batched GEMM for D
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], s[sgprAddressD+0:sgprAddressD+0+1] // init SRD base address
s_branch label_GeneralBatchedGemmSrdInitiationDFused1_End_StockFallback
label_GeneralBatchedGemmSrdInitiationDFused1_StockFallback:  /// Handling General Batched GEMM SRD initialization
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], 0            // init SRD to 0
label_GeneralBatchedGemmSrdInitiationDFused1_End_StockFallback:  /// End of handling General Batched GEMM SRD initialization
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[52:59], v[92:99], v[28:31], v27, v126 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_mov_b32 s[sgprSrdD+2], BufferOOB
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v10, v10, v11
v_xor_b32 v12, v12, v13
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v15, v15, v16
v_xor_b32 v17, v17, v18
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[52:59], v[100:107], v[32:35], v27, v126 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
s_mov_b32 s[sgprSrdD+3], Srd127_96                 // Set bits 127_96 in post-loop SRD
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v21, v21, v22
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[52:59], v[108:115], v[36:39], v27, v127 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]

/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v24, v24, v25
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[52:59], v[116:123], v[40:43], v27, v127 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]

/* NLL_C1_FUSED end */
s_mul_i32 s78, MT1, s[sgprWorkGroup1]              // <- wg1*MT1
s_mul_hi_u32 s77, s78, s[sgprStrideD1J]            // ScaleD s78 by Stride
s_mul_i32 s76, s78, s[sgprStrideD1J]               // ScaleD s78 by Stride
s_lshl_b64 s[76:77], s[76:77], 1                   // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s76        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s77       // add hi to SRD

s_and_b32 s38, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
/* PostLoopStoreInNll 4d-3a: beta0/NonEdge D store inside FUSED NLL */
.set vgprValuC, 132
.set sgprAddressScaleA, 40
.set sgprAddressScaleB, 42
.set sgprAddressScaleAlphaVec, 56
.set sgprAddressBias, 60
.set sgprBiasType, 62
.set sgprBiasStride, 63
.set sgpractivationAlpha, 64
.set sgpractivationBeta, 65
.set sgprActivationType, 66
/* Check if custom structure pointer is null */
s_and_b32 s38, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s38, 2                                // ArgType == 2 ?
s_cbranch_scc1 label_LoadExternalEpilogueStruct_StockFallback    // branch if ArgType == 2
s_load_dwordx4 s[40:43], s[sgprKernArgAddress:sgprKernArgAddress+1], 160 // 160
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 176 // 176
s_load_dwordx4 s[60:63], s[sgprKernArgAddress:sgprKernArgAddress+1], 184 // 184
s_load_dwordx2 s[64:65], s[sgprKernArgAddress:sgprKernArgAddress+1], 200 // 200
s_load_dword s66, s[sgprKernArgAddress:sgprKernArgAddress+1], 208 // 208
s_branch label_LoadExternalEpilogueStructEnd_StockFallback
label_LoadExternalEpilogueStruct_StockFallback:
s_load_dwordx4 s[40:43], s[sgprKernArgAddress:sgprKernArgAddress+1], 184 // 184
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 216 // 216
s_load_dwordx4 s[60:63], s[sgprKernArgAddress:sgprKernArgAddress+1], 224 // 224
s_load_dwordx2 s[64:65], s[sgprKernArgAddress:sgprKernArgAddress+1], 256 // 256
s_load_dword s66, s[sgprKernArgAddress:sgprKernArgAddress+1], 264 // 264
label_LoadExternalEpilogueStructEnd_StockFallback:
s_cmp_eq_u32 s38, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadDFused1_StockFallback
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_GeneralBatchedGemmLoadDFused1_StockFallback
label_StridedBatchedGemmLoadDFused1_StockFallback:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s77, s[sgprWorkGroup2], s[sgprStrideDK] // ScaleD s[sgprWorkGroup2] by Stride
s_mul_i32 s76, s[sgprWorkGroup2], s[sgprStrideDK]  // ScaleD s[sgprWorkGroup2] by Stride
s_lshl_b64 s[76:77], s[76:77], 1                   // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s76        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s77       // add hi to SRD
s_branch label_GeneralBatchedGemmLoadDFused1_End_StockFallback
label_GeneralBatchedGemmLoadDFused1_StockFallback:  /// Computing the Batch Matrix's base address for General Batched GEMM
s_mul_i32 s76, 8, s[sgprWorkGroup2]                // Compute stride in bytes into Pointer Array
s_add_u32 s76, s76, s[sgprAddressD+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s77, s[sgprAddressD+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[76:77], s[76:77], 0               // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for the Matrix Address Load from the Pointer Array
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s76        // Offsetting within the Batch Matrix [Lower half of address]
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s77       // Offsetting within the Batch Matrix [Higher half of address]
s_load_dwordx2 s[76:77], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xd4 // Load batchOffsetD from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s76        // Add matrix address to SRD (low)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s77       // Add matrix address to SRD (high)
label_GeneralBatchedGemmLoadDFused1_End_StockFallback:  /// End of label GeneralBatchedGemmLoadDFused1

.set sgprSrdBias, 76
s_waitcnt 0                                        // PostLoopStoreInNll: drain NLL DS/global traffic before fused store
/* PostLoopStoreInNll init-hoist: reuse coord0/1/coutRowPtrD from PostLoopInitInNGLL */

/* PLSIN numIter<PGR: refill hoisted store coords when NGLL was skipped */
s_lshr_b32 s38, s[sgprSizesSum+0], 0x8             // numIter = SizesSum / DepthU
s_cmp_ge_u32 s38, 2                                // numIter >= PGR? (NGLL ran -> hoisted coords valid)
s_cbranch_scc1 label_PLSIN_coordsValid_StockFallback             // coords already computed by NGLL init-hoist -> skip recompute
/* computeStoreVgprs */
v_lshrrev_b32 v133, 6, v[vgprSerial]               // 133 = Serial / 64
v_lshrrev_b32 v134, 1, v133                        // 134 = 133 / 2
v_lshlrev_b32 v129, 6, v134                        // wave coordination offset 1
v_and_b32 v134, 15, v[vgprSerial]                  // v134 = v[vgprSerial] % 16
v_add_lshl_u32 v129, v134, v129, 0                 // coordination 1 = vwB *(wave_id1 + tid1)
v_mul_lo_u32 v130, v129, s[sgprStrideC1J]          //  offset 1
v_mul_lo_u32 v131, v129, s[sgprStrideD1J]          //  offset 1
v_and_b32 v134, 1, v133                            // v134 = v133 % 2
v_lshlrev_b32 v134, 4, v134                        // wave coordination offset 0
v_and_b32 v128, 63, v[vgprSerial]                  // v128 = v[vgprSerial] % 64
v_lshrrev_b32 v128, 4, v128                        // 128 = 128 / 16
v_lshlrev_b32 v128, 2, v128                        // thread0 * continuous_output
v_add_lshl_u32 v128, v134, v128, 0                 // coordination 0 = vwA *(wave_id0 + tid0)
s_mul_i32 s38, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v128, s38, v128                          // coord 0 = (tid0/MI_m)*4 + waveG0*MIB_m + MT0*SG0
s_mul_i32 s38, 64, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v129, s38, v129                          // coord 1 = (tid0%MI_m) + waveG1*MIB_n + MT1*SG1
label_PLSIN_coordsValid_StockFallback:

/******************************************/
/* Global Write Elements                  */
/******************************************/
s_waitcnt lgkmcnt(0)                               // wait for 52 bytes of kern args.
s_add_u32 s38, s[sgprWorkGroup2], 0x1
s_mul_i32 s38, s[sgprBiasStride], s38              // stride * (wg+1)
s_cmp_eq_u32 s38, 0                                // bias stride = 0?
s_cselect_b32 s38, s[sgprSizeI], s38
s_mov_b64 s[sgprSrdBias+0:sgprSrdBias+0+1], s[sgprAddressBias+0:sgprAddressBias+0+1] // init SRD base address
s_mov_b32 s[sgprSrdBias+3], Srd127_96              // Set bits 127_96 in post-loop SRD
s_cmp_eq_u64 s[sgprAddressBias+0:sgprAddressBias+0+1], 0 // AddressBias == 0 (null) ?
s_cselect_b32 s[sgprSrdBias+2], 0, s38             // num_records = (Address == 0) ? 0 : len

label_Load_Biasf32_0_StockFallback:
s_cmpk_lg_u32 s[sgprBiasType], 0                   // BiasType != 0
s_cbranch_scc1 label_Load_Biasbf16_0_StockFallback               // Branch if true

/******************************************/
/* Read vector to LDS                     */
/******************************************/
s_mul_i32 s38, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v133, s38, v[vgprSerial]                 // coord 0 = wgp0 * MT0 + thread offset
s_mul_i32 s[sgprSrdBias+2], 0x4, s[sgprSrdBias+2]  // scaled by BPE
s_mul_i32 s38, s[sgprBiasStride], s[sgprWorkGroup2] // Stride * WG
v_add_u32 v135, s38, v133                          // coord 0 = wgp0 * MT0 + thread offset + Stride * WG
v_lshlrev_b32 v135, 0x2, v135                      // Global bias address scaled by BPE
s_mul_i32 s38, 64, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v133, s38, v[vgprSerial]                 // coord 1 = wgp1 * MT1 + thread offset
buffer_load_dword v134, v135, s[sgprSrdBias:sgprSrdBias+3], 0 offen offset:0 // Load Bias
v_lshlrev_b32 v133, 0x2, v[vgprSerial]             // Local address scaled by BPE
s_barrier                                          // wait for all global loads.
s_waitcnt vmcnt(0)                                 // wait for global load
ds_write_b32 v133, v134 offset:0                   // store bias
s_branch label_Load_Bias_End_StockFallback                       // Branch to load bias end
label_Load_Biasbf16_0_StockFallback:
s_cmpk_lg_u32 s[sgprBiasType], 7                   // BiasType != 7
s_cbranch_scc1 label_Load_Bias_End_StockFallback                 // Branch if true

/******************************************/
/* Read vector to LDS                     */
/******************************************/
s_mul_i32 s38, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v133, s38, v[vgprSerial]                 // coord 0 = wgp0 * MT0 + thread offset
s_mul_i32 s[sgprSrdBias+2], 0x2, s[sgprSrdBias+2]  // scaled by BPE
s_mul_i32 s38, s[sgprBiasStride], s[sgprWorkGroup2] // Stride * WG
v_add_u32 v135, s38, v133                          // coord 0 = wgp0 * MT0 + thread offset + Stride * WG
v_lshlrev_b32 v135, 0x1, v135                      // Global bias address scaled by BPE
s_mul_i32 s38, 64, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v133, s38, v[vgprSerial]                 // coord 1 = wgp1 * MT1 + thread offset
buffer_load_short_d16 v134, v135, s[sgprSrdBias:sgprSrdBias+3], 0 offen offset:0 // Load Bias
v_lshlrev_b32 v133, 0x2, v[vgprSerial]             // Local address scaled by BPE
s_barrier                                          // wait for all global loads.
s_waitcnt vmcnt(0)                                 // wait for global load
v_cvt_f32_bf16 v134, v134 src0_sel:WORD_0          // cvt bf16 to fp32. 
ds_write_b32 v133, v134 offset:0                   // store bias
s_branch label_Load_Bias_End_StockFallback                       // Branch to load bias end
label_Load_Bias_End_StockFallback:

/* hoisted 16bit dwordx4 store lane math (wave-invariant, once per store) */
v_and_b32 v145, 63, v[vgprSerial]                  // lane_id = Serial & (WS-1)
v_lshrrev_b32 v145, 4, v145                        // lane_group = lane_id >> 4
v_lshlrev_b32 v145, 3, v145                        // vgprLaneGroupDelta = lane_group * 8
v_lshrrev_b32 v144, 3, v145                        // lane_group = vgprLaneGroupDelta >> 3
v_and_b32 v144, 1, v144                            // lane_group & 1
v_mul_lo_u32 v144, v144, 24                        // (lane_group&1)*12 rows = permlane16 row-byte delta
s_cmpk_eq_u32 s[sgprActivationType], 3             // activationType == 3
s_cbranch_scc1 label_To_Activation_Gelu_VW4_StockFallback        // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 5             // activationType == 5
s_cbranch_scc1 label_To_Activation_Relu_VW4_StockFallback        // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 6             // activationType == 6
s_cbranch_scc1 label_To_Activation_Sigmoid_VW4_StockFallback     // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 11            // activationType == 11
s_cbranch_scc1 label_To_Activation_Silu_VW4_StockFallback        // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 13            // activationType == 13
s_cbranch_scc1 label_To_Activation_Clamp_VW4_StockFallback       // Branch if true
label_To_Activation_None_VW4_StockFallback:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_None_VW4_StockFallback, 4        // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd_StockFallback
label_To_Activation_Gelu_VW4_StockFallback:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_Gelu_VW4_StockFallback, 4        // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd_StockFallback
label_To_Activation_Relu_VW4_StockFallback:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_Relu_VW4_StockFallback, 4        // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd_StockFallback
label_To_Activation_Sigmoid_VW4_StockFallback:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_Sigmoid_VW4_StockFallback, 4     // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd_StockFallback
label_To_Activation_Silu_VW4_StockFallback:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_Silu_VW4_StockFallback, 4        // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd_StockFallback
label_To_Activation_Clamp_VW4_StockFallback:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_Clamp_VW4_StockFallback, 4       // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd_StockFallback
label_ActivationSetPCAddrEnd_StockFallback:
label_GW_B0_GSU1_StockFallback:
label_GW_B0_FD0_GSU1_StockFallback:
label_GW_B0_FD0_VW4_GSU1_Then_StockFallback:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=4 */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4); (2,0,0,0:vw4); (3,0,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
s_mul_i32 s80, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v147, v128, s80
v_lshlrev_b32 v147, 0x2, v147                      // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b128 v[164:167], v147 offset:0             // load Bias
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_lshl_u32 v133, v131, v128, 1                 // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=128, coord0Vgpr=128 (multiple bpe)

/* apply mask, calc new C and issue writes */

/* permlane16 row-byte delta already hoisted out of the batch preamble */

/* 16bit dwordx4: lane_group*8 already hoisted out of the batch preamble */

s_waitcnt lgkmcnt(0)                               // dscnt(0) = 1 - 1 (bias) (interleaved)
v_mov_b32 v[vgprValuC+16], v28                     // copy MI out reg to vreg[0]
v_mov_b32 v[vgprValuC+17], v29                     // copy MI out reg to vreg[1]
v_mov_b32 v[vgprValuC+18], v30                     // copy MI out reg to vreg[2]
v_mov_b32 v[vgprValuC+19], v31                     // copy MI out reg to vreg[3]
v_pk_add_f32 v[134:135], v[164:165], v[vgprValuC+16:vgprValuC+16+1] // C += bias
v_pk_add_f32 v[136:137], v[166:167], v[vgprValuC+18:vgprValuC+18+1] // C += bias
s_swappc_b64 s[58:59], s[38:39]
v_mov_b64 v[148:149], v[134:135]
v_mov_b64 v[150:151], v[136:137]

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v142, 15, v[vgprSerial]                  // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v143, v142, s[sgprStrideD1J]          // col_in_wave * StrideD1J
v_lshlrev_b32 v142, 1, v143                        // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v142, v142, v145                         // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s80, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v142, v142, s80                          // vaddr += wg0_M_off
v_lshrrev_b32 v143, 6, v[vgprSerial]               // waveId = Serial >> 6
v_and_b32 v143, 1, v143                            // waveId0 = waveId & 1
s_mov_b32 s80, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v143, v143, s80                       // wave_M_off = waveId0 * 32
v_add_u32 v142, v142, v143                         // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v140, v[vgprValuC+16], v[vgprValuC+17] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v141, v[vgprValuC+18], v[vgprValuC+19] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[140:141], v142, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N0_end_StockFallback:  /// end of N group blockIdxN=0 (M cbranch target)
v_mov_b32 v[vgprValuC+20], v32                     // copy MI out reg to vreg[4]
v_mov_b32 v[vgprValuC+21], v33                     // copy MI out reg to vreg[5]
v_mov_b32 v[vgprValuC+22], v34                     // copy MI out reg to vreg[6]
v_mov_b32 v[vgprValuC+23], v35                     // copy MI out reg to vreg[7]
v_pk_add_f32 v[134:135], v[164:165], v[vgprValuC+20:vgprValuC+20+1] // C += bias
v_pk_add_f32 v[136:137], v[166:167], v[vgprValuC+22:vgprValuC+22+1] // C += bias
s_swappc_b64 s[58:59], s[38:39]
v_mov_b64 v[152:153], v[134:135]
v_mov_b64 v[154:155], v[136:137]
s_mul_i32 s80, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s80        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v142, 15, v[vgprSerial]                  // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v143, v142, s[sgprStrideD1J]          // col_in_wave * StrideD1J
v_lshlrev_b32 v142, 1, v143                        // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v142, v142, v145                         // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s80, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v142, v142, s80                          // vaddr += wg0_M_off
v_lshrrev_b32 v143, 6, v[vgprSerial]               // waveId = Serial >> 6
v_and_b32 v143, 1, v143                            // waveId0 = waveId & 1
s_mov_b32 s80, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v143, v143, s80                       // wave_M_off = waveId0 * 32
v_add_u32 v142, v142, v143                         // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v140, v[vgprValuC+20], v[vgprValuC+21] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v141, v[vgprValuC+22], v[vgprValuC+23] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[140:141], v142, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N1_end_StockFallback:  /// end of N group blockIdxN=1 (M cbranch target)
v_mov_b32 v[vgprValuC+24], v36                     // copy MI out reg to vreg[8]
v_mov_b32 v[vgprValuC+25], v37                     // copy MI out reg to vreg[9]
v_mov_b32 v[vgprValuC+26], v38                     // copy MI out reg to vreg[10]
v_mov_b32 v[vgprValuC+27], v39                     // copy MI out reg to vreg[11]
v_pk_add_f32 v[134:135], v[164:165], v[vgprValuC+24:vgprValuC+24+1] // C += bias
v_pk_add_f32 v[136:137], v[166:167], v[vgprValuC+26:vgprValuC+26+1] // C += bias
s_swappc_b64 s[58:59], s[38:39]
v_mov_b64 v[156:157], v[134:135]
v_mov_b64 v[158:159], v[136:137]
s_mul_i32 s80, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s80        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v142, 15, v[vgprSerial]                  // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v143, v142, s[sgprStrideD1J]          // col_in_wave * StrideD1J
v_lshlrev_b32 v142, 1, v143                        // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v142, v142, v145                         // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s80, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v142, v142, s80                          // vaddr += wg0_M_off
v_lshrrev_b32 v143, 6, v[vgprSerial]               // waveId = Serial >> 6
v_and_b32 v143, 1, v143                            // waveId0 = waveId & 1
s_mov_b32 s80, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v143, v143, s80                       // wave_M_off = waveId0 * 32
v_add_u32 v142, v142, v143                         // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v140, v[vgprValuC+24], v[vgprValuC+25] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v141, v[vgprValuC+26], v[vgprValuC+27] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[140:141], v142, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N2_end_StockFallback:  /// end of N group blockIdxN=2 (M cbranch target)
v_mov_b32 v[vgprValuC+28], v40                     // copy MI out reg to vreg[12]
v_mov_b32 v[vgprValuC+29], v41                     // copy MI out reg to vreg[13]
v_mov_b32 v[vgprValuC+30], v42                     // copy MI out reg to vreg[14]
v_mov_b32 v[vgprValuC+31], v43                     // copy MI out reg to vreg[15]
v_pk_add_f32 v[134:135], v[164:165], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[136:137], v[166:167], v[vgprValuC+30:vgprValuC+30+1] // C += bias
s_swappc_b64 s[58:59], s[38:39]
v_mov_b64 v[160:161], v[134:135]
v_mov_b64 v[162:163], v[136:137]
s_mul_i32 s80, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s80        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v142, 15, v[vgprSerial]                  // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v143, v142, s[sgprStrideD1J]          // col_in_wave * StrideD1J
v_lshlrev_b32 v142, 1, v143                        // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v142, v142, v145                         // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s80, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v142, v142, s80                          // vaddr += wg0_M_off
v_lshrrev_b32 v143, 6, v[vgprSerial]               // waveId = Serial >> 6
v_and_b32 v143, 1, v143                            // waveId0 = waveId & 1
s_mov_b32 s80, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v143, v143, s80                       // wave_M_off = waveId0 * 32
v_add_u32 v142, v142, v143                         // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v140, v[vgprValuC+28], v[vgprValuC+29] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v141, v[vgprValuC+30], v[vgprValuC+31] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[140:141], v142, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N3_end_StockFallback:  /// end of N group blockIdxN=3 (M cbranch target)
label_subtile_all_stores_end_StockFallback:  /// end of all subtile NonEdge D stores
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End_StockFallback                              // jump to end
label_GW_End_StockFallback:
.set sgprSrdD, UNDEF
.set sgprSrdBias, UNDEF
.set sgprActivationType, UNDEF
.set sgpractivationBeta, UNDEF
.set sgpractivationAlpha, UNDEF
.set sgprBiasStride, UNDEF
.set sgprBiasType, UNDEF
.set sgprAddressBias, UNDEF
.set sgprAddressScaleAlphaVec, UNDEF
.set sgprAddressScaleB, UNDEF
.set sgprAddressScaleA, UNDEF
// PostLoopStoreInNll: FUSED done, skip PLAIN NLL + exit paths -> label_SkipPostLoopStore_StockFallback (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_SkipPostLoopStore_StockFallback, 4          // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_SkipPostLoopStore_StockFallback
label_NLL_C1_PlainNLL_StockFallback:
/* NLL_C1 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v27, v27, v27, v20                      // scaleMXSA[group0]: start-parity byte fix-up
s_nop 1 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[60:67], v[28:31], v27, v126 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[52:55], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[92:95], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[96:99], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v15 offset:10240          // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v17 offset:10240          // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[68:75], v[32:35], v27, v126 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
ds_read_b128 v[108:111], v15 offset:12288          // SubtileB[2, 1] subIterK=0 read=0
ds_read_b128 v[112:115], v17 offset:12288          // SubtileB[2, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[76:83], v[36:39], v27, v127 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
ds_read_b128 v[116:119], v15 offset:14336          // SubtileB[3, 1] subIterK=0 read=0
ds_read_b128 v[120:123], v17 offset:14336          // SubtileB[3, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[84:91], v[40:43], v27, v127 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[52:59], v[92:99], v[28:31], v27, v126 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v10, v10, v11
v_xor_b32 v12, v12, v13
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v15, v15, v16
v_xor_b32 v17, v17, v18
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[52:59], v[100:107], v[32:35], v27, v126 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v21, v21, v22
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[52:59], v[108:115], v[36:39], v27, v127 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v24, v24, v25
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[52:59], v[116:123], v[40:43], v27, v127 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
/* NLL_C1 end */
label_NLL_C1_PostFusedNLL_StockFallback:
// skip other exit paths (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_SkipToEnd_StockFallback, 4                  // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_SkipToEnd_StockFallback
label_ExitC0_StockFallback:
/* NGLL_C0 */

/* PostLoopStoreInNll front guard: FUSED iff (no tail) && beta==0 && full-tile, else PLAIN */

/* Fused-store guard: FULL eligibility hoisted (no-tail && beta==0 && full-tile(M,N) && SK-owner && alpha==1 && SAV==null) -> PostLoopFusedStore, else -> label_NGLL_C0_PlainNGLL_StockFallback */
s_cmp_eq_u32 s[sgprPostLoopFusedStore], 1          // fused guard: hoisted full eligibility == 1?
s_cbranch_scc1 label_NoBranch_18_StockFallback                   // Only branch on scc0
// not eligible -> not fused (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_NGLL_C0_PlainNGLL_StockFallback, 4          // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_NGLL_C0_PlainNGLL_StockFallback
label_NoBranch_18_StockFallback:
/* NGLL_C0_PostLoopInitInNGLL */
/* NGLL_C0_INIT start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v27, v27, v27, v20                      // scaleMXSA[group0]: start-parity byte fix-up
s_nop 1 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[60:67], v[28:31], v27, v126 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
/* computeStoreVgprs */
v_lshrrev_b32 v132, 6, v[vgprSerial]               // 132 = Serial / 64
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[52:55], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[92:95], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[96:99], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v15 offset:10240          // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v17 offset:10240          // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[68:75], v[32:35], v27, v126 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_lshrrev_b32 v133, 1, v132                        // 133 = 132 / 2
v_lshlrev_b32 v129, 6, v133                        // wave coordination offset 1
ds_read_b128 v[108:111], v15 offset:12288          // SubtileB[2, 1] subIterK=0 read=0
s_add_u32 s[sgprSrdA], s[sgprSrdA], 256            // A: advance SRD by 256 bytes
ds_read_b128 v[112:115], v17 offset:12288          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[76:83], v[36:39], v27, v127 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_and_b32 v133, 15, v[vgprSerial]                  // v133 = v[vgprSerial] % 16
v_add_lshl_u32 v129, v133, v129, 0                 // coordination 1 = vwB *(wave_id1 + tid1)
ds_read_b128 v[116:119], v15 offset:14336          // SubtileB[3, 1] subIterK=0 read=0
/* Emit code to swap A GR m0 offsets */
ds_read_b128 v[120:123], v17 offset:14336          // SubtileB[3, 1] subIterK=0 read=1
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Scale SRD update: MXSA += 256 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[84:91], v[40:43], v27, v127 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
v_mul_lo_u32 v130, v129, s[sgprStrideC1J]          //  offset 1
v_mul_lo_u32 v131, v129, s[sgprStrideD1J]          //  offset 1
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[52:59], v[92:99], v[28:31], v27, v126 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_and_b32 v133, 1, v132                            // v133 = v132 % 2
v_lshlrev_b32 v133, 4, v133                        // wave coordination offset 0
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v10, v10, v11
v_xor_b32 v12, v12, v13
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v15, v15, v16
v_xor_b32 v17, v17, v18
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v21, v21, v22
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v24, v24, v25
ds_read_b128 v[44:47], v10 offset:0                // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[48:51], v12 offset:0                // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v15 offset:0                // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v17 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v15 offset:2048             // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v17 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v15 offset:4096             // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v17 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v15 offset:6144             // SubtileB[3, 0] subIterK=0 read=0
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[52:59], v[100:107], v[32:35], v27, v126 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_and_b32 v128, 63, v[vgprSerial]                  // v128 = v[vgprSerial] % 64
v_lshrrev_b32 v128, 4, v128                        // 128 = 128 / 16
ds_read_b128 v[88:91], v17 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b32 v26, v21 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[52:59], v[108:115], v[36:39], v27, v127 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
v_lshlrev_b32 v128, 2, v128                        // thread0 * continuous_output
v_add_lshl_u32 v128, v133, v128, 0                 // coordination 0 = vwA *(wave_id0 + tid0)
ds_read_b32 v124, v24 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
/* Emit code to swap MXSB GR m0 offsets */
ds_read_b32 v125, v24 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[52:59], v[116:123], v[40:43], v27, v127 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
s_mul_i32 s38, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v128, s38, v128                          // coord 0 = (tid0/MI_m)*4 + waveG0*MIB_m + MT0*SG0
/* NGLL_C0_INIT end */
s_mul_i32 s38, 64, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v129, s38, v129                          // coord 1 = (tid0%MI_m) + waveG1*MIB_n + MT1*SG1
s_branch label_NGLL_C0_PostInitNGLL_StockFallback                // PostLoopStoreInNll: PostLoopInitInNGLL done, skip plainNGLL
label_NGLL_C0_PlainNGLL_StockFallback:
/* NGLL_C0 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v27, v27, v27, v20                      // scaleMXSA[group0]: start-parity byte fix-up
s_nop 1 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[60:67], v[28:31], v27, v126 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[52:55], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[92:95], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[96:99], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v15 offset:10240          // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v17 offset:10240          // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[68:75], v[32:35], v27, v126 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
ds_read_b128 v[108:111], v15 offset:12288          // SubtileB[2, 1] subIterK=0 read=0
s_add_u32 s[sgprSrdA], s[sgprSrdA], 256            // A: advance SRD by 256 bytes
ds_read_b128 v[112:115], v17 offset:12288          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[76:83], v[36:39], v27, v127 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
ds_read_b128 v[116:119], v15 offset:14336          // SubtileB[3, 1] subIterK=0 read=0
/* Emit code to swap A GR m0 offsets */
ds_read_b128 v[120:123], v17 offset:14336          // SubtileB[3, 1] subIterK=0 read=1
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Scale SRD update: MXSA += 256 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[84:91], v[40:43], v27, v127 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[52:59], v[92:99], v[28:31], v27, v126 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v10, v10, v11
v_xor_b32 v12, v12, v13
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v15, v15, v16
v_xor_b32 v17, v17, v18
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v21, v21, v22
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v24, v24, v25
ds_read_b128 v[44:47], v10 offset:0                // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[48:51], v12 offset:0                // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v15 offset:0                // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v17 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v15 offset:2048             // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v17 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v15 offset:4096             // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v17 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v15 offset:6144             // SubtileB[3, 0] subIterK=0 read=0
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[52:59], v[100:107], v[32:35], v27, v126 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
ds_read_b128 v[88:91], v17 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b32 v26, v21 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[52:59], v[108:115], v[36:39], v27, v127 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
ds_read_b32 v124, v24 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
/* Emit code to swap MXSB GR m0 offsets */
ds_read_b32 v125, v24 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[52:59], v[116:123], v[40:43], v27, v127 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
/* NGLL_C0 end */
label_NGLL_C0_PostInitNGLL_StockFallback:
label_SkipToNLL_StockFallback:
/* NLL_C0 */

/* PostLoopStoreInNll front guard: FUSED iff (no tail) && beta==0 && full-tile, else PLAIN */

/* Fused-store guard: FULL eligibility hoisted (no-tail && beta==0 && full-tile(M,N) && SK-owner && alpha==1 && SAV==null) -> PostLoopFusedStore, else -> label_NLL_C0_PlainNLL_StockFallback */
s_cmp_eq_u32 s[sgprPostLoopFusedStore], 1          // fused guard: hoisted full eligibility == 1?
s_cbranch_scc1 label_NoBranch_20_StockFallback                   // Only branch on scc0
// not eligible -> not fused (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_NLL_C0_PlainNLL_StockFallback, 4            // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_NLL_C0_PlainNLL_StockFallback
label_NoBranch_20_StockFallback:
/* NLL_C0_FUSED start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v26, v26, v26, v20                      // scaleMXSA[group0]: start-parity byte fix-up
s_nop 1 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[60:67], v[28:31], v26, v124 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
.set sgprSrdD, 72
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[52:55], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[92:95], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[96:99], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v15 offset:10240          // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v17 offset:10240          // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[68:75], v[32:35], v26, v124 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
s_nop 1                                            // alpha >= numSgprPreload, wait for kern args before
ds_read_b128 v[108:111], v15 offset:12288          // SubtileB[2, 1] subIterK=0 read=0
ds_read_b128 v[112:115], v17 offset:12288          // SubtileB[2, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[76:83], v[36:39], v26, v125 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
s_and_b32 s38, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
ds_read_b128 v[116:119], v15 offset:14336          // SubtileB[3, 1] subIterK=0 read=0
ds_read_b128 v[120:123], v17 offset:14336          // SubtileB[3, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[84:91], v[40:43], v26, v125 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
s_cmp_eq_u32 s38, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_RegularSrdInitializationDFused2_StockFallback
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_GeneralBatchedGemmSrdInitiationDFused2_StockFallback // Parallel Reduction for General Batched GEMM, Srd initialized to workspace
label_RegularSrdInitializationDFused2_StockFallback:  /// Regular SRD initialization for non-General Batched GEMM for D
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], s[sgprAddressD+0:sgprAddressD+0+1] // init SRD base address
s_branch label_GeneralBatchedGemmSrdInitiationDFused2_End_StockFallback
label_GeneralBatchedGemmSrdInitiationDFused2_StockFallback:  /// Handling General Batched GEMM SRD initialization
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], 0            // init SRD to 0
label_GeneralBatchedGemmSrdInitiationDFused2_End_StockFallback:  /// End of handling General Batched GEMM SRD initialization
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[52:59], v[92:99], v[28:31], v26, v124 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_mov_b32 s[sgprSrdD+2], BufferOOB
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v10, v10, v11
v_xor_b32 v12, v12, v13
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v15, v15, v16
v_xor_b32 v17, v17, v18
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[52:59], v[100:107], v[32:35], v26, v124 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
s_mov_b32 s[sgprSrdD+3], Srd127_96                 // Set bits 127_96 in post-loop SRD
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v21, v21, v22
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[52:59], v[108:115], v[36:39], v26, v125 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]

/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v24, v24, v25
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[52:59], v[116:123], v[40:43], v26, v125 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]

/* NLL_C0_FUSED end */
s_mul_i32 s78, MT1, s[sgprWorkGroup1]              // <- wg1*MT1
s_mul_hi_u32 s77, s78, s[sgprStrideD1J]            // ScaleD s78 by Stride
s_mul_i32 s76, s78, s[sgprStrideD1J]               // ScaleD s78 by Stride
s_lshl_b64 s[76:77], s[76:77], 1                   // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s76        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s77       // add hi to SRD

s_and_b32 s38, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
/* PostLoopStoreInNll 4d-3a: beta0/NonEdge D store inside FUSED NLL */
.set vgprValuC, 132
.set sgprAddressScaleA, 40
.set sgprAddressScaleB, 42
.set sgprAddressScaleAlphaVec, 56
.set sgprAddressBias, 60
.set sgprBiasType, 62
.set sgprBiasStride, 63
.set sgpractivationAlpha, 64
.set sgpractivationBeta, 65
.set sgprActivationType, 66
/* Check if custom structure pointer is null */
s_and_b32 s38, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s38, 2                                // ArgType == 2 ?
s_cbranch_scc1 label_LoadExternalEpilogueStruct_1_StockFallback  // branch if ArgType == 2
s_load_dwordx4 s[40:43], s[sgprKernArgAddress:sgprKernArgAddress+1], 160 // 160
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 176 // 176
s_load_dwordx4 s[60:63], s[sgprKernArgAddress:sgprKernArgAddress+1], 184 // 184
s_load_dwordx2 s[64:65], s[sgprKernArgAddress:sgprKernArgAddress+1], 200 // 200
s_load_dword s66, s[sgprKernArgAddress:sgprKernArgAddress+1], 208 // 208
s_branch label_LoadExternalEpilogueStructEnd_1_StockFallback
label_LoadExternalEpilogueStruct_1_StockFallback:
s_load_dwordx4 s[40:43], s[sgprKernArgAddress:sgprKernArgAddress+1], 184 // 184
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 216 // 216
s_load_dwordx4 s[60:63], s[sgprKernArgAddress:sgprKernArgAddress+1], 224 // 224
s_load_dwordx2 s[64:65], s[sgprKernArgAddress:sgprKernArgAddress+1], 256 // 256
s_load_dword s66, s[sgprKernArgAddress:sgprKernArgAddress+1], 264 // 264
label_LoadExternalEpilogueStructEnd_1_StockFallback:
s_cmp_eq_u32 s38, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadDFused2_StockFallback
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_GeneralBatchedGemmLoadDFused2_StockFallback
label_StridedBatchedGemmLoadDFused2_StockFallback:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s77, s[sgprWorkGroup2], s[sgprStrideDK] // ScaleD s[sgprWorkGroup2] by Stride
s_mul_i32 s76, s[sgprWorkGroup2], s[sgprStrideDK]  // ScaleD s[sgprWorkGroup2] by Stride
s_lshl_b64 s[76:77], s[76:77], 1                   // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s76        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s77       // add hi to SRD
s_branch label_GeneralBatchedGemmLoadDFused2_End_StockFallback
label_GeneralBatchedGemmLoadDFused2_StockFallback:  /// Computing the Batch Matrix's base address for General Batched GEMM
s_mul_i32 s76, 8, s[sgprWorkGroup2]                // Compute stride in bytes into Pointer Array
s_add_u32 s76, s76, s[sgprAddressD+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s77, s[sgprAddressD+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[76:77], s[76:77], 0               // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for the Matrix Address Load from the Pointer Array
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s76        // Offsetting within the Batch Matrix [Lower half of address]
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s77       // Offsetting within the Batch Matrix [Higher half of address]
s_load_dwordx2 s[76:77], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xd4 // Load batchOffsetD from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s76        // Add matrix address to SRD (low)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s77       // Add matrix address to SRD (high)
label_GeneralBatchedGemmLoadDFused2_End_StockFallback:  /// End of label GeneralBatchedGemmLoadDFused2

.set sgprSrdBias, 76
s_waitcnt 0                                        // PostLoopStoreInNll: drain NLL DS/global traffic before fused store
/* PostLoopStoreInNll init-hoist: reuse coord0/1/coutRowPtrD from PostLoopInitInNGLL */

/* PLSIN numIter<PGR: refill hoisted store coords when NGLL was skipped */
s_lshr_b32 s38, s[sgprSizesSum+0], 0x8             // numIter = SizesSum / DepthU
s_cmp_ge_u32 s38, 2                                // numIter >= PGR? (NGLL ran -> hoisted coords valid)
s_cbranch_scc1 label_PLSIN_coordsValid_1_StockFallback           // coords already computed by NGLL init-hoist -> skip recompute
/* computeStoreVgprs */
v_lshrrev_b32 v133, 6, v[vgprSerial]               // 133 = Serial / 64
v_lshrrev_b32 v134, 1, v133                        // 134 = 133 / 2
v_lshlrev_b32 v129, 6, v134                        // wave coordination offset 1
v_and_b32 v134, 15, v[vgprSerial]                  // v134 = v[vgprSerial] % 16
v_add_lshl_u32 v129, v134, v129, 0                 // coordination 1 = vwB *(wave_id1 + tid1)
v_mul_lo_u32 v130, v129, s[sgprStrideC1J]          //  offset 1
v_mul_lo_u32 v131, v129, s[sgprStrideD1J]          //  offset 1
v_and_b32 v134, 1, v133                            // v134 = v133 % 2
v_lshlrev_b32 v134, 4, v134                        // wave coordination offset 0
v_and_b32 v128, 63, v[vgprSerial]                  // v128 = v[vgprSerial] % 64
v_lshrrev_b32 v128, 4, v128                        // 128 = 128 / 16
v_lshlrev_b32 v128, 2, v128                        // thread0 * continuous_output
v_add_lshl_u32 v128, v134, v128, 0                 // coordination 0 = vwA *(wave_id0 + tid0)
s_mul_i32 s38, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v128, s38, v128                          // coord 0 = (tid0/MI_m)*4 + waveG0*MIB_m + MT0*SG0
s_mul_i32 s38, 64, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v129, s38, v129                          // coord 1 = (tid0%MI_m) + waveG1*MIB_n + MT1*SG1
label_PLSIN_coordsValid_1_StockFallback:

/******************************************/
/* Global Write Elements                  */
/******************************************/
s_waitcnt lgkmcnt(0)                               // wait for 52 bytes of kern args.
s_add_u32 s38, s[sgprWorkGroup2], 0x1
s_mul_i32 s38, s[sgprBiasStride], s38              // stride * (wg+1)
s_cmp_eq_u32 s38, 0                                // bias stride = 0?
s_cselect_b32 s38, s[sgprSizeI], s38
s_mov_b64 s[sgprSrdBias+0:sgprSrdBias+0+1], s[sgprAddressBias+0:sgprAddressBias+0+1] // init SRD base address
s_mov_b32 s[sgprSrdBias+3], Srd127_96              // Set bits 127_96 in post-loop SRD
s_cmp_eq_u64 s[sgprAddressBias+0:sgprAddressBias+0+1], 0 // AddressBias == 0 (null) ?
s_cselect_b32 s[sgprSrdBias+2], 0, s38             // num_records = (Address == 0) ? 0 : len

label_Load_Biasf32_0_1_StockFallback:
s_cmpk_lg_u32 s[sgprBiasType], 0                   // BiasType != 0
s_cbranch_scc1 label_Load_Biasbf16_0_1_StockFallback             // Branch if true

/******************************************/
/* Read vector to LDS                     */
/******************************************/
s_mul_i32 s38, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v133, s38, v[vgprSerial]                 // coord 0 = wgp0 * MT0 + thread offset
s_mul_i32 s[sgprSrdBias+2], 0x4, s[sgprSrdBias+2]  // scaled by BPE
s_mul_i32 s38, s[sgprBiasStride], s[sgprWorkGroup2] // Stride * WG
v_add_u32 v135, s38, v133                          // coord 0 = wgp0 * MT0 + thread offset + Stride * WG
v_lshlrev_b32 v135, 0x2, v135                      // Global bias address scaled by BPE
s_mul_i32 s38, 64, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v133, s38, v[vgprSerial]                 // coord 1 = wgp1 * MT1 + thread offset
buffer_load_dword v134, v135, s[sgprSrdBias:sgprSrdBias+3], 0 offen offset:0 // Load Bias
v_lshlrev_b32 v133, 0x2, v[vgprSerial]             // Local address scaled by BPE
s_barrier                                          // wait for all global loads.
s_waitcnt vmcnt(0)                                 // wait for global load
ds_write_b32 v133, v134 offset:0                   // store bias
s_branch label_Load_Bias_End_1_StockFallback                     // Branch to load bias end
label_Load_Biasbf16_0_1_StockFallback:
s_cmpk_lg_u32 s[sgprBiasType], 7                   // BiasType != 7
s_cbranch_scc1 label_Load_Bias_End_1_StockFallback               // Branch if true

/******************************************/
/* Read vector to LDS                     */
/******************************************/
s_mul_i32 s38, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v133, s38, v[vgprSerial]                 // coord 0 = wgp0 * MT0 + thread offset
s_mul_i32 s[sgprSrdBias+2], 0x2, s[sgprSrdBias+2]  // scaled by BPE
s_mul_i32 s38, s[sgprBiasStride], s[sgprWorkGroup2] // Stride * WG
v_add_u32 v135, s38, v133                          // coord 0 = wgp0 * MT0 + thread offset + Stride * WG
v_lshlrev_b32 v135, 0x1, v135                      // Global bias address scaled by BPE
s_mul_i32 s38, 64, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v133, s38, v[vgprSerial]                 // coord 1 = wgp1 * MT1 + thread offset
buffer_load_short_d16 v134, v135, s[sgprSrdBias:sgprSrdBias+3], 0 offen offset:0 // Load Bias
v_lshlrev_b32 v133, 0x2, v[vgprSerial]             // Local address scaled by BPE
s_barrier                                          // wait for all global loads.
s_waitcnt vmcnt(0)                                 // wait for global load
v_cvt_f32_bf16 v134, v134 src0_sel:WORD_0          // cvt bf16 to fp32. 
ds_write_b32 v133, v134 offset:0                   // store bias
s_branch label_Load_Bias_End_1_StockFallback                     // Branch to load bias end
label_Load_Bias_End_1_StockFallback:

/* hoisted 16bit dwordx4 store lane math (wave-invariant, once per store) */
v_and_b32 v145, 63, v[vgprSerial]                  // lane_id = Serial & (WS-1)
v_lshrrev_b32 v145, 4, v145                        // lane_group = lane_id >> 4
v_lshlrev_b32 v145, 3, v145                        // vgprLaneGroupDelta = lane_group * 8
v_lshrrev_b32 v144, 3, v145                        // lane_group = vgprLaneGroupDelta >> 3
v_and_b32 v144, 1, v144                            // lane_group & 1
v_mul_lo_u32 v144, v144, 24                        // (lane_group&1)*12 rows = permlane16 row-byte delta
s_cmpk_eq_u32 s[sgprActivationType], 3             // activationType == 3
s_cbranch_scc1 label_To_Activation_Gelu_VW4_1_StockFallback      // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 5             // activationType == 5
s_cbranch_scc1 label_To_Activation_Relu_VW4_1_StockFallback      // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 6             // activationType == 6
s_cbranch_scc1 label_To_Activation_Sigmoid_VW4_1_StockFallback   // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 11            // activationType == 11
s_cbranch_scc1 label_To_Activation_Silu_VW4_1_StockFallback      // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 13            // activationType == 13
s_cbranch_scc1 label_To_Activation_Clamp_VW4_1_StockFallback     // Branch if true
label_To_Activation_None_VW4_1_StockFallback:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_None_VW4_1_StockFallback, 4      // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd_1_StockFallback
label_To_Activation_Gelu_VW4_1_StockFallback:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_Gelu_VW4_1_StockFallback, 4      // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd_1_StockFallback
label_To_Activation_Relu_VW4_1_StockFallback:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_Relu_VW4_1_StockFallback, 4      // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd_1_StockFallback
label_To_Activation_Sigmoid_VW4_1_StockFallback:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_Sigmoid_VW4_1_StockFallback, 4   // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd_1_StockFallback
label_To_Activation_Silu_VW4_1_StockFallback:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_Silu_VW4_1_StockFallback, 4      // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd_1_StockFallback
label_To_Activation_Clamp_VW4_1_StockFallback:
s_getpc_b64 s[38:39]                               // addr of next instr
s_add_i32 s67, label_Activation_Clamp_VW4_1_StockFallback, 4     // target branch offset
s_add_u32 s38, s38, s67                            // add target branch offset
s_addc_u32 s39, s39, 0                             // add high and carry
s_branch label_ActivationSetPCAddrEnd_1_StockFallback
label_ActivationSetPCAddrEnd_1_StockFallback:
label_GW_B0_GSU1_1_StockFallback:
label_GW_B0_FD0_GSU1_1_StockFallback:
label_GW_B0_FD0_VW4_GSU1_Then_1_StockFallback:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=4 */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4); (2,0,0,0:vw4); (3,0,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
s_mul_i32 s80, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v147, v128, s80
v_lshlrev_b32 v147, 0x2, v147                      // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b128 v[164:167], v147 offset:0             // load Bias
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_lshl_u32 v133, v131, v128, 1                 // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=128, coord0Vgpr=128 (multiple bpe)

/* apply mask, calc new C and issue writes */

/* permlane16 row-byte delta already hoisted out of the batch preamble */

/* 16bit dwordx4: lane_group*8 already hoisted out of the batch preamble */

s_waitcnt lgkmcnt(0)                               // dscnt(0) = 1 - 1 (bias) (interleaved)
v_mov_b32 v[vgprValuC+16], v28                     // copy MI out reg to vreg[0]
v_mov_b32 v[vgprValuC+17], v29                     // copy MI out reg to vreg[1]
v_mov_b32 v[vgprValuC+18], v30                     // copy MI out reg to vreg[2]
v_mov_b32 v[vgprValuC+19], v31                     // copy MI out reg to vreg[3]
v_pk_add_f32 v[134:135], v[164:165], v[vgprValuC+16:vgprValuC+16+1] // C += bias
v_pk_add_f32 v[136:137], v[166:167], v[vgprValuC+18:vgprValuC+18+1] // C += bias
s_swappc_b64 s[58:59], s[38:39]
v_mov_b64 v[148:149], v[134:135]
v_mov_b64 v[150:151], v[136:137]

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v142, 15, v[vgprSerial]                  // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v143, v142, s[sgprStrideD1J]          // col_in_wave * StrideD1J
v_lshlrev_b32 v142, 1, v143                        // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v142, v142, v145                         // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s80, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v142, v142, s80                          // vaddr += wg0_M_off
v_lshrrev_b32 v143, 6, v[vgprSerial]               // waveId = Serial >> 6
v_and_b32 v143, 1, v143                            // waveId0 = waveId & 1
s_mov_b32 s80, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v143, v143, s80                       // wave_M_off = waveId0 * 32
v_add_u32 v142, v142, v143                         // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v140, v[vgprValuC+16], v[vgprValuC+17] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v141, v[vgprValuC+18], v[vgprValuC+19] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[140:141], v142, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N0_end_1_StockFallback:  /// end of N group blockIdxN=0 (M cbranch target)
v_mov_b32 v[vgprValuC+20], v32                     // copy MI out reg to vreg[4]
v_mov_b32 v[vgprValuC+21], v33                     // copy MI out reg to vreg[5]
v_mov_b32 v[vgprValuC+22], v34                     // copy MI out reg to vreg[6]
v_mov_b32 v[vgprValuC+23], v35                     // copy MI out reg to vreg[7]
v_pk_add_f32 v[134:135], v[164:165], v[vgprValuC+20:vgprValuC+20+1] // C += bias
v_pk_add_f32 v[136:137], v[166:167], v[vgprValuC+22:vgprValuC+22+1] // C += bias
s_swappc_b64 s[58:59], s[38:39]
v_mov_b64 v[152:153], v[134:135]
v_mov_b64 v[154:155], v[136:137]
s_mul_i32 s80, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s80        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v142, 15, v[vgprSerial]                  // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v143, v142, s[sgprStrideD1J]          // col_in_wave * StrideD1J
v_lshlrev_b32 v142, 1, v143                        // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v142, v142, v145                         // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s80, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v142, v142, s80                          // vaddr += wg0_M_off
v_lshrrev_b32 v143, 6, v[vgprSerial]               // waveId = Serial >> 6
v_and_b32 v143, 1, v143                            // waveId0 = waveId & 1
s_mov_b32 s80, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v143, v143, s80                       // wave_M_off = waveId0 * 32
v_add_u32 v142, v142, v143                         // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v140, v[vgprValuC+20], v[vgprValuC+21] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v141, v[vgprValuC+22], v[vgprValuC+23] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[140:141], v142, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N1_end_1_StockFallback:  /// end of N group blockIdxN=1 (M cbranch target)
v_mov_b32 v[vgprValuC+24], v36                     // copy MI out reg to vreg[8]
v_mov_b32 v[vgprValuC+25], v37                     // copy MI out reg to vreg[9]
v_mov_b32 v[vgprValuC+26], v38                     // copy MI out reg to vreg[10]
v_mov_b32 v[vgprValuC+27], v39                     // copy MI out reg to vreg[11]
v_pk_add_f32 v[134:135], v[164:165], v[vgprValuC+24:vgprValuC+24+1] // C += bias
v_pk_add_f32 v[136:137], v[166:167], v[vgprValuC+26:vgprValuC+26+1] // C += bias
s_swappc_b64 s[58:59], s[38:39]
v_mov_b64 v[156:157], v[134:135]
v_mov_b64 v[158:159], v[136:137]
s_mul_i32 s80, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s80        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v142, 15, v[vgprSerial]                  // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v143, v142, s[sgprStrideD1J]          // col_in_wave * StrideD1J
v_lshlrev_b32 v142, 1, v143                        // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v142, v142, v145                         // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s80, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v142, v142, s80                          // vaddr += wg0_M_off
v_lshrrev_b32 v143, 6, v[vgprSerial]               // waveId = Serial >> 6
v_and_b32 v143, 1, v143                            // waveId0 = waveId & 1
s_mov_b32 s80, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v143, v143, s80                       // wave_M_off = waveId0 * 32
v_add_u32 v142, v142, v143                         // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v140, v[vgprValuC+24], v[vgprValuC+25] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v141, v[vgprValuC+26], v[vgprValuC+27] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[140:141], v142, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N2_end_1_StockFallback:  /// end of N group blockIdxN=2 (M cbranch target)
v_mov_b32 v[vgprValuC+28], v40                     // copy MI out reg to vreg[12]
v_mov_b32 v[vgprValuC+29], v41                     // copy MI out reg to vreg[13]
v_mov_b32 v[vgprValuC+30], v42                     // copy MI out reg to vreg[14]
v_mov_b32 v[vgprValuC+31], v43                     // copy MI out reg to vreg[15]
v_pk_add_f32 v[134:135], v[164:165], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[136:137], v[166:167], v[vgprValuC+30:vgprValuC+30+1] // C += bias
s_swappc_b64 s[58:59], s[38:39]
v_mov_b64 v[160:161], v[134:135]
v_mov_b64 v[162:163], v[136:137]
s_mul_i32 s80, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s80        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v142, 15, v[vgprSerial]                  // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v143, v142, s[sgprStrideD1J]          // col_in_wave * StrideD1J
v_lshlrev_b32 v142, 1, v143                        // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v142, v142, v145                         // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s80, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v142, v142, s80                          // vaddr += wg0_M_off
v_lshrrev_b32 v143, 6, v[vgprSerial]               // waveId = Serial >> 6
v_and_b32 v143, 1, v143                            // waveId0 = waveId & 1
s_mov_b32 s80, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v143, v143, s80                       // wave_M_off = waveId0 * 32
v_add_u32 v142, v142, v143                         // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v140, v[vgprValuC+28], v[vgprValuC+29] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v141, v[vgprValuC+30], v[vgprValuC+31] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[140:141], v142, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N3_end_1_StockFallback:  /// end of N group blockIdxN=3 (M cbranch target)
label_subtile_all_stores_end_1_StockFallback:  /// end of all subtile NonEdge D stores
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End_1_StockFallback                            // jump to end
label_GW_End_1_StockFallback:
.set sgprSrdD, UNDEF
.set sgprSrdBias, UNDEF
.set sgprActivationType, UNDEF
.set sgpractivationBeta, UNDEF
.set sgpractivationAlpha, UNDEF
.set sgprBiasStride, UNDEF
.set sgprBiasType, UNDEF
.set sgprAddressBias, UNDEF
.set sgprAddressScaleAlphaVec, UNDEF
.set sgprAddressScaleB, UNDEF
.set sgprAddressScaleA, UNDEF
// PostLoopStoreInNll: FUSED done, skip PLAIN NLL + exit paths -> label_SkipPostLoopStore_StockFallback (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_SkipPostLoopStore_StockFallback, 4          // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_SkipPostLoopStore_StockFallback
label_NLL_C0_PlainNLL_StockFallback:
/* NLL_C0 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v26, v26, v26, v20                      // scaleMXSA[group0]: start-parity byte fix-up
s_nop 1 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[60:67], v[28:31], v26, v124 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[52:55], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[92:95], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[96:99], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v15 offset:10240          // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v17 offset:10240          // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[68:75], v[32:35], v26, v124 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
ds_read_b128 v[108:111], v15 offset:12288          // SubtileB[2, 1] subIterK=0 read=0
ds_read_b128 v[112:115], v17 offset:12288          // SubtileB[2, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[76:83], v[36:39], v26, v125 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
ds_read_b128 v[116:119], v15 offset:14336          // SubtileB[3, 1] subIterK=0 read=0
ds_read_b128 v[120:123], v17 offset:14336          // SubtileB[3, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[84:91], v[40:43], v26, v125 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[52:59], v[92:99], v[28:31], v26, v124 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v10, v10, v11
v_xor_b32 v12, v12, v13
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v15, v15, v16
v_xor_b32 v17, v17, v18
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[52:59], v[100:107], v[32:35], v26, v124 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v21, v21, v22
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[52:59], v[108:115], v[36:39], v26, v125 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v24, v24, v25
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[52:59], v[116:123], v[40:43], v26, v125 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
/* NLL_C0 end */
label_NLL_C0_PostFusedNLL_StockFallback:
label_SkipToEnd_StockFallback:

// numIterL = LOCAL_SPLITU * min(sizeL % LOCAL_DEPTHU, DEPTHU / LOCAL_SPLITU)
s_and_b32 s[sgprLoopCounterL], 255, s[sgprSizesSum+0] // s[sgprLoopCounterL] = s[sgprSizesSum+0] % 256
v_readfirstlane_b32 s38, v1
s_cmp_lt_u32 s[sgprStreamKLocalEnd], s38           // Check if WG processes final iteration of tile
s_cmov_b32 s[sgprLoopCounterL], 0                  // This WG not completing tile
s_cmp_eq_u32 s[sgprLoopCounterL], 0                // numIterL == 0
s_mov_b32 s[sgprOrigLoopCounter], 0                // repurpose to count each localRead increment
s_cbranch_scc1 label_SkipTailLoopL_StockFallback                 // skip to end of tail loop b/c numIter==0

/* Tighten Srd{A,B}+2 for tail loop: -= (DepthU - roundUp(K_rem,1)) * bpe (* K-row stride when TLU=1) */
s_sub_u32 s56, 256, s[sgprLoopCounterL]            // delta_K = DepthU - K_rem
s_lshl_b32 s57, s56, 0                             // delta_bytes (multiple bpe)
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], s57        // SrdA+2 -= delta_bytes (tail-loop tight)
s_lshl_b32 s57, s56, 0                             // delta_bytes (multiple bpe)
s_sub_u32 s[sgprSrdB+2], s[sgprSrdB+2], s57        // SrdB+2 -= delta_bytes (tail-loop tight)
/* TAILLOOP */
v_and_b32 v85, 63, v[vgprSerial]                   // tail_kReg = Serial & 63 (Serial % 64)
v_lshrrev_b32 v85, 4, v85                          // tail_kReg >>= 4 (tail_kReg / 16)
v_lshlrev_b32 v86, 5, v85                          // laneK_0 = tail_kReg << 5 (tail_kReg * 32)
v_sub_i32 v87, s[sgprLoopCounterL], v86            // diff = rem - laneK_0 (shared across all subIterK)
/* TAILLOOP start */
/* partition=0 subIterK=0 */
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v8, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 nt lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 1024
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v9, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 nt lds // grBaseId = 0, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 3968
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v8, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 nt lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4992
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v9, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 nt lds // grBaseId = 2, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8064
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], 0 offen offset:128 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s13 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 10112
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s13 offen offset:128 lds // grBaseId = 5, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s14 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12160
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s14 offen offset:128 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s15 offen offset:0 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 14208
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdB:sgprSrdB+3], s15 offen offset:128 lds // grBaseId = 7, i= 0
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v19, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v23, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* partition=0 subIterK=1 */
ds_read_b128 v[44:47], v10 offset:0                // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[48:51], v12 offset:0                // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[52:55], v15 offset:0                // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v17 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v15 offset:2048             // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v17 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v15 offset:4096             // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v17 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v15 offset:6144             // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v17 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
ds_read_b32 v26, v21 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
ds_read_b32 v27, v24 offset:0                      // scaleMXSB[group0,K=0]: load 4B from LDS
ds_read_b32 v84, v24 offset:256                    // scaleMXSB[group1,K=0]: load 4B from LDS
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v26, v26, v26, v20                      // scaleMXSA[group0]: start-parity byte fix-up
v_cmp_lt_i32 s[38:39], v87, 1                      // mask: diff < 1 (laneK_0 >= rem)
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v85, -1, 0, s[38:39]                 // mask = (diff < 1) ? 0 : -1
v_and_b32 v26, v26, v85                            // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v27, v27, v85                            // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v84, v84, v85                            // mask scale vgpr (reuse A/B mask, subIterK=0)
s_nop 0 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[52:59], v[28:31], v26, v27 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[60:67], v[32:35], v26, v27 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[68:75], v[36:39], v26, v84 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[76:83], v[40:43], v26, v84 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
s_mov_b32 s38, 0x80                                // stage literal 128 (non-inline) for cmp src1
s_cmp_le_u32 s[sgprLoopCounterL], s38              // LoopCounter LE 128?
s_cbranch_scc0 label_NoBranch_22_StockFallback                   // Only branch on scc1
// early-exit tail after subIterK=0 (no valid K left) (long)
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_SkipTailLoopL_StockFallback, 4              // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_SkipTailLoopL_StockFallback
label_NoBranch_22_StockFallback:
/* partition=0 subIterK=2 */
ds_read_b128 v[44:47], v10 offset:4096             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[48:51], v12 offset:4096             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[52:55], v15 offset:8192             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v17 offset:8192             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[60:63], v15 offset:10240            // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[64:67], v17 offset:10240            // SubtileB[1, 1] subIterK=0 read=1
ds_read_b128 v[68:71], v15 offset:12288            // SubtileB[2, 1] subIterK=0 read=0
ds_read_b128 v[72:75], v17 offset:12288            // SubtileB[2, 1] subIterK=0 read=1
ds_read_b128 v[76:79], v15 offset:14336            // SubtileB[3, 1] subIterK=0 read=0
ds_read_b128 v[80:83], v17 offset:14336            // SubtileB[3, 1] subIterK=0 read=1
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
s_mov_b32 s56, 0x81                                // stage literal 129 (non-inline)
v_cmp_lt_i32 s[38:39], v87, s56                    // mask: diff < 129 (laneK_1 >= rem)
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v85, -1, 0, s[38:39]                 // mask = (diff < 129) ? 0 : -1
v_and_b32 v26, v26, v85                            // mask scale vgpr (reuse A/B mask, subIterK=1)
v_and_b32 v27, v27, v85                            // mask scale vgpr (reuse A/B mask, subIterK=1)
v_and_b32 v84, v84, v85                            // mask scale vgpr (reuse A/B mask, subIterK=1)
s_nop 0 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 v[28:31], v[44:51], v[52:59], v[28:31], v26, v27 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 v[32:35], v[44:51], v[60:67], v[32:35], v26, v27 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 v[36:39], v[44:51], v[68:75], v[36:39], v26, v84 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[44:51], v[76:83], v[40:43], v26, v84 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
/* TAILLOOP end */
label_SkipTailLoopL_StockFallback:
.set sgprLocalWriteBaseAddrA, UNDEF
.set sgprLocalWriteBaseAddrB, UNDEF
.set sgprLocalWriteBaseAddrMXSA, UNDEF
.set sgprLocalWriteBaseAddrMXSB, UNDEF
.set sgprSwapA, UNDEF
.set sgprSwapB, UNDEF
.set sgprSwapMXSA, UNDEF
.set sgprSwapMXSB, UNDEF
.set sgprSubtileMGuard, 13
.set sgprSubtileNGuard, 14
/*  ===============================================================  */
/*  =================== Start of post-loop code ===================  */
/*  ===============================================================  */
/* ValuC range: [28-44),  */
.set vgprValuC, 28
label_Summation_End_24_StockFallback:
.set sgprLoopCounterL, UNDEF
.set sgprOrigLoopCounter, UNDEF
.set sgprSrdA, UNDEF
.set sgprSrdB, UNDEF
.set sgprSrdMXSA, UNDEF
.set sgprSrdMXSB, UNDEF
/* load store sgprs */
.set sgprAddressScaleA, 72
.set sgprAddressScaleB, 74
.set sgprAddressScaleAlphaVec, 76
.set sgprAddressBias, 78
.set sgprBiasType, 80
.set sgprBiasStride, 81
.set sgpractivationAlpha, 82
.set sgpractivationBeta, 83
.set sgprActivationType, 84
s_cmp_eq_u32 s[sgprPostLoopFusedStore], 1          // PostLoopStoreInNll: fused owner already loaded store kernargs?
s_cbranch_scc1 label_SkipStoreSgprLoad_StockFallback             // PostLoopStoreInNll: skip redundant store-kernarg reload for fused owner
/* Check if custom structure pointer is null */
s_and_b32 s8, s[sgprArgType], 0xff                 // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s8, 2                                 // ArgType == 2 ?
s_cbranch_scc1 label_LoadExternalEpilogueStruct_2_StockFallback  // branch if ArgType == 2
s_load_dwordx8 s[72:79], s[sgprKernArgAddress:sgprKernArgAddress+1], 160 // 160
s_load_dwordx4 s[80:83], s[sgprKernArgAddress:sgprKernArgAddress+1], 192 // 192
s_load_dword s84, s[sgprKernArgAddress:sgprKernArgAddress+1], 208 // 208
s_branch label_LoadExternalEpilogueStructEnd_2_StockFallback
label_LoadExternalEpilogueStruct_2_StockFallback:
s_load_dwordx4 s[72:75], s[sgprKernArgAddress:sgprKernArgAddress+1], 184 // 184
s_load_dwordx4 s[76:79], s[sgprKernArgAddress:sgprKernArgAddress+1], 216 // 216
s_load_dwordx2 s[80:81], s[sgprKernArgAddress:sgprKernArgAddress+1], 232 // 232
s_load_dwordx2 s[82:83], s[sgprKernArgAddress:sgprKernArgAddress+1], 256 // 256
s_load_dword s84, s[sgprKernArgAddress:sgprKernArgAddress+1], 264 // 264
label_LoadExternalEpilogueStructEnd_2_StockFallback:
label_SkipStoreSgprLoad_StockFallback:
.set sgprSrdC, 60
.set sgprSrdD, 40
.set sgprSrdScaleAlphaVec, 64
.set sgprSrdBias, 88

/* Mapping of Acc register -> C Vgpr register */

/* Multiply MI out register with Alpha -> C Vgpr register */

/* Fused-store guard: FULL eligibility hoisted (no-tail && beta==0 && full-tile(M,N) && SK-owner && alpha==1 && SAV==null) -> PostLoopFusedStore, else -> label_DoPostLoopStore_StockFallback */
s_cmp_eq_u32 s[sgprPostLoopFusedStore], 1          // fused guard: hoisted full eligibility == 1?
s_cbranch_scc0 label_DoPostLoopStore_StockFallback               // not eligible -> not fused

/* FUSED NLL already stored D -> skip redundant post-loop store-init + store */
s_branch label_SkipPostLoopStore_StockFallback
label_DoPostLoopStore_StockFallback:
s_nop 1                                            // alpha >= numSgprPreload, wait for kern args before
s_and_b32 s8, s[sgprArgType], 0xff                 // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s8, 3                                 // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_RegularSrdInitializationD_StockFallback
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_GeneralBatchedGemmSrdInitiationD_StockFallback // Parallel Reduction for General Batched GEMM, Srd initialized to workspace
label_RegularSrdInitializationD_StockFallback:  /// Regular SRD initialization for non-General Batched GEMM for D
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], s[sgprAddressD+0:sgprAddressD+0+1] // init SRD base address
s_branch label_GeneralBatchedGemmSrdInitiationD_End_StockFallback
label_GeneralBatchedGemmSrdInitiationD_StockFallback:  /// Handling General Batched GEMM SRD initialization
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], 0            // init SRD to 0
label_GeneralBatchedGemmSrdInitiationD_End_StockFallback:  /// End of handling General Batched GEMM SRD initialization
s_mov_b32 s[sgprSrdD+2], BufferOOB
s_mov_b32 s[sgprSrdD+3], Srd127_96                 // Set bits 127_96 in post-loop SRD

s_and_b32 s8, s[sgprArgType], 0xff                 // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s8, 3                                 // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_RegularSrdInitializationC_StockFallback
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_GeneralBatchedGemmSrdInitiationC_StockFallback // Parallel Reduction for General Batched GEMM, Srd initialized to workspace
label_RegularSrdInitializationC_StockFallback:  /// Regular SRD initialization for non-General Batched GEMM for C
s_mov_b64 s[sgprSrdC+0:sgprSrdC+0+1], s[sgprAddressC+0:sgprAddressC+0+1] // init SRD base address
s_branch label_GeneralBatchedGemmSrdInitiationC_End_StockFallback
label_GeneralBatchedGemmSrdInitiationC_StockFallback:  /// Handling General Batched GEMM SRD initialization
s_mov_b64 s[sgprSrdC+0:sgprSrdC+0+1], 0            // init SRD to 0
label_GeneralBatchedGemmSrdInitiationC_End_StockFallback:  /// End of handling General Batched GEMM SRD initialization
s_mov_b32 s[sgprSrdC+2], BufferOOB
s_mov_b32 s[sgprSrdC+3], Srd127_96                 // Set bits 127_96 in post-loop SRD

s_mov_b32 s8, 1
s_mov_b32 s9, 1
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_BPEDone_StockFallback                       // If synchronizer, use regular output BPE
v_readfirstlane_b32 s15, v6
s_cmp_eq_u32 s15, 1                                // split == 1 ?
s_cbranch_scc1 label_BPEDone_StockFallback                       // If split == 1, use reguler output BPE
s_mov_b32 s8, 1
s_mov_b32 s9, 2
label_BPEDone_StockFallback:

s_mul_i32 s58, MT1, s[sgprWorkGroup1]              // <- wg1*MT1
s_mul_hi_u32 s57, s58, s[sgprStrideC1J]            // ScaleC s58 by Stride
s_mul_i32 s56, s58, s[sgprStrideC1J]               // ScaleC s58 by Stride
s_lshl_b64 s[56:57], s[56:57], s8                  // scale by bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s56        // add lo to SRD
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], s57       // add hi to SRD
s_mul_hi_u32 s57, s58, s[sgprStrideD1J]            // ScaleD s58 by Stride
s_mul_i32 s56, s58, s[sgprStrideD1J]               // ScaleD s58 by Stride
s_lshl_b64 s[56:57], s[56:57], s9                  // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s56        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s57       // add hi to SRD

s_and_b32 s15, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s15, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadC_StockFallback
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_GeneralBatchedGemmLoadC_StockFallback
label_StridedBatchedGemmLoadC_StockFallback:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s57, s[sgprWorkGroup2], s[sgprStrideCK] // ScaleC s[sgprWorkGroup2] by Stride
s_mul_i32 s56, s[sgprWorkGroup2], s[sgprStrideCK]  // ScaleC s[sgprWorkGroup2] by Stride
s_lshl_b64 s[56:57], s[56:57], s8                  // scale by bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s56        // add lo to SRD
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], s57       // add hi to SRD
s_branch label_GeneralBatchedGemmLoadC_End_StockFallback
label_GeneralBatchedGemmLoadC_StockFallback:  /// Computing the Batch Matrix's base address for General Batched GEMM
s_mul_i32 s56, 8, s[sgprWorkGroup2]                // Compute stride in bytes into Pointer Array
s_add_u32 s56, s56, s[sgprAddressC+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s57, s[sgprAddressC+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[56:57], s[56:57], 0               // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for the Matrix Address Load from the Pointer Array
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s56        // Offsetting within the Batch Matrix [Lower half of address]
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], s57       // Offsetting within the Batch Matrix [Higher half of address]
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xdc // Load batchOffsetC from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s56        // Add matrix address to SRD (low)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], s57       // Add matrix address to SRD (high)
label_GeneralBatchedGemmLoadC_End_StockFallback:  /// End of label GeneralBatchedGemmLoadC
s_and_b32 s15, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s15, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadD_StockFallback
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_GeneralBatchedGemmLoadD_StockFallback
label_StridedBatchedGemmLoadD_StockFallback:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s57, s[sgprWorkGroup2], s[sgprStrideDK] // ScaleD s[sgprWorkGroup2] by Stride
s_mul_i32 s56, s[sgprWorkGroup2], s[sgprStrideDK]  // ScaleD s[sgprWorkGroup2] by Stride
s_lshl_b64 s[56:57], s[56:57], s9                  // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s56        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s57       // add hi to SRD
s_branch label_GeneralBatchedGemmLoadD_End_StockFallback
label_GeneralBatchedGemmLoadD_StockFallback:  /// Computing the Batch Matrix's base address for General Batched GEMM
s_mul_i32 s56, 8, s[sgprWorkGroup2]                // Compute stride in bytes into Pointer Array
s_add_u32 s56, s56, s[sgprAddressD+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s57, s[sgprAddressD+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[56:57], s[56:57], 0               // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for the Matrix Address Load from the Pointer Array
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s56        // Offsetting within the Batch Matrix [Lower half of address]
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s57       // Offsetting within the Batch Matrix [Higher half of address]
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xd4 // Load batchOffsetD from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s56        // Add matrix address to SRD (low)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s57       // Add matrix address to SRD (high)
label_GeneralBatchedGemmLoadD_End_StockFallback:  /// End of label GeneralBatchedGemmLoadD

s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_SK_SplitSrd_StockFallback                   // Skip this block if using single-kernel stream-k fixup
v_readfirstlane_b32 s15, v6
s_cmp_eq_u32 s15, 1                                // split == 1 ?
s_cbranch_scc1 label_SK_SplitSrd_StockFallback                   // branch if split == 1
// Split Output Buffer offset: Free0 + (Free1-1)*StrideC1J + (Free2-1)*StrideCK * SplitIdx * bpe%s
s_mul_hi_u32 s57, s[sgprSizesFree+0], s[sgprSkPartialIdx] // Free0
s_mul_i32 s56, s[sgprSizesFree+0], s[sgprSkPartialIdx] // Free0
s_sub_u32 s58, s[sgprSizesFree+1], 1               // Free1
s_mul_i32 s58, s58, s[sgprSkPartialIdx]            // Free1
s_mul_hi_u32 s59, s58, s[sgprStrideC1J]            // Free1
s_mul_i32 s58, s58, s[sgprStrideC1J]               // Free1
s_add_u32 s56, s56, s58                            // Free1
s_addc_u32 s57, s57, s59                           // Free1
s_sub_u32 s58, s[sgprSizesFree+2], 1               // Free2
s_mul_i32 s58, s58, s[sgprSkPartialIdx]            // Free2
s_mul_hi_u32 s59, s58, s[sgprStrideCK]             // Free2
s_mul_i32 s58, s58, s[sgprStrideCK]                // Free2
s_add_u32 s56, s56, s58                            // Free2
s_addc_u32 s57, s57, s59                           // Free2
s_lshl_b64 s[56:57], s[56:57], 2                   // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s56        // add lo GSU offset to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s57       // add hi GSU offset to SRD
label_SK_SplitSrd_StockFallback:

/* not-LocalSplitU: global write indices */
/* computeStoreVgprs */
v_lshrrev_b32 v12, 6, v[vgprSerial]                // 12 = Serial / 64
v_lshrrev_b32 v13, 1, v12                          // 13 = 12 / 2
v_lshlrev_b32 v9, 6, v13                           // wave coordination offset 1
v_and_b32 v13, 15, v[vgprSerial]                   // v13 = v[vgprSerial] % 16
v_add_lshl_u32 v9, v13, v9, 0                      // coordination 1 = vwB *(wave_id1 + tid1)
v_mul_lo_u32 v10, v9, s[sgprStrideC1J]             //  offset 1
v_mul_lo_u32 v11, v9, s[sgprStrideD1J]             //  offset 1
v_and_b32 v13, 1, v12                              // v13 = v12 % 2
v_lshlrev_b32 v13, 4, v13                          // wave coordination offset 0
v_and_b32 v8, 63, v[vgprSerial]                    // v8 = v[vgprSerial] % 64
v_lshrrev_b32 v8, 4, v8                            // 8 = 8 / 16
v_lshlrev_b32 v8, 2, v8                            // thread0 * continuous_output
v_add_lshl_u32 v8, v13, v8, 0                      // coordination 0 = vwA *(wave_id0 + tid0)
s_mul_i32 s8, 32, s[sgprWorkGroup0]                // wgp0 * MT0
v_add_u32 v8, s8, v8                               // coord 0 = (tid0/MI_m)*4 + waveG0*MIB_m + MT0*SG0
s_mul_i32 s8, 64, s[sgprWorkGroup1]                // wgp1 * MT1
v_add_u32 v9, s8, v9                               // coord 1 = (tid0%MI_m) + waveG1*MIB_n + MT1*SG1

/******************************************/
/* Global Write Elements                  */
/******************************************/
s_waitcnt lgkmcnt(0)                               // wait for 52 bytes of kern args.
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_GSU_StockFallback                           // Branch to stream-k store code
v_readfirstlane_b32 s8, v6
s_cmp_eq_u32 s8, 1                                 // split == 1 ?
s_cbranch_scc1 label_GSU_StockFallback                           // branch if split == 1
label_GW_B0_2_StockFallback:
// GSU0 reduction (deferred)
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s15, label_GW_B0_Deferred_StockFallback, 4             // target branch offset
s_add_u32 s8, s8, s15                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_B0_Deferred_StockFallback
/* ============================================================ */
/*  GSU0 reduction block deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_Deferred_Return_StockFallback:
// GSU0 done, skip to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_KernelEnd_StockFallback, 4                  // target branch offset
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_KernelEnd_StockFallback
label_GSU_StockFallback:
.set sgprAddressScaleA, 72
.set sgprAddressScaleB, 74
.set sgprAddressScaleAlphaVec, 76
.set sgprSrdScaleAlphaVec, 64
s_mov_b32 s8, 1.0                                  // init as 1
s_cmp_eq_u64 s[sgprAddressScaleA:sgprAddressScaleA+1], 0 // s[AddressScaleA] == 0 ?
s_cbranch_scc1 label_ScaleAValid_StockFallback                   // branch if s[AddressScaleA] == 0
s_load_dword s8, s[sgprAddressScaleA:sgprAddressScaleA+1], 0 // load scaleA
label_ScaleAValid_StockFallback:
s_mov_b32 s9, 1.0                                  // init as 1
s_cmp_eq_u64 s[sgprAddressScaleB:sgprAddressScaleB+1], 0 // s[AddressScaleB] == 0 ?
s_cbranch_scc1 label_ScaleBValid_StockFallback                   // branch if s[AddressScaleB] == 0
s_load_dword s9, s[sgprAddressScaleB:sgprAddressScaleB+1], 0 // load scaleB
label_ScaleBValid_StockFallback:
s_mov_b64 s[sgprSrdScaleAlphaVec+0:sgprSrdScaleAlphaVec+0+1], s[sgprAddressScaleAlphaVec+0:sgprAddressScaleAlphaVec+0+1] // init SRD base address
s_mov_b32 s[sgprSrdScaleAlphaVec+3], Srd127_96     // Set bits 127_96 in post-loop SRD
s_cmp_eq_u64 s[sgprAddressScaleAlphaVec+0:sgprAddressScaleAlphaVec+0+1], 0 // AddressScaleAlphaVec == 0 (null) ?
s_cselect_b32 s[sgprSrdScaleAlphaVec+2], 0, s[sgprSizeI] // num_records = (Address == 0) ? 0 : len

s_mul_i32 s[sgprSrdScaleAlphaVec+2], 0x4, s[sgprSrdScaleAlphaVec+2] // ScaleAlphaVec scaled by BPE
s_add_u32 s15, s[sgprWorkGroup2], 0x1
s_mul_i32 s15, s[sgprBiasStride], s15              // stride * (wg+1)
s_cmp_eq_u32 s15, 0                                // bias stride = 0?
s_cselect_b32 s15, s[sgprSizeI], s15
s_mov_b64 s[sgprSrdBias+0:sgprSrdBias+0+1], s[sgprAddressBias+0:sgprAddressBias+0+1] // init SRD base address
s_mov_b32 s[sgprSrdBias+3], Srd127_96              // Set bits 127_96 in post-loop SRD
s_cmp_eq_u64 s[sgprAddressBias+0:sgprAddressBias+0+1], 0 // AddressBias == 0 (null) ?
s_cselect_b32 s[sgprSrdBias+2], 0, s15             // num_records = (Address == 0) ? 0 : len

label_Load_Biasf32_0_2_StockFallback:
s_cmpk_lg_u32 s[sgprBiasType], 0                   // BiasType != 0
s_cbranch_scc1 label_Load_Biasbf16_0_2_StockFallback             // Branch if true

/******************************************/
/* Read vector to LDS                     */
/******************************************/
s_mul_i32 s15, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v16, s15, v[vgprSerial]                  // coord 0 = wgp0 * MT0 + thread offset
s_mul_i32 s[sgprSrdBias+2], 0x4, s[sgprSrdBias+2]  // scaled by BPE
s_mul_i32 s15, s[sgprBiasStride], s[sgprWorkGroup2] // Stride * WG
v_add_u32 v14, s15, v16                            // coord 0 = wgp0 * MT0 + thread offset + Stride * WG
v_lshlrev_b32 v14, 0x2, v14                        // Global bias address scaled by BPE
v_lshlrev_b32 v15, 0x2, v16                        // Global scaleAlpha address scaled by BPE
s_mul_i32 s15, 64, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v16, s15, v[vgprSerial]                  // coord 1 = wgp1 * MT1 + thread offset
buffer_load_dword v12, v14, s[sgprSrdBias:sgprSrdBias+3], 0 offen offset:0 // Load Bias
buffer_load_dword v13, v15, s[sgprSrdScaleAlphaVec:sgprSrdScaleAlphaVec+3], 0 offen offset:0 // Load ScaleAlphaVec
v_lshlrev_b32 v16, 0x2, v[vgprSerial]              // Local address scaled by BPE
s_barrier                                          // wait for all global loads.
s_waitcnt vmcnt(1)                                 // wait for global load
ds_write_b32 v16, v12 offset:0                     // store bias
v_cmp_gt_u32 s[sgprAddressScaleAlphaVec:sgprAddressScaleAlphaVec+1], s[sgprSrdScaleAlphaVec+2], 0 //  == 0 ?
s_waitcnt vmcnt(0)                                 // wait for global load
s_nop 0 // hazscan: valu-sgpr-valu
v_cndmask_b32 v13, 1.0, v13, s[sgprAddressScaleAlphaVec:sgprAddressScaleAlphaVec+1] // 1. mul 1 if 0
ds_write_b32 v16, v13 offset:512                   // store scaleAlpha
s_branch label_Load_Bias_End_2_StockFallback                     // Branch to load bias end
label_Load_Biasbf16_0_2_StockFallback:
s_cmpk_lg_u32 s[sgprBiasType], 7                   // BiasType != 7
s_cbranch_scc1 label_Load_Bias_End_2_StockFallback               // Branch if true

/******************************************/
/* Read vector to LDS                     */
/******************************************/
s_mul_i32 s15, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v16, s15, v[vgprSerial]                  // coord 0 = wgp0 * MT0 + thread offset
s_mul_i32 s[sgprSrdBias+2], 0x2, s[sgprSrdBias+2]  // scaled by BPE
s_mul_i32 s15, s[sgprBiasStride], s[sgprWorkGroup2] // Stride * WG
v_add_u32 v14, s15, v16                            // coord 0 = wgp0 * MT0 + thread offset + Stride * WG
v_lshlrev_b32 v14, 0x1, v14                        // Global bias address scaled by BPE
v_lshlrev_b32 v15, 0x2, v16                        // Global scaleAlpha address scaled by BPE
s_mul_i32 s15, 64, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v16, s15, v[vgprSerial]                  // coord 1 = wgp1 * MT1 + thread offset
buffer_load_short_d16 v12, v14, s[sgprSrdBias:sgprSrdBias+3], 0 offen offset:0 // Load Bias
buffer_load_dword v13, v15, s[sgprSrdScaleAlphaVec:sgprSrdScaleAlphaVec+3], 0 offen offset:0 // Load ScaleAlphaVec
v_lshlrev_b32 v16, 0x2, v[vgprSerial]              // Local address scaled by BPE
s_barrier                                          // wait for all global loads.
s_waitcnt vmcnt(1)                                 // wait for global load
v_cvt_f32_bf16 v12, v12 src0_sel:WORD_0            // cvt bf16 to fp32. 
ds_write_b32 v16, v12 offset:0                     // store bias
v_cmp_gt_u32 s[sgprAddressScaleAlphaVec:sgprAddressScaleAlphaVec+1], s[sgprSrdScaleAlphaVec+2], 0 //  == 0 ?
s_waitcnt vmcnt(0)                                 // wait for global load
s_nop 0 // hazscan: valu-sgpr-valu
v_cndmask_b32 v13, 1.0, v13, s[sgprAddressScaleAlphaVec:sgprAddressScaleAlphaVec+1] // 1. mul 1 if 0
ds_write_b32 v16, v13 offset:512                   // store scaleAlpha
s_branch label_Load_Bias_End_2_StockFallback                     // Branch to load bias end
label_Load_Bias_End_2_StockFallback:
.set sgprAddressScaleA, UNDEF
.set sgprAddressScaleB, UNDEF
.set sgprAddressScaleAlphaVec, UNDEF
.set sgprSrdScaleAlphaVec, UNDEF
v_mov_b32 v12, s[sgprAlpha]
s_waitcnt lgkmcnt(0)                               // wait for scaleAB load
v_mul_f32 v12, v12, s8
v_mul_f32 v12, v12, s9
s_nop 0                                            // 1 wait states
s_mov_b32 s15, s[sgprAlpha]                        // Save alpha value
v_readfirstlane_b32 s[sgprAlpha], v12              // Update Alpha

/* hoisted 16bit dwordx4 store lane math (wave-invariant, once per store) */
v_and_b32 v23, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v23, 4, v23                          // lane_group = lane_id >> 4
v_lshlrev_b32 v23, 3, v23                          // vgprLaneGroupDelta = lane_group * 8
v_lshrrev_b32 v22, 3, v23                          // lane_group = vgprLaneGroupDelta >> 3
v_and_b32 v22, 1, v22                              // lane_group & 1
v_mul_lo_u32 v22, v22, 24                          // (lane_group&1)*12 rows = permlane16 row-byte delta
s_cmp_eq_u32 s[sgprStreamKLocalStart], 0           // does wg start tile?
s_cbranch_scc1 label_NoBranch_25_StockFallback                   // Only branch on scc0
s_getpc_b64 s[72:73]                               // addr of next instr
s_add_i32 s74, label_SK_Partials_3_StockFallback, 4              // target branch offset
s_add_u32 s72, s72, s74                            // add target branch offset
s_addc_u32 s73, s73, 0                             // add high and carry
s_setpc_b64 s[72:73]                               // branch to label_SK_Partials_3_StockFallback
label_NoBranch_25_StockFallback:
v_readfirstlane_b32 s72, v1
s_cmp_eq_u32 s[sgprStreamKLocalEnd], s72           // does wg finish tile?
s_cbranch_scc1 label_SK_Store_StockFallback                      // Branch if started and finished tile, go to regular store code
v_readfirstlane_b32 s74, v7
s_add_u32 s73, s74, 1                              // input partial tile index
v_readfirstlane_b32 s75, v2
v_readfirstlane_b32 s76, v3
s_mul_hi_u32 s65, s[sgprPersistentIterationEnd], s75 // s_magic mul, div alg 2
s_lshr_b32 s66, s76, 31                            // tmpS = extract abit
s_mul_i32 s64, s[sgprPersistentIterationEnd], s66  // s_magic mul, div alg 2
s_add_u32 s64, s64, s65
s_and_b32 s66, s76, 2147483647                     // tmpS = remove abit to final shift
s_lshr_b32 s64, s64, s66                           // sMagicDiv Alg 2
s_mul_i32 s64, s64, s72                            // start iteration of partial tile
s_sub_u32 s74, s[sgprPersistentIterationEnd], s64  // calc iterations completed by this WG
label_SK_Fixup_StockFallback:
s_lshl_b32 s64, s73, 2                             // flag offset based on physical partial slot
s_waitcnt vmcnt(0)                                 // acquire: drain before reading partials
v_mov_b32 v25, 0                                   // zero vaddr offset
s_mov_b64 s[92:93], s[sgprAddressFlags:sgprAddressFlags+1]
s_mov_b32 s94, BufferOOB
s_mov_b32 s95, Srd127_96
buffer_load_dword v17, v25, s[92:95], s64 offen offset:0 sc0 sc1 // acquire: get flag (VMEM)
s_waitcnt vmcnt(0)                                 // acquire: wait VMEM flag load
v_readfirstlane_b32 s66, v17                       // move VMEM flag to SGPR for compare
s_cmp_eq_u32 s66, 1                                // check if ready
s_cbranch_scc0 label_SK_Fixup_StockFallback                      // if flag not set, wait and check again
s_waitcnt vmcnt(0)                                 // acquire: drain before reading partials
s_barrier                                          // wait for all workgroups before resetting flag
v_readfirstlane_b32 s66, v[vgprSerial]             // Wave 0 updates flags
s_cmp_eq_u32 s66, 0                                // Check for wave 0
s_cbranch_scc0 label_SK_SkipFlagReset_StockFallback              // Skip flag reset
v_mov_b32 v17, s66                                 // move flag value to vgpr
v_mov_b32 v25, 0                                   // zero vaddr offset
s_mov_b64 s[92:93], s[sgprAddressFlags:sgprAddressFlags+1]
s_mov_b32 s94, BufferOOB
s_mov_b32 s95, Srd127_96
s_sub_u32 s76, 0, exec_lo
s_subb_u32 s77, 0, exec_hi
s_and_saveexec_b64 s[76:77], s[76:77]
buffer_store_dword v17, v25, s[92:95], s64 offen offset:0 sc0 sc1 // reset flag
s_waitcnt vmcnt(0)                                 // release: wait for partials stores before flag
s_mov_b64 exec, s[76:77]
label_SK_SkipFlagReset_StockFallback:
label_Fixup_E0_StockFallback:
// jump to deferred fixup block
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_Fixup_E0_Deferred_StockFallback, 4          // target branch offset
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_Fixup_E0_Deferred_StockFallback
/* ============================================================ */
/*  Fixup block deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_Fixup_E0_Deferred_Return_StockFallback:
v_readfirstlane_b32 s64, v6
v_readfirstlane_b32 s66, v1
s_mul_i32 s64, s64, s66
v_readfirstlane_b32 s65, v4
v_readfirstlane_b32 s66, v5
s_mul_i32 s65, s65, s66
s_sub_u32 s64, s64, s65                            // skTiles * ItersPerTile - SKItersPerWG * skGrid
v_readfirstlane_b32 s66, v3                        // USO: read MagicShiftItersPerTile from VGPR cache
s_bitcmp1_b32 s66, 29                              // USO on? (bit 29 of MagicShiftItersPerTile); off -> historical global peer size
s_cbranch_scc0 label_SK_PeerGlobal_StockFallback                 // USO off -> historical global mapping
v_readfirstlane_b32 s66, v6
v_readfirstlane_b32 s67, v5
s_cmp_eq_u32 s66, 0                                // skTiles == 0?
s_cbranch_scc1 label_SK_PeerNoTiles_StockFallback                // global peer size
v_cvt_f32_u32 v25, s66                             // skGrid % skTiles
v_rcp_iflag_f32 v25, v25                           // skGrid % skTiles
v_mov_b32 v26, 0x4f7ffffe                          // 2^32 - 512
v_mul_f32 v25, v26, v25                            // 2^32 / divisor
v_cvt_u32_f32 v25, v25                             // skGrid % skTiles
v_mul_lo_u32 v26, v25, s66                         // refine 2^32 / divisor
v_sub_u32 v26, 0, v26                              // refine 2^32 / divisor
v_mul_hi_u32 v26, v25, v26                         // refine 2^32 / divisor
v_add_u32 v25, v25, v26                            // refine 2^32 / divisor
v_mul_hi_u32 v25, s67, v25                         // skGrid % skTiles
v_mul_lo_u32 v26, v25, s66                         // skGrid % skTiles
v_sub_u32 v26, s67, v26                            // skGrid % skTiles
v_cmpx_ge_u32 exec, v26, s66                       // remainder >= divisor?
v_add_u32 v25, 1, v25                              // quotient + 1
v_sub_u32 v26, v26, s66                            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v26, s66                       // remainder >= divisor?
v_add_u32 v25, 1, v25                              // quotient + 1
v_sub_u32 v26, v26, s66                            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s65, v25                       // quotient
v_readfirstlane_b32 s65, v26                       // remainder
s_cmp_eq_u32 s65, 0                                // skGrid % skTiles == 0?
s_cbranch_scc0 label_SK_PeerGlobal_StockFallback                 // ragged -> global peer
label_SK_PeerPerTile_StockFallback:
v_readfirstlane_b32 s66, v6
v_readfirstlane_b32 s67, v5
s_nop 0 // hazscan: valu-sgpr-valu
v_cvt_f32_u32 v25, s66                             // F = skGrid / skTiles
v_rcp_iflag_f32 v25, v25                           // F = skGrid / skTiles
v_mov_b32 v26, 0x4f7ffffe                          // 2^32 - 512
v_mul_f32 v25, v26, v25                            // 2^32 / divisor
v_cvt_u32_f32 v25, v25                             // F = skGrid / skTiles
v_mul_lo_u32 v26, v25, s66                         // refine 2^32 / divisor
v_sub_u32 v26, 0, v26                              // refine 2^32 / divisor
v_mul_hi_u32 v26, v25, v26                         // refine 2^32 / divisor
v_add_u32 v25, v25, v26                            // refine 2^32 / divisor
v_mul_hi_u32 v25, s67, v25                         // F = skGrid / skTiles
v_mul_lo_u32 v26, v25, s66                         // F = skGrid / skTiles
v_sub_u32 v26, s67, v26                            // F = skGrid / skTiles
v_cmpx_ge_u32 exec, v26, s66                       // remainder >= divisor?
v_add_u32 v25, 1, v25                              // quotient + 1
v_sub_u32 v26, v26, s66                            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v26, s66                       // remainder >= divisor?
v_add_u32 v25, 1, v25                              // quotient + 1
v_sub_u32 v26, v26, s66                            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s65, v25                       // quotient
s_mov_b32 s64, s65                                 // F = skGrid / skTiles
v_readfirstlane_b32 s66, v4
v_cvt_f32_u32 v25, s64                             // s = cta % F
v_rcp_iflag_f32 v25, v25                           // s = cta % F
v_mov_b32 v26, 0x4f7ffffe                          // 2^32 - 512
v_mul_f32 v25, v26, v25                            // 2^32 / divisor
v_cvt_u32_f32 v25, v25                             // s = cta % F
v_mul_lo_u32 v26, v25, s64                         // refine 2^32 / divisor
v_sub_u32 v26, 0, v26                              // refine 2^32 / divisor
v_mul_hi_u32 v26, v25, v26                         // refine 2^32 / divisor
v_add_u32 v25, v25, v26                            // refine 2^32 / divisor
v_mul_hi_u32 v25, s73, v25                         // s = cta % F
v_mul_lo_u32 v26, v25, s64                         // s = cta % F
v_sub_u32 v26, s73, v26                            // s = cta % F
v_cmpx_ge_u32 exec, v26, s64                       // remainder >= divisor?
v_add_u32 v25, 1, v25                              // quotient + 1
v_sub_u32 v26, v26, s64                            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v26, s64                       // remainder >= divisor?
v_add_u32 v25, 1, v25                              // quotient + 1
v_sub_u32 v26, v26, s64                            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s65, v25                       // quotient
v_readfirstlane_b32 s65, v26                       // remainder
v_readfirstlane_b32 s67, v1
s_mul_i32 s64, s64, s66                            // F * SKItersPerWG
s_sub_u32 s64, s67, s64                            // remI = ItersPerTile - F*W
s_cmp_lt_u32 s65, s64                              // s < remI?
s_cselect_b32 s65, 1, 0                            // extra iter within tile
s_add_u32 s65, s66, s65                            // chunk = W + (s < remI)
s_branch label_SK_PeerDone_StockFallback                         // skip global peer
label_SK_PeerNoTiles_StockFallback:
label_SK_PeerGlobal_StockFallback:
v_readfirstlane_b32 s66, v4
s_add_u32 s65, s66, 1                              // Add extra iter
s_cmp_lt_u32 s73, s64                              // Check if next WG had an extra iteration
s_cselect_b32 s65, s65, s66                        // Select correct number of iterations for next WG
label_SK_PeerDone_StockFallback:
s_add_u32 s74, s74, s65                            // next partial tile iteration
s_add_u32 s73, s73, 1                              // next partial tile index
v_readfirstlane_b32 s64, v1
s_cmp_lt_u32 s74, s64                              // done loading partial tiles?
s_cbranch_scc1 label_SK_Fixup_StockFallback                      // Branch to continue fixup loop
label_SK_Store_StockFallback:
s_cmpk_eq_u32 s[sgprBeta], 0                       // Beta == 0
s_cbranch_scc0 label_GW_B1_GSU1_StockFallback                    // Branch if Beta is not zero

label_GW_B0_GSU1_2_StockFallback:
label_GW_B0_FD0_GSU1_2_StockFallback:

/* Edge/NonEdge store path check (M): subtile-aligned remainder -> NonEdge paired store; unaligned -> Edge scalar store */
s_and_b32 s64, 31, s[sgprSizeI]                    // s64 = s[sgprSizeI] % 32
s_add_u32 s65, -0x1, s[sgprNumWorkGroups0]
s_cmp_ge_u32 s[sgprWorkGroup0], s65                // wg0 >= nwg0-1 ?
s_cselect_b32 s64, s64, 0                          // myRem = last WG ? rem : 0
s_and_b32 s64, s64, 7                              // myRem % 8 (subtile alignment check)
s_cmpk_gt_u32 s64, 0                               // not subtile-aligned → edge
s_cbranch_scc1 label_GW_B0_FD0_VW4_GSU1_Else_2_StockFallback     // jump to edge if not subtile-aligned

/* Edge/NonEdge store path check (N (isSize1)): subtile-aligned remainder -> NonEdge paired store; unaligned -> Edge scalar store */
s_and_b32 s64, 63, s[sgprSizeJ]                    // s64 = s[sgprSizeJ] % 64
s_add_u32 s65, -0x1, s[sgprNumWorkGroups1]
s_cmp_ge_u32 s[sgprWorkGroup1], s65                // wg1 >= nwg1-1 ?
s_cselect_b32 s64, s64, 0                          // myRem = last WG ? rem : 0
s_and_b32 s64, s64, 0                              // myRem % 1 (subtile alignment check)
s_cmpk_gt_u32 s64, 0                               // not subtile-aligned → edge
s_cbranch_scc1 label_GW_B0_FD0_VW4_GSU1_Then_2_StockFallback     // jump to edge if not subtile-aligned
label_GW_B0_FD0_VW4_GSU1_NonEdge_2_StockFallback:
s_cmpk_eq_u32 s[sgprActivationType], 3             // activationType == 3
s_cbranch_scc1 label_To_Activation_Gelu_VW4_2_beta_0_1_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 5             // activationType == 5
s_cbranch_scc1 label_To_Activation_Relu_VW4_2_beta_0_1_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 6             // activationType == 6
s_cbranch_scc1 label_To_Activation_Sigmoid_VW4_2_beta_0_1_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 11            // activationType == 11
s_cbranch_scc1 label_To_Activation_Silu_VW4_2_beta_0_1_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 13            // activationType == 13
s_cbranch_scc1 label_To_Activation_Clamp_VW4_2_beta_0_1_StockFallback // Branch if true
label_To_Activation_None_VW4_2_beta_0_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_None_VW4_2_StockFallback, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_7_StockFallback
label_To_Activation_Gelu_VW4_2_beta_0_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Gelu_VW4_2_StockFallback, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_7_StockFallback
label_To_Activation_Relu_VW4_2_beta_0_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Relu_VW4_2_StockFallback, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_7_StockFallback
label_To_Activation_Sigmoid_VW4_2_beta_0_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Sigmoid_VW4_2_StockFallback, 4   // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_7_StockFallback
label_To_Activation_Silu_VW4_2_beta_0_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Silu_VW4_2_StockFallback, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_7_StockFallback
label_To_Activation_Clamp_VW4_2_beta_0_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Clamp_VW4_2_StockFallback, 4     // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_7_StockFallback
label_ActivationSetPCAddrEnd_7_StockFallback:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=4 */

/* UseSubtileImpl NonEdge guards: numValidD1Steps (MatrixInstM=16) and numValid16NBlocks */
v_readfirstlane_b32 s64, v[vgprSerial]             // lane 0 serial of this wave
s_lshr_b32 s64, s64, 6                             // waveId = serial >> 6
s_and_b32 s64, s64, 1                              // waveIdM = waveId & (numWavesM-1=1)
/* M-guard: numValidD1Steps = min(ceil(max(validM-waveBase,0)/16), MIWaveTile[0]=1) */
s_mul_i32 s[sgprSubtileMGuard], s[sgprWorkGroup0], 32 // WG0 * MT0
s_mul_i32 s64, s64, 16                             // waveBase = waveIdM * waveGroupM(16)
s_add_u32 s64, s64, s[sgprSubtileMGuard]           // totalMOffset = waveBase + WG0*MT0
s_sub_u32 s[sgprSubtileMGuard], s[sgprSizeI], s64  // validM_wave = SizeI - totalMOffset; SCC=1 if OOB
s_cselect_b32 s[sgprSubtileMGuard], 0, s[sgprSubtileMGuard] // remainder = 0 if OOB
s_min_u32 s64, s[sgprSubtileMGuard], 16            // validM_wave = min(remainder, waveGroupM=16) (precomputed for exec mask)
s_add_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 15 // ceil: remainder + (16-1)
s_lshr_b32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 4 // numValidD1Steps = ceil(remainder / 16)
s_min_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 1 // clamp to MIWaveTile[0]=1
/* N-guard: numValid16NBlocks = min(max(validN-waveBaseN,0), waveSpanN=64) >> 4 */
s_mul_i32 s[sgprSubtileNGuard], s[sgprWorkGroup1], 64 // WG1 * MT1
s_sub_u32 s[sgprSubtileNGuard], s[sgprSizeJ], s[sgprSubtileNGuard] // validN = SizeJ - WG1*MT1
s_sub_u32 s65, s[sgprSubtileNGuard], 64            // validN_wave - waveSpanN; SCC=1 if validN_wave < waveSpanN
s_cselect_b32 s[sgprSubtileNGuard], s[sgprSubtileNGuard], 64 // min(validN_wave, waveSpanN)
/* SubtileStoreAlign8: SubtileNGuard stores clamped (not >>4) for arbitrary N mask */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4); (2,0,0,0:vw4); (3,0,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v26, v8, s72
v_lshlrev_b32 v26, 0x2, v26                        // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b128 v[60:63], v26 offset:0                // load Bias
ds_read_b128 v[64:67], v26 offset:512              // load scaleAlpha
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_lshl_u32 v17, v11, v8, 1                     // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=8, coord0Vgpr=8 (multiple bpe)

/* rC *= alpha batchElements=[(0, 0, 0, 0), (1, 0, 0, 0), (2, 0, 0, 0), (3, 0, 0, 0)] */
v_mul_f32 v[vgprValuC+16], s[sgprAlpha], v[vgprValuC+0] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+17], s[sgprAlpha], v[vgprValuC+1] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+18], s[sgprAlpha], v[vgprValuC+2] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+19], s[sgprAlpha], v[vgprValuC+3] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+20], s[sgprAlpha], v[vgprValuC+4] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+21], s[sgprAlpha], v[vgprValuC+5] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+22], s[sgprAlpha], v[vgprValuC+6] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+23], s[sgprAlpha], v[vgprValuC+7] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+24], s[sgprAlpha], v[vgprValuC+8] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+25], s[sgprAlpha], v[vgprValuC+9] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+26], s[sgprAlpha], v[vgprValuC+10] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+27], s[sgprAlpha], v[vgprValuC+11] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+28], s[sgprAlpha], v[vgprValuC+12] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+29], s[sgprAlpha], v[vgprValuC+13] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+30], s[sgprAlpha], v[vgprValuC+14] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+31], s[sgprAlpha], v[vgprValuC+15] // Multiply MI out reg with alpha

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16

/* permlane16 row-byte delta already hoisted out of the batch preamble */

/* 16bit dwordx4: lane_group*8 already hoisted out of the batch preamble */

s_waitcnt lgkmcnt(0)                               // dscnt(0) = 2 - 1 (bias) - 1 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], v[64:65], v[vgprValuC+16:vgprValuC+16+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], v[66:67], v[vgprValuC+18:vgprValuC+18+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+16:vgprValuC+16+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+18:vgprValuC+18+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[44:45], v[12:13]
v_mov_b64 v[46:47], v[14:15]
s_cmpk_gt_u32 s[sgprSubtileNGuard], 0              // quick-exit: clamped > 0? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_3_StockFallback      // quick-exit: N OOB at blockIdxN=0, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N0_end_3_StockFallback  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v20, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v21, v20, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v20, 1, v21                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v20, v20, v23                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s72, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v20, v20, s72                            // vaddr += wg0_M_off
v_lshrrev_b32 v21, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v21, 1, v21                              // waveId0 = waveId & 1
s_mov_b32 s72, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v21, v21, s72                         // wave_M_off = waveId0 * 32
v_add_u32 v20, v20, v21                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v18, v[vgprValuC+16], v[vgprValuC+17] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v19, v[vgprValuC+18], v[vgprValuC+19] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[72:73], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_4_StockFallback               // interior M block -> mask stays -1
s_lshl_b32 s74, s64, 2                             // validM_wave * 4
s_sub_u32 s74, 64, s74                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[72:73], -1, s74                       // M mask = -1 >> shiftAmt
label_align8_m_done_4_StockFallback:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_4_StockFallback               // interior N block -> mask unchanged
s_and_b32 s74, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_4_StockFallback               // partialN==0 -> full 16-col block
s_lshl_b32 s74, 1, s74                             // 1 << partialN
s_sub_u32 s74, s74, 1                              // (1 << partialN) - 1
s_lshl_b32 s75, s74, 16                            // replicate to hi16
s_or_b32 s74, s74, s75                             // N mask word = lo16 | hi16
s_and_b32 s72, s72, s74                            // mask_lo &= N mask
s_and_b32 s73, s73, s74                            // mask_hi &= N mask
label_align8_n_full_4_StockFallback:
label_align8_n_done_4_StockFallback:
s_mov_b64 exec, s[72:73]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[18:19], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N0_end_3_StockFallback:  /// end of N group blockIdxN=0 (M cbranch target)
v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], v[64:65], v[vgprValuC+20:vgprValuC+20+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], v[66:67], v[vgprValuC+22:vgprValuC+22+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+20:vgprValuC+20+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+22:vgprValuC+22+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[48:49], v[12:13]
v_mov_b64 v[50:51], v[14:15]
s_mul_i32 s72, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s72        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // quick-exit: clamped > 16? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_3_StockFallback      // quick-exit: N OOB at blockIdxN=1, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N1_end_3_StockFallback  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v20, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v21, v20, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v20, 1, v21                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v20, v20, v23                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s72, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v20, v20, s72                            // vaddr += wg0_M_off
v_lshrrev_b32 v21, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v21, 1, v21                              // waveId0 = waveId & 1
s_mov_b32 s72, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v21, v21, s72                         // wave_M_off = waveId0 * 32
v_add_u32 v20, v20, v21                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v18, v[vgprValuC+20], v[vgprValuC+21] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v19, v[vgprValuC+22], v[vgprValuC+23] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[72:73], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_5_StockFallback               // interior M block -> mask stays -1
s_lshl_b32 s74, s64, 2                             // validM_wave * 4
s_sub_u32 s74, 64, s74                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[72:73], -1, s74                       // M mask = -1 >> shiftAmt
label_align8_m_done_5_StockFallback:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_5_StockFallback               // interior N block -> mask unchanged
s_and_b32 s74, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_5_StockFallback               // partialN==0 -> full 16-col block
s_lshl_b32 s74, 1, s74                             // 1 << partialN
s_sub_u32 s74, s74, 1                              // (1 << partialN) - 1
s_lshl_b32 s75, s74, 16                            // replicate to hi16
s_or_b32 s74, s74, s75                             // N mask word = lo16 | hi16
s_and_b32 s72, s72, s74                            // mask_lo &= N mask
s_and_b32 s73, s73, s74                            // mask_hi &= N mask
label_align8_n_full_5_StockFallback:
label_align8_n_done_5_StockFallback:
s_mov_b64 exec, s[72:73]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[18:19], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N1_end_3_StockFallback:  /// end of N group blockIdxN=1 (M cbranch target)
v_pk_mul_f32 v[vgprValuC+24:vgprValuC+24+1], v[64:65], v[vgprValuC+24:vgprValuC+24+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+26:vgprValuC+26+1], v[66:67], v[vgprValuC+26:vgprValuC+26+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+24:vgprValuC+24+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+26:vgprValuC+26+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[52:53], v[12:13]
v_mov_b64 v[54:55], v[14:15]
s_mul_i32 s72, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s72        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // quick-exit: clamped > 32? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_3_StockFallback      // quick-exit: N OOB at blockIdxN=2, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N2_end_3_StockFallback  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v20, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v21, v20, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v20, 1, v21                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v20, v20, v23                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s72, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v20, v20, s72                            // vaddr += wg0_M_off
v_lshrrev_b32 v21, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v21, 1, v21                              // waveId0 = waveId & 1
s_mov_b32 s72, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v21, v21, s72                         // wave_M_off = waveId0 * 32
v_add_u32 v20, v20, v21                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v18, v[vgprValuC+24], v[vgprValuC+25] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v19, v[vgprValuC+26], v[vgprValuC+27] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[72:73], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_6_StockFallback               // interior M block -> mask stays -1
s_lshl_b32 s74, s64, 2                             // validM_wave * 4
s_sub_u32 s74, 64, s74                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[72:73], -1, s74                       // M mask = -1 >> shiftAmt
label_align8_m_done_6_StockFallback:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_6_StockFallback               // interior N block -> mask unchanged
s_and_b32 s74, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_6_StockFallback               // partialN==0 -> full 16-col block
s_lshl_b32 s74, 1, s74                             // 1 << partialN
s_sub_u32 s74, s74, 1                              // (1 << partialN) - 1
s_lshl_b32 s75, s74, 16                            // replicate to hi16
s_or_b32 s74, s74, s75                             // N mask word = lo16 | hi16
s_and_b32 s72, s72, s74                            // mask_lo &= N mask
s_and_b32 s73, s73, s74                            // mask_hi &= N mask
label_align8_n_full_6_StockFallback:
label_align8_n_done_6_StockFallback:
s_mov_b64 exec, s[72:73]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[18:19], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N2_end_3_StockFallback:  /// end of N group blockIdxN=2 (M cbranch target)
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[64:65], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[66:67], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+30:vgprValuC+30+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[56:57], v[12:13]
v_mov_b64 v[58:59], v[14:15]
s_mul_i32 s72, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s72        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // quick-exit: clamped > 48? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_3_StockFallback      // quick-exit: N OOB at blockIdxN=3, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N3_end_3_StockFallback  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v20, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v21, v20, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v20, 1, v21                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v20, v20, v23                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s72, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v20, v20, s72                            // vaddr += wg0_M_off
v_lshrrev_b32 v21, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v21, 1, v21                              // waveId0 = waveId & 1
s_mov_b32 s72, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v21, v21, s72                         // wave_M_off = waveId0 * 32
v_add_u32 v20, v20, v21                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v18, v[vgprValuC+28], v[vgprValuC+29] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v19, v[vgprValuC+30], v[vgprValuC+31] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[72:73], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_7_StockFallback               // interior M block -> mask stays -1
s_lshl_b32 s74, s64, 2                             // validM_wave * 4
s_sub_u32 s74, 64, s74                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[72:73], -1, s74                       // M mask = -1 >> shiftAmt
label_align8_m_done_7_StockFallback:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // clamped > 64? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_7_StockFallback               // interior N block -> mask unchanged
s_and_b32 s74, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_7_StockFallback               // partialN==0 -> full 16-col block
s_lshl_b32 s74, 1, s74                             // 1 << partialN
s_sub_u32 s74, s74, 1                              // (1 << partialN) - 1
s_lshl_b32 s75, s74, 16                            // replicate to hi16
s_or_b32 s74, s74, s75                             // N mask word = lo16 | hi16
s_and_b32 s72, s72, s74                            // mask_lo &= N mask
s_and_b32 s73, s73, s74                            // mask_hi &= N mask
label_align8_n_full_7_StockFallback:
label_align8_n_done_7_StockFallback:
s_mov_b64 exec, s[72:73]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[18:19], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N3_end_3_StockFallback:  /// end of N group blockIdxN=3 (M cbranch target)
label_subtile_all_stores_end_3_StockFallback:  /// end of all subtile NonEdge D stores
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End_3_StockFallback                            // jump to end
label_GW_B0_FD0_VW4_GSU1_NonEdgeEnd_2_StockFallback:
label_GW_B0_FD0_VW4_GSU1_Then_2_StockFallback:
// edge store (deferred)
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B0_FD0_VW4_Then_Deferred_3_StockFallback, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_5_StockFallback             // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_3_StockFallback
label_ThenDeferredDir_5_StockFallback:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_3_StockFallback
/* ============================================================ */
/*  Edge store B0 FD0 VW4 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_FD0_VW4_Then_Deferred_Return_3_StockFallback:
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_End_3_StockFallback, 4                   // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_5_StockFallback       // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_End_3_StockFallback
label_ThenDeferredReturnDir_5_StockFallback:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_End_3_StockFallback
label_GW_B0_FD0_VW4_GSU1_Else_2_StockFallback:
label_GW_B0_FD0_VW1_GSU1_Else_StockFallback:
label_GW_B0_FD0_VW1_GSU1_Then_StockFallback:
// edge store (deferred)
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B0_FD0_VW1_Then_Deferred_1_StockFallback, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_4_StockFallback             // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_1_StockFallback
label_ThenDeferredDir_4_StockFallback:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_1_StockFallback
/* ============================================================ */
/*  Edge store B0 FD0 VW1 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_FD0_VW1_Then_Deferred_Return_1_StockFallback:
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_End_3_StockFallback, 4                   // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_4_StockFallback       // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_End_3_StockFallback
label_ThenDeferredReturnDir_4_StockFallback:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_End_3_StockFallback
label_GW_B1_GSU1_StockFallback:
label_GW_B1_FD0_GSU1_StockFallback:

/* Edge/NonEdge store path check (M): subtile-aligned remainder -> NonEdge paired store; unaligned -> Edge scalar store */
s_and_b32 s64, 31, s[sgprSizeI]                    // s64 = s[sgprSizeI] % 32
s_add_u32 s65, -0x1, s[sgprNumWorkGroups0]
s_cmp_ge_u32 s[sgprWorkGroup0], s65                // wg0 >= nwg0-1 ?
s_cselect_b32 s64, s64, 0                          // myRem = last WG ? rem : 0
s_and_b32 s64, s64, 7                              // myRem % 8 (subtile alignment check)
s_cmpk_gt_u32 s64, 0                               // not subtile-aligned → edge
s_cbranch_scc1 label_GW_B1_FD0_VW4_GSU1_Else_StockFallback       // jump to edge if not subtile-aligned

/* Edge/NonEdge store path check (N (isSize1)): subtile-aligned remainder -> NonEdge paired store; unaligned -> Edge scalar store */
s_and_b32 s64, 63, s[sgprSizeJ]                    // s64 = s[sgprSizeJ] % 64
s_add_u32 s65, -0x1, s[sgprNumWorkGroups1]
s_cmp_ge_u32 s[sgprWorkGroup1], s65                // wg1 >= nwg1-1 ?
s_cselect_b32 s64, s64, 0                          // myRem = last WG ? rem : 0
s_and_b32 s64, s64, 0                              // myRem % 1 (subtile alignment check)
s_cmpk_gt_u32 s64, 0                               // not subtile-aligned → edge
s_cbranch_scc1 label_GW_B1_FD0_VW4_GSU1_Then_StockFallback       // jump to edge if not subtile-aligned
label_GW_B1_FD0_VW4_GSU1_NonEdge_StockFallback:
s_cmpk_eq_u32 s[sgprActivationType], 3             // activationType == 3
s_cbranch_scc1 label_To_Activation_Gelu_VW4_2_beta_1_1_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 5             // activationType == 5
s_cbranch_scc1 label_To_Activation_Relu_VW4_2_beta_1_1_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 6             // activationType == 6
s_cbranch_scc1 label_To_Activation_Sigmoid_VW4_2_beta_1_1_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 11            // activationType == 11
s_cbranch_scc1 label_To_Activation_Silu_VW4_2_beta_1_1_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 13            // activationType == 13
s_cbranch_scc1 label_To_Activation_Clamp_VW4_2_beta_1_1_StockFallback // Branch if true
label_To_Activation_None_VW4_2_beta_1_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_None_VW4_2_StockFallback, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_4_StockFallback
label_To_Activation_Gelu_VW4_2_beta_1_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Gelu_VW4_2_StockFallback, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_4_StockFallback
label_To_Activation_Relu_VW4_2_beta_1_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Relu_VW4_2_StockFallback, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_4_StockFallback
label_To_Activation_Sigmoid_VW4_2_beta_1_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Sigmoid_VW4_2_StockFallback, 4   // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_4_StockFallback
label_To_Activation_Silu_VW4_2_beta_1_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Silu_VW4_2_StockFallback, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_4_StockFallback
label_To_Activation_Clamp_VW4_2_beta_1_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Clamp_VW4_2_StockFallback, 4     // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_4_StockFallback
label_ActivationSetPCAddrEnd_4_StockFallback:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=4 */

/* UseSubtileImpl NonEdge guards: numValidD1Steps (MatrixInstM=16) and numValid16NBlocks */
v_readfirstlane_b32 s64, v[vgprSerial]             // lane 0 serial of this wave
s_lshr_b32 s64, s64, 6                             // waveId = serial >> 6
s_and_b32 s64, s64, 1                              // waveIdM = waveId & (numWavesM-1=1)
/* M-guard: numValidD1Steps = min(ceil(max(validM-waveBase,0)/16), MIWaveTile[0]=1) */
s_mul_i32 s[sgprSubtileMGuard], s[sgprWorkGroup0], 32 // WG0 * MT0
s_mul_i32 s64, s64, 16                             // waveBase = waveIdM * waveGroupM(16)
s_add_u32 s64, s64, s[sgprSubtileMGuard]           // totalMOffset = waveBase + WG0*MT0
s_sub_u32 s[sgprSubtileMGuard], s[sgprSizeI], s64  // validM_wave = SizeI - totalMOffset; SCC=1 if OOB
s_cselect_b32 s[sgprSubtileMGuard], 0, s[sgprSubtileMGuard] // remainder = 0 if OOB
s_min_u32 s64, s[sgprSubtileMGuard], 16            // validM_wave = min(remainder, waveGroupM=16) (precomputed for exec mask)
s_add_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 15 // ceil: remainder + (16-1)
s_lshr_b32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 4 // numValidD1Steps = ceil(remainder / 16)
s_min_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 1 // clamp to MIWaveTile[0]=1
/* N-guard: numValid16NBlocks = min(max(validN-waveBaseN,0), waveSpanN=64) >> 4 */
s_mul_i32 s[sgprSubtileNGuard], s[sgprWorkGroup1], 64 // WG1 * MT1
s_sub_u32 s[sgprSubtileNGuard], s[sgprSizeJ], s[sgprSubtileNGuard] // validN = SizeJ - WG1*MT1
s_sub_u32 s65, s[sgprSubtileNGuard], 64            // validN_wave - waveSpanN; SCC=1 if validN_wave < waveSpanN
s_cselect_b32 s[sgprSubtileNGuard], s[sgprSubtileNGuard], 64 // min(validN_wave, waveSpanN)
/* SubtileStoreAlign8: SubtileNGuard stores clamped (not >>4) for arbitrary N mask */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4); (2,0,0,0:vw4); (3,0,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_add_lshl_u32 v25, v10, v8, 1                     // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=8, coord0Vgpr=8 (multiple bpe)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 0              // subtile C load: clamped > 0?
s_cselect_b32 s[sgprSrdC+2], BufferOOB, 0          // SrdC+2 = BufferOOB if N valid, else 0
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // subtile C load: numMBlocks > d0=0?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
buffer_load_dwordx2 v[60:61], v25, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v26, v8, s72
v_lshlrev_b32 v26, 0x2, v26                        // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b128 v[64:67], v26 offset:0                // load Bias
ds_read_b128 v[68:71], v26 offset:512              // load scaleAlpha
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // subtile C load: clamped > 16?
s_cselect_b32 s[sgprSrdC+2], BufferOOB, 0          // SrdC+2 = BufferOOB if N valid, else 0
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // subtile C load: numMBlocks > d0=0?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
s_mul_i32 s72, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s72        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_dwordx2 v[62:63], v25, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // subtile C load: clamped > 32?
s_cselect_b32 s[sgprSrdC+2], BufferOOB, 0          // SrdC+2 = BufferOOB if N valid, else 0
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // subtile C load: numMBlocks > d0=0?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
s_mul_i32 s72, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s72        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_dwordx2 v[72:73], v25, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // subtile C load: clamped > 48?
s_cselect_b32 s[sgprSrdC+2], BufferOOB, 0          // SrdC+2 = BufferOOB if N valid, else 0
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // subtile C load: numMBlocks > d0=0?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
s_mul_i32 s72, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s72        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_dwordx2 v[74:75], v25, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
v_add_lshl_u32 v17, v11, v8, 1                     // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=8, coord0Vgpr=8 (multiple bpe)
s_mov_b32 s[sgprSrdC+2], BufferOOB                 // restore SrdC+2 after subtile NonEdge C-load OOB gating

/* rC *= alpha batchElements=[(0, 0, 0, 0), (1, 0, 0, 0), (2, 0, 0, 0), (3, 0, 0, 0)] */
v_mul_f32 v[vgprValuC+16], s[sgprAlpha], v[vgprValuC+0] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+17], s[sgprAlpha], v[vgprValuC+1] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+18], s[sgprAlpha], v[vgprValuC+2] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+19], s[sgprAlpha], v[vgprValuC+3] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+20], s[sgprAlpha], v[vgprValuC+4] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+21], s[sgprAlpha], v[vgprValuC+5] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+22], s[sgprAlpha], v[vgprValuC+6] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+23], s[sgprAlpha], v[vgprValuC+7] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+24], s[sgprAlpha], v[vgprValuC+8] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+25], s[sgprAlpha], v[vgprValuC+9] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+26], s[sgprAlpha], v[vgprValuC+10] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+27], s[sgprAlpha], v[vgprValuC+11] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+28], s[sgprAlpha], v[vgprValuC+12] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+29], s[sgprAlpha], v[vgprValuC+13] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+30], s[sgprAlpha], v[vgprValuC+14] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+31], s[sgprAlpha], v[vgprValuC+15] // Multiply MI out reg with alpha

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16

/* permlane16 row-byte delta already hoisted out of the batch preamble */

/* 16bit dwordx4: lane_group*8 already hoisted out of the batch preamble */

s_waitcnt lgkmcnt(0), vmcnt(3)                     // vlcnt(3) = 4 - 1 (beta) vscnt(0) dscnt(0) = 2 - 1 (bias) - 1 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], v[68:69], v[vgprValuC+16:vgprValuC+16+1] // *= ScaleAlphaVecVMulPK(68)(0)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], v[70:71], v[vgprValuC+18:vgprValuC+18+1] // *= ScaleAlphaVecVMulPK(68)(2)
v_cvt_f32_bf16 v12, v60 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+16], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v60 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+17], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v61 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+18], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v61 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+19], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[12:13], v[64:65], v[vgprValuC+16:vgprValuC+16+1] // C += bias
v_pk_add_f32 v[14:15], v[66:67], v[vgprValuC+18:vgprValuC+18+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[44:45], v[12:13]
v_mov_b64 v[46:47], v[14:15]
s_cmpk_gt_u32 s[sgprSubtileNGuard], 0              // quick-exit: clamped > 0? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_2_StockFallback      // quick-exit: N OOB at blockIdxN=0, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N0_end_2_StockFallback  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v20, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v21, v20, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v20, 1, v21                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v20, v20, v23                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s72, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v20, v20, s72                            // vaddr += wg0_M_off
v_lshrrev_b32 v21, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v21, 1, v21                              // waveId0 = waveId & 1
s_mov_b32 s72, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v21, v21, s72                         // wave_M_off = waveId0 * 32
v_add_u32 v20, v20, v21                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v18, v[vgprValuC+16], v[vgprValuC+17] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v19, v[vgprValuC+18], v[vgprValuC+19] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[72:73], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_StockFallback                 // interior M block -> mask stays -1
s_lshl_b32 s74, s64, 2                             // validM_wave * 4
s_sub_u32 s74, 64, s74                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[72:73], -1, s74                       // M mask = -1 >> shiftAmt
label_align8_m_done_StockFallback:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_StockFallback                 // interior N block -> mask unchanged
s_and_b32 s74, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_StockFallback                 // partialN==0 -> full 16-col block
s_lshl_b32 s74, 1, s74                             // 1 << partialN
s_sub_u32 s74, s74, 1                              // (1 << partialN) - 1
s_lshl_b32 s75, s74, 16                            // replicate to hi16
s_or_b32 s74, s74, s75                             // N mask word = lo16 | hi16
s_and_b32 s72, s72, s74                            // mask_lo &= N mask
s_and_b32 s73, s73, s74                            // mask_hi &= N mask
label_align8_n_full_StockFallback:
label_align8_n_done_StockFallback:
s_mov_b64 exec, s[72:73]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[18:19], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N0_end_2_StockFallback:  /// end of N group blockIdxN=0 (M cbranch target)

s_waitcnt vmcnt(2)                                 // vlcnt(2) = 4 - 2 (beta) vscnt(0) (interleaved)
v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], v[68:69], v[vgprValuC+20:vgprValuC+20+1] // *= ScaleAlphaVecVMulPK(68)(0)
v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], v[70:71], v[vgprValuC+22:vgprValuC+22+1] // *= ScaleAlphaVecVMulPK(68)(2)
v_cvt_f32_bf16 v12, v62 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+20], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v62 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+21], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v63 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+22], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v63 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+23], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[12:13], v[64:65], v[vgprValuC+20:vgprValuC+20+1] // C += bias
v_pk_add_f32 v[14:15], v[66:67], v[vgprValuC+22:vgprValuC+22+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[48:49], v[12:13]
v_mov_b64 v[50:51], v[14:15]
s_mul_i32 s72, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s72        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // quick-exit: clamped > 16? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_2_StockFallback      // quick-exit: N OOB at blockIdxN=1, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N1_end_2_StockFallback  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v20, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v21, v20, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v20, 1, v21                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v20, v20, v23                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s72, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v20, v20, s72                            // vaddr += wg0_M_off
v_lshrrev_b32 v21, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v21, 1, v21                              // waveId0 = waveId & 1
s_mov_b32 s72, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v21, v21, s72                         // wave_M_off = waveId0 * 32
v_add_u32 v20, v20, v21                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v18, v[vgprValuC+20], v[vgprValuC+21] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v19, v[vgprValuC+22], v[vgprValuC+23] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[72:73], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_1_StockFallback               // interior M block -> mask stays -1
s_lshl_b32 s74, s64, 2                             // validM_wave * 4
s_sub_u32 s74, 64, s74                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[72:73], -1, s74                       // M mask = -1 >> shiftAmt
label_align8_m_done_1_StockFallback:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_1_StockFallback               // interior N block -> mask unchanged
s_and_b32 s74, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_1_StockFallback               // partialN==0 -> full 16-col block
s_lshl_b32 s74, 1, s74                             // 1 << partialN
s_sub_u32 s74, s74, 1                              // (1 << partialN) - 1
s_lshl_b32 s75, s74, 16                            // replicate to hi16
s_or_b32 s74, s74, s75                             // N mask word = lo16 | hi16
s_and_b32 s72, s72, s74                            // mask_lo &= N mask
s_and_b32 s73, s73, s74                            // mask_hi &= N mask
label_align8_n_full_1_StockFallback:
label_align8_n_done_1_StockFallback:
s_mov_b64 exec, s[72:73]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[18:19], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N1_end_2_StockFallback:  /// end of N group blockIdxN=1 (M cbranch target)

s_waitcnt vmcnt(1)                                 // vlcnt(1) = 4 - 3 (beta) vscnt(0) (interleaved)
v_pk_mul_f32 v[vgprValuC+24:vgprValuC+24+1], v[68:69], v[vgprValuC+24:vgprValuC+24+1] // *= ScaleAlphaVecVMulPK(68)(0)
v_pk_mul_f32 v[vgprValuC+26:vgprValuC+26+1], v[70:71], v[vgprValuC+26:vgprValuC+26+1] // *= ScaleAlphaVecVMulPK(68)(2)
v_cvt_f32_bf16 v12, v72 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+24], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v72 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+25], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v73 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+26], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v73 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+27], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[12:13], v[64:65], v[vgprValuC+24:vgprValuC+24+1] // C += bias
v_pk_add_f32 v[14:15], v[66:67], v[vgprValuC+26:vgprValuC+26+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[52:53], v[12:13]
v_mov_b64 v[54:55], v[14:15]
s_mul_i32 s72, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s72        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // quick-exit: clamped > 32? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_2_StockFallback      // quick-exit: N OOB at blockIdxN=2, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N2_end_2_StockFallback  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v20, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v21, v20, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v20, 1, v21                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v20, v20, v23                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s72, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v20, v20, s72                            // vaddr += wg0_M_off
v_lshrrev_b32 v21, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v21, 1, v21                              // waveId0 = waveId & 1
s_mov_b32 s72, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v21, v21, s72                         // wave_M_off = waveId0 * 32
v_add_u32 v20, v20, v21                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v18, v[vgprValuC+24], v[vgprValuC+25] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v19, v[vgprValuC+26], v[vgprValuC+27] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[72:73], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_2_StockFallback               // interior M block -> mask stays -1
s_lshl_b32 s74, s64, 2                             // validM_wave * 4
s_sub_u32 s74, 64, s74                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[72:73], -1, s74                       // M mask = -1 >> shiftAmt
label_align8_m_done_2_StockFallback:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_2_StockFallback               // interior N block -> mask unchanged
s_and_b32 s74, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_2_StockFallback               // partialN==0 -> full 16-col block
s_lshl_b32 s74, 1, s74                             // 1 << partialN
s_sub_u32 s74, s74, 1                              // (1 << partialN) - 1
s_lshl_b32 s75, s74, 16                            // replicate to hi16
s_or_b32 s74, s74, s75                             // N mask word = lo16 | hi16
s_and_b32 s72, s72, s74                            // mask_lo &= N mask
s_and_b32 s73, s73, s74                            // mask_hi &= N mask
label_align8_n_full_2_StockFallback:
label_align8_n_done_2_StockFallback:
s_mov_b64 exec, s[72:73]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[18:19], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N2_end_2_StockFallback:  /// end of N group blockIdxN=2 (M cbranch target)

s_waitcnt vmcnt(0)                                 // vlcnt(0) = 4 - 4 (beta) vscnt(0) (interleaved)
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[68:69], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(68)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[70:71], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(68)(2)
v_cvt_f32_bf16 v12, v74 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v74 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v75 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v75 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[12:13], v[64:65], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[14:15], v[66:67], v[vgprValuC+30:vgprValuC+30+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[56:57], v[12:13]
v_mov_b64 v[58:59], v[14:15]
s_mul_i32 s72, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s72        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // quick-exit: clamped > 48? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_2_StockFallback      // quick-exit: N OOB at blockIdxN=3, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N3_end_2_StockFallback  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v20, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v21, v20, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v20, 1, v21                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v20, v20, v23                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s72, s[sgprWorkGroup0], 64               // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v20, v20, s72                            // vaddr += wg0_M_off
v_lshrrev_b32 v21, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v21, 1, v21                              // waveId0 = waveId & 1
s_mov_b32 s72, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v21, v21, s72                         // wave_M_off = waveId0 * 32
v_add_u32 v20, v20, v21                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v18, v[vgprValuC+28], v[vgprValuC+29] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v19, v[vgprValuC+30], v[vgprValuC+31] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[72:73], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_3_StockFallback               // interior M block -> mask stays -1
s_lshl_b32 s74, s64, 2                             // validM_wave * 4
s_sub_u32 s74, 64, s74                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[72:73], -1, s74                       // M mask = -1 >> shiftAmt
label_align8_m_done_3_StockFallback:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // clamped > 64? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_3_StockFallback               // interior N block -> mask unchanged
s_and_b32 s74, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_3_StockFallback               // partialN==0 -> full 16-col block
s_lshl_b32 s74, 1, s74                             // 1 << partialN
s_sub_u32 s74, s74, 1                              // (1 << partialN) - 1
s_lshl_b32 s75, s74, 16                            // replicate to hi16
s_or_b32 s74, s74, s75                             // N mask word = lo16 | hi16
s_and_b32 s72, s72, s74                            // mask_lo &= N mask
s_and_b32 s73, s73, s74                            // mask_hi &= N mask
label_align8_n_full_3_StockFallback:
label_align8_n_done_3_StockFallback:
s_mov_b64 exec, s[72:73]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[18:19], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N3_end_2_StockFallback:  /// end of N group blockIdxN=3 (M cbranch target)
label_subtile_all_stores_end_2_StockFallback:  /// end of all subtile NonEdge D stores
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End_3_StockFallback                            // jump to end
label_GW_B1_FD0_VW4_GSU1_NonEdgeEnd_StockFallback:
label_GW_B1_FD0_VW4_GSU1_Then_StockFallback:
// edge store (deferred)
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B1_FD0_VW4_Then_Deferred_StockFallback, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_3_StockFallback             // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B1_FD0_VW4_Then_Deferred_StockFallback
label_ThenDeferredDir_3_StockFallback:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B1_FD0_VW4_Then_Deferred_StockFallback
/* ============================================================ */
/*  Edge store B1 FD0 VW4 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B1_FD0_VW4_Then_Deferred_Return_StockFallback:
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_End_3_StockFallback, 4                   // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_3_StockFallback       // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_End_3_StockFallback
label_ThenDeferredReturnDir_3_StockFallback:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_End_3_StockFallback
label_GW_B1_FD0_VW4_GSU1_Else_StockFallback:
label_GW_B1_FD0_VW1_GSU1_Else_StockFallback:
label_GW_B1_FD0_VW1_GSU1_Then_StockFallback:
// edge store (deferred)
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B1_FD0_VW1_Then_Deferred_StockFallback, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_2_StockFallback             // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B1_FD0_VW1_Then_Deferred_StockFallback
label_ThenDeferredDir_2_StockFallback:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B1_FD0_VW1_Then_Deferred_StockFallback
/* ============================================================ */
/*  Edge store B1 FD0 VW1 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B1_FD0_VW1_Then_Deferred_Return_StockFallback:
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_End_3_StockFallback, 4                   // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_2_StockFallback       // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_End_3_StockFallback
label_ThenDeferredReturnDir_2_StockFallback:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_End_3_StockFallback
label_SK_Partials_3_StockFallback:
label_GW_Partials_E0_StockFallback:
// writePartials (deferred)
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_Partials_E0_Deferred_StockFallback, 4    // target branch offset
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_Partials_E0_Deferred_StockFallback
/* ============================================================ */
/*  WritePartials block deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_Partials_E0_Deferred_Return_StockFallback:
s_branch label_GW_End_3_StockFallback                            // jump to end
label_GW_End_3_StockFallback:
s_mov_b32 s[sgprAlpha], s15                        // Restore alpha value
label_SkipPostLoopStore_StockFallback:
label_PersistentLoopClose_StockFallback:
s_cmp_ge_u32 s[sgprPersistentIteration], s[sgprPersistentIterationEnd] // Check whether assigned work is exhausted
s_cbranch_scc1 label_StaticGrid_CloseDone_StockFallback
s_waitcnt lgkmcnt(0)                               // finish LDS reads before next persistent tile
s_barrier                                          // Sync before persistent re-entry
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_PersistentLoopStart_StockFallback, 4        // target branch offset
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_PersistentLoopStart_StockFallback
label_StaticGrid_CloseDone_StockFallback:
// persistent loop done, skip deferred blocks
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_KernelEnd_StockFallback, 4                  // target branch offset
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_KernelEnd_StockFallback
/* ############################################################ */
/* ############################################################ */
/* ## */
/* ##  DEFERRED BLOCKS START */
/* ##  The following code blocks have been moved here from their */
/* ##  original inline positions to keep the optimized NonEdge */
/* ##  beta=0 store path close to the main loop. */
/* ##  Each block is reached via unconditional branch from its */
/* ##  original label stub and returns via branch-back. */
/* ## */
/* ############################################################ */
/* ############################################################ */
label_Fixup_E0_Deferred_StockFallback:
label_Fixup_E0_1_StockFallback:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=26 */
s_mov_b64 s[sgprSrdWS:sgprSrdWS+1], s[sgprAddressWS:sgprAddressWS+1]
s_mov_b32 s[sgprSrdWS+2], BufferOOB
s_mov_b32 s[sgprSrdWS+3], Srd127_96

s_mul_i32 s64, 0x2000, s73                         // Offset to correct partials tile (low word)
s_mul_hi_u32 s72, 0x2000, s73                      // partials tile offset (high word) for 64-bit SRD
s_add_u32 s[sgprSrdWS+0], s[sgprSrdWS+0], s64      // add lo to SRD
s_addc_u32 s[sgprSrdWS+1], s[sgprSrdWS+1], s72     // add hi (offset high word + lo carry) to SRD
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 */

/******************************************/
/* Fixup Batch #0 (d1,d0,vc1,vc0) =       */
/*      (0,0,0,0:vw4); (1,0,0,0:vw4); (2,0,0,0:vw4); (3,0,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_lshlrev_b32 v25, 4, v[vgprSerial]                // v25 = v[vgprSerial] * 16
s_mov_b32 s64, 0                                   // Init sgpr offset
buffer_load_dwordx4 v[60:63], v25, s[sgprSrdWS:sgprSrdWS+3], s64 offen offset:0 sc0 sc1 // load WS
s_add_u32 s64, s64, 2048                           // Inc sgpr offset
buffer_load_dwordx4 v[64:67], v25, s[sgprSrdWS:sgprSrdWS+3], s64 offen offset:0 sc0 sc1 // load WS
s_add_u32 s64, s64, 2048                           // Inc sgpr offset
buffer_load_dwordx4 v[68:71], v25, s[sgprSrdWS:sgprSrdWS+3], s64 offen offset:0 sc0 sc1 // load WS
s_add_u32 s64, s64, 2048                           // Inc sgpr offset
buffer_load_dwordx4 v[72:75], v25, s[sgprSrdWS:sgprSrdWS+3], s64 offen offset:0 sc0 sc1 // load WS
v_mov_b32 v[vgprValuC+16], v28                     // copy MI out reg to vreg[0]
v_mov_b32 v[vgprValuC+17], v29                     // copy MI out reg to vreg[1]
v_mov_b32 v[vgprValuC+18], v30                     // copy MI out reg to vreg[2]
v_mov_b32 v[vgprValuC+19], v31                     // copy MI out reg to vreg[3]
v_mov_b32 v[vgprValuC+20], v32                     // copy MI out reg to vreg[4]
v_mov_b32 v[vgprValuC+21], v33                     // copy MI out reg to vreg[5]
v_mov_b32 v[vgprValuC+22], v34                     // copy MI out reg to vreg[6]
v_mov_b32 v[vgprValuC+23], v35                     // copy MI out reg to vreg[7]
v_mov_b32 v[vgprValuC+24], v36                     // copy MI out reg to vreg[8]
v_mov_b32 v[vgprValuC+25], v37                     // copy MI out reg to vreg[9]
v_mov_b32 v[vgprValuC+26], v38                     // copy MI out reg to vreg[10]
v_mov_b32 v[vgprValuC+27], v39                     // copy MI out reg to vreg[11]
v_mov_b32 v[vgprValuC+28], v40                     // copy MI out reg to vreg[12]
v_mov_b32 v[vgprValuC+29], v41                     // copy MI out reg to vreg[13]
v_mov_b32 v[vgprValuC+30], v42                     // copy MI out reg to vreg[14]
v_mov_b32 v[vgprValuC+31], v43                     // copy MI out reg to vreg[15]

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16

s_waitcnt vmcnt(3)                                 // wait C (interleaved) 3 = 4 - 0 + 0 - 1
v_add_f32 v[vgprValuC+16], v[vgprValuC+16], v60    // accum partials
v_add_f32 v[vgprValuC+17], v[vgprValuC+17], v61    // accum partials
v_add_f32 v[vgprValuC+18], v[vgprValuC+18], v62    // accum partials
v_add_f32 v[vgprValuC+19], v[vgprValuC+19], v63    // accum partials

s_waitcnt vmcnt(2)                                 // wait C (interleaved) 2 = 4 - 1 + 0 - 1
v_add_f32 v[vgprValuC+20], v[vgprValuC+20], v64    // accum partials
v_add_f32 v[vgprValuC+21], v[vgprValuC+21], v65    // accum partials
v_add_f32 v[vgprValuC+22], v[vgprValuC+22], v66    // accum partials
v_add_f32 v[vgprValuC+23], v[vgprValuC+23], v67    // accum partials

s_waitcnt vmcnt(1)                                 // wait C (interleaved) 1 = 4 - 2 + 0 - 1
v_add_f32 v[vgprValuC+24], v[vgprValuC+24], v68    // accum partials
v_add_f32 v[vgprValuC+25], v[vgprValuC+25], v69    // accum partials
v_add_f32 v[vgprValuC+26], v[vgprValuC+26], v70    // accum partials
v_add_f32 v[vgprValuC+27], v[vgprValuC+27], v71    // accum partials

s_waitcnt vmcnt(0)                                 // wait C (interleaved) 0 = 4 - 3 + 0 - 1
v_add_f32 v[vgprValuC+28], v[vgprValuC+28], v72    // accum partials
v_add_f32 v[vgprValuC+29], v[vgprValuC+29], v73    // accum partials
v_add_f32 v[vgprValuC+30], v[vgprValuC+30], v74    // accum partials
v_add_f32 v[vgprValuC+31], v[vgprValuC+31], v75    // accum partials
v_mov_b32 v28, v[vgprValuC+16]                     // copy vreg[0] to MI out reg
v_mov_b32 v29, v[vgprValuC+17]                     // copy vreg[1] to MI out reg
v_mov_b32 v30, v[vgprValuC+18]                     // copy vreg[2] to MI out reg
v_mov_b32 v31, v[vgprValuC+19]                     // copy vreg[3] to MI out reg
v_mov_b32 v32, v[vgprValuC+20]                     // copy vreg[4] to MI out reg
v_mov_b32 v33, v[vgprValuC+21]                     // copy vreg[5] to MI out reg
v_mov_b32 v34, v[vgprValuC+22]                     // copy vreg[6] to MI out reg
v_mov_b32 v35, v[vgprValuC+23]                     // copy vreg[7] to MI out reg
v_mov_b32 v36, v[vgprValuC+24]                     // copy vreg[8] to MI out reg
v_mov_b32 v37, v[vgprValuC+25]                     // copy vreg[9] to MI out reg
v_mov_b32 v38, v[vgprValuC+26]                     // copy vreg[10] to MI out reg
v_mov_b32 v39, v[vgprValuC+27]                     // copy vreg[11] to MI out reg
v_mov_b32 v40, v[vgprValuC+28]                     // copy vreg[12] to MI out reg
v_mov_b32 v41, v[vgprValuC+29]                     // copy vreg[13] to MI out reg
v_mov_b32 v42, v[vgprValuC+30]                     // copy vreg[14] to MI out reg
v_mov_b32 v43, v[vgprValuC+31]                     // copy vreg[15] to MI out reg
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// return from deferred fixup block
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_Fixup_E0_Deferred_Return_StockFallback, 4   // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_FixupDeferredReturnDir_StockFallback        // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_Fixup_E0_Deferred_Return_StockFallback
label_FixupDeferredReturnDir_StockFallback:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_Fixup_E0_Deferred_Return_StockFallback
label_GW_B0_FD0_VW1_Then_Deferred_StockFallback:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=4 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw1); (0,0,0,1:vw1); (0,0,0,2:vw1); (0,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v14, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v26, v11, v8, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v14, v26, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v27, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v27, v14, v27, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v44, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v44, v14, v44, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v45, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v45, v14, v45, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 0, 0, 1), (0, 0, 0, 2), (0, 0, 0, 3)] */
v_mov_b32 v[vgprValuC+-13], v[vgprValuC+0]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-5], v[vgprValuC+1]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-4], v[vgprValuC+2]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-3], v[vgprValuC+3]          // Rearrange MI out reg

/* apply mask, calc new C and issue writes */
buffer_store_dword v15, v26, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v23, v27, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v24, v44, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v25, v45, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (1,0,0,0:vw1); (1,0,0,1:vw1); (1,0,0,2:vw1); (1,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v14, BufferOOB
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v26, v11, v8, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v14, v26, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v27, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v27, v14, v27, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v44, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v44, v14, v44, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v45, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v45, v14, v45, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(1, 0, 0, 0), (1, 0, 0, 1), (1, 0, 0, 2), (1, 0, 0, 3)] */
v_mov_b32 v[vgprValuC+-13], v[vgprValuC+4]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-5], v[vgprValuC+5]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-4], v[vgprValuC+6]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-3], v[vgprValuC+7]          // Rearrange MI out reg

/* apply mask, calc new C and issue writes */
buffer_store_dword v15, v26, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v23, v27, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v24, v44, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v25, v45, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #2 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw1); (2,0,0,1:vw1); (2,0,0,2:vw1); (2,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v14, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v26, v11, v8, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v14, v26, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v27, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v27, v14, v27, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v44, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v44, v14, v44, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v45, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v45, v14, v45, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 0, 0, 1), (2, 0, 0, 2), (2, 0, 0, 3)] */
v_mov_b32 v[vgprValuC+-13], v[vgprValuC+8]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-5], v[vgprValuC+9]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-4], v[vgprValuC+10]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-3], v[vgprValuC+11]         // Rearrange MI out reg

/* apply mask, calc new C and issue writes */
buffer_store_dword v15, v26, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v23, v27, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v24, v44, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v25, v45, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #3 (d1,d0,vc1,vc0) = */
/*    (3,0,0,0:vw1); (3,0,0,1:vw1); (3,0,0,2:vw1); (3,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v14, BufferOOB
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v26, v11, v8, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v14, v26, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v27, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v27, v14, v27, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v44, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v44, v14, v44, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v45, v11, v12, 2                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v45, v14, v45, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(3, 0, 0, 0), (3, 0, 0, 1), (3, 0, 0, 2), (3, 0, 0, 3)] */
v_mov_b32 v[vgprValuC+-13], v[vgprValuC+12]        // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-5], v[vgprValuC+13]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-4], v[vgprValuC+14]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-3], v[vgprValuC+15]         // Rearrange MI out reg

/* apply mask, calc new C and issue writes */
buffer_store_dword v15, v26, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v23, v27, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v24, v44, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dword v25, v45, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B0_FD0_VW1_Then_Deferred_Return_StockFallback, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_StockFallback             // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_Return_StockFallback
label_DeferredReturnDir_StockFallback:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_Return_StockFallback
label_GW_B0_FD0_VW4_Then_Deferred_2_StockFallback:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=4 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4); (2,0,0,0:vw4); (3,0,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v14, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v15, v11, v8, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v15, v14, v15, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v23, v11, v8, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v23, v14, v23, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v56, v11, v8, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v56, v14, v56, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v57, v11, v8, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v14, v57, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(0, 0, 0, 0), (1, 0, 0, 0), (2, 0, 0, 0), (3, 0, 0, 0)] */
v_mov_b32 v[vgprValuC+-4], v[vgprValuC+0]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-3], v[vgprValuC+1]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-2], v[vgprValuC+2]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-1], v[vgprValuC+3]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+16], v[vgprValuC+4]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+17], v[vgprValuC+5]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+18], v[vgprValuC+6]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+19], v[vgprValuC+7]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+20], v[vgprValuC+8]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+21], v[vgprValuC+9]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+22], v[vgprValuC+10]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+23], v[vgprValuC+11]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+24], v[vgprValuC+12]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+25], v[vgprValuC+13]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+26], v[vgprValuC+14]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+27], v[vgprValuC+15]         // Rearrange MI out reg

/* apply mask, calc new C and issue writes */
buffer_store_dwordx4 v[24:27], v15, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dwordx4 v[44:47], v23, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dwordx4 v[48:51], v56, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
buffer_store_dwordx4 v[52:55], v57, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B0_FD0_VW4_Then_Deferred_Return_2_StockFallback, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_1_StockFallback           // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_Return_2_StockFallback
label_DeferredReturnDir_1_StockFallback:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_Return_2_StockFallback
label_GW_B1_FD0_VW1_Then_Deferred_StockFallback:
s_cmpk_eq_u32 s[sgprActivationType], 3             // activationType == 3
s_cbranch_scc1 label_To_Activation_Gelu_VW1_beta_1_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 5             // activationType == 5
s_cbranch_scc1 label_To_Activation_Relu_VW1_beta_1_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 6             // activationType == 6
s_cbranch_scc1 label_To_Activation_Sigmoid_VW1_beta_1_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 11            // activationType == 11
s_cbranch_scc1 label_To_Activation_Silu_VW1_beta_1_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 13            // activationType == 13
s_cbranch_scc1 label_To_Activation_Clamp_VW1_beta_1_StockFallback // Branch if true
label_To_Activation_None_VW1_beta_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_None_VW1_StockFallback, 4        // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_2_StockFallback
label_To_Activation_Gelu_VW1_beta_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Gelu_VW1_StockFallback, 4        // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_2_StockFallback
label_To_Activation_Relu_VW1_beta_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Relu_VW1_StockFallback, 4        // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_2_StockFallback
label_To_Activation_Sigmoid_VW1_beta_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Sigmoid_VW1_StockFallback, 4     // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_2_StockFallback
label_To_Activation_Silu_VW1_beta_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Silu_VW1_StockFallback, 4        // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_2_StockFallback
label_To_Activation_Clamp_VW1_beta_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Clamp_VW1_StockFallback, 4       // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_2_StockFallback
label_ActivationSetPCAddrEnd_2_StockFallback:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=4 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw1); (0,0,0,1:vw1); (0,0,0,2:vw1); (0,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v16, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v47, v10, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v47, v16, v47, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v44, v47, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v48, v8, s72
v_lshlrev_b32 v48, 0x2, v48                        // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b32 v45, v48 offset:0                      // load Bias
ds_read_b32 v46, v48 offset:512                    // load scaleAlpha
v_add_lshl_u32 v47, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v47, v16, v47, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v52, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v16, v52, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v49, v52, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v53, v12, s72
v_lshlrev_b32 v53, 0x2, v53                        // Bias address scaled by BPE
ds_read_b32 v50, v53 offset:0                      // load Bias
ds_read_b32 v51, v53 offset:512                    // load scaleAlpha
v_add_lshl_u32 v52, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v16, v52, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v57, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v16, v57, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v54, v57, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v58, v12, s72
v_lshlrev_b32 v58, 0x2, v58                        // Bias address scaled by BPE
ds_read_b32 v55, v58 offset:0                      // load Bias
ds_read_b32 v56, v58 offset:512                    // load scaleAlpha
v_add_lshl_u32 v57, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v16, v57, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v62, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v16, v62, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v59, v62, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v63, v12, s72
v_lshlrev_b32 v63, 0x2, v63                        // Bias address scaled by BPE
ds_read_b32 v60, v63 offset:0                      // load Bias
ds_read_b32 v61, v63 offset:512                    // load scaleAlpha
v_add_lshl_u32 v62, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v16, v62, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 0, 0, 1), (0, 0, 0, 2), (0, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+-11], s[sgprAlpha], v[vgprValuC+0] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-3], s[sgprAlpha], v[vgprValuC+1] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-2], s[sgprAlpha], v[vgprValuC+2] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-1], s[sgprAlpha], v[vgprValuC+3] // Multiply MI out reg with alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+-11], v46, v[vgprValuC+-11]  // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v44 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-11], v12, s[sgprBeta]      // finalSum = sum*alpha + C*beta
v_add_f32 v12, v45, v[vgprValuC+-11]               // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v17, v12
v_cvt_pk_bf16_f32 v17, v[vgprValuC+-11], v[vgprValuC+-11] // convert C to bf16 in gwvw==1
buffer_store_short v17, v47, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-3], v51, v[vgprValuC+-3]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v49 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-3], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v50, v[vgprValuC+-3]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v25, v12
v_cvt_pk_bf16_f32 v25, v[vgprValuC+-3], v[vgprValuC+-3] // convert C to bf16 in gwvw==1
buffer_store_short v25, v52, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-2], v56, v[vgprValuC+-2]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v54 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-2], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v55, v[vgprValuC+-2]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v26, v12
v_cvt_pk_bf16_f32 v26, v[vgprValuC+-2], v[vgprValuC+-2] // convert C to bf16 in gwvw==1
buffer_store_short v26, v57, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-1], v61, v[vgprValuC+-1]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v59 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-1], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v60, v[vgprValuC+-1]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v27, v12
v_cvt_pk_bf16_f32 v27, v[vgprValuC+-1], v[vgprValuC+-1] // convert C to bf16 in gwvw==1
buffer_store_short v27, v62, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (1,0,0,0:vw1); (1,0,0,1:vw1); (1,0,0,2:vw1); (1,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v16, BufferOOB
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v47, v10, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v47, v16, v47, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v44, v47, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v48, v8, s72
v_lshlrev_b32 v48, 0x2, v48                        // Bias address scaled by BPE
ds_read_b32 v45, v48 offset:0                      // load Bias
ds_read_b32 v46, v48 offset:512                    // load scaleAlpha
v_add_lshl_u32 v47, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v47, v16, v47, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v52, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v16, v52, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v49, v52, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v53, v12, s72
v_lshlrev_b32 v53, 0x2, v53                        // Bias address scaled by BPE
ds_read_b32 v50, v53 offset:0                      // load Bias
ds_read_b32 v51, v53 offset:512                    // load scaleAlpha
v_add_lshl_u32 v52, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v16, v52, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v57, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v16, v57, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v54, v57, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v58, v12, s72
v_lshlrev_b32 v58, 0x2, v58                        // Bias address scaled by BPE
ds_read_b32 v55, v58 offset:0                      // load Bias
ds_read_b32 v56, v58 offset:512                    // load scaleAlpha
v_add_lshl_u32 v57, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v16, v57, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v62, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v16, v62, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v59, v62, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v63, v12, s72
v_lshlrev_b32 v63, 0x2, v63                        // Bias address scaled by BPE
ds_read_b32 v60, v63 offset:0                      // load Bias
ds_read_b32 v61, v63 offset:512                    // load scaleAlpha
v_add_lshl_u32 v62, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v16, v62, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(1, 0, 0, 0), (1, 0, 0, 1), (1, 0, 0, 2), (1, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+-11], s[sgprAlpha], v[vgprValuC+4] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-3], s[sgprAlpha], v[vgprValuC+5] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-2], s[sgprAlpha], v[vgprValuC+6] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-1], s[sgprAlpha], v[vgprValuC+7] // Multiply MI out reg with alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+-11], v46, v[vgprValuC+-11]  // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v44 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-11], v12, s[sgprBeta]      // finalSum = sum*alpha + C*beta
v_add_f32 v12, v45, v[vgprValuC+-11]               // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v17, v12
v_cvt_pk_bf16_f32 v17, v[vgprValuC+-11], v[vgprValuC+-11] // convert C to bf16 in gwvw==1
buffer_store_short v17, v47, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-3], v51, v[vgprValuC+-3]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v49 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-3], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v50, v[vgprValuC+-3]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v25, v12
v_cvt_pk_bf16_f32 v25, v[vgprValuC+-3], v[vgprValuC+-3] // convert C to bf16 in gwvw==1
buffer_store_short v25, v52, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-2], v56, v[vgprValuC+-2]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v54 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-2], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v55, v[vgprValuC+-2]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v26, v12
v_cvt_pk_bf16_f32 v26, v[vgprValuC+-2], v[vgprValuC+-2] // convert C to bf16 in gwvw==1
buffer_store_short v26, v57, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-1], v61, v[vgprValuC+-1]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v59 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-1], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v60, v[vgprValuC+-1]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v27, v12
v_cvt_pk_bf16_f32 v27, v[vgprValuC+-1], v[vgprValuC+-1] // convert C to bf16 in gwvw==1
buffer_store_short v27, v62, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #2 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw1); (2,0,0,1:vw1); (2,0,0,2:vw1); (2,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v16, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v47, v10, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v47, v16, v47, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v44, v47, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v48, v8, s72
v_lshlrev_b32 v48, 0x2, v48                        // Bias address scaled by BPE
ds_read_b32 v45, v48 offset:0                      // load Bias
ds_read_b32 v46, v48 offset:512                    // load scaleAlpha
v_add_lshl_u32 v47, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v47, v16, v47, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v52, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v16, v52, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v49, v52, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v53, v12, s72
v_lshlrev_b32 v53, 0x2, v53                        // Bias address scaled by BPE
ds_read_b32 v50, v53 offset:0                      // load Bias
ds_read_b32 v51, v53 offset:512                    // load scaleAlpha
v_add_lshl_u32 v52, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v16, v52, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v57, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v16, v57, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v54, v57, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v58, v12, s72
v_lshlrev_b32 v58, 0x2, v58                        // Bias address scaled by BPE
ds_read_b32 v55, v58 offset:0                      // load Bias
ds_read_b32 v56, v58 offset:512                    // load scaleAlpha
v_add_lshl_u32 v57, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v16, v57, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v62, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v16, v62, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v59, v62, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v63, v12, s72
v_lshlrev_b32 v63, 0x2, v63                        // Bias address scaled by BPE
ds_read_b32 v60, v63 offset:0                      // load Bias
ds_read_b32 v61, v63 offset:512                    // load scaleAlpha
v_add_lshl_u32 v62, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v16, v62, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 0, 0, 1), (2, 0, 0, 2), (2, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+-11], s[sgprAlpha], v[vgprValuC+8] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-3], s[sgprAlpha], v[vgprValuC+9] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-2], s[sgprAlpha], v[vgprValuC+10] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-1], s[sgprAlpha], v[vgprValuC+11] // Multiply MI out reg with alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+-11], v46, v[vgprValuC+-11]  // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v44 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-11], v12, s[sgprBeta]      // finalSum = sum*alpha + C*beta
v_add_f32 v12, v45, v[vgprValuC+-11]               // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v17, v12
v_cvt_pk_bf16_f32 v17, v[vgprValuC+-11], v[vgprValuC+-11] // convert C to bf16 in gwvw==1
buffer_store_short v17, v47, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-3], v51, v[vgprValuC+-3]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v49 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-3], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v50, v[vgprValuC+-3]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v25, v12
v_cvt_pk_bf16_f32 v25, v[vgprValuC+-3], v[vgprValuC+-3] // convert C to bf16 in gwvw==1
buffer_store_short v25, v52, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-2], v56, v[vgprValuC+-2]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v54 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-2], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v55, v[vgprValuC+-2]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v26, v12
v_cvt_pk_bf16_f32 v26, v[vgprValuC+-2], v[vgprValuC+-2] // convert C to bf16 in gwvw==1
buffer_store_short v26, v57, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-1], v61, v[vgprValuC+-1]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v59 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-1], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v60, v[vgprValuC+-1]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v27, v12
v_cvt_pk_bf16_f32 v27, v[vgprValuC+-1], v[vgprValuC+-1] // convert C to bf16 in gwvw==1
buffer_store_short v27, v62, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #3 (d1,d0,vc1,vc0) = */
/*    (3,0,0,0:vw1); (3,0,0,1:vw1); (3,0,0,2:vw1); (3,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v16, BufferOOB
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v47, v10, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v47, v16, v47, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v44, v47, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v48, v8, s72
v_lshlrev_b32 v48, 0x2, v48                        // Bias address scaled by BPE
ds_read_b32 v45, v48 offset:0                      // load Bias
ds_read_b32 v46, v48 offset:512                    // load scaleAlpha
v_add_lshl_u32 v47, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v47, v16, v47, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v52, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v16, v52, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v49, v52, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v53, v12, s72
v_lshlrev_b32 v53, 0x2, v53                        // Bias address scaled by BPE
ds_read_b32 v50, v53 offset:0                      // load Bias
ds_read_b32 v51, v53 offset:512                    // load scaleAlpha
v_add_lshl_u32 v52, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v16, v52, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v57, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v16, v57, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v54, v57, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v58, v12, s72
v_lshlrev_b32 v58, 0x2, v58                        // Bias address scaled by BPE
ds_read_b32 v55, v58 offset:0                      // load Bias
ds_read_b32 v56, v58 offset:512                    // load scaleAlpha
v_add_lshl_u32 v57, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v16, v57, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v62, v10, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v16, v62, s[76:77]              // LDC clip if OOB. offset
buffer_load_short_d16 v59, v62, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v63, v12, s72
v_lshlrev_b32 v63, 0x2, v63                        // Bias address scaled by BPE
ds_read_b32 v60, v63 offset:0                      // load Bias
ds_read_b32 v61, v63 offset:512                    // load scaleAlpha
v_add_lshl_u32 v62, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v16, v62, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(3, 0, 0, 0), (3, 0, 0, 1), (3, 0, 0, 2), (3, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+-11], s[sgprAlpha], v[vgprValuC+12] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-3], s[sgprAlpha], v[vgprValuC+13] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-2], s[sgprAlpha], v[vgprValuC+14] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-1], s[sgprAlpha], v[vgprValuC+15] // Multiply MI out reg with alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+-11], v46, v[vgprValuC+-11]  // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v44 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-11], v12, s[sgprBeta]      // finalSum = sum*alpha + C*beta
v_add_f32 v12, v45, v[vgprValuC+-11]               // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v17, v12
v_cvt_pk_bf16_f32 v17, v[vgprValuC+-11], v[vgprValuC+-11] // convert C to bf16 in gwvw==1
buffer_store_short v17, v47, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-3], v51, v[vgprValuC+-3]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v49 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-3], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v50, v[vgprValuC+-3]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v25, v12
v_cvt_pk_bf16_f32 v25, v[vgprValuC+-3], v[vgprValuC+-3] // convert C to bf16 in gwvw==1
buffer_store_short v25, v52, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-2], v56, v[vgprValuC+-2]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v54 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-2], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v55, v[vgprValuC+-2]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v26, v12
v_cvt_pk_bf16_f32 v26, v[vgprValuC+-2], v[vgprValuC+-2] // convert C to bf16 in gwvw==1
buffer_store_short v26, v57, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-1], v61, v[vgprValuC+-1]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v12, v59 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+-1], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v12, v60, v[vgprValuC+-1]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v27, v12
v_cvt_pk_bf16_f32 v27, v[vgprValuC+-1], v[vgprValuC+-1] // convert C to bf16 in gwvw==1
buffer_store_short v27, v62, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B1_FD0_VW1_Then_Deferred_Return_StockFallback, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_2_StockFallback           // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B1_FD0_VW1_Then_Deferred_Return_StockFallback
label_DeferredReturnDir_2_StockFallback:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B1_FD0_VW1_Then_Deferred_Return_StockFallback
label_GW_B1_FD0_VW4_Then_Deferred_StockFallback:
s_cmpk_eq_u32 s[sgprActivationType], 3             // activationType == 3
s_cbranch_scc1 label_To_Activation_Gelu_VW4_2_beta_1_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 5             // activationType == 5
s_cbranch_scc1 label_To_Activation_Relu_VW4_2_beta_1_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 6             // activationType == 6
s_cbranch_scc1 label_To_Activation_Sigmoid_VW4_2_beta_1_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 11            // activationType == 11
s_cbranch_scc1 label_To_Activation_Silu_VW4_2_beta_1_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 13            // activationType == 13
s_cbranch_scc1 label_To_Activation_Clamp_VW4_2_beta_1_StockFallback // Branch if true
label_To_Activation_None_VW4_2_beta_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_None_VW4_2_StockFallback, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_3_StockFallback
label_To_Activation_Gelu_VW4_2_beta_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Gelu_VW4_2_StockFallback, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_3_StockFallback
label_To_Activation_Relu_VW4_2_beta_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Relu_VW4_2_StockFallback, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_3_StockFallback
label_To_Activation_Sigmoid_VW4_2_beta_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Sigmoid_VW4_2_StockFallback, 4   // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_3_StockFallback
label_To_Activation_Silu_VW4_2_beta_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Silu_VW4_2_StockFallback, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_3_StockFallback
label_To_Activation_Clamp_VW4_2_beta_1_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Clamp_VW4_2_StockFallback, 4     // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_3_StockFallback
label_ActivationSetPCAddrEnd_3_StockFallback:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=4 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4); (2,0,0,0:vw4); (3,0,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v16, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v17, v10, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v17, v16, v17, s[76:77]              // LDC clip if OOB. offset
buffer_load_dwordx2 v[26:27], v17, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v25, v8, s72
v_lshlrev_b32 v25, 0x2, v25                        // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b128 v[60:63], v25 offset:0                // load Bias
ds_read_b128 v[64:67], v25 offset:512              // load scaleAlpha
v_add_lshl_u32 v17, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v17, v16, v17, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v70, v10, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v16, v70, s[76:77]              // LDC clip if OOB. offset
buffer_load_dwordx2 v[68:69], v70, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v71, v8, s72
v_lshlrev_b32 v71, 0x2, v71                        // Bias address scaled by BPE
v_add_lshl_u32 v70, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v16, v70, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v74, v10, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v74, v16, v74, s[76:77]              // LDC clip if OOB. offset
buffer_load_dwordx2 v[72:73], v74, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v75, v8, s72
v_lshlrev_b32 v75, 0x2, v75                        // Bias address scaled by BPE
v_add_lshl_u32 v74, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v74, v16, v74, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
v_add_lshl_u32 v78, v10, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v78, v16, v78, s[76:77]              // LDC clip if OOB. offset
buffer_load_dwordx2 v[76:77], v78, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v79, v8, s72
v_lshlrev_b32 v79, 0x2, v79                        // Bias address scaled by BPE
v_add_lshl_u32 v78, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v78, v16, v78, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(0, 0, 0, 0), (1, 0, 0, 0), (2, 0, 0, 0), (3, 0, 0, 0)] */
v_mul_f32 v[vgprValuC+16], s[sgprAlpha], v[vgprValuC+0] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+17], s[sgprAlpha], v[vgprValuC+1] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+18], s[sgprAlpha], v[vgprValuC+2] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+19], s[sgprAlpha], v[vgprValuC+3] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+20], s[sgprAlpha], v[vgprValuC+4] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+21], s[sgprAlpha], v[vgprValuC+5] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+22], s[sgprAlpha], v[vgprValuC+6] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+23], s[sgprAlpha], v[vgprValuC+7] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+24], s[sgprAlpha], v[vgprValuC+8] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+25], s[sgprAlpha], v[vgprValuC+9] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+26], s[sgprAlpha], v[vgprValuC+10] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+27], s[sgprAlpha], v[vgprValuC+11] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+28], s[sgprAlpha], v[vgprValuC+12] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+29], s[sgprAlpha], v[vgprValuC+13] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+30], s[sgprAlpha], v[vgprValuC+14] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+31], s[sgprAlpha], v[vgprValuC+15] // Multiply MI out reg with alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], v[64:65], v[vgprValuC+16:vgprValuC+16+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], v[66:67], v[vgprValuC+18:vgprValuC+18+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_cvt_f32_bf16 v12, v26 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+16], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v26 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+17], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v27 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+18], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v27 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+19], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+16:vgprValuC+16+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+18:vgprValuC+18+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[44:45], v[12:13]
v_mov_b64 v[46:47], v[14:15]
v_cvt_pk_bf16_f32 v44, v[vgprValuC+16], v[vgprValuC+17] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v45, v[vgprValuC+18], v[vgprValuC+19] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[44:45], v17, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], v[64:65], v[vgprValuC+20:vgprValuC+20+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], v[66:67], v[vgprValuC+22:vgprValuC+22+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_cvt_f32_bf16 v12, v68 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+20], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v68 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+21], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v69 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+22], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v69 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+23], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+20:vgprValuC+20+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+22:vgprValuC+22+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[48:49], v[12:13]
v_mov_b64 v[50:51], v[14:15]
v_cvt_pk_bf16_f32 v48, v[vgprValuC+20], v[vgprValuC+21] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v49, v[vgprValuC+22], v[vgprValuC+23] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[48:49], v70, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_pk_mul_f32 v[vgprValuC+24:vgprValuC+24+1], v[64:65], v[vgprValuC+24:vgprValuC+24+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+26:vgprValuC+26+1], v[66:67], v[vgprValuC+26:vgprValuC+26+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_cvt_f32_bf16 v12, v72 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+24], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v72 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+25], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v73 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+26], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v73 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+27], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+24:vgprValuC+24+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+26:vgprValuC+26+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[52:53], v[12:13]
v_mov_b64 v[54:55], v[14:15]
v_cvt_pk_bf16_f32 v52, v[vgprValuC+24], v[vgprValuC+25] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v53, v[vgprValuC+26], v[vgprValuC+27] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[52:53], v74, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[64:65], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[66:67], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_cvt_f32_bf16 v12, v76 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v76 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v77 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v12, v77 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v12, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+30:vgprValuC+30+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[56:57], v[12:13]
v_mov_b64 v[58:59], v[14:15]
v_cvt_pk_bf16_f32 v56, v[vgprValuC+28], v[vgprValuC+29] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v57, v[vgprValuC+30], v[vgprValuC+31] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[56:57], v78, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B1_FD0_VW4_Then_Deferred_Return_StockFallback, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_3_StockFallback           // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B1_FD0_VW4_Then_Deferred_Return_StockFallback
label_DeferredReturnDir_3_StockFallback:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B1_FD0_VW4_Then_Deferred_Return_StockFallback
label_GW_B0_FD0_VW1_Then_Deferred_1_StockFallback:
s_cmpk_eq_u32 s[sgprActivationType], 3             // activationType == 3
s_cbranch_scc1 label_To_Activation_Gelu_VW1_beta_0_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 5             // activationType == 5
s_cbranch_scc1 label_To_Activation_Relu_VW1_beta_0_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 6             // activationType == 6
s_cbranch_scc1 label_To_Activation_Sigmoid_VW1_beta_0_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 11            // activationType == 11
s_cbranch_scc1 label_To_Activation_Silu_VW1_beta_0_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 13            // activationType == 13
s_cbranch_scc1 label_To_Activation_Clamp_VW1_beta_0_StockFallback // Branch if true
label_To_Activation_None_VW1_beta_0_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_None_VW1_StockFallback, 4        // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_5_StockFallback
label_To_Activation_Gelu_VW1_beta_0_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Gelu_VW1_StockFallback, 4        // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_5_StockFallback
label_To_Activation_Relu_VW1_beta_0_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Relu_VW1_StockFallback, 4        // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_5_StockFallback
label_To_Activation_Sigmoid_VW1_beta_0_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Sigmoid_VW1_StockFallback, 4     // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_5_StockFallback
label_To_Activation_Silu_VW1_beta_0_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Silu_VW1_StockFallback, 4        // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_5_StockFallback
label_To_Activation_Clamp_VW1_beta_0_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Clamp_VW1_StockFallback, 4       // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_5_StockFallback
label_ActivationSetPCAddrEnd_5_StockFallback:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=4 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw1); (0,0,0,1:vw1); (0,0,0,2:vw1); (0,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v16, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v47, v8, s72
v_lshlrev_b32 v47, 0x2, v47                        // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b32 v44, v47 offset:0                      // load Bias
ds_read_b32 v45, v47 offset:512                    // load scaleAlpha
v_add_lshl_u32 v46, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v46, v16, v46, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v51, v12, s72
v_lshlrev_b32 v51, 0x2, v51                        // Bias address scaled by BPE
ds_read_b32 v48, v51 offset:0                      // load Bias
ds_read_b32 v49, v51 offset:512                    // load scaleAlpha
v_add_lshl_u32 v50, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v16, v50, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v55, v12, s72
v_lshlrev_b32 v55, 0x2, v55                        // Bias address scaled by BPE
ds_read_b32 v52, v55 offset:0                      // load Bias
ds_read_b32 v53, v55 offset:512                    // load scaleAlpha
v_add_lshl_u32 v54, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v54, v16, v54, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v59, v12, s72
v_lshlrev_b32 v59, 0x2, v59                        // Bias address scaled by BPE
ds_read_b32 v56, v59 offset:0                      // load Bias
ds_read_b32 v57, v59 offset:512                    // load scaleAlpha
v_add_lshl_u32 v58, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v58, v16, v58, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 0, 0, 1), (0, 0, 0, 2), (0, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+-11], s[sgprAlpha], v[vgprValuC+0] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-3], s[sgprAlpha], v[vgprValuC+1] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-2], s[sgprAlpha], v[vgprValuC+2] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-1], s[sgprAlpha], v[vgprValuC+3] // Multiply MI out reg with alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+-11], v45, v[vgprValuC+-11]  // *= ScaleAlphaVecVMul
v_add_f32 v12, v44, v[vgprValuC+-11]               // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v17, v12
v_cvt_pk_bf16_f32 v17, v[vgprValuC+-11], v[vgprValuC+-11] // convert C to bf16 in gwvw==1
buffer_store_short v17, v46, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-3], v49, v[vgprValuC+-3]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v48, v[vgprValuC+-3]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v25, v12
v_cvt_pk_bf16_f32 v25, v[vgprValuC+-3], v[vgprValuC+-3] // convert C to bf16 in gwvw==1
buffer_store_short v25, v50, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-2], v53, v[vgprValuC+-2]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v52, v[vgprValuC+-2]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v26, v12
v_cvt_pk_bf16_f32 v26, v[vgprValuC+-2], v[vgprValuC+-2] // convert C to bf16 in gwvw==1
buffer_store_short v26, v54, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-1], v57, v[vgprValuC+-1]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v56, v[vgprValuC+-1]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v27, v12
v_cvt_pk_bf16_f32 v27, v[vgprValuC+-1], v[vgprValuC+-1] // convert C to bf16 in gwvw==1
buffer_store_short v27, v58, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (1,0,0,0:vw1); (1,0,0,1:vw1); (1,0,0,2:vw1); (1,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v16, BufferOOB
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v47, v8, s72
v_lshlrev_b32 v47, 0x2, v47                        // Bias address scaled by BPE
ds_read_b32 v44, v47 offset:0                      // load Bias
ds_read_b32 v45, v47 offset:512                    // load scaleAlpha
v_add_lshl_u32 v46, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v46, v16, v46, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v51, v12, s72
v_lshlrev_b32 v51, 0x2, v51                        // Bias address scaled by BPE
ds_read_b32 v48, v51 offset:0                      // load Bias
ds_read_b32 v49, v51 offset:512                    // load scaleAlpha
v_add_lshl_u32 v50, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v16, v50, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v55, v12, s72
v_lshlrev_b32 v55, 0x2, v55                        // Bias address scaled by BPE
ds_read_b32 v52, v55 offset:0                      // load Bias
ds_read_b32 v53, v55 offset:512                    // load scaleAlpha
v_add_lshl_u32 v54, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v54, v16, v54, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v59, v12, s72
v_lshlrev_b32 v59, 0x2, v59                        // Bias address scaled by BPE
ds_read_b32 v56, v59 offset:0                      // load Bias
ds_read_b32 v57, v59 offset:512                    // load scaleAlpha
v_add_lshl_u32 v58, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v58, v16, v58, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(1, 0, 0, 0), (1, 0, 0, 1), (1, 0, 0, 2), (1, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+-11], s[sgprAlpha], v[vgprValuC+4] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-3], s[sgprAlpha], v[vgprValuC+5] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-2], s[sgprAlpha], v[vgprValuC+6] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-1], s[sgprAlpha], v[vgprValuC+7] // Multiply MI out reg with alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+-11], v45, v[vgprValuC+-11]  // *= ScaleAlphaVecVMul
v_add_f32 v12, v44, v[vgprValuC+-11]               // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v17, v12
v_cvt_pk_bf16_f32 v17, v[vgprValuC+-11], v[vgprValuC+-11] // convert C to bf16 in gwvw==1
buffer_store_short v17, v46, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-3], v49, v[vgprValuC+-3]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v48, v[vgprValuC+-3]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v25, v12
v_cvt_pk_bf16_f32 v25, v[vgprValuC+-3], v[vgprValuC+-3] // convert C to bf16 in gwvw==1
buffer_store_short v25, v50, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-2], v53, v[vgprValuC+-2]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v52, v[vgprValuC+-2]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v26, v12
v_cvt_pk_bf16_f32 v26, v[vgprValuC+-2], v[vgprValuC+-2] // convert C to bf16 in gwvw==1
buffer_store_short v26, v54, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-1], v57, v[vgprValuC+-1]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v56, v[vgprValuC+-1]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v27, v12
v_cvt_pk_bf16_f32 v27, v[vgprValuC+-1], v[vgprValuC+-1] // convert C to bf16 in gwvw==1
buffer_store_short v27, v58, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #2 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw1); (2,0,0,1:vw1); (2,0,0,2:vw1); (2,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v16, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v47, v8, s72
v_lshlrev_b32 v47, 0x2, v47                        // Bias address scaled by BPE
ds_read_b32 v44, v47 offset:0                      // load Bias
ds_read_b32 v45, v47 offset:512                    // load scaleAlpha
v_add_lshl_u32 v46, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v46, v16, v46, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v51, v12, s72
v_lshlrev_b32 v51, 0x2, v51                        // Bias address scaled by BPE
ds_read_b32 v48, v51 offset:0                      // load Bias
ds_read_b32 v49, v51 offset:512                    // load scaleAlpha
v_add_lshl_u32 v50, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v16, v50, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v55, v12, s72
v_lshlrev_b32 v55, 0x2, v55                        // Bias address scaled by BPE
ds_read_b32 v52, v55 offset:0                      // load Bias
ds_read_b32 v53, v55 offset:512                    // load scaleAlpha
v_add_lshl_u32 v54, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v54, v16, v54, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v59, v12, s72
v_lshlrev_b32 v59, 0x2, v59                        // Bias address scaled by BPE
ds_read_b32 v56, v59 offset:0                      // load Bias
ds_read_b32 v57, v59 offset:512                    // load scaleAlpha
v_add_lshl_u32 v58, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v58, v16, v58, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 0, 0, 1), (2, 0, 0, 2), (2, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+-11], s[sgprAlpha], v[vgprValuC+8] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-3], s[sgprAlpha], v[vgprValuC+9] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-2], s[sgprAlpha], v[vgprValuC+10] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-1], s[sgprAlpha], v[vgprValuC+11] // Multiply MI out reg with alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+-11], v45, v[vgprValuC+-11]  // *= ScaleAlphaVecVMul
v_add_f32 v12, v44, v[vgprValuC+-11]               // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v17, v12
v_cvt_pk_bf16_f32 v17, v[vgprValuC+-11], v[vgprValuC+-11] // convert C to bf16 in gwvw==1
buffer_store_short v17, v46, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-3], v49, v[vgprValuC+-3]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v48, v[vgprValuC+-3]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v25, v12
v_cvt_pk_bf16_f32 v25, v[vgprValuC+-3], v[vgprValuC+-3] // convert C to bf16 in gwvw==1
buffer_store_short v25, v50, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-2], v53, v[vgprValuC+-2]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v52, v[vgprValuC+-2]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v26, v12
v_cvt_pk_bf16_f32 v26, v[vgprValuC+-2], v[vgprValuC+-2] // convert C to bf16 in gwvw==1
buffer_store_short v26, v54, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-1], v57, v[vgprValuC+-1]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v56, v[vgprValuC+-1]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v27, v12
v_cvt_pk_bf16_f32 v27, v[vgprValuC+-1], v[vgprValuC+-1] // convert C to bf16 in gwvw==1
buffer_store_short v27, v58, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #3 (d1,d0,vc1,vc0) = */
/*    (3,0,0,0:vw1); (3,0,0,1:vw1); (3,0,0,2:vw1); (3,0,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v16, BufferOOB
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v47, v8, s72
v_lshlrev_b32 v47, 0x2, v47                        // Bias address scaled by BPE
ds_read_b32 v44, v47 offset:0                      // load Bias
ds_read_b32 v45, v47 offset:512                    // load scaleAlpha
v_add_lshl_u32 v46, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v46, v16, v46, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,1) */
v_add_co_u32 v12, vcc, v8, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v51, v12, s72
v_lshlrev_b32 v51, 0x2, v51                        // Bias address scaled by BPE
ds_read_b32 v48, v51 offset:0                      // load Bias
ds_read_b32 v49, v51 offset:512                    // load scaleAlpha
v_add_lshl_u32 v50, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v16, v50, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,2) */
v_add_co_u32 v12, vcc, v8, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v55, v12, s72
v_lshlrev_b32 v55, 0x2, v55                        // Bias address scaled by BPE
ds_read_b32 v52, v55 offset:0                      // load Bias
ds_read_b32 v53, v55 offset:512                    // load scaleAlpha
v_add_lshl_u32 v54, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v54, v16, v54, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,3) */
v_add_co_u32 v12, vcc, v8, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[72:73], v12, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v59, v12, s72
v_lshlrev_b32 v59, 0x2, v59                        // Bias address scaled by BPE
ds_read_b32 v56, v59 offset:0                      // load Bias
ds_read_b32 v57, v59 offset:512                    // load scaleAlpha
v_add_lshl_u32 v58, v11, v12, 1                    // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v58, v16, v58, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(3, 0, 0, 0), (3, 0, 0, 1), (3, 0, 0, 2), (3, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+-11], s[sgprAlpha], v[vgprValuC+12] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-3], s[sgprAlpha], v[vgprValuC+13] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-2], s[sgprAlpha], v[vgprValuC+14] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+-1], s[sgprAlpha], v[vgprValuC+15] // Multiply MI out reg with alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+-11], v45, v[vgprValuC+-11]  // *= ScaleAlphaVecVMul
v_add_f32 v12, v44, v[vgprValuC+-11]               // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v17, v12
v_cvt_pk_bf16_f32 v17, v[vgprValuC+-11], v[vgprValuC+-11] // convert C to bf16 in gwvw==1
buffer_store_short v17, v46, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-3], v49, v[vgprValuC+-3]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v48, v[vgprValuC+-3]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v25, v12
v_cvt_pk_bf16_f32 v25, v[vgprValuC+-3], v[vgprValuC+-3] // convert C to bf16 in gwvw==1
buffer_store_short v25, v50, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-2], v53, v[vgprValuC+-2]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v52, v[vgprValuC+-2]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v26, v12
v_cvt_pk_bf16_f32 v26, v[vgprValuC+-2], v[vgprValuC+-2] // convert C to bf16 in gwvw==1
buffer_store_short v26, v54, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+-1], v57, v[vgprValuC+-1]    // *= ScaleAlphaVecVMul
v_add_f32 v12, v56, v[vgprValuC+-1]                // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b32 v27, v12
v_cvt_pk_bf16_f32 v27, v[vgprValuC+-1], v[vgprValuC+-1] // convert C to bf16 in gwvw==1
buffer_store_short v27, v58, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B0_FD0_VW1_Then_Deferred_Return_1_StockFallback, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_4_StockFallback           // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_Return_1_StockFallback
label_DeferredReturnDir_4_StockFallback:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_Return_1_StockFallback
label_GW_B0_FD0_VW4_Then_Deferred_3_StockFallback:
s_cmpk_eq_u32 s[sgprActivationType], 3             // activationType == 3
s_cbranch_scc1 label_To_Activation_Gelu_VW4_2_beta_0_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 5             // activationType == 5
s_cbranch_scc1 label_To_Activation_Relu_VW4_2_beta_0_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 6             // activationType == 6
s_cbranch_scc1 label_To_Activation_Sigmoid_VW4_2_beta_0_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 11            // activationType == 11
s_cbranch_scc1 label_To_Activation_Silu_VW4_2_beta_0_StockFallback // Branch if true
s_cmpk_eq_u32 s[sgprActivationType], 13            // activationType == 13
s_cbranch_scc1 label_To_Activation_Clamp_VW4_2_beta_0_StockFallback // Branch if true
label_To_Activation_None_VW4_2_beta_0_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_None_VW4_2_StockFallback, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_6_StockFallback
label_To_Activation_Gelu_VW4_2_beta_0_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Gelu_VW4_2_StockFallback, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_6_StockFallback
label_To_Activation_Relu_VW4_2_beta_0_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Relu_VW4_2_StockFallback, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_6_StockFallback
label_To_Activation_Sigmoid_VW4_2_beta_0_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Sigmoid_VW4_2_StockFallback, 4   // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_6_StockFallback
label_To_Activation_Silu_VW4_2_beta_0_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Silu_VW4_2_StockFallback, 4      // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_6_StockFallback
label_To_Activation_Clamp_VW4_2_beta_0_StockFallback:
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s64, label_Activation_Clamp_VW4_2_StockFallback, 4     // target branch offset
s_add_u32 s8, s8, s64                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_branch label_ActivationSetPCAddrEnd_6_StockFallback
label_ActivationSetPCAddrEnd_6_StockFallback:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=4 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4); (2,0,0,0:vw4); (3,0,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v16, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v25, v8, s72
v_lshlrev_b32 v25, 0x2, v25                        // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b128 v[60:63], v25 offset:0                // load Bias
ds_read_b128 v[64:67], v25 offset:512              // load scaleAlpha
v_add_lshl_u32 v17, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v17, v16, v17, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v27, v8, s72
v_lshlrev_b32 v27, 0x2, v27                        // Bias address scaled by BPE
v_add_lshl_u32 v26, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v16, v26, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v69, v8, s72
v_lshlrev_b32 v69, 0x2, v69                        // Bias address scaled by BPE
v_add_lshl_u32 v68, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v68, v16, v68, s[76:77]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v9, vcc, v9, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s72, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v10, v10, s72                            // ROWINC- Move cinRowPtr to next row
s_mul_i32 s72, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v11, v11, s72                            // Move coutRowPtrD to next row
v_cmp_lt_u32 s[72:73], v8, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[76:77], v9, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[76:77], s[72:73], s[76:77]             // in0 && in1
s_mul_i32 s72, 32, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v71, v8, s72
v_lshlrev_b32 v71, 0x2, v71                        // Bias address scaled by BPE
v_add_lshl_u32 v70, v11, v8, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v16, v70, s[76:77]              // LDD clip if OOB. offset

/* rC *= alpha batchElements=[(0, 0, 0, 0), (1, 0, 0, 0), (2, 0, 0, 0), (3, 0, 0, 0)] */
v_mul_f32 v[vgprValuC+16], s[sgprAlpha], v[vgprValuC+0] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+17], s[sgprAlpha], v[vgprValuC+1] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+18], s[sgprAlpha], v[vgprValuC+2] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+19], s[sgprAlpha], v[vgprValuC+3] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+20], s[sgprAlpha], v[vgprValuC+4] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+21], s[sgprAlpha], v[vgprValuC+5] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+22], s[sgprAlpha], v[vgprValuC+6] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+23], s[sgprAlpha], v[vgprValuC+7] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+24], s[sgprAlpha], v[vgprValuC+8] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+25], s[sgprAlpha], v[vgprValuC+9] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+26], s[sgprAlpha], v[vgprValuC+10] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+27], s[sgprAlpha], v[vgprValuC+11] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+28], s[sgprAlpha], v[vgprValuC+12] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+29], s[sgprAlpha], v[vgprValuC+13] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+30], s[sgprAlpha], v[vgprValuC+14] // Multiply MI out reg with alpha
v_mul_f32 v[vgprValuC+31], s[sgprAlpha], v[vgprValuC+15] // Multiply MI out reg with alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], v[64:65], v[vgprValuC+16:vgprValuC+16+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], v[66:67], v[vgprValuC+18:vgprValuC+18+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+16:vgprValuC+16+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+18:vgprValuC+18+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[44:45], v[12:13]
v_mov_b64 v[46:47], v[14:15]
v_cvt_pk_bf16_f32 v44, v[vgprValuC+16], v[vgprValuC+17] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v45, v[vgprValuC+18], v[vgprValuC+19] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[44:45], v17, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], v[64:65], v[vgprValuC+20:vgprValuC+20+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], v[66:67], v[vgprValuC+22:vgprValuC+22+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+20:vgprValuC+20+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+22:vgprValuC+22+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[48:49], v[12:13]
v_mov_b64 v[50:51], v[14:15]
v_cvt_pk_bf16_f32 v48, v[vgprValuC+20], v[vgprValuC+21] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v49, v[vgprValuC+22], v[vgprValuC+23] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[48:49], v26, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_pk_mul_f32 v[vgprValuC+24:vgprValuC+24+1], v[64:65], v[vgprValuC+24:vgprValuC+24+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+26:vgprValuC+26+1], v[66:67], v[vgprValuC+26:vgprValuC+26+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+24:vgprValuC+24+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+26:vgprValuC+26+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[52:53], v[12:13]
v_mov_b64 v[54:55], v[14:15]
v_cvt_pk_bf16_f32 v52, v[vgprValuC+24], v[vgprValuC+25] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v53, v[vgprValuC+26], v[vgprValuC+27] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[52:53], v68, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[64:65], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(64)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[66:67], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(64)(2)
v_pk_add_f32 v[12:13], v[60:61], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[14:15], v[62:63], v[vgprValuC+30:vgprValuC+30+1] // C += bias
s_swappc_b64 s[38:39], s[8:9]
v_mov_b64 v[56:57], v[12:13]
v_mov_b64 v[58:59], v[14:15]
v_cvt_pk_bf16_f32 v56, v[vgprValuC+28], v[vgprValuC+29] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v57, v[vgprValuC+30], v[vgprValuC+31] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[56:57], v70, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B0_FD0_VW4_Then_Deferred_Return_3_StockFallback, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_5_StockFallback           // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_Return_3_StockFallback
label_DeferredReturnDir_5_StockFallback:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_Return_3_StockFallback
label_GW_Partials_E0_Deferred_StockFallback:
v_readfirstlane_b32 s8, v7
s_mov_b64 s[sgprSrdWS:sgprSrdWS+1], s[sgprAddressWS:sgprAddressWS+1]
s_mov_b32 s[sgprSrdWS+2], BufferOOB
s_mov_b32 s[sgprSrdWS+3], Srd127_96

s_mul_i32 s9, 0x2000, s8                           // Offset to correct partials tile (low word)
s_mul_hi_u32 s38, 0x2000, s8                       // partials tile offset (high word) for 64-bit SRD
s_add_u32 s[sgprSrdWS+0], s[sgprSrdWS+0], s9       // add lo to SRD
s_addc_u32 s[sgprSrdWS+1], s[sgprSrdWS+1], s38     // add hi (offset high word + lo carry) to SRD

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=4 */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 */

/******************************************/
/* Partials Write Batch #0 (d1,d0,vc1,vc0) = */
/*      (0,0,0,0:vw4); (1,0,0,0:vw4); (2,0,0,0:vw4); (3,0,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v[vgprValuC+44], v28                     // copy MI out reg to vreg[0]
v_mov_b32 v[vgprValuC+45], v29                     // copy MI out reg to vreg[1]
v_mov_b32 v[vgprValuC+46], v30                     // copy MI out reg to vreg[2]
v_mov_b32 v[vgprValuC+47], v31                     // copy MI out reg to vreg[3]
v_mov_b32 v[vgprValuC+48], v32                     // copy MI out reg to vreg[4]
v_mov_b32 v[vgprValuC+49], v33                     // copy MI out reg to vreg[5]
v_mov_b32 v[vgprValuC+50], v34                     // copy MI out reg to vreg[6]
v_mov_b32 v[vgprValuC+51], v35                     // copy MI out reg to vreg[7]
v_mov_b32 v[vgprValuC+52], v36                     // copy MI out reg to vreg[8]
v_mov_b32 v[vgprValuC+53], v37                     // copy MI out reg to vreg[9]
v_mov_b32 v[vgprValuC+54], v38                     // copy MI out reg to vreg[10]
v_mov_b32 v[vgprValuC+55], v39                     // copy MI out reg to vreg[11]
v_mov_b32 v[vgprValuC+56], v40                     // copy MI out reg to vreg[12]
v_mov_b32 v[vgprValuC+57], v41                     // copy MI out reg to vreg[13]
v_mov_b32 v[vgprValuC+58], v42                     // copy MI out reg to vreg[14]
v_mov_b32 v[vgprValuC+59], v43                     // copy MI out reg to vreg[15]

/* apply mask, calc new C and issue writes */
v_mov_b32 v19, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v20, 0x7fff0000                          // fp32 Nan
v_mov_b32 v21, 0x7fff                              // rounding bias for bfloat16
v_lshlrev_b32 v17, 4, v[vgprSerial]                // v17 = v[vgprSerial] * 16
s_mov_b32 s64, 0                                   // Init sgpr offset
buffer_store_dwordx4 v[72:75], v17, s[sgprSrdWS:sgprSrdWS+3], s64 offen offset:0 sc0 sc1 // addStore
s_add_u32 s64, s64, 2048                           // Inc sgpr offset
buffer_store_dwordx4 v[76:79], v17, s[sgprSrdWS:sgprSrdWS+3], s64 offen offset:0 sc0 sc1 // addStore
s_add_u32 s64, s64, 2048                           // Inc sgpr offset
buffer_store_dwordx4 v[80:83], v17, s[sgprSrdWS:sgprSrdWS+3], s64 offen offset:0 sc0 sc1 // addStore
s_add_u32 s64, s64, 2048                           // Inc sgpr offset
buffer_store_dwordx4 v[84:87], v17, s[sgprSrdWS:sgprSrdWS+3], s64 offen offset:0 sc0 sc1 // addStore
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_waitcnt vmcnt(0)                                 // release: wait for partials stores before flag
s_barrier                                          // store all data before setting flag
v_readfirstlane_b32 s8, v7
s_lshl_b32 s64, s8, 2                              // flag offset based on physical partial slot
v_readfirstlane_b32 s8, v[vgprSerial]              // Wave 0 updates flags
s_cmp_eq_u32 s8, 0                                 // Check for wave 0
s_cbranch_scc0 label_SK_SkipFlagSet_StockFallback                // Skip flag set
s_mov_b32 s8, 1                                    // flag data
v_mov_b32 v26, s8                                  // move flag value to vgpr
v_mov_b32 v27, 0                                   // zero vaddr offset
s_mov_b64 s[72:73], s[sgprAddressFlags:sgprAddressFlags+1]
s_mov_b32 s74, BufferOOB
s_mov_b32 s75, Srd127_96
s_sub_u32 s38, 0, exec_lo
s_subb_u32 s39, 0, exec_hi
s_and_saveexec_b64 s[38:39], s[38:39]
buffer_store_dword v26, v27, s[72:75], s64 offen offset:0 sc0 sc1 // set flag
s_waitcnt vmcnt(0)                                 // release: wait for partials stores before flag
s_mov_b64 exec, s[38:39]
label_SK_SkipFlagSet_StockFallback:
// jump to end
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_Partials_E0_Deferred_Return_StockFallback, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_PartialsDeferredReturnDir_StockFallback     // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_Partials_E0_Deferred_Return_StockFallback
label_PartialsDeferredReturnDir_StockFallback:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_Partials_E0_Deferred_Return_StockFallback
label_GW_B0_Deferred_StockFallback:
.set sgprAddressScaleA, UNDEF
.set sgprAddressScaleB, UNDEF
.set sgprAddressScaleAlphaVec, UNDEF
.set sgprSrdScaleAlphaVec, UNDEF

/* hoisted 16bit dwordx4 store lane math (wave-invariant, once per store) */
v_and_b32 v21, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v21, 4, v21                          // lane_group = lane_id >> 4
v_lshlrev_b32 v21, 3, v21                          // vgprLaneGroupDelta = lane_group * 8
v_lshrrev_b32 v20, 3, v21                          // lane_group = vgprLaneGroupDelta >> 3
v_and_b32 v20, 1, v20                              // lane_group & 1
v_mul_lo_u32 v20, v20, 24                          // (lane_group&1)*12 rows = permlane16 row-byte delta
label_GW_B0_MB_StockFallback:
label_GW_B0_FD0_MB_StockFallback:

/* Edge/NonEdge store path check (M): Size % 32 > 0 -> Edge store; else -> NonEdge store */
s_and_b32 s64, 31, s[sgprSizeI]                    // s64 = s[sgprSizeI] % 32
s_add_u32 s65, -0x1, s[sgprNumWorkGroups0]
s_cmp_ge_u32 s[sgprWorkGroup0], s65                // wg0 >= nwg0-1 ?
s_cselect_b32 s64, s64, 0                          // set rem
s_cmpk_gt_u32 s64, 0                               // rem > 0
s_cbranch_scc1 label_GW_B0_FD0_VW4_MB_Else_StockFallback         // jump if edges required

/* Edge/NonEdge store path check (N (isSize1)): Size % 64 > 0 -> Edge store; else -> NonEdge store */
s_and_b32 s64, 63, s[sgprSizeJ]                    // s64 = s[sgprSizeJ] % 64
s_add_u32 s65, -0x1, s[sgprNumWorkGroups1]
s_cmp_ge_u32 s[sgprWorkGroup1], s65                // wg1 >= nwg1-1
s_cselect_b32 s64, s64, 0                          // set rem
s_cmpk_gt_u32 s64, 0                               // rem > 0
s_cbranch_scc1 label_GW_B0_FD0_VW4_MB_Then_StockFallback         // jump if edges required
label_GW_B0_FD0_VW4_MB_NonEdge_StockFallback:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=4 */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4); (2,0,0,0:vw4); (3,0,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_lshl_u32 v15, v11, v8, 2                     // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=8, coord0Vgpr=8 (multiple bpe)

/* rC *= alpha batchElements=[(0, 0, 0, 0), (1, 0, 0, 0), (2, 0, 0, 0), (3, 0, 0, 0)] */
v_mov_b32 v[vgprValuC+-4], v[vgprValuC+0]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-3], v[vgprValuC+1]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-2], v[vgprValuC+2]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+-1], v[vgprValuC+3]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+16], v[vgprValuC+4]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+17], v[vgprValuC+5]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+18], v[vgprValuC+6]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+19], v[vgprValuC+7]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+20], v[vgprValuC+8]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+21], v[vgprValuC+9]          // Rearrange MI out reg
v_mov_b32 v[vgprValuC+22], v[vgprValuC+10]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+23], v[vgprValuC+11]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+24], v[vgprValuC+12]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+25], v[vgprValuC+13]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+26], v[vgprValuC+14]         // Rearrange MI out reg
v_mov_b32 v[vgprValuC+27], v[vgprValuC+15]         // Rearrange MI out reg

/* apply mask, calc new C and issue writes */
buffer_store_dwordx4 v[24:27], v15, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_mul_i32 s64, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s64        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_store_dwordx4 v[44:47], v15, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_mul_i32 s64, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s64        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_store_dwordx4 v[48:51], v15, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_mul_i32 s64, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s64        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_store_dwordx4 v[52:55], v15, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End_2_StockFallback                            // jump to end
label_GW_B0_FD0_VW4_MB_NonEdgeEnd_StockFallback:
label_GW_B0_FD0_VW4_MB_Then_StockFallback:
// edge store (deferred)
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B0_FD0_VW4_Then_Deferred_2_StockFallback, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_1_StockFallback             // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_2_StockFallback
label_ThenDeferredDir_1_StockFallback:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_2_StockFallback
/* ============================================================ */
/*  Edge store B0 FD0 VW4 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_FD0_VW4_Then_Deferred_Return_2_StockFallback:
// jump to end
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s15, label_GW_End_2_StockFallback, 4                   // target branch offset
s_cmp_ge_i32 s15, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_1_StockFallback       // jump when positive
s_abs_i32 s15, s15                                 // abs offset
s_sub_u32 s8, s8, s15                              // sub target branch offset
s_subb_u32 s9, s9, 0                               // sub high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End_2_StockFallback
label_ThenDeferredReturnDir_1_StockFallback:
s_add_u32 s8, s8, s15                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End_2_StockFallback
label_GW_B0_FD0_VW4_MB_Else_StockFallback:
label_GW_B0_FD0_VW1_MB_Else_StockFallback:
label_GW_B0_FD0_VW1_MB_Then_StockFallback:
// edge store (deferred)
s_getpc_b64 s[64:65]                               // addr of next instr
s_add_i32 s66, label_GW_B0_FD0_VW1_Then_Deferred_StockFallback, 4 // target branch offset
s_cmp_ge_i32 s66, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_StockFallback               // jump when positive
s_abs_i32 s66, s66                                 // abs offset
s_sub_u32 s64, s64, s66                            // sub target branch offset
s_subb_u32 s65, s65, 0                             // sub high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_StockFallback
label_ThenDeferredDir_StockFallback:
s_add_u32 s64, s64, s66                            // add target branch offset
s_addc_u32 s65, s65, 0                             // add high and carry
s_setpc_b64 s[64:65]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_StockFallback
/* ============================================================ */
/*  Edge store B0 FD0 VW1 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_FD0_VW1_Then_Deferred_Return_StockFallback:
// jump to end
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s15, label_GW_End_2_StockFallback, 4                   // target branch offset
s_cmp_ge_i32 s15, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_StockFallback         // jump when positive
s_abs_i32 s15, s15                                 // abs offset
s_sub_u32 s8, s8, s15                              // sub target branch offset
s_subb_u32 s9, s9, 0                               // sub high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End_2_StockFallback
label_ThenDeferredReturnDir_StockFallback:
s_add_u32 s8, s8, s15                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End_2_StockFallback
label_GW_End_2_StockFallback:
s_branch label_KernelEnd_StockFallback                           // skip over activation functions
label_Activation_None_VW4_StockFallback:
s_setpc_b64 s[58:59]
label_Activation_Gelu_VW4_StockFallback:
v_mul_f32 v138, 0x3d372713, v134                   // k1 * x
v_fma_f32 v138, v134, v138, 1.0                    // 1 + (k1 * x * x)
v_mul_f32 v138, v134, v138                         // x * (1 + k1 * x * x)
v_mul_f32 v138, 0x40135761, v138                   //  (fused 2.302208)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // e^2x + 1
v_rcp_f32 v138, v138                               // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v138, -2.0, v138, 2.0                    //  ( + 1 (fused))
v_mul_f32 v138, v134, v138                         // x * (1 + tanh(...))
v_mul_f32 v134, 0.5, v138                          // 0.5 * x * (1 + tanh(...))
v_mul_f32 v138, 0x3d372713, v135                   // k1 * x
v_fma_f32 v138, v135, v138, 1.0                    // 1 + (k1 * x * x)
v_mul_f32 v138, v135, v138                         // x * (1 + k1 * x * x)
v_mul_f32 v138, 0x40135761, v138                   //  (fused 2.302208)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // e^2x + 1
v_rcp_f32 v138, v138                               // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v138, -2.0, v138, 2.0                    //  ( + 1 (fused))
v_mul_f32 v138, v135, v138                         // x * (1 + tanh(...))
v_mul_f32 v135, 0.5, v138                          // 0.5 * x * (1 + tanh(...))
v_mul_f32 v138, 0x3d372713, v136                   // k1 * x
v_fma_f32 v138, v136, v138, 1.0                    // 1 + (k1 * x * x)
v_mul_f32 v138, v136, v138                         // x * (1 + k1 * x * x)
v_mul_f32 v138, 0x40135761, v138                   //  (fused 2.302208)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // e^2x + 1
v_rcp_f32 v138, v138                               // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v138, -2.0, v138, 2.0                    //  ( + 1 (fused))
v_mul_f32 v138, v136, v138                         // x * (1 + tanh(...))
v_mul_f32 v136, 0.5, v138                          // 0.5 * x * (1 + tanh(...))
v_mul_f32 v138, 0x3d372713, v137                   // k1 * x
v_fma_f32 v138, v137, v138, 1.0                    // 1 + (k1 * x * x)
v_mul_f32 v138, v137, v138                         // x * (1 + k1 * x * x)
v_mul_f32 v138, 0x40135761, v138                   //  (fused 2.302208)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // e^2x + 1
v_rcp_f32 v138, v138                               // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v138, -2.0, v138, 2.0                    //  ( + 1 (fused))
v_mul_f32 v138, v137, v138                         // x * (1 + tanh(...))
v_mul_f32 v137, 0.5, v138                          // 0.5 * x * (1 + tanh(...))
s_setpc_b64 s[58:59]
label_Activation_Relu_VW4_StockFallback:
v_max_f32 v134, v134, 0                            // x = max(0, x)
v_max_f32 v135, v135, 0                            // x = max(0, x)
v_max_f32 v136, v136, 0                            // x = max(0, x)
v_max_f32 v137, v137, 0                            // x = max(0, x)
s_setpc_b64 s[58:59]
label_Activation_Sigmoid_VW4_StockFallback:
v_mul_f32 v134, 0xbfb8aa3b, v134                   //  (fused -1.442695)
v_exp_f32 v134, v134                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v134, 1.0, v134                          // 1 + exp(-x)
v_rcp_f32 v134, v134                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v135, 0xbfb8aa3b, v135                   //  (fused -1.442695)
v_exp_f32 v135, v135                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v135, 1.0, v135                          // 1 + exp(-x)
v_rcp_f32 v135, v135                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v136, 0xbfb8aa3b, v136                   //  (fused -1.442695)
v_exp_f32 v136, v136                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v136, 1.0, v136                          // 1 + exp(-x)
v_rcp_f32 v136, v136                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v137, 0xbfb8aa3b, v137                   //  (fused -1.442695)
v_exp_f32 v137, v137                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v137, 1.0, v137                          // 1 + exp(-x)
v_rcp_f32 v137, v137                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
s_setpc_b64 s[58:59]
label_Activation_Silu_VW4_StockFallback:
v_mul_f32 v138, -1.4426950408889634, v134          //  (fused -1.442695)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // 1 + exp(-x)
v_rcp_f32 v138, v138                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v134, v134, v138                         // x / (1 + exp(-x))
v_mul_f32 v138, -1.4426950408889634, v135          //  (fused -1.442695)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // 1 + exp(-x)
v_rcp_f32 v138, v138                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v135, v135, v138                         // x / (1 + exp(-x))
v_mul_f32 v138, -1.4426950408889634, v136          //  (fused -1.442695)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // 1 + exp(-x)
v_rcp_f32 v138, v138                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v136, v136, v138                         // x / (1 + exp(-x))
v_mul_f32 v138, -1.4426950408889634, v137          //  (fused -1.442695)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // 1 + exp(-x)
v_rcp_f32 v138, v138                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v137, v137, v138                         // x / (1 + exp(-x))
s_setpc_b64 s[58:59]
label_Activation_Clamp_VW4_StockFallback:
v_min_f32 v134, s[sgpractivationBeta], v134        // min(x, beta)
v_max_f32 v134, s[sgpractivationAlpha], v134       // max(alpha, min(x, beta))
v_min_f32 v135, s[sgpractivationBeta], v135        // min(x, beta)
v_max_f32 v135, s[sgpractivationAlpha], v135       // max(alpha, min(x, beta))
v_min_f32 v136, s[sgpractivationBeta], v136        // min(x, beta)
v_max_f32 v136, s[sgpractivationAlpha], v136       // max(alpha, min(x, beta))
v_min_f32 v137, s[sgpractivationBeta], v137        // min(x, beta)
v_max_f32 v137, s[sgpractivationAlpha], v137       // max(alpha, min(x, beta))
s_setpc_b64 s[58:59]
label_Activation_None_VW4_1_StockFallback:
s_setpc_b64 s[58:59]
label_Activation_Gelu_VW4_1_StockFallback:
v_mul_f32 v138, 0x3d372713, v134                   // k1 * x
v_fma_f32 v138, v134, v138, 1.0                    // 1 + (k1 * x * x)
v_mul_f32 v138, v134, v138                         // x * (1 + k1 * x * x)
v_mul_f32 v138, 0x40135761, v138                   //  (fused 2.302208)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // e^2x + 1
v_rcp_f32 v138, v138                               // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v138, -2.0, v138, 2.0                    //  ( + 1 (fused))
v_mul_f32 v138, v134, v138                         // x * (1 + tanh(...))
v_mul_f32 v134, 0.5, v138                          // 0.5 * x * (1 + tanh(...))
v_mul_f32 v138, 0x3d372713, v135                   // k1 * x
v_fma_f32 v138, v135, v138, 1.0                    // 1 + (k1 * x * x)
v_mul_f32 v138, v135, v138                         // x * (1 + k1 * x * x)
v_mul_f32 v138, 0x40135761, v138                   //  (fused 2.302208)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // e^2x + 1
v_rcp_f32 v138, v138                               // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v138, -2.0, v138, 2.0                    //  ( + 1 (fused))
v_mul_f32 v138, v135, v138                         // x * (1 + tanh(...))
v_mul_f32 v135, 0.5, v138                          // 0.5 * x * (1 + tanh(...))
v_mul_f32 v138, 0x3d372713, v136                   // k1 * x
v_fma_f32 v138, v136, v138, 1.0                    // 1 + (k1 * x * x)
v_mul_f32 v138, v136, v138                         // x * (1 + k1 * x * x)
v_mul_f32 v138, 0x40135761, v138                   //  (fused 2.302208)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // e^2x + 1
v_rcp_f32 v138, v138                               // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v138, -2.0, v138, 2.0                    //  ( + 1 (fused))
v_mul_f32 v138, v136, v138                         // x * (1 + tanh(...))
v_mul_f32 v136, 0.5, v138                          // 0.5 * x * (1 + tanh(...))
v_mul_f32 v138, 0x3d372713, v137                   // k1 * x
v_fma_f32 v138, v137, v138, 1.0                    // 1 + (k1 * x * x)
v_mul_f32 v138, v137, v138                         // x * (1 + k1 * x * x)
v_mul_f32 v138, 0x40135761, v138                   //  (fused 2.302208)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // e^2x + 1
v_rcp_f32 v138, v138                               // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v138, -2.0, v138, 2.0                    //  ( + 1 (fused))
v_mul_f32 v138, v137, v138                         // x * (1 + tanh(...))
v_mul_f32 v137, 0.5, v138                          // 0.5 * x * (1 + tanh(...))
s_setpc_b64 s[58:59]
label_Activation_Relu_VW4_1_StockFallback:
v_max_f32 v134, v134, 0                            // x = max(0, x)
v_max_f32 v135, v135, 0                            // x = max(0, x)
v_max_f32 v136, v136, 0                            // x = max(0, x)
v_max_f32 v137, v137, 0                            // x = max(0, x)
s_setpc_b64 s[58:59]
label_Activation_Sigmoid_VW4_1_StockFallback:
v_mul_f32 v134, 0xbfb8aa3b, v134                   //  (fused -1.442695)
v_exp_f32 v134, v134                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v134, 1.0, v134                          // 1 + exp(-x)
v_rcp_f32 v134, v134                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v135, 0xbfb8aa3b, v135                   //  (fused -1.442695)
v_exp_f32 v135, v135                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v135, 1.0, v135                          // 1 + exp(-x)
v_rcp_f32 v135, v135                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v136, 0xbfb8aa3b, v136                   //  (fused -1.442695)
v_exp_f32 v136, v136                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v136, 1.0, v136                          // 1 + exp(-x)
v_rcp_f32 v136, v136                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v137, 0xbfb8aa3b, v137                   //  (fused -1.442695)
v_exp_f32 v137, v137                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v137, 1.0, v137                          // 1 + exp(-x)
v_rcp_f32 v137, v137                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
s_setpc_b64 s[58:59]
label_Activation_Silu_VW4_1_StockFallback:
v_mul_f32 v138, -1.4426950408889634, v134          //  (fused -1.442695)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // 1 + exp(-x)
v_rcp_f32 v138, v138                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v134, v134, v138                         // x / (1 + exp(-x))
v_mul_f32 v138, -1.4426950408889634, v135          //  (fused -1.442695)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // 1 + exp(-x)
v_rcp_f32 v138, v138                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v135, v135, v138                         // x / (1 + exp(-x))
v_mul_f32 v138, -1.4426950408889634, v136          //  (fused -1.442695)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // 1 + exp(-x)
v_rcp_f32 v138, v138                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v136, v136, v138                         // x / (1 + exp(-x))
v_mul_f32 v138, -1.4426950408889634, v137          //  (fused -1.442695)
v_exp_f32 v138, v138                               // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v138, 1.0, v138                          // 1 + exp(-x)
v_rcp_f32 v138, v138                               // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v137, v137, v138                         // x / (1 + exp(-x))
s_setpc_b64 s[58:59]
label_Activation_Clamp_VW4_1_StockFallback:
v_min_f32 v134, s[sgpractivationBeta], v134        // min(x, beta)
v_max_f32 v134, s[sgpractivationAlpha], v134       // max(alpha, min(x, beta))
v_min_f32 v135, s[sgpractivationBeta], v135        // min(x, beta)
v_max_f32 v135, s[sgpractivationAlpha], v135       // max(alpha, min(x, beta))
v_min_f32 v136, s[sgpractivationBeta], v136        // min(x, beta)
v_max_f32 v136, s[sgpractivationAlpha], v136       // max(alpha, min(x, beta))
v_min_f32 v137, s[sgpractivationBeta], v137        // min(x, beta)
v_max_f32 v137, s[sgpractivationAlpha], v137       // max(alpha, min(x, beta))
s_setpc_b64 s[58:59]
label_Activation_None_VW4_2_StockFallback:
s_setpc_b64 s[38:39]
label_Activation_Gelu_VW4_2_StockFallback:
v_mul_f32 v16, 0x3d372713, v12                     // k1 * x
v_fma_f32 v16, v12, v16, 1.0                       // 1 + (k1 * x * x)
v_mul_f32 v16, v12, v16                            // x * (1 + k1 * x * x)
v_mul_f32 v16, 0x40135761, v16                     //  (fused 2.302208)
v_exp_f32 v16, v16                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v16, 1.0, v16                            // e^2x + 1
v_rcp_f32 v16, v16                                 // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v16, -2.0, v16, 2.0                      //  ( + 1 (fused))
v_mul_f32 v16, v12, v16                            // x * (1 + tanh(...))
v_mul_f32 v12, 0.5, v16                            // 0.5 * x * (1 + tanh(...))
v_mul_f32 v16, 0x3d372713, v13                     // k1 * x
v_fma_f32 v16, v13, v16, 1.0                       // 1 + (k1 * x * x)
v_mul_f32 v16, v13, v16                            // x * (1 + k1 * x * x)
v_mul_f32 v16, 0x40135761, v16                     //  (fused 2.302208)
v_exp_f32 v16, v16                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v16, 1.0, v16                            // e^2x + 1
v_rcp_f32 v16, v16                                 // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v16, -2.0, v16, 2.0                      //  ( + 1 (fused))
v_mul_f32 v16, v13, v16                            // x * (1 + tanh(...))
v_mul_f32 v13, 0.5, v16                            // 0.5 * x * (1 + tanh(...))
v_mul_f32 v16, 0x3d372713, v14                     // k1 * x
v_fma_f32 v16, v14, v16, 1.0                       // 1 + (k1 * x * x)
v_mul_f32 v16, v14, v16                            // x * (1 + k1 * x * x)
v_mul_f32 v16, 0x40135761, v16                     //  (fused 2.302208)
v_exp_f32 v16, v16                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v16, 1.0, v16                            // e^2x + 1
v_rcp_f32 v16, v16                                 // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v16, -2.0, v16, 2.0                      //  ( + 1 (fused))
v_mul_f32 v16, v14, v16                            // x * (1 + tanh(...))
v_mul_f32 v14, 0.5, v16                            // 0.5 * x * (1 + tanh(...))
v_mul_f32 v16, 0x3d372713, v15                     // k1 * x
v_fma_f32 v16, v15, v16, 1.0                       // 1 + (k1 * x * x)
v_mul_f32 v16, v15, v16                            // x * (1 + k1 * x * x)
v_mul_f32 v16, 0x40135761, v16                     //  (fused 2.302208)
v_exp_f32 v16, v16                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v16, 1.0, v16                            // e^2x + 1
v_rcp_f32 v16, v16                                 // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v16, -2.0, v16, 2.0                      //  ( + 1 (fused))
v_mul_f32 v16, v15, v16                            // x * (1 + tanh(...))
v_mul_f32 v15, 0.5, v16                            // 0.5 * x * (1 + tanh(...))
s_setpc_b64 s[38:39]
label_Activation_Relu_VW4_2_StockFallback:
v_max_f32 v12, v12, 0                              // x = max(0, x)
v_max_f32 v13, v13, 0                              // x = max(0, x)
v_max_f32 v14, v14, 0                              // x = max(0, x)
v_max_f32 v15, v15, 0                              // x = max(0, x)
s_setpc_b64 s[38:39]
label_Activation_Sigmoid_VW4_2_StockFallback:
v_mul_f32 v12, 0xbfb8aa3b, v12                     //  (fused -1.442695)
v_exp_f32 v12, v12                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v12, 1.0, v12                            // 1 + exp(-x)
v_rcp_f32 v12, v12                                 // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v13, 0xbfb8aa3b, v13                     //  (fused -1.442695)
v_exp_f32 v13, v13                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v13, 1.0, v13                            // 1 + exp(-x)
v_rcp_f32 v13, v13                                 // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v14, 0xbfb8aa3b, v14                     //  (fused -1.442695)
v_exp_f32 v14, v14                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v14, 1.0, v14                            // 1 + exp(-x)
v_rcp_f32 v14, v14                                 // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v15, 0xbfb8aa3b, v15                     //  (fused -1.442695)
v_exp_f32 v15, v15                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v15, 1.0, v15                            // 1 + exp(-x)
v_rcp_f32 v15, v15                                 // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
s_setpc_b64 s[38:39]
label_Activation_Silu_VW4_2_StockFallback:
v_mul_f32 v16, -1.4426950408889634, v12            //  (fused -1.442695)
v_exp_f32 v16, v16                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v16, 1.0, v16                            // 1 + exp(-x)
v_rcp_f32 v16, v16                                 // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v12, v12, v16                            // x / (1 + exp(-x))
v_mul_f32 v16, -1.4426950408889634, v13            //  (fused -1.442695)
v_exp_f32 v16, v16                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v16, 1.0, v16                            // 1 + exp(-x)
v_rcp_f32 v16, v16                                 // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v13, v13, v16                            // x / (1 + exp(-x))
v_mul_f32 v16, -1.4426950408889634, v14            //  (fused -1.442695)
v_exp_f32 v16, v16                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v16, 1.0, v16                            // 1 + exp(-x)
v_rcp_f32 v16, v16                                 // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v14, v14, v16                            // x / (1 + exp(-x))
v_mul_f32 v16, -1.4426950408889634, v15            //  (fused -1.442695)
v_exp_f32 v16, v16                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v16, 1.0, v16                            // 1 + exp(-x)
v_rcp_f32 v16, v16                                 // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v15, v15, v16                            // x / (1 + exp(-x))
s_setpc_b64 s[38:39]
label_Activation_Clamp_VW4_2_StockFallback:
v_min_f32 v12, s[sgpractivationBeta], v12          // min(x, beta)
v_max_f32 v12, s[sgpractivationAlpha], v12         // max(alpha, min(x, beta))
v_min_f32 v13, s[sgpractivationBeta], v13          // min(x, beta)
v_max_f32 v13, s[sgpractivationAlpha], v13         // max(alpha, min(x, beta))
v_min_f32 v14, s[sgpractivationBeta], v14          // min(x, beta)
v_max_f32 v14, s[sgpractivationAlpha], v14         // max(alpha, min(x, beta))
v_min_f32 v15, s[sgpractivationBeta], v15          // min(x, beta)
v_max_f32 v15, s[sgpractivationAlpha], v15         // max(alpha, min(x, beta))
s_setpc_b64 s[38:39]
label_Activation_None_VW1_StockFallback:
s_setpc_b64 s[38:39]
label_Activation_Gelu_VW1_StockFallback:
v_mul_f32 v16, 0x3d372713, v12                     // k1 * x
v_fma_f32 v16, v12, v16, 1.0                       // 1 + (k1 * x * x)
v_mul_f32 v16, v12, v16                            // x * (1 + k1 * x * x)
v_mul_f32 v16, 0x40135761, v16                     //  (fused 2.302208)
v_exp_f32 v16, v16                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v16, 1.0, v16                            // e^2x + 1
v_rcp_f32 v16, v16                                 // 1 / (e^2x + 1)
s_nop 0                                            // 1 wait states
v_fma_f32 v16, -2.0, v16, 2.0                      //  ( + 1 (fused))
v_mul_f32 v16, v12, v16                            // x * (1 + tanh(...))
v_mul_f32 v12, 0.5, v16                            // 0.5 * x * (1 + tanh(...))
s_setpc_b64 s[38:39]
label_Activation_Relu_VW1_StockFallback:
v_max_f32 v12, v12, 0                              // x = max(0, x)
s_setpc_b64 s[38:39]
label_Activation_Sigmoid_VW1_StockFallback:
v_mul_f32 v12, 0xbfb8aa3b, v12                     //  (fused -1.442695)
v_exp_f32 v12, v12                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v12, 1.0, v12                            // 1 + exp(-x)
v_rcp_f32 v12, v12                                 // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
s_setpc_b64 s[38:39]
label_Activation_Silu_VW1_StockFallback:
v_mul_f32 v16, -1.4426950408889634, v12            //  (fused -1.442695)
v_exp_f32 v16, v16                                 // exp step 2
s_nop 0                                            // 1 wait states
v_add_f32 v16, 1.0, v16                            // 1 + exp(-x)
v_rcp_f32 v16, v16                                 // 1 / (1 + exp(-x))
s_nop 0                                            // 1 wait states
v_mul_f32 v12, v12, v16                            // x / (1 + exp(-x))
s_setpc_b64 s[38:39]
label_Activation_Clamp_VW1_StockFallback:
v_min_f32 v12, s[sgpractivationBeta], v12          // min(x, beta)
v_max_f32 v12, s[sgpractivationAlpha], v12         // max(alpha, min(x, beta))
s_setpc_b64 s[38:39]
label_KernelEnd_StockFallback:
s_endpgm                                           // Kernel End
label_ASM_End_StockFallback:  /// The end of the kernel
