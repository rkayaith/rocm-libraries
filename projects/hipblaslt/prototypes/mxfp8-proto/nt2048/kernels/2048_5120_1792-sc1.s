
/******************************************/
/* Begin Kernel                           */
/******************************************/
.amdgcn_target "amdgcn-amd-amdhsa--gfx950"
.text
.protected Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_Bias_HA_S_SAB_SAV_UserArgs_MT128x128x128_MI16x16x1_SN_LDSB0_AFC1_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT2_8_MXLIBL_MXSFHPS_MO40_MGRIPM3_NTn1_NTA4_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP0_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG64_4_1_WGMXCCn1_WQS0
.globl Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_Bias_HA_S_SAB_SAV_UserArgs_MT128x128x128_MI16x16x1_SN_LDSB0_AFC1_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT2_8_MXLIBL_MXSFHPS_MO40_MGRIPM3_NTn1_NTA4_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP0_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG64_4_1_WGMXCCn1_WQS0
.p2align 8
.type Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_Bias_HA_S_SAB_SAV_UserArgs_MT128x128x128_MI16x16x1_SN_LDSB0_AFC1_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT2_8_MXLIBL_MXSFHPS_MO40_MGRIPM3_NTn1_NTA4_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP0_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG64_4_1_WGMXCCn1_WQS0,@function
.section .rodata,#alloc
.p2align 6
.amdhsa_kernel Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_Bias_HA_S_SAB_SAV_UserArgs_MT128x128x128_MI16x16x1_SN_LDSB0_AFC1_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT2_8_MXLIBL_MXSFHPS_MO40_MGRIPM3_NTn1_NTA4_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP0_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG64_4_1_WGMXCCn1_WQS0
  .amdhsa_user_sgpr_kernarg_segment_ptr 1
  .amdhsa_accum_offset 256 // accvgpr offset
  .amdhsa_next_free_vgpr 384 // vgprs
  .amdhsa_next_free_sgpr 100 // sgprs
  .amdhsa_group_segment_fixed_size 154624 // lds bytes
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
  - .name: Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_Bias_HA_S_SAB_SAV_UserArgs_MT128x128x128_MI16x16x1_SN_LDSB0_AFC1_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT2_8_MXLIBL_MXSFHPS_MO40_MGRIPM3_NTn1_NTA4_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP0_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG64_4_1_WGMXCCn1_WQS0
    .symbol: 'Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_Bias_HA_S_SAB_SAV_UserArgs_MT128x128x128_MI16x16x1_SN_LDSB0_AFC1_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT2_8_MXLIBL_MXSFHPS_MO40_MGRIPM3_NTn1_NTA4_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP0_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG64_4_1_WGMXCCn1_WQS0.kd'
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
    .group_segment_fixed_size:   154624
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
Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_Bias_HA_S_SAB_SAV_UserArgs_MT128x128x128_MI16x16x1_SN_LDSB0_AFC1_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT2_8_MXLIBL_MXSFHPS_MO40_MGRIPM3_NTn1_NTA4_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP0_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG64_4_1_WGMXCCn1_WQS0:
/* l128 hand-written kernel: BL=row2 CS=1 D=2 INTER=RWB K=5120 LRP=1 M=1792 N=2048 NTD=1 PRE= S=6 SC=pre STORE=stage TAIL=2 TMAP=xb WNT=0 XA=7 XB=4 */
s_load_dwordx2 s[2:3], s[0:1], 0
s_load_dwordx8 s[4:11], s[0:1], 8
s_load_dword s12, s[0:1], 40
s_waitcnt lgkmcnt(0)
s_branch label_l128_entry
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
label_l128_preload:
label_l128_entry:
s_load_dwordx8 s[16:23], s[0:1], 40              // MXSA, B, MXSB, strideA
s_load_dwordx2 s[24:25], s[0:1], 144             // D
v_readfirstlane_b32 s48, v0
s_lshr_b32 s48, s48, 6               // wave w (read from v0: a VALU-written VGPR read by readfirstlane right away can be stale)
s_and_b32 s54, s13, 7
s_lshr_b32 s55, s13, 3
s_and_b32 s56, s54, 1
s_mul_i32 s56, s56, 7
s_lshr_b32 s57, s55, 2
s_add_u32 s49, s56, s57           // weight tile
s_lshr_b32 s56, s54, 1
s_lshl_b32 s56, s56, 2
s_and_b32 s57, s55, 3
s_add_u32 s51, s56, s57           // token tile
s_mov_b32 s50, 81920
v_and_b32 v3, 63, v0
v_lshlrev_b32 v1, 4, v3                 // 16*l
s_lshl_b32 s54, s49, 3
s_lshl_b32 s55, s48, 1
s_add_u32 s54, s54, s55
s_mul_hi_u32 s55, s54, 81920
s_mul_i32 s54, s54, 81920
s_add_u32 s28, s10, s54
s_addc_u32 s29, s11, s55
s_mov_b32 s30, 0xffffffff
s_mov_b32 s31, 0x20000
buffer_load_dwordx4 v[40:43], v1, s[28:31], 0 offen offset:0   // W(0) i0 h0
buffer_load_dwordx4 v[44:47], v1, s[28:31], 0 offen offset:1024   // W(0) i0 h1
buffer_load_dwordx4 v[48:51], v1, s[28:31], s50 offen offset:0   // W(0) i1 h0
buffer_load_dwordx4 v[52:55], v1, s[28:31], s50 offen offset:1024   // W(0) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
buffer_load_dwordx4 v[56:59], v1, s[28:31], 0 offen offset:0   // W(1) i0 h0
buffer_load_dwordx4 v[60:63], v1, s[28:31], 0 offen offset:1024   // W(1) i0 h1
buffer_load_dwordx4 v[64:67], v1, s[28:31], s50 offen offset:0   // W(1) i1 h0
buffer_load_dwordx4 v[68:71], v1, s[28:31], s50 offen offset:1024   // W(1) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
v_and_b32 v3, 15, v0
v_lshrrev_b32 v13, 4, v0
v_and_b32 v13, 3, v13          // g = l/16
v_lshlrev_b32 v2, 5, v1                  // placeholder
s_lshl_b32 s54, s48, 5
v_add_u32 v2, s54, v3                // token 32w + l%16
v_mul_u32_u24 v2, 5120, v2
v_lshl_add_u32 v2, v13, 4, v2           // + 16g
s_lshl_b32 s53, s48, 13                   // B LDS-DMA wave base 8192*w
v_mov_b32 v38, v13                           // g
v_and_b32 v39, 15, v0                        // l%16
s_lshl_b32 s54, s48, 5
v_add_u32 v3, 0, v38                     // row_in = 4k + l/16
v_xor_b32 v36, v3, v39                       // chunk
v_add_u32 v3, s54, v3
v_mul_u32_u24 v2, 5120, v3
v_lshl_add_u32 v2, v36, 4, v2
v_add_u32 v3, 4, v38                     // row_in = 4k + l/16
v_xor_b32 v36, v3, v39                       // chunk
v_add_u32 v3, s54, v3
v_mul_u32_u24 v18, 5120, v3
v_lshl_add_u32 v18, v36, 4, v18
v_add_u32 v3, 8, v38                     // row_in = 4k + l/16
v_xor_b32 v36, v3, v39                       // chunk
v_add_u32 v3, s54, v3
v_mul_u32_u24 v19, 5120, v3
v_lshl_add_u32 v19, v36, 4, v19
v_add_u32 v3, 12, v38                     // row_in = 4k + l/16
v_xor_b32 v36, v3, v39                       // chunk
v_add_u32 v3, s54, v3
v_mul_u32_u24 v37, 5120, v3
v_lshl_add_u32 v37, v36, 4, v37
s_mov_b32 s70, 81920
v_or_b32 v3, 0, v38
v_xor_b32 v3, v3, v39
v_lshlrev_b32 v3, 4, v3
v_lshl_add_u32 v3, v39, 8, v3
v_add_u32 v6, 0, v3
v_or_b32 v3, 4, v38
v_xor_b32 v3, v3, v39
v_lshlrev_b32 v3, 4, v3
v_lshl_add_u32 v3, v39, 8, v3
v_add_u32 v7, 0, v3
v_or_b32 v3, 8, v38
v_xor_b32 v3, v3, v39
v_lshlrev_b32 v3, 4, v3
v_lshl_add_u32 v3, v39, 8, v3
v_add_u32 v8, 0, v3
v_or_b32 v3, 12, v38
v_xor_b32 v3, v3, v39
v_lshlrev_b32 v3, 4, v3
v_lshl_add_u32 v3, v39, 8, v3
v_add_u32 v9, 0, v3
v_or_b32 v3, 0, v38
v_xor_b32 v3, v3, v39
v_lshlrev_b32 v3, 4, v3
v_lshl_add_u32 v3, v39, 8, v3
v_add_u32 v10, 32768, v3
v_or_b32 v3, 4, v38
v_xor_b32 v3, v3, v39
v_lshlrev_b32 v3, 4, v3
v_lshl_add_u32 v3, v39, 8, v3
v_add_u32 v11, 32768, v3
v_or_b32 v3, 8, v38
v_xor_b32 v3, v3, v39
v_lshlrev_b32 v3, 4, v3
v_lshl_add_u32 v3, v39, 8, v3
v_add_u32 v12, 32768, v3
v_or_b32 v3, 12, v38
v_xor_b32 v3, v3, v39
v_lshlrev_b32 v3, 4, v3
v_lshl_add_u32 v3, v39, 8, v3
v_add_u32 v13, 32768, v3
v_or_b32 v3, 0, v38
v_xor_b32 v3, v3, v39
v_lshlrev_b32 v3, 4, v3
v_lshl_add_u32 v3, v39, 8, v3
v_add_u32 v14, 65536, v3
v_or_b32 v3, 4, v38
v_xor_b32 v3, v3, v39
v_lshlrev_b32 v3, 4, v3
v_lshl_add_u32 v3, v39, 8, v3
v_add_u32 v15, 65536, v3
v_or_b32 v3, 8, v38
v_xor_b32 v3, v3, v39
v_lshlrev_b32 v3, 4, v3
v_lshl_add_u32 v3, v39, 8, v3
v_add_u32 v16, 65536, v3
v_or_b32 v3, 12, v38
v_xor_b32 v3, v3, v39
v_lshlrev_b32 v3, 4, v3
v_lshl_add_u32 v3, v39, 8, v3
v_add_u32 v17, 65536, v3
v_and_b32 v3, 63, v0
v_lshlrev_b32 v3, 2, v3                       // 4*l
s_lshl_b32 s54, s48, 8
v_bfe_u32 v36, v0, 4, 2
v_add_u32 v4, 98304, v36           // compact: PA + 256 w + l/16
v_add_u32 v4, s54, v4
v_add_u32 v5, 99328, v3
s_waitcnt lgkmcnt(0)
s_mul_i32 s54, s51, 655360
s_add_u32 s18, s18, s54
s_addc_u32 s19, s19, 0
s_mul_i32 s54, s51, 20480
s_add_u32 s20, s20, s54
s_addc_u32 s21, s21, 0
s_mov_b32 s32, s18
s_mov_b32 s33, s19
s_mov_b32 s34, 655360
s_mov_b32 s35, 0x20000
s_mul_i32 s54, s49, 4
s_mul_i32 s55, s48, 1
s_add_u32 s54, s54, s55
s_mul_i32 s54, s54, 160
s_add_u32 s36, s16, s54
s_addc_u32 s37, s17, 0
s_mov_b32 s38, 160
s_mov_b32 s39, 0x20000
s_mov_b32 s40, s20
s_mov_b32 s41, s21
s_mov_b32 s42, 20480
s_mov_b32 s43, 0x20000
s_mul_i32 s56, s48, 5120
s_lshl_b32 s57, s48, 0
s_mul_i32 s55, s48, 5120
s_add_u32 s40, s40, s56
s_addc_u32 s41, s41, 0
s_mov_b32 s42, 5120
v_and_b32 v35, 63, v0
v_lshlrev_b32 v35, 2, v35                    // 4*l (compact panel)
s_lshl_b32 s55, s48, 8
s_add_u32 m0, s55, 98304
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dword v35, s[36:39], 0 offen offset:0 lds   // SA compact row
s_mov_b32 s57, 0
s_add_u32 m0, s56, 99328
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v1, s[40:43], s57 offen offset:0 lds   // SB panel 0
s_mov_b32 s57, 1024
s_add_u32 m0, s56, 100352
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v1, s[40:43], s57 offen offset:0 lds   // SB panel 1
s_mov_b32 s57, 2048
s_add_u32 m0, s56, 101376
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v1, s[40:43], s57 offen offset:0 lds   // SB panel 2
s_mov_b32 s57, 3072
s_add_u32 m0, s56, 102400
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v1, s[40:43], s57 offen offset:0 lds   // SB panel 3
s_mov_b32 s57, 4096
s_add_u32 m0, s56, 103424
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v1, s[40:43], s57 offen offset:0 lds   // SB panel 4
s_add_u32 m0, s53, 0
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(0,1) k0
s_add_u32 m0, s53, 1024
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], 0 offen offset:0 lds   // B(0,1) k1
s_add_u32 m0, s53, 2048
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], 0 offen offset:0 lds   // B(0,1) k2
s_add_u32 m0, s53, 3072
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], 0 offen offset:0 lds   // B(0,1) k3
s_add_u32 m0, s53, 4096
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], s70 offen offset:0 lds   // B(0,1) k4
s_add_u32 m0, s53, 5120
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], s70 offen offset:0 lds   // B(0,1) k5
s_add_u32 m0, s53, 6144
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], s70 offen offset:0 lds   // B(0,1) k6
s_add_u32 m0, s53, 7168
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], s70 offen offset:0 lds   // B(0,1) k7
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
s_add_u32 m0, s53, 32768
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(2,3) k0
s_add_u32 m0, s53, 33792
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], 0 offen offset:0 lds   // B(2,3) k1
s_add_u32 m0, s53, 34816
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], 0 offen offset:0 lds   // B(2,3) k2
s_add_u32 m0, s53, 35840
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], 0 offen offset:0 lds   // B(2,3) k3
s_add_u32 m0, s53, 36864
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], s70 offen offset:0 lds   // B(2,3) k4
s_add_u32 m0, s53, 37888
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], s70 offen offset:0 lds   // B(2,3) k5
s_add_u32 m0, s53, 38912
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], s70 offen offset:0 lds   // B(2,3) k6
s_add_u32 m0, s53, 39936
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], s70 offen offset:0 lds   // B(2,3) k7
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
s_add_u32 m0, s53, 65536
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(4,5) k0
s_add_u32 m0, s53, 66560
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], 0 offen offset:0 lds   // B(4,5) k1
s_add_u32 m0, s53, 67584
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], 0 offen offset:0 lds   // B(4,5) k2
s_add_u32 m0, s53, 68608
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], 0 offen offset:0 lds   // B(4,5) k3
s_add_u32 m0, s53, 69632
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], s70 offen offset:0 lds   // B(4,5) k4
s_add_u32 m0, s53, 70656
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], s70 offen offset:0 lds   // B(4,5) k5
s_add_u32 m0, s53, 71680
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], s70 offen offset:0 lds   // B(4,5) k6
s_add_u32 m0, s53, 72704
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], s70 offen offset:0 lds   // B(4,5) k7
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
s_waitcnt vmcnt(16)
s_barrier
ds_read_b32 v23, v5 offset:0   // SB(0) q0
ds_read_b32 v24, v5 offset:5120   // SB(0) q1
ds_read_b32 v25, v5 offset:10240   // SB(0) q2
ds_read_b32 v26, v5 offset:15360   // SB(0) q3
ds_read_u8 v20, v4 offset:0   // SA compact tile 0
ds_read_b128 a[0:3], v6 offset:0   // B(0) j0 q0
ds_read_b128 a[4:7], v7 offset:0   // B(0) j0 q1
ds_read_b128 a[8:11], v6 offset:4096   // B(0) j1 q0
ds_read_b128 a[12:15], v7 offset:4096   // B(0) j1 q1
ds_read_b128 a[16:19], v6 offset:8192   // B(0) j2 q0
ds_read_b128 a[20:23], v7 offset:8192   // B(0) j2 q1
ds_read_b128 a[24:27], v6 offset:12288   // B(0) j3 q0
ds_read_b128 a[28:31], v7 offset:12288   // B(0) j3 q1
ds_read_b128 a[32:35], v6 offset:16384   // B(0) j4 q0
ds_read_b128 a[36:39], v7 offset:16384   // B(0) j4 q1
ds_read_b128 a[40:43], v6 offset:20480   // B(0) j5 q0
ds_read_b128 a[44:47], v7 offset:20480   // B(0) j5 q1
ds_read_b128 a[48:51], v6 offset:24576   // B(0) j6 q0
ds_read_b128 a[52:55], v7 offset:24576   // B(0) j6 q1
ds_read_b128 a[56:59], v6 offset:28672   // B(0) j7 q0
ds_read_b128 a[60:63], v7 offset:28672   // B(0) j7 q1
/* K tile 0 */
s_waitcnt vmcnt(16) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(16)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[40:47], a[0:7], 0, v20, v23 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_u8 v21, v4 offset:4   // SA compact tile 1
ds_read_b128 a[64:67], v8 offset:0   // B(1) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[48:55], a[0:7], 0, v20, v23 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[72:75], v1, s[28:31], 0 offen offset:0   // W(2) i0 h0
ds_read_b128 a[68:71], v9 offset:0   // B(1) j0 q1
ds_read_b128 a[72:75], v8 offset:4096   // B(1) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[40:47], a[8:15], 0, v20, v23 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[76:79], v1, s[28:31], 0 offen offset:1024   // W(2) i0 h1
ds_read_b128 a[76:79], v9 offset:4096   // B(1) j1 q1
ds_read_b128 a[80:83], v8 offset:8192   // B(1) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[48:55], a[8:15], 0, v20, v23 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[80:83], v1, s[28:31], s50 offen offset:0   // W(2) i1 h0
ds_read_b128 a[84:87], v9 offset:8192   // B(1) j2 q1
ds_read_b128 a[88:91], v8 offset:12288   // B(1) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[40:47], a[16:23], 0, v20, v24 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[84:87], v1, s[28:31], s50 offen offset:1024   // W(2) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[92:95], v9 offset:12288   // B(1) j3 q1
ds_read_b128 a[96:99], v8 offset:16384   // B(1) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[48:55], a[16:23], 0, v20, v24 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[100:103], v9 offset:16384   // B(1) j4 q1
ds_read_b128 a[104:107], v8 offset:20480   // B(1) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[40:47], a[24:31], 0, v20, v24 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[108:111], v9 offset:20480   // B(1) j5 q1
ds_read_b128 a[112:115], v8 offset:24576   // B(1) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[48:55], a[24:31], 0, v20, v24 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[116:119], v9 offset:24576   // B(1) j6 q1
ds_read_b128 a[120:123], v8 offset:28672   // B(1) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[40:47], a[32:39], 0, v20, v25 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[124:127], v9 offset:28672   // B(1) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[48:55], a[32:39], 0, v20, v25 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[40:47], a[40:47], 0, v20, v25 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[48:55], a[40:47], 0, v20, v25 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[40:47], a[48:55], 0, v20, v26 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[48:55], a[48:55], 0, v20, v26 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[40:47], a[56:63], 0, v20, v26 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[48:55], a[56:63], 0, v20, v26 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
/* K tile 1 */
s_waitcnt vmcnt(12) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(20)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[56:63], a[64:71], v[160:163], v21, v23 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b32 v27, v5 offset:256   // SB(1) q0
ds_read_b32 v28, v5 offset:5376   // SB(1) q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[64:71], a[64:71], v[164:167], v21, v23 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[40:43], v1, s[28:31], 0 offen offset:0   // W(3) i0 h0
ds_read_b32 v29, v5 offset:10496   // SB(1) q2
ds_read_b32 v30, v5 offset:15616   // SB(1) q3
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[56:63], a[72:79], v[168:171], v21, v23 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[44:47], v1, s[28:31], 0 offen offset:1024   // W(3) i0 h1
ds_read_u8 v22, v4 offset:8   // SA compact tile 2
ds_read_b128 a[0:3], v10 offset:0   // B(2) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[64:71], a[72:79], v[172:175], v21, v23 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[48:51], v1, s[28:31], s50 offen offset:0   // W(3) i1 h0
ds_read_b128 a[4:7], v11 offset:0   // B(2) j0 q1
ds_read_b128 a[8:11], v10 offset:4096   // B(2) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[56:63], a[80:87], v[176:179], v21, v24 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[52:55], v1, s[28:31], s50 offen offset:1024   // W(3) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[12:15], v11 offset:4096   // B(2) j1 q1
ds_read_b128 a[16:19], v10 offset:8192   // B(2) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[64:71], a[80:87], v[180:183], v21, v24 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 0
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(6,7) k0
ds_read_b128 a[20:23], v11 offset:8192   // B(2) j2 q1
ds_read_b128 a[24:27], v10 offset:12288   // B(2) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[56:63], a[88:95], v[184:187], v21, v24 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 1024
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], 0 offen offset:0 lds   // B(6,7) k1
ds_read_b128 a[28:31], v11 offset:12288   // B(2) j3 q1
ds_read_b128 a[32:35], v10 offset:16384   // B(2) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[64:71], a[88:95], v[188:191], v21, v24 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 2048
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], 0 offen offset:0 lds   // B(6,7) k2
ds_read_b128 a[36:39], v11 offset:16384   // B(2) j4 q1
ds_read_b128 a[40:43], v10 offset:20480   // B(2) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[56:63], a[96:103], v[192:195], v21, v25 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 3072
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], 0 offen offset:0 lds   // B(6,7) k3
ds_read_b128 a[44:47], v11 offset:20480   // B(2) j5 q1
ds_read_b128 a[48:51], v10 offset:24576   // B(2) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[64:71], a[96:103], v[196:199], v21, v25 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 4096
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], s70 offen offset:0 lds   // B(6,7) k4
ds_read_b128 a[52:55], v11 offset:24576   // B(2) j6 q1
ds_read_b128 a[56:59], v10 offset:28672   // B(2) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[56:63], a[104:111], v[200:203], v21, v25 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 5120
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], s70 offen offset:0 lds   // B(6,7) k5
ds_read_b128 a[60:63], v11 offset:28672   // B(2) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[64:71], a[104:111], v[204:207], v21, v25 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 6144
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], s70 offen offset:0 lds   // B(6,7) k6
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[56:63], a[112:119], v[208:211], v21, v26 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 7168
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], s70 offen offset:0 lds   // B(6,7) k7
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[64:71], a[112:119], v[212:215], v21, v26 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[56:63], a[120:127], v[216:219], v21, v26 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[64:71], a[120:127], v[220:223], v21, v26 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
/* K tile 2 */
s_waitcnt vmcnt(24) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[72:79], a[0:7], v[160:163], v22, v27 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_u8 v20, v4 offset:12   // SA compact tile 3
ds_read_b128 a[64:67], v12 offset:0   // B(3) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[80:87], a[0:7], v[164:167], v22, v27 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[56:59], v1, s[28:31], 0 offen offset:0   // W(4) i0 h0
ds_read_b128 a[68:71], v13 offset:0   // B(3) j0 q1
ds_read_b128 a[72:75], v12 offset:4096   // B(3) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[72:79], a[8:15], v[168:171], v22, v27 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[60:63], v1, s[28:31], 0 offen offset:1024   // W(4) i0 h1
ds_read_b128 a[76:79], v13 offset:4096   // B(3) j1 q1
ds_read_b128 a[80:83], v12 offset:8192   // B(3) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[80:87], a[8:15], v[172:175], v22, v27 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[64:67], v1, s[28:31], s50 offen offset:0   // W(4) i1 h0
ds_read_b128 a[84:87], v13 offset:8192   // B(3) j2 q1
ds_read_b128 a[88:91], v12 offset:12288   // B(3) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[72:79], a[16:23], v[176:179], v22, v28 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[68:71], v1, s[28:31], s50 offen offset:1024   // W(4) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[92:95], v13 offset:12288   // B(3) j3 q1
ds_read_b128 a[96:99], v12 offset:16384   // B(3) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[80:87], a[16:23], v[180:183], v22, v28 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[100:103], v13 offset:16384   // B(3) j4 q1
ds_read_b128 a[104:107], v12 offset:20480   // B(3) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[72:79], a[24:31], v[184:187], v22, v28 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[108:111], v13 offset:20480   // B(3) j5 q1
ds_read_b128 a[112:115], v12 offset:24576   // B(3) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[80:87], a[24:31], v[188:191], v22, v28 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[116:119], v13 offset:24576   // B(3) j6 q1
ds_read_b128 a[120:123], v12 offset:28672   // B(3) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[72:79], a[32:39], v[192:195], v22, v29 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[124:127], v13 offset:28672   // B(3) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[80:87], a[32:39], v[196:199], v22, v29 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[72:79], a[40:47], v[200:203], v22, v29 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[80:87], a[40:47], v[204:207], v22, v29 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[72:79], a[48:55], v[208:211], v22, v30 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[80:87], a[48:55], v[212:215], v22, v30 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[72:79], a[56:63], v[216:219], v22, v30 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[80:87], a[56:63], v[220:223], v22, v30 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
/* K tile 3 */
s_waitcnt vmcnt(20) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[40:47], a[64:71], v[160:163], v20, v27 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b32 v31, v5 offset:512   // SB(2) q0
ds_read_b32 v32, v5 offset:5632   // SB(2) q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[48:55], a[64:71], v[164:167], v20, v27 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[72:75], v1, s[28:31], 0 offen offset:0   // W(5) i0 h0
ds_read_b32 v33, v5 offset:10752   // SB(2) q2
ds_read_b32 v34, v5 offset:15872   // SB(2) q3
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[40:47], a[72:79], v[168:171], v20, v27 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[76:79], v1, s[28:31], 0 offen offset:1024   // W(5) i0 h1
ds_read_u8 v21, v4 offset:16   // SA compact tile 4
ds_read_b128 a[0:3], v14 offset:0   // B(4) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[48:55], a[72:79], v[172:175], v20, v27 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[80:83], v1, s[28:31], s50 offen offset:0   // W(5) i1 h0
ds_read_b128 a[4:7], v15 offset:0   // B(4) j0 q1
ds_read_b128 a[8:11], v14 offset:4096   // B(4) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[40:47], a[80:87], v[176:179], v20, v28 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[84:87], v1, s[28:31], s50 offen offset:1024   // W(5) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[12:15], v15 offset:4096   // B(4) j1 q1
ds_read_b128 a[16:19], v14 offset:8192   // B(4) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[48:55], a[80:87], v[180:183], v20, v28 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 32768
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(8,9) k0
ds_read_b128 a[20:23], v15 offset:8192   // B(4) j2 q1
ds_read_b128 a[24:27], v14 offset:12288   // B(4) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[40:47], a[88:95], v[184:187], v20, v28 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 33792
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], 0 offen offset:0 lds   // B(8,9) k1
ds_read_b128 a[28:31], v15 offset:12288   // B(4) j3 q1
ds_read_b128 a[32:35], v14 offset:16384   // B(4) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[48:55], a[88:95], v[188:191], v20, v28 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 34816
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], 0 offen offset:0 lds   // B(8,9) k2
ds_read_b128 a[36:39], v15 offset:16384   // B(4) j4 q1
ds_read_b128 a[40:43], v14 offset:20480   // B(4) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[40:47], a[96:103], v[192:195], v20, v29 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 35840
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], 0 offen offset:0 lds   // B(8,9) k3
ds_read_b128 a[44:47], v15 offset:20480   // B(4) j5 q1
ds_read_b128 a[48:51], v14 offset:24576   // B(4) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[48:55], a[96:103], v[196:199], v20, v29 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 36864
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], s70 offen offset:0 lds   // B(8,9) k4
ds_read_b128 a[52:55], v15 offset:24576   // B(4) j6 q1
ds_read_b128 a[56:59], v14 offset:28672   // B(4) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[40:47], a[104:111], v[200:203], v20, v29 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 37888
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], s70 offen offset:0 lds   // B(8,9) k5
ds_read_b128 a[60:63], v15 offset:28672   // B(4) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[48:55], a[104:111], v[204:207], v20, v29 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 38912
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], s70 offen offset:0 lds   // B(8,9) k6
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[40:47], a[112:119], v[208:211], v20, v30 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 39936
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], s70 offen offset:0 lds   // B(8,9) k7
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[48:55], a[112:119], v[212:215], v20, v30 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[40:47], a[120:127], v[216:219], v20, v30 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[48:55], a[120:127], v[220:223], v20, v30 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
/* K tile 4 */
s_waitcnt vmcnt(32) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[56:63], a[0:7], v[160:163], v21, v31 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_u8 v22, v4 offset:20   // SA compact tile 5
ds_read_b128 a[64:67], v16 offset:0   // B(5) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[64:71], a[0:7], v[164:167], v21, v31 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[40:43], v1, s[28:31], 0 offen offset:0   // W(6) i0 h0
ds_read_b128 a[68:71], v17 offset:0   // B(5) j0 q1
ds_read_b128 a[72:75], v16 offset:4096   // B(5) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[56:63], a[8:15], v[168:171], v21, v31 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[44:47], v1, s[28:31], 0 offen offset:1024   // W(6) i0 h1
ds_read_b128 a[76:79], v17 offset:4096   // B(5) j1 q1
ds_read_b128 a[80:83], v16 offset:8192   // B(5) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[64:71], a[8:15], v[172:175], v21, v31 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[48:51], v1, s[28:31], s50 offen offset:0   // W(6) i1 h0
ds_read_b128 a[84:87], v17 offset:8192   // B(5) j2 q1
ds_read_b128 a[88:91], v16 offset:12288   // B(5) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[56:63], a[16:23], v[176:179], v21, v32 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[52:55], v1, s[28:31], s50 offen offset:1024   // W(6) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[92:95], v17 offset:12288   // B(5) j3 q1
ds_read_b128 a[96:99], v16 offset:16384   // B(5) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[64:71], a[16:23], v[180:183], v21, v32 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[100:103], v17 offset:16384   // B(5) j4 q1
ds_read_b128 a[104:107], v16 offset:20480   // B(5) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[56:63], a[24:31], v[184:187], v21, v32 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[108:111], v17 offset:20480   // B(5) j5 q1
ds_read_b128 a[112:115], v16 offset:24576   // B(5) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[64:71], a[24:31], v[188:191], v21, v32 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[116:119], v17 offset:24576   // B(5) j6 q1
ds_read_b128 a[120:123], v16 offset:28672   // B(5) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[56:63], a[32:39], v[192:195], v21, v33 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[124:127], v17 offset:28672   // B(5) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[64:71], a[32:39], v[196:199], v21, v33 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[56:63], a[40:47], v[200:203], v21, v33 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[64:71], a[40:47], v[204:207], v21, v33 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[56:63], a[48:55], v[208:211], v21, v34 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[64:71], a[48:55], v[212:215], v21, v34 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[56:63], a[56:63], v[216:219], v21, v34 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[64:71], a[56:63], v[220:223], v21, v34 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
/* K tile 5 */
s_waitcnt vmcnt(20) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[72:79], a[64:71], v[160:163], v22, v31 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b32 v23, v5 offset:768   // SB(3) q0
ds_read_b32 v24, v5 offset:5888   // SB(3) q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[80:87], a[64:71], v[164:167], v22, v31 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[56:59], v1, s[28:31], 0 offen offset:0   // W(7) i0 h0
ds_read_b32 v25, v5 offset:11008   // SB(3) q2
ds_read_b32 v26, v5 offset:16128   // SB(3) q3
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[72:79], a[72:79], v[168:171], v22, v31 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[60:63], v1, s[28:31], 0 offen offset:1024   // W(7) i0 h1
ds_read_u8 v20, v4 offset:24   // SA compact tile 6
ds_read_b128 a[0:3], v6 offset:0   // B(6) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[80:87], a[72:79], v[172:175], v22, v31 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[64:67], v1, s[28:31], s50 offen offset:0   // W(7) i1 h0
ds_read_b128 a[4:7], v7 offset:0   // B(6) j0 q1
ds_read_b128 a[8:11], v6 offset:4096   // B(6) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[72:79], a[80:87], v[176:179], v22, v32 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[68:71], v1, s[28:31], s50 offen offset:1024   // W(7) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[12:15], v7 offset:4096   // B(6) j1 q1
ds_read_b128 a[16:19], v6 offset:8192   // B(6) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[80:87], a[80:87], v[180:183], v22, v32 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 65536
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(10,11) k0
ds_read_b128 a[20:23], v7 offset:8192   // B(6) j2 q1
ds_read_b128 a[24:27], v6 offset:12288   // B(6) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[72:79], a[88:95], v[184:187], v22, v32 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 66560
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], 0 offen offset:0 lds   // B(10,11) k1
ds_read_b128 a[28:31], v7 offset:12288   // B(6) j3 q1
ds_read_b128 a[32:35], v6 offset:16384   // B(6) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[80:87], a[88:95], v[188:191], v22, v32 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 67584
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], 0 offen offset:0 lds   // B(10,11) k2
ds_read_b128 a[36:39], v7 offset:16384   // B(6) j4 q1
ds_read_b128 a[40:43], v6 offset:20480   // B(6) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[72:79], a[96:103], v[192:195], v22, v33 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 68608
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], 0 offen offset:0 lds   // B(10,11) k3
ds_read_b128 a[44:47], v7 offset:20480   // B(6) j5 q1
ds_read_b128 a[48:51], v6 offset:24576   // B(6) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[80:87], a[96:103], v[196:199], v22, v33 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 69632
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], s70 offen offset:0 lds   // B(10,11) k4
ds_read_b128 a[52:55], v7 offset:24576   // B(6) j6 q1
ds_read_b128 a[56:59], v6 offset:28672   // B(6) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[72:79], a[104:111], v[200:203], v22, v33 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 70656
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], s70 offen offset:0 lds   // B(10,11) k5
ds_read_b128 a[60:63], v7 offset:28672   // B(6) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[80:87], a[104:111], v[204:207], v22, v33 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 71680
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], s70 offen offset:0 lds   // B(10,11) k6
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[72:79], a[112:119], v[208:211], v22, v34 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 72704
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], s70 offen offset:0 lds   // B(10,11) k7
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[80:87], a[112:119], v[212:215], v22, v34 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[72:79], a[120:127], v[216:219], v22, v34 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[80:87], a[120:127], v[220:223], v22, v34 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
/* K tile 6 */
s_waitcnt vmcnt(32) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[40:47], a[0:7], v[160:163], v20, v23 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_u8 v21, v4 offset:28   // SA compact tile 7
ds_read_b128 a[64:67], v8 offset:0   // B(7) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[48:55], a[0:7], v[164:167], v20, v23 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[72:75], v1, s[28:31], 0 offen offset:0   // W(8) i0 h0
ds_read_b128 a[68:71], v9 offset:0   // B(7) j0 q1
ds_read_b128 a[72:75], v8 offset:4096   // B(7) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[40:47], a[8:15], v[168:171], v20, v23 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[76:79], v1, s[28:31], 0 offen offset:1024   // W(8) i0 h1
ds_read_b128 a[76:79], v9 offset:4096   // B(7) j1 q1
ds_read_b128 a[80:83], v8 offset:8192   // B(7) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[48:55], a[8:15], v[172:175], v20, v23 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[80:83], v1, s[28:31], s50 offen offset:0   // W(8) i1 h0
ds_read_b128 a[84:87], v9 offset:8192   // B(7) j2 q1
ds_read_b128 a[88:91], v8 offset:12288   // B(7) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[40:47], a[16:23], v[176:179], v20, v24 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[84:87], v1, s[28:31], s50 offen offset:1024   // W(8) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[92:95], v9 offset:12288   // B(7) j3 q1
ds_read_b128 a[96:99], v8 offset:16384   // B(7) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[48:55], a[16:23], v[180:183], v20, v24 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[100:103], v9 offset:16384   // B(7) j4 q1
ds_read_b128 a[104:107], v8 offset:20480   // B(7) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[40:47], a[24:31], v[184:187], v20, v24 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[108:111], v9 offset:20480   // B(7) j5 q1
ds_read_b128 a[112:115], v8 offset:24576   // B(7) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[48:55], a[24:31], v[188:191], v20, v24 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[116:119], v9 offset:24576   // B(7) j6 q1
ds_read_b128 a[120:123], v8 offset:28672   // B(7) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[40:47], a[32:39], v[192:195], v20, v25 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[124:127], v9 offset:28672   // B(7) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[48:55], a[32:39], v[196:199], v20, v25 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[40:47], a[40:47], v[200:203], v20, v25 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[48:55], a[40:47], v[204:207], v20, v25 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[40:47], a[48:55], v[208:211], v20, v26 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[48:55], a[48:55], v[212:215], v20, v26 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[40:47], a[56:63], v[216:219], v20, v26 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[48:55], a[56:63], v[220:223], v20, v26 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
/* K tile 7 */
s_waitcnt vmcnt(20) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[56:63], a[64:71], v[160:163], v21, v23 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b32 v27, v5 offset:1024   // SB(4) q0
ds_read_b32 v28, v5 offset:6144   // SB(4) q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[64:71], a[64:71], v[164:167], v21, v23 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[40:43], v1, s[28:31], 0 offen offset:0   // W(9) i0 h0
ds_read_b32 v29, v5 offset:11264   // SB(4) q2
ds_read_b32 v30, v5 offset:16384   // SB(4) q3
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[56:63], a[72:79], v[168:171], v21, v23 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[44:47], v1, s[28:31], 0 offen offset:1024   // W(9) i0 h1
ds_read_u8 v22, v4 offset:32   // SA compact tile 8
ds_read_b128 a[0:3], v10 offset:0   // B(8) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[64:71], a[72:79], v[172:175], v21, v23 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[48:51], v1, s[28:31], s50 offen offset:0   // W(9) i1 h0
ds_read_b128 a[4:7], v11 offset:0   // B(8) j0 q1
ds_read_b128 a[8:11], v10 offset:4096   // B(8) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[56:63], a[80:87], v[176:179], v21, v24 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[52:55], v1, s[28:31], s50 offen offset:1024   // W(9) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[12:15], v11 offset:4096   // B(8) j1 q1
ds_read_b128 a[16:19], v10 offset:8192   // B(8) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[64:71], a[80:87], v[180:183], v21, v24 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 0
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(12,13) k0
ds_read_b128 a[20:23], v11 offset:8192   // B(8) j2 q1
ds_read_b128 a[24:27], v10 offset:12288   // B(8) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[56:63], a[88:95], v[184:187], v21, v24 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 1024
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], 0 offen offset:0 lds   // B(12,13) k1
ds_read_b128 a[28:31], v11 offset:12288   // B(8) j3 q1
ds_read_b128 a[32:35], v10 offset:16384   // B(8) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[64:71], a[88:95], v[188:191], v21, v24 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 2048
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], 0 offen offset:0 lds   // B(12,13) k2
ds_read_b128 a[36:39], v11 offset:16384   // B(8) j4 q1
ds_read_b128 a[40:43], v10 offset:20480   // B(8) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[56:63], a[96:103], v[192:195], v21, v25 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 3072
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], 0 offen offset:0 lds   // B(12,13) k3
ds_read_b128 a[44:47], v11 offset:20480   // B(8) j5 q1
ds_read_b128 a[48:51], v10 offset:24576   // B(8) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[64:71], a[96:103], v[196:199], v21, v25 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 4096
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], s70 offen offset:0 lds   // B(12,13) k4
ds_read_b128 a[52:55], v11 offset:24576   // B(8) j6 q1
ds_read_b128 a[56:59], v10 offset:28672   // B(8) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[56:63], a[104:111], v[200:203], v21, v25 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 5120
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], s70 offen offset:0 lds   // B(12,13) k5
ds_read_b128 a[60:63], v11 offset:28672   // B(8) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[64:71], a[104:111], v[204:207], v21, v25 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 6144
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], s70 offen offset:0 lds   // B(12,13) k6
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[56:63], a[112:119], v[208:211], v21, v26 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 7168
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], s70 offen offset:0 lds   // B(12,13) k7
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[64:71], a[112:119], v[212:215], v21, v26 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[56:63], a[120:127], v[216:219], v21, v26 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[64:71], a[120:127], v[220:223], v21, v26 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
/* K tile 8 */
s_waitcnt vmcnt(32) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[72:79], a[0:7], v[160:163], v22, v27 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_u8 v20, v4 offset:36   // SA compact tile 9
ds_read_b128 a[64:67], v12 offset:0   // B(9) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[80:87], a[0:7], v[164:167], v22, v27 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[56:59], v1, s[28:31], 0 offen offset:0   // W(10) i0 h0
ds_read_b128 a[68:71], v13 offset:0   // B(9) j0 q1
ds_read_b128 a[72:75], v12 offset:4096   // B(9) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[72:79], a[8:15], v[168:171], v22, v27 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[60:63], v1, s[28:31], 0 offen offset:1024   // W(10) i0 h1
ds_read_b128 a[76:79], v13 offset:4096   // B(9) j1 q1
ds_read_b128 a[80:83], v12 offset:8192   // B(9) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[80:87], a[8:15], v[172:175], v22, v27 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[64:67], v1, s[28:31], s50 offen offset:0   // W(10) i1 h0
ds_read_b128 a[84:87], v13 offset:8192   // B(9) j2 q1
ds_read_b128 a[88:91], v12 offset:12288   // B(9) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[72:79], a[16:23], v[176:179], v22, v28 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[68:71], v1, s[28:31], s50 offen offset:1024   // W(10) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[92:95], v13 offset:12288   // B(9) j3 q1
ds_read_b128 a[96:99], v12 offset:16384   // B(9) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[80:87], a[16:23], v[180:183], v22, v28 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[100:103], v13 offset:16384   // B(9) j4 q1
ds_read_b128 a[104:107], v12 offset:20480   // B(9) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[72:79], a[24:31], v[184:187], v22, v28 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[108:111], v13 offset:20480   // B(9) j5 q1
ds_read_b128 a[112:115], v12 offset:24576   // B(9) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[80:87], a[24:31], v[188:191], v22, v28 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[116:119], v13 offset:24576   // B(9) j6 q1
ds_read_b128 a[120:123], v12 offset:28672   // B(9) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[72:79], a[32:39], v[192:195], v22, v29 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[124:127], v13 offset:28672   // B(9) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[80:87], a[32:39], v[196:199], v22, v29 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[72:79], a[40:47], v[200:203], v22, v29 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[80:87], a[40:47], v[204:207], v22, v29 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[72:79], a[48:55], v[208:211], v22, v30 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[80:87], a[48:55], v[212:215], v22, v30 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[72:79], a[56:63], v[216:219], v22, v30 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[80:87], a[56:63], v[220:223], v22, v30 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
/* K tile 9 */
s_waitcnt vmcnt(20) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[40:47], a[64:71], v[160:163], v20, v27 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b32 v31, v5 offset:1280   // SB(5) q0
ds_read_b32 v32, v5 offset:6400   // SB(5) q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[48:55], a[64:71], v[164:167], v20, v27 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[72:75], v1, s[28:31], 0 offen offset:0   // W(11) i0 h0
ds_read_b32 v33, v5 offset:11520   // SB(5) q2
ds_read_b32 v34, v5 offset:16640   // SB(5) q3
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[40:47], a[72:79], v[168:171], v20, v27 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[76:79], v1, s[28:31], 0 offen offset:1024   // W(11) i0 h1
ds_read_u8 v21, v4 offset:40   // SA compact tile 10
ds_read_b128 a[0:3], v14 offset:0   // B(10) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[48:55], a[72:79], v[172:175], v20, v27 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[80:83], v1, s[28:31], s50 offen offset:0   // W(11) i1 h0
ds_read_b128 a[4:7], v15 offset:0   // B(10) j0 q1
ds_read_b128 a[8:11], v14 offset:4096   // B(10) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[40:47], a[80:87], v[176:179], v20, v28 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[84:87], v1, s[28:31], s50 offen offset:1024   // W(11) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[12:15], v15 offset:4096   // B(10) j1 q1
ds_read_b128 a[16:19], v14 offset:8192   // B(10) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[48:55], a[80:87], v[180:183], v20, v28 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 32768
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(14,15) k0
ds_read_b128 a[20:23], v15 offset:8192   // B(10) j2 q1
ds_read_b128 a[24:27], v14 offset:12288   // B(10) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[40:47], a[88:95], v[184:187], v20, v28 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 33792
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], 0 offen offset:0 lds   // B(14,15) k1
ds_read_b128 a[28:31], v15 offset:12288   // B(10) j3 q1
ds_read_b128 a[32:35], v14 offset:16384   // B(10) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[48:55], a[88:95], v[188:191], v20, v28 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 34816
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], 0 offen offset:0 lds   // B(14,15) k2
ds_read_b128 a[36:39], v15 offset:16384   // B(10) j4 q1
ds_read_b128 a[40:43], v14 offset:20480   // B(10) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[40:47], a[96:103], v[192:195], v20, v29 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 35840
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], 0 offen offset:0 lds   // B(14,15) k3
ds_read_b128 a[44:47], v15 offset:20480   // B(10) j5 q1
ds_read_b128 a[48:51], v14 offset:24576   // B(10) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[48:55], a[96:103], v[196:199], v20, v29 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 36864
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], s70 offen offset:0 lds   // B(14,15) k4
ds_read_b128 a[52:55], v15 offset:24576   // B(10) j6 q1
ds_read_b128 a[56:59], v14 offset:28672   // B(10) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[40:47], a[104:111], v[200:203], v20, v29 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 37888
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], s70 offen offset:0 lds   // B(14,15) k5
ds_read_b128 a[60:63], v15 offset:28672   // B(10) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[48:55], a[104:111], v[204:207], v20, v29 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 38912
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], s70 offen offset:0 lds   // B(14,15) k6
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[40:47], a[112:119], v[208:211], v20, v30 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 39936
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], s70 offen offset:0 lds   // B(14,15) k7
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[48:55], a[112:119], v[212:215], v20, v30 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[40:47], a[120:127], v[216:219], v20, v30 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[48:55], a[120:127], v[220:223], v20, v30 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
/* K tile 10 */
s_waitcnt vmcnt(32) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[56:63], a[0:7], v[160:163], v21, v31 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_u8 v22, v4 offset:44   // SA compact tile 11
ds_read_b128 a[64:67], v16 offset:0   // B(11) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[64:71], a[0:7], v[164:167], v21, v31 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[40:43], v1, s[28:31], 0 offen offset:0   // W(12) i0 h0
ds_read_b128 a[68:71], v17 offset:0   // B(11) j0 q1
ds_read_b128 a[72:75], v16 offset:4096   // B(11) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[56:63], a[8:15], v[168:171], v21, v31 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[44:47], v1, s[28:31], 0 offen offset:1024   // W(12) i0 h1
ds_read_b128 a[76:79], v17 offset:4096   // B(11) j1 q1
ds_read_b128 a[80:83], v16 offset:8192   // B(11) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[64:71], a[8:15], v[172:175], v21, v31 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[48:51], v1, s[28:31], s50 offen offset:0   // W(12) i1 h0
ds_read_b128 a[84:87], v17 offset:8192   // B(11) j2 q1
ds_read_b128 a[88:91], v16 offset:12288   // B(11) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[56:63], a[16:23], v[176:179], v21, v32 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[52:55], v1, s[28:31], s50 offen offset:1024   // W(12) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[92:95], v17 offset:12288   // B(11) j3 q1
ds_read_b128 a[96:99], v16 offset:16384   // B(11) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[64:71], a[16:23], v[180:183], v21, v32 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[100:103], v17 offset:16384   // B(11) j4 q1
ds_read_b128 a[104:107], v16 offset:20480   // B(11) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[56:63], a[24:31], v[184:187], v21, v32 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[108:111], v17 offset:20480   // B(11) j5 q1
ds_read_b128 a[112:115], v16 offset:24576   // B(11) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[64:71], a[24:31], v[188:191], v21, v32 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[116:119], v17 offset:24576   // B(11) j6 q1
ds_read_b128 a[120:123], v16 offset:28672   // B(11) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[56:63], a[32:39], v[192:195], v21, v33 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[124:127], v17 offset:28672   // B(11) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[64:71], a[32:39], v[196:199], v21, v33 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[56:63], a[40:47], v[200:203], v21, v33 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[64:71], a[40:47], v[204:207], v21, v33 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[56:63], a[48:55], v[208:211], v21, v34 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[64:71], a[48:55], v[212:215], v21, v34 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[56:63], a[56:63], v[216:219], v21, v34 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[64:71], a[56:63], v[220:223], v21, v34 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
/* K tile 11 */
s_waitcnt vmcnt(20) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[72:79], a[64:71], v[160:163], v22, v31 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b32 v23, v5 offset:1536   // SB(6) q0
ds_read_b32 v24, v5 offset:6656   // SB(6) q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[80:87], a[64:71], v[164:167], v22, v31 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[56:59], v1, s[28:31], 0 offen offset:0   // W(13) i0 h0
ds_read_b32 v25, v5 offset:11776   // SB(6) q2
ds_read_b32 v26, v5 offset:16896   // SB(6) q3
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[72:79], a[72:79], v[168:171], v22, v31 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[60:63], v1, s[28:31], 0 offen offset:1024   // W(13) i0 h1
ds_read_u8 v20, v4 offset:48   // SA compact tile 12
ds_read_b128 a[0:3], v6 offset:0   // B(12) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[80:87], a[72:79], v[172:175], v22, v31 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[64:67], v1, s[28:31], s50 offen offset:0   // W(13) i1 h0
ds_read_b128 a[4:7], v7 offset:0   // B(12) j0 q1
ds_read_b128 a[8:11], v6 offset:4096   // B(12) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[72:79], a[80:87], v[176:179], v22, v32 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[68:71], v1, s[28:31], s50 offen offset:1024   // W(13) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[12:15], v7 offset:4096   // B(12) j1 q1
ds_read_b128 a[16:19], v6 offset:8192   // B(12) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[80:87], a[80:87], v[180:183], v22, v32 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 65536
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(16,17) k0
ds_read_b128 a[20:23], v7 offset:8192   // B(12) j2 q1
ds_read_b128 a[24:27], v6 offset:12288   // B(12) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[72:79], a[88:95], v[184:187], v22, v32 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 66560
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], 0 offen offset:0 lds   // B(16,17) k1
ds_read_b128 a[28:31], v7 offset:12288   // B(12) j3 q1
ds_read_b128 a[32:35], v6 offset:16384   // B(12) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[80:87], a[88:95], v[188:191], v22, v32 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 67584
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], 0 offen offset:0 lds   // B(16,17) k2
ds_read_b128 a[36:39], v7 offset:16384   // B(12) j4 q1
ds_read_b128 a[40:43], v6 offset:20480   // B(12) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[72:79], a[96:103], v[192:195], v22, v33 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 68608
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], 0 offen offset:0 lds   // B(16,17) k3
ds_read_b128 a[44:47], v7 offset:20480   // B(12) j5 q1
ds_read_b128 a[48:51], v6 offset:24576   // B(12) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[80:87], a[96:103], v[196:199], v22, v33 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 69632
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], s70 offen offset:0 lds   // B(16,17) k4
ds_read_b128 a[52:55], v7 offset:24576   // B(12) j6 q1
ds_read_b128 a[56:59], v6 offset:28672   // B(12) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[72:79], a[104:111], v[200:203], v22, v33 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 70656
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], s70 offen offset:0 lds   // B(16,17) k5
ds_read_b128 a[60:63], v7 offset:28672   // B(12) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[80:87], a[104:111], v[204:207], v22, v33 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 71680
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], s70 offen offset:0 lds   // B(16,17) k6
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[72:79], a[112:119], v[208:211], v22, v34 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 72704
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], s70 offen offset:0 lds   // B(16,17) k7
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[80:87], a[112:119], v[212:215], v22, v34 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[72:79], a[120:127], v[216:219], v22, v34 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[80:87], a[120:127], v[220:223], v22, v34 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
/* K tile 12 */
s_waitcnt vmcnt(32) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[40:47], a[0:7], v[160:163], v20, v23 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_u8 v21, v4 offset:52   // SA compact tile 13
ds_read_b128 a[64:67], v8 offset:0   // B(13) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[48:55], a[0:7], v[164:167], v20, v23 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[72:75], v1, s[28:31], 0 offen offset:0   // W(14) i0 h0
ds_read_b128 a[68:71], v9 offset:0   // B(13) j0 q1
ds_read_b128 a[72:75], v8 offset:4096   // B(13) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[40:47], a[8:15], v[168:171], v20, v23 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[76:79], v1, s[28:31], 0 offen offset:1024   // W(14) i0 h1
ds_read_b128 a[76:79], v9 offset:4096   // B(13) j1 q1
ds_read_b128 a[80:83], v8 offset:8192   // B(13) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[48:55], a[8:15], v[172:175], v20, v23 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[80:83], v1, s[28:31], s50 offen offset:0   // W(14) i1 h0
ds_read_b128 a[84:87], v9 offset:8192   // B(13) j2 q1
ds_read_b128 a[88:91], v8 offset:12288   // B(13) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[40:47], a[16:23], v[176:179], v20, v24 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[84:87], v1, s[28:31], s50 offen offset:1024   // W(14) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[92:95], v9 offset:12288   // B(13) j3 q1
ds_read_b128 a[96:99], v8 offset:16384   // B(13) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[48:55], a[16:23], v[180:183], v20, v24 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[100:103], v9 offset:16384   // B(13) j4 q1
ds_read_b128 a[104:107], v8 offset:20480   // B(13) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[40:47], a[24:31], v[184:187], v20, v24 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[108:111], v9 offset:20480   // B(13) j5 q1
ds_read_b128 a[112:115], v8 offset:24576   // B(13) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[48:55], a[24:31], v[188:191], v20, v24 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[116:119], v9 offset:24576   // B(13) j6 q1
ds_read_b128 a[120:123], v8 offset:28672   // B(13) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[40:47], a[32:39], v[192:195], v20, v25 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[124:127], v9 offset:28672   // B(13) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[48:55], a[32:39], v[196:199], v20, v25 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[40:47], a[40:47], v[200:203], v20, v25 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[48:55], a[40:47], v[204:207], v20, v25 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[40:47], a[48:55], v[208:211], v20, v26 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[48:55], a[48:55], v[212:215], v20, v26 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[40:47], a[56:63], v[216:219], v20, v26 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[48:55], a[56:63], v[220:223], v20, v26 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
/* K tile 13 */
s_waitcnt vmcnt(20) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[56:63], a[64:71], v[160:163], v21, v23 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b32 v27, v5 offset:1792   // SB(7) q0
ds_read_b32 v28, v5 offset:6912   // SB(7) q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[64:71], a[64:71], v[164:167], v21, v23 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[40:43], v1, s[28:31], 0 offen offset:0   // W(15) i0 h0
ds_read_b32 v29, v5 offset:12032   // SB(7) q2
ds_read_b32 v30, v5 offset:17152   // SB(7) q3
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[56:63], a[72:79], v[168:171], v21, v23 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[44:47], v1, s[28:31], 0 offen offset:1024   // W(15) i0 h1
ds_read_u8 v22, v4 offset:56   // SA compact tile 14
ds_read_b128 a[0:3], v10 offset:0   // B(14) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[64:71], a[72:79], v[172:175], v21, v23 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[48:51], v1, s[28:31], s50 offen offset:0   // W(15) i1 h0
ds_read_b128 a[4:7], v11 offset:0   // B(14) j0 q1
ds_read_b128 a[8:11], v10 offset:4096   // B(14) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[56:63], a[80:87], v[176:179], v21, v24 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[52:55], v1, s[28:31], s50 offen offset:1024   // W(15) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[12:15], v11 offset:4096   // B(14) j1 q1
ds_read_b128 a[16:19], v10 offset:8192   // B(14) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[64:71], a[80:87], v[180:183], v21, v24 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 0
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(18,19) k0
ds_read_b128 a[20:23], v11 offset:8192   // B(14) j2 q1
ds_read_b128 a[24:27], v10 offset:12288   // B(14) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[56:63], a[88:95], v[184:187], v21, v24 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 1024
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], 0 offen offset:0 lds   // B(18,19) k1
ds_read_b128 a[28:31], v11 offset:12288   // B(14) j3 q1
ds_read_b128 a[32:35], v10 offset:16384   // B(14) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[64:71], a[88:95], v[188:191], v21, v24 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 2048
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], 0 offen offset:0 lds   // B(18,19) k2
ds_read_b128 a[36:39], v11 offset:16384   // B(14) j4 q1
ds_read_b128 a[40:43], v10 offset:20480   // B(14) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[56:63], a[96:103], v[192:195], v21, v25 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 3072
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], 0 offen offset:0 lds   // B(18,19) k3
ds_read_b128 a[44:47], v11 offset:20480   // B(14) j5 q1
ds_read_b128 a[48:51], v10 offset:24576   // B(14) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[64:71], a[96:103], v[196:199], v21, v25 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 4096
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], s70 offen offset:0 lds   // B(18,19) k4
ds_read_b128 a[52:55], v11 offset:24576   // B(14) j6 q1
ds_read_b128 a[56:59], v10 offset:28672   // B(14) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[56:63], a[104:111], v[200:203], v21, v25 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 5120
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], s70 offen offset:0 lds   // B(18,19) k5
ds_read_b128 a[60:63], v11 offset:28672   // B(14) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[64:71], a[104:111], v[204:207], v21, v25 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 6144
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], s70 offen offset:0 lds   // B(18,19) k6
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[56:63], a[112:119], v[208:211], v21, v26 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 7168
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], s70 offen offset:0 lds   // B(18,19) k7
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[64:71], a[112:119], v[212:215], v21, v26 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[56:63], a[120:127], v[216:219], v21, v26 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[64:71], a[120:127], v[220:223], v21, v26 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
/* K tile 14 */
s_waitcnt vmcnt(32) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[72:79], a[0:7], v[160:163], v22, v27 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_u8 v20, v4 offset:60   // SA compact tile 15
ds_read_b128 a[64:67], v12 offset:0   // B(15) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[80:87], a[0:7], v[164:167], v22, v27 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[56:59], v1, s[28:31], 0 offen offset:0   // W(16) i0 h0
ds_read_b128 a[68:71], v13 offset:0   // B(15) j0 q1
ds_read_b128 a[72:75], v12 offset:4096   // B(15) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[72:79], a[8:15], v[168:171], v22, v27 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[60:63], v1, s[28:31], 0 offen offset:1024   // W(16) i0 h1
ds_read_b128 a[76:79], v13 offset:4096   // B(15) j1 q1
ds_read_b128 a[80:83], v12 offset:8192   // B(15) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[80:87], a[8:15], v[172:175], v22, v27 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[64:67], v1, s[28:31], s50 offen offset:0   // W(16) i1 h0
ds_read_b128 a[84:87], v13 offset:8192   // B(15) j2 q1
ds_read_b128 a[88:91], v12 offset:12288   // B(15) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[72:79], a[16:23], v[176:179], v22, v28 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[68:71], v1, s[28:31], s50 offen offset:1024   // W(16) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[92:95], v13 offset:12288   // B(15) j3 q1
ds_read_b128 a[96:99], v12 offset:16384   // B(15) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[80:87], a[16:23], v[180:183], v22, v28 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[100:103], v13 offset:16384   // B(15) j4 q1
ds_read_b128 a[104:107], v12 offset:20480   // B(15) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[72:79], a[24:31], v[184:187], v22, v28 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[108:111], v13 offset:20480   // B(15) j5 q1
ds_read_b128 a[112:115], v12 offset:24576   // B(15) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[80:87], a[24:31], v[188:191], v22, v28 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[116:119], v13 offset:24576   // B(15) j6 q1
ds_read_b128 a[120:123], v12 offset:28672   // B(15) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[72:79], a[32:39], v[192:195], v22, v29 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[124:127], v13 offset:28672   // B(15) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[80:87], a[32:39], v[196:199], v22, v29 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[72:79], a[40:47], v[200:203], v22, v29 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[80:87], a[40:47], v[204:207], v22, v29 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[72:79], a[48:55], v[208:211], v22, v30 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[80:87], a[48:55], v[212:215], v22, v30 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[72:79], a[56:63], v[216:219], v22, v30 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[80:87], a[56:63], v[220:223], v22, v30 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
/* K tile 15 */
s_waitcnt vmcnt(20) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[40:47], a[64:71], v[160:163], v20, v27 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b32 v31, v5 offset:2048   // SB(8) q0
ds_read_b32 v32, v5 offset:7168   // SB(8) q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[48:55], a[64:71], v[164:167], v20, v27 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[72:75], v1, s[28:31], 0 offen offset:0   // W(17) i0 h0
ds_read_b32 v33, v5 offset:12288   // SB(8) q2
ds_read_b32 v34, v5 offset:17408   // SB(8) q3
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[40:47], a[72:79], v[168:171], v20, v27 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[76:79], v1, s[28:31], 0 offen offset:1024   // W(17) i0 h1
ds_read_u8 v21, v4 offset:64   // SA compact tile 16
ds_read_b128 a[0:3], v14 offset:0   // B(16) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[48:55], a[72:79], v[172:175], v20, v27 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[80:83], v1, s[28:31], s50 offen offset:0   // W(17) i1 h0
ds_read_b128 a[4:7], v15 offset:0   // B(16) j0 q1
ds_read_b128 a[8:11], v14 offset:4096   // B(16) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[40:47], a[80:87], v[176:179], v20, v28 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[84:87], v1, s[28:31], s50 offen offset:1024   // W(17) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[12:15], v15 offset:4096   // B(16) j1 q1
ds_read_b128 a[16:19], v14 offset:8192   // B(16) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[48:55], a[80:87], v[180:183], v20, v28 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 32768
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(20,21) k0
ds_read_b128 a[20:23], v15 offset:8192   // B(16) j2 q1
ds_read_b128 a[24:27], v14 offset:12288   // B(16) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[40:47], a[88:95], v[184:187], v20, v28 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 33792
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], 0 offen offset:0 lds   // B(20,21) k1
ds_read_b128 a[28:31], v15 offset:12288   // B(16) j3 q1
ds_read_b128 a[32:35], v14 offset:16384   // B(16) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[48:55], a[88:95], v[188:191], v20, v28 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 34816
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], 0 offen offset:0 lds   // B(20,21) k2
ds_read_b128 a[36:39], v15 offset:16384   // B(16) j4 q1
ds_read_b128 a[40:43], v14 offset:20480   // B(16) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[40:47], a[96:103], v[192:195], v20, v29 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 35840
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], 0 offen offset:0 lds   // B(20,21) k3
ds_read_b128 a[44:47], v15 offset:20480   // B(16) j5 q1
ds_read_b128 a[48:51], v14 offset:24576   // B(16) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[48:55], a[96:103], v[196:199], v20, v29 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 36864
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], s70 offen offset:0 lds   // B(20,21) k4
ds_read_b128 a[52:55], v15 offset:24576   // B(16) j6 q1
ds_read_b128 a[56:59], v14 offset:28672   // B(16) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[40:47], a[104:111], v[200:203], v20, v29 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 37888
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], s70 offen offset:0 lds   // B(20,21) k5
ds_read_b128 a[60:63], v15 offset:28672   // B(16) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[48:55], a[104:111], v[204:207], v20, v29 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 38912
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], s70 offen offset:0 lds   // B(20,21) k6
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[40:47], a[112:119], v[208:211], v20, v30 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 39936
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], s70 offen offset:0 lds   // B(20,21) k7
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[48:55], a[112:119], v[212:215], v20, v30 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[40:47], a[120:127], v[216:219], v20, v30 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[48:55], a[120:127], v[220:223], v20, v30 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
/* K tile 16 */
s_waitcnt vmcnt(32) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[56:63], a[0:7], v[160:163], v21, v31 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_u8 v22, v4 offset:68   // SA compact tile 17
ds_read_b128 a[64:67], v16 offset:0   // B(17) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[64:71], a[0:7], v[164:167], v21, v31 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[40:43], v1, s[28:31], 0 offen offset:0   // W(18) i0 h0
ds_read_b128 a[68:71], v17 offset:0   // B(17) j0 q1
ds_read_b128 a[72:75], v16 offset:4096   // B(17) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[56:63], a[8:15], v[168:171], v21, v31 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[44:47], v1, s[28:31], 0 offen offset:1024   // W(18) i0 h1
ds_read_b128 a[76:79], v17 offset:4096   // B(17) j1 q1
ds_read_b128 a[80:83], v16 offset:8192   // B(17) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[64:71], a[8:15], v[172:175], v21, v31 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[48:51], v1, s[28:31], s50 offen offset:0   // W(18) i1 h0
ds_read_b128 a[84:87], v17 offset:8192   // B(17) j2 q1
ds_read_b128 a[88:91], v16 offset:12288   // B(17) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[56:63], a[16:23], v[176:179], v21, v32 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[52:55], v1, s[28:31], s50 offen offset:1024   // W(18) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[92:95], v17 offset:12288   // B(17) j3 q1
ds_read_b128 a[96:99], v16 offset:16384   // B(17) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[64:71], a[16:23], v[180:183], v21, v32 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[100:103], v17 offset:16384   // B(17) j4 q1
ds_read_b128 a[104:107], v16 offset:20480   // B(17) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[56:63], a[24:31], v[184:187], v21, v32 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[108:111], v17 offset:20480   // B(17) j5 q1
ds_read_b128 a[112:115], v16 offset:24576   // B(17) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[64:71], a[24:31], v[188:191], v21, v32 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[116:119], v17 offset:24576   // B(17) j6 q1
ds_read_b128 a[120:123], v16 offset:28672   // B(17) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[56:63], a[32:39], v[192:195], v21, v33 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[124:127], v17 offset:28672   // B(17) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[64:71], a[32:39], v[196:199], v21, v33 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[56:63], a[40:47], v[200:203], v21, v33 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[64:71], a[40:47], v[204:207], v21, v33 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[56:63], a[48:55], v[208:211], v21, v34 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[64:71], a[48:55], v[212:215], v21, v34 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[56:63], a[56:63], v[216:219], v21, v34 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[64:71], a[56:63], v[220:223], v21, v34 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
/* K tile 17 */
s_waitcnt vmcnt(20) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[72:79], a[64:71], v[160:163], v22, v31 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b32 v23, v5 offset:2304   // SB(9) q0
ds_read_b32 v24, v5 offset:7424   // SB(9) q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[80:87], a[64:71], v[164:167], v22, v31 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[56:59], v1, s[28:31], 0 offen offset:0   // W(19) i0 h0
ds_read_b32 v25, v5 offset:12544   // SB(9) q2
ds_read_b32 v26, v5 offset:17664   // SB(9) q3
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[72:79], a[72:79], v[168:171], v22, v31 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[60:63], v1, s[28:31], 0 offen offset:1024   // W(19) i0 h1
ds_read_u8 v20, v4 offset:72   // SA compact tile 18
ds_read_b128 a[0:3], v6 offset:0   // B(18) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[80:87], a[72:79], v[172:175], v22, v31 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[64:67], v1, s[28:31], s50 offen offset:0   // W(19) i1 h0
ds_read_b128 a[4:7], v7 offset:0   // B(18) j0 q1
ds_read_b128 a[8:11], v6 offset:4096   // B(18) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[72:79], a[80:87], v[176:179], v22, v32 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[68:71], v1, s[28:31], s50 offen offset:1024   // W(19) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[12:15], v7 offset:4096   // B(18) j1 q1
ds_read_b128 a[16:19], v6 offset:8192   // B(18) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[80:87], a[80:87], v[180:183], v22, v32 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 65536
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(22,23) k0
ds_read_b128 a[20:23], v7 offset:8192   // B(18) j2 q1
ds_read_b128 a[24:27], v6 offset:12288   // B(18) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[72:79], a[88:95], v[184:187], v22, v32 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 66560
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], 0 offen offset:0 lds   // B(22,23) k1
ds_read_b128 a[28:31], v7 offset:12288   // B(18) j3 q1
ds_read_b128 a[32:35], v6 offset:16384   // B(18) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[80:87], a[88:95], v[188:191], v22, v32 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 67584
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], 0 offen offset:0 lds   // B(22,23) k2
ds_read_b128 a[36:39], v7 offset:16384   // B(18) j4 q1
ds_read_b128 a[40:43], v6 offset:20480   // B(18) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[72:79], a[96:103], v[192:195], v22, v33 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 68608
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], 0 offen offset:0 lds   // B(22,23) k3
ds_read_b128 a[44:47], v7 offset:20480   // B(18) j5 q1
ds_read_b128 a[48:51], v6 offset:24576   // B(18) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[80:87], a[96:103], v[196:199], v22, v33 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 69632
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], s70 offen offset:0 lds   // B(22,23) k4
ds_read_b128 a[52:55], v7 offset:24576   // B(18) j6 q1
ds_read_b128 a[56:59], v6 offset:28672   // B(18) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[72:79], a[104:111], v[200:203], v22, v33 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 70656
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], s70 offen offset:0 lds   // B(22,23) k5
ds_read_b128 a[60:63], v7 offset:28672   // B(18) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[80:87], a[104:111], v[204:207], v22, v33 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 71680
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], s70 offen offset:0 lds   // B(22,23) k6
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[72:79], a[112:119], v[208:211], v22, v34 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 72704
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], s70 offen offset:0 lds   // B(22,23) k7
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[80:87], a[112:119], v[212:215], v22, v34 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[72:79], a[120:127], v[216:219], v22, v34 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[80:87], a[120:127], v[220:223], v22, v34 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
/* K tile 18 */
s_waitcnt vmcnt(32) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[40:47], a[0:7], v[160:163], v20, v23 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_u8 v21, v4 offset:76   // SA compact tile 19
ds_read_b128 a[64:67], v8 offset:0   // B(19) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[48:55], a[0:7], v[164:167], v20, v23 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[72:75], v1, s[28:31], 0 offen offset:0   // W(20) i0 h0
ds_read_b128 a[68:71], v9 offset:0   // B(19) j0 q1
ds_read_b128 a[72:75], v8 offset:4096   // B(19) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[40:47], a[8:15], v[168:171], v20, v23 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[76:79], v1, s[28:31], 0 offen offset:1024   // W(20) i0 h1
ds_read_b128 a[76:79], v9 offset:4096   // B(19) j1 q1
ds_read_b128 a[80:83], v8 offset:8192   // B(19) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[48:55], a[8:15], v[172:175], v20, v23 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[80:83], v1, s[28:31], s50 offen offset:0   // W(20) i1 h0
ds_read_b128 a[84:87], v9 offset:8192   // B(19) j2 q1
ds_read_b128 a[88:91], v8 offset:12288   // B(19) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[40:47], a[16:23], v[176:179], v20, v24 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[84:87], v1, s[28:31], s50 offen offset:1024   // W(20) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[92:95], v9 offset:12288   // B(19) j3 q1
ds_read_b128 a[96:99], v8 offset:16384   // B(19) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[48:55], a[16:23], v[180:183], v20, v24 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[100:103], v9 offset:16384   // B(19) j4 q1
ds_read_b128 a[104:107], v8 offset:20480   // B(19) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[40:47], a[24:31], v[184:187], v20, v24 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[108:111], v9 offset:20480   // B(19) j5 q1
ds_read_b128 a[112:115], v8 offset:24576   // B(19) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[48:55], a[24:31], v[188:191], v20, v24 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[116:119], v9 offset:24576   // B(19) j6 q1
ds_read_b128 a[120:123], v8 offset:28672   // B(19) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[40:47], a[32:39], v[192:195], v20, v25 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[124:127], v9 offset:28672   // B(19) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[48:55], a[32:39], v[196:199], v20, v25 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[40:47], a[40:47], v[200:203], v20, v25 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[48:55], a[40:47], v[204:207], v20, v25 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[40:47], a[48:55], v[208:211], v20, v26 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[48:55], a[48:55], v[212:215], v20, v26 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[40:47], a[56:63], v[216:219], v20, v26 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[48:55], a[56:63], v[220:223], v20, v26 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
/* K tile 19 */
s_waitcnt vmcnt(20) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[56:63], a[64:71], v[160:163], v21, v23 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b32 v27, v5 offset:2560   // SB(10) q0
ds_read_b32 v28, v5 offset:7680   // SB(10) q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[64:71], a[64:71], v[164:167], v21, v23 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[40:43], v1, s[28:31], 0 offen offset:0   // W(21) i0 h0
ds_read_b32 v29, v5 offset:12800   // SB(10) q2
ds_read_b32 v30, v5 offset:17920   // SB(10) q3
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[56:63], a[72:79], v[168:171], v21, v23 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[44:47], v1, s[28:31], 0 offen offset:1024   // W(21) i0 h1
ds_read_u8 v22, v4 offset:80   // SA compact tile 20
ds_read_b128 a[0:3], v10 offset:0   // B(20) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[64:71], a[72:79], v[172:175], v21, v23 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[48:51], v1, s[28:31], s50 offen offset:0   // W(21) i1 h0
ds_read_b128 a[4:7], v11 offset:0   // B(20) j0 q1
ds_read_b128 a[8:11], v10 offset:4096   // B(20) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[56:63], a[80:87], v[176:179], v21, v24 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[52:55], v1, s[28:31], s50 offen offset:1024   // W(21) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[12:15], v11 offset:4096   // B(20) j1 q1
ds_read_b128 a[16:19], v10 offset:8192   // B(20) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[64:71], a[80:87], v[180:183], v21, v24 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 0
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(24,25) k0
ds_read_b128 a[20:23], v11 offset:8192   // B(20) j2 q1
ds_read_b128 a[24:27], v10 offset:12288   // B(20) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[56:63], a[88:95], v[184:187], v21, v24 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 1024
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], 0 offen offset:0 lds   // B(24,25) k1
ds_read_b128 a[28:31], v11 offset:12288   // B(20) j3 q1
ds_read_b128 a[32:35], v10 offset:16384   // B(20) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[64:71], a[88:95], v[188:191], v21, v24 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 2048
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], 0 offen offset:0 lds   // B(24,25) k2
ds_read_b128 a[36:39], v11 offset:16384   // B(20) j4 q1
ds_read_b128 a[40:43], v10 offset:20480   // B(20) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[56:63], a[96:103], v[192:195], v21, v25 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 3072
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], 0 offen offset:0 lds   // B(24,25) k3
ds_read_b128 a[44:47], v11 offset:20480   // B(20) j5 q1
ds_read_b128 a[48:51], v10 offset:24576   // B(20) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[64:71], a[96:103], v[196:199], v21, v25 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 4096
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], s70 offen offset:0 lds   // B(24,25) k4
ds_read_b128 a[52:55], v11 offset:24576   // B(20) j6 q1
ds_read_b128 a[56:59], v10 offset:28672   // B(20) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[56:63], a[104:111], v[200:203], v21, v25 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 5120
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], s70 offen offset:0 lds   // B(24,25) k5
ds_read_b128 a[60:63], v11 offset:28672   // B(20) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[64:71], a[104:111], v[204:207], v21, v25 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 6144
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], s70 offen offset:0 lds   // B(24,25) k6
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[56:63], a[112:119], v[208:211], v21, v26 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 7168
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], s70 offen offset:0 lds   // B(24,25) k7
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[64:71], a[112:119], v[212:215], v21, v26 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[56:63], a[120:127], v[216:219], v21, v26 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[64:71], a[120:127], v[220:223], v21, v26 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
/* K tile 20 */
s_waitcnt vmcnt(32) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[72:79], a[0:7], v[160:163], v22, v27 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_u8 v20, v4 offset:84   // SA compact tile 21
ds_read_b128 a[64:67], v12 offset:0   // B(21) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[80:87], a[0:7], v[164:167], v22, v27 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[56:59], v1, s[28:31], 0 offen offset:0   // W(22) i0 h0
ds_read_b128 a[68:71], v13 offset:0   // B(21) j0 q1
ds_read_b128 a[72:75], v12 offset:4096   // B(21) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[72:79], a[8:15], v[168:171], v22, v27 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[60:63], v1, s[28:31], 0 offen offset:1024   // W(22) i0 h1
ds_read_b128 a[76:79], v13 offset:4096   // B(21) j1 q1
ds_read_b128 a[80:83], v12 offset:8192   // B(21) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[80:87], a[8:15], v[172:175], v22, v27 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[64:67], v1, s[28:31], s50 offen offset:0   // W(22) i1 h0
ds_read_b128 a[84:87], v13 offset:8192   // B(21) j2 q1
ds_read_b128 a[88:91], v12 offset:12288   // B(21) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[72:79], a[16:23], v[176:179], v22, v28 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[68:71], v1, s[28:31], s50 offen offset:1024   // W(22) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[92:95], v13 offset:12288   // B(21) j3 q1
ds_read_b128 a[96:99], v12 offset:16384   // B(21) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[80:87], a[16:23], v[180:183], v22, v28 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[100:103], v13 offset:16384   // B(21) j4 q1
ds_read_b128 a[104:107], v12 offset:20480   // B(21) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[72:79], a[24:31], v[184:187], v22, v28 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[108:111], v13 offset:20480   // B(21) j5 q1
ds_read_b128 a[112:115], v12 offset:24576   // B(21) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[80:87], a[24:31], v[188:191], v22, v28 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[116:119], v13 offset:24576   // B(21) j6 q1
ds_read_b128 a[120:123], v12 offset:28672   // B(21) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[72:79], a[32:39], v[192:195], v22, v29 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[124:127], v13 offset:28672   // B(21) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[80:87], a[32:39], v[196:199], v22, v29 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[72:79], a[40:47], v[200:203], v22, v29 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[80:87], a[40:47], v[204:207], v22, v29 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[72:79], a[48:55], v[208:211], v22, v30 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[80:87], a[48:55], v[212:215], v22, v30 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[72:79], a[56:63], v[216:219], v22, v30 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[80:87], a[56:63], v[220:223], v22, v30 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
/* K tile 21 */
s_waitcnt vmcnt(20) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[40:47], a[64:71], v[160:163], v20, v27 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b32 v31, v5 offset:2816   // SB(11) q0
ds_read_b32 v32, v5 offset:7936   // SB(11) q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[48:55], a[64:71], v[164:167], v20, v27 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[72:75], v1, s[28:31], 0 offen offset:0   // W(23) i0 h0
ds_read_b32 v33, v5 offset:13056   // SB(11) q2
ds_read_b32 v34, v5 offset:18176   // SB(11) q3
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[40:47], a[72:79], v[168:171], v20, v27 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[76:79], v1, s[28:31], 0 offen offset:1024   // W(23) i0 h1
ds_read_u8 v21, v4 offset:88   // SA compact tile 22
ds_read_b128 a[0:3], v14 offset:0   // B(22) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[48:55], a[72:79], v[172:175], v20, v27 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[80:83], v1, s[28:31], s50 offen offset:0   // W(23) i1 h0
ds_read_b128 a[4:7], v15 offset:0   // B(22) j0 q1
ds_read_b128 a[8:11], v14 offset:4096   // B(22) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[40:47], a[80:87], v[176:179], v20, v28 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[84:87], v1, s[28:31], s50 offen offset:1024   // W(23) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[12:15], v15 offset:4096   // B(22) j1 q1
ds_read_b128 a[16:19], v14 offset:8192   // B(22) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[48:55], a[80:87], v[180:183], v20, v28 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 32768
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(26,27) k0
ds_read_b128 a[20:23], v15 offset:8192   // B(22) j2 q1
ds_read_b128 a[24:27], v14 offset:12288   // B(22) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[40:47], a[88:95], v[184:187], v20, v28 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 33792
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], 0 offen offset:0 lds   // B(26,27) k1
ds_read_b128 a[28:31], v15 offset:12288   // B(22) j3 q1
ds_read_b128 a[32:35], v14 offset:16384   // B(22) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[48:55], a[88:95], v[188:191], v20, v28 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 34816
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], 0 offen offset:0 lds   // B(26,27) k2
ds_read_b128 a[36:39], v15 offset:16384   // B(22) j4 q1
ds_read_b128 a[40:43], v14 offset:20480   // B(22) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[40:47], a[96:103], v[192:195], v20, v29 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 35840
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], 0 offen offset:0 lds   // B(26,27) k3
ds_read_b128 a[44:47], v15 offset:20480   // B(22) j5 q1
ds_read_b128 a[48:51], v14 offset:24576   // B(22) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[48:55], a[96:103], v[196:199], v20, v29 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 36864
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], s70 offen offset:0 lds   // B(26,27) k4
ds_read_b128 a[52:55], v15 offset:24576   // B(22) j6 q1
ds_read_b128 a[56:59], v14 offset:28672   // B(22) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[40:47], a[104:111], v[200:203], v20, v29 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 37888
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], s70 offen offset:0 lds   // B(26,27) k5
ds_read_b128 a[60:63], v15 offset:28672   // B(22) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[48:55], a[104:111], v[204:207], v20, v29 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 38912
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], s70 offen offset:0 lds   // B(26,27) k6
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[40:47], a[112:119], v[208:211], v20, v30 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 39936
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], s70 offen offset:0 lds   // B(26,27) k7
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[48:55], a[112:119], v[212:215], v20, v30 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[40:47], a[120:127], v[216:219], v20, v30 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[48:55], a[120:127], v[220:223], v20, v30 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
/* K tile 22 */
s_waitcnt vmcnt(32) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[56:63], a[0:7], v[160:163], v21, v31 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_u8 v22, v4 offset:92   // SA compact tile 23
ds_read_b128 a[64:67], v16 offset:0   // B(23) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[64:71], a[0:7], v[164:167], v21, v31 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[40:43], v1, s[28:31], 0 offen offset:0   // W(24) i0 h0
ds_read_b128 a[68:71], v17 offset:0   // B(23) j0 q1
ds_read_b128 a[72:75], v16 offset:4096   // B(23) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[56:63], a[8:15], v[168:171], v21, v31 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[44:47], v1, s[28:31], 0 offen offset:1024   // W(24) i0 h1
ds_read_b128 a[76:79], v17 offset:4096   // B(23) j1 q1
ds_read_b128 a[80:83], v16 offset:8192   // B(23) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[64:71], a[8:15], v[172:175], v21, v31 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[48:51], v1, s[28:31], s50 offen offset:0   // W(24) i1 h0
ds_read_b128 a[84:87], v17 offset:8192   // B(23) j2 q1
ds_read_b128 a[88:91], v16 offset:12288   // B(23) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[56:63], a[16:23], v[176:179], v21, v32 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[52:55], v1, s[28:31], s50 offen offset:1024   // W(24) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[92:95], v17 offset:12288   // B(23) j3 q1
ds_read_b128 a[96:99], v16 offset:16384   // B(23) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[64:71], a[16:23], v[180:183], v21, v32 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[100:103], v17 offset:16384   // B(23) j4 q1
ds_read_b128 a[104:107], v16 offset:20480   // B(23) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[56:63], a[24:31], v[184:187], v21, v32 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[108:111], v17 offset:20480   // B(23) j5 q1
ds_read_b128 a[112:115], v16 offset:24576   // B(23) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[64:71], a[24:31], v[188:191], v21, v32 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[116:119], v17 offset:24576   // B(23) j6 q1
ds_read_b128 a[120:123], v16 offset:28672   // B(23) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[56:63], a[32:39], v[192:195], v21, v33 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[124:127], v17 offset:28672   // B(23) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[64:71], a[32:39], v[196:199], v21, v33 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[56:63], a[40:47], v[200:203], v21, v33 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[64:71], a[40:47], v[204:207], v21, v33 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[56:63], a[48:55], v[208:211], v21, v34 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[64:71], a[48:55], v[212:215], v21, v34 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[56:63], a[56:63], v[216:219], v21, v34 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[64:71], a[56:63], v[220:223], v21, v34 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
/* K tile 23 */
s_waitcnt vmcnt(20) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[72:79], a[64:71], v[160:163], v22, v31 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b32 v23, v5 offset:3072   // SB(12) q0
ds_read_b32 v24, v5 offset:8192   // SB(12) q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[80:87], a[64:71], v[164:167], v22, v31 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[56:59], v1, s[28:31], 0 offen offset:0   // W(25) i0 h0
ds_read_b32 v25, v5 offset:13312   // SB(12) q2
ds_read_b32 v26, v5 offset:18432   // SB(12) q3
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[72:79], a[72:79], v[168:171], v22, v31 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[60:63], v1, s[28:31], 0 offen offset:1024   // W(25) i0 h1
ds_read_u8 v20, v4 offset:96   // SA compact tile 24
ds_read_b128 a[0:3], v6 offset:0   // B(24) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[80:87], a[72:79], v[172:175], v22, v31 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[64:67], v1, s[28:31], s50 offen offset:0   // W(25) i1 h0
ds_read_b128 a[4:7], v7 offset:0   // B(24) j0 q1
ds_read_b128 a[8:11], v6 offset:4096   // B(24) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[72:79], a[80:87], v[176:179], v22, v32 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[68:71], v1, s[28:31], s50 offen offset:1024   // W(25) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[12:15], v7 offset:4096   // B(24) j1 q1
ds_read_b128 a[16:19], v6 offset:8192   // B(24) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[80:87], a[80:87], v[180:183], v22, v32 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 65536
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(28,29) k0
ds_read_b128 a[20:23], v7 offset:8192   // B(24) j2 q1
ds_read_b128 a[24:27], v6 offset:12288   // B(24) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[72:79], a[88:95], v[184:187], v22, v32 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 66560
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], 0 offen offset:0 lds   // B(28,29) k1
ds_read_b128 a[28:31], v7 offset:12288   // B(24) j3 q1
ds_read_b128 a[32:35], v6 offset:16384   // B(24) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[80:87], a[88:95], v[188:191], v22, v32 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 67584
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], 0 offen offset:0 lds   // B(28,29) k2
ds_read_b128 a[36:39], v7 offset:16384   // B(24) j4 q1
ds_read_b128 a[40:43], v6 offset:20480   // B(24) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[72:79], a[96:103], v[192:195], v22, v33 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 68608
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], 0 offen offset:0 lds   // B(28,29) k3
ds_read_b128 a[44:47], v7 offset:20480   // B(24) j5 q1
ds_read_b128 a[48:51], v6 offset:24576   // B(24) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[80:87], a[96:103], v[196:199], v22, v33 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 69632
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], s70 offen offset:0 lds   // B(28,29) k4
ds_read_b128 a[52:55], v7 offset:24576   // B(24) j6 q1
ds_read_b128 a[56:59], v6 offset:28672   // B(24) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[72:79], a[104:111], v[200:203], v22, v33 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 70656
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], s70 offen offset:0 lds   // B(28,29) k5
ds_read_b128 a[60:63], v7 offset:28672   // B(24) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[80:87], a[104:111], v[204:207], v22, v33 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 71680
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], s70 offen offset:0 lds   // B(28,29) k6
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[72:79], a[112:119], v[208:211], v22, v34 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 72704
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], s70 offen offset:0 lds   // B(28,29) k7
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[80:87], a[112:119], v[212:215], v22, v34 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[72:79], a[120:127], v[216:219], v22, v34 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[80:87], a[120:127], v[220:223], v22, v34 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
/* K tile 24 */
s_waitcnt vmcnt(32) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[40:47], a[0:7], v[160:163], v20, v23 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_u8 v21, v4 offset:100   // SA compact tile 25
ds_read_b128 a[64:67], v8 offset:0   // B(25) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[48:55], a[0:7], v[164:167], v20, v23 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[72:75], v1, s[28:31], 0 offen offset:0   // W(26) i0 h0
ds_read_b128 a[68:71], v9 offset:0   // B(25) j0 q1
ds_read_b128 a[72:75], v8 offset:4096   // B(25) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[40:47], a[8:15], v[168:171], v20, v23 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[76:79], v1, s[28:31], 0 offen offset:1024   // W(26) i0 h1
ds_read_b128 a[76:79], v9 offset:4096   // B(25) j1 q1
ds_read_b128 a[80:83], v8 offset:8192   // B(25) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[48:55], a[8:15], v[172:175], v20, v23 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[80:83], v1, s[28:31], s50 offen offset:0   // W(26) i1 h0
ds_read_b128 a[84:87], v9 offset:8192   // B(25) j2 q1
ds_read_b128 a[88:91], v8 offset:12288   // B(25) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[40:47], a[16:23], v[176:179], v20, v24 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[84:87], v1, s[28:31], s50 offen offset:1024   // W(26) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[92:95], v9 offset:12288   // B(25) j3 q1
ds_read_b128 a[96:99], v8 offset:16384   // B(25) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[48:55], a[16:23], v[180:183], v20, v24 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[100:103], v9 offset:16384   // B(25) j4 q1
ds_read_b128 a[104:107], v8 offset:20480   // B(25) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[40:47], a[24:31], v[184:187], v20, v24 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[108:111], v9 offset:20480   // B(25) j5 q1
ds_read_b128 a[112:115], v8 offset:24576   // B(25) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[48:55], a[24:31], v[188:191], v20, v24 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[116:119], v9 offset:24576   // B(25) j6 q1
ds_read_b128 a[120:123], v8 offset:28672   // B(25) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[40:47], a[32:39], v[192:195], v20, v25 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[124:127], v9 offset:28672   // B(25) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[48:55], a[32:39], v[196:199], v20, v25 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[40:47], a[40:47], v[200:203], v20, v25 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[48:55], a[40:47], v[204:207], v20, v25 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[40:47], a[48:55], v[208:211], v20, v26 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[48:55], a[48:55], v[212:215], v20, v26 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[40:47], a[56:63], v[216:219], v20, v26 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[48:55], a[56:63], v[220:223], v20, v26 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
/* K tile 25 */
s_waitcnt vmcnt(20) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[56:63], a[64:71], v[160:163], v21, v23 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b32 v27, v5 offset:3328   // SB(13) q0
ds_read_b32 v28, v5 offset:8448   // SB(13) q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[64:71], a[64:71], v[164:167], v21, v23 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[40:43], v1, s[28:31], 0 offen offset:0   // W(27) i0 h0
ds_read_b32 v29, v5 offset:13568   // SB(13) q2
ds_read_b32 v30, v5 offset:18688   // SB(13) q3
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[56:63], a[72:79], v[168:171], v21, v23 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[44:47], v1, s[28:31], 0 offen offset:1024   // W(27) i0 h1
ds_read_u8 v22, v4 offset:104   // SA compact tile 26
ds_read_b128 a[0:3], v10 offset:0   // B(26) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[64:71], a[72:79], v[172:175], v21, v23 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[48:51], v1, s[28:31], s50 offen offset:0   // W(27) i1 h0
ds_read_b128 a[4:7], v11 offset:0   // B(26) j0 q1
ds_read_b128 a[8:11], v10 offset:4096   // B(26) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[56:63], a[80:87], v[176:179], v21, v24 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[52:55], v1, s[28:31], s50 offen offset:1024   // W(27) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[12:15], v11 offset:4096   // B(26) j1 q1
ds_read_b128 a[16:19], v10 offset:8192   // B(26) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[64:71], a[80:87], v[180:183], v21, v24 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 0
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(30,31) k0
ds_read_b128 a[20:23], v11 offset:8192   // B(26) j2 q1
ds_read_b128 a[24:27], v10 offset:12288   // B(26) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[56:63], a[88:95], v[184:187], v21, v24 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 1024
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], 0 offen offset:0 lds   // B(30,31) k1
ds_read_b128 a[28:31], v11 offset:12288   // B(26) j3 q1
ds_read_b128 a[32:35], v10 offset:16384   // B(26) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[64:71], a[88:95], v[188:191], v21, v24 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 2048
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], 0 offen offset:0 lds   // B(30,31) k2
ds_read_b128 a[36:39], v11 offset:16384   // B(26) j4 q1
ds_read_b128 a[40:43], v10 offset:20480   // B(26) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[56:63], a[96:103], v[192:195], v21, v25 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 3072
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], 0 offen offset:0 lds   // B(30,31) k3
ds_read_b128 a[44:47], v11 offset:20480   // B(26) j5 q1
ds_read_b128 a[48:51], v10 offset:24576   // B(26) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[64:71], a[96:103], v[196:199], v21, v25 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 4096
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], s70 offen offset:0 lds   // B(30,31) k4
ds_read_b128 a[52:55], v11 offset:24576   // B(26) j6 q1
ds_read_b128 a[56:59], v10 offset:28672   // B(26) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[56:63], a[104:111], v[200:203], v21, v25 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 5120
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], s70 offen offset:0 lds   // B(30,31) k5
ds_read_b128 a[60:63], v11 offset:28672   // B(26) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[64:71], a[104:111], v[204:207], v21, v25 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 6144
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], s70 offen offset:0 lds   // B(30,31) k6
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[56:63], a[112:119], v[208:211], v21, v26 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 7168
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], s70 offen offset:0 lds   // B(30,31) k7
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[64:71], a[112:119], v[212:215], v21, v26 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[56:63], a[120:127], v[216:219], v21, v26 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[64:71], a[120:127], v[220:223], v21, v26 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
/* K tile 26 */
s_waitcnt vmcnt(32) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[72:79], a[0:7], v[160:163], v22, v27 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_u8 v20, v4 offset:108   // SA compact tile 27
ds_read_b128 a[64:67], v12 offset:0   // B(27) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[80:87], a[0:7], v[164:167], v22, v27 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[56:59], v1, s[28:31], 0 offen offset:0   // W(28) i0 h0
ds_read_b128 a[68:71], v13 offset:0   // B(27) j0 q1
ds_read_b128 a[72:75], v12 offset:4096   // B(27) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[72:79], a[8:15], v[168:171], v22, v27 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[60:63], v1, s[28:31], 0 offen offset:1024   // W(28) i0 h1
ds_read_b128 a[76:79], v13 offset:4096   // B(27) j1 q1
ds_read_b128 a[80:83], v12 offset:8192   // B(27) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[80:87], a[8:15], v[172:175], v22, v27 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[64:67], v1, s[28:31], s50 offen offset:0   // W(28) i1 h0
ds_read_b128 a[84:87], v13 offset:8192   // B(27) j2 q1
ds_read_b128 a[88:91], v12 offset:12288   // B(27) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[72:79], a[16:23], v[176:179], v22, v28 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[68:71], v1, s[28:31], s50 offen offset:1024   // W(28) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[92:95], v13 offset:12288   // B(27) j3 q1
ds_read_b128 a[96:99], v12 offset:16384   // B(27) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[80:87], a[16:23], v[180:183], v22, v28 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[100:103], v13 offset:16384   // B(27) j4 q1
ds_read_b128 a[104:107], v12 offset:20480   // B(27) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[72:79], a[24:31], v[184:187], v22, v28 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[108:111], v13 offset:20480   // B(27) j5 q1
ds_read_b128 a[112:115], v12 offset:24576   // B(27) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[80:87], a[24:31], v[188:191], v22, v28 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[116:119], v13 offset:24576   // B(27) j6 q1
ds_read_b128 a[120:123], v12 offset:28672   // B(27) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[72:79], a[32:39], v[192:195], v22, v29 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[124:127], v13 offset:28672   // B(27) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[80:87], a[32:39], v[196:199], v22, v29 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[72:79], a[40:47], v[200:203], v22, v29 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[80:87], a[40:47], v[204:207], v22, v29 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[72:79], a[48:55], v[208:211], v22, v30 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[80:87], a[48:55], v[212:215], v22, v30 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[72:79], a[56:63], v[216:219], v22, v30 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[80:87], a[56:63], v[220:223], v22, v30 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
/* K tile 27 */
s_waitcnt vmcnt(20) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[40:47], a[64:71], v[160:163], v20, v27 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b32 v31, v5 offset:3584   // SB(14) q0
ds_read_b32 v32, v5 offset:8704   // SB(14) q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[48:55], a[64:71], v[164:167], v20, v27 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[72:75], v1, s[28:31], 0 offen offset:0   // W(29) i0 h0
ds_read_b32 v33, v5 offset:13824   // SB(14) q2
ds_read_b32 v34, v5 offset:18944   // SB(14) q3
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[40:47], a[72:79], v[168:171], v20, v27 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[76:79], v1, s[28:31], 0 offen offset:1024   // W(29) i0 h1
ds_read_u8 v21, v4 offset:112   // SA compact tile 28
ds_read_b128 a[0:3], v14 offset:0   // B(28) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[48:55], a[72:79], v[172:175], v20, v27 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[80:83], v1, s[28:31], s50 offen offset:0   // W(29) i1 h0
ds_read_b128 a[4:7], v15 offset:0   // B(28) j0 q1
ds_read_b128 a[8:11], v14 offset:4096   // B(28) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[40:47], a[80:87], v[176:179], v20, v28 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[84:87], v1, s[28:31], s50 offen offset:1024   // W(29) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[12:15], v15 offset:4096   // B(28) j1 q1
ds_read_b128 a[16:19], v14 offset:8192   // B(28) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[48:55], a[80:87], v[180:183], v20, v28 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 32768
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(32,33) k0
ds_read_b128 a[20:23], v15 offset:8192   // B(28) j2 q1
ds_read_b128 a[24:27], v14 offset:12288   // B(28) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[40:47], a[88:95], v[184:187], v20, v28 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 33792
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], 0 offen offset:0 lds   // B(32,33) k1
ds_read_b128 a[28:31], v15 offset:12288   // B(28) j3 q1
ds_read_b128 a[32:35], v14 offset:16384   // B(28) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[48:55], a[88:95], v[188:191], v20, v28 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 34816
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], 0 offen offset:0 lds   // B(32,33) k2
ds_read_b128 a[36:39], v15 offset:16384   // B(28) j4 q1
ds_read_b128 a[40:43], v14 offset:20480   // B(28) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[40:47], a[96:103], v[192:195], v20, v29 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 35840
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], 0 offen offset:0 lds   // B(32,33) k3
ds_read_b128 a[44:47], v15 offset:20480   // B(28) j5 q1
ds_read_b128 a[48:51], v14 offset:24576   // B(28) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[48:55], a[96:103], v[196:199], v20, v29 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 36864
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], s70 offen offset:0 lds   // B(32,33) k4
ds_read_b128 a[52:55], v15 offset:24576   // B(28) j6 q1
ds_read_b128 a[56:59], v14 offset:28672   // B(28) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[40:47], a[104:111], v[200:203], v20, v29 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 37888
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], s70 offen offset:0 lds   // B(32,33) k5
ds_read_b128 a[60:63], v15 offset:28672   // B(28) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[48:55], a[104:111], v[204:207], v20, v29 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 38912
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], s70 offen offset:0 lds   // B(32,33) k6
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[40:47], a[112:119], v[208:211], v20, v30 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 39936
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], s70 offen offset:0 lds   // B(32,33) k7
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[48:55], a[112:119], v[212:215], v20, v30 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[40:47], a[120:127], v[216:219], v20, v30 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[48:55], a[120:127], v[220:223], v20, v30 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
/* K tile 28 */
s_waitcnt vmcnt(32) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[56:63], a[0:7], v[160:163], v21, v31 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_u8 v22, v4 offset:116   // SA compact tile 29
ds_read_b128 a[64:67], v16 offset:0   // B(29) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[64:71], a[0:7], v[164:167], v21, v31 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[40:43], v1, s[28:31], 0 offen offset:0   // W(30) i0 h0
ds_read_b128 a[68:71], v17 offset:0   // B(29) j0 q1
ds_read_b128 a[72:75], v16 offset:4096   // B(29) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[56:63], a[8:15], v[168:171], v21, v31 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[44:47], v1, s[28:31], 0 offen offset:1024   // W(30) i0 h1
ds_read_b128 a[76:79], v17 offset:4096   // B(29) j1 q1
ds_read_b128 a[80:83], v16 offset:8192   // B(29) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[64:71], a[8:15], v[172:175], v21, v31 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[48:51], v1, s[28:31], s50 offen offset:0   // W(30) i1 h0
ds_read_b128 a[84:87], v17 offset:8192   // B(29) j2 q1
ds_read_b128 a[88:91], v16 offset:12288   // B(29) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[56:63], a[16:23], v[176:179], v21, v32 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[52:55], v1, s[28:31], s50 offen offset:1024   // W(30) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[92:95], v17 offset:12288   // B(29) j3 q1
ds_read_b128 a[96:99], v16 offset:16384   // B(29) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[64:71], a[16:23], v[180:183], v21, v32 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[100:103], v17 offset:16384   // B(29) j4 q1
ds_read_b128 a[104:107], v16 offset:20480   // B(29) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[56:63], a[24:31], v[184:187], v21, v32 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[108:111], v17 offset:20480   // B(29) j5 q1
ds_read_b128 a[112:115], v16 offset:24576   // B(29) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[64:71], a[24:31], v[188:191], v21, v32 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[116:119], v17 offset:24576   // B(29) j6 q1
ds_read_b128 a[120:123], v16 offset:28672   // B(29) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[56:63], a[32:39], v[192:195], v21, v33 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[124:127], v17 offset:28672   // B(29) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[64:71], a[32:39], v[196:199], v21, v33 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[56:63], a[40:47], v[200:203], v21, v33 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[64:71], a[40:47], v[204:207], v21, v33 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[56:63], a[48:55], v[208:211], v21, v34 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[64:71], a[48:55], v[212:215], v21, v34 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[56:63], a[56:63], v[216:219], v21, v34 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[64:71], a[56:63], v[220:223], v21, v34 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
/* K tile 29 */
s_waitcnt vmcnt(20) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[72:79], a[64:71], v[160:163], v22, v31 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b32 v23, v5 offset:3840   // SB(15) q0
ds_read_b32 v24, v5 offset:8960   // SB(15) q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[80:87], a[64:71], v[164:167], v22, v31 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[56:59], v1, s[28:31], 0 offen offset:0   // W(31) i0 h0
ds_read_b32 v25, v5 offset:14080   // SB(15) q2
ds_read_b32 v26, v5 offset:19200   // SB(15) q3
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[72:79], a[72:79], v[168:171], v22, v31 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[60:63], v1, s[28:31], 0 offen offset:1024   // W(31) i0 h1
ds_read_u8 v20, v4 offset:120   // SA compact tile 30
ds_read_b128 a[0:3], v6 offset:0   // B(30) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[80:87], a[72:79], v[172:175], v22, v31 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[64:67], v1, s[28:31], s50 offen offset:0   // W(31) i1 h0
ds_read_b128 a[4:7], v7 offset:0   // B(30) j0 q1
ds_read_b128 a[8:11], v6 offset:4096   // B(30) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[72:79], a[80:87], v[176:179], v22, v32 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[68:71], v1, s[28:31], s50 offen offset:1024   // W(31) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[12:15], v7 offset:4096   // B(30) j1 q1
ds_read_b128 a[16:19], v6 offset:8192   // B(30) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[80:87], a[80:87], v[180:183], v22, v32 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 65536
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(34,35) k0
ds_read_b128 a[20:23], v7 offset:8192   // B(30) j2 q1
ds_read_b128 a[24:27], v6 offset:12288   // B(30) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[72:79], a[88:95], v[184:187], v22, v32 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 66560
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], 0 offen offset:0 lds   // B(34,35) k1
ds_read_b128 a[28:31], v7 offset:12288   // B(30) j3 q1
ds_read_b128 a[32:35], v6 offset:16384   // B(30) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[80:87], a[88:95], v[188:191], v22, v32 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 67584
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], 0 offen offset:0 lds   // B(34,35) k2
ds_read_b128 a[36:39], v7 offset:16384   // B(30) j4 q1
ds_read_b128 a[40:43], v6 offset:20480   // B(30) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[72:79], a[96:103], v[192:195], v22, v33 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 68608
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], 0 offen offset:0 lds   // B(34,35) k3
ds_read_b128 a[44:47], v7 offset:20480   // B(30) j5 q1
ds_read_b128 a[48:51], v6 offset:24576   // B(30) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[80:87], a[96:103], v[196:199], v22, v33 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 69632
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], s70 offen offset:0 lds   // B(34,35) k4
ds_read_b128 a[52:55], v7 offset:24576   // B(30) j6 q1
ds_read_b128 a[56:59], v6 offset:28672   // B(30) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[72:79], a[104:111], v[200:203], v22, v33 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 70656
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], s70 offen offset:0 lds   // B(34,35) k5
ds_read_b128 a[60:63], v7 offset:28672   // B(30) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[80:87], a[104:111], v[204:207], v22, v33 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 71680
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], s70 offen offset:0 lds   // B(34,35) k6
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[72:79], a[112:119], v[208:211], v22, v34 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 72704
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], s70 offen offset:0 lds   // B(34,35) k7
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[80:87], a[112:119], v[212:215], v22, v34 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[72:79], a[120:127], v[216:219], v22, v34 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[80:87], a[120:127], v[220:223], v22, v34 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
/* K tile 30 */
s_waitcnt vmcnt(32) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[40:47], a[0:7], v[160:163], v20, v23 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_u8 v21, v4 offset:124   // SA compact tile 31
ds_read_b128 a[64:67], v8 offset:0   // B(31) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[48:55], a[0:7], v[164:167], v20, v23 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[72:75], v1, s[28:31], 0 offen offset:0   // W(32) i0 h0
ds_read_b128 a[68:71], v9 offset:0   // B(31) j0 q1
ds_read_b128 a[72:75], v8 offset:4096   // B(31) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[40:47], a[8:15], v[168:171], v20, v23 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[76:79], v1, s[28:31], 0 offen offset:1024   // W(32) i0 h1
ds_read_b128 a[76:79], v9 offset:4096   // B(31) j1 q1
ds_read_b128 a[80:83], v8 offset:8192   // B(31) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[48:55], a[8:15], v[172:175], v20, v23 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[80:83], v1, s[28:31], s50 offen offset:0   // W(32) i1 h0
ds_read_b128 a[84:87], v9 offset:8192   // B(31) j2 q1
ds_read_b128 a[88:91], v8 offset:12288   // B(31) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[40:47], a[16:23], v[176:179], v20, v24 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[84:87], v1, s[28:31], s50 offen offset:1024   // W(32) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[92:95], v9 offset:12288   // B(31) j3 q1
ds_read_b128 a[96:99], v8 offset:16384   // B(31) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[48:55], a[16:23], v[180:183], v20, v24 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[100:103], v9 offset:16384   // B(31) j4 q1
ds_read_b128 a[104:107], v8 offset:20480   // B(31) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[40:47], a[24:31], v[184:187], v20, v24 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[108:111], v9 offset:20480   // B(31) j5 q1
ds_read_b128 a[112:115], v8 offset:24576   // B(31) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[48:55], a[24:31], v[188:191], v20, v24 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[116:119], v9 offset:24576   // B(31) j6 q1
ds_read_b128 a[120:123], v8 offset:28672   // B(31) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[40:47], a[32:39], v[192:195], v20, v25 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[124:127], v9 offset:28672   // B(31) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[48:55], a[32:39], v[196:199], v20, v25 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[40:47], a[40:47], v[200:203], v20, v25 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[48:55], a[40:47], v[204:207], v20, v25 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[40:47], a[48:55], v[208:211], v20, v26 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[48:55], a[48:55], v[212:215], v20, v26 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[40:47], a[56:63], v[216:219], v20, v26 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[48:55], a[56:63], v[220:223], v20, v26 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
/* K tile 31 */
s_waitcnt vmcnt(20) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[56:63], a[64:71], v[160:163], v21, v23 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b32 v27, v5 offset:4096   // SB(16) q0
ds_read_b32 v28, v5 offset:9216   // SB(16) q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[64:71], a[64:71], v[164:167], v21, v23 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[40:43], v1, s[28:31], 0 offen offset:0   // W(33) i0 h0
ds_read_b32 v29, v5 offset:14336   // SB(16) q2
ds_read_b32 v30, v5 offset:19456   // SB(16) q3
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[56:63], a[72:79], v[168:171], v21, v23 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[44:47], v1, s[28:31], 0 offen offset:1024   // W(33) i0 h1
ds_read_u8 v22, v4 offset:128   // SA compact tile 32
ds_read_b128 a[0:3], v10 offset:0   // B(32) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[64:71], a[72:79], v[172:175], v21, v23 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[48:51], v1, s[28:31], s50 offen offset:0   // W(33) i1 h0
ds_read_b128 a[4:7], v11 offset:0   // B(32) j0 q1
ds_read_b128 a[8:11], v10 offset:4096   // B(32) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[56:63], a[80:87], v[176:179], v21, v24 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[52:55], v1, s[28:31], s50 offen offset:1024   // W(33) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[12:15], v11 offset:4096   // B(32) j1 q1
ds_read_b128 a[16:19], v10 offset:8192   // B(32) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[64:71], a[80:87], v[180:183], v21, v24 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 0
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(36,37) k0
ds_read_b128 a[20:23], v11 offset:8192   // B(32) j2 q1
ds_read_b128 a[24:27], v10 offset:12288   // B(32) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[56:63], a[88:95], v[184:187], v21, v24 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 1024
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], 0 offen offset:0 lds   // B(36,37) k1
ds_read_b128 a[28:31], v11 offset:12288   // B(32) j3 q1
ds_read_b128 a[32:35], v10 offset:16384   // B(32) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[64:71], a[88:95], v[188:191], v21, v24 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 2048
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], 0 offen offset:0 lds   // B(36,37) k2
ds_read_b128 a[36:39], v11 offset:16384   // B(32) j4 q1
ds_read_b128 a[40:43], v10 offset:20480   // B(32) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[56:63], a[96:103], v[192:195], v21, v25 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 3072
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], 0 offen offset:0 lds   // B(36,37) k3
ds_read_b128 a[44:47], v11 offset:20480   // B(32) j5 q1
ds_read_b128 a[48:51], v10 offset:24576   // B(32) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[64:71], a[96:103], v[196:199], v21, v25 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 4096
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], s70 offen offset:0 lds   // B(36,37) k4
ds_read_b128 a[52:55], v11 offset:24576   // B(32) j6 q1
ds_read_b128 a[56:59], v10 offset:28672   // B(32) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[56:63], a[104:111], v[200:203], v21, v25 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 5120
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], s70 offen offset:0 lds   // B(36,37) k5
ds_read_b128 a[60:63], v11 offset:28672   // B(32) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[64:71], a[104:111], v[204:207], v21, v25 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 6144
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], s70 offen offset:0 lds   // B(36,37) k6
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[56:63], a[112:119], v[208:211], v21, v26 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 7168
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], s70 offen offset:0 lds   // B(36,37) k7
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[64:71], a[112:119], v[212:215], v21, v26 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[56:63], a[120:127], v[216:219], v21, v26 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[64:71], a[120:127], v[220:223], v21, v26 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
/* K tile 32 */
s_waitcnt vmcnt(32) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[72:79], a[0:7], v[160:163], v22, v27 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_u8 v20, v4 offset:132   // SA compact tile 33
ds_read_b128 a[64:67], v12 offset:0   // B(33) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[80:87], a[0:7], v[164:167], v22, v27 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[56:59], v1, s[28:31], 0 offen offset:0   // W(34) i0 h0
ds_read_b128 a[68:71], v13 offset:0   // B(33) j0 q1
ds_read_b128 a[72:75], v12 offset:4096   // B(33) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[72:79], a[8:15], v[168:171], v22, v27 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[60:63], v1, s[28:31], 0 offen offset:1024   // W(34) i0 h1
ds_read_b128 a[76:79], v13 offset:4096   // B(33) j1 q1
ds_read_b128 a[80:83], v12 offset:8192   // B(33) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[80:87], a[8:15], v[172:175], v22, v27 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[64:67], v1, s[28:31], s50 offen offset:0   // W(34) i1 h0
ds_read_b128 a[84:87], v13 offset:8192   // B(33) j2 q1
ds_read_b128 a[88:91], v12 offset:12288   // B(33) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[72:79], a[16:23], v[176:179], v22, v28 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[68:71], v1, s[28:31], s50 offen offset:1024   // W(34) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[92:95], v13 offset:12288   // B(33) j3 q1
ds_read_b128 a[96:99], v12 offset:16384   // B(33) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[80:87], a[16:23], v[180:183], v22, v28 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[100:103], v13 offset:16384   // B(33) j4 q1
ds_read_b128 a[104:107], v12 offset:20480   // B(33) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[72:79], a[24:31], v[184:187], v22, v28 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[108:111], v13 offset:20480   // B(33) j5 q1
ds_read_b128 a[112:115], v12 offset:24576   // B(33) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[80:87], a[24:31], v[188:191], v22, v28 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[116:119], v13 offset:24576   // B(33) j6 q1
ds_read_b128 a[120:123], v12 offset:28672   // B(33) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[72:79], a[32:39], v[192:195], v22, v29 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[124:127], v13 offset:28672   // B(33) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[80:87], a[32:39], v[196:199], v22, v29 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[72:79], a[40:47], v[200:203], v22, v29 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[80:87], a[40:47], v[204:207], v22, v29 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[72:79], a[48:55], v[208:211], v22, v30 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[80:87], a[48:55], v[212:215], v22, v30 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[72:79], a[56:63], v[216:219], v22, v30 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[80:87], a[56:63], v[220:223], v22, v30 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
/* K tile 33 */
s_waitcnt vmcnt(20) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[40:47], a[64:71], v[160:163], v20, v27 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b32 v31, v5 offset:4352   // SB(17) q0
ds_read_b32 v32, v5 offset:9472   // SB(17) q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[48:55], a[64:71], v[164:167], v20, v27 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[72:75], v1, s[28:31], 0 offen offset:0   // W(35) i0 h0
ds_read_b32 v33, v5 offset:14592   // SB(17) q2
ds_read_b32 v34, v5 offset:19712   // SB(17) q3
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[40:47], a[72:79], v[168:171], v20, v27 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[76:79], v1, s[28:31], 0 offen offset:1024   // W(35) i0 h1
ds_read_u8 v21, v4 offset:136   // SA compact tile 34
ds_read_b128 a[0:3], v14 offset:0   // B(34) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[48:55], a[72:79], v[172:175], v20, v27 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[80:83], v1, s[28:31], s50 offen offset:0   // W(35) i1 h0
ds_read_b128 a[4:7], v15 offset:0   // B(34) j0 q1
ds_read_b128 a[8:11], v14 offset:4096   // B(34) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[40:47], a[80:87], v[176:179], v20, v28 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[84:87], v1, s[28:31], s50 offen offset:1024   // W(35) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[12:15], v15 offset:4096   // B(34) j1 q1
ds_read_b128 a[16:19], v14 offset:8192   // B(34) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[48:55], a[80:87], v[180:183], v20, v28 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 32768
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], 0 offen offset:0 lds   // B(38,39) k0
ds_read_b128 a[20:23], v15 offset:8192   // B(34) j2 q1
ds_read_b128 a[24:27], v14 offset:12288   // B(34) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[40:47], a[88:95], v[184:187], v20, v28 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 33792
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], 0 offen offset:0 lds   // B(38,39) k1
ds_read_b128 a[28:31], v15 offset:12288   // B(34) j3 q1
ds_read_b128 a[32:35], v14 offset:16384   // B(34) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[48:55], a[88:95], v[188:191], v20, v28 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 34816
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], 0 offen offset:0 lds   // B(38,39) k2
ds_read_b128 a[36:39], v15 offset:16384   // B(34) j4 q1
ds_read_b128 a[40:43], v14 offset:20480   // B(34) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[40:47], a[96:103], v[192:195], v20, v29 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 35840
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], 0 offen offset:0 lds   // B(38,39) k3
ds_read_b128 a[44:47], v15 offset:20480   // B(34) j5 q1
ds_read_b128 a[48:51], v14 offset:24576   // B(34) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[48:55], a[96:103], v[196:199], v20, v29 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 36864
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v2, s[32:35], s70 offen offset:0 lds   // B(38,39) k4
ds_read_b128 a[52:55], v15 offset:24576   // B(34) j6 q1
ds_read_b128 a[56:59], v14 offset:28672   // B(34) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[40:47], a[104:111], v[200:203], v20, v29 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 37888
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v18, s[32:35], s70 offen offset:0 lds   // B(38,39) k5
ds_read_b128 a[60:63], v15 offset:28672   // B(34) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[48:55], a[104:111], v[204:207], v20, v29 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 38912
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v19, s[32:35], s70 offen offset:0 lds   // B(38,39) k6
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[40:47], a[112:119], v[208:211], v20, v30 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_add_u32 m0, s53, 39936
s_nop 0                                     // M0 write -> LDS-DMA: 1 wait state
buffer_load_dwordx4 v37, s[32:35], s70 offen offset:0 lds   // B(38,39) k7
s_add_u32 s32, s32, 256
s_addc_u32 s33, s33, 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[48:55], a[112:119], v[212:215], v20, v30 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[40:47], a[120:127], v[216:219], v20, v30 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[48:55], a[120:127], v[220:223], v20, v30 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
/* K tile 34 */
s_waitcnt vmcnt(32) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[56:63], a[0:7], v[160:163], v21, v31 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_u8 v22, v4 offset:140   // SA compact tile 35
ds_read_b128 a[64:67], v16 offset:0   // B(35) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[64:71], a[0:7], v[164:167], v21, v31 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[40:43], v1, s[28:31], 0 offen offset:0   // W(36) i0 h0
ds_read_b128 a[68:71], v17 offset:0   // B(35) j0 q1
ds_read_b128 a[72:75], v16 offset:4096   // B(35) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[56:63], a[8:15], v[168:171], v21, v31 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[44:47], v1, s[28:31], 0 offen offset:1024   // W(36) i0 h1
ds_read_b128 a[76:79], v17 offset:4096   // B(35) j1 q1
ds_read_b128 a[80:83], v16 offset:8192   // B(35) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[64:71], a[8:15], v[172:175], v21, v31 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[48:51], v1, s[28:31], s50 offen offset:0   // W(36) i1 h0
ds_read_b128 a[84:87], v17 offset:8192   // B(35) j2 q1
ds_read_b128 a[88:91], v16 offset:12288   // B(35) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[56:63], a[16:23], v[176:179], v21, v32 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[52:55], v1, s[28:31], s50 offen offset:1024   // W(36) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[92:95], v17 offset:12288   // B(35) j3 q1
ds_read_b128 a[96:99], v16 offset:16384   // B(35) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[64:71], a[16:23], v[180:183], v21, v32 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[100:103], v17 offset:16384   // B(35) j4 q1
ds_read_b128 a[104:107], v16 offset:20480   // B(35) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[56:63], a[24:31], v[184:187], v21, v32 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[108:111], v17 offset:20480   // B(35) j5 q1
ds_read_b128 a[112:115], v16 offset:24576   // B(35) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[64:71], a[24:31], v[188:191], v21, v32 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[116:119], v17 offset:24576   // B(35) j6 q1
ds_read_b128 a[120:123], v16 offset:28672   // B(35) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[56:63], a[32:39], v[192:195], v21, v33 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[124:127], v17 offset:28672   // B(35) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[64:71], a[32:39], v[196:199], v21, v33 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[56:63], a[40:47], v[200:203], v21, v33 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[64:71], a[40:47], v[204:207], v21, v33 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[56:63], a[48:55], v[208:211], v21, v34 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[64:71], a[48:55], v[212:215], v21, v34 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[56:63], a[56:63], v[216:219], v21, v34 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[64:71], a[56:63], v[220:223], v21, v34 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
/* K tile 35 */
s_waitcnt vmcnt(20) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[72:79], a[64:71], v[160:163], v22, v31 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b32 v23, v5 offset:4608   // SB(18) q0
ds_read_b32 v24, v5 offset:9728   // SB(18) q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[80:87], a[64:71], v[164:167], v22, v31 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[56:59], v1, s[28:31], 0 offen offset:0   // W(37) i0 h0
ds_read_b32 v25, v5 offset:14848   // SB(18) q2
ds_read_b32 v26, v5 offset:19968   // SB(18) q3
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[72:79], a[72:79], v[168:171], v22, v31 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[60:63], v1, s[28:31], 0 offen offset:1024   // W(37) i0 h1
ds_read_u8 v20, v4 offset:144   // SA compact tile 36
ds_read_b128 a[0:3], v6 offset:0   // B(36) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[80:87], a[72:79], v[172:175], v22, v31 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[64:67], v1, s[28:31], s50 offen offset:0   // W(37) i1 h0
ds_read_b128 a[4:7], v7 offset:0   // B(36) j0 q1
ds_read_b128 a[8:11], v6 offset:4096   // B(36) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[72:79], a[80:87], v[176:179], v22, v32 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[68:71], v1, s[28:31], s50 offen offset:1024   // W(37) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[12:15], v7 offset:4096   // B(36) j1 q1
ds_read_b128 a[16:19], v6 offset:8192   // B(36) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[80:87], a[80:87], v[180:183], v22, v32 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b128 a[20:23], v7 offset:8192   // B(36) j2 q1
ds_read_b128 a[24:27], v6 offset:12288   // B(36) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[72:79], a[88:95], v[184:187], v22, v32 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b128 a[28:31], v7 offset:12288   // B(36) j3 q1
ds_read_b128 a[32:35], v6 offset:16384   // B(36) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[80:87], a[88:95], v[188:191], v22, v32 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b128 a[36:39], v7 offset:16384   // B(36) j4 q1
ds_read_b128 a[40:43], v6 offset:20480   // B(36) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[72:79], a[96:103], v[192:195], v22, v33 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b128 a[44:47], v7 offset:20480   // B(36) j5 q1
ds_read_b128 a[48:51], v6 offset:24576   // B(36) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[80:87], a[96:103], v[196:199], v22, v33 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b128 a[52:55], v7 offset:24576   // B(36) j6 q1
ds_read_b128 a[56:59], v6 offset:28672   // B(36) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[72:79], a[104:111], v[200:203], v22, v33 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b128 a[60:63], v7 offset:28672   // B(36) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[80:87], a[104:111], v[204:207], v22, v33 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[72:79], a[112:119], v[208:211], v22, v34 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[80:87], a[112:119], v[212:215], v22, v34 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[72:79], a[120:127], v[216:219], v22, v34 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[80:87], a[120:127], v[220:223], v22, v34 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
/* K tile 36 */
s_waitcnt vmcnt(24) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(4)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[40:47], a[0:7], v[160:163], v20, v23 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_u8 v21, v4 offset:148   // SA compact tile 37
ds_read_b128 a[64:67], v8 offset:0   // B(37) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[48:55], a[0:7], v[164:167], v20, v23 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[72:75], v1, s[28:31], 0 offen offset:0   // W(38) i0 h0
ds_read_b128 a[68:71], v9 offset:0   // B(37) j0 q1
ds_read_b128 a[72:75], v8 offset:4096   // B(37) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[40:47], a[8:15], v[168:171], v20, v23 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[76:79], v1, s[28:31], 0 offen offset:1024   // W(38) i0 h1
ds_read_b128 a[76:79], v9 offset:4096   // B(37) j1 q1
ds_read_b128 a[80:83], v8 offset:8192   // B(37) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[48:55], a[8:15], v[172:175], v20, v23 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[80:83], v1, s[28:31], s50 offen offset:0   // W(38) i1 h0
ds_read_b128 a[84:87], v9 offset:8192   // B(37) j2 q1
ds_read_b128 a[88:91], v8 offset:12288   // B(37) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[40:47], a[16:23], v[176:179], v20, v24 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
buffer_load_dwordx4 v[84:87], v1, s[28:31], s50 offen offset:1024   // W(38) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[92:95], v9 offset:12288   // B(37) j3 q1
ds_read_b128 a[96:99], v8 offset:16384   // B(37) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[48:55], a[16:23], v[180:183], v20, v24 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[100:103], v9 offset:16384   // B(37) j4 q1
ds_read_b128 a[104:107], v8 offset:20480   // B(37) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[40:47], a[24:31], v[184:187], v20, v24 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[108:111], v9 offset:20480   // B(37) j5 q1
ds_read_b128 a[112:115], v8 offset:24576   // B(37) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[48:55], a[24:31], v[188:191], v20, v24 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[116:119], v9 offset:24576   // B(37) j6 q1
ds_read_b128 a[120:123], v8 offset:28672   // B(37) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[40:47], a[32:39], v[192:195], v20, v25 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[124:127], v9 offset:28672   // B(37) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[48:55], a[32:39], v[196:199], v20, v25 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[40:47], a[40:47], v[200:203], v20, v25 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[48:55], a[40:47], v[204:207], v20, v25 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[40:47], a[48:55], v[208:211], v20, v26 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[48:55], a[48:55], v[212:215], v20, v26 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[40:47], a[56:63], v[216:219], v20, v26 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[48:55], a[56:63], v[220:223], v20, v26 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
/* K tile 37 */
s_waitcnt vmcnt(12) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(4)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[56:63], a[64:71], v[160:163], v21, v23 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b32 v27, v5 offset:4864   // SB(19) q0
ds_read_b32 v28, v5 offset:9984   // SB(19) q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[64:71], a[64:71], v[164:167], v21, v23 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[40:43], v1, s[28:31], 0 offen offset:0   // W(39) i0 h0
ds_read_b32 v29, v5 offset:15104   // SB(19) q2
ds_read_b32 v30, v5 offset:20224   // SB(19) q3
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[56:63], a[72:79], v[168:171], v21, v23 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[44:47], v1, s[28:31], 0 offen offset:1024   // W(39) i0 h1
ds_read_u8 v22, v4 offset:152   // SA compact tile 38
ds_read_b128 a[0:3], v10 offset:0   // B(38) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[64:71], a[72:79], v[172:175], v21, v23 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[48:51], v1, s[28:31], s50 offen offset:0   // W(39) i1 h0
ds_read_b128 a[4:7], v11 offset:0   // B(38) j0 q1
ds_read_b128 a[8:11], v10 offset:4096   // B(38) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[56:63], a[80:87], v[176:179], v21, v24 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
buffer_load_dwordx4 v[52:55], v1, s[28:31], s50 offen offset:1024   // W(39) i1 h1
s_add_u32 s28, s28, 2048
s_addc_u32 s29, s29, 0
ds_read_b128 a[12:15], v11 offset:4096   // B(38) j1 q1
ds_read_b128 a[16:19], v10 offset:8192   // B(38) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[64:71], a[80:87], v[180:183], v21, v24 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b128 a[20:23], v11 offset:8192   // B(38) j2 q1
ds_read_b128 a[24:27], v10 offset:12288   // B(38) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[56:63], a[88:95], v[184:187], v21, v24 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b128 a[28:31], v11 offset:12288   // B(38) j3 q1
ds_read_b128 a[32:35], v10 offset:16384   // B(38) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[64:71], a[88:95], v[188:191], v21, v24 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b128 a[36:39], v11 offset:16384   // B(38) j4 q1
ds_read_b128 a[40:43], v10 offset:20480   // B(38) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[56:63], a[96:103], v[192:195], v21, v25 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b128 a[44:47], v11 offset:20480   // B(38) j5 q1
ds_read_b128 a[48:51], v10 offset:24576   // B(38) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[64:71], a[96:103], v[196:199], v21, v25 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b128 a[52:55], v11 offset:24576   // B(38) j6 q1
ds_read_b128 a[56:59], v10 offset:28672   // B(38) j7 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[56:63], a[104:111], v[200:203], v21, v25 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b128 a[60:63], v11 offset:28672   // B(38) j7 q1
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[64:71], a[104:111], v[204:207], v21, v25 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[56:63], a[112:119], v[208:211], v21, v26 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[64:71], a[112:119], v[212:215], v21, v26 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[56:63], a[120:127], v[216:219], v21, v26 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[64:71], a[120:127], v[220:223], v21, v26 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
/* K tile 38 */
s_waitcnt vmcnt(16) lgkmcnt(0)
s_barrier
s_waitcnt vmcnt(4)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[72:79], a[0:7], v[160:163], v22, v27 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_u8 v20, v4 offset:156   // SA compact tile 39
ds_read_b128 a[64:67], v12 offset:0   // B(39) j0 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[80:87], a[0:7], v[164:167], v22, v27 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[68:71], v13 offset:0   // B(39) j0 q1
ds_read_b128 a[72:75], v12 offset:4096   // B(39) j1 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[72:79], a[8:15], v[168:171], v22, v27 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[76:79], v13 offset:4096   // B(39) j1 q1
ds_read_b128 a[80:83], v12 offset:8192   // B(39) j2 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[80:87], a[8:15], v[172:175], v22, v27 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[84:87], v13 offset:8192   // B(39) j2 q1
ds_read_b128 a[88:91], v12 offset:12288   // B(39) j3 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[72:79], a[16:23], v[176:179], v22, v28 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[92:95], v13 offset:12288   // B(39) j3 q1
ds_read_b128 a[96:99], v12 offset:16384   // B(39) j4 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[80:87], a[16:23], v[180:183], v22, v28 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[100:103], v13 offset:16384   // B(39) j4 q1
ds_read_b128 a[104:107], v12 offset:20480   // B(39) j5 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[72:79], a[24:31], v[184:187], v22, v28 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[108:111], v13 offset:20480   // B(39) j5 q1
ds_read_b128 a[112:115], v12 offset:24576   // B(39) j6 q0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[80:87], a[24:31], v[188:191], v22, v28 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
ds_read_b128 a[116:119], v13 offset:24576   // B(39) j6 q1
ds_read_b128 a[120:123], v12 offset:28672   // B(39) j7 q0
ds_read_b128 a[124:127], v13 offset:28672   // B(39) j7 q1
/* K tile 39 */
s_waitcnt vmcnt(16) lgkmcnt(0)
s_waitcnt vmcnt(0)
v_mfma_scale_f32_16x16x128_f8f6f4 v[160:163], v[40:47], a[64:71], v[160:163], v20, v27 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[164:167], v[48:55], a[64:71], v[164:167], v20, v27 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[168:171], v[40:47], a[72:79], v[168:171], v20, v27 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[172:175], v[48:55], a[72:79], v[172:175], v20, v27 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[176:179], v[40:47], a[80:87], v[176:179], v20, v28 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[180:183], v[48:55], a[80:87], v[180:183], v20, v28 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[184:187], v[40:47], a[88:95], v[184:187], v20, v28 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_mfma_scale_f32_16x16x128_f8f6f4 v[188:191], v[48:55], a[88:95], v[188:191], v20, v28 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
/* tail-overlap: half 1 MFMAs with the half-0 epilogue */
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[72:79], a[32:39], v[192:195], v22, v29 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
s_nop 7
s_nop 7
s_nop 7
v_lshrrev_b32 v38, 4, v0
v_and_b32 v38, 3, v38
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[80:87], a[32:39], v[196:199], v22, v29 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
s_mul_i32 s54, s51, 458752
s_add_u32 s24, s24, s54
s_addc_u32 s25, s25, 0
s_add_u32 s44, s24, 0
s_addc_u32 s45, s25, 0
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[72:79], a[40:47], v[200:203], v22, v29 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
s_lshl_b32 s54, s49, 8
s_add_u32 s44, s44, s54
s_addc_u32 s45, s45, 0
s_mov_b32 s46, 0xffffffff
s_mov_b32 s47, 0x20000
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[80:87], a[40:47], v[204:207], v22, v29 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_cvt_pk_bf16_f32 v224, v160, v161
v_cvt_pk_bf16_f32 v225, v162, v163
v_cvt_pk_bf16_f32 v226, v164, v165
v_cvt_pk_bf16_f32 v227, v166, v167
v_cvt_pk_bf16_f32 v228, v168, v169
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[72:79], a[48:55], v[208:211], v22, v30 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_cvt_pk_bf16_f32 v229, v170, v171
v_cvt_pk_bf16_f32 v230, v172, v173
v_cvt_pk_bf16_f32 v231, v174, v175
v_cvt_pk_bf16_f32 v232, v176, v177
v_cvt_pk_bf16_f32 v233, v178, v179
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[80:87], a[48:55], v[212:215], v22, v30 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0
v_cvt_pk_bf16_f32 v234, v180, v181
v_cvt_pk_bf16_f32 v235, v182, v183
v_cvt_pk_bf16_f32 v236, v184, v185
v_cvt_pk_bf16_f32 v237, v186, v187
v_cvt_pk_bf16_f32 v238, v188, v189
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[72:79], a[56:63], v[216:219], v22, v30 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_cvt_pk_bf16_f32 v239, v190, v191
v_and_b32 v3, 15, v0
v_mul_u32_u24 v14, 272, v3
v_lshl_add_u32 v14, v38, 3, v14
s_mul_i32 s54, s48, 64
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[80:87], a[56:63], v[220:223], v22, v30 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0
v_add_u32 v14, s54, v14            // n*P + 2*(RW*w + 4g)
v_add_u32 v14, 119808, v14
ds_write_b64 v14, v[224:225] offset:0
ds_write_b64 v14, v[226:227] offset:32
ds_write_b64 v14, v[228:229] offset:4352
v_mfma_scale_f32_16x16x128_f8f6f4 v[192:195], v[40:47], a[96:103], v[192:195], v20, v29 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_write_b64 v14, v[230:231] offset:4384
ds_write_b64 v14, v[232:233] offset:8704
ds_write_b64 v14, v[234:235] offset:8736
ds_write_b64 v14, v[236:237] offset:13056
ds_write_b64 v14, v[238:239] offset:13088
v_mfma_scale_f32_16x16x128_f8f6f4 v[196:199], v[48:55], a[96:103], v[196:199], v20, v29 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
v_lshrrev_b32 v3, 4, v0
v_and_b32 v39, 15, v0
v_mul_u32_u24 v15, 272, v3
v_lshl_add_u32 v15, v39, 4, v15
v_mul_u32_u24 v16, 3584, v3
v_mfma_scale_f32_16x16x128_f8f6f4 v[200:203], v[40:47], a[104:111], v[200:203], v20, v29 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
v_lshl_add_u32 v16, v39, 4, v16
s_mov_b32 s60, 0
s_mov_b32 s61, 57344
s_mov_b32 s62, 114688
s_mov_b32 s63, 172032
v_mfma_scale_f32_16x16x128_f8f6f4 v[204:207], v[48:55], a[104:111], v[204:207], v20, v29 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_mov_b32 s64, 229376
s_mov_b32 s65, 286720
s_mov_b32 s66, 344064
s_mov_b32 s67, 401408
v_add_u32 v15, 119808, v15
v_mfma_scale_f32_16x16x128_f8f6f4 v[208:211], v[40:47], a[112:119], v[208:211], v20, v30 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
s_waitcnt lgkmcnt(0)
s_barrier
ds_read_b128 v[224:227], v15 offset:0
ds_read_b128 v[228:231], v15 offset:4352
ds_read_b128 v[232:235], v15 offset:8704
v_mfma_scale_f32_16x16x128_f8f6f4 v[212:215], v[48:55], a[112:119], v[212:215], v20, v30 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0
ds_read_b128 v[236:239], v15 offset:13056
s_waitcnt lgkmcnt(3)
buffer_store_dwordx4 v[224:227], v16, s[44:47], s60 offen offset:0 sc1
s_waitcnt lgkmcnt(2)
buffer_store_dwordx4 v[228:231], v16, s[44:47], s61 offen offset:0 sc1
v_mfma_scale_f32_16x16x128_f8f6f4 v[216:219], v[40:47], a[120:127], v[216:219], v20, v30 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
s_waitcnt lgkmcnt(1)
buffer_store_dwordx4 v[232:235], v16, s[44:47], s62 offen offset:0 sc1
s_waitcnt lgkmcnt(0)
buffer_store_dwordx4 v[236:239], v16, s[44:47], s63 offen offset:0 sc1
v_mfma_scale_f32_16x16x128_f8f6f4 v[220:223], v[48:55], a[120:127], v[220:223], v20, v30 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0
/* epilogue half 1 */
s_nop 7
s_nop 7
s_nop 7
v_cvt_pk_bf16_f32 v240, v192, v193
v_cvt_pk_bf16_f32 v241, v194, v195
v_cvt_pk_bf16_f32 v242, v196, v197
v_cvt_pk_bf16_f32 v243, v198, v199
v_cvt_pk_bf16_f32 v244, v200, v201
v_cvt_pk_bf16_f32 v245, v202, v203
v_cvt_pk_bf16_f32 v246, v204, v205
v_cvt_pk_bf16_f32 v247, v206, v207
v_cvt_pk_bf16_f32 v248, v208, v209
v_cvt_pk_bf16_f32 v249, v210, v211
v_cvt_pk_bf16_f32 v250, v212, v213
v_cvt_pk_bf16_f32 v251, v214, v215
v_cvt_pk_bf16_f32 v252, v216, v217
v_cvt_pk_bf16_f32 v253, v218, v219
v_cvt_pk_bf16_f32 v254, v220, v221
v_cvt_pk_bf16_f32 v255, v222, v223
v_add_u32 v17, 17408, v14
v_add_u32 v18, 17408, v15
ds_write_b64 v17, v[240:241] offset:0
ds_write_b64 v17, v[242:243] offset:32
ds_write_b64 v17, v[244:245] offset:4352
ds_write_b64 v17, v[246:247] offset:4384
ds_write_b64 v17, v[248:249] offset:8704
ds_write_b64 v17, v[250:251] offset:8736
ds_write_b64 v17, v[252:253] offset:13056
ds_write_b64 v17, v[254:255] offset:13088
s_waitcnt lgkmcnt(0)
s_barrier
ds_read_b128 v[240:243], v18 offset:0
ds_read_b128 v[244:247], v18 offset:4352
ds_read_b128 v[248:251], v18 offset:8704
ds_read_b128 v[252:255], v18 offset:13056
s_waitcnt lgkmcnt(3)
buffer_store_dwordx4 v[240:243], v16, s[44:47], s64 offen offset:0 sc1
s_waitcnt lgkmcnt(2)
buffer_store_dwordx4 v[244:247], v16, s[44:47], s65 offen offset:0 sc1
s_waitcnt lgkmcnt(1)
buffer_store_dwordx4 v[248:251], v16, s[44:47], s66 offen offset:0 sc1
s_waitcnt lgkmcnt(0)
buffer_store_dwordx4 v[252:255], v16, s[44:47], s67 offen offset:0 sc1
s_endpgm
