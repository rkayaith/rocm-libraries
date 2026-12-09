
/******************************************/
/* Begin Kernel                           */
/******************************************/
.amdgcn_target "amdgcn-amd-amdhsa--gfx950"
.text
.protected Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_Bias_SAB_SAV_UserArgs_MT128x96x256_MI16x16x1_SN_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT2_6_MXLIBL_MXSFHPS_MO40_MGRIPM3_NTn1_NTA0_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP0_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW2_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB1_WS64_WASG_WG64_4_1_WGMXCC1_WQS0
.globl Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_Bias_SAB_SAV_UserArgs_MT128x96x256_MI16x16x1_SN_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT2_6_MXLIBL_MXSFHPS_MO40_MGRIPM3_NTn1_NTA0_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP0_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW2_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB1_WS64_WASG_WG64_4_1_WGMXCC1_WQS0
.p2align 8
.type Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_Bias_SAB_SAV_UserArgs_MT128x96x256_MI16x16x1_SN_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT2_6_MXLIBL_MXSFHPS_MO40_MGRIPM3_NTn1_NTA0_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP0_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW2_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB1_WS64_WASG_WG64_4_1_WGMXCC1_WQS0,@function
.section .rodata,#alloc
.p2align 6
.amdhsa_kernel Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_Bias_SAB_SAV_UserArgs_MT128x96x256_MI16x16x1_SN_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT2_6_MXLIBL_MXSFHPS_MO40_MGRIPM3_NTn1_NTA0_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP0_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW2_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB1_WS64_WASG_WG64_4_1_WGMXCC1_WQS0
  .amdhsa_user_sgpr_kernarg_segment_ptr 1
  .amdhsa_accum_offset 256 // accvgpr offset
  .amdhsa_next_free_vgpr 304 // vgprs
  .amdhsa_next_free_sgpr 96 // sgprs
  .amdhsa_group_segment_fixed_size 131072 // lds bytes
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
/* Num AccVGPR=48 */
/* Num SGPR   =96 */

/******************************************/
/* Optimizations and Config:              */
/******************************************/
/* ThreadTile= 8 x 6 */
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
  - .name: Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_Bias_SAB_SAV_UserArgs_MT128x96x256_MI16x16x1_SN_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT2_6_MXLIBL_MXSFHPS_MO40_MGRIPM3_NTn1_NTA0_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP0_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW2_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB1_WS64_WASG_WG64_4_1_WGMXCC1_WQS0
    .symbol: 'Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_Bias_SAB_SAV_UserArgs_MT128x96x256_MI16x16x1_SN_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT2_6_MXLIBL_MXSFHPS_MO40_MGRIPM3_NTn1_NTA0_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP0_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW2_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB1_WS64_WASG_WG64_4_1_WGMXCC1_WQS0.kd'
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
      - .name:            batchOffsetD
        .size:            8
        .offset:          216
        .value_kind:      by_value
        .value_type:      u64
      - .name:            batchOffsetC
        .size:            8
        .offset:          224
        .value_kind:      by_value
        .value_type:      u64
      - .name:            batchOffsetA
        .size:            8
        .offset:          232
        .value_kind:      by_value
        .value_type:      u64
      - .name:            batchOffsetB
        .size:            8
        .offset:          240
        .value_kind:      by_value
        .value_type:      u64
    .group_segment_fixed_size:   131072
    .kernarg_segment_align:      8
    .kernarg_segment_size:       248
    .max_flat_workgroup_size:    256
    .private_segment_fixed_size: 0
    .sgpr_count:                 96
    .sgpr_spill_count:           0
    .vgpr_count:                 256
    .vgpr_spill_count:           0
    .wavefront_size:             64
...
.end_amdgpu_metadata
Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_Bias_SAB_SAV_UserArgs_MT128x96x256_MI16x16x1_SN_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT2_6_MXLIBL_MXSFHPS_MO40_MGRIPM3_NTn1_NTA0_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP0_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW2_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB1_WS64_WASG_WG64_4_1_WGMXCC1_WQS0:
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
.set sgprNumWorkGroups0, 10
.set sgprNumWorkGroups1, 11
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
.set sgprPersistentWorkGroupIndex, 72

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

.set MT0, 128
.set MT1, 96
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
.set LdsOneBlockSize, 59136
.set LdsBlockEndSize, 118272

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
s_branch label_common_kernel_entry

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
s_and_b32 s56, 0x3fffffff, s2                      // Get nums of gemm
s_lshr_b32 s57, s2, 0x1e                           // Get arg type
s_mov_b32 s58, s3                                  // Preload internal args
s_cmp_eq_u32 s57, 3                                // Is kernel argType == 3
s_cbranch_scc1 label_Bypass_ArgType3_to_ArgType0_Instance2
s_cmp_eq_u32 s57, 0                                // Is kernel args
s_cbranch_scc0 label_Preload_HBMArgs
label_Bypass_ArgType3_to_ArgType0_Instance2:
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
s_branch label_Preload_LoadArgsEnd
label_Preload_HBMArgs:
s_mov_b64 s[sgprKernArgAddress:sgprKernArgAddress+1], s[6:7] // Load address of kernel arguments
label_Preload_LoadArgsEnd:
s_mov_b32 s[sgprWGM], s4                           // Preload internal args2
s_mov_b32 s59, s5                                  // Load num of WGs
label_common_kernel_entry:  /// for both preload/non-preload common code
s_mov_b32 s[sgprWorkGroup0+0], s13                 // restore workgroup id
s_mov_b32 s[sgprWorkGroup0+1], s14                 // restore workgroup id
s_mov_b32 s[sgprWorkGroup0+2], s15                 // restore workgroup id
s_and_b32 s[sgprStaggerU], s58, 0xffff0000         // Restore StaggerU related vars
s_lshr_b32 s[sgprStaggerU], s[sgprStaggerU], 0x10
s_mov_b32 s[sgprArgType], s57
s_mov_b32 m0, 0x20000                              // LDS clamp at 131072 bytes
v_mov_b32 v[vgprSerial], v0                        // thread serial id

/* remap workgroup to XCCs */
s_lshr_b32 s78, s[sgprWGM], 0x10                   // Get WGMXCC
s_ff1_i32_b32 s78, s78                             // Get log(WGMXCC)
s_lshr_b32 s79, s[sgprWGM], 0x16                   // Get CU_Count
/* remap WGs if WGMXCC > 1 ( log(WGMXCC) > 0 ) */
s_cmp_gt_i32 s78, 0
s_cbranch_scc0 label_skip_WGMXCC
/* only remap WGs in the range */
s_lshr_b32 s75, s59, s78
s_lshl_b32 s75, s75, s78
s_cmp_ge_u32 s[sgprWorkGroup0], s75
s_cbranch_scc1 label_skip_WGMXCC
s_cmp_eq_u32 s79, 0                                // CU_Count == 0 ?
s_cbranch_scc0 label_XCCG_nonzero
s_lshr_b32 s75, s[sgprWorkGroup0], s78
s_bfm_b32 s76, s78, 0
s_and_b32 s76, s[sgprWorkGroup0], s76
s_lshr_b32 s77, s59, s78
s_mul_i32 s76, s76, s77
s_add_u32 s[sgprWorkGroup0], s75, s76
s_branch label_skip_WGMXCC
label_XCCG_nonzero:
/* temp0 = (wg//CU_Count)*CU_Count */
v_cvt_f64_u32 v[2:3], s79                          // s75 = s[sgprWorkGroup0] / s79
v_rcp_f64 v[2:3], v[2:3]                           // s75 = s[sgprWorkGroup0] / s79
v_cvt_f64_u32 v[4:5], s[sgprWorkGroup0]            // s75 = s[sgprWorkGroup0] / s79
v_mul_f64 v[2:3], v[2:3], v[4:5]                   // s75 = s[sgprWorkGroup0] / s79
v_cvt_u32_f64 v2, v[2:3]                           // s75 = s[sgprWorkGroup0] / s79
v_mul_lo_u32 v3, v2, s79                           // s75 = s[sgprWorkGroup0] / s79
v_sub_u32 v4, s[sgprWorkGroup0], v3                // s75 = s[sgprWorkGroup0] / s79
v_cmpx_ge_u32 exec, v4, s79                        // s75 = s[sgprWorkGroup0] / s79
v_add_u32 v2, v2, 1                                // s75 = s[sgprWorkGroup0] / s79
s_mov_b64 exec, -1                                 // Reset exec
v_mul_lo_u32 v3, v2, s79                           // s75 = s[sgprWorkGroup0] / s79
v_sub_u32 v4, s[sgprWorkGroup0], v3                // s75 = s[sgprWorkGroup0] / s79
v_readfirstlane_b32 s75, v2                        // quotient
v_readfirstlane_b32 s76, v4                        // remainder
s_mul_i32 s75, s75, s79
/* temp1 = (wg%CU_Count)//WGMXCC */
s_lshr_b32 s76, s76, s78
/* temp0 = temp0 + temp1 */
s_add_u32 s75, s75, s76
/* temp1 = (wg%WGMXCC) * ((WGs - (WGs//CU_Count) * CU_Count) if (wg > (WGs//CU_Count) * CU_Count) else CU_Count)//WGMXCC */
v_cvt_f64_u32 v[2:3], s79                          // s76 = s59 / s79
v_rcp_f64 v[2:3], v[2:3]                           // s76 = s59 / s79
v_cvt_f64_u32 v[4:5], s59                          // s76 = s59 / s79
v_mul_f64 v[2:3], v[2:3], v[4:5]                   // s76 = s59 / s79
v_cvt_u32_f64 v2, v[2:3]                           // s76 = s59 / s79
v_mul_lo_u32 v3, v2, s79                           // s76 = s59 / s79
v_sub_u32 v4, s59, v3                              // s76 = s59 / s79
v_cmpx_ge_u32 exec, v4, s79                        // s76 = s59 / s79
v_add_u32 v2, v2, 1                                // s76 = s59 / s79
s_mov_b64 exec, -1                                 // Reset exec
v_readfirstlane_b32 s76, v2                        // quotient
s_mul_i32 s76, s76, s79
s_sub_u32 s77, s59, s76
s_cmp_gt_u32 s[sgprWorkGroup0], s76
s_cselect_b32 s76, s77, s79
s_lshr_b32 s76, s76, s78
s_bfm_b32 s77, s78, 0
s_and_b32 s77, s[sgprWorkGroup0], s77
s_mul_i32 s76, s76, s77
/* WorkGroup0 = temp0 + temp1 */
s_add_u32 s[sgprWorkGroup0], s75, s76
label_skip_WGMXCC:  /// skip WGMXCC if no enough WGs to remap
s_cmp_eq_u32 s57, 3
s_cbranch_scc1 label_ArgType3_Routed_To_ArgType0
s_cmp_eq_u32 s57, 0
s_cbranch_scc0 label_MultiGemm
label_ArgType3_Routed_To_ArgType0:
s_lshr_b32 s[sgprNumWorkGroups0], s[sgprSizesFree+0], 7 // s[sgprNumWorkGroups0] = s[sgprSizesFree+0] / 128
s_and_b32 s58, 127, s[sgprSizesFree+0]             // s58 = s[sgprSizesFree+0] % 128
s_cmp_gt_u32 s58, 0                                // Check if remainder > 0
s_addc_u32 s[sgprNumWorkGroups0], s[sgprNumWorkGroups0], 0 // Increment if remainder > 0
s_mul_hi_u32 s75, s[sgprSizesFree+1], 89478486     // STATIC_DIV: divisor=96
s_mul_i32 s74, s[sgprSizesFree+1], 89478486        // tmp = dividend * magic
s_lshr_b64 s[74:75], s[74:75], 33                  // tmp = (dividend * magic) >> shift
s_mov_b32 s[sgprNumWorkGroups1], s74               // quotient
s_mul_i32 s74, s[sgprNumWorkGroups1], 96           // quotient*divisor
s_sub_u32 s58, s[sgprSizesFree+1], s74             // rReg = dividend - quotient*divisor
s_cmp_gt_u32 s58, 0                                // Check if remainder > 0
s_addc_u32 s[sgprNumWorkGroups1], s[sgprNumWorkGroups1], 0 // Increment if remainder > 0
s_waitcnt lgkmcnt(0)                               // wait for 132/0 bytes of kern args over preload
s_branch label_MultiGemmEnd
label_MultiGemm:

/* Check if custom structure pointer is null */
s_and_b32 s12, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s12, 2                                // ArgType == 2 ?
s_cbranch_scc1 label_IsExternalValid               // branch if ArgType == 2
s_mov_b32 s11, 200                                 // KernArgAddressOffset
s_mul_i32 s80, s56, 4
s_mov_b64 s[74:75], s[sgprKernArgAddress:sgprKernArgAddress+1]
s_branch label_IsExternalValidEnd
label_IsExternalValid:
s_mov_b32 s11, 284
s_mov_b32 s80, 0
s_mov_b64 s[74:75], s[sgprKernArgAddress:sgprKernArgAddress+1]
label_IsExternalValidEnd:

/* Grouped Gemm:: prefetch 1 arg load */
s_mov_b32 s10, 1
s_mov_b32 s81, 0
s_load_dwordx4 s[16:19], s[74:75], s80
s_cmpk_eq_u32 s56, 1                               // if gemm_count is 1?
s_cbranch_scc1 label_wgTable_noLoadLoop

/* Grouped Gemm:: accumulate numTiles for each gemm */
/* Grouped Gemm:: loop start */
label_Loop_GemmCount:
s_waitcnt lgkmcnt(0)
s_lshr_b32 s78, s16, 7                             // s78 = s16 / 128
s_and_b32 s76, 127, s16                            // s76 = s16 % 128
s_addc_u32 s78, s78, 0
s_mul_hi_u32 s77, s17, 89478486                    // STATIC_DIV: divisor=96
s_mul_i32 s76, s17, 89478486                       // tmp = dividend * magic
s_lshr_b64 s[76:77], s[76:77], 33                  // tmp0 = quotient
s_mul_i32 s77, s76, 96                             // tmp1 = quotient * divisor
s_cmp_lg_u32 s77, s17                              // if (quotient * divisor != dividend), result+=1
s_addc_u32 s79, s76, 0                             // if (quotient * divisor != dividend), result+=1
s_mul_i32 s78, s78, s79
s_mul_i32 s78, s78, s18
s_add_u32 s81, s81, s78
s_cmp_lt_u32 s[sgprWorkGroup0], s81
s_cbranch_scc1 label_FOUND
s_add_u32 s80, s80, s11
s_load_dwordx4 s[16:19], s[74:75], s80
s_add_u32 s10, s10, 1
s_cmp_lt_u32 s10, s56
s_cbranch_scc1 label_Loop_GemmCount

/* Grouped Gemm:: noLoadLoop */
label_wgTable_noLoadLoop:
s_waitcnt lgkmcnt(0)
s_lshr_b32 s78, s16, 7                             // s78 = s16 / 128
s_and_b32 s76, 127, s16                            // s76 = s16 % 128
s_addc_u32 s78, s78, 0
s_mul_hi_u32 s77, s17, 89478486                    // STATIC_DIV: divisor=96
s_mul_i32 s76, s17, 89478486                       // tmp = dividend * magic
s_lshr_b64 s[76:77], s[76:77], 33                  // tmp0 = quotient
s_mul_i32 s77, s76, 96                             // tmp1 = quotient * divisor
s_cmp_lg_u32 s77, s17                              // if (quotient * divisor != dividend), result+=1
s_addc_u32 s79, s76, 0                             // if (quotient * divisor != dividend), result+=1
s_mul_i32 s78, s78, s79
s_mul_i32 s78, s78, s18
s_add_u32 s81, s81, s78

/* Grouped Gemm:: gemmIndex found */
label_FOUND:
s_sub_u32 s75, s10, 1
s_sub_u32 s74, s81, s78
s_sub_u32 s[sgprWorkGroup0], s[sgprWorkGroup0], s74
/* Check if custom structure pointer is null */
s_and_b32 s12, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s12, 2                                // ArgType == 2 ?
s_cbranch_scc1 label_LoadExternalStruct            // branch if ArgType == 2

/* Grouped Gemm: offset argument address to gemm */
/* Grouped Gemm: offset address from wg_table_start to args_start */
s_lshl2_add_u32 s[sgprKernArgAddress], s56, s[sgprKernArgAddress]
s_addc_u32 s[sgprKernArgAddress+1], s[sgprKernArgAddress+1], 0
/* Grouped Gemm: offset address from args_start to gemm_start */
s_mul_i32 s75, s75, 200                            // KernArgAddressOffset
s_add_u32 s[sgprKernArgAddress], s[sgprKernArgAddress], s75
s_addc_u32 s[sgprKernArgAddress+1], s[sgprKernArgAddress+1], 0

/* Load Kernel Args */
s_load_dwordx16 s[20:35], s[sgprKernArgAddress:sgprKernArgAddress+1], 16 // 16
s_load_dwordx16 s[36:51], s[sgprKernArgAddress:sgprKernArgAddress+1], 80 // 80
s_load_dwordx4 s[52:55], s[sgprKernArgAddress:sgprKernArgAddress+1], 144 // 144
s_branch label_LoadExternalStructEnd
label_LoadExternalStruct:
/* Grouped Gemm: offset address from args_start to gemm_start */
s_mul_i32 s75, s75, 284
s_add_u32 s[sgprKernArgAddress], s[sgprKernArgAddress], s75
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
label_LoadExternalStructEnd:
s_lshr_b32 s[sgprNumWorkGroups0], s[sgprSizesFree+0], 7 // s[sgprNumWorkGroups0] = s[sgprSizesFree+0] / 128
s_and_b32 s58, 127, s[sgprSizesFree+0]             // s58 = s[sgprSizesFree+0] % 128
s_cmp_gt_u32 s58, 0                                // Check if remainder > 0
s_addc_u32 s[sgprNumWorkGroups0], s[sgprNumWorkGroups0], 0 // Increment if remainder > 0
s_mul_hi_u32 s75, s[sgprSizesFree+1], 89478486     // STATIC_DIV: divisor=96
s_mul_i32 s74, s[sgprSizesFree+1], 89478486        // tmp = dividend * magic
s_lshr_b64 s[74:75], s[74:75], 33                  // tmp = (dividend * magic) >> shift
s_mov_b32 s[sgprNumWorkGroups1], s74               // quotient
s_mul_i32 s74, s[sgprNumWorkGroups1], 96           // quotient*divisor
s_sub_u32 s58, s[sgprSizesFree+1], s74             // rReg = dividend - quotient*divisor
s_cmp_gt_u32 s58, 0                                // Check if remainder > 0
s_addc_u32 s[sgprNumWorkGroups1], s[sgprNumWorkGroups1], 0 // Increment if remainder > 0
s_waitcnt lgkmcnt(0)                               // wait for 132/0 bytes of kern args over preload

/* Early stop if N(SizeFreeJ) == 0 */
s_cmp_eq_u32 s[sgprSizeJ], 0
s_cbranch_scc0 label_NoEarlyStop_N0
label_EarlyStop_if_N_is_0:
s_endpgm
label_NoEarlyStop_N0:

label_MultiGemmEnd:
.set sgprSrdA, 12
.set sgprSrdB, 76
.set sgprSrdMXSA, 80
.set sgprSrdMXSB, 84

/* Short circuit condition if Alpha == 0, then sumDims=0 */
v_cmp_eq_f32 vcc, s[sgprAlpha], 0.0                // s[Alpha] == 0.0f ?
s_cbranch_vccz label_AlphaNonZero                  // branch if s[Alpha] != 0
s_mov_b32 s[sgprSizesSum+0], 0                     // Set summation dim=0 if Alpha == 0
label_AlphaNonZero:
s_mov_b32 s[sgprPersistentWorkGroupIndex], s[sgprWorkGroup0] // Save mapped persistent rank
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_SK_SplitInit                  // Jump to single kernel init
v_cvt_f32_u32 v1, s[sgprskTiles]                   // TileIdx = SKIdx // WGsPerTile, PartialIdx = SKIdx % WGsPerTile
v_rcp_iflag_f32 v1, v1                             // TileIdx = SKIdx // WGsPerTile, PartialIdx = SKIdx % WGsPerTile
v_mov_b32 v2, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v1, v2, v1                               // 2^32 / divisor
v_cvt_u32_f32 v1, v1                               // TileIdx = SKIdx // WGsPerTile, PartialIdx = SKIdx % WGsPerTile
v_mul_lo_u32 v2, v1, s[sgprskTiles]                // refine 2^32 / divisor
v_sub_u32 v2, 0, v2                                // refine 2^32 / divisor
v_mul_hi_u32 v2, v1, v2                            // refine 2^32 / divisor
v_add_u32 v1, v1, v2                               // refine 2^32 / divisor
v_mul_hi_u32 v1, s[sgprPersistentWorkGroupIndex], v1 // TileIdx = SKIdx // WGsPerTile, PartialIdx = SKIdx % WGsPerTile
v_mul_lo_u32 v2, v1, s[sgprskTiles]                // TileIdx = SKIdx // WGsPerTile, PartialIdx = SKIdx % WGsPerTile
v_sub_u32 v2, s[sgprPersistentWorkGroupIndex], v2  // TileIdx = SKIdx // WGsPerTile, PartialIdx = SKIdx % WGsPerTile
v_cmpx_ge_u32 exec, v2, s[sgprskTiles]             // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprskTiles]                   // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v2, s[sgprskTiles]             // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprskTiles]                   // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_readfirstlane_b32 s12, v1                        // quotient
v_readfirstlane_b32 s13, v2                        // remainder
s_mul_i32 s14, s[sgprskTiles], s[sgprSKItersPerWG]
s_sub_u32 s14, s[sgprItersPerTile], s14            // extraIters = itersPerTile - SkSplit * skItersPerWG
s_mul_i32 s[sgprPersistentIteration], s13, s[sgprSKItersPerWG] // StreamK starting iteration (case: after extra iters)
s_cmp_lt_u32 s13, s14                              // Check if WG gets an extra iteration
s_cbranch_scc1 label_SK_HasExtra                   // Has extra iter
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s14 // This WG does not have an extra iteration
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIteration], s[sgprSKItersPerWG] // StreamK ending iteration (case: after extra iters)
s_branch label_SK_DoneExtra                        // Done init for parallel reduction
label_SK_HasExtra:
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s13 // This WG has an extra iteration
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIteration], s[sgprSKItersPerWG] // StreamK ending iteration (case: after extra iters)
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], 1 // StreamK ending iteration (case: after extra iters)
label_SK_DoneExtra:
s_mul_i32 s12, s12, s[sgprItersPerTile]            // Tile offset = tilesIdx * itersPerTile
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s12 // Offset to correct tile
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], s12 // Offset to correct tile
s_mov_b32 s[sgprSkPartialIdx], s13                 // Save partial idx for SrdD calculation
s_branch label_SK_InitDone                         // Done init for parallel reduction
label_SK_SplitInit:
s_mul_i32 s[sgprPersistentIteration], s[sgprPersistentWorkGroupIndex], s[sgprItersPerTile] // DP starting iteration (case: DP work to do)
s_mul_i32 s12, s[sgprNumWorkGroups0], s[sgprNumWorkGroups1] // totalTiles = nwg0 * nwg1
s_mul_i32 s12, s12, s[sgprSizesFree+2]             // totalTiles *= batch dim 0
s_mul_i32 s12, s12, s[sgprItersPerTile]            // totalIters = totalTiles * itersPerTile
s_mov_b32 s[sgprPersistentIterationEnd], s12       // DP ending iteration (case: only DP work to do)
s_mul_i32 s12, s[sgprskTiles], s[sgprItersPerTile] // Total SK iters
s_cmp_lt_u32 s12, s[sgprPersistentIterationEnd]    // Check if there are DP tiles to do
s_cbranch_scc1 label_SK_InitDone                   // Done init
s_mul_i32 s12, s[sgprskTiles], s[sgprItersPerTile]
s_mul_i32 s13, s[sgprSKItersPerWG], s[sgprskGrid]
s_sub_u32 s12, s12, s13                            // skTiles * ItersPerTile - SKItersPerWG * skGrid
s_bitcmp1_b32 s[sgprMagicShiftItersPerTile], 29    // USO on? (bit 29 of MagicShiftItersPerTile); off -> historical global first-E mapping
s_cbranch_scc0 label_SK_GlobalExtraIters           // USO off -> historical global mapping
s_cmp_eq_u32 s[sgprskTiles], 0                     // skTiles == 0?
s_cbranch_scc1 label_SK_AssignNoTiles              // no SK tiles -> global mapping
v_cvt_f32_u32 v1, s[sgprskTiles]                   // F = skGrid / skTiles, rem = skGrid % skTiles
v_rcp_iflag_f32 v1, v1                             // F = skGrid / skTiles, rem = skGrid % skTiles
v_mov_b32 v2, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v1, v2, v1                               // 2^32 / divisor
v_cvt_u32_f32 v1, v1                               // F = skGrid / skTiles, rem = skGrid % skTiles
v_mul_lo_u32 v2, v1, s[sgprskTiles]                // refine 2^32 / divisor
v_sub_u32 v2, 0, v2                                // refine 2^32 / divisor
v_mul_hi_u32 v2, v1, v2                            // refine 2^32 / divisor
v_add_u32 v1, v1, v2                               // refine 2^32 / divisor
v_mul_hi_u32 v1, s[sgprskGrid], v1                 // F = skGrid / skTiles, rem = skGrid % skTiles
v_mul_lo_u32 v2, v1, s[sgprskTiles]                // F = skGrid / skTiles, rem = skGrid % skTiles
v_sub_u32 v2, s[sgprskGrid], v2                    // F = skGrid / skTiles, rem = skGrid % skTiles
v_cmpx_ge_u32 exec, v2, s[sgprskTiles]             // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprskTiles]                   // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v2, s[sgprskTiles]             // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprskTiles]                   // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_readfirstlane_b32 s13, v1                        // quotient
v_readfirstlane_b32 s14, v2                        // remainder
s_cmp_eq_u32 s14, 0                                // skGrid % skTiles == 0?
s_cbranch_scc1 label_SK_PerTileExtraIters          // all-partial -> per-tile extras
s_branch label_SK_GlobalExtraIters                 // ragged -> global mapping
label_SK_AssignNoTiles:
label_SK_GlobalExtraIters:
s_mul_i32 s[sgprPersistentIteration], s[sgprPersistentWorkGroupIndex], s[sgprSKItersPerWG] // StreamK starting iteration (case: after extra iters)
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s12 // Add extra iters
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIteration], s[sgprSKItersPerWG] // StreamK ending iteration (case: after extra iters)
s_add_u32 s14, s[sgprSKItersPerWG], 1              // Spread out extra iterations
s_mul_i32 s13, s[sgprPersistentWorkGroupIndex], s14 // StreamK starting iteration (case: before extra iters)
s_add_u32 s14, s13, s14                            // StreamK ending iteration (case: before extra iters)
s_cmp_lt_u32 s[sgprPersistentWorkGroupIndex], s12  // Check if lane gets an extra iteration
s_cselect_b32 s[sgprPersistentIteration], s13, s[sgprPersistentIteration] // Set start iter
s_cselect_b32 s[sgprPersistentIterationEnd], s14, s[sgprPersistentIterationEnd] // Set end iter
s_branch label_SK_AssignItersDone                  // skip per-tile path
label_SK_PerTileExtraIters:
s_mov_b32 s12, s13                                 // F = skGrid / skTiles
v_cvt_f32_u32 v1, s12                              // q = w/F, s = w%F
v_rcp_iflag_f32 v1, v1                             // q = w/F, s = w%F
v_mov_b32 v2, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v1, v2, v1                               // 2^32 / divisor
v_cvt_u32_f32 v1, v1                               // q = w/F, s = w%F
v_mul_lo_u32 v2, v1, s12                           // refine 2^32 / divisor
v_sub_u32 v2, 0, v2                                // refine 2^32 / divisor
v_mul_hi_u32 v2, v1, v2                            // refine 2^32 / divisor
v_add_u32 v1, v1, v2                               // refine 2^32 / divisor
v_mul_hi_u32 v1, s[sgprPersistentWorkGroupIndex], v1 // q = w/F, s = w%F
v_mul_lo_u32 v2, v1, s12                           // q = w/F, s = w%F
v_sub_u32 v2, s[sgprPersistentWorkGroupIndex], v2  // q = w/F, s = w%F
v_cmpx_ge_u32 exec, v2, s12                        // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s12                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v2, s12                        // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s12                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_readfirstlane_b32 s13, v1                        // quotient
v_readfirstlane_b32 s14, v2                        // remainder
s_mul_i32 s[sgprPersistentIteration], s13, s[sgprItersPerTile] // q * ItersPerTile
s_mul_i32 s13, s14, s[sgprSKItersPerWG]            // s * SKItersPerWG
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s13 // q*I + s*W
s_mul_i32 s13, s12, s[sgprSKItersPerWG]            // F * SKItersPerWG
s_sub_u32 s13, s[sgprItersPerTile], s13            // remI = ItersPerTile - F*SKItersPerWG
s_min_u32 s12, s14, s13                            // min(s, remI)
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s12 // start = q*I + s*W + min(s, remI)
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIteration], s[sgprSKItersPerWG] // start + SKItersPerWG
s_cmp_lt_u32 s14, s13                              // s < remI?
s_cselect_b32 s12, 1, 0                            // extra iter within tile
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], s12 // end = start + W + (s < remI)
label_SK_AssignItersDone:
s_mul_i32 s12, s[sgprskTiles], s[sgprItersPerTile] // Total SK iters
s_min_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], s12 // Cap ending iter at total SK iters
label_SK_InitDone:
s_mul_i32 s12, s[sgprNumWorkGroups0], s[sgprNumWorkGroups1] // totalTiles = nwg0 * nwg1
s_mul_i32 s12, s12, s[sgprSizesFree+2]             // totalTiles *= batch dim 0
s_mul_i32 s12, s12, s[sgprItersPerTile]            // totalIters = totalTiles * itersPerTile
s_cmp_lt_u32 s[sgprPersistentIteration], s12       // Make sure there's work to do
s_cbranch_scc1 label_NoBranch_0                    // Only branch on scc0
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s14, label_KernelEnd, 4                  // target branch offset
s_add_u32 s12, s12, s14                            // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_KernelEnd
label_NoBranch_0:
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
label_PersistentLoopStart:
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
s_mul_hi_u32 s13, s[sgprPersistentIteration], s[sgprMagicNumberItersPerTile] // s_magic mul, div alg 2
s_lshr_b32 s14, s[sgprMagicShiftItersPerTile], 31  // tmpS = extract abit
s_mul_i32 s12, s[sgprPersistentIteration], s14     // s_magic mul, div alg 2
s_add_u32 s12, s12, s13
s_and_b32 s14, s[sgprMagicShiftItersPerTile], 2147483647 // tmpS = remove abit to final shift
s_lshr_b32 s12, s12, s14                           // sMagicDiv Alg 2
s_mul_i32 s13, s12, s[sgprItersPerTile]            // Tile start iteration
s_add_u32 s14, s13, s[sgprItersPerTile]            // Tile end iteration
s_sub_u32 s[sgprStreamKLocalStart], s[sgprPersistentIteration], s13 // Local iteration start
s_min_u32 s[sgprStreamKLocalEnd], s[sgprPersistentIterationEnd], s14 // 1. (Local) iteration end (SK tile)
s_sub_u32 s[sgprStreamKLocalEnd], s[sgprStreamKLocalEnd], s13 // 2. Local iteration end (SK tile)
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_SK_SplitUpdate                // Jump to single kernel update
s_mov_b32 s13, s[sgprPersistentIterationEnd]       // Parallel reduction, work contained to single partial tile
s_branch label_SK_UpdateDone                       // Done update for parallel reduction
label_SK_SplitUpdate:
s_mul_i32 s15, s[sgprNumWorkGroups0], s[sgprNumWorkGroups1] // totalTiles = nwg0 * nwg1
s_mul_i32 s15, s15, s[sgprSizesFree+2]             // totalTiles *= batch dim 0
s_sub_u32 s15, s15, s[sgprskTiles]                 // dpTiles = totalTiles - skTiles
s_mul_i32 s15, s15, s[sgprItersPerTile]            // dpSectionSize = dpTiles * ItersPerTile
s_mul_i32 s13, s[sgprskGrid], s[sgprItersPerTile]  // DP iterations shift
s_add_u32 s13, s13, s[sgprPersistentIteration]     // Add DP shift
s_cmp_lt_u32 s13, s15                              // Check if still in DP section
s_cbranch_scc1 label_SK_UpdateDone                 // Done update
s_mov_b32 s13, s14                                 // SK iterations shift
s_cmp_le_u32 s15, s[sgprPersistentIteration]       // Check if continuing in SK section
s_cbranch_scc1 label_SK_UpdateDone                 // Done update
s_mov_b32 s56, s15                                 // park dpSectionSize
s_mov_b32 s57, s12                                 // park current tile idx
s_mul_i32 s12, s[sgprskTiles], s[sgprItersPerTile]
s_mul_i32 s13, s[sgprSKItersPerWG], s[sgprskGrid]
s_sub_u32 s12, s12, s13                            // skTiles * ItersPerTile - SKItersPerWG * skGrid
s_bitcmp1_b32 s[sgprMagicShiftItersPerTile], 29    // USO on? (bit 29 of MagicShiftItersPerTile); off -> historical global first-E mapping
s_cbranch_scc0 label_SK_GlobalExtraIters_1         // USO off -> historical global mapping
s_cmp_eq_u32 s[sgprskTiles], 0                     // skTiles == 0?
s_cbranch_scc1 label_SK_AssignNoTiles_1            // no SK tiles -> global mapping
v_cvt_f32_u32 v1, s[sgprskTiles]                   // F = skGrid / skTiles, rem = skGrid % skTiles
v_rcp_iflag_f32 v1, v1                             // F = skGrid / skTiles, rem = skGrid % skTiles
v_mov_b32 v2, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v1, v2, v1                               // 2^32 / divisor
v_cvt_u32_f32 v1, v1                               // F = skGrid / skTiles, rem = skGrid % skTiles
v_mul_lo_u32 v2, v1, s[sgprskTiles]                // refine 2^32 / divisor
v_sub_u32 v2, 0, v2                                // refine 2^32 / divisor
v_mul_hi_u32 v2, v1, v2                            // refine 2^32 / divisor
v_add_u32 v1, v1, v2                               // refine 2^32 / divisor
v_mul_hi_u32 v1, s[sgprskGrid], v1                 // F = skGrid / skTiles, rem = skGrid % skTiles
v_mul_lo_u32 v2, v1, s[sgprskTiles]                // F = skGrid / skTiles, rem = skGrid % skTiles
v_sub_u32 v2, s[sgprskGrid], v2                    // F = skGrid / skTiles, rem = skGrid % skTiles
v_cmpx_ge_u32 exec, v2, s[sgprskTiles]             // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprskTiles]                   // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v2, s[sgprskTiles]             // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprskTiles]                   // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_readfirstlane_b32 s13, v1                        // quotient
v_readfirstlane_b32 s14, v2                        // remainder
s_cmp_eq_u32 s14, 0                                // skGrid % skTiles == 0?
s_cbranch_scc1 label_SK_PerTileExtraIters_1        // all-partial -> per-tile extras
s_branch label_SK_GlobalExtraIters_1               // ragged -> global mapping
label_SK_AssignNoTiles_1:
label_SK_GlobalExtraIters_1:
s_mul_i32 s[sgprPersistentIteration], s[sgprPersistentWorkGroupIndex], s[sgprSKItersPerWG] // StreamK starting iteration (case: after extra iters)
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s12 // Add extra iters
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIteration], s[sgprSKItersPerWG] // StreamK ending iteration (case: after extra iters)
s_add_u32 s14, s[sgprSKItersPerWG], 1              // Spread out extra iterations
s_mul_i32 s13, s[sgprPersistentWorkGroupIndex], s14 // StreamK starting iteration (case: before extra iters)
s_add_u32 s14, s13, s14                            // StreamK ending iteration (case: before extra iters)
s_cmp_lt_u32 s[sgprPersistentWorkGroupIndex], s12  // Check if lane gets an extra iteration
s_cselect_b32 s[sgprPersistentIteration], s13, s[sgprPersistentIteration] // Set start iter
s_cselect_b32 s[sgprPersistentIterationEnd], s14, s[sgprPersistentIterationEnd] // Set end iter
s_branch label_SK_AssignItersDone_1                // skip per-tile path
label_SK_PerTileExtraIters_1:
s_mov_b32 s12, s13                                 // F = skGrid / skTiles
v_cvt_f32_u32 v1, s12                              // q = w/F, s = w%F
v_rcp_iflag_f32 v1, v1                             // q = w/F, s = w%F
v_mov_b32 v2, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v1, v2, v1                               // 2^32 / divisor
v_cvt_u32_f32 v1, v1                               // q = w/F, s = w%F
v_mul_lo_u32 v2, v1, s12                           // refine 2^32 / divisor
v_sub_u32 v2, 0, v2                                // refine 2^32 / divisor
v_mul_hi_u32 v2, v1, v2                            // refine 2^32 / divisor
v_add_u32 v1, v1, v2                               // refine 2^32 / divisor
v_mul_hi_u32 v1, s[sgprPersistentWorkGroupIndex], v1 // q = w/F, s = w%F
v_mul_lo_u32 v2, v1, s12                           // q = w/F, s = w%F
v_sub_u32 v2, s[sgprPersistentWorkGroupIndex], v2  // q = w/F, s = w%F
v_cmpx_ge_u32 exec, v2, s12                        // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s12                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v2, s12                        // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s12                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_readfirstlane_b32 s13, v1                        // quotient
v_readfirstlane_b32 s14, v2                        // remainder
s_mul_i32 s[sgprPersistentIteration], s13, s[sgprItersPerTile] // q * ItersPerTile
s_mul_i32 s13, s14, s[sgprSKItersPerWG]            // s * SKItersPerWG
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s13 // q*I + s*W
s_mul_i32 s13, s12, s[sgprSKItersPerWG]            // F * SKItersPerWG
s_sub_u32 s13, s[sgprItersPerTile], s13            // remI = ItersPerTile - F*SKItersPerWG
s_min_u32 s12, s14, s13                            // min(s, remI)
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s12 // start = q*I + s*W + min(s, remI)
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIteration], s[sgprSKItersPerWG] // start + SKItersPerWG
s_cmp_lt_u32 s14, s13                              // s < remI?
s_cselect_b32 s12, 1, 0                            // extra iter within tile
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], s12 // end = start + W + (s < remI)
label_SK_AssignItersDone_1:
s_mov_b32 s12, s57                                 // restore current tile idx
s_add_u32 s13, s[sgprPersistentIteration], s56     // Offset to start of SK section
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], s56 // Offset to start of SK section
s_mul_i32 s56, s[sgprNumWorkGroups0], s[sgprNumWorkGroups1] // totalTiles = nwg0 * nwg1
s_mul_i32 s56, s56, s[sgprSizesFree+2]             // totalTiles *= batch dim 0
s_mul_i32 s56, s56, s[sgprItersPerTile]            // totalIters = totalTiles * itersPerTile
s_min_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], s56 // Cap ending iter at total SK iters
s_cmp_lt_u32 s[sgprPersistentIteration], s56       // Make sure there's work to do
s_cbranch_scc1 label_NoBranch_2                    // Only branch on scc0
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_KernelEnd, 4                  // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_KernelEnd
label_NoBranch_2:
label_SK_UpdateDone:
s_mov_b32 s[sgprPersistentIteration], s13          // Store current iteration
/* Map persistent tile index to wg0/1/2 */
s_mul_i32 s13, s[sgprNumWorkGroups0], s[sgprNumWorkGroups1] // Total tiles
v_cvt_f32_u32 v1, s13                              // TileID // nWG0*nWG1
v_rcp_iflag_f32 v1, v1                             // TileID // nWG0*nWG1
v_mov_b32 v2, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v1, v2, v1                               // 2^32 / divisor
v_cvt_u32_f32 v1, v1                               // TileID // nWG0*nWG1
v_mul_lo_u32 v2, v1, s13                           // refine 2^32 / divisor
v_sub_u32 v2, 0, v2                                // refine 2^32 / divisor
v_mul_hi_u32 v2, v1, v2                            // refine 2^32 / divisor
v_add_u32 v1, v1, v2                               // refine 2^32 / divisor
v_mul_hi_u32 v1, s12, v1                           // TileID // nWG0*nWG1
v_mul_lo_u32 v2, v1, s13                           // TileID // nWG0*nWG1
v_sub_u32 v2, s12, v2                              // TileID // nWG0*nWG1
v_cmpx_ge_u32 exec, v2, s13                        // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s13                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v2, s13                        // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s13                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_readfirstlane_b32 s[sgprWorkGroup2], v1          // quotient
v_readfirstlane_b32 s14, v2                        // remainder
v_cvt_f32_u32 v1, s[sgprNumWorkGroups0]            // TileID // nWG0
v_rcp_iflag_f32 v1, v1                             // TileID // nWG0
v_mov_b32 v2, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v1, v2, v1                               // 2^32 / divisor
v_cvt_u32_f32 v1, v1                               // TileID // nWG0
v_mul_lo_u32 v2, v1, s[sgprNumWorkGroups0]         // refine 2^32 / divisor
v_sub_u32 v2, 0, v2                                // refine 2^32 / divisor
v_mul_hi_u32 v2, v1, v2                            // refine 2^32 / divisor
v_add_u32 v1, v1, v2                               // refine 2^32 / divisor
v_mul_hi_u32 v1, s14, v1                           // TileID // nWG0
v_mul_lo_u32 v2, v1, s[sgprNumWorkGroups0]         // TileID // nWG0
v_sub_u32 v2, s14, v2                              // TileID // nWG0
v_cmpx_ge_u32 exec, v2, s[sgprNumWorkGroups0]      // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprNumWorkGroups0]            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v2, s[sgprNumWorkGroups0]      // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprNumWorkGroups0]            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_readfirstlane_b32 s[sgprWorkGroup1], v1          // quotient
v_readfirstlane_b32 s[sgprWorkGroup0], v2          // remainder

v_cmp_eq_f32 vcc, s[sgprAlpha], 0.0                // s[Alpha] == 0.0f ?
s_cbranch_vccz label_SKAlphaCheck                  // branch if s[Alpha] != 0
s_cmp_eq_u32 s[sgprStreamKLocalStart], 0           // does wg start tile?
s_cbranch_scc1 label_NoBranch_4                    // Only branch on scc0
s_getpc_b64 s[56:57]                               // addr of next instr
s_add_i32 s58, label_PersistentLoopClose, 4        // target branch offset
s_add_u32 s56, s56, s58                            // add target branch offset
s_addc_u32 s57, s57, 0                             // add high and carry
s_setpc_b64 s[56:57]                               // branch to label_PersistentLoopClose
label_NoBranch_4:
s_mov_b32 s[sgprStreamKLocalEnd], s[sgprItersPerTile] // Skip iterations
label_SKAlphaCheck:
/* WGM Calculation */
s_mov_b32 s12, s[sgprWGM]                          // Restore WGM
s_sext_i32_i16 s12, s12                            // Restore WGM
s_cmp_gt_i32 s12, 1                                // WGM > 1 ?
s_cbranch_scc1 label_WGMPositive                   // branch if WGM > 1
s_cmp_ge_i32 s12, 0                                // WGM >= 0 ?
s_cbranch_scc1 label_WGM                           // branch if WGM >= 0
s_abs_i32 s12, s12                                 // abs(WGM)
v_cvt_f64_u32 v[2:3], s12                          // s13 = s[sgprWorkGroup0] / s12
v_rcp_f64 v[2:3], v[2:3]                           // s13 = s[sgprWorkGroup0] / s12
v_cvt_f64_u32 v[4:5], s[sgprWorkGroup0]            // s13 = s[sgprWorkGroup0] / s12
v_mul_f64 v[2:3], v[2:3], v[4:5]                   // s13 = s[sgprWorkGroup0] / s12
v_cvt_u32_f64 v2, v[2:3]                           // s13 = s[sgprWorkGroup0] / s12
v_mul_lo_u32 v3, v2, s12                           // s13 = s[sgprWorkGroup0] / s12
v_sub_u32 v4, s[sgprWorkGroup0], v3                // s13 = s[sgprWorkGroup0] / s12
v_cmpx_ge_u32 exec, v4, s12                        // s13 = s[sgprWorkGroup0] / s12
v_add_u32 v2, v2, 1                                // s13 = s[sgprWorkGroup0] / s12
s_mov_b64 exec, -1                                 // Reset exec
v_readfirstlane_b32 s13, v2                        // quotient
s_mul_i32 s56, s13, s12                            // quotient * non-magic divisor
s_sub_u32 s56, s[sgprWorkGroup0], s56              // WorkGroup0=remainder
s_mul_i32 s56, s56, s[sgprNumWorkGroups1]          // (wg1 % WGM)*NumWorkGroups1
s_add_u32 s56, s56, s[sgprWorkGroup1]              // wgSerial = wg0 + (wg1 % WGM)*NumWorkGroups1
v_cvt_f64_u32 v[2:3], s12                          // s14 = s[sgprNumWorkGroups0] / s12
v_rcp_f64 v[2:3], v[2:3]                           // s14 = s[sgprNumWorkGroups0] / s12
v_cvt_f64_u32 v[4:5], s[sgprNumWorkGroups0]        // s14 = s[sgprNumWorkGroups0] / s12
v_mul_f64 v[2:3], v[2:3], v[4:5]                   // s14 = s[sgprNumWorkGroups0] / s12
v_cvt_u32_f64 v2, v[2:3]                           // s14 = s[sgprNumWorkGroups0] / s12
v_mul_lo_u32 v3, v2, s12                           // s14 = s[sgprNumWorkGroups0] / s12
v_sub_u32 v4, s[sgprNumWorkGroups0], v3            // s14 = s[sgprNumWorkGroups0] / s12
v_cmpx_ge_u32 exec, v4, s12                        // s14 = s[sgprNumWorkGroups0] / s12
v_add_u32 v2, v2, 1                                // s14 = s[sgprNumWorkGroups0] / s12
s_mov_b64 exec, -1                                 // Reset exec
v_readfirstlane_b32 s14, v2                        // quotient
s_mul_i32 s15, s12, s14                            // quotient * non-magic divisor
s_sub_u32 s15, s[sgprNumWorkGroups0], s15          // NumWorkGroups0=remainder
s_cmp_eq_u32 s15, 0                                // remainder == 0 ?
s_cmov_b32 s15, s12                                // remainder = WGM if remainder == 0
s_cmp_ge_u32 s13, s14                              // blockId >= numFullBlocks ?
s_cselect_b32 s14, s15, s12
v_cvt_f64_u32 v[2:3], s14                          // s[sgprWorkGroup1] = s56 / s14
v_rcp_f64 v[2:3], v[2:3]                           // s[sgprWorkGroup1] = s56 / s14
v_cvt_f64_u32 v[4:5], s56                          // s[sgprWorkGroup1] = s56 / s14
v_mul_f64 v[2:3], v[2:3], v[4:5]                   // s[sgprWorkGroup1] = s56 / s14
v_cvt_u32_f64 v2, v[2:3]                           // s[sgprWorkGroup1] = s56 / s14
v_mul_lo_u32 v3, v2, s14                           // s[sgprWorkGroup1] = s56 / s14
v_sub_u32 v4, s56, v3                              // s[sgprWorkGroup1] = s56 / s14
v_cmpx_ge_u32 exec, v4, s14                        // s[sgprWorkGroup1] = s56 / s14
v_add_u32 v2, v2, 1                                // s[sgprWorkGroup1] = s56 / s14
s_mov_b64 exec, -1                                 // Reset exec
v_mul_lo_u32 v3, v2, s14                           // s[sgprWorkGroup1] = s56 / s14
v_sub_u32 v4, s56, v3                              // s[sgprWorkGroup1] = s56 / s14
v_readfirstlane_b32 s[sgprWorkGroup1], v2          // quotient
v_readfirstlane_b32 s[sgprWorkGroup0], v4          // remainder
s_mul_i32 s[sgprWorkGroup0], s[sgprWorkGroup1], s14 // quotient * non-magic divisor
s_sub_u32 s[sgprWorkGroup0], s56, s[sgprWorkGroup0] // WorkGroup0=remainder
s_mul_i32 s13, s13, s12                            // blockId * WGM
s_add_u32 s[sgprWorkGroup0], s[sgprWorkGroup0], s13 // wg1 += blockId * WGM
s_branch label_WGM
label_WGMPositive:
s_mov_b32 s12, s12                                 // WGM
v_cvt_f64_u32 v[2:3], s12                          // s13 = s[sgprWorkGroup1] / s12
v_rcp_f64 v[2:3], v[2:3]                           // s13 = s[sgprWorkGroup1] / s12
v_cvt_f64_u32 v[4:5], s[sgprWorkGroup1]            // s13 = s[sgprWorkGroup1] / s12
v_mul_f64 v[2:3], v[2:3], v[4:5]                   // s13 = s[sgprWorkGroup1] / s12
v_cvt_u32_f64 v2, v[2:3]                           // s13 = s[sgprWorkGroup1] / s12
v_mul_lo_u32 v3, v2, s12                           // s13 = s[sgprWorkGroup1] / s12
v_sub_u32 v4, s[sgprWorkGroup1], v3                // s13 = s[sgprWorkGroup1] / s12
v_cmpx_ge_u32 exec, v4, s12                        // s13 = s[sgprWorkGroup1] / s12
v_add_u32 v2, v2, 1                                // s13 = s[sgprWorkGroup1] / s12
s_mov_b64 exec, -1                                 // Reset exec
v_readfirstlane_b32 s13, v2                        // quotient
s_mul_i32 s56, s13, s12                            // quotient * non-magic divisor
s_sub_u32 s56, s[sgprWorkGroup1], s56              // WorkGroup1=remainder
s_mul_i32 s56, s56, s[sgprNumWorkGroups0]          // (wg1 % WGM)*NumWorkGroups0
s_add_u32 s56, s56, s[sgprWorkGroup0]              // wgSerial = wg0 + (wg1 % WGM)*NumWorkGroups0
v_cvt_f64_u32 v[2:3], s12                          // s14 = s[sgprNumWorkGroups1] / s12
v_rcp_f64 v[2:3], v[2:3]                           // s14 = s[sgprNumWorkGroups1] / s12
v_cvt_f64_u32 v[4:5], s[sgprNumWorkGroups1]        // s14 = s[sgprNumWorkGroups1] / s12
v_mul_f64 v[2:3], v[2:3], v[4:5]                   // s14 = s[sgprNumWorkGroups1] / s12
v_cvt_u32_f64 v2, v[2:3]                           // s14 = s[sgprNumWorkGroups1] / s12
v_mul_lo_u32 v3, v2, s12                           // s14 = s[sgprNumWorkGroups1] / s12
v_sub_u32 v4, s[sgprNumWorkGroups1], v3            // s14 = s[sgprNumWorkGroups1] / s12
v_cmpx_ge_u32 exec, v4, s12                        // s14 = s[sgprNumWorkGroups1] / s12
v_add_u32 v2, v2, 1                                // s14 = s[sgprNumWorkGroups1] / s12
s_mov_b64 exec, -1                                 // Reset exec
v_readfirstlane_b32 s14, v2                        // quotient
s_mul_i32 s15, s12, s14                            // quotient * non-magic divisor
s_sub_u32 s15, s[sgprNumWorkGroups1], s15          // NumWorkGroups1=remainder
s_cmp_eq_u32 s15, 0                                // remainder == 0 ?
s_cmov_b32 s15, s12                                // remainder = WGM if remainder == 0
s_cmp_ge_u32 s13, s14                              // blockId >= numFullBlocks ?
s_cselect_b32 s14, s15, s12
v_cvt_f64_u32 v[2:3], s14                          // s[sgprWorkGroup0] = s56 / s14
v_rcp_f64 v[2:3], v[2:3]                           // s[sgprWorkGroup0] = s56 / s14
v_cvt_f64_u32 v[4:5], s56                          // s[sgprWorkGroup0] = s56 / s14
v_mul_f64 v[2:3], v[2:3], v[4:5]                   // s[sgprWorkGroup0] = s56 / s14
v_cvt_u32_f64 v2, v[2:3]                           // s[sgprWorkGroup0] = s56 / s14
v_mul_lo_u32 v3, v2, s14                           // s[sgprWorkGroup0] = s56 / s14
v_sub_u32 v4, s56, v3                              // s[sgprWorkGroup0] = s56 / s14
v_cmpx_ge_u32 exec, v4, s14                        // s[sgprWorkGroup0] = s56 / s14
v_add_u32 v2, v2, 1                                // s[sgprWorkGroup0] = s56 / s14
s_mov_b64 exec, -1                                 // Reset exec
v_mul_lo_u32 v3, v2, s14                           // s[sgprWorkGroup0] = s56 / s14
v_sub_u32 v4, s56, v3                              // s[sgprWorkGroup0] = s56 / s14
v_readfirstlane_b32 s[sgprWorkGroup0], v2          // quotient
v_readfirstlane_b32 s[sgprWorkGroup1], v4          // remainder
s_mul_i32 s[sgprWorkGroup1], s[sgprWorkGroup0], s14 // quotient * non-magic divisor
s_sub_u32 s[sgprWorkGroup1], s56, s[sgprWorkGroup1] // WorkGroup1=remainder
s_mul_i32 s13, s13, s12                            // blockId * WGM
s_add_u32 s[sgprWorkGroup1], s[sgprWorkGroup1], s13 // wg1 += blockId * WGM
label_WGM:

/******************************************/
/* End setupNewTile                       */
/******************************************/
/* Compute shared offsets used by m0 in DTL loads */
v_lshrrev_b32 v1, 0x6, v[vgprSerial]               // Wave Id
s_mov_b32 s56, 32                                  // A: row offset
v_mov_b32 v4, 0                                    // A: one wave per partition
v_mov_b32 v5, v1                                   // A: partition = waveId
v_lshlrev_b32 v4, 0x3, v4                          // A: local row offset
v_mul_lo_u32 v5, s56, v5                           // A: wave row offset
v_add_u32 v2, v4, v5                               // A: row offset
s_mov_b32 s56, 96                                  // B: row offset
v_and_b32 v4, 0x3, v1                              // B: waveId % 4
v_lshrrev_b32 v5, 0x2, v1                          // B: waveId / 4
v_lshlrev_b32 v4, 0x3, v4                          // B: local row offset
v_mul_lo_u32 v5, s56, v5                           // B: wave row offset
v_add_u32 v3, v4, v5                               // B: row offset
v_lshlrev_b32 v2, 0x7, v2                          // Apply wave-specific offset for A
v_lshlrev_b32 v3, 0x7, v3                          // Apply wave-specific offset for B
s_nop 0                                            // Wait for VGPR to be ready
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrA], v2 // Store base LDS offset, will be modified
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrB], v3 // Store base LDS offset, will be modified
s_add_u32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], 0x8000
s_add_u32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], 65536
s_xor_b32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSwapB], s[sgprLocalWriteBaseAddrB], 65536
s_xor_b32 s[sgprSwapB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Compute shared offsets used by m0 in DTL loads */
v_lshrrev_b32 v1, 0x6, v[vgprSerial]               // Wave Id
v_lshlrev_b32 v1, 0xa, v1                          // Apply wave-specific common offset (1024) for A/B
s_nop 0                                            // Wait for VGPR to be ready
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrMXSA], v1 // Store base LDS offset, will be modified
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrMXSB], v1 // Store base LDS offset, will be modified
s_add_u32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], 0xe000
s_add_u32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], 0xf000
s_add_u32 s[sgprSwapMXSA], s[sgprLocalWriteBaseAddrMXSA], 65536
s_xor_b32 s[sgprSwapMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
s_add_u32 s[sgprSwapMXSB], s[sgprLocalWriteBaseAddrMXSB], 65536
s_xor_b32 s[sgprSwapMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]

/* global read addresses: addresses a */
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s91, s[sgprWorkGroup0], 128           // WorkGroup[01] * roundup(MT/1)
s_mul_i32 s90, s[sgprWorkGroup0], 128              // WorkGroup[01] * roundup(MT/1)
s_sub_u32 s88, s[sgprSizeI], s90                   // numToEnd = size - WG*MT
s_min_u32 s88, s88, 128                            // min (numBlkToEnd, roundup(MT/1))
s_sub_u32 s88, s88, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s89, s88, s[sgprStrideA0I]            // numLine * stride
s_mul_i32 s88, s88, s[sgprStrideA0I]               // numLine * stride
s_add_u32 s88, s88, 256                            // + DepthU (one K step)
s_lshl_b32 s[sgprSrdA+2], s88, 0                   // buffer_load limit for A (tile-boundary, avoids 32-bit overflow) (multiple bpe)
s_mul_hi_u32 s91, s90, s[sgprStrideA0I]            // tlu=0, scaled tile-offset by stride
s_mul_i32 s90, s90, s[sgprStrideA0I]               // tlu=0, scaled tile-offset by stride
s_mul_i32 s88, s[sgprStreamKLocalStart], 256       // StreamK tile start offset
s_mul_hi_u32 s89, s88, constStrideAL               // StreamK tile start offset
s_mul_i32 s88, s88, constStrideAL                  // StreamK tile start offset
s_add_u32 s90, s90, s88                            // accum GsuOffset term to tilestart
s_addc_u32 s91, s91, s89                           // accum GsuOffset term to tilestart
s_and_b32 s56, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s56, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadA
s_mul_i32 s88, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadA_End
s_add_u32 s88, s88, s[sgprAddressA+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s89, s[sgprAddressA+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdA:sgprSrdA+1], s[88:89], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[88:89], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xd8 // Load batchOffsetA from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdA+0], s[sgprSrdA+0], s88        // Add batch offset to A address (low)
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], s89       // Add batch offset to A address (high)
s_sub_u32 s[sgprSrdA+0], s[sgprSrdA+0], 0          // pre-pad to make room for possible pointer shift
s_subb_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // pre-pad to make room for possible pointer shift
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdA+0], s90, s[sgprSrdA+0]        // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdA+1], s91, s[sgprSrdA+1]       // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadA_End
label_StridedBatchedGemmLoadA:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s89, s[sgprStrideAK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s88, s[sgprStrideAK], s[sgprWorkGroup2]  // Stride*WG
s_add_u32 s90, s90, s88                            // accum wg term to tilestart
s_addc_u32 s91, s91, s89                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdA+0], s[sgprAddressA+0], s90    // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdA+1], s[sgprAddressA+1], s91   // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadA_End:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdA+3], Srd127_96                 // Set bits 127_96 in SRD

/* global read addresses: addresses mxsa */
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s91, s[sgprWorkGroup0], 4             // WorkGroup[01] * roundup(MT/32)
s_mul_i32 s90, s[sgprWorkGroup0], 4                // WorkGroup[01] * roundup(MT/32)
s_add_u32 s88, s[sgprSizeI], 31                    // size + 32 - 1
s_lshr_b32 s88, s88, 5                             // roundup(size/32)
s_sub_u32 s88, s88, s90                            // numBlkToEnd = roundUp(size/32) - tileStart_blk
s_min_u32 s88, s88, 4                              // min (numBlkToEnd, roundup(MT/32))
s_sub_u32 s88, s88, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s89, s88, s[sgprStrideMXSA0I]         // numLine * stride
s_mul_i32 s88, s88, s[sgprStrideMXSA0I]            // numLine * stride
s_add_u32 s[sgprSrdMXSA+2], s88, 256               // buffer_load limit for MXSA
s_mul_hi_u32 s91, s90, s[sgprStrideMXSA0I]         // tlu=0, scaled tile-offset by stride
s_mul_i32 s90, s90, s[sgprStrideMXSA0I]            // tlu=0, scaled tile-offset by stride
s_mul_i32 s88, s[sgprStreamKLocalStart], 256       // StreamK tile start offset
s_mul_hi_u32 s89, s88, 1                           // StreamK tile start offset
s_mul_i32 s88, s88, 1                              // StreamK tile start offset
s_add_u32 s90, s90, s88                            // accum GsuOffset term to tilestart
s_addc_u32 s91, s91, s89                           // accum GsuOffset term to tilestart
s_and_b32 s56, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s56, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadMXSA
s_mul_i32 s88, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadMXSA_End
s_add_u32 s88, s88, s[sgprAddressMXSA+0]           // Offsetting to the location [Lower half of address]
s_addc_u32 s89, s[sgprAddressMXSA+1], 0            // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdMXSA:sgprSrdMXSA+1], s[88:89], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[88:89], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xe0 // Load batchOffsetMXSA from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdMXSA+0], s[sgprSrdMXSA+0], s88  // Add batch offset to MXSA address (low)
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], s89 // Add batch offset to MXSA address (high)
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSA+0], s90, s[sgprSrdMXSA+0]  // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSA+1], s91, s[sgprSrdMXSA+1] // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadMXSA_End
label_StridedBatchedGemmLoadMXSA:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s89, s[sgprStrideMXSAK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s88, s[sgprStrideMXSAK], s[sgprWorkGroup2] // Stride*WG
s_add_u32 s90, s90, s88                            // accum wg term to tilestart
s_addc_u32 s91, s91, s89                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSA+0], s[sgprAddressMXSA+0], s90 // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSA+1], s[sgprAddressMXSA+1], s91 // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadMXSA_End:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdMXSA+3], Srd127_96              // Set bits 127_96 in SRD

/* global read addresses: addresses b */
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s91, s[sgprWorkGroup1], 96            // WorkGroup[01] * roundup(MT/1)
s_mul_i32 s90, s[sgprWorkGroup1], 96               // WorkGroup[01] * roundup(MT/1)
s_sub_u32 s88, s[sgprSizeJ], s90                   // numToEnd = size - WG*MT
s_min_u32 s88, s88, 96                             // min (numBlkToEnd, roundup(MT/1))
s_sub_u32 s88, s88, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s89, s88, s[sgprStrideB1J]            // numLine * stride
s_mul_i32 s88, s88, s[sgprStrideB1J]               // numLine * stride
s_add_u32 s88, s88, 256                            // + DepthU (one K step)
s_lshl_b32 s[sgprSrdB+2], s88, 0                   // buffer_load limit for B (tile-boundary, avoids 32-bit overflow) (multiple bpe)
s_mul_hi_u32 s91, s90, s[sgprStrideB1J]            // tlu=0, scaled tile-offset by stride
s_mul_i32 s90, s90, s[sgprStrideB1J]               // tlu=0, scaled tile-offset by stride
s_mul_i32 s88, s[sgprStreamKLocalStart], 256       // StreamK tile start offset
s_mul_hi_u32 s89, s88, constStrideBL               // StreamK tile start offset
s_mul_i32 s88, s88, constStrideBL                  // StreamK tile start offset
s_add_u32 s90, s90, s88                            // accum GsuOffset term to tilestart
s_addc_u32 s91, s91, s89                           // accum GsuOffset term to tilestart
s_and_b32 s56, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s56, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadB
s_mul_i32 s88, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadB_End
s_add_u32 s88, s88, s[sgprAddressB+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s89, s[sgprAddressB+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdB:sgprSrdB+1], s[88:89], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[88:89], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xe0 // Load batchOffsetB from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdB+0], s[sgprSrdB+0], s88        // Add batch offset to B address (low)
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], s89       // Add batch offset to B address (high)
s_sub_u32 s[sgprSrdB+0], s[sgprSrdB+0], 0          // pre-pad to make room for possible pointer shift
s_subb_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // pre-pad to make room for possible pointer shift
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdB+0], s90, s[sgprSrdB+0]        // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdB+1], s91, s[sgprSrdB+1]       // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadB_End
label_StridedBatchedGemmLoadB:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s89, s[sgprStrideBK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s88, s[sgprStrideBK], s[sgprWorkGroup2]  // Stride*WG
s_add_u32 s90, s90, s88                            // accum wg term to tilestart
s_addc_u32 s91, s91, s89                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdB+0], s[sgprAddressB+0], s90    // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdB+1], s[sgprAddressB+1], s91   // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadB_End:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdB+3], Srd127_96                 // Set bits 127_96 in SRD

/* global read addresses: addresses mxsb */
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s91, s[sgprWorkGroup1], 3             // WorkGroup[01] * roundup(MT/32)
s_mul_i32 s90, s[sgprWorkGroup1], 3                // WorkGroup[01] * roundup(MT/32)
s_add_u32 s88, s[sgprSizeJ], 31                    // size + 32 - 1
s_lshr_b32 s88, s88, 5                             // roundup(size/32)
s_sub_u32 s88, s88, s90                            // numBlkToEnd = roundUp(size/32) - tileStart_blk
s_min_u32 s88, s88, 3                              // min (numBlkToEnd, roundup(MT/32))
s_sub_u32 s88, s88, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s89, s88, s[sgprStrideMXSB1J]         // numLine * stride
s_mul_i32 s88, s88, s[sgprStrideMXSB1J]            // numLine * stride
s_add_u32 s[sgprSrdMXSB+2], s88, 256               // buffer_load limit for MXSB
s_mul_hi_u32 s91, s90, s[sgprStrideMXSB1J]         // tlu=0, scaled tile-offset by stride
s_mul_i32 s90, s90, s[sgprStrideMXSB1J]            // tlu=0, scaled tile-offset by stride
s_mul_i32 s88, s[sgprStreamKLocalStart], 256       // StreamK tile start offset
s_mul_hi_u32 s89, s88, 1                           // StreamK tile start offset
s_mul_i32 s88, s88, 1                              // StreamK tile start offset
s_add_u32 s90, s90, s88                            // accum GsuOffset term to tilestart
s_addc_u32 s91, s91, s89                           // accum GsuOffset term to tilestart
s_and_b32 s56, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s56, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadMXSB
s_mul_i32 s88, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadMXSB_End
s_add_u32 s88, s88, s[sgprAddressMXSB+0]           // Offsetting to the location [Lower half of address]
s_addc_u32 s89, s[sgprAddressMXSB+1], 0            // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdMXSB:sgprSrdMXSB+1], s[88:89], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[88:89], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xe0 // Load batchOffsetMXSB from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdMXSB+0], s[sgprSrdMXSB+0], s88  // Add batch offset to MXSB address (low)
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], s89 // Add batch offset to MXSB address (high)
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSB+0], s90, s[sgprSrdMXSB+0]  // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSB+1], s91, s[sgprSrdMXSB+1] // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadMXSB_End
label_StridedBatchedGemmLoadMXSB:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s89, s[sgprStrideMXSBK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s88, s[sgprStrideMXSBK], s[sgprWorkGroup2] // Stride*WG
s_add_u32 s90, s90, s88                            // accum wg term to tilestart
s_addc_u32 s91, s91, s89                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSB+0], s[sgprAddressMXSB+0], s90 // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSB+1], s[sgprAddressMXSB+1], s91 // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadMXSB_End:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdMXSB+3], Srd127_96              // Set bits 127_96 in SRD
/* TileInfo(tc=A, geometry=ABTilePair, mmaTileShape=[16, 128], localMMATileGrid=[2, 2], localSubtileGrid=[2, 2]) */
/* TileInfo(tc=B, geometry=ABTilePair, mmaTileShape=[16, 128], localMMATileGrid=[6, 2], localSubtileGrid=[6, 2]) */
/* TileInfo(tc=MXSA, geometry=MXScaleTilePair, mmaTileShape=[16, 4], localMMATileGrid=[2, 2], localSubtileGrid=[1, 1]) */
/* TileInfo(tc=MXSB, geometry=MXScaleTilePair, mmaTileShape=[16, 4], localMMATileGrid=[6, 2], localSubtileGrid=[1, 1]) */
/* TileInfo(tc=D, geometry=CDTile_1x1, mmaTileShape=[16, 16], localMMATileGrid=[2, 6], localSubtileGrid=[2.0, 6.0]) */
// Allocating v[1, 2] for A GR
// Allocating v[3, 5] for A LR
// Allocating v[4, 6] for A LR Swap
// Allocating v[7] for B GR
// Allocating v[8, 10] for B LR
// Allocating v[9, 11] for B LR Swap
// Allocating v[12] for MXSA GR
// Allocating v[13] for MXSA LR
// Allocating v[14] for MXSA LR Swap
// Allocating v[15] for MXSB GR
// Allocating v[16] for MXSB LR
// Allocating v[17] for MXSB LR Swap
/* GR Offset Calculation for Subtile Based Tiling */
v_lshrrev_b32 v23, 0x6, v[vgprSerial]              // Wave Id
v_and_b32 v24, v[vgprSerial], 63
v_and_b32 v18, v[vgprSerial], 7                    // get col_id in wave for 16B load
v_lshrrev_b32 v20, 0x3, v24                        // row id within wave
/* Swizzling */
v_lshrrev_b32 v25, 0x3, v24                        // row id within wave
v_lshrrev_b32 v25, 0x1, v25                        // lds row id
v_and_b32 v26, v25, 0x1                            // swap_bit = ldsRowId & 1
v_lshlrev_b32 v26, 0x2, v26                        // swap_bit * 4
v_xor_b32 v18, v18, v26                            // FP8 step1: block-swap colIdA
v_mov_b32 v19, v18                                 // colIdB = colIdA
v_and_b32 v26, v23, 0x1                            // wave_half = waveId & 1
v_lshlrev_b32 v26, 0x1, v26                        // rotation = wave_half * 2
v_and_b32 v27, v19, 0x4                            // FP8 step2: block_bit = colId & 4
v_and_b32 v19, v19, 0x3                            // K_group = colId & 3
v_add_u32 v19, v19, v26                            // K_group + rotation
v_and_b32 v19, v19, 0x3                            // (K_group+rotation) % 4
v_add_u32 v19, v19, v27                            // K_group_rot + block_bit
s_mov_b32 s59, 32                                  // A: row offset
v_mov_b32 v25, 0                                   // A: one wave per partition
v_mov_b32 v26, v23                                 // A: partition = waveId
v_lshlrev_b32 v25, 0x3, v25                        // A: local row offset
v_mul_lo_u32 v26, s59, v26                         // A: wave row offset
v_add_u32 v21, v25, v26                            // A: row offset
s_mov_b32 s59, 96                                  // B: row offset
v_and_b32 v25, 0x3, v23                            // B: waveId % 4
v_lshrrev_b32 v26, 0x2, v23                        // B: waveId / 4
v_lshlrev_b32 v25, 0x3, v25                        // B: local row offset
v_mul_lo_u32 v26, s59, v26                         // B: wave row offset
v_add_u32 v22, v25, v26                            // B: row offset
v_add_u32 v21, v20, v21                            // A: row offset
v_lshlrev_b32 v26, 0x4, v18                        // scale col_id by load_width
v_mul_lo_u32 v25, s[sgprStrideA0I], v21            // A: rowId * stride
v_lshlrev_b32 v25, 0x3, v25                        // A: rowId*stride*bpe
v_lshrrev_b32 v25, 0x3, v25                        // to bytes
v_add_u32 v1, v26, v25                             // A: GR row_offset
v_add_u32 v21, 8, v21                              // A: advance row for GR offset 1
v_and_b32 v26, v18, 0x4                            // A: block_bit = colId & 4
v_and_b32 v25, v18, 0x3                            // A: K_group = colId & 3
v_add_u32 v25, v25, 0x2                            // A: K_group + 2
v_and_b32 v25, v25, 0x3                            // A: (K_group+2) % 4
v_add_u32 v25, v25, v26                            // A: K_group_rot + block_bit
v_lshlrev_b32 v27, 0x4, v25                        // scale col_id by load_width
v_mul_lo_u32 v26, s[sgprStrideA0I], v21            // A: rowId * stride
v_lshlrev_b32 v26, 0x3, v26                        // A: rowId*stride*bpe
v_lshrrev_b32 v26, 0x3, v26                        // to bytes
v_add_u32 v2, v27, v26                             // A: GR row_offset
v_add_u32 v22, v20, v22                            // B: row offset
v_lshlrev_b32 v26, 0x4, v19                        // scale col_id by load_width
v_mul_lo_u32 v25, s[sgprStrideB1J], v22            // B: rowId * stride
v_lshlrev_b32 v25, 0x3, v25                        // B: rowId*stride*bpe
v_lshrrev_b32 v25, 0x3, v25                        // to bytes
v_add_u32 v7, v26, v25                             // B: GR row_offset
s_mul_i32 s56, 0x10, s[sgprStrideA0I]              // A: 16 rows offset, stride 16, 1
s_mul_i32 s57, 0x20, s[sgprStrideB1J]              // B: 32 rows offset, stride 32, 1
s_mul_i32 s58, 0x40, s[sgprStrideB1J]              // B: 32 rows offset, stride 32, 2
/* LR Offset Calculation for Subtile Based Tiling */
v_and_b32 v18, v[vgprSerial], 15                   // lane16 = laneId % 16
v_and_b32 v19, v[vgprSerial], 63                   // laneId
v_lshrrev_b32 v19, 0x4, v19                        // lane16Group = laneId // 16
v_lshrrev_b32 v20, 0x3, v18                        // lane16 >> 3 (1 if M-row >= 8)
v_lshlrev_b32 v20, 0x1, v20                        // rotation = 2 * (lane16 >> 3)
v_add_u32 v22, v19, v20                            // lane16Group + rotation
v_and_b32 v22, v22, 0x3                            // finalColId = (lane16Group + rotation) % 4
v_lshrrev_b32 v20, 0x1, v18                        // lane16 >> 1
v_and_b32 v20, v20, 0x1                            // swap_bit
v_lshlrev_b32 v20, 0x2, v20                        // swap_val = swap_bit * 4
v_add_u32 v22, v22, v20                            // colOffset_0 = finalColId + swap_val
v_xor_b32 v23, v22, 0x4                            // colOffset_1 = colOffset_0 ^ 4
v_lshlrev_b32 v21, 0x7, v18                        // rowOffset = lane16 * 128
v_lshlrev_b32 v3, 0x4, v22                         // A: col0 * 16
v_add_u32 v3, v3, v21                              // A: offset[0]
v_lshlrev_b32 v5, 0x4, v23                         // A: col1 * 16
v_add_u32 v5, v5, v21                              // A: offset[1]
v_lshlrev_b32 v8, 0x4, v22                         // B: col0 * 16
v_add_u32 v8, v8, v21                              // B: offset[0]
v_lshlrev_b32 v10, 0x4, v23                        // B: col1 * 16
v_add_u32 v10, v10, v21                            // B: offset[1]
v_lshrrev_b32 v18, 0x6, v[vgprSerial]              // waveId
s_mov_b32 s59, 0x1000                              // A: interleave stride
v_mul_lo_u32 v18, s59, v18
v_add_u32 v3, v3, v18                              // A: wave partition LR offset
v_add_u32 v5, v5, v18                              // A: wave partition LR offset
s_mov_b32 s59, 32768                               // ldsStartOffsetB
v_add_u32 v8, s59, v8                              // B matrix offset in LDS
v_add_u32 v10, s59, v10                            // B matrix offset in LDS
s_mov_b32 s59, 65536                               // Store Total Lds Size for one buffer
v_add_u32 v4, v3, s59
v_xor_b32 v4, v3, v4
v_add_u32 v6, v5, s59
v_xor_b32 v6, v5, v6
v_add_u32 v9, v8, s59
v_xor_b32 v9, v8, v9
v_add_u32 v11, v10, s59
v_xor_b32 v11, v10, v11
// Computing GR Offset for MXSA
v_lshrrev_b32 v18, 0x4, v[vgprSerial]              // MXSA: groupId = serial / 16, threadId = serial % 16
v_and_b32 v12, 0xf, v[vgprSerial]                  // MXSA: groupId = serial / 16, threadId = serial % 16
s_lshl_b32 s59, s[sgprScaleGroupSpanMXSA], 0       // *= bpe (1)
v_mul_lo_u32 v18, s59, v18                         // Apply scaleMXSA stride to each group
v_lshlrev_b32 v12, 0x4, v12                        // Scale by load width for each thread in group
v_add_u32 v12, v12, v18                            // Final offset calc
// Computing GR Offset for MXSB
v_lshrrev_b32 v18, 0x4, v[vgprSerial]              // MXSB: groupId = serial / 16, threadId = serial % 16
v_and_b32 v15, 0xf, v[vgprSerial]                  // MXSB: groupId = serial / 16, threadId = serial % 16
s_lshl_b32 s59, s[sgprScaleGroupSpanMXSB], 0       // *= bpe (1)
v_mul_lo_u32 v18, s59, v18                         // Apply scaleMXSB stride to each group
v_lshlrev_b32 v15, 0x4, v15                        // Scale by load width for each thread in group
v_add_u32 v15, v15, v18                            // Final offset calc
/* LR Offset Calculation for Scale Tensors */
v_lshrrev_b32 v18, 0x6, v[vgprSerial]              // scale: waveId
v_and_b32 v19, 3, v18                              // scaleMXSA: waveId % 2
s_mov_b32 s59, 256                                 // scaleMXSA: scale region
v_mul_lo_u32 v13, s59, v19                         // scaleMXSA: partition offset
v_lshrrev_b32 v19, 2, v18                          // scaleMXSB: waveId / numWavesM
s_mov_b32 s59, 768                                 // scaleMXSB: scale region
v_mul_lo_u32 v16, s59, v19                         // scaleMXSB: partition offset
v_and_b32 v18, v[vgprSerial], 63                   // scale: laneId
v_lshlrev_b32 v18, 0x2, v18                        // scale: laneId * 4
v_add_u32 v13, v18, v13                            // scaleA: lrOffset = laneId * 4
v_add_u32 v16, v18, v16                            // scaleB: lrOffset = laneId * 4
s_mov_b32 s59, 0xe000                              // scale: LDS offset for A scale
v_add_u32 v13, v13, s59                            // scaleA: +=LDS offset
s_mov_b32 s59, 0xf000                              // scale: LDS offset for B scale
v_add_u32 v16, v16, s59                            // scaleB: +=LDS offset
s_mov_b32 s59, 65536                               // scale: total LDS size for swap
v_add_u32 v14, v13, s59                            // scaleMXSA: LR swap
v_xor_b32 v14, v13, v14                            // scaleMXSA: LR swap
v_add_u32 v17, v16, s59                            // scaleMXSB: LR swap
v_xor_b32 v17, v16, v17                            // scaleMXSB: LR swap
s_sub_u32 s[sgprLoopCounterL], s[sgprStreamKLocalEnd], s[sgprStreamKLocalStart] // StreamK loop counter = localEnd - localStart
v_cmp_eq_f32 vcc, s[sgprAlpha], 0.0                // s[Alpha] == 0.0f ?
s_cbranch_vccz label_SKAlphaCheck_1                // branch if s[Alpha] != 0
s_mov_b32 s[sgprLoopCounterL], 0                   // Skip iterations
label_SKAlphaCheck_1:
s_and_b32 s89, 255, s[sgprSizesSum+0]              // s89 = s[sgprSizesSum+0] % 256
s_cmp_eq_u32 s89, 0                                // numIterL == 0
s_cselect_b32 s88, 0, 1                            // check if size uses tail loop
s_cmp_eq_u32 s[sgprStreamKLocalEnd], s[sgprItersPerTile] // Check if WG processes final iteration of tile
s_cselect_b32 s88, s88, 0                          // this WG runs tail loop
s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], s88 // Adjust loop counter for tail loop
s_max_i32 s[sgprLoopCounterL], s[sgprLoopCounterL], 0 // Avoid setting negative value to loopCounter
s_mov_b32 s[sgprOrigLoopCounter], s[sgprLoopCounterL] // copy loop counter
// Agprs used for D mma tile 0: [0, 1, 2, 3]
// Agprs used for D mma tile 1: [4, 5, 6, 7]
// Agprs used for D mma tile 2: [8, 9, 10, 11]
// Agprs used for D mma tile 3: [12, 13, 14, 15]
// Agprs used for D mma tile 4: [16, 17, 18, 19]
// Agprs used for D mma tile 5: [20, 21, 22, 23]
// Agprs used for D mma tile 6: [24, 25, 26, 27]
// Agprs used for D mma tile 7: [28, 29, 30, 31]
// Agprs used for D mma tile 8: [32, 33, 34, 35]
// Agprs used for D mma tile 9: [36, 37, 38, 39]
// Agprs used for D mma tile 10: [40, 41, 42, 43]
// Agprs used for D mma tile 11: [44, 45, 46, 47]
s_cmp_eq_u32 s[sgprLoopCounterL], 0                // K < DepthU? skip prefetch GR to initC
s_cbranch_scc1 label_SkipPreloopGR                 // K < DepthU: skip prefetch GR, still run initC
/* PRELOOP start */
/* partition=0 subIterK=0 */
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 1024
buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // grBaseId = 0, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 16256
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 17280
buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 lds // grBaseId = 4, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 2048
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s56 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 3072
buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3], s56 offen offset:0 lds // grBaseId = 2, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 18304
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s56 offen offset:128 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 19328
buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3], s56 offen offset:128 lds // grBaseId = 6, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12160
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], 0 offen offset:128 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], s57 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 16256
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], s57 offen offset:128 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8192
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], s58 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 20352
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], s58 offen offset:128 lds // grBaseId = 5, i= 0
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
buffer_load_dwordx4 v12, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
buffer_load_dwordx4 v15, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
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
v_accvgpr_write acc32, 0                           // initD zero-src v32
v_accvgpr_write acc33, 0                           // initD zero-src v33
v_accvgpr_write acc34, 0                           // initD zero-src v34
v_accvgpr_write acc35, 0                           // initD zero-src v35
v_accvgpr_write acc36, 0                           // initD zero-src v36
v_accvgpr_write acc37, 0                           // initD zero-src v37
v_accvgpr_write acc38, 0                           // initD zero-src v38
v_accvgpr_write acc39, 0                           // initD zero-src v39
v_accvgpr_write acc40, 0                           // initD zero-src v40
v_accvgpr_write acc41, 0                           // initD zero-src v41
v_accvgpr_write acc42, 0                           // initD zero-src v42
v_accvgpr_write acc43, 0                           // initD zero-src v43
v_accvgpr_write acc44, 0                           // initD zero-src v44
v_accvgpr_write acc45, 0                           // initD zero-src v45
v_accvgpr_write acc46, 0                           // initD zero-src v46
v_accvgpr_write acc47, 0                           // initD zero-src v47
s_nop 1                                            // wait for vgpr before matrix inst
v_mfma_i32_32x32x16_i8 acc[0:15], acc[32:33], acc[32:33], 0 // initD: [0:15]
v_mfma_i32_32x32x16_i8 acc[16:31], acc[32:33], acc[32:33], 0 // initD: [16:31]
s_cmp_eq_u32 s[sgprLoopCounterL], 0                // K < DepthU? initC done, run tail only
s_cbranch_scc1 label_SkipToEnd                     // K < DepthU: jump to tail loop
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[20:23], v3 offset:0                 // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[24:27], v5 offset:0                 // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[28:31], v3 offset:2048              // SubtileA[1, 0] subIterK=0 read=0
ds_read_b128 v[32:35], v5 offset:2048              // SubtileA[1, 0] subIterK=0 read=1
ds_read_b128 v[52:55], v8 offset:0                 // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v10 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v8 offset:2048              // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v10 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v8 offset:4096              // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v10 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v8 offset:6144              // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v10 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v8 offset:8192              // SubtileB[4, 0] subIterK=0 read=0
ds_read_b128 v[88:91], v10 offset:8192             // SubtileB[4, 0] subIterK=0 read=1
ds_read_b128 v[92:95], v8 offset:10240             // SubtileB[5, 0] subIterK=0 read=0
ds_read_b128 v[96:99], v10 offset:10240            // SubtileB[5, 0] subIterK=0 read=1
ds_read_b32 v18, v13 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
ds_read_b32 v148, v16 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
ds_read_b32 v149, v16 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
ds_read_b32 v150, v16 offset:512                   // scaleMXSB[group2,K=0]: load 4B from LDS
s_cmp_le_u32 s[sgprLoopCounterL], 1                // LoopCounter LE 1?
s_cbranch_scc1 label_SkipToNLL                     // skip to NLL
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 1024
buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // grBaseId = 0, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 2048
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s56 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 3072
buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3], s56 offen offset:0 lds // grBaseId = 2, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], s57 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8192
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], s58 offen offset:0 lds // grBaseId = 2, i= 0
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
buffer_load_dwordx4 v12, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
buffer_load_dwordx4 v15, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 16256
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 17280
buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 lds // grBaseId = 4, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 18304
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s56 offen offset:128 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 19328
buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3], s56 offen offset:128 lds // grBaseId = 6, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12160
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], 0 offen offset:128 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 16256
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], s57 offen offset:128 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 20352
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], s58 offen offset:128 lds // grBaseId = 5, i= 0
s_cmp_le_u32 s[sgprLoopCounterL], 2                // LoopCounter LE 2?
s_cbranch_scc1 label_SkipToNGLL                    // skip to NGLL
/* PRELOOP end */
/* MAINLOOP */
.align 16
label_LoopBeginL:
/* MAINLOOP_C0 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[52:59], acc[0:3], v18, v148 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(16)                                // Wait GR (per-subIterK): A=4 B=6 SA=1 SB=1
s_barrier                                          // Barrier
ds_read_b128 v[36:39], v3 offset:16384             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[40:43], v5 offset:16384             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[44:47], v3 offset:18432             // SubtileA[1, 1] subIterK=0 read=0
ds_read_b128 v[48:51], v5 offset:18432             // SubtileA[1, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v8 offset:12288           // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v10 offset:12288          // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[108:111], v8 offset:14336           // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[112:115], v10 offset:14336          // SubtileB[1, 1] subIterK=0 read=1
ds_read_b128 v[116:119], v8 offset:16384           // SubtileB[2, 1] subIterK=0 read=0
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[20:27], v[60:67], acc[8:11], v18, v148 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
s_add_u32 s[sgprSrdA], s[sgprSrdA], 256            // A: advance SRD by 256 bytes
ds_read_b128 v[120:123], v10 offset:16384          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[20:27], v[68:75], acc[16:19], v18, v149 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
/* Emit code to swap A GR m0 offsets */
ds_read_b128 v[124:127], v8 offset:18432           // SubtileB[3, 1] subIterK=0 read=0
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[20:27], v[76:83], acc[24:27], v18, v149 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
ds_read_b128 v[128:131], v10 offset:18432          // SubtileB[3, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[84:91], acc[32:35], v18, v150 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,4] += A[0,K=0] * B[4,K=0]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
ds_read_b128 v[132:135], v8 offset:20480           // SubtileB[4, 1] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[20:27], v[92:99], acc[40:43], v18, v150 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,5] += A[0,K=0] * B[5,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 1024
ds_read_b128 v[136:139], v10 offset:20480          // SubtileB[4, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[52:59], acc[4:7], v18, v148 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=0] * B[0,K=0]
buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // grBaseId = 0, i= 1
ds_read_b128 v[140:143], v8 offset:22528           // SubtileB[5, 1] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[28:35], v[60:67], acc[12:15], v18, v148 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=0] * B[1,K=0]
ds_read_b128 v[144:147], v10 offset:22528          // SubtileB[5, 1] subIterK=0 read=1
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 2048
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[28:35], v[68:75], acc[20:23], v18, v149 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=0] * B[2,K=0]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s56 offen offset:0 lds // grBaseId = 2, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[28:35], v[76:83], acc[28:31], v18, v149 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=0] * B[3,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 3072
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[84:91], acc[36:39], v18, v150 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,4] += A[1,K=0] * B[4,K=0]
buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3], s56 offen offset:0 lds // grBaseId = 2, i= 1
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], s57 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8192
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], s58 offen offset:0 lds // grBaseId = 2, i= 0
/* Scale SRD update: MXSA += 256 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
buffer_load_dwordx4 v12, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[28:35], v[92:99], acc[44:47], v18, v150 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,5] += A[1,K=0] * B[5,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[36:43], v[100:107], acc[0:3], v18, v148 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(15)                                // Wait GR (per-subIterK): A=4 B=6 SA=1 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v3, v3, v4
v_xor_b32 v5, v5, v6
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v8, v8, v9
v_xor_b32 v10, v10, v11
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v13, v13, v14
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v16, v16, v17
ds_read_b128 v[20:23], v3 offset:0                 // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[24:27], v5 offset:0                 // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[28:31], v3 offset:2048              // SubtileA[1, 0] subIterK=0 read=0
ds_read_b128 v[32:35], v5 offset:2048              // SubtileA[1, 0] subIterK=0 read=1
ds_read_b128 v[52:55], v8 offset:0                 // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v10 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v8 offset:2048              // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v10 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v8 offset:4096              // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v10 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v8 offset:6144              // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v10 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v8 offset:8192              // SubtileB[4, 0] subIterK=0 read=0
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[108:115], acc[8:11], v18, v148 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b128 v[88:91], v10 offset:8192             // SubtileB[4, 0] subIterK=0 read=1
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[36:43], v[116:123], acc[16:19], v18, v149 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
/* Emit code to swap MXSB GR m0 offsets */
ds_read_b128 v[92:95], v8 offset:10240             // SubtileB[5, 0] subIterK=0 read=0
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[36:43], v[124:131], acc[24:27], v18, v149 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
ds_read_b128 v[96:99], v10 offset:10240            // SubtileB[5, 0] subIterK=0 read=1
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[36:43], v[132:139], acc[32:35], v18, v150 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,4] += A[0,K=1] * B[4,K=1]
buffer_load_dwordx4 v15, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
ds_read_b32 v19, v13 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[140:147], acc[40:43], v18, v150 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,5] += A[0,K=1] * B[5,K=1]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 16256
ds_read_b32 v151, v16 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[44:51], v[100:107], acc[4:7], v18, v148 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=1] * B[0,K=1]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 lds // grBaseId = 4, i= 0
ds_read_b32 v152, v16 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[108:115], acc[12:15], v18, v148 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=1] * B[1,K=1]
ds_read_b32 v153, v16 offset:512                   // scaleMXSB[group2,K=0]: load 4B from LDS
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 17280
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[44:51], v[116:123], acc[20:23], v18, v149 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=1] * B[2,K=1]
buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 lds // grBaseId = 4, i= 1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[44:51], v[124:131], acc[28:31], v18, v149 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=1] * B[3,K=1]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 18304
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[44:51], v[132:139], acc[36:39], v18, v150 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,4] += A[1,K=1] * B[4,K=1]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s56 offen offset:128 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 19328
buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3], s56 offen offset:128 lds // grBaseId = 6, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12160
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], 0 offen offset:128 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 16256
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], s57 offen offset:128 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 20352
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], s58 offen offset:128 lds // grBaseId = 5, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[140:147], acc[44:47], v18, v150 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,5] += A[1,K=1] * B[5,K=1]
/* MAINLOOP_C0 end */
s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], 1 // dec counterL (copy 0)
s_cmp_eq_u32 s[sgprLoopCounterL], 2                // counterL == 2? (copy 0 exit)
s_cbranch_scc1 label_ExitC0                        // copy 0 exit → NGLL_C0
/* MAINLOOP_C1 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[52:59], acc[0:3], v19, v151 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(16)                                // Wait GR (per-subIterK): A=4 B=6 SA=1 SB=1
s_barrier                                          // Barrier
ds_read_b128 v[36:39], v3 offset:16384             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[40:43], v5 offset:16384             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[44:47], v3 offset:18432             // SubtileA[1, 1] subIterK=0 read=0
ds_read_b128 v[48:51], v5 offset:18432             // SubtileA[1, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v8 offset:12288           // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v10 offset:12288          // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[108:111], v8 offset:14336           // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[112:115], v10 offset:14336          // SubtileB[1, 1] subIterK=0 read=1
ds_read_b128 v[116:119], v8 offset:16384           // SubtileB[2, 1] subIterK=0 read=0
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[20:27], v[60:67], acc[8:11], v19, v151 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
s_add_u32 s[sgprSrdA], s[sgprSrdA], 256            // A: advance SRD by 256 bytes
ds_read_b128 v[120:123], v10 offset:16384          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[20:27], v[68:75], acc[16:19], v19, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
/* Emit code to swap A GR m0 offsets */
ds_read_b128 v[124:127], v8 offset:18432           // SubtileB[3, 1] subIterK=0 read=0
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[20:27], v[76:83], acc[24:27], v19, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
ds_read_b128 v[128:131], v10 offset:18432          // SubtileB[3, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[84:91], acc[32:35], v19, v153 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,4] += A[0,K=0] * B[4,K=0]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
ds_read_b128 v[132:135], v8 offset:20480           // SubtileB[4, 1] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[20:27], v[92:99], acc[40:43], v19, v153 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,5] += A[0,K=0] * B[5,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 1024
ds_read_b128 v[136:139], v10 offset:20480          // SubtileB[4, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[52:59], acc[4:7], v19, v151 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=0] * B[0,K=0]
buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // grBaseId = 0, i= 1
ds_read_b128 v[140:143], v8 offset:22528           // SubtileB[5, 1] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[28:35], v[60:67], acc[12:15], v19, v151 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=0] * B[1,K=0]
ds_read_b128 v[144:147], v10 offset:22528          // SubtileB[5, 1] subIterK=0 read=1
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 2048
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[28:35], v[68:75], acc[20:23], v19, v152 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=0] * B[2,K=0]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s56 offen offset:0 lds // grBaseId = 2, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[28:35], v[76:83], acc[28:31], v19, v152 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=0] * B[3,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 3072
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[84:91], acc[36:39], v19, v153 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,4] += A[1,K=0] * B[4,K=0]
buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3], s56 offen offset:0 lds // grBaseId = 2, i= 1
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], s57 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8192
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], s58 offen offset:0 lds // grBaseId = 2, i= 0
/* Scale SRD update: MXSA += 256 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
buffer_load_dwordx4 v12, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[28:35], v[92:99], acc[44:47], v19, v153 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,5] += A[1,K=0] * B[5,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[36:43], v[100:107], acc[0:3], v19, v151 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(15)                                // Wait GR (per-subIterK): A=4 B=6 SA=1 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v3, v3, v4
v_xor_b32 v5, v5, v6
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v8, v8, v9
v_xor_b32 v10, v10, v11
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v13, v13, v14
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v16, v16, v17
ds_read_b128 v[20:23], v3 offset:0                 // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[24:27], v5 offset:0                 // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[28:31], v3 offset:2048              // SubtileA[1, 0] subIterK=0 read=0
ds_read_b128 v[32:35], v5 offset:2048              // SubtileA[1, 0] subIterK=0 read=1
ds_read_b128 v[52:55], v8 offset:0                 // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v10 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v8 offset:2048              // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v10 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v8 offset:4096              // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v10 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v8 offset:6144              // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v10 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v8 offset:8192              // SubtileB[4, 0] subIterK=0 read=0
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[108:115], acc[8:11], v19, v151 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b128 v[88:91], v10 offset:8192             // SubtileB[4, 0] subIterK=0 read=1
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[36:43], v[116:123], acc[16:19], v19, v152 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
/* Emit code to swap MXSB GR m0 offsets */
ds_read_b128 v[92:95], v8 offset:10240             // SubtileB[5, 0] subIterK=0 read=0
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[36:43], v[124:131], acc[24:27], v19, v152 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
ds_read_b128 v[96:99], v10 offset:10240            // SubtileB[5, 0] subIterK=0 read=1
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[36:43], v[132:139], acc[32:35], v19, v153 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,4] += A[0,K=1] * B[4,K=1]
buffer_load_dwordx4 v15, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
ds_read_b32 v18, v13 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[140:147], acc[40:43], v19, v153 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,5] += A[0,K=1] * B[5,K=1]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 16256
ds_read_b32 v148, v16 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[44:51], v[100:107], acc[4:7], v19, v151 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=1] * B[0,K=1]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 lds // grBaseId = 4, i= 0
ds_read_b32 v149, v16 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[108:115], acc[12:15], v19, v151 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=1] * B[1,K=1]
ds_read_b32 v150, v16 offset:512                   // scaleMXSB[group2,K=0]: load 4B from LDS
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 17280
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[44:51], v[116:123], acc[20:23], v19, v152 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=1] * B[2,K=1]
buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 lds // grBaseId = 4, i= 1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[44:51], v[124:131], acc[28:31], v19, v152 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=1] * B[3,K=1]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 18304
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[44:51], v[132:139], acc[36:39], v19, v153 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,4] += A[1,K=1] * B[4,K=1]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s56 offen offset:128 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 19328
buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3], s56 offen offset:128 lds // grBaseId = 6, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12160
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], 0 offen offset:128 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 16256
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], s57 offen offset:128 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 20352
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], s58 offen offset:128 lds // grBaseId = 5, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[140:147], acc[44:47], v19, v153 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,5] += A[1,K=1] * B[5,K=1]
/* MAINLOOP_C1 end */
s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], 1 // dec counterL (copy 1)
s_cmp_eq_u32 s[sgprLoopCounterL], 2                // counterL == 2? (copy 1 exit)
s_cbranch_scc0 label_LoopBeginL                    // restart mainloop
label_SkipMainloop:
label_SkipToNGLL:
/* NGLL_C1 */
/* NGLL_C1 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[52:59], acc[0:3], v18, v148 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[36:39], v3 offset:16384             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[40:43], v5 offset:16384             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[44:47], v3 offset:18432             // SubtileA[1, 1] subIterK=0 read=0
ds_read_b128 v[48:51], v5 offset:18432             // SubtileA[1, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v8 offset:12288           // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v10 offset:12288          // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[108:111], v8 offset:14336           // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[112:115], v10 offset:14336          // SubtileB[1, 1] subIterK=0 read=1
ds_read_b128 v[116:119], v8 offset:16384           // SubtileB[2, 1] subIterK=0 read=0
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[20:27], v[60:67], acc[8:11], v18, v148 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
s_add_u32 s[sgprSrdA], s[sgprSrdA], 256            // A: advance SRD by 256 bytes
ds_read_b128 v[120:123], v10 offset:16384          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[20:27], v[68:75], acc[16:19], v18, v149 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
/* Emit code to swap A GR m0 offsets */
ds_read_b128 v[124:127], v8 offset:18432           // SubtileB[3, 1] subIterK=0 read=0
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[20:27], v[76:83], acc[24:27], v18, v149 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
ds_read_b128 v[128:131], v10 offset:18432          // SubtileB[3, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[84:91], acc[32:35], v18, v150 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,4] += A[0,K=0] * B[4,K=0]
/* Emit code to swap B GR m0 offsets */
ds_read_b128 v[132:135], v8 offset:20480           // SubtileB[4, 1] subIterK=0 read=0
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[20:27], v[92:99], acc[40:43], v18, v150 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,5] += A[0,K=0] * B[5,K=0]
/* Scale SRD update: MXSA += 256 */
ds_read_b128 v[136:139], v10 offset:20480          // SubtileB[4, 1] subIterK=0 read=1
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[52:59], acc[4:7], v18, v148 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=0] * B[0,K=0]
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
ds_read_b128 v[140:143], v8 offset:22528           // SubtileB[5, 1] subIterK=0 read=0
/* Emit code to swap MXSA GR m0 offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[28:35], v[60:67], acc[12:15], v18, v148 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=0] * B[1,K=0]
ds_read_b128 v[144:147], v10 offset:22528          // SubtileB[5, 1] subIterK=0 read=1
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[28:35], v[68:75], acc[20:23], v18, v149 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[28:35], v[76:83], acc[28:31], v18, v149 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[84:91], acc[36:39], v18, v150 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,4] += A[1,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[28:35], v[92:99], acc[44:47], v18, v150 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,5] += A[1,K=0] * B[5,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[36:43], v[100:107], acc[0:3], v18, v148 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v3, v3, v4
v_xor_b32 v5, v5, v6
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v8, v8, v9
v_xor_b32 v10, v10, v11
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v13, v13, v14
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v16, v16, v17
ds_read_b128 v[20:23], v3 offset:0                 // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[24:27], v5 offset:0                 // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[28:31], v3 offset:2048              // SubtileA[1, 0] subIterK=0 read=0
ds_read_b128 v[32:35], v5 offset:2048              // SubtileA[1, 0] subIterK=0 read=1
ds_read_b128 v[52:55], v8 offset:0                 // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v10 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v8 offset:2048              // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v10 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v8 offset:4096              // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v10 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v8 offset:6144              // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v10 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v8 offset:8192              // SubtileB[4, 0] subIterK=0 read=0
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[108:115], acc[8:11], v18, v148 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b128 v[88:91], v10 offset:8192             // SubtileB[4, 0] subIterK=0 read=1
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[36:43], v[116:123], acc[16:19], v18, v149 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
/* Emit code to swap MXSB GR m0 offsets */
ds_read_b128 v[92:95], v8 offset:10240             // SubtileB[5, 0] subIterK=0 read=0
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[36:43], v[124:131], acc[24:27], v18, v149 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
s_barrier                                          // Barrier
ds_read_b128 v[96:99], v10 offset:10240            // SubtileB[5, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[36:43], v[132:139], acc[32:35], v18, v150 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,4] += A[0,K=1] * B[4,K=1]
ds_read_b32 v19, v13 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[140:147], acc[40:43], v18, v150 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,5] += A[0,K=1] * B[5,K=1]
ds_read_b32 v151, v16 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[44:51], v[100:107], acc[4:7], v18, v148 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=1] * B[0,K=1]
ds_read_b32 v152, v16 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[108:115], acc[12:15], v18, v148 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=1] * B[1,K=1]
ds_read_b32 v153, v16 offset:512                   // scaleMXSB[group2,K=0]: load 4B from LDS
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[44:51], v[116:123], acc[20:23], v18, v149 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[44:51], v[124:131], acc[28:31], v18, v149 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[44:51], v[132:139], acc[36:39], v18, v150 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,4] += A[1,K=1] * B[4,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[140:147], acc[44:47], v18, v150 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,5] += A[1,K=1] * B[5,K=1]
/* NGLL_C1 end */
/* NLL_C1 */
/* NLL_C1 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[52:59], acc[0:3], v19, v151 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[36:39], v3 offset:16384             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[40:43], v5 offset:16384             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[44:47], v3 offset:18432             // SubtileA[1, 1] subIterK=0 read=0
ds_read_b128 v[48:51], v5 offset:18432             // SubtileA[1, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v8 offset:12288           // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v10 offset:12288          // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[108:111], v8 offset:14336           // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[112:115], v10 offset:14336          // SubtileB[1, 1] subIterK=0 read=1
ds_read_b128 v[116:119], v8 offset:16384           // SubtileB[2, 1] subIterK=0 read=0
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[20:27], v[60:67], acc[8:11], v19, v151 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
ds_read_b128 v[120:123], v10 offset:16384          // SubtileB[2, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[20:27], v[68:75], acc[16:19], v19, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
ds_read_b128 v[124:127], v8 offset:18432           // SubtileB[3, 1] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[20:27], v[76:83], acc[24:27], v19, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
ds_read_b128 v[128:131], v10 offset:18432          // SubtileB[3, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[84:91], acc[32:35], v19, v153 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,4] += A[0,K=0] * B[4,K=0]
ds_read_b128 v[132:135], v8 offset:20480           // SubtileB[4, 1] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[20:27], v[92:99], acc[40:43], v19, v153 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,5] += A[0,K=0] * B[5,K=0]
ds_read_b128 v[136:139], v10 offset:20480          // SubtileB[4, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[52:59], acc[4:7], v19, v151 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=0] * B[0,K=0]
ds_read_b128 v[140:143], v8 offset:22528           // SubtileB[5, 1] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[28:35], v[60:67], acc[12:15], v19, v151 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=0] * B[1,K=0]
ds_read_b128 v[144:147], v10 offset:22528          // SubtileB[5, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[28:35], v[68:75], acc[20:23], v19, v152 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[28:35], v[76:83], acc[28:31], v19, v152 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[84:91], acc[36:39], v19, v153 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,4] += A[1,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[28:35], v[92:99], acc[44:47], v19, v153 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,5] += A[1,K=0] * B[5,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[36:43], v[100:107], acc[0:3], v19, v151 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[108:115], acc[8:11], v19, v151 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[36:43], v[116:123], acc[16:19], v19, v152 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[36:43], v[124:131], acc[24:27], v19, v152 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[36:43], v[132:139], acc[32:35], v19, v153 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,4] += A[0,K=1] * B[4,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[140:147], acc[40:43], v19, v153 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,5] += A[0,K=1] * B[5,K=1]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[44:51], v[100:107], acc[4:7], v19, v151 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=1] * B[0,K=1]
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v3, v3, v4
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[108:115], acc[12:15], v19, v151 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=1] * B[1,K=1]
v_xor_b32 v5, v5, v6
/* Emit code to swap B LR vgpr offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[44:51], v[116:123], acc[20:23], v19, v152 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=1] * B[2,K=1]
v_xor_b32 v8, v8, v9
v_xor_b32 v10, v10, v11
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[44:51], v[124:131], acc[28:31], v19, v152 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=1] * B[3,K=1]
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v13, v13, v14
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[44:51], v[132:139], acc[36:39], v19, v153 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,4] += A[1,K=1] * B[4,K=1]
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v16, v16, v17
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[140:147], acc[44:47], v19, v153 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,5] += A[1,K=1] * B[5,K=1]
/* NLL_C1 end */
s_branch label_SkipToEnd                           // skip other exit paths
label_ExitC0:
/* NGLL_C0 */
/* NGLL_C0 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[52:59], acc[0:3], v19, v151 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[36:39], v3 offset:16384             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[40:43], v5 offset:16384             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[44:47], v3 offset:18432             // SubtileA[1, 1] subIterK=0 read=0
ds_read_b128 v[48:51], v5 offset:18432             // SubtileA[1, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v8 offset:12288           // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v10 offset:12288          // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[108:111], v8 offset:14336           // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[112:115], v10 offset:14336          // SubtileB[1, 1] subIterK=0 read=1
ds_read_b128 v[116:119], v8 offset:16384           // SubtileB[2, 1] subIterK=0 read=0
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[20:27], v[60:67], acc[8:11], v19, v151 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
s_add_u32 s[sgprSrdA], s[sgprSrdA], 256            // A: advance SRD by 256 bytes
ds_read_b128 v[120:123], v10 offset:16384          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[20:27], v[68:75], acc[16:19], v19, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
/* Emit code to swap A GR m0 offsets */
ds_read_b128 v[124:127], v8 offset:18432           // SubtileB[3, 1] subIterK=0 read=0
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[20:27], v[76:83], acc[24:27], v19, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
ds_read_b128 v[128:131], v10 offset:18432          // SubtileB[3, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[84:91], acc[32:35], v19, v153 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,4] += A[0,K=0] * B[4,K=0]
/* Emit code to swap B GR m0 offsets */
ds_read_b128 v[132:135], v8 offset:20480           // SubtileB[4, 1] subIterK=0 read=0
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[20:27], v[92:99], acc[40:43], v19, v153 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,5] += A[0,K=0] * B[5,K=0]
/* Scale SRD update: MXSA += 256 */
ds_read_b128 v[136:139], v10 offset:20480          // SubtileB[4, 1] subIterK=0 read=1
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[52:59], acc[4:7], v19, v151 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=0] * B[0,K=0]
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
ds_read_b128 v[140:143], v8 offset:22528           // SubtileB[5, 1] subIterK=0 read=0
/* Emit code to swap MXSA GR m0 offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[28:35], v[60:67], acc[12:15], v19, v151 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=0] * B[1,K=0]
ds_read_b128 v[144:147], v10 offset:22528          // SubtileB[5, 1] subIterK=0 read=1
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[28:35], v[68:75], acc[20:23], v19, v152 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[28:35], v[76:83], acc[28:31], v19, v152 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[84:91], acc[36:39], v19, v153 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,4] += A[1,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[28:35], v[92:99], acc[44:47], v19, v153 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,5] += A[1,K=0] * B[5,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[36:43], v[100:107], acc[0:3], v19, v151 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v3, v3, v4
v_xor_b32 v5, v5, v6
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v8, v8, v9
v_xor_b32 v10, v10, v11
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v13, v13, v14
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v16, v16, v17
ds_read_b128 v[20:23], v3 offset:0                 // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[24:27], v5 offset:0                 // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[28:31], v3 offset:2048              // SubtileA[1, 0] subIterK=0 read=0
ds_read_b128 v[32:35], v5 offset:2048              // SubtileA[1, 0] subIterK=0 read=1
ds_read_b128 v[52:55], v8 offset:0                 // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v10 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v8 offset:2048              // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v10 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v8 offset:4096              // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v10 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v8 offset:6144              // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v10 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v8 offset:8192              // SubtileB[4, 0] subIterK=0 read=0
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[108:115], acc[8:11], v19, v151 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b128 v[88:91], v10 offset:8192             // SubtileB[4, 0] subIterK=0 read=1
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[36:43], v[116:123], acc[16:19], v19, v152 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
/* Emit code to swap MXSB GR m0 offsets */
ds_read_b128 v[92:95], v8 offset:10240             // SubtileB[5, 0] subIterK=0 read=0
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[36:43], v[124:131], acc[24:27], v19, v152 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
s_barrier                                          // Barrier
ds_read_b128 v[96:99], v10 offset:10240            // SubtileB[5, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[36:43], v[132:139], acc[32:35], v19, v153 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,4] += A[0,K=1] * B[4,K=1]
ds_read_b32 v18, v13 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[140:147], acc[40:43], v19, v153 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,5] += A[0,K=1] * B[5,K=1]
ds_read_b32 v148, v16 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[44:51], v[100:107], acc[4:7], v19, v151 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=1] * B[0,K=1]
ds_read_b32 v149, v16 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[108:115], acc[12:15], v19, v151 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=1] * B[1,K=1]
ds_read_b32 v150, v16 offset:512                   // scaleMXSB[group2,K=0]: load 4B from LDS
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[44:51], v[116:123], acc[20:23], v19, v152 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[44:51], v[124:131], acc[28:31], v19, v152 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[44:51], v[132:139], acc[36:39], v19, v153 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,4] += A[1,K=1] * B[4,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[140:147], acc[44:47], v19, v153 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,5] += A[1,K=1] * B[5,K=1]
/* NGLL_C0 end */
label_SkipToNLL:
/* NLL_C0 */
/* NLL_C0 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[52:59], acc[0:3], v18, v148 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
ds_read_b128 v[36:39], v3 offset:16384             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[40:43], v5 offset:16384             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[44:47], v3 offset:18432             // SubtileA[1, 1] subIterK=0 read=0
ds_read_b128 v[48:51], v5 offset:18432             // SubtileA[1, 1] subIterK=0 read=1
ds_read_b128 v[100:103], v8 offset:12288           // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[104:107], v10 offset:12288          // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[108:111], v8 offset:14336           // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[112:115], v10 offset:14336          // SubtileB[1, 1] subIterK=0 read=1
ds_read_b128 v[116:119], v8 offset:16384           // SubtileB[2, 1] subIterK=0 read=0
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[20:27], v[60:67], acc[8:11], v18, v148 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
ds_read_b128 v[120:123], v10 offset:16384          // SubtileB[2, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[20:27], v[68:75], acc[16:19], v18, v149 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
ds_read_b128 v[124:127], v8 offset:18432           // SubtileB[3, 1] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[20:27], v[76:83], acc[24:27], v18, v149 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
ds_read_b128 v[128:131], v10 offset:18432          // SubtileB[3, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[84:91], acc[32:35], v18, v150 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,4] += A[0,K=0] * B[4,K=0]
ds_read_b128 v[132:135], v8 offset:20480           // SubtileB[4, 1] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[20:27], v[92:99], acc[40:43], v18, v150 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,5] += A[0,K=0] * B[5,K=0]
ds_read_b128 v[136:139], v10 offset:20480          // SubtileB[4, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[52:59], acc[4:7], v18, v148 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=0] * B[0,K=0]
ds_read_b128 v[140:143], v8 offset:22528           // SubtileB[5, 1] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[28:35], v[60:67], acc[12:15], v18, v148 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=0] * B[1,K=0]
ds_read_b128 v[144:147], v10 offset:22528          // SubtileB[5, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[28:35], v[68:75], acc[20:23], v18, v149 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[28:35], v[76:83], acc[28:31], v18, v149 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[84:91], acc[36:39], v18, v150 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,4] += A[1,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[28:35], v[92:99], acc[44:47], v18, v150 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,5] += A[1,K=0] * B[5,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[36:43], v[100:107], acc[0:3], v18, v148 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[108:115], acc[8:11], v18, v148 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[36:43], v[116:123], acc[16:19], v18, v149 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[36:43], v[124:131], acc[24:27], v18, v149 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[36:43], v[132:139], acc[32:35], v18, v150 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,4] += A[0,K=1] * B[4,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[140:147], acc[40:43], v18, v150 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,5] += A[0,K=1] * B[5,K=1]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[44:51], v[100:107], acc[4:7], v18, v148 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=1] * B[0,K=1]
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v3, v3, v4
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[108:115], acc[12:15], v18, v148 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=1] * B[1,K=1]
v_xor_b32 v5, v5, v6
/* Emit code to swap B LR vgpr offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[44:51], v[116:123], acc[20:23], v18, v149 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=1] * B[2,K=1]
v_xor_b32 v8, v8, v9
v_xor_b32 v10, v10, v11
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[44:51], v[124:131], acc[28:31], v18, v149 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=1] * B[3,K=1]
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v13, v13, v14
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[44:51], v[132:139], acc[36:39], v18, v150 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,4] += A[1,K=1] * B[4,K=1]
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v16, v16, v17
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[140:147], acc[44:47], v18, v150 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,5] += A[1,K=1] * B[5,K=1]
/* NLL_C0 end */
label_SkipToEnd:

// numIterL = LOCAL_SPLITU * min(sizeL % LOCAL_DEPTHU, DEPTHU / LOCAL_SPLITU)
s_and_b32 s[sgprLoopCounterL], 255, s[sgprSizesSum+0] // s[sgprLoopCounterL] = s[sgprSizesSum+0] % 256
s_cmp_lt_u32 s[sgprStreamKLocalEnd], s[sgprItersPerTile] // Check if WG processes final iteration of tile
s_cmov_b32 s[sgprLoopCounterL], 0                  // This WG not completing tile
s_cmp_eq_u32 s[sgprLoopCounterL], 0                // numIterL == 0
s_mov_b32 s[sgprOrigLoopCounter], 0                // repurpose to count each localRead increment
s_cbranch_scc1 label_SkipTailLoopL                 // skip to end of tail loop b/c numIter==0

/* Tighten Srd{A,B}+2 for tail loop: -= (DepthU - roundUp(K_rem,1)) * bpe (* K-row stride when TLU=1) */
s_sub_u32 s88, 256, s[sgprLoopCounterL]            // delta_K = DepthU - K_rem
s_lshl_b32 s89, s88, 0                             // delta_bytes (multiple bpe)
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], s89        // SrdA+2 -= delta_bytes (tail-loop tight)
s_lshl_b32 s89, s88, 0                             // delta_bytes (multiple bpe)
s_sub_u32 s[sgprSrdB+2], s[sgprSrdB+2], s89        // SrdB+2 -= delta_bytes (tail-loop tight)
/* TAILLOOP */
v_and_b32 v86, 63, v[vgprSerial]                   // tail_kReg = Serial & 63 (Serial % 64)
v_lshrrev_b32 v86, 4, v86                          // tail_kReg >>= 4 (tail_kReg / 16)
v_lshlrev_b32 v87, 5, v86                          // laneK_0 = tail_kReg << 5 (tail_kReg * 32)
v_sub_i32 v88, s[sgprLoopCounterL], v87            // diff = rem - laneK_0 (shared across all subIterK)
/* TAILLOOP start */
/* partition=0 subIterK=0 */
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 1024
buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // grBaseId = 0, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 16256
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 17280
buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3], 0 offen offset:128 lds // grBaseId = 4, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 2048
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s56 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 3072
buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3], s56 offen offset:0 lds // grBaseId = 2, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 18304
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s56 offen offset:128 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 19328
buffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3], s56 offen offset:128 lds // grBaseId = 6, i= 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12160
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], 0 offen offset:128 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], s57 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 16256
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], s57 offen offset:128 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8192
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], s58 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 20352
buffer_load_dwordx4 v7, s[sgprSrdB:sgprSrdB+3], s58 offen offset:128 lds // grBaseId = 5, i= 0
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
buffer_load_dwordx4 v12, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
buffer_load_dwordx4 v15, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* partition=0 subIterK=1 */
ds_read_b128 v[20:23], v3 offset:0                 // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[24:27], v5 offset:0                 // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[28:31], v3 offset:2048              // SubtileA[1, 0] subIterK=0 read=0
ds_read_b128 v[32:35], v5 offset:2048              // SubtileA[1, 0] subIterK=0 read=1
ds_read_b128 v[36:39], v8 offset:0                 // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[40:43], v10 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[44:47], v8 offset:2048              // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[48:51], v10 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[52:55], v8 offset:4096              // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v10 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v8 offset:6144              // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v10 offset:6144             // SubtileB[3, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v8 offset:8192              // SubtileB[4, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v10 offset:8192             // SubtileB[4, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v8 offset:10240             // SubtileB[5, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v10 offset:10240            // SubtileB[5, 0] subIterK=0 read=1
ds_read_b32 v18, v13 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
ds_read_b32 v19, v16 offset:0                      // scaleMXSB[group0,K=0]: load 4B from LDS
ds_read_b32 v84, v16 offset:256                    // scaleMXSB[group1,K=0]: load 4B from LDS
ds_read_b32 v85, v16 offset:512                    // scaleMXSB[group2,K=0]: load 4B from LDS
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_cmp_lt_i32 s[74:75], v88, 1                      // mask: diff < 1 (laneK_0 >= rem)
v_cndmask_b32 v86, -1, 0, s[74:75]                 // mask = (diff < 1) ? 0 : -1
v_and_b32 v18, v18, v86                            // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v19, v19, v86                            // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v84, v84, v86                            // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v85, v85, v86                            // mask scale vgpr (reuse A/B mask, subIterK=0)
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[36:43], acc[0:3], v18, v19 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[20:27], v[44:51], acc[8:11], v18, v19 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[20:27], v[52:59], acc[16:19], v18, v84 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[20:27], v[60:67], acc[24:27], v18, v84 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[68:75], acc[32:35], v18, v85 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,4] += A[0,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[20:27], v[76:83], acc[40:43], v18, v85 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,5] += A[0,K=0] * B[5,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[36:43], acc[4:7], v18, v19 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[28:35], v[44:51], acc[12:15], v18, v19 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[28:35], v[52:59], acc[20:23], v18, v84 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[28:35], v[60:67], acc[28:31], v18, v84 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[68:75], acc[36:39], v18, v85 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,4] += A[1,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[28:35], v[76:83], acc[44:47], v18, v85 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,5] += A[1,K=0] * B[5,K=0]
s_mov_b32 s59, 0x80                                // stage literal 128 (non-inline) for cmp src1
s_cmp_le_u32 s[sgprLoopCounterL], s59              // LoopCounter LE 128?
s_cbranch_scc1 label_SkipTailLoopL                 // early-exit tail after subIterK=0 (no valid K left)
/* partition=0 subIterK=2 */
ds_read_b128 v[20:23], v3 offset:16384             // SubtileA[0, 1] subIterK=0 read=0
ds_read_b128 v[24:27], v5 offset:16384             // SubtileA[0, 1] subIterK=0 read=1
ds_read_b128 v[28:31], v3 offset:18432             // SubtileA[1, 1] subIterK=0 read=0
ds_read_b128 v[32:35], v5 offset:18432             // SubtileA[1, 1] subIterK=0 read=1
ds_read_b128 v[36:39], v8 offset:12288             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[40:43], v10 offset:12288            // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[44:47], v8 offset:14336             // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[48:51], v10 offset:14336            // SubtileB[1, 1] subIterK=0 read=1
ds_read_b128 v[52:55], v8 offset:16384             // SubtileB[2, 1] subIterK=0 read=0
ds_read_b128 v[56:59], v10 offset:16384            // SubtileB[2, 1] subIterK=0 read=1
ds_read_b128 v[60:63], v8 offset:18432             // SubtileB[3, 1] subIterK=0 read=0
ds_read_b128 v[64:67], v10 offset:18432            // SubtileB[3, 1] subIterK=0 read=1
ds_read_b128 v[68:71], v8 offset:20480             // SubtileB[4, 1] subIterK=0 read=0
ds_read_b128 v[72:75], v10 offset:20480            // SubtileB[4, 1] subIterK=0 read=1
ds_read_b128 v[76:79], v8 offset:22528             // SubtileB[5, 1] subIterK=0 read=0
ds_read_b128 v[80:83], v10 offset:22528            // SubtileB[5, 1] subIterK=0 read=1
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
s_mov_b32 s59, 0x81                                // stage literal 129 (non-inline)
v_cmp_lt_i32 s[74:75], v88, s59                    // mask: diff < 129 (laneK_1 >= rem)
v_cndmask_b32 v86, -1, 0, s[74:75]                 // mask = (diff < 129) ? 0 : -1
v_and_b32 v18, v18, v86                            // mask scale vgpr (reuse A/B mask, subIterK=1)
v_and_b32 v19, v19, v86                            // mask scale vgpr (reuse A/B mask, subIterK=1)
v_and_b32 v84, v84, v86                            // mask scale vgpr (reuse A/B mask, subIterK=1)
v_and_b32 v85, v85, v86                            // mask scale vgpr (reuse A/B mask, subIterK=1)
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[36:43], acc[0:3], v18, v19 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[20:27], v[44:51], acc[8:11], v18, v19 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[20:27], v[52:59], acc[16:19], v18, v84 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[20:27], v[60:67], acc[24:27], v18, v84 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[68:75], acc[32:35], v18, v85 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,4] += A[0,K=1] * B[4,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[20:27], v[76:83], acc[40:43], v18, v85 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,5] += A[0,K=1] * B[5,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[36:43], acc[4:7], v18, v19 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[28:35], v[44:51], acc[12:15], v18, v19 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[28:35], v[52:59], acc[20:23], v18, v84 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[28:35], v[60:67], acc[28:31], v18, v84 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[68:75], acc[36:39], v18, v85 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,4] += A[1,K=1] * B[4,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[28:35], v[76:83], acc[44:47], v18, v85 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,5] += A[1,K=1] * B[5,K=1]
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
.set sgprSubtileMGuard, 60
.set sgprSubtileNGuard, 61
/*  ===============================================================  */
/*  =================== Start of post-loop code ===================  */
/*  ===============================================================  */
/* ValuC range: [4-52),  */
.set vgprValuC, 4
label_Summation_End_6:
.set sgprLoopCounterL, UNDEF
.set sgprOrigLoopCounter, UNDEF
.set sgprSrdA, UNDEF
.set sgprSrdB, UNDEF
.set sgprSrdMXSA, UNDEF
.set sgprSrdMXSB, UNDEF
/* load store sgprs */
.set sgprAddressScaleA, 76
.set sgprAddressScaleB, 78
.set sgprAddressScaleAlphaVec, 80
.set sgprAddressBias, 82
.set sgprBiasType, 84
.set sgprBiasStride, 85
/* Check if custom structure pointer is null */
s_and_b32 s8, s[sgprArgType], 0xff                 // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s8, 2                                 // ArgType == 2 ?
s_cbranch_scc1 label_LoadExternalEpilogueStruct    // branch if ArgType == 2
s_load_dwordx8 s[76:83], s[sgprKernArgAddress:sgprKernArgAddress+1], 160 // 160
s_load_dwordx2 s[84:85], s[sgprKernArgAddress:sgprKernArgAddress+1], 192 // 192
s_branch label_LoadExternalEpilogueStructEnd
label_LoadExternalEpilogueStruct:
s_load_dwordx4 s[76:79], s[sgprKernArgAddress:sgprKernArgAddress+1], 184 // 184
s_load_dwordx4 s[80:83], s[sgprKernArgAddress:sgprKernArgAddress+1], 216 // 216
s_load_dwordx2 s[84:85], s[sgprKernArgAddress:sgprKernArgAddress+1], 232 // 232
label_LoadExternalEpilogueStructEnd:
.set sgprSrdC, 64
.set sgprSrdD, 12
.set sgprSrdScaleAlphaVec, 88
.set sgprSrdBias, 92

/* Mapping of Acc register -> C Vgpr register */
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
s_cmp_eq_u32 s[sgprskTiles], 1                     // split == 1 ?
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

s_and_b32 s59, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s59, 3                                // ArgType == 3 for General Batched GEMM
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
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xd0 // Load batchOffsetC from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s56        // Add matrix address to SRD (low)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], s57       // Add matrix address to SRD (high)
label_GeneralBatchedGemmLoadC_End:  /// End of label GeneralBatchedGemmLoadC
s_and_b32 s59, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s59, 3                                // ArgType == 3 for General Batched GEMM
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
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xc8 // Load batchOffsetD from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s56        // Add matrix address to SRD (low)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s57       // Add matrix address to SRD (high)
label_GeneralBatchedGemmLoadD_End:  /// End of label GeneralBatchedGemmLoadD

s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_SK_SplitSrd                   // Skip this block if using single-kernel stream-k fixup
s_cmp_eq_u32 s[sgprskTiles], 1                     // split == 1 ?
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
v_lshrrev_b32 v6, 6, v[vgprSerial]                 // 6 = Serial / 64
v_lshrrev_b32 v7, 2, v6                            // 7 = 6 / 4
s_mov_b32 s62, 96                                  // wave coordination offset 1
v_mul_lo_u32 v2, s62, v7                           // wave coordination offset 1
v_and_b32 v7, 15, v[vgprSerial]                    // v7 = v[vgprSerial] % 16
v_add_lshl_u32 v2, v7, v2, 0                       // coordination 1 = vwB *(wave_id1 + tid1)
v_mul_lo_u32 v3, v2, s[sgprStrideC1J]              //  offset 1
v_mul_lo_u32 v5, v2, s[sgprStrideD1J]              //  offset 1
v_and_b32 v7, 3, v6                                // v7 = v6 % 4
v_lshlrev_b32 v7, 5, v7                            // wave coordination offset 0
v_and_b32 v1, 63, v[vgprSerial]                    // v1 = v[vgprSerial] % 64
v_lshrrev_b32 v1, 4, v1                            // 1 = 1 / 16
v_lshlrev_b32 v1, 2, v1                            // thread0 * continuous_output
v_add_lshl_u32 v1, v7, v1, 0                       // coordination 0 = vwA *(wave_id0 + tid0)
s_mul_i32 s62, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_add_u32 v1, s62, v1                              // coord 0 = (tid0/MI_m)*4 + waveG0*MIB_m + MT0*SG0
s_mul_i32 s62, 96, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v2, s62, v2                              // coord 1 = (tid0%MI_m) + waveG1*MIB_n + MT1*SG1
/* Store Remap Local Write address */
v_lshrrev_b32 v7, 8, v[vgprSerial]                 // 7 = Serial / 256
v_and_b32 v6, 255, v[vgprSerial]                   // 6 = Serial % 256
v_mul_lo_u32 v15, 0x10, v7                         // coord1 offset of LDS for each Wave
v_and_b32 v7, 0xf, v[vgprSerial]                   // coord1 offset of LDS for each thread
v_add_u32 v7, v15, v7                              // coord1 offset in MacroTile
v_mov_b32 v13, 0x84                                // lds stride = MT0 + PAD
v_mul_lo_u32 v11, v7, v13                          // lds coord1 offset = Col-id* lds stride
v_lshrrev_b32 v12, 6, v6                           // 12 = 6 / 64
v_and_b32 v6, 63, v6                               // 6 = 6 % 64
v_lshrrev_b32 v14, 0x4, v6                         // tid / matrixInstN
v_lshlrev_b32 v14, 0x2, v14                        // lds coord0 offset *= 4 (each thread hold 4 element)
v_mad_u32_u24 v14, 16, v12, v14                    // coord0 += waveCoord0 * wave M shape(blockM*MiM)
v_add_lshl_u32 v9, v11, v14, s9                    // local write C address

/* Store Remap Local Read address */
v_lshrrev_b32 v7, 6, v[vgprSerial]                 // 7 = Serial / 64
v_and_b32 v6, 63, v[vgprSerial]                    // 6 = Serial % 64
v_mul_lo_u32 v15, 0x4, v7                          // coord1 offset of LDS for each Wave
v_lshrrev_b32 v12, 0x6, v6                         // tid / nThreadPerCol
v_add_u32 v8, v15, v12                             // coord1 offset in MacroTile
v_mul_lo_u32 v11, v8, v13                          // lds coord1 offset = Col-id* lds stride
v_and_b32 v14, 0x3f, v6                            // coord0 offset of LDS for each thread
v_lshlrev_b32 v14, 0x1, v14                        // lds coord0 offset *= gwvw (each thread hold gwvw element)
v_add_lshl_u32 v10, v11, v14, s9                   // local read C address

/* Store Remap global write coord0 and coord1 */
v_lshrrev_b32 v7, 8, v[vgprSerial]                 // 7 = Serial / 256
v_and_b32 v6, 255, v[vgprSerial]                   // 6 = Serial % 256
v_mul_lo_u32 v15, 0x10, v7                         // coord1 offset of global memory for each Wave
v_lshrrev_b32 v7, 6, v6                            // 7 = 6 / 64
v_and_b32 v6, 63, v6                               // 6 = 6 % 64
v_mad_u32_u24 v15, 4, v7, v15                      // waveCoord1 += waveCoord0 * MiN / WaveGroupM
v_lshrrev_b32 v12, 0x6, v6                         // tid / nThreadPerCol
v_add_u32 v8, v15, v12                             // coord1 offset in MacroTile
s_mul_i32 s62, 0x80, s[sgprWorkGroup0]             // s62 = wg0*MT0
v_add_co_u32 v6, vcc, s62, v14                     // coord0 = coord0 + wg0 * MT0
s_mul_i32 s63, MT1, s[sgprWorkGroup1]              // <- wg1*MT1
v_add_co_u32 v7, vcc, s63, v8                      // coord1 = tid1*VW + wg1*MT1

// Skip force waitcnt0
s_barrier                                          // StoreRemap Start

/******************************************/
/* Global Write Elements                  */
/******************************************/
s_waitcnt lgkmcnt(0)                               // wait for 40 bytes of kern args.
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_GSU                           // Branch to stream-k store code
s_cmp_eq_u32 s[sgprskTiles], 1                     // split == 1 ?
s_cbranch_scc1 label_GSU                           // branch if split == 1
label_GW_B0:
// GSU0 reduction (deferred)
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s62, label_GW_B0_Deferred, 4             // target branch offset
s_add_u32 s8, s8, s62                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_B0_Deferred
/* ============================================================ */
/*  GSU0 reduction block deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_Deferred_Return:
// GSU0 done, skip to end
s_getpc_b64 s[74:75]                               // addr of next instr
s_add_i32 s76, label_KernelEnd, 4                  // target branch offset
s_add_u32 s74, s74, s76                            // add target branch offset
s_addc_u32 s75, s75, 0                             // add high and carry
s_setpc_b64 s[74:75]                               // branch to label_KernelEnd
label_GSU:
.set sgprAddressScaleA, 76
.set sgprAddressScaleB, 78
.set sgprAddressScaleAlphaVec, 80
.set sgprSrdScaleAlphaVec, 88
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
s_add_u32 s62, s[sgprWorkGroup2], 0x1
s_mul_i32 s62, s[sgprBiasStride], s62              // stride * (wg+1)
s_cmp_eq_u32 s62, 0                                // bias stride = 0?
s_cselect_b32 s62, s[sgprSizeI], s62
s_mov_b64 s[sgprSrdBias+0:sgprSrdBias+0+1], s[sgprAddressBias+0:sgprAddressBias+0+1] // init SRD base address
s_mov_b32 s[sgprSrdBias+3], Srd127_96              // Set bits 127_96 in post-loop SRD
s_cmp_eq_u64 s[sgprAddressBias+0:sgprAddressBias+0+1], 0 // AddressBias == 0 (null) ?
s_cselect_b32 s[sgprSrdBias+2], 0, s62             // num_records = (Address == 0) ? 0 : len

label_Load_Biasf32_0:
s_cmpk_lg_u32 s[sgprBiasType], 0                   // BiasType != 0
s_cbranch_scc1 label_Load_Biasbf16_0               // Branch if true

/******************************************/
/* Read vector to LDS                     */
/******************************************/
s_mul_i32 s62, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_add_u32 v11, s62, v[vgprSerial]                  // coord 0 = wgp0 * MT0 + thread offset
s_mul_i32 s[sgprSrdBias+2], 0x4, s[sgprSrdBias+2]  // scaled by BPE
s_mul_i32 s62, s[sgprBiasStride], s[sgprWorkGroup2] // Stride * WG
v_add_u32 v22, s62, v11                            // coord 0 = wgp0 * MT0 + thread offset + Stride * WG
v_lshlrev_b32 v22, 0x2, v22                        // Global bias address scaled by BPE
v_lshlrev_b32 v23, 0x2, v11                        // Global scaleAlpha address scaled by BPE
s_mul_i32 s62, 96, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v11, s62, v[vgprSerial]                  // coord 1 = wgp1 * MT1 + thread offset
buffer_load_dword v20, v22, s[sgprSrdBias:sgprSrdBias+3], 0 offen offset:0 // Load Bias
buffer_load_dword v21, v23, s[sgprSrdScaleAlphaVec:sgprSrdScaleAlphaVec+3], 0 offen offset:0 // Load ScaleAlphaVec
v_lshlrev_b32 v11, 0x2, v[vgprSerial]              // Local address scaled by BPE
v_add_u32 v11, 4224, v11                           // add lds offset
s_waitcnt vmcnt(1)                                 // wait for global load
ds_write_b32 v11, v20 offset:0                     // store bias
v_cmp_gt_u32 s[sgprAddressScaleAlphaVec:sgprAddressScaleAlphaVec+1], s[sgprSrdScaleAlphaVec+2], 0 //  == 0 ?
s_waitcnt vmcnt(0)                                 // wait for global load
v_cndmask_b32 v21, 1.0, v21, s[sgprAddressScaleAlphaVec:sgprAddressScaleAlphaVec+1] // 1. mul 1 if 0
ds_write_b32 v11, v21 offset:1024                  // store scaleAlpha
s_branch label_Load_Bias_End                       // Branch to load bias end
label_Load_Biasbf16_0:
s_cmpk_lg_u32 s[sgprBiasType], 7                   // BiasType != 7
s_cbranch_scc1 label_Load_Bias_End                 // Branch if true

/******************************************/
/* Read vector to LDS                     */
/******************************************/
s_mul_i32 s62, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_add_u32 v11, s62, v[vgprSerial]                  // coord 0 = wgp0 * MT0 + thread offset
s_mul_i32 s[sgprSrdBias+2], 0x2, s[sgprSrdBias+2]  // scaled by BPE
s_mul_i32 s62, s[sgprBiasStride], s[sgprWorkGroup2] // Stride * WG
v_add_u32 v22, s62, v11                            // coord 0 = wgp0 * MT0 + thread offset + Stride * WG
v_lshlrev_b32 v22, 0x1, v22                        // Global bias address scaled by BPE
v_lshlrev_b32 v23, 0x2, v11                        // Global scaleAlpha address scaled by BPE
s_mul_i32 s62, 96, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v11, s62, v[vgprSerial]                  // coord 1 = wgp1 * MT1 + thread offset
buffer_load_short_d16 v20, v22, s[sgprSrdBias:sgprSrdBias+3], 0 offen offset:0 // Load Bias
buffer_load_dword v21, v23, s[sgprSrdScaleAlphaVec:sgprSrdScaleAlphaVec+3], 0 offen offset:0 // Load ScaleAlphaVec
v_lshlrev_b32 v11, 0x2, v[vgprSerial]              // Local address scaled by BPE
v_add_u32 v11, 4224, v11                           // add lds offset
s_waitcnt vmcnt(1)                                 // wait for global load
v_cvt_f32_bf16 v20, v20 src0_sel:WORD_0            // cvt bf16 to fp32. 
ds_write_b32 v11, v20 offset:0                     // store bias
v_cmp_gt_u32 s[sgprAddressScaleAlphaVec:sgprAddressScaleAlphaVec+1], s[sgprSrdScaleAlphaVec+2], 0 //  == 0 ?
s_waitcnt vmcnt(0)                                 // wait for global load
v_cndmask_b32 v21, 1.0, v21, s[sgprAddressScaleAlphaVec:sgprAddressScaleAlphaVec+1] // 1. mul 1 if 0
ds_write_b32 v11, v21 offset:1024                  // store scaleAlpha
s_branch label_Load_Bias_End                       // Branch to load bias end
label_Load_Bias_End:
.set sgprAddressScaleA, UNDEF
.set sgprAddressScaleB, UNDEF
.set sgprAddressScaleAlphaVec, UNDEF
.set sgprSrdScaleAlphaVec, UNDEF
v_mov_b32 v11, s[sgprAlpha]
s_waitcnt lgkmcnt(0)                               // wait for scaleAB load
v_mul_f32 v11, v11, s8
v_mul_f32 v11, v11, s9
s_nop 0                                            // 1 wait states
s_mov_b32 s62, s[sgprAlpha]                        // Save alpha value
v_readfirstlane_b32 s[sgprAlpha], v11              // Update Alpha
s_cmp_eq_u32 s[sgprStreamKLocalStart], 0           // does wg start tile?
s_cbranch_scc1 label_NoBranch_7                    // Only branch on scc0
s_getpc_b64 s[78:79]                               // addr of next instr
s_add_i32 s80, label_SK_Partials_1, 4              // target branch offset
s_add_u32 s78, s78, s80                            // add target branch offset
s_addc_u32 s79, s79, 0                             // add high and carry
s_setpc_b64 s[78:79]                               // branch to label_SK_Partials_1
label_NoBranch_7:
s_cmp_eq_u32 s[sgprStreamKLocalEnd], s[sgprItersPerTile] // does wg finish tile?
s_cbranch_scc1 label_SK_Store                      // Branch if started and finished tile, go to regular store code
s_add_u32 s8, s[sgprPersistentWorkGroupIndex], 1   // input partial tile index
s_mul_hi_u32 s74, s[sgprPersistentIterationEnd], s[sgprMagicNumberItersPerTile] // s_magic mul, div alg 2
s_lshr_b32 s75, s[sgprMagicShiftItersPerTile], 31  // tmpS = extract abit
s_mul_i32 s73, s[sgprPersistentIterationEnd], s75  // s_magic mul, div alg 2
s_add_u32 s73, s73, s74
s_and_b32 s75, s[sgprMagicShiftItersPerTile], 2147483647 // tmpS = remove abit to final shift
s_lshr_b32 s73, s73, s75                           // sMagicDiv Alg 2
s_mul_i32 s73, s73, s[sgprItersPerTile]            // start iteration of partial tile
s_sub_u32 s9, s[sgprPersistentIterationEnd], s73   // calc iterations completed by this WG
label_SK_Fixup:
s_lshl_b32 s73, s8, 2                              // flag offset based on physical partial slot
s_waitcnt vmcnt(0)                                 // acquire: drain before reading partials
v_mov_b32 v23, 0                                   // zero vaddr offset
s_mov_b64 s[88:89], s[sgprAddressFlags:sgprAddressFlags+1]
s_mov_b32 s90, BufferOOB
s_mov_b32 s91, Srd127_96
buffer_load_dword v11, v23, s[88:91], s73 offen offset:0 sc0 sc1 // acquire: get flag (VMEM)
s_waitcnt vmcnt(0)                                 // acquire: wait VMEM flag load
v_readfirstlane_b32 s75, v11                       // move VMEM flag to SGPR for compare
s_cmp_eq_u32 s75, 1                                // check if ready
s_cbranch_scc0 label_SK_Fixup                      // if flag not set, wait and check again
s_waitcnt vmcnt(0)                                 // acquire: drain before reading partials
s_barrier                                          // wait for all workgroups before resetting flag
v_readfirstlane_b32 s75, v[vgprSerial]             // Wave 0 updates flags
s_cmp_eq_u32 s75, 0                                // Check for wave 0
s_cbranch_scc0 label_SK_SkipFlagReset              // Skip flag reset
v_mov_b32 v11, s75                                 // move flag value to vgpr
v_mov_b32 v23, 0                                   // zero vaddr offset
s_mov_b64 s[88:89], s[sgprAddressFlags:sgprAddressFlags+1]
s_mov_b32 s90, BufferOOB
s_mov_b32 s91, Srd127_96
s_sub_u32 s78, 0, exec_lo
s_subb_u32 s79, 0, exec_hi
s_and_saveexec_b64 s[78:79], s[78:79]
buffer_store_dword v11, v23, s[88:91], s73 offen offset:0 sc0 sc1 // reset flag
s_waitcnt vmcnt(0)                                 // release: wait for partials stores before flag
s_mov_b64 exec, s[78:79]
label_SK_SkipFlagReset:
label_Fixup_E0:
// jump to deferred fixup block
s_getpc_b64 s[74:75]                               // addr of next instr
s_add_i32 s76, label_Fixup_E0_Deferred, 4          // target branch offset
s_add_u32 s74, s74, s76                            // add target branch offset
s_addc_u32 s75, s75, 0                             // add high and carry
s_setpc_b64 s[74:75]                               // branch to label_Fixup_E0_Deferred
/* ============================================================ */
/*  Fixup block deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_Fixup_E0_Deferred_Return:
s_mul_i32 s63, s[sgprskTiles], s[sgprItersPerTile]
s_mul_i32 s73, s[sgprSKItersPerWG], s[sgprskGrid]
s_sub_u32 s63, s63, s73                            // skTiles * ItersPerTile - SKItersPerWG * skGrid
s_bitcmp1_b32 s[sgprMagicShiftItersPerTile], 29    // USO on? (bit 29 of MagicShiftItersPerTile); off -> historical global peer size
s_cbranch_scc0 label_SK_PeerGlobal                 // USO off -> historical global mapping
s_cmp_eq_u32 s[sgprskTiles], 0                     // skTiles == 0?
s_cbranch_scc1 label_SK_PeerNoTiles                // global peer size
v_cvt_f32_u32 v31, s[sgprskTiles]                  // skGrid % skTiles
v_rcp_iflag_f32 v31, v31                           // skGrid % skTiles
v_mov_b32 v32, 0x4f7ffffe                          // 2^32 - 512
v_mul_f32 v31, v32, v31                            // 2^32 / divisor
v_cvt_u32_f32 v31, v31                             // skGrid % skTiles
v_mul_lo_u32 v32, v31, s[sgprskTiles]              // refine 2^32 / divisor
v_sub_u32 v32, 0, v32                              // refine 2^32 / divisor
v_mul_hi_u32 v32, v31, v32                         // refine 2^32 / divisor
v_add_u32 v31, v31, v32                            // refine 2^32 / divisor
v_mul_hi_u32 v31, s[sgprskGrid], v31               // skGrid % skTiles
v_mul_lo_u32 v32, v31, s[sgprskTiles]              // skGrid % skTiles
v_sub_u32 v32, s[sgprskGrid], v32                  // skGrid % skTiles
v_cmpx_ge_u32 exec, v32, s[sgprskTiles]            // remainder >= divisor?
v_add_u32 v31, 1, v31                              // quotient + 1
v_sub_u32 v32, v32, s[sgprskTiles]                 // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v32, s[sgprskTiles]            // remainder >= divisor?
v_add_u32 v31, 1, v31                              // quotient + 1
v_sub_u32 v32, v32, s[sgprskTiles]                 // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_readfirstlane_b32 s73, v31                       // quotient
v_readfirstlane_b32 s73, v32                       // remainder
s_cmp_eq_u32 s73, 0                                // skGrid % skTiles == 0?
s_cbranch_scc0 label_SK_PeerGlobal                 // ragged -> global peer
label_SK_PeerPerTile:
v_cvt_f32_u32 v31, s[sgprskTiles]                  // F = skGrid / skTiles
v_rcp_iflag_f32 v31, v31                           // F = skGrid / skTiles
v_mov_b32 v32, 0x4f7ffffe                          // 2^32 - 512
v_mul_f32 v31, v32, v31                            // 2^32 / divisor
v_cvt_u32_f32 v31, v31                             // F = skGrid / skTiles
v_mul_lo_u32 v32, v31, s[sgprskTiles]              // refine 2^32 / divisor
v_sub_u32 v32, 0, v32                              // refine 2^32 / divisor
v_mul_hi_u32 v32, v31, v32                         // refine 2^32 / divisor
v_add_u32 v31, v31, v32                            // refine 2^32 / divisor
v_mul_hi_u32 v31, s[sgprskGrid], v31               // F = skGrid / skTiles
v_mul_lo_u32 v32, v31, s[sgprskTiles]              // F = skGrid / skTiles
v_sub_u32 v32, s[sgprskGrid], v32                  // F = skGrid / skTiles
v_cmpx_ge_u32 exec, v32, s[sgprskTiles]            // remainder >= divisor?
v_add_u32 v31, 1, v31                              // quotient + 1
v_sub_u32 v32, v32, s[sgprskTiles]                 // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v32, s[sgprskTiles]            // remainder >= divisor?
v_add_u32 v31, 1, v31                              // quotient + 1
v_sub_u32 v32, v32, s[sgprskTiles]                 // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_readfirstlane_b32 s73, v31                       // quotient
s_mov_b32 s63, s73                                 // F = skGrid / skTiles
v_cvt_f32_u32 v31, s63                             // s = cta % F
v_rcp_iflag_f32 v31, v31                           // s = cta % F
v_mov_b32 v32, 0x4f7ffffe                          // 2^32 - 512
v_mul_f32 v31, v32, v31                            // 2^32 / divisor
v_cvt_u32_f32 v31, v31                             // s = cta % F
v_mul_lo_u32 v32, v31, s63                         // refine 2^32 / divisor
v_sub_u32 v32, 0, v32                              // refine 2^32 / divisor
v_mul_hi_u32 v32, v31, v32                         // refine 2^32 / divisor
v_add_u32 v31, v31, v32                            // refine 2^32 / divisor
v_mul_hi_u32 v31, s8, v31                          // s = cta % F
v_mul_lo_u32 v32, v31, s63                         // s = cta % F
v_sub_u32 v32, s8, v32                             // s = cta % F
v_cmpx_ge_u32 exec, v32, s63                       // remainder >= divisor?
v_add_u32 v31, 1, v31                              // quotient + 1
v_sub_u32 v32, v32, s63                            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v32, s63                       // remainder >= divisor?
v_add_u32 v31, 1, v31                              // quotient + 1
v_sub_u32 v32, v32, s63                            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_readfirstlane_b32 s73, v31                       // quotient
v_readfirstlane_b32 s73, v32                       // remainder
s_mul_i32 s63, s63, s[sgprSKItersPerWG]            // F * SKItersPerWG
s_sub_u32 s63, s[sgprItersPerTile], s63            // remI = ItersPerTile - F*W
s_cmp_lt_u32 s73, s63                              // s < remI?
s_cselect_b32 s73, 1, 0                            // extra iter within tile
s_add_u32 s73, s[sgprSKItersPerWG], s73            // chunk = W + (s < remI)
s_branch label_SK_PeerDone                         // skip global peer
label_SK_PeerNoTiles:
label_SK_PeerGlobal:
s_add_u32 s73, s[sgprSKItersPerWG], 1              // Add extra iter
s_cmp_lt_u32 s8, s63                               // Check if next WG had an extra iteration
s_cselect_b32 s73, s73, s[sgprSKItersPerWG]        // Select correct number of iterations for next WG
label_SK_PeerDone:
s_add_u32 s9, s9, s73                              // next partial tile iteration
s_add_u32 s8, s8, 1                                // next partial tile index
s_cmp_lt_u32 s9, s[sgprItersPerTile]               // done loading partial tiles?
s_cbranch_scc1 label_SK_Fixup                      // Branch to continue fixup loop
label_SK_Store:
s_cmpk_eq_u32 s[sgprBeta], 0                       // Beta == 0
s_cbranch_scc0 label_GW_B1_GSU1                    // Branch if Beta is not zero

label_GW_B0_GSU1:
label_GW_B0_FD0_GSU1:

/* Edge/NonEdge store path check (M): subtile-aligned remainder -> NonEdge paired store; unaligned -> Edge scalar store */
s_and_b32 s74, 127, s[sgprSizeI]                   // s74 = s[sgprSizeI] % 128
s_add_u32 s75, -0x1, s[sgprNumWorkGroups0]
s_cmp_ge_u32 s[sgprWorkGroup0], s75                // wg0 >= nwg0-1 ?
s_cselect_b32 s74, s74, 0                          // myRem = last WG ? rem : 0
s_and_b32 s74, s74, 7                              // myRem % 8 (subtile alignment check)
s_cmpk_gt_u32 s74, 0                               // not subtile-aligned → edge
s_cbranch_scc1 label_GW_B0_FD0_VW4_GSU1_Else       // jump to edge if not subtile-aligned

/* Edge/NonEdge store path check (N (isSize1)): subtile-aligned remainder -> NonEdge paired store; unaligned -> Edge scalar store */
s_mul_hi_u32 s77, s[sgprSizeJ], 89478486           // STATIC_DIV: divisor=96
s_mul_i32 s76, s[sgprSizeJ], 89478486              // tmp = dividend * magic
s_lshr_b64 s[76:77], s[76:77], 33                  // tmp = (dividend * magic) >> shift
s_mov_b32 s75, s76                                 // quotient
s_mul_i32 s76, s75, 96                             // quotient*divisor
s_sub_u32 s74, s[sgprSizeJ], s76                   // rReg = dividend - quotient*divisor
s_add_u32 s75, -0x1, s[sgprNumWorkGroups1]
s_cmp_ge_u32 s[sgprWorkGroup1], s75                // wg1 >= nwg1-1 ?
s_cselect_b32 s74, s74, 0                          // myRem = last WG ? rem : 0
s_and_b32 s74, s74, 0                              // myRem % 1 (subtile alignment check)
s_cmpk_gt_u32 s74, 0                               // not subtile-aligned → edge
s_cbranch_scc1 label_GW_B0_FD0_VW4_GSU1_Then       // jump to edge if not subtile-aligned
label_GW_B0_FD0_VW4_GSU1_NonEdge:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=2 */

/* UseSubtileImpl NonEdge guards: numValidD1Steps (MatrixInstM=16) and numValid16NBlocks */
v_readfirstlane_b32 s8, v[vgprSerial]              // lane 0 serial of this wave
s_lshr_b32 s8, s8, 6                               // waveId = serial >> 6
s_and_b32 s8, s8, 3                                // waveIdM = waveId & (numWavesM-1=3)
/* M-guard: numValidD1Steps = min(ceil(max(validM-waveBase,0)/16), MIWaveTile[0]=2) */
s_mul_i32 s[sgprSubtileMGuard], s[sgprWorkGroup0], 128 // WG0 * MT0
s_mul_i32 s8, s8, 32                               // waveBase = waveIdM * waveGroupM(32)
s_add_u32 s8, s8, s[sgprSubtileMGuard]             // totalMOffset = waveBase + WG0*MT0
s_sub_u32 s[sgprSubtileMGuard], s[sgprSizeI], s8   // validM_wave = SizeI - totalMOffset; SCC=1 if OOB
s_cselect_b32 s[sgprSubtileMGuard], 0, s[sgprSubtileMGuard] // remainder = 0 if OOB
s_min_u32 s8, s[sgprSubtileMGuard], 32             // validM_wave = min(remainder, waveGroupM=32) (precomputed for exec mask)
s_add_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 15 // ceil: remainder + (16-1)
s_lshr_b32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 4 // numValidD1Steps = ceil(remainder / 16)
s_min_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 2 // clamp to MIWaveTile[0]=2
/* N-guard: numValid16NBlocks = min(max(validN-waveBaseN,0), waveSpanN=96) >> 4 */
s_mul_i32 s[sgprSubtileNGuard], s[sgprWorkGroup1], 96 // WG1 * MT1
s_sub_u32 s[sgprSubtileNGuard], s[sgprSizeJ], s[sgprSubtileNGuard] // validN = SizeJ - WG1*MT1
s_sub_u32 s9, s[sgprSubtileNGuard], 96             // validN_wave - waveSpanN; SCC=1 if validN_wave < waveSpanN
s_cselect_b32 s[sgprSubtileNGuard], s[sgprSubtileNGuard], 96 // min(validN_wave, waveSpanN)
/* SubtileStoreAlign8: SubtileNGuard stores clamped (not >>4) for arbitrary N mask */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (0,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v31, v1, s74
v_lshlrev_b32 v31, 0x2, v31                        // Bias address scaled by BPE
v_add_u32 v31, 4224, v31                           // add lds offset
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b128 v[40:43], v31 offset:0                // load Bias
ds_read_b128 v[44:47], v31 offset:1024             // load scaleAlpha
/* (d1,vc1,d0,vc0)=(0,0,1,0) */
ds_read_b128 v[48:51], v31 offset:64               // load Bias
ds_read_b128 v[52:55], v31 offset:1088             // load scaleAlpha
v_add_lshl_u32 v11, v5, v1, 1                      // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=1, coord0Vgpr=1 (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+28], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+29], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+30], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+31], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+32], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+33], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+34], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+35], acc7           // copy acc to vreg[7]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* 16bit dwordx4 UseSubtileImpl: compute ds_permute partner-lane address */
v_and_b32 v24, 63, v[vgprSerial]                   // lane_id & (WS-1)
v_and_b32 v28, 63, v[vgprSerial]                   // copy of lane_id
v_permlane32_swap_b32 v24, v24                     // lane XOR 32 swap
s_nop 0                                            // delay after v_permlane32_swap
v_permlane16_swap_b32 v24, v24                     // lane XOR 16 swap
s_mov_b32 s78, 0x0000ffff                          // select lanes 0-15, 32-47
s_mov_b32 s79, 0xffff0000
v_cndmask_b32 v24, v24, v28, s[78:79]              // restore original lane_id for selected lanes
v_lshlrev_b32 v28, 2, v24                          // partner_lane * 4 = ds_permute byte addr

/* 16bit dwordx4: pre-compute lane_group*8 row-byte correction */
v_and_b32 v29, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v29, 4, v29                          // lane_group = lane_id >> 4
v_lshlrev_b32 v29, 3, v29                          // vgprLaneGroupDelta = lane_group * 8

s_waitcnt lgkmcnt(2)                               // dscnt(2) = 4 - 1 (bias) - 1 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(44)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(44)(2)
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[40:41], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[42:43], v[vgprValuC+30:vgprValuC+30+1] // C += bias
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw

s_waitcnt lgkmcnt(0)                               // dscnt(0) = 4 - 2 (bias) - 2 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(52)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(52)(2)
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[48:49], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[50:51], v[vgprValuC+34:vgprValuC+34+1] // C += bias
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

v_mov_b32 v32, v8                                  // coord1
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(3)                               // wait for LDS read
buffer_store_dword v12, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 1                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(2)                               // wait for LDS read
buffer_store_dword v14, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 2                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(1)                               // wait for LDS read
buffer_store_dword v16, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 3                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(0)                               // wait for LDS read
buffer_store_dword v18, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #1 (d1,d0,vc1,vc0) = */
/*    (1,0,0,0:vw4); (1,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
ds_read_b128 v[40:43], v31 offset:0                // load Bias
ds_read_b128 v[44:47], v31 offset:1024             // load scaleAlpha
/* (d1,vc1,d0,vc0)=(1,0,1,0) */
ds_read_b128 v[48:51], v31 offset:64               // load Bias
ds_read_b128 v[52:55], v31 offset:1088             // load scaleAlpha
v_accvgpr_read_b32 v[vgprValuC+28], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+29], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+30], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+31], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+32], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+33], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+34], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+35], acc15          // copy acc to vreg[15]

/* rC *= alpha batchElements=[(1, 0, 0, 0), (1, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* 16bit dwordx4 UseSubtileImpl: compute ds_permute partner-lane address */
v_and_b32 v24, 63, v[vgprSerial]                   // lane_id & (WS-1)
v_and_b32 v28, 63, v[vgprSerial]                   // copy of lane_id
v_permlane32_swap_b32 v24, v24                     // lane XOR 32 swap
s_nop 0                                            // delay after v_permlane32_swap
v_permlane16_swap_b32 v24, v24                     // lane XOR 16 swap
s_mov_b32 s78, 0x0000ffff                          // select lanes 0-15, 32-47
s_mov_b32 s79, 0xffff0000
v_cndmask_b32 v24, v24, v28, s[78:79]              // restore original lane_id for selected lanes
v_lshlrev_b32 v28, 2, v24                          // partner_lane * 4 = ds_permute byte addr

/* 16bit dwordx4: pre-compute lane_group*8 row-byte correction */
v_and_b32 v29, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v29, 4, v29                          // lane_group = lane_id >> 4
v_lshlrev_b32 v29, 3, v29                          // vgprLaneGroupDelta = lane_group * 8

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1

s_waitcnt lgkmcnt(2)                               // dscnt(2) = 4 - 1 (bias) - 1 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(44)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(44)(2)
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[40:41], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[42:43], v[vgprValuC+30:vgprValuC+30+1] // C += bias
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw

s_waitcnt lgkmcnt(0)                               // dscnt(0) = 4 - 2 (bias) - 2 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(52)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(52)(2)
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[48:49], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[50:51], v[vgprValuC+34:vgprValuC+34+1] // C += bias
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

v_mov_b32 v32, v8                                  // coord1
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(3)                               // wait for LDS read
buffer_store_dword v12, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 1                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(2)                               // wait for LDS read
buffer_store_dword v14, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 2                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(1)                               // wait for LDS read
buffer_store_dword v16, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 3                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(0)                               // wait for LDS read
buffer_store_dword v18, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #2 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw4); (2,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
ds_read_b128 v[40:43], v31 offset:0                // load Bias
ds_read_b128 v[44:47], v31 offset:1024             // load scaleAlpha
/* (d1,vc1,d0,vc0)=(2,0,1,0) */
ds_read_b128 v[48:51], v31 offset:64               // load Bias
ds_read_b128 v[52:55], v31 offset:1088             // load scaleAlpha
v_accvgpr_read_b32 v[vgprValuC+28], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+29], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+30], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+31], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+32], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+33], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+34], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+35], acc23          // copy acc to vreg[23]

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* 16bit dwordx4 UseSubtileImpl: compute ds_permute partner-lane address */
v_and_b32 v24, 63, v[vgprSerial]                   // lane_id & (WS-1)
v_and_b32 v28, 63, v[vgprSerial]                   // copy of lane_id
v_permlane32_swap_b32 v24, v24                     // lane XOR 32 swap
s_nop 0                                            // delay after v_permlane32_swap
v_permlane16_swap_b32 v24, v24                     // lane XOR 16 swap
s_mov_b32 s78, 0x0000ffff                          // select lanes 0-15, 32-47
s_mov_b32 s79, 0xffff0000
v_cndmask_b32 v24, v24, v28, s[78:79]              // restore original lane_id for selected lanes
v_lshlrev_b32 v28, 2, v24                          // partner_lane * 4 = ds_permute byte addr

/* 16bit dwordx4: pre-compute lane_group*8 row-byte correction */
v_and_b32 v29, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v29, 4, v29                          // lane_group = lane_id >> 4
v_lshlrev_b32 v29, 3, v29                          // vgprLaneGroupDelta = lane_group * 8

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1

s_waitcnt lgkmcnt(2)                               // dscnt(2) = 4 - 1 (bias) - 1 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(44)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(44)(2)
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[40:41], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[42:43], v[vgprValuC+30:vgprValuC+30+1] // C += bias
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw

s_waitcnt lgkmcnt(0)                               // dscnt(0) = 4 - 2 (bias) - 2 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(52)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(52)(2)
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[48:49], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[50:51], v[vgprValuC+34:vgprValuC+34+1] // C += bias
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

v_mov_b32 v32, v8                                  // coord1
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(3)                               // wait for LDS read
buffer_store_dword v12, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 1                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(2)                               // wait for LDS read
buffer_store_dword v14, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 2                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(1)                               // wait for LDS read
buffer_store_dword v16, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 3                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(0)                               // wait for LDS read
buffer_store_dword v18, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #3 (d1,d0,vc1,vc0) = */
/*    (3,0,0,0:vw4); (3,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
ds_read_b128 v[40:43], v31 offset:0                // load Bias
ds_read_b128 v[44:47], v31 offset:1024             // load scaleAlpha
/* (d1,vc1,d0,vc0)=(3,0,1,0) */
ds_read_b128 v[48:51], v31 offset:64               // load Bias
ds_read_b128 v[52:55], v31 offset:1088             // load scaleAlpha
v_accvgpr_read_b32 v[vgprValuC+28], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+29], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+30], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+31], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+32], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+33], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+34], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+35], acc31          // copy acc to vreg[31]

/* rC *= alpha batchElements=[(3, 0, 0, 0), (3, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* 16bit dwordx4 UseSubtileImpl: compute ds_permute partner-lane address */
v_and_b32 v24, 63, v[vgprSerial]                   // lane_id & (WS-1)
v_and_b32 v28, 63, v[vgprSerial]                   // copy of lane_id
v_permlane32_swap_b32 v24, v24                     // lane XOR 32 swap
s_nop 0                                            // delay after v_permlane32_swap
v_permlane16_swap_b32 v24, v24                     // lane XOR 16 swap
s_mov_b32 s78, 0x0000ffff                          // select lanes 0-15, 32-47
s_mov_b32 s79, 0xffff0000
v_cndmask_b32 v24, v24, v28, s[78:79]              // restore original lane_id for selected lanes
v_lshlrev_b32 v28, 2, v24                          // partner_lane * 4 = ds_permute byte addr

/* 16bit dwordx4: pre-compute lane_group*8 row-byte correction */
v_and_b32 v29, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v29, 4, v29                          // lane_group = lane_id >> 4
v_lshlrev_b32 v29, 3, v29                          // vgprLaneGroupDelta = lane_group * 8

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1

s_waitcnt lgkmcnt(2)                               // dscnt(2) = 4 - 1 (bias) - 1 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(44)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(44)(2)
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[40:41], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[42:43], v[vgprValuC+30:vgprValuC+30+1] // C += bias
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw

s_waitcnt lgkmcnt(0)                               // dscnt(0) = 4 - 2 (bias) - 2 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(52)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(52)(2)
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[48:49], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[50:51], v[vgprValuC+34:vgprValuC+34+1] // C += bias
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

v_mov_b32 v32, v8                                  // coord1
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(3)                               // wait for LDS read
buffer_store_dword v12, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 1                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(2)                               // wait for LDS read
buffer_store_dword v14, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 2                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(1)                               // wait for LDS read
buffer_store_dword v16, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 3                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(0)                               // wait for LDS read
buffer_store_dword v18, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #4 (d1,d0,vc1,vc0) = */
/*    (4,0,0,0:vw4); (4,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(4,0,0,0) */
ds_read_b128 v[40:43], v31 offset:0                // load Bias
ds_read_b128 v[44:47], v31 offset:1024             // load scaleAlpha
/* (d1,vc1,d0,vc0)=(4,0,1,0) */
ds_read_b128 v[48:51], v31 offset:64               // load Bias
ds_read_b128 v[52:55], v31 offset:1088             // load scaleAlpha
v_accvgpr_read_b32 v[vgprValuC+28], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+29], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+30], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+31], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+32], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+33], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+34], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+35], acc39          // copy acc to vreg[39]

/* rC *= alpha batchElements=[(4, 0, 0, 0), (4, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* 16bit dwordx4 UseSubtileImpl: compute ds_permute partner-lane address */
v_and_b32 v24, 63, v[vgprSerial]                   // lane_id & (WS-1)
v_and_b32 v28, 63, v[vgprSerial]                   // copy of lane_id
v_permlane32_swap_b32 v24, v24                     // lane XOR 32 swap
s_nop 0                                            // delay after v_permlane32_swap
v_permlane16_swap_b32 v24, v24                     // lane XOR 16 swap
s_mov_b32 s78, 0x0000ffff                          // select lanes 0-15, 32-47
s_mov_b32 s79, 0xffff0000
v_cndmask_b32 v24, v24, v28, s[78:79]              // restore original lane_id for selected lanes
v_lshlrev_b32 v28, 2, v24                          // partner_lane * 4 = ds_permute byte addr

/* 16bit dwordx4: pre-compute lane_group*8 row-byte correction */
v_and_b32 v29, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v29, 4, v29                          // lane_group = lane_id >> 4
v_lshlrev_b32 v29, 3, v29                          // vgprLaneGroupDelta = lane_group * 8

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1

s_waitcnt lgkmcnt(2)                               // dscnt(2) = 4 - 1 (bias) - 1 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(44)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(44)(2)
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[40:41], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[42:43], v[vgprValuC+30:vgprValuC+30+1] // C += bias
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw

s_waitcnt lgkmcnt(0)                               // dscnt(0) = 4 - 2 (bias) - 2 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(52)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(52)(2)
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[48:49], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[50:51], v[vgprValuC+34:vgprValuC+34+1] // C += bias
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

v_mov_b32 v32, v8                                  // coord1
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(3)                               // wait for LDS read
buffer_store_dword v12, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 1                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(2)                               // wait for LDS read
buffer_store_dword v14, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 2                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(1)                               // wait for LDS read
buffer_store_dword v16, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 3                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(0)                               // wait for LDS read
buffer_store_dword v18, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #5 (d1,d0,vc1,vc0) = */
/*    (5,0,0,0:vw4); (5,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(5,0,0,0) */
ds_read_b128 v[40:43], v31 offset:0                // load Bias
ds_read_b128 v[44:47], v31 offset:1024             // load scaleAlpha
/* (d1,vc1,d0,vc0)=(5,0,1,0) */
ds_read_b128 v[48:51], v31 offset:64               // load Bias
ds_read_b128 v[52:55], v31 offset:1088             // load scaleAlpha
v_accvgpr_read_b32 v[vgprValuC+28], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+29], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+30], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+31], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+32], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+33], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+34], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+35], acc47          // copy acc to vreg[47]

/* rC *= alpha batchElements=[(5, 0, 0, 0), (5, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* 16bit dwordx4 UseSubtileImpl: compute ds_permute partner-lane address */
v_and_b32 v24, 63, v[vgprSerial]                   // lane_id & (WS-1)
v_and_b32 v28, 63, v[vgprSerial]                   // copy of lane_id
v_permlane32_swap_b32 v24, v24                     // lane XOR 32 swap
s_nop 0                                            // delay after v_permlane32_swap
v_permlane16_swap_b32 v24, v24                     // lane XOR 16 swap
s_mov_b32 s78, 0x0000ffff                          // select lanes 0-15, 32-47
s_mov_b32 s79, 0xffff0000
v_cndmask_b32 v24, v24, v28, s[78:79]              // restore original lane_id for selected lanes
v_lshlrev_b32 v28, 2, v24                          // partner_lane * 4 = ds_permute byte addr

/* 16bit dwordx4: pre-compute lane_group*8 row-byte correction */
v_and_b32 v29, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v29, 4, v29                          // lane_group = lane_id >> 4
v_lshlrev_b32 v29, 3, v29                          // vgprLaneGroupDelta = lane_group * 8

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1

s_waitcnt lgkmcnt(2)                               // dscnt(2) = 4 - 1 (bias) - 1 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(44)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(44)(2)
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[40:41], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[42:43], v[vgprValuC+30:vgprValuC+30+1] // C += bias
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw

s_waitcnt lgkmcnt(0)                               // dscnt(0) = 4 - 2 (bias) - 2 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(52)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(52)(2)
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[48:49], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[50:51], v[vgprValuC+34:vgprValuC+34+1] // C += bias
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

v_mov_b32 v32, v8                                  // coord1
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(3)                               // wait for LDS read
buffer_store_dword v12, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 1                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(2)                               // wait for LDS read
buffer_store_dword v14, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 2                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(1)                               // wait for LDS read
buffer_store_dword v16, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 3                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(0)                               // wait for LDS read
buffer_store_dword v18, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End_1                            // jump to end
label_GW_B0_FD0_VW4_GSU1_NonEdgeEnd:
label_GW_B0_FD0_VW4_GSU1_Then:
// edge store (deferred)
s_getpc_b64 s[74:75]                               // addr of next instr
s_add_i32 s76, label_GW_B0_FD0_VW4_Then_Deferred_1, 4 // target branch offset
s_cmp_ge_i32 s76, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_5             // jump when positive
s_abs_i32 s76, s76                                 // abs offset
s_sub_u32 s74, s74, s76                            // sub target branch offset
s_subb_u32 s75, s75, 0                             // sub high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_1
label_ThenDeferredDir_5:
s_add_u32 s74, s74, s76                            // add target branch offset
s_addc_u32 s75, s75, 0                             // add high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_1
/* ============================================================ */
/*  Edge store B0 FD0 VW4 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_FD0_VW4_Then_Deferred_Return_1:
// jump to end
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s63, label_GW_End_1, 4                   // target branch offset
s_cmp_ge_i32 s63, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_5       // jump when positive
s_abs_i32 s63, s63                                 // abs offset
s_sub_u32 s8, s8, s63                              // sub target branch offset
s_subb_u32 s9, s9, 0                               // sub high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End_1
label_ThenDeferredReturnDir_5:
s_add_u32 s8, s8, s63                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End_1
label_GW_B0_FD0_VW4_GSU1_Else:
label_GW_B0_FD0_VW1_GSU1_Else:
label_GW_B0_FD0_VW1_GSU1_Then:
// edge store (deferred)
s_getpc_b64 s[74:75]                               // addr of next instr
s_add_i32 s76, label_GW_B0_FD0_VW1_Then_Deferred_1, 4 // target branch offset
s_cmp_ge_i32 s76, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_4             // jump when positive
s_abs_i32 s76, s76                                 // abs offset
s_sub_u32 s74, s74, s76                            // sub target branch offset
s_subb_u32 s75, s75, 0                             // sub high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_1
label_ThenDeferredDir_4:
s_add_u32 s74, s74, s76                            // add target branch offset
s_addc_u32 s75, s75, 0                             // add high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_1
/* ============================================================ */
/*  Edge store B0 FD0 VW1 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_FD0_VW1_Then_Deferred_Return_1:
// jump to end
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s63, label_GW_End_1, 4                   // target branch offset
s_cmp_ge_i32 s63, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_4       // jump when positive
s_abs_i32 s63, s63                                 // abs offset
s_sub_u32 s8, s8, s63                              // sub target branch offset
s_subb_u32 s9, s9, 0                               // sub high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End_1
label_ThenDeferredReturnDir_4:
s_add_u32 s8, s8, s63                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End_1
label_GW_B1_GSU1:
label_GW_B1_FD0_GSU1:

/* Edge/NonEdge store path check (M): subtile-aligned remainder -> NonEdge paired store; unaligned -> Edge scalar store */
s_and_b32 s74, 127, s[sgprSizeI]                   // s74 = s[sgprSizeI] % 128
s_add_u32 s75, -0x1, s[sgprNumWorkGroups0]
s_cmp_ge_u32 s[sgprWorkGroup0], s75                // wg0 >= nwg0-1 ?
s_cselect_b32 s74, s74, 0                          // myRem = last WG ? rem : 0
s_and_b32 s74, s74, 7                              // myRem % 8 (subtile alignment check)
s_cmpk_gt_u32 s74, 0                               // not subtile-aligned → edge
s_cbranch_scc1 label_GW_B1_FD0_VW4_GSU1_Else       // jump to edge if not subtile-aligned

/* Edge/NonEdge store path check (N (isSize1)): subtile-aligned remainder -> NonEdge paired store; unaligned -> Edge scalar store */
s_mul_hi_u32 s77, s[sgprSizeJ], 89478486           // STATIC_DIV: divisor=96
s_mul_i32 s76, s[sgprSizeJ], 89478486              // tmp = dividend * magic
s_lshr_b64 s[76:77], s[76:77], 33                  // tmp = (dividend * magic) >> shift
s_mov_b32 s75, s76                                 // quotient
s_mul_i32 s76, s75, 96                             // quotient*divisor
s_sub_u32 s74, s[sgprSizeJ], s76                   // rReg = dividend - quotient*divisor
s_add_u32 s75, -0x1, s[sgprNumWorkGroups1]
s_cmp_ge_u32 s[sgprWorkGroup1], s75                // wg1 >= nwg1-1 ?
s_cselect_b32 s74, s74, 0                          // myRem = last WG ? rem : 0
s_and_b32 s74, s74, 0                              // myRem % 1 (subtile alignment check)
s_cmpk_gt_u32 s74, 0                               // not subtile-aligned → edge
s_cbranch_scc1 label_GW_B1_FD0_VW4_GSU1_Then       // jump to edge if not subtile-aligned
label_GW_B1_FD0_VW4_GSU1_NonEdge:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=2 */

/* UseSubtileImpl NonEdge guards: numValidD1Steps (MatrixInstM=16) and numValid16NBlocks */
v_readfirstlane_b32 s8, v[vgprSerial]              // lane 0 serial of this wave
s_lshr_b32 s8, s8, 6                               // waveId = serial >> 6
s_and_b32 s8, s8, 3                                // waveIdM = waveId & (numWavesM-1=3)
/* M-guard: numValidD1Steps = min(ceil(max(validM-waveBase,0)/16), MIWaveTile[0]=2) */
s_mul_i32 s[sgprSubtileMGuard], s[sgprWorkGroup0], 128 // WG0 * MT0
s_mul_i32 s8, s8, 32                               // waveBase = waveIdM * waveGroupM(32)
s_add_u32 s8, s8, s[sgprSubtileMGuard]             // totalMOffset = waveBase + WG0*MT0
s_sub_u32 s[sgprSubtileMGuard], s[sgprSizeI], s8   // validM_wave = SizeI - totalMOffset; SCC=1 if OOB
s_cselect_b32 s[sgprSubtileMGuard], 0, s[sgprSubtileMGuard] // remainder = 0 if OOB
s_min_u32 s8, s[sgprSubtileMGuard], 32             // validM_wave = min(remainder, waveGroupM=32) (precomputed for exec mask)
s_add_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 15 // ceil: remainder + (16-1)
s_lshr_b32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 4 // numValidD1Steps = ceil(remainder / 16)
s_min_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 2 // clamp to MIWaveTile[0]=2
/* N-guard: numValid16NBlocks = min(max(validN-waveBaseN,0), waveSpanN=96) >> 4 */
s_mul_i32 s[sgprSubtileNGuard], s[sgprWorkGroup1], 96 // WG1 * MT1
s_sub_u32 s[sgprSubtileNGuard], s[sgprSizeJ], s[sgprSubtileNGuard] // validN = SizeJ - WG1*MT1
s_sub_u32 s9, s[sgprSubtileNGuard], 96             // validN_wave - waveSpanN; SCC=1 if validN_wave < waveSpanN
s_cselect_b32 s[sgprSubtileNGuard], s[sgprSubtileNGuard], 96 // min(validN_wave, waveSpanN)
/* SubtileStoreAlign8: SubtileNGuard stores clamped (not >>4) for arbitrary N mask */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (0,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_add_lshl_u32 v23, v3, v1, 1                      // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=1, coord0Vgpr=1 (multiple bpe)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 0              // subtile C load: clamped > 0?
s_cselect_b32 s[sgprSrdC+2], BufferOOB, 0          // SrdC+2 = BufferOOB if N valid, else 0
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // subtile C load: numMBlocks > d0=0?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
buffer_load_dwordx2 v[40:41], v23, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v31, v1, s74
v_lshlrev_b32 v31, 0x2, v31                        // Bias address scaled by BPE
v_add_u32 v31, 4224, v31                           // add lds offset
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b128 v[44:47], v31 offset:0                // load Bias
ds_read_b128 v[48:51], v31 offset:1024             // load scaleAlpha
/* (d1,vc1,d0,vc0)=(0,0,1,0) */
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // subtile C load: numMBlocks > d0=1?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
buffer_load_dwordx2 v[42:43], v23, s[sgprSrdC:sgprSrdC+3], 0 offen offset:32 // load C
ds_read_b128 v[52:55], v31 offset:64               // load Bias
ds_read_b128 v[56:59], v31 offset:1088             // load scaleAlpha
v_add_lshl_u32 v11, v5, v1, 1                      // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=1, coord0Vgpr=1 (multiple bpe)
s_mov_b32 s[sgprSrdC+2], BufferOOB                 // restore SrdC+2 after subtile NonEdge C-load OOB gating
v_accvgpr_read_b32 v[vgprValuC+28], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+29], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+30], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+31], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+32], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+33], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+34], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+35], acc7           // copy acc to vreg[7]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* 16bit dwordx4 UseSubtileImpl: compute ds_permute partner-lane address */
v_and_b32 v24, 63, v[vgprSerial]                   // lane_id & (WS-1)
v_and_b32 v28, 63, v[vgprSerial]                   // copy of lane_id
v_permlane32_swap_b32 v24, v24                     // lane XOR 32 swap
s_nop 0                                            // delay after v_permlane32_swap
v_permlane16_swap_b32 v24, v24                     // lane XOR 16 swap
s_mov_b32 s78, 0x0000ffff                          // select lanes 0-15, 32-47
s_mov_b32 s79, 0xffff0000
v_cndmask_b32 v24, v24, v28, s[78:79]              // restore original lane_id for selected lanes
v_lshlrev_b32 v28, 2, v24                          // partner_lane * 4 = ds_permute byte addr

/* 16bit dwordx4: pre-compute lane_group*8 row-byte correction */
v_and_b32 v29, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v29, 4, v29                          // lane_group = lane_id >> 4
v_lshlrev_b32 v29, 3, v29                          // vgprLaneGroupDelta = lane_group * 8

s_waitcnt lgkmcnt(2), vmcnt(1)                     // vlcnt(1) = 2 - 1 (beta) vscnt(0) dscnt(2) = 4 - 1 (bias) - 1 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[48:49], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(48)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[50:51], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(48)(2)
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // C += bias
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw

s_waitcnt 0                                        // vlcnt(0) = 2 - 2 (beta) vscnt(0) dscnt(0) = 4 - 2 (bias) - 2 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[56:57], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(56)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[58:59], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(56)(2)
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+32], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+33], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+34], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+35], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // C += bias
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

v_mov_b32 v32, v8                                  // coord1
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(3)                               // wait for LDS read
buffer_store_dword v12, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 1                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(2)                               // wait for LDS read
buffer_store_dword v14, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 2                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(1)                               // wait for LDS read
buffer_store_dword v16, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 3                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(0)                               // wait for LDS read
buffer_store_dword v18, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Batch #1 (d1,d0,vc1,vc0) = */
/*    (1,0,0,0:vw4); (1,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // subtile C load: clamped > 16?
s_cselect_b32 s[sgprSrdC+2], BufferOOB, 0          // SrdC+2 = BufferOOB if N valid, else 0
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // subtile C load: numMBlocks > d0=0?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
s_mul_i32 s74, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_dwordx2 v[40:41], v23, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
ds_read_b128 v[44:47], v31 offset:0                // load Bias
ds_read_b128 v[48:51], v31 offset:1024             // load scaleAlpha
/* (d1,vc1,d0,vc0)=(1,0,1,0) */
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // subtile C load: numMBlocks > d0=1?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
buffer_load_dwordx2 v[42:43], v23, s[sgprSrdC:sgprSrdC+3], 0 offen offset:32 // load C
ds_read_b128 v[52:55], v31 offset:64               // load Bias
ds_read_b128 v[56:59], v31 offset:1088             // load scaleAlpha
s_mov_b32 s[sgprSrdC+2], BufferOOB                 // restore SrdC+2 after subtile NonEdge C-load OOB gating
v_accvgpr_read_b32 v[vgprValuC+28], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+29], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+30], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+31], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+32], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+33], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+34], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+35], acc15          // copy acc to vreg[15]

/* rC *= alpha batchElements=[(1, 0, 0, 0), (1, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* 16bit dwordx4 UseSubtileImpl: compute ds_permute partner-lane address */
v_and_b32 v24, 63, v[vgprSerial]                   // lane_id & (WS-1)
v_and_b32 v28, 63, v[vgprSerial]                   // copy of lane_id
v_permlane32_swap_b32 v24, v24                     // lane XOR 32 swap
s_nop 0                                            // delay after v_permlane32_swap
v_permlane16_swap_b32 v24, v24                     // lane XOR 16 swap
s_mov_b32 s78, 0x0000ffff                          // select lanes 0-15, 32-47
s_mov_b32 s79, 0xffff0000
v_cndmask_b32 v24, v24, v28, s[78:79]              // restore original lane_id for selected lanes
v_lshlrev_b32 v28, 2, v24                          // partner_lane * 4 = ds_permute byte addr

/* 16bit dwordx4: pre-compute lane_group*8 row-byte correction */
v_and_b32 v29, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v29, 4, v29                          // lane_group = lane_id >> 4
v_lshlrev_b32 v29, 3, v29                          // vgprLaneGroupDelta = lane_group * 8

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1

s_waitcnt lgkmcnt(2), vmcnt(1)                     // vlcnt(1) = 2 - 1 (beta) vscnt(0) dscnt(2) = 4 - 1 (bias) - 1 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[48:49], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(48)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[50:51], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(48)(2)
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // C += bias
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw

s_waitcnt 0                                        // vlcnt(0) = 2 - 2 (beta) vscnt(0) dscnt(0) = 4 - 2 (bias) - 2 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[56:57], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(56)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[58:59], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(56)(2)
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+32], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+33], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+34], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+35], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // C += bias
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

v_mov_b32 v32, v8                                  // coord1
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(3)                               // wait for LDS read
buffer_store_dword v12, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 1                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(2)                               // wait for LDS read
buffer_store_dword v14, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 2                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(1)                               // wait for LDS read
buffer_store_dword v16, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 3                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(0)                               // wait for LDS read
buffer_store_dword v18, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Batch #2 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw4); (2,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // subtile C load: clamped > 32?
s_cselect_b32 s[sgprSrdC+2], BufferOOB, 0          // SrdC+2 = BufferOOB if N valid, else 0
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // subtile C load: numMBlocks > d0=0?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
s_mul_i32 s74, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_dwordx2 v[40:41], v23, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
ds_read_b128 v[44:47], v31 offset:0                // load Bias
ds_read_b128 v[48:51], v31 offset:1024             // load scaleAlpha
/* (d1,vc1,d0,vc0)=(2,0,1,0) */
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // subtile C load: numMBlocks > d0=1?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
buffer_load_dwordx2 v[42:43], v23, s[sgprSrdC:sgprSrdC+3], 0 offen offset:32 // load C
ds_read_b128 v[52:55], v31 offset:64               // load Bias
ds_read_b128 v[56:59], v31 offset:1088             // load scaleAlpha
s_mov_b32 s[sgprSrdC+2], BufferOOB                 // restore SrdC+2 after subtile NonEdge C-load OOB gating
v_accvgpr_read_b32 v[vgprValuC+28], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+29], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+30], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+31], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+32], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+33], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+34], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+35], acc23          // copy acc to vreg[23]

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* 16bit dwordx4 UseSubtileImpl: compute ds_permute partner-lane address */
v_and_b32 v24, 63, v[vgprSerial]                   // lane_id & (WS-1)
v_and_b32 v28, 63, v[vgprSerial]                   // copy of lane_id
v_permlane32_swap_b32 v24, v24                     // lane XOR 32 swap
s_nop 0                                            // delay after v_permlane32_swap
v_permlane16_swap_b32 v24, v24                     // lane XOR 16 swap
s_mov_b32 s78, 0x0000ffff                          // select lanes 0-15, 32-47
s_mov_b32 s79, 0xffff0000
v_cndmask_b32 v24, v24, v28, s[78:79]              // restore original lane_id for selected lanes
v_lshlrev_b32 v28, 2, v24                          // partner_lane * 4 = ds_permute byte addr

/* 16bit dwordx4: pre-compute lane_group*8 row-byte correction */
v_and_b32 v29, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v29, 4, v29                          // lane_group = lane_id >> 4
v_lshlrev_b32 v29, 3, v29                          // vgprLaneGroupDelta = lane_group * 8

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1

s_waitcnt lgkmcnt(2), vmcnt(1)                     // vlcnt(1) = 2 - 1 (beta) vscnt(0) dscnt(2) = 4 - 1 (bias) - 1 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[48:49], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(48)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[50:51], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(48)(2)
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // C += bias
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw

s_waitcnt 0                                        // vlcnt(0) = 2 - 2 (beta) vscnt(0) dscnt(0) = 4 - 2 (bias) - 2 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[56:57], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(56)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[58:59], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(56)(2)
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+32], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+33], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+34], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+35], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // C += bias
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

v_mov_b32 v32, v8                                  // coord1
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(3)                               // wait for LDS read
buffer_store_dword v12, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 1                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(2)                               // wait for LDS read
buffer_store_dword v14, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 2                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(1)                               // wait for LDS read
buffer_store_dword v16, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 3                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(0)                               // wait for LDS read
buffer_store_dword v18, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Batch #3 (d1,d0,vc1,vc0) = */
/*    (3,0,0,0:vw4); (3,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // subtile C load: clamped > 48?
s_cselect_b32 s[sgprSrdC+2], BufferOOB, 0          // SrdC+2 = BufferOOB if N valid, else 0
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // subtile C load: numMBlocks > d0=0?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
s_mul_i32 s74, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_dwordx2 v[40:41], v23, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
ds_read_b128 v[44:47], v31 offset:0                // load Bias
ds_read_b128 v[48:51], v31 offset:1024             // load scaleAlpha
/* (d1,vc1,d0,vc0)=(3,0,1,0) */
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // subtile C load: numMBlocks > d0=1?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
buffer_load_dwordx2 v[42:43], v23, s[sgprSrdC:sgprSrdC+3], 0 offen offset:32 // load C
ds_read_b128 v[52:55], v31 offset:64               // load Bias
ds_read_b128 v[56:59], v31 offset:1088             // load scaleAlpha
s_mov_b32 s[sgprSrdC+2], BufferOOB                 // restore SrdC+2 after subtile NonEdge C-load OOB gating
v_accvgpr_read_b32 v[vgprValuC+28], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+29], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+30], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+31], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+32], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+33], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+34], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+35], acc31          // copy acc to vreg[31]

/* rC *= alpha batchElements=[(3, 0, 0, 0), (3, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* 16bit dwordx4 UseSubtileImpl: compute ds_permute partner-lane address */
v_and_b32 v24, 63, v[vgprSerial]                   // lane_id & (WS-1)
v_and_b32 v28, 63, v[vgprSerial]                   // copy of lane_id
v_permlane32_swap_b32 v24, v24                     // lane XOR 32 swap
s_nop 0                                            // delay after v_permlane32_swap
v_permlane16_swap_b32 v24, v24                     // lane XOR 16 swap
s_mov_b32 s78, 0x0000ffff                          // select lanes 0-15, 32-47
s_mov_b32 s79, 0xffff0000
v_cndmask_b32 v24, v24, v28, s[78:79]              // restore original lane_id for selected lanes
v_lshlrev_b32 v28, 2, v24                          // partner_lane * 4 = ds_permute byte addr

/* 16bit dwordx4: pre-compute lane_group*8 row-byte correction */
v_and_b32 v29, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v29, 4, v29                          // lane_group = lane_id >> 4
v_lshlrev_b32 v29, 3, v29                          // vgprLaneGroupDelta = lane_group * 8

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1

s_waitcnt lgkmcnt(2), vmcnt(1)                     // vlcnt(1) = 2 - 1 (beta) vscnt(0) dscnt(2) = 4 - 1 (bias) - 1 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[48:49], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(48)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[50:51], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(48)(2)
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // C += bias
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw

s_waitcnt 0                                        // vlcnt(0) = 2 - 2 (beta) vscnt(0) dscnt(0) = 4 - 2 (bias) - 2 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[56:57], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(56)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[58:59], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(56)(2)
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+32], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+33], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+34], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+35], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // C += bias
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

v_mov_b32 v32, v8                                  // coord1
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(3)                               // wait for LDS read
buffer_store_dword v12, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 1                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(2)                               // wait for LDS read
buffer_store_dword v14, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 2                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(1)                               // wait for LDS read
buffer_store_dword v16, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 3                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(0)                               // wait for LDS read
buffer_store_dword v18, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Batch #4 (d1,d0,vc1,vc0) = */
/*    (4,0,0,0:vw4); (4,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(4,0,0,0) */
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // subtile C load: clamped > 64?
s_cselect_b32 s[sgprSrdC+2], BufferOOB, 0          // SrdC+2 = BufferOOB if N valid, else 0
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // subtile C load: numMBlocks > d0=0?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
s_mul_i32 s74, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_dwordx2 v[40:41], v23, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
ds_read_b128 v[44:47], v31 offset:0                // load Bias
ds_read_b128 v[48:51], v31 offset:1024             // load scaleAlpha
/* (d1,vc1,d0,vc0)=(4,0,1,0) */
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // subtile C load: numMBlocks > d0=1?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
buffer_load_dwordx2 v[42:43], v23, s[sgprSrdC:sgprSrdC+3], 0 offen offset:32 // load C
ds_read_b128 v[52:55], v31 offset:64               // load Bias
ds_read_b128 v[56:59], v31 offset:1088             // load scaleAlpha
s_mov_b32 s[sgprSrdC+2], BufferOOB                 // restore SrdC+2 after subtile NonEdge C-load OOB gating
v_accvgpr_read_b32 v[vgprValuC+28], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+29], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+30], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+31], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+32], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+33], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+34], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+35], acc39          // copy acc to vreg[39]

/* rC *= alpha batchElements=[(4, 0, 0, 0), (4, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* 16bit dwordx4 UseSubtileImpl: compute ds_permute partner-lane address */
v_and_b32 v24, 63, v[vgprSerial]                   // lane_id & (WS-1)
v_and_b32 v28, 63, v[vgprSerial]                   // copy of lane_id
v_permlane32_swap_b32 v24, v24                     // lane XOR 32 swap
s_nop 0                                            // delay after v_permlane32_swap
v_permlane16_swap_b32 v24, v24                     // lane XOR 16 swap
s_mov_b32 s78, 0x0000ffff                          // select lanes 0-15, 32-47
s_mov_b32 s79, 0xffff0000
v_cndmask_b32 v24, v24, v28, s[78:79]              // restore original lane_id for selected lanes
v_lshlrev_b32 v28, 2, v24                          // partner_lane * 4 = ds_permute byte addr

/* 16bit dwordx4: pre-compute lane_group*8 row-byte correction */
v_and_b32 v29, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v29, 4, v29                          // lane_group = lane_id >> 4
v_lshlrev_b32 v29, 3, v29                          // vgprLaneGroupDelta = lane_group * 8

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1

s_waitcnt lgkmcnt(2), vmcnt(1)                     // vlcnt(1) = 2 - 1 (beta) vscnt(0) dscnt(2) = 4 - 1 (bias) - 1 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[48:49], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(48)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[50:51], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(48)(2)
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // C += bias
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw

s_waitcnt 0                                        // vlcnt(0) = 2 - 2 (beta) vscnt(0) dscnt(0) = 4 - 2 (bias) - 2 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[56:57], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(56)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[58:59], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(56)(2)
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+32], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+33], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+34], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+35], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // C += bias
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

v_mov_b32 v32, v8                                  // coord1
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(3)                               // wait for LDS read
buffer_store_dword v12, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 1                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(2)                               // wait for LDS read
buffer_store_dword v14, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 2                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(1)                               // wait for LDS read
buffer_store_dword v16, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 3                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(0)                               // wait for LDS read
buffer_store_dword v18, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Batch #5 (d1,d0,vc1,vc0) = */
/*    (5,0,0,0:vw4); (5,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(5,0,0,0) */
s_cmpk_gt_u32 s[sgprSubtileNGuard], 80             // subtile C load: clamped > 80?
s_cselect_b32 s[sgprSrdC+2], BufferOOB, 0          // SrdC+2 = BufferOOB if N valid, else 0
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // subtile C load: numMBlocks > d0=0?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
s_mul_i32 s74, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_dwordx2 v[40:41], v23, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
ds_read_b128 v[44:47], v31 offset:0                // load Bias
ds_read_b128 v[48:51], v31 offset:1024             // load scaleAlpha
/* (d1,vc1,d0,vc0)=(5,0,1,0) */
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // subtile C load: numMBlocks > d0=1?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
buffer_load_dwordx2 v[42:43], v23, s[sgprSrdC:sgprSrdC+3], 0 offen offset:32 // load C
ds_read_b128 v[52:55], v31 offset:64               // load Bias
ds_read_b128 v[56:59], v31 offset:1088             // load scaleAlpha
s_mov_b32 s[sgprSrdC+2], BufferOOB                 // restore SrdC+2 after subtile NonEdge C-load OOB gating
v_accvgpr_read_b32 v[vgprValuC+28], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+29], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+30], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+31], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+32], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+33], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+34], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+35], acc47          // copy acc to vreg[47]

/* rC *= alpha batchElements=[(5, 0, 0, 0), (5, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* 16bit dwordx4 UseSubtileImpl: compute ds_permute partner-lane address */
v_and_b32 v24, 63, v[vgprSerial]                   // lane_id & (WS-1)
v_and_b32 v28, 63, v[vgprSerial]                   // copy of lane_id
v_permlane32_swap_b32 v24, v24                     // lane XOR 32 swap
s_nop 0                                            // delay after v_permlane32_swap
v_permlane16_swap_b32 v24, v24                     // lane XOR 16 swap
s_mov_b32 s78, 0x0000ffff                          // select lanes 0-15, 32-47
s_mov_b32 s79, 0xffff0000
v_cndmask_b32 v24, v24, v28, s[78:79]              // restore original lane_id for selected lanes
v_lshlrev_b32 v28, 2, v24                          // partner_lane * 4 = ds_permute byte addr

/* 16bit dwordx4: pre-compute lane_group*8 row-byte correction */
v_and_b32 v29, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v29, 4, v29                          // lane_group = lane_id >> 4
v_lshlrev_b32 v29, 3, v29                          // vgprLaneGroupDelta = lane_group * 8

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1

s_waitcnt lgkmcnt(2), vmcnt(1)                     // vlcnt(1) = 2 - 1 (beta) vscnt(0) dscnt(2) = 4 - 1 (bias) - 1 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[48:49], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(48)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[50:51], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(48)(2)
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // C += bias
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw

s_waitcnt 0                                        // vlcnt(0) = 2 - 2 (beta) vscnt(0) dscnt(0) = 4 - 2 (bias) - 2 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[56:57], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(56)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[58:59], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(56)(2)
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+32], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+33], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+34], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+35], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // C += bias
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

v_mov_b32 v32, v8                                  // coord1
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(3)                               // wait for LDS read
buffer_store_dword v12, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 1                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(2)                               // wait for LDS read
buffer_store_dword v14, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 2                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(1)                               // wait for LDS read
buffer_store_dword v16, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v32, v8, 3                               // coord1 += nColPerLoad
v_mul_lo_u32 v32, v32, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v32, v32, v6, 0x1                   // global write D address
s_waitcnt lgkmcnt(0)                               // wait for LDS read
buffer_store_dword v18, v32, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End_1                            // jump to end
label_GW_B1_FD0_VW4_GSU1_NonEdgeEnd:
label_GW_B1_FD0_VW4_GSU1_Then:
// edge store (deferred)
s_getpc_b64 s[74:75]                               // addr of next instr
s_add_i32 s76, label_GW_B1_FD0_VW4_Then_Deferred, 4 // target branch offset
s_cmp_ge_i32 s76, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_3             // jump when positive
s_abs_i32 s76, s76                                 // abs offset
s_sub_u32 s74, s74, s76                            // sub target branch offset
s_subb_u32 s75, s75, 0                             // sub high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B1_FD0_VW4_Then_Deferred
label_ThenDeferredDir_3:
s_add_u32 s74, s74, s76                            // add target branch offset
s_addc_u32 s75, s75, 0                             // add high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B1_FD0_VW4_Then_Deferred
/* ============================================================ */
/*  Edge store B1 FD0 VW4 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B1_FD0_VW4_Then_Deferred_Return:
// jump to end
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s63, label_GW_End_1, 4                   // target branch offset
s_cmp_ge_i32 s63, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_3       // jump when positive
s_abs_i32 s63, s63                                 // abs offset
s_sub_u32 s8, s8, s63                              // sub target branch offset
s_subb_u32 s9, s9, 0                               // sub high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End_1
label_ThenDeferredReturnDir_3:
s_add_u32 s8, s8, s63                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End_1
label_GW_B1_FD0_VW4_GSU1_Else:
label_GW_B1_FD0_VW1_GSU1_Else:
label_GW_B1_FD0_VW1_GSU1_Then:
// edge store (deferred)
s_getpc_b64 s[74:75]                               // addr of next instr
s_add_i32 s76, label_GW_B1_FD0_VW1_Then_Deferred, 4 // target branch offset
s_cmp_ge_i32 s76, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_2             // jump when positive
s_abs_i32 s76, s76                                 // abs offset
s_sub_u32 s74, s74, s76                            // sub target branch offset
s_subb_u32 s75, s75, 0                             // sub high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B1_FD0_VW1_Then_Deferred
label_ThenDeferredDir_2:
s_add_u32 s74, s74, s76                            // add target branch offset
s_addc_u32 s75, s75, 0                             // add high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B1_FD0_VW1_Then_Deferred
/* ============================================================ */
/*  Edge store B1 FD0 VW1 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B1_FD0_VW1_Then_Deferred_Return:
// jump to end
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s63, label_GW_End_1, 4                   // target branch offset
s_cmp_ge_i32 s63, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_2       // jump when positive
s_abs_i32 s63, s63                                 // abs offset
s_sub_u32 s8, s8, s63                              // sub target branch offset
s_subb_u32 s9, s9, 0                               // sub high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End_1
label_ThenDeferredReturnDir_2:
s_add_u32 s8, s8, s63                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End_1
label_SK_Partials_1:
label_GW_Partials_E0:
// writePartials (deferred)
s_getpc_b64 s[74:75]                               // addr of next instr
s_add_i32 s76, label_GW_Partials_E0_Deferred, 4    // target branch offset
s_add_u32 s74, s74, s76                            // add target branch offset
s_addc_u32 s75, s75, 0                             // add high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_Partials_E0_Deferred
/* ============================================================ */
/*  WritePartials block deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_Partials_E0_Deferred_Return:
s_branch label_GW_End_1                            // jump to end
label_GW_End_1:
s_mov_b32 s[sgprAlpha], s62                        // Restore alpha value
label_PersistentLoopClose:
s_cmp_ge_u32 s[sgprPersistentIteration], s[sgprPersistentIterationEnd] // Check whether assigned work is exhausted
s_cbranch_scc1 label_StaticGrid_CloseDone
s_waitcnt lgkmcnt(0)                               // finish LDS reads before next persistent tile
s_barrier                                          // Sync before persistent re-entry
s_getpc_b64 s[74:75]                               // addr of next instr
s_add_i32 s76, label_PersistentLoopStart, 4        // target branch offset
s_abs_i32 s76, s76                                 // abs offset
s_sub_u32 s74, s74, s76                            // sub target branch offset
s_subb_u32 s75, s75, 0                             // sub high and carry
s_setpc_b64 s[74:75]                               // branch to label_PersistentLoopStart
label_StaticGrid_CloseDone:
// persistent loop done, skip deferred blocks
s_getpc_b64 s[74:75]                               // addr of next instr
s_add_i32 s76, label_KernelEnd, 4                  // target branch offset
s_add_u32 s74, s74, s76                            // add target branch offset
s_addc_u32 s75, s75, 0                             // add high and carry
s_setpc_b64 s[74:75]                               // branch to label_KernelEnd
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

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=28 */
s_mov_b64 s[sgprSrdWS:sgprSrdWS+1], s[sgprAddressWS:sgprAddressWS+1]
s_mov_b32 s[sgprSrdWS+2], BufferOOB
s_mov_b32 s[sgprSrdWS+3], Srd127_96

s_mul_i32 s74, 0xc000, s8                          // Offset to correct partials tile (low word)
s_mul_hi_u32 s63, 0xc000, s8                       // partials tile offset (high word) for 64-bit SRD
s_add_u32 s[sgprSrdWS+0], s[sgprSrdWS+0], s74      // add lo to SRD
s_addc_u32 s[sgprSrdWS+1], s[sgprSrdWS+1], s63     // add hi (offset high word + lo carry) to SRD
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 */

/******************************************/
/* Fixup Batch #0 (d1,d0,vc1,vc0) =       */
/*      (0,0,0,0:vw4); (0,1,0,0:vw4); (1,0,0,0:vw4); (1,1,0,0:vw4); (2,0,0,0:vw4); (2,1,0,0:vw4); (3,0,0,0:vw4); (3,1,0,0:vw4); (4,0,0,0:vw4); (4,1,0,0:vw4); (5,0,0,0:vw4); (5,1,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_lshlrev_b32 v23, 4, v[vgprSerial]                // v23 = v[vgprSerial] * 16
s_mov_b32 s74, 0                                   // Init sgpr offset
buffer_load_dwordx4 v[80:83], v23, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // load WS
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_load_dwordx4 v[84:87], v23, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // load WS
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_load_dwordx4 v[88:91], v23, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // load WS
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_load_dwordx4 v[92:95], v23, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // load WS
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_load_dwordx4 v[96:99], v23, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // load WS
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_load_dwordx4 v[100:103], v23, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // load WS
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_load_dwordx4 v[104:107], v23, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // load WS
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_load_dwordx4 v[108:111], v23, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // load WS
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_load_dwordx4 v[112:115], v23, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // load WS
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_load_dwordx4 v[116:119], v23, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // load WS
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_load_dwordx4 v[120:123], v23, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // load WS
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_load_dwordx4 v[124:127], v23, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // load WS
v_accvgpr_read_b32 v[vgprValuC+28], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+29], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+30], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+31], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+32], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+33], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+34], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+35], acc7           // copy acc to vreg[7]
v_accvgpr_read_b32 v[vgprValuC+36], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+37], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+38], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+39], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+40], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+41], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+42], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+43], acc15          // copy acc to vreg[15]
v_accvgpr_read_b32 v[vgprValuC+44], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+45], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+46], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+47], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+48], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+49], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+50], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+51], acc23          // copy acc to vreg[23]
v_accvgpr_read_b32 v[vgprValuC+52], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+53], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+54], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+55], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+56], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+57], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+58], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+59], acc31          // copy acc to vreg[31]
v_accvgpr_read_b32 v[vgprValuC+60], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+61], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+62], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+63], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+64], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+65], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+66], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+67], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+68], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+69], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+70], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+71], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+72], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+73], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+74], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+75], acc47          // copy acc to vreg[47]
s_nop 1                                            // 2 wait states required before reading vgpr

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

s_waitcnt vmcnt(11)                                // wait C (interleaved) 11 = 12 - 0 + 0 - 1
v_add_f32 v[vgprValuC+28], v[vgprValuC+28], v80    // accum partials
v_add_f32 v[vgprValuC+29], v[vgprValuC+29], v81    // accum partials
v_add_f32 v[vgprValuC+30], v[vgprValuC+30], v82    // accum partials
v_add_f32 v[vgprValuC+31], v[vgprValuC+31], v83    // accum partials

s_waitcnt vmcnt(10)                                // wait C (interleaved) 10 = 12 - 1 + 0 - 1
v_add_f32 v[vgprValuC+32], v[vgprValuC+32], v84    // accum partials
v_add_f32 v[vgprValuC+33], v[vgprValuC+33], v85    // accum partials
v_add_f32 v[vgprValuC+34], v[vgprValuC+34], v86    // accum partials
v_add_f32 v[vgprValuC+35], v[vgprValuC+35], v87    // accum partials

s_waitcnt vmcnt(9)                                 // wait C (interleaved) 9 = 12 - 2 + 0 - 1
v_add_f32 v[vgprValuC+36], v[vgprValuC+36], v88    // accum partials
v_add_f32 v[vgprValuC+37], v[vgprValuC+37], v89    // accum partials
v_add_f32 v[vgprValuC+38], v[vgprValuC+38], v90    // accum partials
v_add_f32 v[vgprValuC+39], v[vgprValuC+39], v91    // accum partials

s_waitcnt vmcnt(8)                                 // wait C (interleaved) 8 = 12 - 3 + 0 - 1
v_add_f32 v[vgprValuC+40], v[vgprValuC+40], v92    // accum partials
v_add_f32 v[vgprValuC+41], v[vgprValuC+41], v93    // accum partials
v_add_f32 v[vgprValuC+42], v[vgprValuC+42], v94    // accum partials
v_add_f32 v[vgprValuC+43], v[vgprValuC+43], v95    // accum partials

s_waitcnt vmcnt(7)                                 // wait C (interleaved) 7 = 12 - 4 + 0 - 1
v_add_f32 v[vgprValuC+44], v[vgprValuC+44], v96    // accum partials
v_add_f32 v[vgprValuC+45], v[vgprValuC+45], v97    // accum partials
v_add_f32 v[vgprValuC+46], v[vgprValuC+46], v98    // accum partials
v_add_f32 v[vgprValuC+47], v[vgprValuC+47], v99    // accum partials

s_waitcnt vmcnt(6)                                 // wait C (interleaved) 6 = 12 - 5 + 0 - 1
v_add_f32 v[vgprValuC+48], v[vgprValuC+48], v100   // accum partials
v_add_f32 v[vgprValuC+49], v[vgprValuC+49], v101   // accum partials
v_add_f32 v[vgprValuC+50], v[vgprValuC+50], v102   // accum partials
v_add_f32 v[vgprValuC+51], v[vgprValuC+51], v103   // accum partials

s_waitcnt vmcnt(5)                                 // wait C (interleaved) 5 = 12 - 6 + 0 - 1
v_add_f32 v[vgprValuC+52], v[vgprValuC+52], v104   // accum partials
v_add_f32 v[vgprValuC+53], v[vgprValuC+53], v105   // accum partials
v_add_f32 v[vgprValuC+54], v[vgprValuC+54], v106   // accum partials
v_add_f32 v[vgprValuC+55], v[vgprValuC+55], v107   // accum partials

s_waitcnt vmcnt(4)                                 // wait C (interleaved) 4 = 12 - 7 + 0 - 1
v_add_f32 v[vgprValuC+56], v[vgprValuC+56], v108   // accum partials
v_add_f32 v[vgprValuC+57], v[vgprValuC+57], v109   // accum partials
v_add_f32 v[vgprValuC+58], v[vgprValuC+58], v110   // accum partials
v_add_f32 v[vgprValuC+59], v[vgprValuC+59], v111   // accum partials

s_waitcnt vmcnt(3)                                 // wait C (interleaved) 3 = 12 - 8 + 0 - 1
v_add_f32 v[vgprValuC+60], v[vgprValuC+60], v112   // accum partials
v_add_f32 v[vgprValuC+61], v[vgprValuC+61], v113   // accum partials
v_add_f32 v[vgprValuC+62], v[vgprValuC+62], v114   // accum partials
v_add_f32 v[vgprValuC+63], v[vgprValuC+63], v115   // accum partials

s_waitcnt vmcnt(2)                                 // wait C (interleaved) 2 = 12 - 9 + 0 - 1
v_add_f32 v[vgprValuC+64], v[vgprValuC+64], v116   // accum partials
v_add_f32 v[vgprValuC+65], v[vgprValuC+65], v117   // accum partials
v_add_f32 v[vgprValuC+66], v[vgprValuC+66], v118   // accum partials
v_add_f32 v[vgprValuC+67], v[vgprValuC+67], v119   // accum partials

s_waitcnt vmcnt(1)                                 // wait C (interleaved) 1 = 12 - 10 + 0 - 1
v_add_f32 v[vgprValuC+68], v[vgprValuC+68], v120   // accum partials
v_add_f32 v[vgprValuC+69], v[vgprValuC+69], v121   // accum partials
v_add_f32 v[vgprValuC+70], v[vgprValuC+70], v122   // accum partials
v_add_f32 v[vgprValuC+71], v[vgprValuC+71], v123   // accum partials

s_waitcnt vmcnt(0)                                 // wait C (interleaved) 0 = 12 - 11 + 0 - 1
v_add_f32 v[vgprValuC+72], v[vgprValuC+72], v124   // accum partials
v_add_f32 v[vgprValuC+73], v[vgprValuC+73], v125   // accum partials
v_add_f32 v[vgprValuC+74], v[vgprValuC+74], v126   // accum partials
v_add_f32 v[vgprValuC+75], v[vgprValuC+75], v127   // accum partials
v_accvgpr_write_b32 acc0, v[vgprValuC+28]          // copy vreg[0] to acc
v_accvgpr_write_b32 acc1, v[vgprValuC+29]          // copy vreg[1] to acc
v_accvgpr_write_b32 acc2, v[vgprValuC+30]          // copy vreg[2] to acc
v_accvgpr_write_b32 acc3, v[vgprValuC+31]          // copy vreg[3] to acc
v_accvgpr_write_b32 acc4, v[vgprValuC+32]          // copy vreg[4] to acc
v_accvgpr_write_b32 acc5, v[vgprValuC+33]          // copy vreg[5] to acc
v_accvgpr_write_b32 acc6, v[vgprValuC+34]          // copy vreg[6] to acc
v_accvgpr_write_b32 acc7, v[vgprValuC+35]          // copy vreg[7] to acc
v_accvgpr_write_b32 acc8, v[vgprValuC+36]          // copy vreg[8] to acc
v_accvgpr_write_b32 acc9, v[vgprValuC+37]          // copy vreg[9] to acc
v_accvgpr_write_b32 acc10, v[vgprValuC+38]         // copy vreg[10] to acc
v_accvgpr_write_b32 acc11, v[vgprValuC+39]         // copy vreg[11] to acc
v_accvgpr_write_b32 acc12, v[vgprValuC+40]         // copy vreg[12] to acc
v_accvgpr_write_b32 acc13, v[vgprValuC+41]         // copy vreg[13] to acc
v_accvgpr_write_b32 acc14, v[vgprValuC+42]         // copy vreg[14] to acc
v_accvgpr_write_b32 acc15, v[vgprValuC+43]         // copy vreg[15] to acc
v_accvgpr_write_b32 acc16, v[vgprValuC+44]         // copy vreg[16] to acc
v_accvgpr_write_b32 acc17, v[vgprValuC+45]         // copy vreg[17] to acc
v_accvgpr_write_b32 acc18, v[vgprValuC+46]         // copy vreg[18] to acc
v_accvgpr_write_b32 acc19, v[vgprValuC+47]         // copy vreg[19] to acc
v_accvgpr_write_b32 acc20, v[vgprValuC+48]         // copy vreg[20] to acc
v_accvgpr_write_b32 acc21, v[vgprValuC+49]         // copy vreg[21] to acc
v_accvgpr_write_b32 acc22, v[vgprValuC+50]         // copy vreg[22] to acc
v_accvgpr_write_b32 acc23, v[vgprValuC+51]         // copy vreg[23] to acc
v_accvgpr_write_b32 acc24, v[vgprValuC+52]         // copy vreg[24] to acc
v_accvgpr_write_b32 acc25, v[vgprValuC+53]         // copy vreg[25] to acc
v_accvgpr_write_b32 acc26, v[vgprValuC+54]         // copy vreg[26] to acc
v_accvgpr_write_b32 acc27, v[vgprValuC+55]         // copy vreg[27] to acc
v_accvgpr_write_b32 acc28, v[vgprValuC+56]         // copy vreg[28] to acc
v_accvgpr_write_b32 acc29, v[vgprValuC+57]         // copy vreg[29] to acc
v_accvgpr_write_b32 acc30, v[vgprValuC+58]         // copy vreg[30] to acc
v_accvgpr_write_b32 acc31, v[vgprValuC+59]         // copy vreg[31] to acc
v_accvgpr_write_b32 acc32, v[vgprValuC+60]         // copy vreg[32] to acc
v_accvgpr_write_b32 acc33, v[vgprValuC+61]         // copy vreg[33] to acc
v_accvgpr_write_b32 acc34, v[vgprValuC+62]         // copy vreg[34] to acc
v_accvgpr_write_b32 acc35, v[vgprValuC+63]         // copy vreg[35] to acc
v_accvgpr_write_b32 acc36, v[vgprValuC+64]         // copy vreg[36] to acc
v_accvgpr_write_b32 acc37, v[vgprValuC+65]         // copy vreg[37] to acc
v_accvgpr_write_b32 acc38, v[vgprValuC+66]         // copy vreg[38] to acc
v_accvgpr_write_b32 acc39, v[vgprValuC+67]         // copy vreg[39] to acc
v_accvgpr_write_b32 acc40, v[vgprValuC+68]         // copy vreg[40] to acc
v_accvgpr_write_b32 acc41, v[vgprValuC+69]         // copy vreg[41] to acc
v_accvgpr_write_b32 acc42, v[vgprValuC+70]         // copy vreg[42] to acc
v_accvgpr_write_b32 acc43, v[vgprValuC+71]         // copy vreg[43] to acc
v_accvgpr_write_b32 acc44, v[vgprValuC+72]         // copy vreg[44] to acc
v_accvgpr_write_b32 acc45, v[vgprValuC+73]         // copy vreg[45] to acc
v_accvgpr_write_b32 acc46, v[vgprValuC+74]         // copy vreg[46] to acc
v_accvgpr_write_b32 acc47, v[vgprValuC+75]         // copy vreg[47] to acc
s_nop 1                                            // 2 wait states required before reading vgpr
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// return from deferred fixup block
s_getpc_b64 s[74:75]                               // addr of next instr
s_add_i32 s76, label_Fixup_E0_Deferred_Return, 4   // target branch offset
s_cmp_ge_i32 s76, 0                                // check positive or negative
s_cbranch_scc1 label_FixupDeferredReturnDir        // jump when positive
s_abs_i32 s76, s76                                 // abs offset
s_sub_u32 s74, s74, s76                            // sub target branch offset
s_subb_u32 s75, s75, 0                             // sub high and carry
s_setpc_b64 s[74:75]                               // branch to label_Fixup_E0_Deferred_Return
label_FixupDeferredReturnDir:
s_add_u32 s74, s74, s76                            // add target branch offset
s_addc_u32 s75, s75, 0                             // add high and carry
s_setpc_b64 s[74:75]                               // branch to label_Fixup_E0_Deferred_Return
label_GW_B0_FD0_VW1_Then_Deferred:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=8 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw1); (0,0,0,1:vw1); (0,0,0,2:vw1); (0,0,0,3:vw1); (0,1,0,0:vw1); (0,1,0,1:vw1); (0,1,0,2:vw1); (0,1,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_add_lshl_u32 v37, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(0,0,0,1) */
v_add_co_u32 v20, vcc, v1, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v38, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(0,0,0,2) */
v_add_co_u32 v20, vcc, v1, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v39, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(0,0,0,3) */
v_add_co_u32 v20, vcc, v1, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v40, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(0,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v41, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(0,0,1,1) */
v_add_co_u32 v20, vcc, v1, 17                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v42, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(0,0,1,2) */
v_add_co_u32 v20, vcc, v1, 18                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v43, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(0,0,1,3) */
v_add_co_u32 v20, vcc, v1, 19                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v44, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+7], acc0            // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+19], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+27], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+28], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+29], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+30], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+31], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+32], acc7           // copy acc to vreg[7]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 0, 0, 1), (0, 0, 0, 2), (0, 0, 0, 3), (0, 1, 0, 0), (0, 1, 0, 1), (0, 1, 0, 2), (0, 1, 0, 3)] */

/* apply mask, calc new C and issue writes */
ds_write_b32 v9, v11 offset:0                      // storeRemap lw
ds_write_b32 v9, v23 offset:4                      // storeRemap lw
ds_write_b32 v9, v31 offset:8                      // storeRemap lw
ds_write_b32 v9, v32 offset:12                     // storeRemap lw
ds_write_b32 v9, v33 offset:64                     // storeRemap lw
ds_write_b32 v9, v34 offset:68                     // storeRemap lw
ds_write_b32 v9, v35 offset:72                     // storeRemap lw
ds_write_b32 v9, v36 offset:76                     // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b64 v[12:13], v10 offset:0                 // storeRemap lr
ds_read_b64 v[14:15], v10 offset:528               // storeRemap lr
ds_read_b64 v[16:17], v10 offset:1056              // storeRemap lr
ds_read_b64 v[18:19], v10 offset:1584              // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v13, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v15, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v17, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v19, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (1,0,0,0:vw1); (1,0,0,1:vw1); (1,0,0,2:vw1); (1,0,0,3:vw1); (1,1,0,0:vw1); (1,1,0,1:vw1); (1,1,0,2:vw1); (1,1,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
v_add_lshl_u32 v37, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(1,0,0,1) */
v_add_co_u32 v20, vcc, v1, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v38, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(1,0,0,2) */
v_add_co_u32 v20, vcc, v1, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v39, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(1,0,0,3) */
v_add_co_u32 v20, vcc, v1, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v40, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(1,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v41, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(1,0,1,1) */
v_add_co_u32 v20, vcc, v1, 17                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v42, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(1,0,1,2) */
v_add_co_u32 v20, vcc, v1, 18                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v43, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(1,0,1,3) */
v_add_co_u32 v20, vcc, v1, 19                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v44, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+7], acc8            // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+19], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+27], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+28], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+29], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+30], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+31], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+32], acc15          // copy acc to vreg[15]

/* rC *= alpha batchElements=[(1, 0, 0, 0), (1, 0, 0, 1), (1, 0, 0, 2), (1, 0, 0, 3), (1, 1, 0, 0), (1, 1, 0, 1), (1, 1, 0, 2), (1, 1, 0, 3)] */

/* apply mask, calc new C and issue writes */

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
ds_write_b32 v9, v11 offset:0                      // storeRemap lw
ds_write_b32 v9, v23 offset:4                      // storeRemap lw
ds_write_b32 v9, v31 offset:8                      // storeRemap lw
ds_write_b32 v9, v32 offset:12                     // storeRemap lw
ds_write_b32 v9, v33 offset:64                     // storeRemap lw
ds_write_b32 v9, v34 offset:68                     // storeRemap lw
ds_write_b32 v9, v35 offset:72                     // storeRemap lw
ds_write_b32 v9, v36 offset:76                     // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b64 v[12:13], v10 offset:0                 // storeRemap lr
ds_read_b64 v[14:15], v10 offset:528               // storeRemap lr
ds_read_b64 v[16:17], v10 offset:1056              // storeRemap lr
ds_read_b64 v[18:19], v10 offset:1584              // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v13, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v15, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v17, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v19, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #2 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw1); (2,0,0,1:vw1); (2,0,0,2:vw1); (2,0,0,3:vw1); (2,1,0,0:vw1); (2,1,0,1:vw1); (2,1,0,2:vw1); (2,1,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
v_add_lshl_u32 v37, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(2,0,0,1) */
v_add_co_u32 v20, vcc, v1, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v38, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(2,0,0,2) */
v_add_co_u32 v20, vcc, v1, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v39, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(2,0,0,3) */
v_add_co_u32 v20, vcc, v1, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v40, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(2,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v41, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(2,0,1,1) */
v_add_co_u32 v20, vcc, v1, 17                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v42, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(2,0,1,2) */
v_add_co_u32 v20, vcc, v1, 18                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v43, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(2,0,1,3) */
v_add_co_u32 v20, vcc, v1, 19                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v44, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+7], acc16           // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+19], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+27], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+28], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+29], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+30], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+31], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+32], acc23          // copy acc to vreg[23]

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 0, 0, 1), (2, 0, 0, 2), (2, 0, 0, 3), (2, 1, 0, 0), (2, 1, 0, 1), (2, 1, 0, 2), (2, 1, 0, 3)] */

/* apply mask, calc new C and issue writes */

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
ds_write_b32 v9, v11 offset:0                      // storeRemap lw
ds_write_b32 v9, v23 offset:4                      // storeRemap lw
ds_write_b32 v9, v31 offset:8                      // storeRemap lw
ds_write_b32 v9, v32 offset:12                     // storeRemap lw
ds_write_b32 v9, v33 offset:64                     // storeRemap lw
ds_write_b32 v9, v34 offset:68                     // storeRemap lw
ds_write_b32 v9, v35 offset:72                     // storeRemap lw
ds_write_b32 v9, v36 offset:76                     // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b64 v[12:13], v10 offset:0                 // storeRemap lr
ds_read_b64 v[14:15], v10 offset:528               // storeRemap lr
ds_read_b64 v[16:17], v10 offset:1056              // storeRemap lr
ds_read_b64 v[18:19], v10 offset:1584              // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v13, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v15, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v17, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v19, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #3 (d1,d0,vc1,vc0) = */
/*    (3,0,0,0:vw1); (3,0,0,1:vw1); (3,0,0,2:vw1); (3,0,0,3:vw1); (3,1,0,0:vw1); (3,1,0,1:vw1); (3,1,0,2:vw1); (3,1,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
v_add_lshl_u32 v37, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(3,0,0,1) */
v_add_co_u32 v20, vcc, v1, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v38, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(3,0,0,2) */
v_add_co_u32 v20, vcc, v1, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v39, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(3,0,0,3) */
v_add_co_u32 v20, vcc, v1, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v40, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(3,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v41, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(3,0,1,1) */
v_add_co_u32 v20, vcc, v1, 17                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v42, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(3,0,1,2) */
v_add_co_u32 v20, vcc, v1, 18                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v43, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(3,0,1,3) */
v_add_co_u32 v20, vcc, v1, 19                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v44, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+7], acc24           // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+19], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+27], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+28], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+29], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+30], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+31], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+32], acc31          // copy acc to vreg[31]

/* rC *= alpha batchElements=[(3, 0, 0, 0), (3, 0, 0, 1), (3, 0, 0, 2), (3, 0, 0, 3), (3, 1, 0, 0), (3, 1, 0, 1), (3, 1, 0, 2), (3, 1, 0, 3)] */

/* apply mask, calc new C and issue writes */

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
ds_write_b32 v9, v11 offset:0                      // storeRemap lw
ds_write_b32 v9, v23 offset:4                      // storeRemap lw
ds_write_b32 v9, v31 offset:8                      // storeRemap lw
ds_write_b32 v9, v32 offset:12                     // storeRemap lw
ds_write_b32 v9, v33 offset:64                     // storeRemap lw
ds_write_b32 v9, v34 offset:68                     // storeRemap lw
ds_write_b32 v9, v35 offset:72                     // storeRemap lw
ds_write_b32 v9, v36 offset:76                     // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b64 v[12:13], v10 offset:0                 // storeRemap lr
ds_read_b64 v[14:15], v10 offset:528               // storeRemap lr
ds_read_b64 v[16:17], v10 offset:1056              // storeRemap lr
ds_read_b64 v[18:19], v10 offset:1584              // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v13, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v15, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v17, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v19, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #4 (d1,d0,vc1,vc0) = */
/*    (4,0,0,0:vw1); (4,0,0,1:vw1); (4,0,0,2:vw1); (4,0,0,3:vw1); (4,1,0,0:vw1); (4,1,0,1:vw1); (4,1,0,2:vw1); (4,1,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(4,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
v_add_lshl_u32 v37, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(4,0,0,1) */
v_add_co_u32 v20, vcc, v1, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v38, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(4,0,0,2) */
v_add_co_u32 v20, vcc, v1, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v39, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(4,0,0,3) */
v_add_co_u32 v20, vcc, v1, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v40, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(4,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v41, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(4,0,1,1) */
v_add_co_u32 v20, vcc, v1, 17                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v42, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(4,0,1,2) */
v_add_co_u32 v20, vcc, v1, 18                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v43, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(4,0,1,3) */
v_add_co_u32 v20, vcc, v1, 19                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v44, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+7], acc32           // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+19], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+27], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+28], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+29], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+30], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+31], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+32], acc39          // copy acc to vreg[39]

/* rC *= alpha batchElements=[(4, 0, 0, 0), (4, 0, 0, 1), (4, 0, 0, 2), (4, 0, 0, 3), (4, 1, 0, 0), (4, 1, 0, 1), (4, 1, 0, 2), (4, 1, 0, 3)] */

/* apply mask, calc new C and issue writes */

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
ds_write_b32 v9, v11 offset:0                      // storeRemap lw
ds_write_b32 v9, v23 offset:4                      // storeRemap lw
ds_write_b32 v9, v31 offset:8                      // storeRemap lw
ds_write_b32 v9, v32 offset:12                     // storeRemap lw
ds_write_b32 v9, v33 offset:64                     // storeRemap lw
ds_write_b32 v9, v34 offset:68                     // storeRemap lw
ds_write_b32 v9, v35 offset:72                     // storeRemap lw
ds_write_b32 v9, v36 offset:76                     // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b64 v[12:13], v10 offset:0                 // storeRemap lr
ds_read_b64 v[14:15], v10 offset:528               // storeRemap lr
ds_read_b64 v[16:17], v10 offset:1056              // storeRemap lr
ds_read_b64 v[18:19], v10 offset:1584              // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v13, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v15, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v17, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v19, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #5 (d1,d0,vc1,vc0) = */
/*    (5,0,0,0:vw1); (5,0,0,1:vw1); (5,0,0,2:vw1); (5,0,0,3:vw1); (5,1,0,0:vw1); (5,1,0,1:vw1); (5,1,0,2:vw1); (5,1,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(5,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
v_add_lshl_u32 v37, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(5,0,0,1) */
v_add_co_u32 v20, vcc, v1, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v38, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(5,0,0,2) */
v_add_co_u32 v20, vcc, v1, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v39, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(5,0,0,3) */
v_add_co_u32 v20, vcc, v1, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v40, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(5,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v41, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(5,0,1,1) */
v_add_co_u32 v20, vcc, v1, 17                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v42, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(5,0,1,2) */
v_add_co_u32 v20, vcc, v1, 18                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v43, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(5,0,1,3) */
v_add_co_u32 v20, vcc, v1, 19                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v44, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+7], acc40           // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+19], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+27], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+28], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+29], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+30], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+31], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+32], acc47          // copy acc to vreg[47]

/* rC *= alpha batchElements=[(5, 0, 0, 0), (5, 0, 0, 1), (5, 0, 0, 2), (5, 0, 0, 3), (5, 1, 0, 0), (5, 1, 0, 1), (5, 1, 0, 2), (5, 1, 0, 3)] */

/* apply mask, calc new C and issue writes */

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
ds_write_b32 v9, v11 offset:0                      // storeRemap lw
ds_write_b32 v9, v23 offset:4                      // storeRemap lw
ds_write_b32 v9, v31 offset:8                      // storeRemap lw
ds_write_b32 v9, v32 offset:12                     // storeRemap lw
ds_write_b32 v9, v33 offset:64                     // storeRemap lw
ds_write_b32 v9, v34 offset:68                     // storeRemap lw
ds_write_b32 v9, v35 offset:72                     // storeRemap lw
ds_write_b32 v9, v36 offset:76                     // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b64 v[12:13], v10 offset:0                 // storeRemap lr
ds_read_b64 v[14:15], v10 offset:528               // storeRemap lr
ds_read_b64 v[16:17], v10 offset:1056              // storeRemap lr
ds_read_b64 v[18:19], v10 offset:1584              // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v13, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v15, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v17, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v19, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[74:75]                               // addr of next instr
s_add_i32 s76, label_GW_B0_FD0_VW1_Then_Deferred_Return, 4 // target branch offset
s_cmp_ge_i32 s76, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir             // jump when positive
s_abs_i32 s76, s76                                 // abs offset
s_sub_u32 s74, s74, s76                            // sub target branch offset
s_subb_u32 s75, s75, 0                             // sub high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_Return
label_DeferredReturnDir:
s_add_u32 s74, s74, s76                            // add target branch offset
s_addc_u32 s75, s75, 0                             // add high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_Return
label_GW_B0_FD0_VW4_Then_Deferred:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=2 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (0,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_add_lshl_u32 v11, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(0,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v23, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+28], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+29], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+30], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+31], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+32], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+33], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+34], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+35], acc7           // copy acc to vreg[7]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 1, 0, 0)] */

/* apply mask, calc new C and issue writes */
ds_write_b128 v9, v[32:35] offset:0                // storeRemap lw
ds_write_b128 v9, v[36:39] offset:64               // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b64 v[12:13], v10 offset:0                 // storeRemap lr
ds_read_b64 v[14:15], v10 offset:528               // storeRemap lr
ds_read_b64 v[16:17], v10 offset:1056              // storeRemap lr
ds_read_b64 v[18:19], v10 offset:1584              // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v13, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v15, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v17, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v19, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (1,0,0,0:vw4); (1,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
v_add_lshl_u32 v11, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(1,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v23, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+28], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+29], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+30], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+31], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+32], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+33], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+34], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+35], acc15          // copy acc to vreg[15]

/* rC *= alpha batchElements=[(1, 0, 0, 0), (1, 1, 0, 0)] */

/* apply mask, calc new C and issue writes */

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
ds_write_b128 v9, v[32:35] offset:0                // storeRemap lw
ds_write_b128 v9, v[36:39] offset:64               // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b64 v[12:13], v10 offset:0                 // storeRemap lr
ds_read_b64 v[14:15], v10 offset:528               // storeRemap lr
ds_read_b64 v[16:17], v10 offset:1056              // storeRemap lr
ds_read_b64 v[18:19], v10 offset:1584              // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v13, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v15, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v17, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v19, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #2 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw4); (2,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
v_add_lshl_u32 v11, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(2,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v23, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+28], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+29], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+30], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+31], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+32], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+33], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+34], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+35], acc23          // copy acc to vreg[23]

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 1, 0, 0)] */

/* apply mask, calc new C and issue writes */

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
ds_write_b128 v9, v[32:35] offset:0                // storeRemap lw
ds_write_b128 v9, v[36:39] offset:64               // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b64 v[12:13], v10 offset:0                 // storeRemap lr
ds_read_b64 v[14:15], v10 offset:528               // storeRemap lr
ds_read_b64 v[16:17], v10 offset:1056              // storeRemap lr
ds_read_b64 v[18:19], v10 offset:1584              // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v13, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v15, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v17, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v19, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #3 (d1,d0,vc1,vc0) = */
/*    (3,0,0,0:vw4); (3,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
v_add_lshl_u32 v11, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(3,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v23, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+28], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+29], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+30], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+31], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+32], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+33], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+34], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+35], acc31          // copy acc to vreg[31]

/* rC *= alpha batchElements=[(3, 0, 0, 0), (3, 1, 0, 0)] */

/* apply mask, calc new C and issue writes */

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
ds_write_b128 v9, v[32:35] offset:0                // storeRemap lw
ds_write_b128 v9, v[36:39] offset:64               // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b64 v[12:13], v10 offset:0                 // storeRemap lr
ds_read_b64 v[14:15], v10 offset:528               // storeRemap lr
ds_read_b64 v[16:17], v10 offset:1056              // storeRemap lr
ds_read_b64 v[18:19], v10 offset:1584              // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v13, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v15, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v17, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v19, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #4 (d1,d0,vc1,vc0) = */
/*    (4,0,0,0:vw4); (4,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(4,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
v_add_lshl_u32 v11, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(4,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v23, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+28], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+29], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+30], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+31], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+32], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+33], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+34], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+35], acc39          // copy acc to vreg[39]

/* rC *= alpha batchElements=[(4, 0, 0, 0), (4, 1, 0, 0)] */

/* apply mask, calc new C and issue writes */

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
ds_write_b128 v9, v[32:35] offset:0                // storeRemap lw
ds_write_b128 v9, v[36:39] offset:64               // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b64 v[12:13], v10 offset:0                 // storeRemap lr
ds_read_b64 v[14:15], v10 offset:528               // storeRemap lr
ds_read_b64 v[16:17], v10 offset:1056              // storeRemap lr
ds_read_b64 v[18:19], v10 offset:1584              // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v13, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v15, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v17, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v19, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #5 (d1,d0,vc1,vc0) = */
/*    (5,0,0,0:vw4); (5,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(5,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
v_add_lshl_u32 v11, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(5,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v23, v5, v20, 2                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+28], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+29], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+30], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+31], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+32], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+33], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+34], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+35], acc47          // copy acc to vreg[47]

/* rC *= alpha batchElements=[(5, 0, 0, 0), (5, 1, 0, 0)] */

/* apply mask, calc new C and issue writes */

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
ds_write_b128 v9, v[32:35] offset:0                // storeRemap lw
ds_write_b128 v9, v[36:39] offset:64               // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b64 v[12:13], v10 offset:0                 // storeRemap lr
ds_read_b64 v[14:15], v10 offset:528               // storeRemap lr
ds_read_b64 v[16:17], v10 offset:1056              // storeRemap lr
ds_read_b64 v[18:19], v10 offset:1584              // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v13, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v15, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v17, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x2                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_dword v19, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[74:75]                               // addr of next instr
s_add_i32 s76, label_GW_B0_FD0_VW4_Then_Deferred_Return, 4 // target branch offset
s_cmp_ge_i32 s76, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_1           // jump when positive
s_abs_i32 s76, s76                                 // abs offset
s_sub_u32 s74, s74, s76                            // sub target branch offset
s_subb_u32 s75, s75, 0                             // sub high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_Return
label_DeferredReturnDir_1:
s_add_u32 s74, s74, s76                            // add target branch offset
s_addc_u32 s75, s75, 0                             // add high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_Return
label_GW_B1_FD0_VW1_Then_Deferred:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=8 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw1); (0,0,0,1:vw1); (0,0,0,2:vw1); (0,0,0,3:vw1); (0,1,0,0:vw1); (0,1,0,1:vw1); (0,1,0,2:vw1); (0,1,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[74:75], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v40, v3, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v40, v22, v40, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v37, v40, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v41, v1, s74
v_lshlrev_b32 v41, 0x2, v41                        // Bias address scaled by BPE
v_add_u32 v41, 4224, v41                           // add lds offset
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b32 v38, v41 offset:0                      // load Bias
ds_read_b32 v39, v41 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v40, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v40, v22, v40, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,1) */
v_add_co_u32 v20, vcc, v1, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v45, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v45, v22, v45, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v42, v45, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v46, v20, s74
v_lshlrev_b32 v46, 0x2, v46                        // Bias address scaled by BPE
v_add_u32 v46, 4224, v46                           // add lds offset
ds_read_b32 v43, v46 offset:0                      // load Bias
ds_read_b32 v44, v46 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v45, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v45, v22, v45, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,2) */
v_add_co_u32 v20, vcc, v1, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v50, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v22, v50, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v47, v50, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v51, v20, s74
v_lshlrev_b32 v51, 0x2, v51                        // Bias address scaled by BPE
v_add_u32 v51, 4224, v51                           // add lds offset
ds_read_b32 v48, v51 offset:0                      // load Bias
ds_read_b32 v49, v51 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v50, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v22, v50, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,3) */
v_add_co_u32 v20, vcc, v1, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v55, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v55, v22, v55, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v52, v55, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v56, v20, s74
v_lshlrev_b32 v56, 0x2, v56                        // Bias address scaled by BPE
v_add_u32 v56, 4224, v56                           // add lds offset
ds_read_b32 v53, v56 offset:0                      // load Bias
ds_read_b32 v54, v56 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v55, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v55, v22, v55, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v60, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v60, v22, v60, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v57, v60, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v61, v20, s74
v_lshlrev_b32 v61, 0x2, v61                        // Bias address scaled by BPE
v_add_u32 v61, 4224, v61                           // add lds offset
ds_read_b32 v58, v61 offset:0                      // load Bias
ds_read_b32 v59, v61 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v60, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v60, v22, v60, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,1,1) */
v_add_co_u32 v20, vcc, v1, 17                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v65, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v65, v22, v65, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v62, v65, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v66, v20, s74
v_lshlrev_b32 v66, 0x2, v66                        // Bias address scaled by BPE
v_add_u32 v66, 4224, v66                           // add lds offset
ds_read_b32 v63, v66 offset:0                      // load Bias
ds_read_b32 v64, v66 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v65, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v65, v22, v65, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,1,2) */
v_add_co_u32 v20, vcc, v1, 18                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v70, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v22, v70, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v67, v70, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v71, v20, s74
v_lshlrev_b32 v71, 0x2, v71                        // Bias address scaled by BPE
v_add_u32 v71, 4224, v71                           // add lds offset
ds_read_b32 v68, v71 offset:0                      // load Bias
ds_read_b32 v69, v71 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v70, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v22, v70, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,1,3) */
v_add_co_u32 v20, vcc, v1, 19                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v75, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v75, v22, v75, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v72, v75, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v76, v20, s74
v_lshlrev_b32 v76, 0x2, v76                        // Bias address scaled by BPE
v_add_u32 v76, 4224, v76                           // add lds offset
ds_read_b32 v73, v76 offset:0                      // load Bias
ds_read_b32 v74, v76 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v75, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v75, v22, v75, s[78:79]              // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+7], acc0            // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+19], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+27], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+28], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+29], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+30], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+31], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+32], acc7           // copy acc to vreg[7]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 0, 0, 1), (0, 0, 0, 2), (0, 0, 0, 3), (0, 1, 0, 0), (0, 1, 0, 1), (0, 1, 0, 2), (0, 1, 0, 3)] */
v_mul_f32 v[vgprValuC+7], s[sgprAlpha], v[vgprValuC+7] // *= alpha
v_mul_f32 v[vgprValuC+19], s[sgprAlpha], v[vgprValuC+19] // *= alpha
v_mul_f32 v[vgprValuC+27], s[sgprAlpha], v[vgprValuC+27] // *= alpha
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_mul_f32 v[vgprValuC+32], s[sgprAlpha], v[vgprValuC+32] // *= alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+7], v39, v[vgprValuC+7]      // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v37 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+7], v20, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+7], v38, v[vgprValuC+7]      // C += bias
v_cvt_pk_bf16_f32 v11, v[vgprValuC+7], v[vgprValuC+7] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v11 offset:0                      // storeRemap lw
v_mul_f32 v[vgprValuC+19], v44, v[vgprValuC+19]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+19], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+19], v43, v[vgprValuC+19]    // C += bias
v_cvt_pk_bf16_f32 v23, v[vgprValuC+19], v[vgprValuC+19] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v23 offset:2                      // storeRemap lw
v_mul_f32 v[vgprValuC+27], v49, v[vgprValuC+27]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v47 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+27], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+27], v48, v[vgprValuC+27]    // C += bias
v_cvt_pk_bf16_f32 v31, v[vgprValuC+27], v[vgprValuC+27] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v31 offset:4                      // storeRemap lw
v_mul_f32 v[vgprValuC+28], v54, v[vgprValuC+28]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v52 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+28], v53, v[vgprValuC+28]    // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+28] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v32 offset:6                      // storeRemap lw
v_mul_f32 v[vgprValuC+29], v59, v[vgprValuC+29]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v57 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+29], v58, v[vgprValuC+29]    // C += bias
v_cvt_pk_bf16_f32 v33, v[vgprValuC+29], v[vgprValuC+29] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v33 offset:32                     // storeRemap lw
v_mul_f32 v[vgprValuC+30], v64, v[vgprValuC+30]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v62 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+30], v63, v[vgprValuC+30]    // C += bias
v_cvt_pk_bf16_f32 v34, v[vgprValuC+30], v[vgprValuC+30] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v34 offset:34                     // storeRemap lw
v_mul_f32 v[vgprValuC+31], v69, v[vgprValuC+31]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v67 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+31], v68, v[vgprValuC+31]    // C += bias
v_cvt_pk_bf16_f32 v35, v[vgprValuC+31], v[vgprValuC+31] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v35 offset:36                     // storeRemap lw
v_mul_f32 v[vgprValuC+32], v74, v[vgprValuC+32]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v72 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+32], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+32], v73, v[vgprValuC+32]    // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+32] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v36 offset:38                     // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (1,0,0,0:vw1); (1,0,0,1:vw1); (1,0,0,2:vw1); (1,0,0,3:vw1); (1,1,0,0:vw1); (1,1,0,1:vw1); (1,1,0,2:vw1); (1,1,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
v_cmp_lt_u32 s[74:75], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v40, v3, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v40, v22, v40, s[78:79]              // LDC clip if OOB. offset
s_mul_i32 s74, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_short_d16 v37, v40, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v41, v1, s74
v_lshlrev_b32 v41, 0x2, v41                        // Bias address scaled by BPE
v_add_u32 v41, 4224, v41                           // add lds offset
ds_read_b32 v38, v41 offset:0                      // load Bias
ds_read_b32 v39, v41 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v40, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v40, v22, v40, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,1) */
v_add_co_u32 v20, vcc, v1, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v45, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v45, v22, v45, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v42, v45, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v46, v20, s74
v_lshlrev_b32 v46, 0x2, v46                        // Bias address scaled by BPE
v_add_u32 v46, 4224, v46                           // add lds offset
ds_read_b32 v43, v46 offset:0                      // load Bias
ds_read_b32 v44, v46 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v45, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v45, v22, v45, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,2) */
v_add_co_u32 v20, vcc, v1, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v50, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v22, v50, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v47, v50, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v51, v20, s74
v_lshlrev_b32 v51, 0x2, v51                        // Bias address scaled by BPE
v_add_u32 v51, 4224, v51                           // add lds offset
ds_read_b32 v48, v51 offset:0                      // load Bias
ds_read_b32 v49, v51 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v50, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v22, v50, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,3) */
v_add_co_u32 v20, vcc, v1, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v55, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v55, v22, v55, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v52, v55, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v56, v20, s74
v_lshlrev_b32 v56, 0x2, v56                        // Bias address scaled by BPE
v_add_u32 v56, 4224, v56                           // add lds offset
ds_read_b32 v53, v56 offset:0                      // load Bias
ds_read_b32 v54, v56 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v55, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v55, v22, v55, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v60, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v60, v22, v60, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v57, v60, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v61, v20, s74
v_lshlrev_b32 v61, 0x2, v61                        // Bias address scaled by BPE
v_add_u32 v61, 4224, v61                           // add lds offset
ds_read_b32 v58, v61 offset:0                      // load Bias
ds_read_b32 v59, v61 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v60, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v60, v22, v60, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,1,1) */
v_add_co_u32 v20, vcc, v1, 17                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v65, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v65, v22, v65, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v62, v65, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v66, v20, s74
v_lshlrev_b32 v66, 0x2, v66                        // Bias address scaled by BPE
v_add_u32 v66, 4224, v66                           // add lds offset
ds_read_b32 v63, v66 offset:0                      // load Bias
ds_read_b32 v64, v66 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v65, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v65, v22, v65, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,1,2) */
v_add_co_u32 v20, vcc, v1, 18                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v70, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v22, v70, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v67, v70, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v71, v20, s74
v_lshlrev_b32 v71, 0x2, v71                        // Bias address scaled by BPE
v_add_u32 v71, 4224, v71                           // add lds offset
ds_read_b32 v68, v71 offset:0                      // load Bias
ds_read_b32 v69, v71 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v70, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v22, v70, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,1,3) */
v_add_co_u32 v20, vcc, v1, 19                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v75, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v75, v22, v75, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v72, v75, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v76, v20, s74
v_lshlrev_b32 v76, 0x2, v76                        // Bias address scaled by BPE
v_add_u32 v76, 4224, v76                           // add lds offset
ds_read_b32 v73, v76 offset:0                      // load Bias
ds_read_b32 v74, v76 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v75, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v75, v22, v75, s[78:79]              // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+7], acc8            // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+19], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+27], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+28], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+29], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+30], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+31], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+32], acc15          // copy acc to vreg[15]

/* rC *= alpha batchElements=[(1, 0, 0, 0), (1, 0, 0, 1), (1, 0, 0, 2), (1, 0, 0, 3), (1, 1, 0, 0), (1, 1, 0, 1), (1, 1, 0, 2), (1, 1, 0, 3)] */
v_mul_f32 v[vgprValuC+7], s[sgprAlpha], v[vgprValuC+7] // *= alpha
v_mul_f32 v[vgprValuC+19], s[sgprAlpha], v[vgprValuC+19] // *= alpha
v_mul_f32 v[vgprValuC+27], s[sgprAlpha], v[vgprValuC+27] // *= alpha
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_mul_f32 v[vgprValuC+32], s[sgprAlpha], v[vgprValuC+32] // *= alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
v_mul_f32 v[vgprValuC+7], v39, v[vgprValuC+7]      // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v37 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+7], v20, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+7], v38, v[vgprValuC+7]      // C += bias
v_cvt_pk_bf16_f32 v11, v[vgprValuC+7], v[vgprValuC+7] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v11 offset:0                      // storeRemap lw
v_mul_f32 v[vgprValuC+19], v44, v[vgprValuC+19]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+19], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+19], v43, v[vgprValuC+19]    // C += bias
v_cvt_pk_bf16_f32 v23, v[vgprValuC+19], v[vgprValuC+19] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v23 offset:2                      // storeRemap lw
v_mul_f32 v[vgprValuC+27], v49, v[vgprValuC+27]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v47 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+27], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+27], v48, v[vgprValuC+27]    // C += bias
v_cvt_pk_bf16_f32 v31, v[vgprValuC+27], v[vgprValuC+27] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v31 offset:4                      // storeRemap lw
v_mul_f32 v[vgprValuC+28], v54, v[vgprValuC+28]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v52 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+28], v53, v[vgprValuC+28]    // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+28] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v32 offset:6                      // storeRemap lw
v_mul_f32 v[vgprValuC+29], v59, v[vgprValuC+29]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v57 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+29], v58, v[vgprValuC+29]    // C += bias
v_cvt_pk_bf16_f32 v33, v[vgprValuC+29], v[vgprValuC+29] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v33 offset:32                     // storeRemap lw
v_mul_f32 v[vgprValuC+30], v64, v[vgprValuC+30]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v62 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+30], v63, v[vgprValuC+30]    // C += bias
v_cvt_pk_bf16_f32 v34, v[vgprValuC+30], v[vgprValuC+30] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v34 offset:34                     // storeRemap lw
v_mul_f32 v[vgprValuC+31], v69, v[vgprValuC+31]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v67 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+31], v68, v[vgprValuC+31]    // C += bias
v_cvt_pk_bf16_f32 v35, v[vgprValuC+31], v[vgprValuC+31] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v35 offset:36                     // storeRemap lw
v_mul_f32 v[vgprValuC+32], v74, v[vgprValuC+32]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v72 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+32], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+32], v73, v[vgprValuC+32]    // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+32] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v36 offset:38                     // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #2 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw1); (2,0,0,1:vw1); (2,0,0,2:vw1); (2,0,0,3:vw1); (2,1,0,0:vw1); (2,1,0,1:vw1); (2,1,0,2:vw1); (2,1,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
v_cmp_lt_u32 s[74:75], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v40, v3, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v40, v22, v40, s[78:79]              // LDC clip if OOB. offset
s_mul_i32 s74, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_short_d16 v37, v40, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v41, v1, s74
v_lshlrev_b32 v41, 0x2, v41                        // Bias address scaled by BPE
v_add_u32 v41, 4224, v41                           // add lds offset
ds_read_b32 v38, v41 offset:0                      // load Bias
ds_read_b32 v39, v41 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v40, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v40, v22, v40, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,1) */
v_add_co_u32 v20, vcc, v1, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v45, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v45, v22, v45, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v42, v45, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v46, v20, s74
v_lshlrev_b32 v46, 0x2, v46                        // Bias address scaled by BPE
v_add_u32 v46, 4224, v46                           // add lds offset
ds_read_b32 v43, v46 offset:0                      // load Bias
ds_read_b32 v44, v46 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v45, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v45, v22, v45, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,2) */
v_add_co_u32 v20, vcc, v1, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v50, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v22, v50, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v47, v50, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v51, v20, s74
v_lshlrev_b32 v51, 0x2, v51                        // Bias address scaled by BPE
v_add_u32 v51, 4224, v51                           // add lds offset
ds_read_b32 v48, v51 offset:0                      // load Bias
ds_read_b32 v49, v51 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v50, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v22, v50, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,3) */
v_add_co_u32 v20, vcc, v1, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v55, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v55, v22, v55, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v52, v55, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v56, v20, s74
v_lshlrev_b32 v56, 0x2, v56                        // Bias address scaled by BPE
v_add_u32 v56, 4224, v56                           // add lds offset
ds_read_b32 v53, v56 offset:0                      // load Bias
ds_read_b32 v54, v56 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v55, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v55, v22, v55, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v60, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v60, v22, v60, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v57, v60, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v61, v20, s74
v_lshlrev_b32 v61, 0x2, v61                        // Bias address scaled by BPE
v_add_u32 v61, 4224, v61                           // add lds offset
ds_read_b32 v58, v61 offset:0                      // load Bias
ds_read_b32 v59, v61 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v60, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v60, v22, v60, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,1,1) */
v_add_co_u32 v20, vcc, v1, 17                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v65, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v65, v22, v65, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v62, v65, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v66, v20, s74
v_lshlrev_b32 v66, 0x2, v66                        // Bias address scaled by BPE
v_add_u32 v66, 4224, v66                           // add lds offset
ds_read_b32 v63, v66 offset:0                      // load Bias
ds_read_b32 v64, v66 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v65, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v65, v22, v65, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,1,2) */
v_add_co_u32 v20, vcc, v1, 18                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v70, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v22, v70, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v67, v70, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v71, v20, s74
v_lshlrev_b32 v71, 0x2, v71                        // Bias address scaled by BPE
v_add_u32 v71, 4224, v71                           // add lds offset
ds_read_b32 v68, v71 offset:0                      // load Bias
ds_read_b32 v69, v71 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v70, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v22, v70, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,1,3) */
v_add_co_u32 v20, vcc, v1, 19                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v75, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v75, v22, v75, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v72, v75, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v76, v20, s74
v_lshlrev_b32 v76, 0x2, v76                        // Bias address scaled by BPE
v_add_u32 v76, 4224, v76                           // add lds offset
ds_read_b32 v73, v76 offset:0                      // load Bias
ds_read_b32 v74, v76 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v75, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v75, v22, v75, s[78:79]              // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+7], acc16           // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+19], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+27], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+28], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+29], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+30], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+31], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+32], acc23          // copy acc to vreg[23]

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 0, 0, 1), (2, 0, 0, 2), (2, 0, 0, 3), (2, 1, 0, 0), (2, 1, 0, 1), (2, 1, 0, 2), (2, 1, 0, 3)] */
v_mul_f32 v[vgprValuC+7], s[sgprAlpha], v[vgprValuC+7] // *= alpha
v_mul_f32 v[vgprValuC+19], s[sgprAlpha], v[vgprValuC+19] // *= alpha
v_mul_f32 v[vgprValuC+27], s[sgprAlpha], v[vgprValuC+27] // *= alpha
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_mul_f32 v[vgprValuC+32], s[sgprAlpha], v[vgprValuC+32] // *= alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
v_mul_f32 v[vgprValuC+7], v39, v[vgprValuC+7]      // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v37 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+7], v20, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+7], v38, v[vgprValuC+7]      // C += bias
v_cvt_pk_bf16_f32 v11, v[vgprValuC+7], v[vgprValuC+7] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v11 offset:0                      // storeRemap lw
v_mul_f32 v[vgprValuC+19], v44, v[vgprValuC+19]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+19], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+19], v43, v[vgprValuC+19]    // C += bias
v_cvt_pk_bf16_f32 v23, v[vgprValuC+19], v[vgprValuC+19] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v23 offset:2                      // storeRemap lw
v_mul_f32 v[vgprValuC+27], v49, v[vgprValuC+27]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v47 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+27], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+27], v48, v[vgprValuC+27]    // C += bias
v_cvt_pk_bf16_f32 v31, v[vgprValuC+27], v[vgprValuC+27] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v31 offset:4                      // storeRemap lw
v_mul_f32 v[vgprValuC+28], v54, v[vgprValuC+28]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v52 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+28], v53, v[vgprValuC+28]    // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+28] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v32 offset:6                      // storeRemap lw
v_mul_f32 v[vgprValuC+29], v59, v[vgprValuC+29]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v57 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+29], v58, v[vgprValuC+29]    // C += bias
v_cvt_pk_bf16_f32 v33, v[vgprValuC+29], v[vgprValuC+29] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v33 offset:32                     // storeRemap lw
v_mul_f32 v[vgprValuC+30], v64, v[vgprValuC+30]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v62 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+30], v63, v[vgprValuC+30]    // C += bias
v_cvt_pk_bf16_f32 v34, v[vgprValuC+30], v[vgprValuC+30] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v34 offset:34                     // storeRemap lw
v_mul_f32 v[vgprValuC+31], v69, v[vgprValuC+31]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v67 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+31], v68, v[vgprValuC+31]    // C += bias
v_cvt_pk_bf16_f32 v35, v[vgprValuC+31], v[vgprValuC+31] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v35 offset:36                     // storeRemap lw
v_mul_f32 v[vgprValuC+32], v74, v[vgprValuC+32]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v72 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+32], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+32], v73, v[vgprValuC+32]    // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+32] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v36 offset:38                     // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #3 (d1,d0,vc1,vc0) = */
/*    (3,0,0,0:vw1); (3,0,0,1:vw1); (3,0,0,2:vw1); (3,0,0,3:vw1); (3,1,0,0:vw1); (3,1,0,1:vw1); (3,1,0,2:vw1); (3,1,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
v_cmp_lt_u32 s[74:75], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v40, v3, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v40, v22, v40, s[78:79]              // LDC clip if OOB. offset
s_mul_i32 s74, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_short_d16 v37, v40, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v41, v1, s74
v_lshlrev_b32 v41, 0x2, v41                        // Bias address scaled by BPE
v_add_u32 v41, 4224, v41                           // add lds offset
ds_read_b32 v38, v41 offset:0                      // load Bias
ds_read_b32 v39, v41 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v40, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v40, v22, v40, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,1) */
v_add_co_u32 v20, vcc, v1, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v45, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v45, v22, v45, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v42, v45, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v46, v20, s74
v_lshlrev_b32 v46, 0x2, v46                        // Bias address scaled by BPE
v_add_u32 v46, 4224, v46                           // add lds offset
ds_read_b32 v43, v46 offset:0                      // load Bias
ds_read_b32 v44, v46 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v45, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v45, v22, v45, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,2) */
v_add_co_u32 v20, vcc, v1, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v50, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v22, v50, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v47, v50, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v51, v20, s74
v_lshlrev_b32 v51, 0x2, v51                        // Bias address scaled by BPE
v_add_u32 v51, 4224, v51                           // add lds offset
ds_read_b32 v48, v51 offset:0                      // load Bias
ds_read_b32 v49, v51 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v50, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v22, v50, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,3) */
v_add_co_u32 v20, vcc, v1, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v55, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v55, v22, v55, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v52, v55, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v56, v20, s74
v_lshlrev_b32 v56, 0x2, v56                        // Bias address scaled by BPE
v_add_u32 v56, 4224, v56                           // add lds offset
ds_read_b32 v53, v56 offset:0                      // load Bias
ds_read_b32 v54, v56 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v55, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v55, v22, v55, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v60, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v60, v22, v60, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v57, v60, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v61, v20, s74
v_lshlrev_b32 v61, 0x2, v61                        // Bias address scaled by BPE
v_add_u32 v61, 4224, v61                           // add lds offset
ds_read_b32 v58, v61 offset:0                      // load Bias
ds_read_b32 v59, v61 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v60, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v60, v22, v60, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,1,1) */
v_add_co_u32 v20, vcc, v1, 17                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v65, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v65, v22, v65, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v62, v65, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v66, v20, s74
v_lshlrev_b32 v66, 0x2, v66                        // Bias address scaled by BPE
v_add_u32 v66, 4224, v66                           // add lds offset
ds_read_b32 v63, v66 offset:0                      // load Bias
ds_read_b32 v64, v66 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v65, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v65, v22, v65, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,1,2) */
v_add_co_u32 v20, vcc, v1, 18                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v70, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v22, v70, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v67, v70, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v71, v20, s74
v_lshlrev_b32 v71, 0x2, v71                        // Bias address scaled by BPE
v_add_u32 v71, 4224, v71                           // add lds offset
ds_read_b32 v68, v71 offset:0                      // load Bias
ds_read_b32 v69, v71 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v70, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v22, v70, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,1,3) */
v_add_co_u32 v20, vcc, v1, 19                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v75, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v75, v22, v75, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v72, v75, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v76, v20, s74
v_lshlrev_b32 v76, 0x2, v76                        // Bias address scaled by BPE
v_add_u32 v76, 4224, v76                           // add lds offset
ds_read_b32 v73, v76 offset:0                      // load Bias
ds_read_b32 v74, v76 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v75, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v75, v22, v75, s[78:79]              // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+7], acc24           // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+19], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+27], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+28], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+29], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+30], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+31], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+32], acc31          // copy acc to vreg[31]

/* rC *= alpha batchElements=[(3, 0, 0, 0), (3, 0, 0, 1), (3, 0, 0, 2), (3, 0, 0, 3), (3, 1, 0, 0), (3, 1, 0, 1), (3, 1, 0, 2), (3, 1, 0, 3)] */
v_mul_f32 v[vgprValuC+7], s[sgprAlpha], v[vgprValuC+7] // *= alpha
v_mul_f32 v[vgprValuC+19], s[sgprAlpha], v[vgprValuC+19] // *= alpha
v_mul_f32 v[vgprValuC+27], s[sgprAlpha], v[vgprValuC+27] // *= alpha
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_mul_f32 v[vgprValuC+32], s[sgprAlpha], v[vgprValuC+32] // *= alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
v_mul_f32 v[vgprValuC+7], v39, v[vgprValuC+7]      // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v37 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+7], v20, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+7], v38, v[vgprValuC+7]      // C += bias
v_cvt_pk_bf16_f32 v11, v[vgprValuC+7], v[vgprValuC+7] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v11 offset:0                      // storeRemap lw
v_mul_f32 v[vgprValuC+19], v44, v[vgprValuC+19]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+19], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+19], v43, v[vgprValuC+19]    // C += bias
v_cvt_pk_bf16_f32 v23, v[vgprValuC+19], v[vgprValuC+19] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v23 offset:2                      // storeRemap lw
v_mul_f32 v[vgprValuC+27], v49, v[vgprValuC+27]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v47 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+27], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+27], v48, v[vgprValuC+27]    // C += bias
v_cvt_pk_bf16_f32 v31, v[vgprValuC+27], v[vgprValuC+27] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v31 offset:4                      // storeRemap lw
v_mul_f32 v[vgprValuC+28], v54, v[vgprValuC+28]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v52 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+28], v53, v[vgprValuC+28]    // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+28] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v32 offset:6                      // storeRemap lw
v_mul_f32 v[vgprValuC+29], v59, v[vgprValuC+29]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v57 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+29], v58, v[vgprValuC+29]    // C += bias
v_cvt_pk_bf16_f32 v33, v[vgprValuC+29], v[vgprValuC+29] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v33 offset:32                     // storeRemap lw
v_mul_f32 v[vgprValuC+30], v64, v[vgprValuC+30]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v62 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+30], v63, v[vgprValuC+30]    // C += bias
v_cvt_pk_bf16_f32 v34, v[vgprValuC+30], v[vgprValuC+30] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v34 offset:34                     // storeRemap lw
v_mul_f32 v[vgprValuC+31], v69, v[vgprValuC+31]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v67 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+31], v68, v[vgprValuC+31]    // C += bias
v_cvt_pk_bf16_f32 v35, v[vgprValuC+31], v[vgprValuC+31] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v35 offset:36                     // storeRemap lw
v_mul_f32 v[vgprValuC+32], v74, v[vgprValuC+32]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v72 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+32], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+32], v73, v[vgprValuC+32]    // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+32] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v36 offset:38                     // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #4 (d1,d0,vc1,vc0) = */
/*    (4,0,0,0:vw1); (4,0,0,1:vw1); (4,0,0,2:vw1); (4,0,0,3:vw1); (4,1,0,0:vw1); (4,1,0,1:vw1); (4,1,0,2:vw1); (4,1,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(4,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
v_cmp_lt_u32 s[74:75], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v40, v3, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v40, v22, v40, s[78:79]              // LDC clip if OOB. offset
s_mul_i32 s74, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_short_d16 v37, v40, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v41, v1, s74
v_lshlrev_b32 v41, 0x2, v41                        // Bias address scaled by BPE
v_add_u32 v41, 4224, v41                           // add lds offset
ds_read_b32 v38, v41 offset:0                      // load Bias
ds_read_b32 v39, v41 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v40, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v40, v22, v40, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,0,1) */
v_add_co_u32 v20, vcc, v1, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v45, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v45, v22, v45, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v42, v45, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v46, v20, s74
v_lshlrev_b32 v46, 0x2, v46                        // Bias address scaled by BPE
v_add_u32 v46, 4224, v46                           // add lds offset
ds_read_b32 v43, v46 offset:0                      // load Bias
ds_read_b32 v44, v46 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v45, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v45, v22, v45, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,0,2) */
v_add_co_u32 v20, vcc, v1, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v50, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v22, v50, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v47, v50, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v51, v20, s74
v_lshlrev_b32 v51, 0x2, v51                        // Bias address scaled by BPE
v_add_u32 v51, 4224, v51                           // add lds offset
ds_read_b32 v48, v51 offset:0                      // load Bias
ds_read_b32 v49, v51 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v50, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v22, v50, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,0,3) */
v_add_co_u32 v20, vcc, v1, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v55, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v55, v22, v55, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v52, v55, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v56, v20, s74
v_lshlrev_b32 v56, 0x2, v56                        // Bias address scaled by BPE
v_add_u32 v56, 4224, v56                           // add lds offset
ds_read_b32 v53, v56 offset:0                      // load Bias
ds_read_b32 v54, v56 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v55, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v55, v22, v55, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v60, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v60, v22, v60, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v57, v60, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v61, v20, s74
v_lshlrev_b32 v61, 0x2, v61                        // Bias address scaled by BPE
v_add_u32 v61, 4224, v61                           // add lds offset
ds_read_b32 v58, v61 offset:0                      // load Bias
ds_read_b32 v59, v61 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v60, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v60, v22, v60, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,1,1) */
v_add_co_u32 v20, vcc, v1, 17                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v65, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v65, v22, v65, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v62, v65, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v66, v20, s74
v_lshlrev_b32 v66, 0x2, v66                        // Bias address scaled by BPE
v_add_u32 v66, 4224, v66                           // add lds offset
ds_read_b32 v63, v66 offset:0                      // load Bias
ds_read_b32 v64, v66 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v65, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v65, v22, v65, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,1,2) */
v_add_co_u32 v20, vcc, v1, 18                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v70, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v22, v70, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v67, v70, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v71, v20, s74
v_lshlrev_b32 v71, 0x2, v71                        // Bias address scaled by BPE
v_add_u32 v71, 4224, v71                           // add lds offset
ds_read_b32 v68, v71 offset:0                      // load Bias
ds_read_b32 v69, v71 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v70, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v22, v70, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,1,3) */
v_add_co_u32 v20, vcc, v1, 19                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v75, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v75, v22, v75, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v72, v75, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v76, v20, s74
v_lshlrev_b32 v76, 0x2, v76                        // Bias address scaled by BPE
v_add_u32 v76, 4224, v76                           // add lds offset
ds_read_b32 v73, v76 offset:0                      // load Bias
ds_read_b32 v74, v76 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v75, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v75, v22, v75, s[78:79]              // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+7], acc32           // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+19], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+27], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+28], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+29], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+30], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+31], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+32], acc39          // copy acc to vreg[39]

/* rC *= alpha batchElements=[(4, 0, 0, 0), (4, 0, 0, 1), (4, 0, 0, 2), (4, 0, 0, 3), (4, 1, 0, 0), (4, 1, 0, 1), (4, 1, 0, 2), (4, 1, 0, 3)] */
v_mul_f32 v[vgprValuC+7], s[sgprAlpha], v[vgprValuC+7] // *= alpha
v_mul_f32 v[vgprValuC+19], s[sgprAlpha], v[vgprValuC+19] // *= alpha
v_mul_f32 v[vgprValuC+27], s[sgprAlpha], v[vgprValuC+27] // *= alpha
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_mul_f32 v[vgprValuC+32], s[sgprAlpha], v[vgprValuC+32] // *= alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
v_mul_f32 v[vgprValuC+7], v39, v[vgprValuC+7]      // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v37 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+7], v20, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+7], v38, v[vgprValuC+7]      // C += bias
v_cvt_pk_bf16_f32 v11, v[vgprValuC+7], v[vgprValuC+7] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v11 offset:0                      // storeRemap lw
v_mul_f32 v[vgprValuC+19], v44, v[vgprValuC+19]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+19], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+19], v43, v[vgprValuC+19]    // C += bias
v_cvt_pk_bf16_f32 v23, v[vgprValuC+19], v[vgprValuC+19] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v23 offset:2                      // storeRemap lw
v_mul_f32 v[vgprValuC+27], v49, v[vgprValuC+27]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v47 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+27], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+27], v48, v[vgprValuC+27]    // C += bias
v_cvt_pk_bf16_f32 v31, v[vgprValuC+27], v[vgprValuC+27] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v31 offset:4                      // storeRemap lw
v_mul_f32 v[vgprValuC+28], v54, v[vgprValuC+28]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v52 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+28], v53, v[vgprValuC+28]    // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+28] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v32 offset:6                      // storeRemap lw
v_mul_f32 v[vgprValuC+29], v59, v[vgprValuC+29]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v57 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+29], v58, v[vgprValuC+29]    // C += bias
v_cvt_pk_bf16_f32 v33, v[vgprValuC+29], v[vgprValuC+29] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v33 offset:32                     // storeRemap lw
v_mul_f32 v[vgprValuC+30], v64, v[vgprValuC+30]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v62 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+30], v63, v[vgprValuC+30]    // C += bias
v_cvt_pk_bf16_f32 v34, v[vgprValuC+30], v[vgprValuC+30] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v34 offset:34                     // storeRemap lw
v_mul_f32 v[vgprValuC+31], v69, v[vgprValuC+31]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v67 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+31], v68, v[vgprValuC+31]    // C += bias
v_cvt_pk_bf16_f32 v35, v[vgprValuC+31], v[vgprValuC+31] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v35 offset:36                     // storeRemap lw
v_mul_f32 v[vgprValuC+32], v74, v[vgprValuC+32]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v72 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+32], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+32], v73, v[vgprValuC+32]    // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+32] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v36 offset:38                     // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #5 (d1,d0,vc1,vc0) = */
/*    (5,0,0,0:vw1); (5,0,0,1:vw1); (5,0,0,2:vw1); (5,0,0,3:vw1); (5,1,0,0:vw1); (5,1,0,1:vw1); (5,1,0,2:vw1); (5,1,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(5,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
v_cmp_lt_u32 s[74:75], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v40, v3, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v40, v22, v40, s[78:79]              // LDC clip if OOB. offset
s_mul_i32 s74, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_short_d16 v37, v40, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v41, v1, s74
v_lshlrev_b32 v41, 0x2, v41                        // Bias address scaled by BPE
v_add_u32 v41, 4224, v41                           // add lds offset
ds_read_b32 v38, v41 offset:0                      // load Bias
ds_read_b32 v39, v41 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v40, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v40, v22, v40, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,0,1) */
v_add_co_u32 v20, vcc, v1, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v45, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v45, v22, v45, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v42, v45, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v46, v20, s74
v_lshlrev_b32 v46, 0x2, v46                        // Bias address scaled by BPE
v_add_u32 v46, 4224, v46                           // add lds offset
ds_read_b32 v43, v46 offset:0                      // load Bias
ds_read_b32 v44, v46 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v45, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v45, v22, v45, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,0,2) */
v_add_co_u32 v20, vcc, v1, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v50, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v22, v50, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v47, v50, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v51, v20, s74
v_lshlrev_b32 v51, 0x2, v51                        // Bias address scaled by BPE
v_add_u32 v51, 4224, v51                           // add lds offset
ds_read_b32 v48, v51 offset:0                      // load Bias
ds_read_b32 v49, v51 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v50, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v22, v50, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,0,3) */
v_add_co_u32 v20, vcc, v1, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v55, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v55, v22, v55, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v52, v55, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v56, v20, s74
v_lshlrev_b32 v56, 0x2, v56                        // Bias address scaled by BPE
v_add_u32 v56, 4224, v56                           // add lds offset
ds_read_b32 v53, v56 offset:0                      // load Bias
ds_read_b32 v54, v56 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v55, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v55, v22, v55, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v60, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v60, v22, v60, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v57, v60, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v61, v20, s74
v_lshlrev_b32 v61, 0x2, v61                        // Bias address scaled by BPE
v_add_u32 v61, 4224, v61                           // add lds offset
ds_read_b32 v58, v61 offset:0                      // load Bias
ds_read_b32 v59, v61 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v60, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v60, v22, v60, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,1,1) */
v_add_co_u32 v20, vcc, v1, 17                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v65, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v65, v22, v65, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v62, v65, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v66, v20, s74
v_lshlrev_b32 v66, 0x2, v66                        // Bias address scaled by BPE
v_add_u32 v66, 4224, v66                           // add lds offset
ds_read_b32 v63, v66 offset:0                      // load Bias
ds_read_b32 v64, v66 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v65, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v65, v22, v65, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,1,2) */
v_add_co_u32 v20, vcc, v1, 18                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v70, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v22, v70, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v67, v70, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v71, v20, s74
v_lshlrev_b32 v71, 0x2, v71                        // Bias address scaled by BPE
v_add_u32 v71, 4224, v71                           // add lds offset
ds_read_b32 v68, v71 offset:0                      // load Bias
ds_read_b32 v69, v71 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v70, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v22, v70, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,1,3) */
v_add_co_u32 v20, vcc, v1, 19                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v75, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v75, v22, v75, s[78:79]              // LDC clip if OOB. offset
buffer_load_short_d16 v72, v75, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v76, v20, s74
v_lshlrev_b32 v76, 0x2, v76                        // Bias address scaled by BPE
v_add_u32 v76, 4224, v76                           // add lds offset
ds_read_b32 v73, v76 offset:0                      // load Bias
ds_read_b32 v74, v76 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v75, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v75, v22, v75, s[78:79]              // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+7], acc40           // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+19], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+27], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+28], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+29], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+30], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+31], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+32], acc47          // copy acc to vreg[47]

/* rC *= alpha batchElements=[(5, 0, 0, 0), (5, 0, 0, 1), (5, 0, 0, 2), (5, 0, 0, 3), (5, 1, 0, 0), (5, 1, 0, 1), (5, 1, 0, 2), (5, 1, 0, 3)] */
v_mul_f32 v[vgprValuC+7], s[sgprAlpha], v[vgprValuC+7] // *= alpha
v_mul_f32 v[vgprValuC+19], s[sgprAlpha], v[vgprValuC+19] // *= alpha
v_mul_f32 v[vgprValuC+27], s[sgprAlpha], v[vgprValuC+27] // *= alpha
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_mul_f32 v[vgprValuC+32], s[sgprAlpha], v[vgprValuC+32] // *= alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
v_mul_f32 v[vgprValuC+7], v39, v[vgprValuC+7]      // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v37 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+7], v20, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+7], v38, v[vgprValuC+7]      // C += bias
v_cvt_pk_bf16_f32 v11, v[vgprValuC+7], v[vgprValuC+7] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v11 offset:0                      // storeRemap lw
v_mul_f32 v[vgprValuC+19], v44, v[vgprValuC+19]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+19], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+19], v43, v[vgprValuC+19]    // C += bias
v_cvt_pk_bf16_f32 v23, v[vgprValuC+19], v[vgprValuC+19] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v23 offset:2                      // storeRemap lw
v_mul_f32 v[vgprValuC+27], v49, v[vgprValuC+27]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v47 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+27], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+27], v48, v[vgprValuC+27]    // C += bias
v_cvt_pk_bf16_f32 v31, v[vgprValuC+27], v[vgprValuC+27] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v31 offset:4                      // storeRemap lw
v_mul_f32 v[vgprValuC+28], v54, v[vgprValuC+28]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v52 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+28], v53, v[vgprValuC+28]    // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+28] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v32 offset:6                      // storeRemap lw
v_mul_f32 v[vgprValuC+29], v59, v[vgprValuC+29]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v57 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+29], v58, v[vgprValuC+29]    // C += bias
v_cvt_pk_bf16_f32 v33, v[vgprValuC+29], v[vgprValuC+29] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v33 offset:32                     // storeRemap lw
v_mul_f32 v[vgprValuC+30], v64, v[vgprValuC+30]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v62 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+30], v63, v[vgprValuC+30]    // C += bias
v_cvt_pk_bf16_f32 v34, v[vgprValuC+30], v[vgprValuC+30] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v34 offset:34                     // storeRemap lw
v_mul_f32 v[vgprValuC+31], v69, v[vgprValuC+31]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v67 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+31], v68, v[vgprValuC+31]    // C += bias
v_cvt_pk_bf16_f32 v35, v[vgprValuC+31], v[vgprValuC+31] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v35 offset:36                     // storeRemap lw
v_mul_f32 v[vgprValuC+32], v74, v[vgprValuC+32]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v20, v72 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+32], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+32], v73, v[vgprValuC+32]    // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+32] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v36 offset:38                     // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[74:75]                               // addr of next instr
s_add_i32 s76, label_GW_B1_FD0_VW1_Then_Deferred_Return, 4 // target branch offset
s_cmp_ge_i32 s76, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_2           // jump when positive
s_abs_i32 s76, s76                                 // abs offset
s_sub_u32 s74, s74, s76                            // sub target branch offset
s_subb_u32 s75, s75, 0                             // sub high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B1_FD0_VW1_Then_Deferred_Return
label_DeferredReturnDir_2:
s_add_u32 s74, s74, s76                            // add target branch offset
s_addc_u32 s75, s75, 0                             // add high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B1_FD0_VW1_Then_Deferred_Return
label_GW_B1_FD0_VW4_Then_Deferred:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=2 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (0,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[74:75], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v11, v3, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v11, v22, v11, s[78:79]              // LDC clip if OOB. offset
buffer_load_dwordx2 v[40:41], v11, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v23, v1, s74
v_lshlrev_b32 v23, 0x2, v23                        // Bias address scaled by BPE
v_add_u32 v23, 4224, v23                           // add lds offset
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b128 v[44:47], v23 offset:0                // load Bias
ds_read_b128 v[48:51], v23 offset:1024             // load scaleAlpha
v_add_lshl_u32 v11, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v11, v22, v11, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v31, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v31, v22, v31, s[78:79]              // LDC clip if OOB. offset
buffer_load_dwordx2 v[42:43], v31, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v60, v20, s74
v_lshlrev_b32 v60, 0x2, v60                        // Bias address scaled by BPE
v_add_u32 v60, 4224, v60                           // add lds offset
ds_read_b128 v[52:55], v60 offset:0                // load Bias
ds_read_b128 v[56:59], v60 offset:1024             // load scaleAlpha
v_add_lshl_u32 v31, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v31, v22, v31, s[78:79]              // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+28], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+29], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+30], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+31], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+32], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+33], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+34], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+35], acc7           // copy acc to vreg[7]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[48:49], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(48)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[50:51], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(48)(2)
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+29] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v33, v[vgprValuC+30], v[vgprValuC+31] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[56:57], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(56)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[58:59], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(56)(2)
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+32], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+33], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+34], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+35], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+33] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v37, v[vgprValuC+34], v[vgprValuC+35] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (1,0,0,0:vw4); (1,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
v_cmp_lt_u32 s[74:75], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v11, v3, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v11, v22, v11, s[78:79]              // LDC clip if OOB. offset
s_mul_i32 s74, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_dwordx2 v[40:41], v11, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v23, v1, s74
v_lshlrev_b32 v23, 0x2, v23                        // Bias address scaled by BPE
v_add_u32 v23, 4224, v23                           // add lds offset
ds_read_b128 v[44:47], v23 offset:0                // load Bias
ds_read_b128 v[48:51], v23 offset:1024             // load scaleAlpha
v_add_lshl_u32 v11, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v11, v22, v11, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v31, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v31, v22, v31, s[78:79]              // LDC clip if OOB. offset
buffer_load_dwordx2 v[42:43], v31, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v60, v20, s74
v_lshlrev_b32 v60, 0x2, v60                        // Bias address scaled by BPE
v_add_u32 v60, 4224, v60                           // add lds offset
ds_read_b128 v[52:55], v60 offset:0                // load Bias
ds_read_b128 v[56:59], v60 offset:1024             // load scaleAlpha
v_add_lshl_u32 v31, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v31, v22, v31, s[78:79]              // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+28], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+29], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+30], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+31], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+32], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+33], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+34], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+35], acc15          // copy acc to vreg[15]

/* rC *= alpha batchElements=[(1, 0, 0, 0), (1, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[48:49], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(48)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[50:51], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(48)(2)
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+29] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v33, v[vgprValuC+30], v[vgprValuC+31] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[56:57], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(56)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[58:59], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(56)(2)
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+32], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+33], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+34], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+35], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+33] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v37, v[vgprValuC+34], v[vgprValuC+35] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #2 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw4); (2,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
v_cmp_lt_u32 s[74:75], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v11, v3, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v11, v22, v11, s[78:79]              // LDC clip if OOB. offset
s_mul_i32 s74, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_dwordx2 v[40:41], v11, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v23, v1, s74
v_lshlrev_b32 v23, 0x2, v23                        // Bias address scaled by BPE
v_add_u32 v23, 4224, v23                           // add lds offset
ds_read_b128 v[44:47], v23 offset:0                // load Bias
ds_read_b128 v[48:51], v23 offset:1024             // load scaleAlpha
v_add_lshl_u32 v11, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v11, v22, v11, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v31, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v31, v22, v31, s[78:79]              // LDC clip if OOB. offset
buffer_load_dwordx2 v[42:43], v31, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v60, v20, s74
v_lshlrev_b32 v60, 0x2, v60                        // Bias address scaled by BPE
v_add_u32 v60, 4224, v60                           // add lds offset
ds_read_b128 v[52:55], v60 offset:0                // load Bias
ds_read_b128 v[56:59], v60 offset:1024             // load scaleAlpha
v_add_lshl_u32 v31, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v31, v22, v31, s[78:79]              // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+28], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+29], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+30], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+31], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+32], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+33], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+34], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+35], acc23          // copy acc to vreg[23]

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[48:49], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(48)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[50:51], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(48)(2)
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+29] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v33, v[vgprValuC+30], v[vgprValuC+31] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[56:57], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(56)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[58:59], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(56)(2)
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+32], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+33], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+34], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+35], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+33] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v37, v[vgprValuC+34], v[vgprValuC+35] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #3 (d1,d0,vc1,vc0) = */
/*    (3,0,0,0:vw4); (3,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
v_cmp_lt_u32 s[74:75], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v11, v3, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v11, v22, v11, s[78:79]              // LDC clip if OOB. offset
s_mul_i32 s74, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_dwordx2 v[40:41], v11, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v23, v1, s74
v_lshlrev_b32 v23, 0x2, v23                        // Bias address scaled by BPE
v_add_u32 v23, 4224, v23                           // add lds offset
ds_read_b128 v[44:47], v23 offset:0                // load Bias
ds_read_b128 v[48:51], v23 offset:1024             // load scaleAlpha
v_add_lshl_u32 v11, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v11, v22, v11, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v31, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v31, v22, v31, s[78:79]              // LDC clip if OOB. offset
buffer_load_dwordx2 v[42:43], v31, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v60, v20, s74
v_lshlrev_b32 v60, 0x2, v60                        // Bias address scaled by BPE
v_add_u32 v60, 4224, v60                           // add lds offset
ds_read_b128 v[52:55], v60 offset:0                // load Bias
ds_read_b128 v[56:59], v60 offset:1024             // load scaleAlpha
v_add_lshl_u32 v31, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v31, v22, v31, s[78:79]              // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+28], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+29], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+30], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+31], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+32], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+33], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+34], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+35], acc31          // copy acc to vreg[31]

/* rC *= alpha batchElements=[(3, 0, 0, 0), (3, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[48:49], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(48)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[50:51], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(48)(2)
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+29] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v33, v[vgprValuC+30], v[vgprValuC+31] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[56:57], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(56)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[58:59], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(56)(2)
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+32], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+33], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+34], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+35], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+33] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v37, v[vgprValuC+34], v[vgprValuC+35] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #4 (d1,d0,vc1,vc0) = */
/*    (4,0,0,0:vw4); (4,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(4,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
v_cmp_lt_u32 s[74:75], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v11, v3, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v11, v22, v11, s[78:79]              // LDC clip if OOB. offset
s_mul_i32 s74, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_dwordx2 v[40:41], v11, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v23, v1, s74
v_lshlrev_b32 v23, 0x2, v23                        // Bias address scaled by BPE
v_add_u32 v23, 4224, v23                           // add lds offset
ds_read_b128 v[44:47], v23 offset:0                // load Bias
ds_read_b128 v[48:51], v23 offset:1024             // load scaleAlpha
v_add_lshl_u32 v11, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v11, v22, v11, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v31, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v31, v22, v31, s[78:79]              // LDC clip if OOB. offset
buffer_load_dwordx2 v[42:43], v31, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v60, v20, s74
v_lshlrev_b32 v60, 0x2, v60                        // Bias address scaled by BPE
v_add_u32 v60, 4224, v60                           // add lds offset
ds_read_b128 v[52:55], v60 offset:0                // load Bias
ds_read_b128 v[56:59], v60 offset:1024             // load scaleAlpha
v_add_lshl_u32 v31, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v31, v22, v31, s[78:79]              // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+28], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+29], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+30], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+31], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+32], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+33], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+34], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+35], acc39          // copy acc to vreg[39]

/* rC *= alpha batchElements=[(4, 0, 0, 0), (4, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[48:49], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(48)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[50:51], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(48)(2)
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+29] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v33, v[vgprValuC+30], v[vgprValuC+31] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[56:57], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(56)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[58:59], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(56)(2)
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+32], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+33], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+34], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+35], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+33] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v37, v[vgprValuC+34], v[vgprValuC+35] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #5 (d1,d0,vc1,vc0) = */
/*    (5,0,0,0:vw4); (5,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(5,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
v_cmp_lt_u32 s[74:75], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v11, v3, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v11, v22, v11, s[78:79]              // LDC clip if OOB. offset
s_mul_i32 s74, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_dwordx2 v[40:41], v11, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v23, v1, s74
v_lshlrev_b32 v23, 0x2, v23                        // Bias address scaled by BPE
v_add_u32 v23, 4224, v23                           // add lds offset
ds_read_b128 v[44:47], v23 offset:0                // load Bias
ds_read_b128 v[48:51], v23 offset:1024             // load scaleAlpha
v_add_lshl_u32 v11, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v11, v22, v11, s[78:79]              // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[78:79], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[78:79], s[74:75], s[78:79]             // in0 && in1
v_add_lshl_u32 v31, v3, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v31, v22, v31, s[78:79]              // LDC clip if OOB. offset
buffer_load_dwordx2 v[42:43], v31, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v60, v20, s74
v_lshlrev_b32 v60, 0x2, v60                        // Bias address scaled by BPE
v_add_u32 v60, 4224, v60                           // add lds offset
ds_read_b128 v[52:55], v60 offset:0                // load Bias
ds_read_b128 v[56:59], v60 offset:1024             // load scaleAlpha
v_add_lshl_u32 v31, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v31, v22, v31, s[78:79]              // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+28], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+29], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+30], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+31], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+32], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+33], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+34], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+35], acc47          // copy acc to vreg[47]

/* rC *= alpha batchElements=[(5, 0, 0, 0), (5, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[48:49], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(48)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[50:51], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(48)(2)
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+28], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v40 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+29], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+30], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v41 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+31], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+29] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v33, v[vgprValuC+30], v[vgprValuC+31] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[56:57], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(56)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[58:59], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(56)(2)
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+32], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v42 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+33], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_0            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+34], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v20, v43 src0_sel:WORD_1            // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+35], v20, s[sgprBeta]       // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+33] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v37, v[vgprValuC+34], v[vgprValuC+35] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[74:75]                               // addr of next instr
s_add_i32 s76, label_GW_B1_FD0_VW4_Then_Deferred_Return, 4 // target branch offset
s_cmp_ge_i32 s76, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_3           // jump when positive
s_abs_i32 s76, s76                                 // abs offset
s_sub_u32 s74, s74, s76                            // sub target branch offset
s_subb_u32 s75, s75, 0                             // sub high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B1_FD0_VW4_Then_Deferred_Return
label_DeferredReturnDir_3:
s_add_u32 s74, s74, s76                            // add target branch offset
s_addc_u32 s75, s75, 0                             // add high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B1_FD0_VW4_Then_Deferred_Return
label_GW_B0_FD0_VW1_Then_Deferred_1:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=8 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw1); (0,0,0,1:vw1); (0,0,0,2:vw1); (0,0,0,3:vw1); (0,1,0,0:vw1); (0,1,0,1:vw1); (0,1,0,2:vw1); (0,1,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v40, v1, s74
v_lshlrev_b32 v40, 0x2, v40                        // Bias address scaled by BPE
v_add_u32 v40, 4224, v40                           // add lds offset
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b32 v37, v40 offset:0                      // load Bias
ds_read_b32 v38, v40 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v39, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(0,0,0,1) */
v_add_co_u32 v20, vcc, v1, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v44, v20, s74
v_lshlrev_b32 v44, 0x2, v44                        // Bias address scaled by BPE
v_add_u32 v44, 4224, v44                           // add lds offset
ds_read_b32 v41, v44 offset:0                      // load Bias
ds_read_b32 v42, v44 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v43, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(0,0,0,2) */
v_add_co_u32 v20, vcc, v1, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v48, v20, s74
v_lshlrev_b32 v48, 0x2, v48                        // Bias address scaled by BPE
v_add_u32 v48, 4224, v48                           // add lds offset
ds_read_b32 v45, v48 offset:0                      // load Bias
ds_read_b32 v46, v48 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v47, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(0,0,0,3) */
v_add_co_u32 v20, vcc, v1, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v52, v20, s74
v_lshlrev_b32 v52, 0x2, v52                        // Bias address scaled by BPE
v_add_u32 v52, 4224, v52                           // add lds offset
ds_read_b32 v49, v52 offset:0                      // load Bias
ds_read_b32 v50, v52 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v51, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(0,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v56, v20, s74
v_lshlrev_b32 v56, 0x2, v56                        // Bias address scaled by BPE
v_add_u32 v56, 4224, v56                           // add lds offset
ds_read_b32 v53, v56 offset:0                      // load Bias
ds_read_b32 v54, v56 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v55, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(0,0,1,1) */
v_add_co_u32 v20, vcc, v1, 17                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v60, v20, s74
v_lshlrev_b32 v60, 0x2, v60                        // Bias address scaled by BPE
v_add_u32 v60, 4224, v60                           // add lds offset
ds_read_b32 v57, v60 offset:0                      // load Bias
ds_read_b32 v58, v60 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v59, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(0,0,1,2) */
v_add_co_u32 v20, vcc, v1, 18                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v64, v20, s74
v_lshlrev_b32 v64, 0x2, v64                        // Bias address scaled by BPE
v_add_u32 v64, 4224, v64                           // add lds offset
ds_read_b32 v61, v64 offset:0                      // load Bias
ds_read_b32 v62, v64 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v63, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(0,0,1,3) */
v_add_co_u32 v20, vcc, v1, 19                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v68, v20, s74
v_lshlrev_b32 v68, 0x2, v68                        // Bias address scaled by BPE
v_add_u32 v68, 4224, v68                           // add lds offset
ds_read_b32 v65, v68 offset:0                      // load Bias
ds_read_b32 v66, v68 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v67, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+7], acc0            // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+19], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+27], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+28], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+29], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+30], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+31], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+32], acc7           // copy acc to vreg[7]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 0, 0, 1), (0, 0, 0, 2), (0, 0, 0, 3), (0, 1, 0, 0), (0, 1, 0, 1), (0, 1, 0, 2), (0, 1, 0, 3)] */
v_mul_f32 v[vgprValuC+7], s[sgprAlpha], v[vgprValuC+7] // *= alpha
v_mul_f32 v[vgprValuC+19], s[sgprAlpha], v[vgprValuC+19] // *= alpha
v_mul_f32 v[vgprValuC+27], s[sgprAlpha], v[vgprValuC+27] // *= alpha
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_mul_f32 v[vgprValuC+32], s[sgprAlpha], v[vgprValuC+32] // *= alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+7], v38, v[vgprValuC+7]      // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+7], v37, v[vgprValuC+7]      // C += bias
v_cvt_pk_bf16_f32 v11, v[vgprValuC+7], v[vgprValuC+7] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v11 offset:0                      // storeRemap lw
v_mul_f32 v[vgprValuC+19], v42, v[vgprValuC+19]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+19], v41, v[vgprValuC+19]    // C += bias
v_cvt_pk_bf16_f32 v23, v[vgprValuC+19], v[vgprValuC+19] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v23 offset:2                      // storeRemap lw
v_mul_f32 v[vgprValuC+27], v46, v[vgprValuC+27]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+27], v45, v[vgprValuC+27]    // C += bias
v_cvt_pk_bf16_f32 v31, v[vgprValuC+27], v[vgprValuC+27] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v31 offset:4                      // storeRemap lw
v_mul_f32 v[vgprValuC+28], v50, v[vgprValuC+28]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+28], v49, v[vgprValuC+28]    // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+28] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v32 offset:6                      // storeRemap lw
v_mul_f32 v[vgprValuC+29], v54, v[vgprValuC+29]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+29], v53, v[vgprValuC+29]    // C += bias
v_cvt_pk_bf16_f32 v33, v[vgprValuC+29], v[vgprValuC+29] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v33 offset:32                     // storeRemap lw
v_mul_f32 v[vgprValuC+30], v58, v[vgprValuC+30]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+30], v57, v[vgprValuC+30]    // C += bias
v_cvt_pk_bf16_f32 v34, v[vgprValuC+30], v[vgprValuC+30] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v34 offset:34                     // storeRemap lw
v_mul_f32 v[vgprValuC+31], v62, v[vgprValuC+31]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+31], v61, v[vgprValuC+31]    // C += bias
v_cvt_pk_bf16_f32 v35, v[vgprValuC+31], v[vgprValuC+31] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v35 offset:36                     // storeRemap lw
v_mul_f32 v[vgprValuC+32], v66, v[vgprValuC+32]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+32], v65, v[vgprValuC+32]    // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+32] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v36 offset:38                     // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (1,0,0,0:vw1); (1,0,0,1:vw1); (1,0,0,2:vw1); (1,0,0,3:vw1); (1,1,0,0:vw1); (1,1,0,1:vw1); (1,1,0,2:vw1); (1,1,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v40, v1, s74
v_lshlrev_b32 v40, 0x2, v40                        // Bias address scaled by BPE
v_add_u32 v40, 4224, v40                           // add lds offset
ds_read_b32 v37, v40 offset:0                      // load Bias
ds_read_b32 v38, v40 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v39, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(1,0,0,1) */
v_add_co_u32 v20, vcc, v1, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v44, v20, s74
v_lshlrev_b32 v44, 0x2, v44                        // Bias address scaled by BPE
v_add_u32 v44, 4224, v44                           // add lds offset
ds_read_b32 v41, v44 offset:0                      // load Bias
ds_read_b32 v42, v44 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v43, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(1,0,0,2) */
v_add_co_u32 v20, vcc, v1, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v48, v20, s74
v_lshlrev_b32 v48, 0x2, v48                        // Bias address scaled by BPE
v_add_u32 v48, 4224, v48                           // add lds offset
ds_read_b32 v45, v48 offset:0                      // load Bias
ds_read_b32 v46, v48 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v47, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(1,0,0,3) */
v_add_co_u32 v20, vcc, v1, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v52, v20, s74
v_lshlrev_b32 v52, 0x2, v52                        // Bias address scaled by BPE
v_add_u32 v52, 4224, v52                           // add lds offset
ds_read_b32 v49, v52 offset:0                      // load Bias
ds_read_b32 v50, v52 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v51, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(1,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v56, v20, s74
v_lshlrev_b32 v56, 0x2, v56                        // Bias address scaled by BPE
v_add_u32 v56, 4224, v56                           // add lds offset
ds_read_b32 v53, v56 offset:0                      // load Bias
ds_read_b32 v54, v56 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v55, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(1,0,1,1) */
v_add_co_u32 v20, vcc, v1, 17                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v60, v20, s74
v_lshlrev_b32 v60, 0x2, v60                        // Bias address scaled by BPE
v_add_u32 v60, 4224, v60                           // add lds offset
ds_read_b32 v57, v60 offset:0                      // load Bias
ds_read_b32 v58, v60 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v59, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(1,0,1,2) */
v_add_co_u32 v20, vcc, v1, 18                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v64, v20, s74
v_lshlrev_b32 v64, 0x2, v64                        // Bias address scaled by BPE
v_add_u32 v64, 4224, v64                           // add lds offset
ds_read_b32 v61, v64 offset:0                      // load Bias
ds_read_b32 v62, v64 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v63, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(1,0,1,3) */
v_add_co_u32 v20, vcc, v1, 19                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v68, v20, s74
v_lshlrev_b32 v68, 0x2, v68                        // Bias address scaled by BPE
v_add_u32 v68, 4224, v68                           // add lds offset
ds_read_b32 v65, v68 offset:0                      // load Bias
ds_read_b32 v66, v68 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v67, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+7], acc8            // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+19], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+27], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+28], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+29], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+30], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+31], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+32], acc15          // copy acc to vreg[15]

/* rC *= alpha batchElements=[(1, 0, 0, 0), (1, 0, 0, 1), (1, 0, 0, 2), (1, 0, 0, 3), (1, 1, 0, 0), (1, 1, 0, 1), (1, 1, 0, 2), (1, 1, 0, 3)] */
v_mul_f32 v[vgprValuC+7], s[sgprAlpha], v[vgprValuC+7] // *= alpha
v_mul_f32 v[vgprValuC+19], s[sgprAlpha], v[vgprValuC+19] // *= alpha
v_mul_f32 v[vgprValuC+27], s[sgprAlpha], v[vgprValuC+27] // *= alpha
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_mul_f32 v[vgprValuC+32], s[sgprAlpha], v[vgprValuC+32] // *= alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
v_mul_f32 v[vgprValuC+7], v38, v[vgprValuC+7]      // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+7], v37, v[vgprValuC+7]      // C += bias
v_cvt_pk_bf16_f32 v11, v[vgprValuC+7], v[vgprValuC+7] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v11 offset:0                      // storeRemap lw
v_mul_f32 v[vgprValuC+19], v42, v[vgprValuC+19]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+19], v41, v[vgprValuC+19]    // C += bias
v_cvt_pk_bf16_f32 v23, v[vgprValuC+19], v[vgprValuC+19] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v23 offset:2                      // storeRemap lw
v_mul_f32 v[vgprValuC+27], v46, v[vgprValuC+27]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+27], v45, v[vgprValuC+27]    // C += bias
v_cvt_pk_bf16_f32 v31, v[vgprValuC+27], v[vgprValuC+27] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v31 offset:4                      // storeRemap lw
v_mul_f32 v[vgprValuC+28], v50, v[vgprValuC+28]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+28], v49, v[vgprValuC+28]    // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+28] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v32 offset:6                      // storeRemap lw
v_mul_f32 v[vgprValuC+29], v54, v[vgprValuC+29]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+29], v53, v[vgprValuC+29]    // C += bias
v_cvt_pk_bf16_f32 v33, v[vgprValuC+29], v[vgprValuC+29] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v33 offset:32                     // storeRemap lw
v_mul_f32 v[vgprValuC+30], v58, v[vgprValuC+30]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+30], v57, v[vgprValuC+30]    // C += bias
v_cvt_pk_bf16_f32 v34, v[vgprValuC+30], v[vgprValuC+30] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v34 offset:34                     // storeRemap lw
v_mul_f32 v[vgprValuC+31], v62, v[vgprValuC+31]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+31], v61, v[vgprValuC+31]    // C += bias
v_cvt_pk_bf16_f32 v35, v[vgprValuC+31], v[vgprValuC+31] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v35 offset:36                     // storeRemap lw
v_mul_f32 v[vgprValuC+32], v66, v[vgprValuC+32]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+32], v65, v[vgprValuC+32]    // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+32] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v36 offset:38                     // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #2 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw1); (2,0,0,1:vw1); (2,0,0,2:vw1); (2,0,0,3:vw1); (2,1,0,0:vw1); (2,1,0,1:vw1); (2,1,0,2:vw1); (2,1,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v40, v1, s74
v_lshlrev_b32 v40, 0x2, v40                        // Bias address scaled by BPE
v_add_u32 v40, 4224, v40                           // add lds offset
ds_read_b32 v37, v40 offset:0                      // load Bias
ds_read_b32 v38, v40 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v39, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(2,0,0,1) */
v_add_co_u32 v20, vcc, v1, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v44, v20, s74
v_lshlrev_b32 v44, 0x2, v44                        // Bias address scaled by BPE
v_add_u32 v44, 4224, v44                           // add lds offset
ds_read_b32 v41, v44 offset:0                      // load Bias
ds_read_b32 v42, v44 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v43, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(2,0,0,2) */
v_add_co_u32 v20, vcc, v1, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v48, v20, s74
v_lshlrev_b32 v48, 0x2, v48                        // Bias address scaled by BPE
v_add_u32 v48, 4224, v48                           // add lds offset
ds_read_b32 v45, v48 offset:0                      // load Bias
ds_read_b32 v46, v48 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v47, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(2,0,0,3) */
v_add_co_u32 v20, vcc, v1, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v52, v20, s74
v_lshlrev_b32 v52, 0x2, v52                        // Bias address scaled by BPE
v_add_u32 v52, 4224, v52                           // add lds offset
ds_read_b32 v49, v52 offset:0                      // load Bias
ds_read_b32 v50, v52 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v51, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(2,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v56, v20, s74
v_lshlrev_b32 v56, 0x2, v56                        // Bias address scaled by BPE
v_add_u32 v56, 4224, v56                           // add lds offset
ds_read_b32 v53, v56 offset:0                      // load Bias
ds_read_b32 v54, v56 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v55, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(2,0,1,1) */
v_add_co_u32 v20, vcc, v1, 17                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v60, v20, s74
v_lshlrev_b32 v60, 0x2, v60                        // Bias address scaled by BPE
v_add_u32 v60, 4224, v60                           // add lds offset
ds_read_b32 v57, v60 offset:0                      // load Bias
ds_read_b32 v58, v60 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v59, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(2,0,1,2) */
v_add_co_u32 v20, vcc, v1, 18                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v64, v20, s74
v_lshlrev_b32 v64, 0x2, v64                        // Bias address scaled by BPE
v_add_u32 v64, 4224, v64                           // add lds offset
ds_read_b32 v61, v64 offset:0                      // load Bias
ds_read_b32 v62, v64 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v63, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(2,0,1,3) */
v_add_co_u32 v20, vcc, v1, 19                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v68, v20, s74
v_lshlrev_b32 v68, 0x2, v68                        // Bias address scaled by BPE
v_add_u32 v68, 4224, v68                           // add lds offset
ds_read_b32 v65, v68 offset:0                      // load Bias
ds_read_b32 v66, v68 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v67, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+7], acc16           // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+19], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+27], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+28], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+29], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+30], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+31], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+32], acc23          // copy acc to vreg[23]

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 0, 0, 1), (2, 0, 0, 2), (2, 0, 0, 3), (2, 1, 0, 0), (2, 1, 0, 1), (2, 1, 0, 2), (2, 1, 0, 3)] */
v_mul_f32 v[vgprValuC+7], s[sgprAlpha], v[vgprValuC+7] // *= alpha
v_mul_f32 v[vgprValuC+19], s[sgprAlpha], v[vgprValuC+19] // *= alpha
v_mul_f32 v[vgprValuC+27], s[sgprAlpha], v[vgprValuC+27] // *= alpha
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_mul_f32 v[vgprValuC+32], s[sgprAlpha], v[vgprValuC+32] // *= alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
v_mul_f32 v[vgprValuC+7], v38, v[vgprValuC+7]      // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+7], v37, v[vgprValuC+7]      // C += bias
v_cvt_pk_bf16_f32 v11, v[vgprValuC+7], v[vgprValuC+7] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v11 offset:0                      // storeRemap lw
v_mul_f32 v[vgprValuC+19], v42, v[vgprValuC+19]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+19], v41, v[vgprValuC+19]    // C += bias
v_cvt_pk_bf16_f32 v23, v[vgprValuC+19], v[vgprValuC+19] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v23 offset:2                      // storeRemap lw
v_mul_f32 v[vgprValuC+27], v46, v[vgprValuC+27]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+27], v45, v[vgprValuC+27]    // C += bias
v_cvt_pk_bf16_f32 v31, v[vgprValuC+27], v[vgprValuC+27] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v31 offset:4                      // storeRemap lw
v_mul_f32 v[vgprValuC+28], v50, v[vgprValuC+28]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+28], v49, v[vgprValuC+28]    // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+28] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v32 offset:6                      // storeRemap lw
v_mul_f32 v[vgprValuC+29], v54, v[vgprValuC+29]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+29], v53, v[vgprValuC+29]    // C += bias
v_cvt_pk_bf16_f32 v33, v[vgprValuC+29], v[vgprValuC+29] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v33 offset:32                     // storeRemap lw
v_mul_f32 v[vgprValuC+30], v58, v[vgprValuC+30]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+30], v57, v[vgprValuC+30]    // C += bias
v_cvt_pk_bf16_f32 v34, v[vgprValuC+30], v[vgprValuC+30] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v34 offset:34                     // storeRemap lw
v_mul_f32 v[vgprValuC+31], v62, v[vgprValuC+31]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+31], v61, v[vgprValuC+31]    // C += bias
v_cvt_pk_bf16_f32 v35, v[vgprValuC+31], v[vgprValuC+31] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v35 offset:36                     // storeRemap lw
v_mul_f32 v[vgprValuC+32], v66, v[vgprValuC+32]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+32], v65, v[vgprValuC+32]    // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+32] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v36 offset:38                     // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #3 (d1,d0,vc1,vc0) = */
/*    (3,0,0,0:vw1); (3,0,0,1:vw1); (3,0,0,2:vw1); (3,0,0,3:vw1); (3,1,0,0:vw1); (3,1,0,1:vw1); (3,1,0,2:vw1); (3,1,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v40, v1, s74
v_lshlrev_b32 v40, 0x2, v40                        // Bias address scaled by BPE
v_add_u32 v40, 4224, v40                           // add lds offset
ds_read_b32 v37, v40 offset:0                      // load Bias
ds_read_b32 v38, v40 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v39, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(3,0,0,1) */
v_add_co_u32 v20, vcc, v1, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v44, v20, s74
v_lshlrev_b32 v44, 0x2, v44                        // Bias address scaled by BPE
v_add_u32 v44, 4224, v44                           // add lds offset
ds_read_b32 v41, v44 offset:0                      // load Bias
ds_read_b32 v42, v44 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v43, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(3,0,0,2) */
v_add_co_u32 v20, vcc, v1, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v48, v20, s74
v_lshlrev_b32 v48, 0x2, v48                        // Bias address scaled by BPE
v_add_u32 v48, 4224, v48                           // add lds offset
ds_read_b32 v45, v48 offset:0                      // load Bias
ds_read_b32 v46, v48 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v47, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(3,0,0,3) */
v_add_co_u32 v20, vcc, v1, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v52, v20, s74
v_lshlrev_b32 v52, 0x2, v52                        // Bias address scaled by BPE
v_add_u32 v52, 4224, v52                           // add lds offset
ds_read_b32 v49, v52 offset:0                      // load Bias
ds_read_b32 v50, v52 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v51, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(3,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v56, v20, s74
v_lshlrev_b32 v56, 0x2, v56                        // Bias address scaled by BPE
v_add_u32 v56, 4224, v56                           // add lds offset
ds_read_b32 v53, v56 offset:0                      // load Bias
ds_read_b32 v54, v56 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v55, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(3,0,1,1) */
v_add_co_u32 v20, vcc, v1, 17                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v60, v20, s74
v_lshlrev_b32 v60, 0x2, v60                        // Bias address scaled by BPE
v_add_u32 v60, 4224, v60                           // add lds offset
ds_read_b32 v57, v60 offset:0                      // load Bias
ds_read_b32 v58, v60 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v59, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(3,0,1,2) */
v_add_co_u32 v20, vcc, v1, 18                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v64, v20, s74
v_lshlrev_b32 v64, 0x2, v64                        // Bias address scaled by BPE
v_add_u32 v64, 4224, v64                           // add lds offset
ds_read_b32 v61, v64 offset:0                      // load Bias
ds_read_b32 v62, v64 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v63, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(3,0,1,3) */
v_add_co_u32 v20, vcc, v1, 19                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v68, v20, s74
v_lshlrev_b32 v68, 0x2, v68                        // Bias address scaled by BPE
v_add_u32 v68, 4224, v68                           // add lds offset
ds_read_b32 v65, v68 offset:0                      // load Bias
ds_read_b32 v66, v68 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v67, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+7], acc24           // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+19], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+27], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+28], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+29], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+30], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+31], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+32], acc31          // copy acc to vreg[31]

/* rC *= alpha batchElements=[(3, 0, 0, 0), (3, 0, 0, 1), (3, 0, 0, 2), (3, 0, 0, 3), (3, 1, 0, 0), (3, 1, 0, 1), (3, 1, 0, 2), (3, 1, 0, 3)] */
v_mul_f32 v[vgprValuC+7], s[sgprAlpha], v[vgprValuC+7] // *= alpha
v_mul_f32 v[vgprValuC+19], s[sgprAlpha], v[vgprValuC+19] // *= alpha
v_mul_f32 v[vgprValuC+27], s[sgprAlpha], v[vgprValuC+27] // *= alpha
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_mul_f32 v[vgprValuC+32], s[sgprAlpha], v[vgprValuC+32] // *= alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
v_mul_f32 v[vgprValuC+7], v38, v[vgprValuC+7]      // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+7], v37, v[vgprValuC+7]      // C += bias
v_cvt_pk_bf16_f32 v11, v[vgprValuC+7], v[vgprValuC+7] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v11 offset:0                      // storeRemap lw
v_mul_f32 v[vgprValuC+19], v42, v[vgprValuC+19]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+19], v41, v[vgprValuC+19]    // C += bias
v_cvt_pk_bf16_f32 v23, v[vgprValuC+19], v[vgprValuC+19] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v23 offset:2                      // storeRemap lw
v_mul_f32 v[vgprValuC+27], v46, v[vgprValuC+27]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+27], v45, v[vgprValuC+27]    // C += bias
v_cvt_pk_bf16_f32 v31, v[vgprValuC+27], v[vgprValuC+27] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v31 offset:4                      // storeRemap lw
v_mul_f32 v[vgprValuC+28], v50, v[vgprValuC+28]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+28], v49, v[vgprValuC+28]    // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+28] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v32 offset:6                      // storeRemap lw
v_mul_f32 v[vgprValuC+29], v54, v[vgprValuC+29]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+29], v53, v[vgprValuC+29]    // C += bias
v_cvt_pk_bf16_f32 v33, v[vgprValuC+29], v[vgprValuC+29] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v33 offset:32                     // storeRemap lw
v_mul_f32 v[vgprValuC+30], v58, v[vgprValuC+30]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+30], v57, v[vgprValuC+30]    // C += bias
v_cvt_pk_bf16_f32 v34, v[vgprValuC+30], v[vgprValuC+30] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v34 offset:34                     // storeRemap lw
v_mul_f32 v[vgprValuC+31], v62, v[vgprValuC+31]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+31], v61, v[vgprValuC+31]    // C += bias
v_cvt_pk_bf16_f32 v35, v[vgprValuC+31], v[vgprValuC+31] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v35 offset:36                     // storeRemap lw
v_mul_f32 v[vgprValuC+32], v66, v[vgprValuC+32]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+32], v65, v[vgprValuC+32]    // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+32] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v36 offset:38                     // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #4 (d1,d0,vc1,vc0) = */
/*    (4,0,0,0:vw1); (4,0,0,1:vw1); (4,0,0,2:vw1); (4,0,0,3:vw1); (4,1,0,0:vw1); (4,1,0,1:vw1); (4,1,0,2:vw1); (4,1,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(4,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v40, v1, s74
v_lshlrev_b32 v40, 0x2, v40                        // Bias address scaled by BPE
v_add_u32 v40, 4224, v40                           // add lds offset
ds_read_b32 v37, v40 offset:0                      // load Bias
ds_read_b32 v38, v40 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v39, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(4,0,0,1) */
v_add_co_u32 v20, vcc, v1, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v44, v20, s74
v_lshlrev_b32 v44, 0x2, v44                        // Bias address scaled by BPE
v_add_u32 v44, 4224, v44                           // add lds offset
ds_read_b32 v41, v44 offset:0                      // load Bias
ds_read_b32 v42, v44 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v43, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(4,0,0,2) */
v_add_co_u32 v20, vcc, v1, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v48, v20, s74
v_lshlrev_b32 v48, 0x2, v48                        // Bias address scaled by BPE
v_add_u32 v48, 4224, v48                           // add lds offset
ds_read_b32 v45, v48 offset:0                      // load Bias
ds_read_b32 v46, v48 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v47, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(4,0,0,3) */
v_add_co_u32 v20, vcc, v1, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v52, v20, s74
v_lshlrev_b32 v52, 0x2, v52                        // Bias address scaled by BPE
v_add_u32 v52, 4224, v52                           // add lds offset
ds_read_b32 v49, v52 offset:0                      // load Bias
ds_read_b32 v50, v52 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v51, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(4,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v56, v20, s74
v_lshlrev_b32 v56, 0x2, v56                        // Bias address scaled by BPE
v_add_u32 v56, 4224, v56                           // add lds offset
ds_read_b32 v53, v56 offset:0                      // load Bias
ds_read_b32 v54, v56 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v55, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(4,0,1,1) */
v_add_co_u32 v20, vcc, v1, 17                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v60, v20, s74
v_lshlrev_b32 v60, 0x2, v60                        // Bias address scaled by BPE
v_add_u32 v60, 4224, v60                           // add lds offset
ds_read_b32 v57, v60 offset:0                      // load Bias
ds_read_b32 v58, v60 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v59, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(4,0,1,2) */
v_add_co_u32 v20, vcc, v1, 18                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v64, v20, s74
v_lshlrev_b32 v64, 0x2, v64                        // Bias address scaled by BPE
v_add_u32 v64, 4224, v64                           // add lds offset
ds_read_b32 v61, v64 offset:0                      // load Bias
ds_read_b32 v62, v64 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v63, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(4,0,1,3) */
v_add_co_u32 v20, vcc, v1, 19                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v68, v20, s74
v_lshlrev_b32 v68, 0x2, v68                        // Bias address scaled by BPE
v_add_u32 v68, 4224, v68                           // add lds offset
ds_read_b32 v65, v68 offset:0                      // load Bias
ds_read_b32 v66, v68 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v67, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+7], acc32           // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+19], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+27], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+28], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+29], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+30], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+31], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+32], acc39          // copy acc to vreg[39]

/* rC *= alpha batchElements=[(4, 0, 0, 0), (4, 0, 0, 1), (4, 0, 0, 2), (4, 0, 0, 3), (4, 1, 0, 0), (4, 1, 0, 1), (4, 1, 0, 2), (4, 1, 0, 3)] */
v_mul_f32 v[vgprValuC+7], s[sgprAlpha], v[vgprValuC+7] // *= alpha
v_mul_f32 v[vgprValuC+19], s[sgprAlpha], v[vgprValuC+19] // *= alpha
v_mul_f32 v[vgprValuC+27], s[sgprAlpha], v[vgprValuC+27] // *= alpha
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_mul_f32 v[vgprValuC+32], s[sgprAlpha], v[vgprValuC+32] // *= alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
v_mul_f32 v[vgprValuC+7], v38, v[vgprValuC+7]      // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+7], v37, v[vgprValuC+7]      // C += bias
v_cvt_pk_bf16_f32 v11, v[vgprValuC+7], v[vgprValuC+7] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v11 offset:0                      // storeRemap lw
v_mul_f32 v[vgprValuC+19], v42, v[vgprValuC+19]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+19], v41, v[vgprValuC+19]    // C += bias
v_cvt_pk_bf16_f32 v23, v[vgprValuC+19], v[vgprValuC+19] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v23 offset:2                      // storeRemap lw
v_mul_f32 v[vgprValuC+27], v46, v[vgprValuC+27]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+27], v45, v[vgprValuC+27]    // C += bias
v_cvt_pk_bf16_f32 v31, v[vgprValuC+27], v[vgprValuC+27] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v31 offset:4                      // storeRemap lw
v_mul_f32 v[vgprValuC+28], v50, v[vgprValuC+28]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+28], v49, v[vgprValuC+28]    // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+28] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v32 offset:6                      // storeRemap lw
v_mul_f32 v[vgprValuC+29], v54, v[vgprValuC+29]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+29], v53, v[vgprValuC+29]    // C += bias
v_cvt_pk_bf16_f32 v33, v[vgprValuC+29], v[vgprValuC+29] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v33 offset:32                     // storeRemap lw
v_mul_f32 v[vgprValuC+30], v58, v[vgprValuC+30]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+30], v57, v[vgprValuC+30]    // C += bias
v_cvt_pk_bf16_f32 v34, v[vgprValuC+30], v[vgprValuC+30] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v34 offset:34                     // storeRemap lw
v_mul_f32 v[vgprValuC+31], v62, v[vgprValuC+31]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+31], v61, v[vgprValuC+31]    // C += bias
v_cvt_pk_bf16_f32 v35, v[vgprValuC+31], v[vgprValuC+31] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v35 offset:36                     // storeRemap lw
v_mul_f32 v[vgprValuC+32], v66, v[vgprValuC+32]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+32], v65, v[vgprValuC+32]    // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+32] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v36 offset:38                     // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #5 (d1,d0,vc1,vc0) = */
/*    (5,0,0,0:vw1); (5,0,0,1:vw1); (5,0,0,2:vw1); (5,0,0,3:vw1); (5,1,0,0:vw1); (5,1,0,1:vw1); (5,1,0,2:vw1); (5,1,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(5,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v40, v1, s74
v_lshlrev_b32 v40, 0x2, v40                        // Bias address scaled by BPE
v_add_u32 v40, 4224, v40                           // add lds offset
ds_read_b32 v37, v40 offset:0                      // load Bias
ds_read_b32 v38, v40 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v39, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(5,0,0,1) */
v_add_co_u32 v20, vcc, v1, 1                       // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v44, v20, s74
v_lshlrev_b32 v44, 0x2, v44                        // Bias address scaled by BPE
v_add_u32 v44, 4224, v44                           // add lds offset
ds_read_b32 v41, v44 offset:0                      // load Bias
ds_read_b32 v42, v44 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v43, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(5,0,0,2) */
v_add_co_u32 v20, vcc, v1, 2                       // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v48, v20, s74
v_lshlrev_b32 v48, 0x2, v48                        // Bias address scaled by BPE
v_add_u32 v48, 4224, v48                           // add lds offset
ds_read_b32 v45, v48 offset:0                      // load Bias
ds_read_b32 v46, v48 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v47, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(5,0,0,3) */
v_add_co_u32 v20, vcc, v1, 3                       // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v52, v20, s74
v_lshlrev_b32 v52, 0x2, v52                        // Bias address scaled by BPE
v_add_u32 v52, 4224, v52                           // add lds offset
ds_read_b32 v49, v52 offset:0                      // load Bias
ds_read_b32 v50, v52 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v51, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(5,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v56, v20, s74
v_lshlrev_b32 v56, 0x2, v56                        // Bias address scaled by BPE
v_add_u32 v56, 4224, v56                           // add lds offset
ds_read_b32 v53, v56 offset:0                      // load Bias
ds_read_b32 v54, v56 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v55, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(5,0,1,1) */
v_add_co_u32 v20, vcc, v1, 17                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v60, v20, s74
v_lshlrev_b32 v60, 0x2, v60                        // Bias address scaled by BPE
v_add_u32 v60, 4224, v60                           // add lds offset
ds_read_b32 v57, v60 offset:0                      // load Bias
ds_read_b32 v58, v60 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v59, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(5,0,1,2) */
v_add_co_u32 v20, vcc, v1, 18                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v64, v20, s74
v_lshlrev_b32 v64, 0x2, v64                        // Bias address scaled by BPE
v_add_u32 v64, 4224, v64                           // add lds offset
ds_read_b32 v61, v64 offset:0                      // load Bias
ds_read_b32 v62, v64 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v63, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(5,0,1,3) */
v_add_co_u32 v20, vcc, v1, 19                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v68, v20, s74
v_lshlrev_b32 v68, 0x2, v68                        // Bias address scaled by BPE
v_add_u32 v68, 4224, v68                           // add lds offset
ds_read_b32 v65, v68 offset:0                      // load Bias
ds_read_b32 v66, v68 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v67, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+7], acc40           // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+19], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+27], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+28], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+29], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+30], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+31], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+32], acc47          // copy acc to vreg[47]

/* rC *= alpha batchElements=[(5, 0, 0, 0), (5, 0, 0, 1), (5, 0, 0, 2), (5, 0, 0, 3), (5, 1, 0, 0), (5, 1, 0, 1), (5, 1, 0, 2), (5, 1, 0, 3)] */
v_mul_f32 v[vgprValuC+7], s[sgprAlpha], v[vgprValuC+7] // *= alpha
v_mul_f32 v[vgprValuC+19], s[sgprAlpha], v[vgprValuC+19] // *= alpha
v_mul_f32 v[vgprValuC+27], s[sgprAlpha], v[vgprValuC+27] // *= alpha
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_mul_f32 v[vgprValuC+32], s[sgprAlpha], v[vgprValuC+32] // *= alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
v_mul_f32 v[vgprValuC+7], v38, v[vgprValuC+7]      // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+7], v37, v[vgprValuC+7]      // C += bias
v_cvt_pk_bf16_f32 v11, v[vgprValuC+7], v[vgprValuC+7] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v11 offset:0                      // storeRemap lw
v_mul_f32 v[vgprValuC+19], v42, v[vgprValuC+19]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+19], v41, v[vgprValuC+19]    // C += bias
v_cvt_pk_bf16_f32 v23, v[vgprValuC+19], v[vgprValuC+19] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v23 offset:2                      // storeRemap lw
v_mul_f32 v[vgprValuC+27], v46, v[vgprValuC+27]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+27], v45, v[vgprValuC+27]    // C += bias
v_cvt_pk_bf16_f32 v31, v[vgprValuC+27], v[vgprValuC+27] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v31 offset:4                      // storeRemap lw
v_mul_f32 v[vgprValuC+28], v50, v[vgprValuC+28]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+28], v49, v[vgprValuC+28]    // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+28] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v32 offset:6                      // storeRemap lw
v_mul_f32 v[vgprValuC+29], v54, v[vgprValuC+29]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+29], v53, v[vgprValuC+29]    // C += bias
v_cvt_pk_bf16_f32 v33, v[vgprValuC+29], v[vgprValuC+29] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v33 offset:32                     // storeRemap lw
v_mul_f32 v[vgprValuC+30], v58, v[vgprValuC+30]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+30], v57, v[vgprValuC+30]    // C += bias
v_cvt_pk_bf16_f32 v34, v[vgprValuC+30], v[vgprValuC+30] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v34 offset:34                     // storeRemap lw
v_mul_f32 v[vgprValuC+31], v62, v[vgprValuC+31]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+31], v61, v[vgprValuC+31]    // C += bias
v_cvt_pk_bf16_f32 v35, v[vgprValuC+31], v[vgprValuC+31] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v35 offset:36                     // storeRemap lw
v_mul_f32 v[vgprValuC+32], v66, v[vgprValuC+32]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+32], v65, v[vgprValuC+32]    // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+32] // convert C to bf16 in gwvw==1
ds_write_b16 v9, v36 offset:38                     // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[74:75]                               // addr of next instr
s_add_i32 s76, label_GW_B0_FD0_VW1_Then_Deferred_Return_1, 4 // target branch offset
s_cmp_ge_i32 s76, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_4           // jump when positive
s_abs_i32 s76, s76                                 // abs offset
s_sub_u32 s74, s74, s76                            // sub target branch offset
s_subb_u32 s75, s75, 0                             // sub high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_Return_1
label_DeferredReturnDir_4:
s_add_u32 s74, s74, s76                            // add target branch offset
s_addc_u32 s75, s75, 0                             // add high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_Return_1
label_GW_B0_FD0_VW4_Then_Deferred_1:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=2 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (0,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v23, v1, s74
v_lshlrev_b32 v23, 0x2, v23                        // Bias address scaled by BPE
v_add_u32 v23, 4224, v23                           // add lds offset
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b128 v[40:43], v23 offset:0                // load Bias
ds_read_b128 v[44:47], v23 offset:1024             // load scaleAlpha
v_add_lshl_u32 v11, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(0,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v56, v20, s74
v_lshlrev_b32 v56, 0x2, v56                        // Bias address scaled by BPE
v_add_u32 v56, 4224, v56                           // add lds offset
ds_read_b128 v[48:51], v56 offset:0                // load Bias
ds_read_b128 v[52:55], v56 offset:1024             // load scaleAlpha
v_add_lshl_u32 v31, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+28], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+29], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+30], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+31], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+32], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+33], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+34], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+35], acc7           // copy acc to vreg[7]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(44)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(44)(2)
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[40:41], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[42:43], v[vgprValuC+30:vgprValuC+30+1] // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+29] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v33, v[vgprValuC+30], v[vgprValuC+31] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(52)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(52)(2)
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[48:49], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[50:51], v[vgprValuC+34:vgprValuC+34+1] // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+33] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v37, v[vgprValuC+34], v[vgprValuC+35] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (1,0,0,0:vw4); (1,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v23, v1, s74
v_lshlrev_b32 v23, 0x2, v23                        // Bias address scaled by BPE
v_add_u32 v23, 4224, v23                           // add lds offset
ds_read_b128 v[40:43], v23 offset:0                // load Bias
ds_read_b128 v[44:47], v23 offset:1024             // load scaleAlpha
v_add_lshl_u32 v11, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(1,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v56, v20, s74
v_lshlrev_b32 v56, 0x2, v56                        // Bias address scaled by BPE
v_add_u32 v56, 4224, v56                           // add lds offset
ds_read_b128 v[48:51], v56 offset:0                // load Bias
ds_read_b128 v[52:55], v56 offset:1024             // load scaleAlpha
v_add_lshl_u32 v31, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+28], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+29], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+30], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+31], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+32], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+33], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+34], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+35], acc15          // copy acc to vreg[15]

/* rC *= alpha batchElements=[(1, 0, 0, 0), (1, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(44)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(44)(2)
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[40:41], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[42:43], v[vgprValuC+30:vgprValuC+30+1] // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+29] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v33, v[vgprValuC+30], v[vgprValuC+31] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(52)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(52)(2)
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[48:49], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[50:51], v[vgprValuC+34:vgprValuC+34+1] // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+33] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v37, v[vgprValuC+34], v[vgprValuC+35] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #2 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw4); (2,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v23, v1, s74
v_lshlrev_b32 v23, 0x2, v23                        // Bias address scaled by BPE
v_add_u32 v23, 4224, v23                           // add lds offset
ds_read_b128 v[40:43], v23 offset:0                // load Bias
ds_read_b128 v[44:47], v23 offset:1024             // load scaleAlpha
v_add_lshl_u32 v11, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(2,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v56, v20, s74
v_lshlrev_b32 v56, 0x2, v56                        // Bias address scaled by BPE
v_add_u32 v56, 4224, v56                           // add lds offset
ds_read_b128 v[48:51], v56 offset:0                // load Bias
ds_read_b128 v[52:55], v56 offset:1024             // load scaleAlpha
v_add_lshl_u32 v31, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+28], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+29], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+30], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+31], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+32], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+33], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+34], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+35], acc23          // copy acc to vreg[23]

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(44)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(44)(2)
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[40:41], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[42:43], v[vgprValuC+30:vgprValuC+30+1] // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+29] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v33, v[vgprValuC+30], v[vgprValuC+31] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(52)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(52)(2)
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[48:49], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[50:51], v[vgprValuC+34:vgprValuC+34+1] // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+33] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v37, v[vgprValuC+34], v[vgprValuC+35] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #3 (d1,d0,vc1,vc0) = */
/*    (3,0,0,0:vw4); (3,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v23, v1, s74
v_lshlrev_b32 v23, 0x2, v23                        // Bias address scaled by BPE
v_add_u32 v23, 4224, v23                           // add lds offset
ds_read_b128 v[40:43], v23 offset:0                // load Bias
ds_read_b128 v[44:47], v23 offset:1024             // load scaleAlpha
v_add_lshl_u32 v11, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(3,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v56, v20, s74
v_lshlrev_b32 v56, 0x2, v56                        // Bias address scaled by BPE
v_add_u32 v56, 4224, v56                           // add lds offset
ds_read_b128 v[48:51], v56 offset:0                // load Bias
ds_read_b128 v[52:55], v56 offset:1024             // load scaleAlpha
v_add_lshl_u32 v31, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+28], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+29], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+30], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+31], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+32], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+33], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+34], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+35], acc31          // copy acc to vreg[31]

/* rC *= alpha batchElements=[(3, 0, 0, 0), (3, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(44)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(44)(2)
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[40:41], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[42:43], v[vgprValuC+30:vgprValuC+30+1] // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+29] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v33, v[vgprValuC+30], v[vgprValuC+31] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(52)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(52)(2)
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[48:49], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[50:51], v[vgprValuC+34:vgprValuC+34+1] // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+33] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v37, v[vgprValuC+34], v[vgprValuC+35] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #4 (d1,d0,vc1,vc0) = */
/*    (4,0,0,0:vw4); (4,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(4,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v23, v1, s74
v_lshlrev_b32 v23, 0x2, v23                        // Bias address scaled by BPE
v_add_u32 v23, 4224, v23                           // add lds offset
ds_read_b128 v[40:43], v23 offset:0                // load Bias
ds_read_b128 v[44:47], v23 offset:1024             // load scaleAlpha
v_add_lshl_u32 v11, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(4,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v56, v20, s74
v_lshlrev_b32 v56, 0x2, v56                        // Bias address scaled by BPE
v_add_u32 v56, 4224, v56                           // add lds offset
ds_read_b128 v[48:51], v56 offset:0                // load Bias
ds_read_b128 v[52:55], v56 offset:1024             // load scaleAlpha
v_add_lshl_u32 v31, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+28], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+29], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+30], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+31], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+32], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+33], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+34], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+35], acc39          // copy acc to vreg[39]

/* rC *= alpha batchElements=[(4, 0, 0, 0), (4, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(44)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(44)(2)
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[40:41], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[42:43], v[vgprValuC+30:vgprValuC+30+1] // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+29] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v33, v[vgprValuC+30], v[vgprValuC+31] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(52)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(52)(2)
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[48:49], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[50:51], v[vgprValuC+34:vgprValuC+34+1] // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+33] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v37, v[vgprValuC+34], v[vgprValuC+35] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #5 (d1,d0,vc1,vc0) = */
/*    (5,0,0,0:vw4); (5,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v22, BufferOOB
/* (d1,vc1,d0,vc0)=(5,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v23, v1, s74
v_lshlrev_b32 v23, 0x2, v23                        // Bias address scaled by BPE
v_add_u32 v23, 4224, v23                           // add lds offset
ds_read_b128 v[40:43], v23 offset:0                // load Bias
ds_read_b128 v[44:47], v23 offset:1024             // load scaleAlpha
v_add_lshl_u32 v11, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(5,0,1,0) */
v_add_co_u32 v20, vcc, v1, 16                      // coord0.1: coord0 += d0*sg0*VW + vc0
s_mul_i32 s74, 128, s[sgprWorkGroup0]              // wgp0 * MT0
v_sub_u32 v56, v20, s74
v_lshlrev_b32 v56, 0x2, v56                        // Bias address scaled by BPE
v_add_u32 v56, 4224, v56                           // add lds offset
ds_read_b128 v[48:51], v56 offset:0                // load Bias
ds_read_b128 v[52:55], v56 offset:1024             // load scaleAlpha
v_add_lshl_u32 v31, v5, v20, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+28], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+29], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+30], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+31], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+32], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+33], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+34], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+35], acc47          // copy acc to vreg[47]

/* rC *= alpha batchElements=[(5, 0, 0, 0), (5, 1, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], v[44:45], v[vgprValuC+28:vgprValuC+28+1] // *= ScaleAlphaVecVMulPK(44)(0)
v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], v[46:47], v[vgprValuC+30:vgprValuC+30+1] // *= ScaleAlphaVecVMulPK(44)(2)
v_pk_add_f32 v[vgprValuC+28:vgprValuC+28+1], v[40:41], v[vgprValuC+28:vgprValuC+28+1] // C += bias
v_pk_add_f32 v[vgprValuC+30:vgprValuC+30+1], v[42:43], v[vgprValuC+30:vgprValuC+30+1] // C += bias
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+29] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v33, v[vgprValuC+30], v[vgprValuC+31] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[32:33] offset:0                 // storeRemap lw
v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], v[52:53], v[vgprValuC+32:vgprValuC+32+1] // *= ScaleAlphaVecVMulPK(52)(0)
v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], v[54:55], v[vgprValuC+34:vgprValuC+34+1] // *= ScaleAlphaVecVMulPK(52)(2)
v_pk_add_f32 v[vgprValuC+32:vgprValuC+32+1], v[48:49], v[vgprValuC+32:vgprValuC+32+1] // C += bias
v_pk_add_f32 v[vgprValuC+34:vgprValuC+34+1], v[50:51], v[vgprValuC+34:vgprValuC+34+1] // C += bias
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+33] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v37, v[vgprValuC+34], v[vgprValuC+35] // convert C to bf16 and Pack with neighbor
ds_write_b64 v9, v[36:37] offset:32                // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b32 v12, v10 offset:0                      // storeRemap lr
ds_read_b32 v14, v10 offset:264                    // storeRemap lr
ds_read_b32 v16, v10 offset:528                    // storeRemap lr
ds_read_b32 v18, v10 offset:792                    // storeRemap lr

s_waitcnt lgkmcnt(3)                               // wait for LDS read
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 0                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 0                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v12, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(2)                               // wait for LDS read
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 1                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 1                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v14, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(1)                               // wait for LDS read
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 2                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 2                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v16, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
s_waitcnt lgkmcnt(0)                               // wait for LDS read
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 0                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v21, v7, 3                               // coord1 += nColPerLoad
v_add_u32 v20, v6, 1                               // coord0 += element index of load vector
v_add_u32 v11, v8, 3                               // offset coord1 += nColPerLoad
v_cmp_lt_u32 s[74:75], v20, s[sgprSizeI]           // coord0 < size0
v_cmp_lt_u32 s[76:77], v21, s[sgprSizeJ]           // coord1 < size1
s_and_b64 s[76:77], s[74:75], s[76:77]             // in0 && in1
v_mul_lo_u32 v11, v11, s[sgprStrideD1J]            // coord1 element offset =  coord1 * StrideD
v_add_lshl_u32 v11, v11, v20, 0x1                  // scale to BPE
v_cndmask_b32 v11, -1, v11, s[76:77]               // clip if OOB. offset
buffer_store_short_d16_hi v18, v11, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[74:75]                               // addr of next instr
s_add_i32 s76, label_GW_B0_FD0_VW4_Then_Deferred_Return_1, 4 // target branch offset
s_cmp_ge_i32 s76, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_5           // jump when positive
s_abs_i32 s76, s76                                 // abs offset
s_sub_u32 s74, s74, s76                            // sub target branch offset
s_subb_u32 s75, s75, 0                             // sub high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_Return_1
label_DeferredReturnDir_5:
s_add_u32 s74, s74, s76                            // add target branch offset
s_addc_u32 s75, s75, 0                             // add high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_Return_1
label_GW_Partials_E0_Deferred:
.set vgprValuC, 0
s_mov_b64 s[sgprSrdWS:sgprSrdWS+1], s[sgprAddressWS:sgprAddressWS+1]
s_mov_b32 s[sgprSrdWS+2], BufferOOB
s_mov_b32 s[sgprSrdWS+3], Srd127_96

s_mul_i32 s8, 0xc000, s[sgprPersistentWorkGroupIndex] // Offset to correct partials tile (low word)
s_mul_hi_u32 s9, 0xc000, s[sgprPersistentWorkGroupIndex] // partials tile offset (high word) for 64-bit SRD
s_add_u32 s[sgprSrdWS+0], s[sgprSrdWS+0], s8       // add lo to SRD
s_addc_u32 s[sgprSrdWS+1], s[sgprSrdWS+1], s9      // add hi (offset high word + lo carry) to SRD

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=12 */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 */

/******************************************/
/* Partials Write Batch #0 (d1,d0,vc1,vc0) = */
/*      (0,0,0,0:vw4); (0,1,0,0:vw4); (1,0,0,0:vw4); (1,1,0,0:vw4); (2,0,0,0:vw4); (2,1,0,0:vw4); (3,0,0,0:vw4); (3,1,0,0:vw4); (4,0,0,0:vw4); (4,1,0,0:vw4); (5,0,0,0:vw4); (5,1,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_accvgpr_read_b32 v[vgprValuC+32], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+33], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+34], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+35], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+36], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+37], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+38], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+39], acc7           // copy acc to vreg[7]
v_accvgpr_read_b32 v[vgprValuC+40], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+41], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+42], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+43], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+44], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+45], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+46], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+47], acc15          // copy acc to vreg[15]
v_accvgpr_read_b32 v[vgprValuC+48], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+49], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+50], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+51], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+52], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+53], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+54], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+55], acc23          // copy acc to vreg[23]
v_accvgpr_read_b32 v[vgprValuC+56], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+57], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+58], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+59], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+60], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+61], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+62], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+63], acc31          // copy acc to vreg[31]
v_accvgpr_read_b32 v[vgprValuC+64], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+65], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+66], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+67], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+68], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+69], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+70], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+71], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+72], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+73], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+74], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+75], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+76], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+77], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+78], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+79], acc47          // copy acc to vreg[47]
s_nop 1                                            // 2 wait states required before reading vgpr

/* apply mask, calc new C and issue writes */
v_mov_b32 v25, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v26, 0x7fff0000                          // fp32 Nan
v_mov_b32 v27, 0x7fff                              // rounding bias for bfloat16
v_lshlrev_b32 v11, 4, v[vgprSerial]                // v11 = v[vgprSerial] * 16
s_mov_b32 s74, 0                                   // Init sgpr offset
buffer_store_dwordx4 v[32:35], v11, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // addStore
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_store_dwordx4 v[36:39], v11, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // addStore
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_store_dwordx4 v[40:43], v11, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // addStore
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_store_dwordx4 v[44:47], v11, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // addStore
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_store_dwordx4 v[48:51], v11, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // addStore
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_store_dwordx4 v[52:55], v11, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // addStore
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_store_dwordx4 v[56:59], v11, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // addStore
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_store_dwordx4 v[60:63], v11, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // addStore
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_store_dwordx4 v[64:67], v11, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // addStore
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_store_dwordx4 v[68:71], v11, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // addStore
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_store_dwordx4 v[72:75], v11, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // addStore
s_add_u32 s74, s74, 4096                           // Inc sgpr offset
buffer_store_dwordx4 v[76:79], v11, s[sgprSrdWS:sgprSrdWS+3], s74 offen offset:0 sc0 sc1 // addStore
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_waitcnt vmcnt(0)                                 // release: wait for partials stores before flag
s_barrier                                          // store all data before setting flag
s_lshl_b32 s74, s[sgprPersistentWorkGroupIndex], 2 // flag offset based on physical partial slot
v_readfirstlane_b32 s8, v[vgprSerial]              // Wave 0 updates flags
s_cmp_eq_u32 s8, 0                                 // Check for wave 0
s_cbranch_scc0 label_SK_SkipFlagSet                // Skip flag set
s_mov_b32 s8, 1                                    // flag data
v_mov_b32 v31, s8                                  // move flag value to vgpr
v_mov_b32 v32, 0                                   // zero vaddr offset
s_mov_b64 s[88:89], s[sgprAddressFlags:sgprAddressFlags+1]
s_mov_b32 s90, BufferOOB
s_mov_b32 s91, Srd127_96
s_sub_u32 s78, 0, exec_lo
s_subb_u32 s79, 0, exec_hi
s_and_saveexec_b64 s[78:79], s[78:79]
buffer_store_dword v31, v32, s[88:91], s74 offen offset:0 sc0 sc1 // set flag
s_waitcnt vmcnt(0)                                 // release: wait for partials stores before flag
s_mov_b64 exec, s[78:79]
label_SK_SkipFlagSet:
// jump to end
s_getpc_b64 s[74:75]                               // addr of next instr
s_add_i32 s76, label_GW_Partials_E0_Deferred_Return, 4 // target branch offset
s_cmp_ge_i32 s76, 0                                // check positive or negative
s_cbranch_scc1 label_PartialsDeferredReturnDir     // jump when positive
s_abs_i32 s76, s76                                 // abs offset
s_sub_u32 s74, s74, s76                            // sub target branch offset
s_subb_u32 s75, s75, 0                             // sub high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_Partials_E0_Deferred_Return
label_PartialsDeferredReturnDir:
s_add_u32 s74, s74, s76                            // add target branch offset
s_addc_u32 s75, s75, 0                             // add high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_Partials_E0_Deferred_Return
.set vgprValuC, 4
label_GW_B0_Deferred:
.set sgprAddressScaleA, UNDEF
.set sgprAddressScaleB, UNDEF
.set sgprAddressScaleAlphaVec, UNDEF
.set sgprSrdScaleAlphaVec, UNDEF
label_GW_B0_MB:
label_GW_B0_FD0_MB:

/* Edge/NonEdge store path check (M): Size % 128 > 0 -> Edge store; else -> NonEdge store */
s_and_b32 s74, 127, s[sgprSizeI]                   // s74 = s[sgprSizeI] % 128
s_add_u32 s75, -0x1, s[sgprNumWorkGroups0]
s_cmp_ge_u32 s[sgprWorkGroup0], s75                // wg0 >= nwg0-1 ?
s_cselect_b32 s74, s74, 0                          // set rem
s_cmpk_gt_u32 s74, 0                               // rem > 0
s_cbranch_scc1 label_GW_B0_FD0_VW4_MB_Else         // jump if edges required

/* Edge/NonEdge store path check (N (isSize1)): Size % 96 > 0 -> Edge store; else -> NonEdge store */
s_mul_hi_u32 s77, s[sgprSizeJ], 89478486           // STATIC_DIV: divisor=96
s_mul_i32 s76, s[sgprSizeJ], 89478486              // tmp = dividend * magic
s_lshr_b64 s[76:77], s[76:77], 33                  // tmp = (dividend * magic) >> shift
s_mov_b32 s75, s76                                 // quotient
s_mul_i32 s76, s75, 96                             // quotient*divisor
s_sub_u32 s74, s[sgprSizeJ], s76                   // rReg = dividend - quotient*divisor
s_add_u32 s75, -0x1, s[sgprNumWorkGroups1]
s_cmp_ge_u32 s[sgprWorkGroup1], s75                // wg1 >= nwg1-1
s_cselect_b32 s74, s74, 0                          // set rem
s_cmpk_gt_u32 s74, 0                               // rem > 0
s_cbranch_scc1 label_GW_B0_FD0_VW4_MB_Then         // jump if edges required
label_GW_B0_FD0_VW4_MB_NonEdge:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=2 */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (0,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
/* (d1,vc1,d0,vc0)=(0,0,1,0) */
v_add_lshl_u32 v11, v5, v1, 2                      // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=1, coord0Vgpr=1 (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+28], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+29], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+30], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+31], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+32], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+33], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+34], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+35], acc7           // copy acc to vreg[7]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 1, 0, 0)] */

/* apply mask, calc new C and issue writes */
ds_write_b128 v9, v[32:35] offset:0                // storeRemap lw
ds_write_b128 v9, v[36:39] offset:64               // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b64 v[12:13], v10 offset:0                 // storeRemap lr
ds_read_b64 v[14:15], v10 offset:528               // storeRemap lr
ds_read_b64 v[16:17], v10 offset:1056              // storeRemap lr
ds_read_b64 v[18:19], v10 offset:1584              // storeRemap lr

v_mov_b32 v31, v8                                  // coord1
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(3)                               // wait for LDS read
buffer_store_dwordx2 v[12:13], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v31, v8, 1                               // coord1 += nColPerLoad
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(2)                               // wait for LDS read
buffer_store_dwordx2 v[14:15], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v31, v8, 2                               // coord1 += nColPerLoad
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(1)                               // wait for LDS read
buffer_store_dwordx2 v[16:17], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v31, v8, 3                               // coord1 += nColPerLoad
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(0)                               // wait for LDS read
buffer_store_dwordx2 v[18:19], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #1 (d1,d0,vc1,vc0) = */
/*    (1,0,0,0:vw4); (1,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
/* (d1,vc1,d0,vc0)=(1,0,1,0) */
v_accvgpr_read_b32 v[vgprValuC+28], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+29], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+30], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+31], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+32], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+33], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+34], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+35], acc15          // copy acc to vreg[15]

/* rC *= alpha batchElements=[(1, 0, 0, 0), (1, 1, 0, 0)] */

/* apply mask, calc new C and issue writes */

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
ds_write_b128 v9, v[32:35] offset:0                // storeRemap lw
ds_write_b128 v9, v[36:39] offset:64               // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b64 v[12:13], v10 offset:0                 // storeRemap lr
ds_read_b64 v[14:15], v10 offset:528               // storeRemap lr
ds_read_b64 v[16:17], v10 offset:1056              // storeRemap lr
ds_read_b64 v[18:19], v10 offset:1584              // storeRemap lr

v_mov_b32 v31, v8                                  // coord1
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(3)                               // wait for LDS read
buffer_store_dwordx2 v[12:13], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v31, v8, 1                               // coord1 += nColPerLoad
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(2)                               // wait for LDS read
buffer_store_dwordx2 v[14:15], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v31, v8, 2                               // coord1 += nColPerLoad
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(1)                               // wait for LDS read
buffer_store_dwordx2 v[16:17], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v31, v8, 3                               // coord1 += nColPerLoad
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(0)                               // wait for LDS read
buffer_store_dwordx2 v[18:19], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #2 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw4); (2,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
/* (d1,vc1,d0,vc0)=(2,0,1,0) */
v_accvgpr_read_b32 v[vgprValuC+28], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+29], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+30], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+31], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+32], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+33], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+34], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+35], acc23          // copy acc to vreg[23]

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 1, 0, 0)] */

/* apply mask, calc new C and issue writes */

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
ds_write_b128 v9, v[32:35] offset:0                // storeRemap lw
ds_write_b128 v9, v[36:39] offset:64               // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b64 v[12:13], v10 offset:0                 // storeRemap lr
ds_read_b64 v[14:15], v10 offset:528               // storeRemap lr
ds_read_b64 v[16:17], v10 offset:1056              // storeRemap lr
ds_read_b64 v[18:19], v10 offset:1584              // storeRemap lr

v_mov_b32 v31, v8                                  // coord1
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(3)                               // wait for LDS read
buffer_store_dwordx2 v[12:13], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v31, v8, 1                               // coord1 += nColPerLoad
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(2)                               // wait for LDS read
buffer_store_dwordx2 v[14:15], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v31, v8, 2                               // coord1 += nColPerLoad
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(1)                               // wait for LDS read
buffer_store_dwordx2 v[16:17], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v31, v8, 3                               // coord1 += nColPerLoad
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(0)                               // wait for LDS read
buffer_store_dwordx2 v[18:19], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #3 (d1,d0,vc1,vc0) = */
/*    (3,0,0,0:vw4); (3,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
/* (d1,vc1,d0,vc0)=(3,0,1,0) */
v_accvgpr_read_b32 v[vgprValuC+28], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+29], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+30], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+31], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+32], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+33], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+34], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+35], acc31          // copy acc to vreg[31]

/* rC *= alpha batchElements=[(3, 0, 0, 0), (3, 1, 0, 0)] */

/* apply mask, calc new C and issue writes */

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
ds_write_b128 v9, v[32:35] offset:0                // storeRemap lw
ds_write_b128 v9, v[36:39] offset:64               // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b64 v[12:13], v10 offset:0                 // storeRemap lr
ds_read_b64 v[14:15], v10 offset:528               // storeRemap lr
ds_read_b64 v[16:17], v10 offset:1056              // storeRemap lr
ds_read_b64 v[18:19], v10 offset:1584              // storeRemap lr

v_mov_b32 v31, v8                                  // coord1
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(3)                               // wait for LDS read
buffer_store_dwordx2 v[12:13], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v31, v8, 1                               // coord1 += nColPerLoad
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(2)                               // wait for LDS read
buffer_store_dwordx2 v[14:15], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v31, v8, 2                               // coord1 += nColPerLoad
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(1)                               // wait for LDS read
buffer_store_dwordx2 v[16:17], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v31, v8, 3                               // coord1 += nColPerLoad
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(0)                               // wait for LDS read
buffer_store_dwordx2 v[18:19], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #4 (d1,d0,vc1,vc0) = */
/*    (4,0,0,0:vw4); (4,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(4,0,0,0) */
/* (d1,vc1,d0,vc0)=(4,0,1,0) */
v_accvgpr_read_b32 v[vgprValuC+28], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+29], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+30], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+31], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+32], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+33], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+34], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+35], acc39          // copy acc to vreg[39]

/* rC *= alpha batchElements=[(4, 0, 0, 0), (4, 1, 0, 0)] */

/* apply mask, calc new C and issue writes */

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
ds_write_b128 v9, v[32:35] offset:0                // storeRemap lw
ds_write_b128 v9, v[36:39] offset:64               // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b64 v[12:13], v10 offset:0                 // storeRemap lr
ds_read_b64 v[14:15], v10 offset:528               // storeRemap lr
ds_read_b64 v[16:17], v10 offset:1056              // storeRemap lr
ds_read_b64 v[18:19], v10 offset:1584              // storeRemap lr

v_mov_b32 v31, v8                                  // coord1
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(3)                               // wait for LDS read
buffer_store_dwordx2 v[12:13], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v31, v8, 1                               // coord1 += nColPerLoad
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(2)                               // wait for LDS read
buffer_store_dwordx2 v[14:15], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v31, v8, 2                               // coord1 += nColPerLoad
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(1)                               // wait for LDS read
buffer_store_dwordx2 v[16:17], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v31, v8, 3                               // coord1 += nColPerLoad
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(0)                               // wait for LDS read
buffer_store_dwordx2 v[18:19], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #5 (d1,d0,vc1,vc0) = */
/*    (5,0,0,0:vw4); (5,1,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(5,0,0,0) */
/* (d1,vc1,d0,vc0)=(5,0,1,0) */
v_accvgpr_read_b32 v[vgprValuC+28], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+29], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+30], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+31], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+32], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+33], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+34], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+35], acc47          // copy acc to vreg[47]

/* rC *= alpha batchElements=[(5, 0, 0, 0), (5, 1, 0, 0)] */

/* apply mask, calc new C and issue writes */

/* StoreRemap: shift coord1 address */
s_mul_i32 s74, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s74        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
v_mov_b32 v20, 16                                  // set shift rows
v_add_u32 v7, v7, v20                              // shift storeRemap coord1
ds_write_b128 v9, v[32:35] offset:0                // storeRemap lw
ds_write_b128 v9, v[36:39] offset:64               // storeRemap lw
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores

/* Handle local read and global write */
s_waitcnt lgkmcnt(0)                               // wait for LDS write
s_barrier                                          // wait all lds write finished

ds_read_b64 v[12:13], v10 offset:0                 // storeRemap lr
ds_read_b64 v[14:15], v10 offset:528               // storeRemap lr
ds_read_b64 v[16:17], v10 offset:1056              // storeRemap lr
ds_read_b64 v[18:19], v10 offset:1584              // storeRemap lr

v_mov_b32 v31, v8                                  // coord1
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(3)                               // wait for LDS read
buffer_store_dwordx2 v[12:13], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v31, v8, 1                               // coord1 += nColPerLoad
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(2)                               // wait for LDS read
buffer_store_dwordx2 v[14:15], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v31, v8, 2                               // coord1 += nColPerLoad
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(1)                               // wait for LDS read
buffer_store_dwordx2 v[16:17], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth
v_add_u32 v31, v8, 3                               // coord1 += nColPerLoad
v_mul_lo_u32 v31, v31, s[sgprStrideD1J]            // coord1 offset =  coord1 * StrideD
v_add_lshl_u32 v31, v31, v6, 0x2                   // global write D address
s_waitcnt lgkmcnt(0)                               // wait for LDS read
buffer_store_dwordx2 v[18:19], v31, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D StoreRemapVectorWidth

s_barrier                                          // wait all lds read finished
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End                              // jump to end
label_GW_B0_FD0_VW4_MB_NonEdgeEnd:
label_GW_B0_FD0_VW4_MB_Then:
// edge store (deferred)
s_getpc_b64 s[74:75]                               // addr of next instr
s_add_i32 s76, label_GW_B0_FD0_VW4_Then_Deferred, 4 // target branch offset
s_cmp_ge_i32 s76, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_1             // jump when positive
s_abs_i32 s76, s76                                 // abs offset
s_sub_u32 s74, s74, s76                            // sub target branch offset
s_subb_u32 s75, s75, 0                             // sub high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred
label_ThenDeferredDir_1:
s_add_u32 s74, s74, s76                            // add target branch offset
s_addc_u32 s75, s75, 0                             // add high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred
/* ============================================================ */
/*  Edge store B0 FD0 VW4 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_FD0_VW4_Then_Deferred_Return:
// jump to end
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s62, label_GW_End, 4                     // target branch offset
s_cmp_ge_i32 s62, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_1       // jump when positive
s_abs_i32 s62, s62                                 // abs offset
s_sub_u32 s8, s8, s62                              // sub target branch offset
s_subb_u32 s9, s9, 0                               // sub high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End
label_ThenDeferredReturnDir_1:
s_add_u32 s8, s8, s62                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End
label_GW_B0_FD0_VW4_MB_Else:
label_GW_B0_FD0_VW1_MB_Else:
label_GW_B0_FD0_VW1_MB_Then:
// edge store (deferred)
s_getpc_b64 s[74:75]                               // addr of next instr
s_add_i32 s76, label_GW_B0_FD0_VW1_Then_Deferred, 4 // target branch offset
s_cmp_ge_i32 s76, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir               // jump when positive
s_abs_i32 s76, s76                                 // abs offset
s_sub_u32 s74, s74, s76                            // sub target branch offset
s_subb_u32 s75, s75, 0                             // sub high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred
label_ThenDeferredDir:
s_add_u32 s74, s74, s76                            // add target branch offset
s_addc_u32 s75, s75, 0                             // add high and carry
s_setpc_b64 s[74:75]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred
/* ============================================================ */
/*  Edge store B0 FD0 VW1 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_FD0_VW1_Then_Deferred_Return:
// jump to end
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s62, label_GW_End, 4                     // target branch offset
s_cmp_ge_i32 s62, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir         // jump when positive
s_abs_i32 s62, s62                                 // abs offset
s_sub_u32 s8, s8, s62                              // sub target branch offset
s_subb_u32 s9, s9, 0                               // sub high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End
label_ThenDeferredReturnDir:
s_add_u32 s8, s8, s62                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End
label_GW_End:
label_KernelEnd:
s_endpgm                                           // Kernel End
label_ASM_End:  /// The end of the kernel
