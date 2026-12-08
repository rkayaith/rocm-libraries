
/******************************************/
/* Begin Kernel                           */
/******************************************/
.amdgcn_target "amdgcn-amd-amdhsa--gfx950"
.text
.protected Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_H_UserArgs_MT256x256x128_MI16x16x1_SN_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT8_4_MXLIBL_MXSFHPS_MO64_MGRIPM3_NTn1_NTA0_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP0_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG32_16_1_WGMXCC1_WQS0
.globl Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_H_UserArgs_MT256x256x128_MI16x16x1_SN_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT8_4_MXLIBL_MXSFHPS_MO64_MGRIPM3_NTn1_NTA0_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP0_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG32_16_1_WGMXCC1_WQS0
.p2align 8
.type Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_H_UserArgs_MT256x256x128_MI16x16x1_SN_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT8_4_MXLIBL_MXSFHPS_MO64_MGRIPM3_NTn1_NTA0_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP0_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG32_16_1_WGMXCC1_WQS0,@function
.section .rodata,#alloc
.p2align 6
.amdhsa_kernel Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_H_UserArgs_MT256x256x128_MI16x16x1_SN_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT8_4_MXLIBL_MXSFHPS_MO64_MGRIPM3_NTn1_NTA0_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP0_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG32_16_1_WGMXCC1_WQS0
  .amdhsa_user_sgpr_kernarg_segment_ptr 1
  .amdhsa_accum_offset 128 // accvgpr offset
  .amdhsa_next_free_vgpr 256 // vgprs
  .amdhsa_next_free_sgpr 96 // sgprs
  .amdhsa_group_segment_fixed_size 163840 // lds bytes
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
/* Num VGPR   =128 */
/* Num AccVGPR=128 */
/* Num SGPR   =96 */

/******************************************/
/* Optimizations and Config:              */
/******************************************/
/* ThreadTile= 32 x 4 */
/* SubGroup= 8 x 64 */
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
  - .name: Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_H_UserArgs_MT256x256x128_MI16x16x1_SN_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT8_4_MXLIBL_MXSFHPS_MO64_MGRIPM3_NTn1_NTA0_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP0_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG32_16_1_WGMXCC1_WQS0
    .symbol: 'Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_H_UserArgs_MT256x256x128_MI16x16x1_SN_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT8_4_MXLIBL_MXSFHPS_MO64_MGRIPM3_NTn1_NTA0_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP0_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG32_16_1_WGMXCC1_WQS0.kd'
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
      - .name:            betapad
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
      - .name:            batchOffsetD
        .size:            8
        .offset:          192
        .value_kind:      by_value
        .value_type:      u64
      - .name:            batchOffsetC
        .size:            8
        .offset:          200
        .value_kind:      by_value
        .value_type:      u64
      - .name:            batchOffsetA
        .size:            8
        .offset:          208
        .value_kind:      by_value
        .value_type:      u64
      - .name:            batchOffsetB
        .size:            8
        .offset:          216
        .value_kind:      by_value
        .value_type:      u64
    .group_segment_fixed_size:   163840
    .kernarg_segment_align:      8
    .kernarg_segment_size:       224
    .max_flat_workgroup_size:    512
    .private_segment_fixed_size: 0
    .sgpr_count:                 96
    .sgpr_spill_count:           0
    .vgpr_count:                 128
    .vgpr_spill_count:           0
    .wavefront_size:             64
...
.end_amdgpu_metadata
Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_H_UserArgs_MT256x256x128_MI16x16x1_SN_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUAMB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT8_4_MXLIBL_MXSFHPS_MO64_MGRIPM3_NTn1_NTA0_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP0_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SKFTR0_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSSK_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG32_16_1_WGMXCC1_WQS0:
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
.set sgprBetapad, 45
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
.set sgprSkPartialIdx, sgprBetapad+0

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

.set MT0, 256
.set MT1, 256
.set DepthU, 128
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
.set LdsOneBlockSize, 67584
.set LdsBlockEndSize, 135168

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
s_mov_b32 m0, 0x28000                              // LDS clamp at 163840 bytes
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
s_nop 1 // hazscan: valu-exec-rwlane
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
s_lshr_b32 s[sgprNumWorkGroups0], s[sgprSizesFree+0], 8 // s[sgprNumWorkGroups0] = s[sgprSizesFree+0] / 256
s_and_b32 s58, 255, s[sgprSizesFree+0]             // s58 = s[sgprSizesFree+0] % 256
s_cmp_gt_u32 s58, 0                                // Check if remainder > 0
s_addc_u32 s[sgprNumWorkGroups0], s[sgprNumWorkGroups0], 0 // Increment if remainder > 0
s_lshr_b32 s[sgprNumWorkGroups1], s[sgprSizesFree+1], 8 // s[sgprNumWorkGroups1] = s[sgprSizesFree+1] / 256
s_and_b32 s58, 255, s[sgprSizesFree+1]             // s58 = s[sgprSizesFree+1] % 256
s_cmp_gt_u32 s58, 0                                // Check if remainder > 0
s_addc_u32 s[sgprNumWorkGroups1], s[sgprNumWorkGroups1], 0 // Increment if remainder > 0
s_waitcnt lgkmcnt(0)                               // wait for 132/0 bytes of kern args over preload
s_branch label_MultiGemmEnd
label_MultiGemm:

/* Check if custom structure pointer is null */
s_and_b32 s12, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s12, 2                                // ArgType == 2 ?
s_cbranch_scc1 label_IsExternalValid               // branch if ArgType == 2
s_mov_b32 s11, 176                                 // KernArgAddressOffset
s_mul_i32 s80, s56, 4
s_mov_b64 s[74:75], s[sgprKernArgAddress:sgprKernArgAddress+1]
s_branch label_IsExternalValidEnd
label_IsExternalValid:
s_mov_b32 s11, 284
s_mov_b32 s80, 0
s_mov_b64 s[74:75], s[sgprKernArgAddress:sgprKernArgAddress+1]
label_IsExternalValidEnd:
s_cmpk_eq_u32 s56, 1                               // if gemm_count is 1?
s_cbranch_scc1 label_GG_WaveSearch_OneGemm         // one gemm: the scalar path below

/* Grouped Gemm:: wave-parallel search, 64 gemms per chunk, 6 chunks per load */
s_waitcnt lgkmcnt(0)
v_and_b32 v28, 63, v[vgprSerial]                   // lane id
s_mov_b32 s10, 0                                   // first gemm of the load
s_mov_b32 s81, 0                                   // tiles before the chunk
label_GG_WaveSearch_Loop:
v_add_u32 v29, s10, v28                            // gemm index
v_cmp_gt_u32 s[76:77], s56, v29                    // index < gemm count
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, 0, v29, s[76:77]                // out-of-range lanes read gemm 0
v_mul_lo_u32 v29, v29, s11                         // gemm index * arg stride
v_add_u32 v29, s80, v29                            // + offset of the first gemm
global_load_dwordx4 v[4:7], v29, s[74:75]          // chunk 0: load M, N, B, K
s_add_u32 s78, s10, 64
s_cmp_ge_u32 s78, s56                              // chunk 1 past the last gemm?
s_cbranch_scc1 label_GG_WaveSearch_LoadsDone
v_add_u32 v29, s10, v28                            // gemm index
v_add_u32 v29, 64, v29
v_cmp_gt_u32 s[76:77], s56, v29                    // index < gemm count
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, 0, v29, s[76:77]                // out-of-range lanes read gemm 0
v_mul_lo_u32 v29, v29, s11                         // gemm index * arg stride
v_add_u32 v29, s80, v29                            // + offset of the first gemm
global_load_dwordx4 v[8:11], v29, s[74:75]         // chunk 1: load M, N, B, K
s_add_u32 s78, s10, 128
s_cmp_ge_u32 s78, s56                              // chunk 2 past the last gemm?
s_cbranch_scc1 label_GG_WaveSearch_LoadsDone
v_add_u32 v29, s10, v28                            // gemm index
v_add_u32 v29, 128, v29
v_cmp_gt_u32 s[76:77], s56, v29                    // index < gemm count
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, 0, v29, s[76:77]                // out-of-range lanes read gemm 0
v_mul_lo_u32 v29, v29, s11                         // gemm index * arg stride
v_add_u32 v29, s80, v29                            // + offset of the first gemm
global_load_dwordx4 v[12:15], v29, s[74:75]        // chunk 2: load M, N, B, K
s_add_u32 s78, s10, 192
s_cmp_ge_u32 s78, s56                              // chunk 3 past the last gemm?
s_cbranch_scc1 label_GG_WaveSearch_LoadsDone
v_add_u32 v29, s10, v28                            // gemm index
v_add_u32 v29, 192, v29
v_cmp_gt_u32 s[76:77], s56, v29                    // index < gemm count
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, 0, v29, s[76:77]                // out-of-range lanes read gemm 0
v_mul_lo_u32 v29, v29, s11                         // gemm index * arg stride
v_add_u32 v29, s80, v29                            // + offset of the first gemm
global_load_dwordx4 v[16:19], v29, s[74:75]        // chunk 3: load M, N, B, K
s_add_u32 s78, s10, 256
s_cmp_ge_u32 s78, s56                              // chunk 4 past the last gemm?
s_cbranch_scc1 label_GG_WaveSearch_LoadsDone
v_add_u32 v29, s10, v28                            // gemm index
v_add_u32 v29, 256, v29
v_cmp_gt_u32 s[76:77], s56, v29                    // index < gemm count
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, 0, v29, s[76:77]                // out-of-range lanes read gemm 0
v_mul_lo_u32 v29, v29, s11                         // gemm index * arg stride
v_add_u32 v29, s80, v29                            // + offset of the first gemm
global_load_dwordx4 v[20:23], v29, s[74:75]        // chunk 4: load M, N, B, K
s_add_u32 s78, s10, 320
s_cmp_ge_u32 s78, s56                              // chunk 5 past the last gemm?
s_cbranch_scc1 label_GG_WaveSearch_LoadsDone
v_add_u32 v29, s10, v28                            // gemm index
v_add_u32 v29, 320, v29
v_cmp_gt_u32 s[76:77], s56, v29                    // index < gemm count
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, 0, v29, s[76:77]                // out-of-range lanes read gemm 0
v_mul_lo_u32 v29, v29, s11                         // gemm index * arg stride
v_add_u32 v29, s80, v29                            // + offset of the first gemm
global_load_dwordx4 v[24:27], v29, s[74:75]        // chunk 5: load M, N, B, K
label_GG_WaveSearch_LoadsDone:
s_waitcnt vmcnt(0)
/* chunk 0 */
v_add_u32 v29, s10, v28                            // gemm index
v_cmp_gt_u32 s[76:77], s56, v29                    // index < gemm count
v_lshrrev_b32 v30, 8, v4
v_and_b32 v32, 255, v4
v_cmp_lt_u32 vcc, 0, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v30, vcc, v30, 0, vcc                // ceil(size / MT)
v_lshrrev_b32 v32, 8, v5
v_and_b32 v29, 255, v5
v_cmp_lt_u32 vcc, 0, v29
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v32, vcc, v32, 0, vcc                // ceil(size / MT)
v_mul_lo_u32 v30, v30, v32
v_mul_lo_u32 v30, v30, v6                          // * batch
v_cndmask_b32 v30, 0, v30, s[76:77]                // out-of-range lanes own no tiles
/* inclusive scan within each row of 16 lanes */
v_mov_b32 v31, v30
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:1 bound_ctrl:0
v_add_u32 v31, v31, v32
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:2 bound_ctrl:0
v_add_u32 v31, v31, v32
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:4 bound_ctrl:0
v_add_u32 v31, v31, v32
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:8 bound_ctrl:0
v_add_u32 v31, v31, v32
s_nop 1
v_readlane_b32 s16, v31, 15                        // row 0 total
v_readlane_b32 s17, v31, 31                        // row 1 total
v_readlane_b32 s18, v31, 47                        // row 2 total
v_readlane_b32 s19, v31, 63                        // row 3 total
s_nop 4
s_add_u32 s16, s16, s81
s_add_u32 s17, s17, s16                            // tiles through row 1
s_add_u32 s18, s18, s17                            // tiles through row 2
s_add_u32 s19, s19, s18                            // tiles through row 3
v_mov_b32 v29, s81                                 // tiles before this lane's row
v_mov_b32 v32, s16
v_cmp_lt_u32 s[76:77], 15, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[76:77]
v_mov_b32 v32, s17
v_cmp_lt_u32 s[76:77], 31, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[76:77]
v_mov_b32 v32, s18
v_cmp_lt_u32 s[76:77], 47, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[76:77]
v_add_u32 v31, v31, v29                            // inclusive tile prefix
v_cmp_lt_u32 s[76:77], s[sgprWorkGroup0], v31      // wg < prefix
s_or_b32 s78, s76, s77
s_cbranch_scc1 label_GG_WaveSearch_Hit0
s_mov_b32 s81, s19
s_add_u32 s78, s10, 64
s_cmp_ge_u32 s78, s56                              // last chunk?
s_cbranch_scc1 label_GG_WaveSearch_Last0
/* chunk 1 */
v_add_u32 v29, s10, v28                            // gemm index
v_add_u32 v29, 64, v29
v_cmp_gt_u32 s[76:77], s56, v29                    // index < gemm count
v_lshrrev_b32 v30, 8, v8
v_and_b32 v32, 255, v8
v_cmp_lt_u32 vcc, 0, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v30, vcc, v30, 0, vcc                // ceil(size / MT)
v_lshrrev_b32 v32, 8, v9
v_and_b32 v29, 255, v9
v_cmp_lt_u32 vcc, 0, v29
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v32, vcc, v32, 0, vcc                // ceil(size / MT)
v_mul_lo_u32 v30, v30, v32
v_mul_lo_u32 v30, v30, v10                         // * batch
v_cndmask_b32 v30, 0, v30, s[76:77]                // out-of-range lanes own no tiles
/* inclusive scan within each row of 16 lanes */
v_mov_b32 v31, v30
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:1 bound_ctrl:0
v_add_u32 v31, v31, v32
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:2 bound_ctrl:0
v_add_u32 v31, v31, v32
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:4 bound_ctrl:0
v_add_u32 v31, v31, v32
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:8 bound_ctrl:0
v_add_u32 v31, v31, v32
s_nop 1
v_readlane_b32 s16, v31, 15                        // row 0 total
v_readlane_b32 s17, v31, 31                        // row 1 total
v_readlane_b32 s18, v31, 47                        // row 2 total
v_readlane_b32 s19, v31, 63                        // row 3 total
s_nop 4
s_add_u32 s16, s16, s81
s_add_u32 s17, s17, s16                            // tiles through row 1
s_add_u32 s18, s18, s17                            // tiles through row 2
s_add_u32 s19, s19, s18                            // tiles through row 3
v_mov_b32 v29, s81                                 // tiles before this lane's row
v_mov_b32 v32, s16
v_cmp_lt_u32 s[76:77], 15, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[76:77]
v_mov_b32 v32, s17
v_cmp_lt_u32 s[76:77], 31, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[76:77]
v_mov_b32 v32, s18
v_cmp_lt_u32 s[76:77], 47, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[76:77]
v_add_u32 v31, v31, v29                            // inclusive tile prefix
v_cmp_lt_u32 s[76:77], s[sgprWorkGroup0], v31      // wg < prefix
s_or_b32 s78, s76, s77
s_cbranch_scc1 label_GG_WaveSearch_Hit1
s_mov_b32 s81, s19
s_add_u32 s78, s10, 128
s_cmp_ge_u32 s78, s56                              // last chunk?
s_cbranch_scc1 label_GG_WaveSearch_Last1
/* chunk 2 */
v_add_u32 v29, s10, v28                            // gemm index
v_add_u32 v29, 128, v29
v_cmp_gt_u32 s[76:77], s56, v29                    // index < gemm count
v_lshrrev_b32 v30, 8, v12
v_and_b32 v32, 255, v12
v_cmp_lt_u32 vcc, 0, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v30, vcc, v30, 0, vcc                // ceil(size / MT)
v_lshrrev_b32 v32, 8, v13
v_and_b32 v29, 255, v13
v_cmp_lt_u32 vcc, 0, v29
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v32, vcc, v32, 0, vcc                // ceil(size / MT)
v_mul_lo_u32 v30, v30, v32
v_mul_lo_u32 v30, v30, v14                         // * batch
v_cndmask_b32 v30, 0, v30, s[76:77]                // out-of-range lanes own no tiles
/* inclusive scan within each row of 16 lanes */
v_mov_b32 v31, v30
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:1 bound_ctrl:0
v_add_u32 v31, v31, v32
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:2 bound_ctrl:0
v_add_u32 v31, v31, v32
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:4 bound_ctrl:0
v_add_u32 v31, v31, v32
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:8 bound_ctrl:0
v_add_u32 v31, v31, v32
s_nop 1
v_readlane_b32 s16, v31, 15                        // row 0 total
v_readlane_b32 s17, v31, 31                        // row 1 total
v_readlane_b32 s18, v31, 47                        // row 2 total
v_readlane_b32 s19, v31, 63                        // row 3 total
s_nop 4
s_add_u32 s16, s16, s81
s_add_u32 s17, s17, s16                            // tiles through row 1
s_add_u32 s18, s18, s17                            // tiles through row 2
s_add_u32 s19, s19, s18                            // tiles through row 3
v_mov_b32 v29, s81                                 // tiles before this lane's row
v_mov_b32 v32, s16
v_cmp_lt_u32 s[76:77], 15, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[76:77]
v_mov_b32 v32, s17
v_cmp_lt_u32 s[76:77], 31, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[76:77]
v_mov_b32 v32, s18
v_cmp_lt_u32 s[76:77], 47, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[76:77]
v_add_u32 v31, v31, v29                            // inclusive tile prefix
v_cmp_lt_u32 s[76:77], s[sgprWorkGroup0], v31      // wg < prefix
s_or_b32 s78, s76, s77
s_cbranch_scc1 label_GG_WaveSearch_Hit2
s_mov_b32 s81, s19
s_add_u32 s78, s10, 192
s_cmp_ge_u32 s78, s56                              // last chunk?
s_cbranch_scc1 label_GG_WaveSearch_Last2
/* chunk 3 */
v_add_u32 v29, s10, v28                            // gemm index
v_add_u32 v29, 192, v29
v_cmp_gt_u32 s[76:77], s56, v29                    // index < gemm count
v_lshrrev_b32 v30, 8, v16
v_and_b32 v32, 255, v16
v_cmp_lt_u32 vcc, 0, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v30, vcc, v30, 0, vcc                // ceil(size / MT)
v_lshrrev_b32 v32, 8, v17
v_and_b32 v29, 255, v17
v_cmp_lt_u32 vcc, 0, v29
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v32, vcc, v32, 0, vcc                // ceil(size / MT)
v_mul_lo_u32 v30, v30, v32
v_mul_lo_u32 v30, v30, v18                         // * batch
v_cndmask_b32 v30, 0, v30, s[76:77]                // out-of-range lanes own no tiles
/* inclusive scan within each row of 16 lanes */
v_mov_b32 v31, v30
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:1 bound_ctrl:0
v_add_u32 v31, v31, v32
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:2 bound_ctrl:0
v_add_u32 v31, v31, v32
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:4 bound_ctrl:0
v_add_u32 v31, v31, v32
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:8 bound_ctrl:0
v_add_u32 v31, v31, v32
s_nop 1
v_readlane_b32 s16, v31, 15                        // row 0 total
v_readlane_b32 s17, v31, 31                        // row 1 total
v_readlane_b32 s18, v31, 47                        // row 2 total
v_readlane_b32 s19, v31, 63                        // row 3 total
s_nop 4
s_add_u32 s16, s16, s81
s_add_u32 s17, s17, s16                            // tiles through row 1
s_add_u32 s18, s18, s17                            // tiles through row 2
s_add_u32 s19, s19, s18                            // tiles through row 3
v_mov_b32 v29, s81                                 // tiles before this lane's row
v_mov_b32 v32, s16
v_cmp_lt_u32 s[76:77], 15, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[76:77]
v_mov_b32 v32, s17
v_cmp_lt_u32 s[76:77], 31, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[76:77]
v_mov_b32 v32, s18
v_cmp_lt_u32 s[76:77], 47, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[76:77]
v_add_u32 v31, v31, v29                            // inclusive tile prefix
v_cmp_lt_u32 s[76:77], s[sgprWorkGroup0], v31      // wg < prefix
s_or_b32 s78, s76, s77
s_cbranch_scc1 label_GG_WaveSearch_Hit3
s_mov_b32 s81, s19
s_add_u32 s78, s10, 256
s_cmp_ge_u32 s78, s56                              // last chunk?
s_cbranch_scc1 label_GG_WaveSearch_Last3
/* chunk 4 */
v_add_u32 v29, s10, v28                            // gemm index
v_add_u32 v29, 256, v29
v_cmp_gt_u32 s[76:77], s56, v29                    // index < gemm count
v_lshrrev_b32 v30, 8, v20
v_and_b32 v32, 255, v20
v_cmp_lt_u32 vcc, 0, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v30, vcc, v30, 0, vcc                // ceil(size / MT)
v_lshrrev_b32 v32, 8, v21
v_and_b32 v29, 255, v21
v_cmp_lt_u32 vcc, 0, v29
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v32, vcc, v32, 0, vcc                // ceil(size / MT)
v_mul_lo_u32 v30, v30, v32
v_mul_lo_u32 v30, v30, v22                         // * batch
v_cndmask_b32 v30, 0, v30, s[76:77]                // out-of-range lanes own no tiles
/* inclusive scan within each row of 16 lanes */
v_mov_b32 v31, v30
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:1 bound_ctrl:0
v_add_u32 v31, v31, v32
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:2 bound_ctrl:0
v_add_u32 v31, v31, v32
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:4 bound_ctrl:0
v_add_u32 v31, v31, v32
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:8 bound_ctrl:0
v_add_u32 v31, v31, v32
s_nop 1
v_readlane_b32 s16, v31, 15                        // row 0 total
v_readlane_b32 s17, v31, 31                        // row 1 total
v_readlane_b32 s18, v31, 47                        // row 2 total
v_readlane_b32 s19, v31, 63                        // row 3 total
s_nop 4
s_add_u32 s16, s16, s81
s_add_u32 s17, s17, s16                            // tiles through row 1
s_add_u32 s18, s18, s17                            // tiles through row 2
s_add_u32 s19, s19, s18                            // tiles through row 3
v_mov_b32 v29, s81                                 // tiles before this lane's row
v_mov_b32 v32, s16
v_cmp_lt_u32 s[76:77], 15, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[76:77]
v_mov_b32 v32, s17
v_cmp_lt_u32 s[76:77], 31, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[76:77]
v_mov_b32 v32, s18
v_cmp_lt_u32 s[76:77], 47, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[76:77]
v_add_u32 v31, v31, v29                            // inclusive tile prefix
v_cmp_lt_u32 s[76:77], s[sgprWorkGroup0], v31      // wg < prefix
s_or_b32 s78, s76, s77
s_cbranch_scc1 label_GG_WaveSearch_Hit4
s_mov_b32 s81, s19
s_add_u32 s78, s10, 320
s_cmp_ge_u32 s78, s56                              // last chunk?
s_cbranch_scc1 label_GG_WaveSearch_Last4
/* chunk 5 */
v_add_u32 v29, s10, v28                            // gemm index
v_add_u32 v29, 320, v29
v_cmp_gt_u32 s[76:77], s56, v29                    // index < gemm count
v_lshrrev_b32 v30, 8, v24
v_and_b32 v32, 255, v24
v_cmp_lt_u32 vcc, 0, v32
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v30, vcc, v30, 0, vcc                // ceil(size / MT)
v_lshrrev_b32 v32, 8, v25
v_and_b32 v29, 255, v25
v_cmp_lt_u32 vcc, 0, v29
s_nop 1 // hazscan: valu-sgpr-valu
v_addc_co_u32 v32, vcc, v32, 0, vcc                // ceil(size / MT)
v_mul_lo_u32 v30, v30, v32
v_mul_lo_u32 v30, v30, v26                         // * batch
v_cndmask_b32 v30, 0, v30, s[76:77]                // out-of-range lanes own no tiles
/* inclusive scan within each row of 16 lanes */
v_mov_b32 v31, v30
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:1 bound_ctrl:0
v_add_u32 v31, v31, v32
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:2 bound_ctrl:0
v_add_u32 v31, v31, v32
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:4 bound_ctrl:0
v_add_u32 v31, v31, v32
v_mov_b32 v32, 0
s_nop 1                                            // VALU write -> DPP read
v_mov_b32 v32, v31 row_shr:8 bound_ctrl:0
v_add_u32 v31, v31, v32
s_nop 1
v_readlane_b32 s16, v31, 15                        // row 0 total
v_readlane_b32 s17, v31, 31                        // row 1 total
v_readlane_b32 s18, v31, 47                        // row 2 total
v_readlane_b32 s19, v31, 63                        // row 3 total
s_nop 4
s_add_u32 s16, s16, s81
s_add_u32 s17, s17, s16                            // tiles through row 1
s_add_u32 s18, s18, s17                            // tiles through row 2
s_add_u32 s19, s19, s18                            // tiles through row 3
v_mov_b32 v29, s81                                 // tiles before this lane's row
v_mov_b32 v32, s16
v_cmp_lt_u32 s[76:77], 15, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[76:77]
v_mov_b32 v32, s17
v_cmp_lt_u32 s[76:77], 31, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[76:77]
v_mov_b32 v32, s18
v_cmp_lt_u32 s[76:77], 47, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[76:77]
v_add_u32 v31, v31, v29                            // inclusive tile prefix
v_cmp_lt_u32 s[76:77], s[sgprWorkGroup0], v31      // wg < prefix
s_or_b32 s78, s76, s77
s_cbranch_scc1 label_GG_WaveSearch_Hit5
s_mov_b32 s81, s19
s_add_u32 s78, s10, 384
s_cmp_ge_u32 s78, s56                              // last chunk?
s_cbranch_scc1 label_GG_WaveSearch_Last5
s_add_u32 s10, s10, 384
s_branch label_GG_WaveSearch_Loop
label_GG_WaveSearch_Last0:
s_sub_u32 s79, s56, 1
s_sub_u32 s79, s79, s10                            // past the last tile: last gemm
s_branch label_GG_WaveSearch_Select0
label_GG_WaveSearch_Hit0:
s_ff1_i32_b32 s78, s77                             // ff1(cmp_hi)
s_add_u32 s78, s78, 32
s_ff1_i32_b32 s79, s76                             // ff1(cmp_lo)
s_cmp_eq_i32 s79, -1
s_cselect_b32 s79, s78, s79
label_GG_WaveSearch_Select0:
v_readlane_b32 s16, v4, s79
v_readlane_b32 s17, v5, s79
v_readlane_b32 s18, v6, s79
v_readlane_b32 s19, v7, s79
v_readlane_b32 s78, v30, s79                       // tiles of the gemm
v_readlane_b32 s81, v31, s79                       // inclusive tile prefix
s_add_u32 s10, s10, s79
s_add_u32 s10, s10, 1                              // gemm index + 1
s_nop 4
s_branch label_FOUND
label_GG_WaveSearch_Last1:
s_sub_u32 s79, s56, 65
s_sub_u32 s79, s79, s10                            // past the last tile: last gemm
s_branch label_GG_WaveSearch_Select1
label_GG_WaveSearch_Hit1:
s_ff1_i32_b32 s78, s77                             // ff1(cmp_hi)
s_add_u32 s78, s78, 32
s_ff1_i32_b32 s79, s76                             // ff1(cmp_lo)
s_cmp_eq_i32 s79, -1
s_cselect_b32 s79, s78, s79
label_GG_WaveSearch_Select1:
v_readlane_b32 s16, v8, s79
v_readlane_b32 s17, v9, s79
v_readlane_b32 s18, v10, s79
v_readlane_b32 s19, v11, s79
v_readlane_b32 s78, v30, s79                       // tiles of the gemm
v_readlane_b32 s81, v31, s79                       // inclusive tile prefix
s_add_u32 s10, s10, s79
s_add_u32 s10, s10, 65                             // gemm index + 1
s_nop 4
s_branch label_FOUND
label_GG_WaveSearch_Last2:
s_sub_u32 s79, s56, 129
s_sub_u32 s79, s79, s10                            // past the last tile: last gemm
s_branch label_GG_WaveSearch_Select2
label_GG_WaveSearch_Hit2:
s_ff1_i32_b32 s78, s77                             // ff1(cmp_hi)
s_add_u32 s78, s78, 32
s_ff1_i32_b32 s79, s76                             // ff1(cmp_lo)
s_cmp_eq_i32 s79, -1
s_cselect_b32 s79, s78, s79
label_GG_WaveSearch_Select2:
v_readlane_b32 s16, v12, s79
v_readlane_b32 s17, v13, s79
v_readlane_b32 s18, v14, s79
v_readlane_b32 s19, v15, s79
v_readlane_b32 s78, v30, s79                       // tiles of the gemm
v_readlane_b32 s81, v31, s79                       // inclusive tile prefix
s_add_u32 s10, s10, s79
s_add_u32 s10, s10, 129                            // gemm index + 1
s_nop 4
s_branch label_FOUND
label_GG_WaveSearch_Last3:
s_sub_u32 s79, s56, 193
s_sub_u32 s79, s79, s10                            // past the last tile: last gemm
s_branch label_GG_WaveSearch_Select3
label_GG_WaveSearch_Hit3:
s_ff1_i32_b32 s78, s77                             // ff1(cmp_hi)
s_add_u32 s78, s78, 32
s_ff1_i32_b32 s79, s76                             // ff1(cmp_lo)
s_cmp_eq_i32 s79, -1
s_cselect_b32 s79, s78, s79
label_GG_WaveSearch_Select3:
v_readlane_b32 s16, v16, s79
v_readlane_b32 s17, v17, s79
v_readlane_b32 s18, v18, s79
v_readlane_b32 s19, v19, s79
v_readlane_b32 s78, v30, s79                       // tiles of the gemm
v_readlane_b32 s81, v31, s79                       // inclusive tile prefix
s_add_u32 s10, s10, s79
s_add_u32 s10, s10, 193                            // gemm index + 1
s_nop 4
s_branch label_FOUND
label_GG_WaveSearch_Last4:
s_sub_u32 s79, s56, 257
s_sub_u32 s79, s79, s10                            // past the last tile: last gemm
s_branch label_GG_WaveSearch_Select4
label_GG_WaveSearch_Hit4:
s_ff1_i32_b32 s78, s77                             // ff1(cmp_hi)
s_add_u32 s78, s78, 32
s_ff1_i32_b32 s79, s76                             // ff1(cmp_lo)
s_cmp_eq_i32 s79, -1
s_cselect_b32 s79, s78, s79
label_GG_WaveSearch_Select4:
v_readlane_b32 s16, v20, s79
v_readlane_b32 s17, v21, s79
v_readlane_b32 s18, v22, s79
v_readlane_b32 s19, v23, s79
v_readlane_b32 s78, v30, s79                       // tiles of the gemm
v_readlane_b32 s81, v31, s79                       // inclusive tile prefix
s_add_u32 s10, s10, s79
s_add_u32 s10, s10, 257                            // gemm index + 1
s_nop 4
s_branch label_FOUND
label_GG_WaveSearch_Last5:
s_sub_u32 s79, s56, 321
s_sub_u32 s79, s79, s10                            // past the last tile: last gemm
s_branch label_GG_WaveSearch_Select5
label_GG_WaveSearch_Hit5:
s_ff1_i32_b32 s78, s77                             // ff1(cmp_hi)
s_add_u32 s78, s78, 32
s_ff1_i32_b32 s79, s76                             // ff1(cmp_lo)
s_cmp_eq_i32 s79, -1
s_cselect_b32 s79, s78, s79
label_GG_WaveSearch_Select5:
v_readlane_b32 s16, v24, s79
v_readlane_b32 s17, v25, s79
v_readlane_b32 s18, v26, s79
v_readlane_b32 s19, v27, s79
v_readlane_b32 s78, v30, s79                       // tiles of the gemm
v_readlane_b32 s81, v31, s79                       // inclusive tile prefix
s_add_u32 s10, s10, s79
s_add_u32 s10, s10, 321                            // gemm index + 1
s_nop 4
s_branch label_FOUND
label_GG_WaveSearch_OneGemm:

/* Grouped Gemm:: prefetch 1 arg load */
s_mov_b32 s10, 1
s_mov_b32 s81, 0
s_load_dwordx4 s[16:19], s[74:75], s80

/* Grouped Gemm:: noLoadLoop */
label_wgTable_noLoadLoop:
s_waitcnt lgkmcnt(0)
s_lshr_b32 s78, s16, 8                             // s78 = s16 / 256
s_and_b32 s76, 255, s16                            // s76 = s16 % 256
s_addc_u32 s78, s78, 0
s_lshr_b32 s79, s17, 8                             // s79 = s17 / 256
s_and_b32 s76, 255, s17                            // s76 = s17 % 256
s_addc_u32 s79, s79, 0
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
s_mul_i32 s75, s75, 176                            // KernArgAddressOffset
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
label_LoadExternalStructEnd:
s_lshr_b32 s[sgprNumWorkGroups0], s[sgprSizesFree+0], 8 // s[sgprNumWorkGroups0] = s[sgprSizesFree+0] / 256
s_and_b32 s58, 255, s[sgprSizesFree+0]             // s58 = s[sgprSizesFree+0] % 256
s_cmp_gt_u32 s58, 0                                // Check if remainder > 0
s_addc_u32 s[sgprNumWorkGroups0], s[sgprNumWorkGroups0], 0 // Increment if remainder > 0
s_lshr_b32 s[sgprNumWorkGroups1], s[sgprSizesFree+1], 8 // s[sgprNumWorkGroups1] = s[sgprSizesFree+1] / 256
s_and_b32 s58, 255, s[sgprSizesFree+1]             // s58 = s[sgprSizesFree+1] % 256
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
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s12, v1                        // quotient
v_readfirstlane_b32 s13, v2                        // remainder
s_add_u32 s15, s[sgprItersPerTile], 1              // ItersPerTile rounded up to a whole scale epoch
s_and_b32 s15, s15, 0xfffffffe                     // mask to the epoch boundary; with the +g-1 above, rounds up
s_mul_i32 s14, s[sgprskTiles], s[sgprSKItersPerWG]
s_sub_u32 s14, s15, s14                            // extraIters = itersPerTile - SkSplit * skItersPerWG
s_mul_i32 s[sgprPersistentIteration], s13, s[sgprSKItersPerWG] // StreamK starting iteration (case: after extra iters)
s_lshr_b32 s56, s14, 1                             // extra epochs = leftover iters / granularity
s_cmp_lt_u32 s13, s56                              // Check if WG gets an extra iteration
s_cbranch_scc1 label_SK_HasExtra                   // Has extra iter
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s14 // This WG does not have an extra iteration
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIteration], s[sgprSKItersPerWG] // StreamK ending iteration (case: after extra iters)
s_branch label_SK_DoneExtra                        // Done init for parallel reduction
label_SK_HasExtra:
s_lshl_b32 s56, s13, 1                             // partialIdx epochs -> iterations
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s56 // This WG has an extra iteration
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIteration], s[sgprSKItersPerWG] // StreamK ending iteration (case: after extra iters)
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], 2 // StreamK ending iteration (case: after extra iters)
label_SK_DoneExtra:
s_mul_i32 s12, s12, s15                            // Tile offset = tilesIdx * itersPerTile
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s12 // Offset to correct tile
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], s12 // Offset to correct tile
s_mov_b32 s[sgprSkPartialIdx], s13                 // Save partial idx for SrdD calculation
s_branch label_SK_InitDone                         // Done init for parallel reduction
label_SK_SplitInit:
s_add_u32 s12, s[sgprItersPerTile], 1              // ItersPerTile rounded up to a whole scale epoch
s_and_b32 s12, s12, 0xfffffffe                     // mask to the epoch boundary; with the +g-1 above, rounds up
s_mul_i32 s[sgprPersistentIteration], s[sgprPersistentWorkGroupIndex], s12 // DP starting iteration (case: DP work to do)
s_mul_i32 s13, s[sgprNumWorkGroups0], s[sgprNumWorkGroups1] // totalTiles = nwg0 * nwg1
s_mul_i32 s13, s13, s[sgprSizesFree+2]             // totalTiles *= batch dim 0
s_add_u32 s14, s[sgprItersPerTile], 1              // ItersPerTile rounded up to a whole scale epoch
s_and_b32 s14, s14, 0xfffffffe                     // mask to the epoch boundary; with the +g-1 above, rounds up
s_mul_i32 s13, s13, s14                            // totalIters = totalTiles * itersPerTile
s_mov_b32 s[sgprPersistentIterationEnd], s13       // DP ending iteration (case: only DP work to do)
s_mul_i32 s13, s[sgprskTiles], s12                 // Total SK iters
s_cmp_lt_u32 s13, s[sgprPersistentIterationEnd]    // Check if there are DP tiles to do
s_cbranch_scc1 label_SK_InitDone                   // Done init
s_add_u32 s13, s[sgprItersPerTile], 1              // ItersPerTile rounded up to a whole scale epoch
s_and_b32 s13, s13, 0xfffffffe                     // mask to the epoch boundary; with the +g-1 above, rounds up
s_mul_i32 s12, s[sgprskTiles], s13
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
s_nop 0 // hazscan: valu-exec-rwlane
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
s_add_u32 s14, s[sgprSKItersPerWG], 2              // Spread out extra iterations
s_mul_i32 s13, s[sgprPersistentWorkGroupIndex], s14 // StreamK starting iteration (case: before extra iters)
s_add_u32 s14, s13, s14                            // StreamK ending iteration (case: before extra iters)
s_lshr_b32 s12, s12, 1                             // extra epochs = leftover iters / granularity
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
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s13, v1                        // quotient
v_readfirstlane_b32 s14, v2                        // remainder
s_add_u32 s15, s[sgprItersPerTile], 1              // ItersPerTile rounded up to a whole scale epoch
s_and_b32 s15, s15, 0xfffffffe                     // mask to the epoch boundary; with the +g-1 above, rounds up
s_mul_i32 s[sgprPersistentIteration], s13, s15     // q * ItersPerTile
s_mul_i32 s13, s14, s[sgprSKItersPerWG]            // s * SKItersPerWG
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s13 // q*I + s*W
s_mul_i32 s13, s12, s[sgprSKItersPerWG]            // F * SKItersPerWG
s_sub_u32 s13, s15, s13                            // remI = ItersPerTile - F*SKItersPerWG
s_lshr_b32 s13, s13, 1                             // remI in epochs
s_min_u32 s12, s14, s13                            // min(s, remI)
s_lshl_b32 s12, s12, 1                             // extra epochs -> iterations
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s12 // start = q*I + s*W + min(s, remI)
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIteration], s[sgprSKItersPerWG] // start + SKItersPerWG
s_cmp_lt_u32 s14, s13                              // s < remI?
s_cselect_b32 s12, 2, 0                            // extra iter within tile
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], s12 // end = start + W + (s < remI)
label_SK_AssignItersDone:
s_add_u32 s13, s[sgprItersPerTile], 1              // ItersPerTile rounded up to a whole scale epoch
s_and_b32 s13, s13, 0xfffffffe                     // mask to the epoch boundary; with the +g-1 above, rounds up
s_mul_i32 s12, s[sgprskTiles], s13                 // Total SK iters
s_min_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], s12 // Cap ending iter at total SK iters
label_SK_InitDone:
s_mul_i32 s12, s[sgprNumWorkGroups0], s[sgprNumWorkGroups1] // totalTiles = nwg0 * nwg1
s_mul_i32 s12, s12, s[sgprSizesFree+2]             // totalTiles *= batch dim 0
s_add_u32 s13, s[sgprItersPerTile], 1              // ItersPerTile rounded up to a whole scale epoch
s_and_b32 s13, s13, 0xfffffffe                     // mask to the epoch boundary; with the +g-1 above, rounds up
s_mul_i32 s12, s12, s13                            // totalIters = totalTiles * itersPerTile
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
s_add_u32 s14, s[sgprItersPerTile], 1              // Padded tile stride (whole scale epochs)
s_and_b32 s14, s14, 0xfffffffe                     // mask to the epoch boundary; with the +g-1 above, rounds up
s_mul_i32 s13, s12, s14                            // Tile start iteration
s_add_u32 s14, s13, s14                            // Tile end iteration
s_add_u32 s56, s13, s[sgprItersPerTile]            // Tile end iteration (real count: bounds the work)
s_sub_u32 s[sgprStreamKLocalStart], s[sgprPersistentIteration], s13 // Local iteration start
s_min_u32 s[sgprStreamKLocalEnd], s[sgprPersistentIterationEnd], s56 // 1. (Local) iteration end (SK tile)
s_sub_u32 s[sgprStreamKLocalEnd], s[sgprStreamKLocalEnd], s13 // 2. Local iteration end (SK tile)
s_cmp_eq_u64 s[sgprAddressFlags:sgprAddressFlags+1], 0x0 // Check for synchronizer
s_cbranch_scc0 label_SK_SplitUpdate                // Jump to single kernel update
s_mov_b32 s13, s[sgprPersistentIterationEnd]       // Parallel reduction, work contained to single partial tile
s_branch label_SK_UpdateDone                       // Done update for parallel reduction
label_SK_SplitUpdate:
s_mul_i32 s15, s[sgprNumWorkGroups0], s[sgprNumWorkGroups1] // totalTiles = nwg0 * nwg1
s_mul_i32 s15, s15, s[sgprSizesFree+2]             // totalTiles *= batch dim 0
s_sub_u32 s15, s15, s[sgprskTiles]                 // dpTiles = totalTiles - skTiles
s_add_u32 s56, s[sgprItersPerTile], 1              // ItersPerTile rounded up to a whole scale epoch
s_and_b32 s56, s56, 0xfffffffe                     // mask to the epoch boundary; with the +g-1 above, rounds up
s_mul_i32 s15, s15, s56                            // dpSectionSize = dpTiles * ItersPerTile
s_mul_i32 s13, s[sgprskGrid], s56                  // DP iterations shift
s_add_u32 s13, s13, s[sgprPersistentIteration]     // Add DP shift
s_cmp_lt_u32 s13, s15                              // Check if still in DP section
s_cbranch_scc1 label_SK_UpdateDone                 // Done update
s_mov_b32 s13, s14                                 // SK iterations shift
s_cmp_le_u32 s15, s[sgprPersistentIteration]       // Check if continuing in SK section
s_cbranch_scc1 label_SK_UpdateDone                 // Done update
s_mov_b32 s56, s15                                 // park dpSectionSize
s_mov_b32 s57, s12                                 // park current tile idx
s_add_u32 s13, s[sgprItersPerTile], 1              // ItersPerTile rounded up to a whole scale epoch
s_and_b32 s13, s13, 0xfffffffe                     // mask to the epoch boundary; with the +g-1 above, rounds up
s_mul_i32 s12, s[sgprskTiles], s13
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
s_nop 0 // hazscan: valu-exec-rwlane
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
s_add_u32 s14, s[sgprSKItersPerWG], 2              // Spread out extra iterations
s_mul_i32 s13, s[sgprPersistentWorkGroupIndex], s14 // StreamK starting iteration (case: before extra iters)
s_add_u32 s14, s13, s14                            // StreamK ending iteration (case: before extra iters)
s_lshr_b32 s12, s12, 1                             // extra epochs = leftover iters / granularity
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
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s13, v1                        // quotient
v_readfirstlane_b32 s14, v2                        // remainder
s_add_u32 s15, s[sgprItersPerTile], 1              // ItersPerTile rounded up to a whole scale epoch
s_and_b32 s15, s15, 0xfffffffe                     // mask to the epoch boundary; with the +g-1 above, rounds up
s_mul_i32 s[sgprPersistentIteration], s13, s15     // q * ItersPerTile
s_mul_i32 s13, s14, s[sgprSKItersPerWG]            // s * SKItersPerWG
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s13 // q*I + s*W
s_mul_i32 s13, s12, s[sgprSKItersPerWG]            // F * SKItersPerWG
s_sub_u32 s13, s15, s13                            // remI = ItersPerTile - F*SKItersPerWG
s_lshr_b32 s13, s13, 1                             // remI in epochs
s_min_u32 s12, s14, s13                            // min(s, remI)
s_lshl_b32 s12, s12, 1                             // extra epochs -> iterations
s_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s12 // start = q*I + s*W + min(s, remI)
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIteration], s[sgprSKItersPerWG] // start + SKItersPerWG
s_cmp_lt_u32 s14, s13                              // s < remI?
s_cselect_b32 s12, 2, 0                            // extra iter within tile
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], s12 // end = start + W + (s < remI)
label_SK_AssignItersDone_1:
s_mov_b32 s12, s57                                 // restore current tile idx
s_add_u32 s13, s[sgprPersistentIteration], s56     // Offset to start of SK section
s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], s56 // Offset to start of SK section
s_mul_i32 s56, s[sgprNumWorkGroups0], s[sgprNumWorkGroups1] // totalTiles = nwg0 * nwg1
s_mul_i32 s56, s56, s[sgprSizesFree+2]             // totalTiles *= batch dim 0
s_add_u32 s57, s[sgprItersPerTile], 1              // ItersPerTile rounded up to a whole scale epoch
s_and_b32 s57, s57, 0xfffffffe                     // mask to the epoch boundary; with the +g-1 above, rounds up
s_mul_i32 s56, s56, s57                            // totalIters = totalTiles * itersPerTile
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
s_nop 0 // hazscan: valu-exec-rwlane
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
s_nop 0 // hazscan: valu-exec-rwlane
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
s_nop 1 // hazscan: valu-exec-rwlane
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
s_nop 1 // hazscan: valu-exec-rwlane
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
s_nop 1 // hazscan: valu-exec-rwlane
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
s_nop 1 // hazscan: valu-exec-rwlane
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
s_mov_b32 s56, 128                                 // A: row offset
v_and_b32 v4, 0x3, v1                              // A: waveId % 4
v_lshrrev_b32 v5, 0x2, v1                          // A: waveId / 4
v_lshlrev_b32 v4, 0x3, v4                          // A: local row offset
v_mul_lo_u32 v5, s56, v5                           // A: wave row offset
v_add_u32 v2, v4, v5                               // A: row offset
s_mov_b32 s56, 64                                  // B: row offset
v_and_b32 v4, 0x1, v1                              // B: waveId % 2
v_lshrrev_b32 v5, 0x1, v1                          // B: waveId / 2
v_lshlrev_b32 v4, 0x3, v4                          // B: local row offset
v_mul_lo_u32 v5, s56, v5                           // B: wave row offset
v_add_u32 v3, v4, v5                               // B: row offset
v_lshlrev_b32 v2, 0x7, v2                          // Apply wave-specific offset for A
v_lshlrev_b32 v3, 0x7, v3                          // Apply wave-specific offset for B
s_nop 0                                            // Wait for VGPR to be ready
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrA], v2 // Store base LDS offset, will be modified
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrB], v3 // Store base LDS offset, will be modified
s_add_u32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], 0x18000
s_add_u32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], 32768
s_xor_b32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSwapB], s[sgprLocalWriteBaseAddrB], 32768
s_xor_b32 s[sgprSwapB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Compute shared offsets used by m0 in DTL loads */
v_lshrrev_b32 v1, 0x6, v[vgprSerial]               // Wave Id
v_lshlrev_b32 v1, 0xa, v1                          // Apply wave-specific common offset (1024) for A/B
s_nop 0                                            // Wait for VGPR to be ready
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrMXSA], v1 // Store base LDS offset, will be modified
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrMXSB], v1 // Store base LDS offset, will be modified
s_add_u32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], 0x10000
s_add_u32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], 0x12000
s_add_u32 s[sgprSwapMXSA], s[sgprLocalWriteBaseAddrMXSA], 32768
s_xor_b32 s[sgprSwapMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
s_add_u32 s[sgprSwapMXSB], s[sgprLocalWriteBaseAddrMXSB], 32768
s_xor_b32 s[sgprSwapMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]

/* global read addresses: addresses a */
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s91, s[sgprWorkGroup0], 256           // WorkGroup[01] * roundup(MT/1)
s_mul_i32 s90, s[sgprWorkGroup0], 256              // WorkGroup[01] * roundup(MT/1)
s_sub_u32 s88, s[sgprSizeI], s90                   // numToEnd = size - WG*MT
s_min_u32 s88, s88, 256                            // min (numBlkToEnd, roundup(MT/1))
s_sub_u32 s88, s88, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s89, s88, s[sgprStrideA0I]            // numLine * stride
s_mul_i32 s88, s88, s[sgprStrideA0I]               // numLine * stride
s_add_u32 s88, s88, 128                            // + DepthU (one K step)
s_lshl_b32 s[sgprSrdA+2], s88, 0                   // buffer_load limit for A (tile-boundary, avoids 32-bit overflow) (multiple bpe)
s_mul_hi_u32 s91, s90, s[sgprStrideA0I]            // tlu=0, scaled tile-offset by stride
s_mul_i32 s90, s90, s[sgprStrideA0I]               // tlu=0, scaled tile-offset by stride
s_mul_i32 s88, s[sgprStreamKLocalStart], 128       // StreamK tile start offset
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
s_load_dwordx2 s[88:89], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xc0 // Load batchOffsetA from kernel args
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
s_mul_hi_u32 s91, s[sgprWorkGroup0], 8             // WorkGroup[01] * roundup(MT/32)
s_mul_i32 s90, s[sgprWorkGroup0], 8                // WorkGroup[01] * roundup(MT/32)
s_add_u32 s88, s[sgprSizeI], 31                    // size + 32 - 1
s_lshr_b32 s88, s88, 5                             // roundup(size/32)
s_sub_u32 s88, s88, s90                            // numBlkToEnd = roundUp(size/32) - tileStart_blk
s_min_u32 s88, s88, 8                              // min (numBlkToEnd, roundup(MT/32))
s_sub_u32 s88, s88, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s89, s88, s[sgprStrideMXSA0I]         // numLine * stride
s_mul_i32 s88, s88, s[sgprStrideMXSA0I]            // numLine * stride
s_add_u32 s[sgprSrdMXSA+2], s88, s[sgprStrideMXSA0I] // (numLine+1)*span buffer_load limit for MXSA
s_mul_hi_u32 s91, s90, s[sgprStrideMXSA0I]         // tlu=0, scaled tile-offset by stride
s_mul_i32 s90, s90, s[sgprStrideMXSA0I]            // tlu=0, scaled tile-offset by stride
s_mul_i32 s88, s[sgprStreamKLocalStart], 128       // StreamK tile start offset
s_mul_hi_u32 s89, s88, 1                           // StreamK tile start offset
s_mul_i32 s88, s88, 1                              // StreamK tile start offset
s_add_u32 s90, s90, s88                            // accum GsuOffset term to tilestart
s_addc_u32 s91, s91, s89                           // accum GsuOffset term to tilestart
s_sub_u32 s[sgprSrdMXSA+2], s[sgprSrdMXSA+2], s88  // shrink num_records by the SK K-start base advance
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
s_load_dwordx2 s[88:89], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xc8 // Load batchOffsetMXSA from kernel args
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
s_mul_hi_u32 s91, s[sgprWorkGroup1], 256           // WorkGroup[01] * roundup(MT/1)
s_mul_i32 s90, s[sgprWorkGroup1], 256              // WorkGroup[01] * roundup(MT/1)
s_sub_u32 s88, s[sgprSizeJ], s90                   // numToEnd = size - WG*MT
s_min_u32 s88, s88, 256                            // min (numBlkToEnd, roundup(MT/1))
s_sub_u32 s88, s88, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s89, s88, s[sgprStrideB1J]            // numLine * stride
s_mul_i32 s88, s88, s[sgprStrideB1J]               // numLine * stride
s_add_u32 s88, s88, 128                            // + DepthU (one K step)
s_lshl_b32 s[sgprSrdB+2], s88, 0                   // buffer_load limit for B (tile-boundary, avoids 32-bit overflow) (multiple bpe)
s_mul_hi_u32 s91, s90, s[sgprStrideB1J]            // tlu=0, scaled tile-offset by stride
s_mul_i32 s90, s90, s[sgprStrideB1J]               // tlu=0, scaled tile-offset by stride
s_mul_i32 s88, s[sgprStreamKLocalStart], 128       // StreamK tile start offset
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
s_load_dwordx2 s[88:89], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xc8 // Load batchOffsetB from kernel args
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
s_mul_hi_u32 s91, s[sgprWorkGroup1], 8             // WorkGroup[01] * roundup(MT/32)
s_mul_i32 s90, s[sgprWorkGroup1], 8                // WorkGroup[01] * roundup(MT/32)
s_add_u32 s88, s[sgprSizeJ], 31                    // size + 32 - 1
s_lshr_b32 s88, s88, 5                             // roundup(size/32)
s_sub_u32 s88, s88, s90                            // numBlkToEnd = roundUp(size/32) - tileStart_blk
s_min_u32 s88, s88, 8                              // min (numBlkToEnd, roundup(MT/32))
s_sub_u32 s88, s88, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s89, s88, s[sgprStrideMXSB1J]         // numLine * stride
s_mul_i32 s88, s88, s[sgprStrideMXSB1J]            // numLine * stride
s_add_u32 s[sgprSrdMXSB+2], s88, s[sgprStrideMXSB1J] // (numLine+1)*span buffer_load limit for MXSB
s_mul_hi_u32 s91, s90, s[sgprStrideMXSB1J]         // tlu=0, scaled tile-offset by stride
s_mul_i32 s90, s90, s[sgprStrideMXSB1J]            // tlu=0, scaled tile-offset by stride
s_mul_i32 s88, s[sgprStreamKLocalStart], 128       // StreamK tile start offset
s_mul_hi_u32 s89, s88, 1                           // StreamK tile start offset
s_mul_i32 s88, s88, 1                              // StreamK tile start offset
s_add_u32 s90, s90, s88                            // accum GsuOffset term to tilestart
s_addc_u32 s91, s91, s89                           // accum GsuOffset term to tilestart
s_sub_u32 s[sgprSrdMXSB+2], s[sgprSrdMXSB+2], s88  // shrink num_records by the SK K-start base advance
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
s_load_dwordx2 s[88:89], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xc8 // Load batchOffsetMXSB from kernel args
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
/* TileInfo(tc=A, geometry=ABTilePair, mmaTileShape=[16, 128], localMMATileGrid=[8, 1], localSubtileGrid=[8, 1]) */
/* TileInfo(tc=B, geometry=ABTilePair, mmaTileShape=[16, 128], localMMATileGrid=[4, 1], localSubtileGrid=[4, 1]) */
/* TileInfo(tc=MXSA, geometry=MXScaleTilePair, mmaTileShape=[16, 4], localMMATileGrid=[8, 2], localSubtileGrid=[1, 1]) */
/* TileInfo(tc=MXSB, geometry=MXScaleTilePair, mmaTileShape=[16, 4], localMMATileGrid=[4, 2], localSubtileGrid=[1, 1]) */
/* TileInfo(tc=D, geometry=CDTile_1x1, mmaTileShape=[16, 16], localMMATileGrid=[8, 4], localSubtileGrid=[8.0, 4.0]) */
// Allocating v[1] for A GR
// Allocating v[2, 4] for A LR
// Allocating v[3, 5] for A LR Swap
// Allocating v[6] for B GR
// Allocating v[7, 9] for B LR
// Allocating v[8, 10] for B LR Swap
// Allocating v[11] for MXSA GR
// Allocating v[12] for MXSA LR
// Allocating v[13] for MXSA LR Swap
// Allocating v[14] for MXSB GR
// Allocating v[15] for MXSB LR
// Allocating v[16] for MXSB LR Swap
/* GR Offset Calculation for Subtile Based Tiling */
v_lshrrev_b32 v22, 0x6, v[vgprSerial]              // Wave Id
v_and_b32 v23, v[vgprSerial], 63
v_and_b32 v17, v[vgprSerial], 7                    // get col_id in wave for 16B load
v_lshrrev_b32 v19, 0x3, v23                        // row id within wave
/* Swizzling */
v_lshrrev_b32 v24, 0x3, v23                        // row id within wave
v_lshrrev_b32 v24, 0x1, v24                        // lds row id
v_and_b32 v25, v24, 0x1                            // swap_bit = ldsRowId & 1
v_lshlrev_b32 v25, 0x2, v25                        // swap_bit * 4
v_xor_b32 v17, v17, v25                            // FP8 step1: block-swap colIdA
v_mov_b32 v18, v17                                 // colIdB = colIdA
v_and_b32 v25, v22, 0x1                            // wave_half = waveId & 1
v_lshlrev_b32 v25, 0x1, v25                        // rotation = wave_half * 2
v_and_b32 v26, v17, 0x4                            // FP8 step2: block_bit = colId & 4
v_and_b32 v17, v17, 0x3                            // K_group = colId & 3
v_add_u32 v17, v17, v25                            // K_group + rotation
v_and_b32 v17, v17, 0x3                            // (K_group+rotation) % 4
v_add_u32 v17, v17, v26                            // K_group_rot + block_bit
v_and_b32 v26, v18, 0x4                            // FP8 step2: block_bit = colId & 4
v_and_b32 v18, v18, 0x3                            // K_group = colId & 3
v_add_u32 v18, v18, v25                            // K_group + rotation
v_and_b32 v18, v18, 0x3                            // (K_group+rotation) % 4
v_add_u32 v18, v18, v26                            // K_group_rot + block_bit
s_mov_b32 s91, 128                                 // A: row offset
v_and_b32 v24, 0x3, v22                            // A: waveId % 4
v_lshrrev_b32 v25, 0x2, v22                        // A: waveId / 4
v_lshlrev_b32 v24, 0x3, v24                        // A: local row offset
v_mul_lo_u32 v25, s91, v25                         // A: wave row offset
v_add_u32 v20, v24, v25                            // A: row offset
s_mov_b32 s91, 64                                  // B: row offset
v_and_b32 v24, 0x1, v22                            // B: waveId % 2
v_lshrrev_b32 v25, 0x1, v22                        // B: waveId / 2
v_lshlrev_b32 v24, 0x3, v24                        // B: local row offset
v_mul_lo_u32 v25, s91, v25                         // B: wave row offset
v_add_u32 v21, v24, v25                            // B: row offset
v_add_u32 v20, v19, v20                            // A: row offset
v_lshlrev_b32 v25, 0x4, v17                        // scale col_id by load_width
v_mul_lo_u32 v24, s[sgprStrideA0I], v20            // A: rowId * stride
v_lshlrev_b32 v24, 0x3, v24                        // A: rowId*stride*bpe
v_lshrrev_b32 v24, 0x3, v24                        // to bytes
v_add_u32 v1, v25, v24                             // A: GR row_offset
v_add_u32 v21, v19, v21                            // B: row offset
v_lshlrev_b32 v25, 0x4, v18                        // scale col_id by load_width
v_mul_lo_u32 v24, s[sgprStrideB1J], v21            // B: rowId * stride
v_lshlrev_b32 v24, 0x3, v24                        // B: rowId*stride*bpe
v_lshrrev_b32 v24, 0x3, v24                        // to bytes
v_add_u32 v6, v25, v24                             // B: GR row_offset
s_mul_i32 s56, 0x20, s[sgprStrideA0I]              // A: 32 rows offset, stride 32, 1
s_mul_i32 s57, 0x40, s[sgprStrideA0I]              // A: 32 rows offset, stride 32, 2
s_mul_i32 s58, 0x60, s[sgprStrideA0I]              // A: 32 rows offset, stride 32, 3
s_mul_i32 s59, 0x80, s[sgprStrideA0I]              // A: 32 rows offset, stride 32, 4
s_mul_i32 s73, 0xa0, s[sgprStrideA0I]              // A: 32 rows offset, stride 32, 5
s_mul_i32 s74, 0xc0, s[sgprStrideA0I]              // A: 32 rows offset, stride 32, 6
s_mul_i32 s75, 0xe0, s[sgprStrideA0I]              // A: 32 rows offset, stride 32, 7
s_mul_i32 s88, 0x10, s[sgprStrideB1J]              // B: 16 rows offset, stride 16, 1
s_mul_i32 s89, 0x20, s[sgprStrideB1J]              // B: 16 rows offset, stride 16, 2
s_mul_i32 s90, 0x30, s[sgprStrideB1J]              // B: 16 rows offset, stride 16, 3
/* LR Offset Calculation for Subtile Based Tiling */
v_and_b32 v17, v[vgprSerial], 15                   // lane16 = laneId % 16
v_and_b32 v18, v[vgprSerial], 63                   // laneId
v_lshrrev_b32 v18, 0x4, v18                        // lane16Group = laneId // 16
v_lshrrev_b32 v19, 0x3, v17                        // lane16 >> 3 (1 if M-row >= 8)
v_lshlrev_b32 v19, 0x1, v19                        // rotation = 2 * (lane16 >> 3)
v_add_u32 v21, v18, v19                            // lane16Group + rotation
v_and_b32 v21, v21, 0x3                            // finalColId = (lane16Group + rotation) % 4
v_lshrrev_b32 v19, 0x1, v17                        // lane16 >> 1
v_and_b32 v19, v19, 0x1                            // swap_bit
v_lshlrev_b32 v19, 0x2, v19                        // swap_val = swap_bit * 4
v_add_u32 v21, v21, v19                            // colOffset_0 = finalColId + swap_val
v_xor_b32 v22, v21, 0x4                            // colOffset_1 = colOffset_0 ^ 4
v_lshlrev_b32 v20, 0x7, v17                        // rowOffset = lane16 * 128
v_lshlrev_b32 v2, 0x4, v21                         // A: col0 * 16
v_add_u32 v2, v2, v20                              // A: offset[0]
v_lshlrev_b32 v4, 0x4, v22                         // A: col1 * 16
v_add_u32 v4, v4, v20                              // A: offset[1]
v_lshlrev_b32 v7, 0x4, v21                         // B: col0 * 16
v_add_u32 v7, v7, v20                              // B: offset[0]
v_lshlrev_b32 v9, 0x4, v22                         // B: col1 * 16
v_add_u32 v9, v9, v20                              // B: offset[1]
v_lshrrev_b32 v17, 0x6, v[vgprSerial]              // waveId
v_and_b32 v17, 0x1, v17                            // A: waveId % 2
s_mov_b32 s91, 0x4000                              // A: interleave stride
v_mul_lo_u32 v17, s91, v17
v_add_u32 v2, v2, v17                              // A: wave partition LR offset
v_add_u32 v4, v4, v17                              // A: wave partition LR offset
v_lshrrev_b32 v17, 0x6, v[vgprSerial]              // waveId
v_lshrrev_b32 v17, 0x1, v17                        // B: waveId / 2
s_mov_b32 s91, 0x2000                              // B: interleave stride
v_mul_lo_u32 v17, s91, v17
v_add_u32 v7, v7, v17                              // B: wave partition LR offset
v_add_u32 v9, v9, v17                              // B: wave partition LR offset
s_mov_b32 s91, 98304                               // ldsStartOffsetB
v_add_u32 v7, s91, v7                              // B matrix offset in LDS
v_add_u32 v9, s91, v9                              // B matrix offset in LDS
s_mov_b32 s91, 32768                               // Store Total Lds Size for one buffer
v_add_u32 v3, v2, s91
v_xor_b32 v3, v2, v3
v_add_u32 v5, v4, s91
v_xor_b32 v5, v4, v5
v_add_u32 v8, v7, s91
v_xor_b32 v8, v7, v8
v_add_u32 v10, v9, s91
v_xor_b32 v10, v9, v10
// Computing GR Offset for MXSA
v_lshrrev_b32 v17, 0x4, v[vgprSerial]              // MXSA: groupId = serial / 16, threadId = serial % 16
v_and_b32 v11, 0xf, v[vgprSerial]                  // MXSA: groupId = serial / 16, threadId = serial % 16
s_lshl_b32 s91, s[sgprScaleGroupSpanMXSA], 0       // *= bpe (1)
v_mul_lo_u32 v17, s91, v17                         // Apply scaleMXSA stride to each group
v_lshlrev_b32 v11, 0x4, v11                        // Scale by load width for each thread in group
v_add_u32 v11, v11, v17                            // Final offset calc
// Computing GR Offset for MXSB
v_lshrrev_b32 v17, 0x4, v[vgprSerial]              // MXSB: groupId = serial / 16, threadId = serial % 16
v_and_b32 v14, 0xf, v[vgprSerial]                  // MXSB: groupId = serial / 16, threadId = serial % 16
s_lshl_b32 s91, s[sgprScaleGroupSpanMXSB], 0       // *= bpe (1)
v_mul_lo_u32 v17, s91, v17                         // Apply scaleMXSB stride to each group
v_lshlrev_b32 v14, 0x4, v14                        // Scale by load width for each thread in group
v_add_u32 v14, v14, v17                            // Final offset calc
/* LR Offset Calculation for Scale Tensors */
v_lshrrev_b32 v17, 0x6, v[vgprSerial]              // scale: waveId
v_and_b32 v18, 1, v17                              // scaleMXSA: waveId % 2
s_mov_b32 s91, 1024                                // scaleMXSA: scale region
v_mul_lo_u32 v12, s91, v18                         // scaleMXSA: partition offset
v_lshrrev_b32 v18, 1, v17                          // scaleMXSB: waveId / numWavesM
s_mov_b32 s91, 512                                 // scaleMXSB: scale region
v_mul_lo_u32 v15, s91, v18                         // scaleMXSB: partition offset
v_and_b32 v17, v[vgprSerial], 63                   // scale: laneId
v_lshlrev_b32 v17, 0x2, v17                        // scale: laneId * 4
v_add_u32 v12, v17, v12                            // scaleA: lrOffset = laneId * 4
v_add_u32 v15, v17, v15                            // scaleB: lrOffset = laneId * 4
s_mov_b32 s91, 0x10000                             // scale: LDS offset for A scale
v_add_u32 v12, v12, s91                            // scaleA: +=LDS offset
s_mov_b32 s91, 0x12000                             // scale: LDS offset for B scale
v_add_u32 v15, v15, s91                            // scaleB: +=LDS offset
s_mov_b32 s91, 32768                               // scale: total LDS size for swap
v_add_u32 v13, v12, s91                            // scaleMXSA: LR swap
v_xor_b32 v13, v12, v13                            // scaleMXSA: LR swap
v_add_u32 v16, v15, s91                            // scaleMXSB: LR swap
v_xor_b32 v16, v15, v16                            // scaleMXSB: LR swap
s_sub_u32 s[sgprLoopCounterL], s[sgprStreamKLocalEnd], s[sgprStreamKLocalStart] // StreamK loop counter = localEnd - localStart
v_cmp_eq_f32 vcc, s[sgprAlpha], 0.0                // s[Alpha] == 0.0f ?
s_cbranch_vccz label_SKAlphaCheck_1                // branch if s[Alpha] != 0
s_mov_b32 s[sgprLoopCounterL], 0                   // Skip iterations
label_SKAlphaCheck_1:
s_and_b32 s93, 127, s[sgprSizesSum+0]              // s93 = s[sgprSizesSum+0] % 128
s_cmp_eq_u32 s93, 0                                // numIterL == 0
s_cselect_b32 s92, 0, 1                            // check if size uses tail loop
s_cmp_eq_u32 s[sgprStreamKLocalEnd], s[sgprItersPerTile] // Check if WG processes final iteration of tile
s_cselect_b32 s92, s92, 0                          // this WG runs tail loop
s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], s92 // Adjust loop counter for tail loop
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
// Agprs used for D mma tile 12: [48, 49, 50, 51]
// Agprs used for D mma tile 13: [52, 53, 54, 55]
// Agprs used for D mma tile 14: [56, 57, 58, 59]
// Agprs used for D mma tile 15: [60, 61, 62, 63]
// Agprs used for D mma tile 16: [64, 65, 66, 67]
// Agprs used for D mma tile 17: [68, 69, 70, 71]
// Agprs used for D mma tile 18: [72, 73, 74, 75]
// Agprs used for D mma tile 19: [76, 77, 78, 79]
// Agprs used for D mma tile 20: [80, 81, 82, 83]
// Agprs used for D mma tile 21: [84, 85, 86, 87]
// Agprs used for D mma tile 22: [88, 89, 90, 91]
// Agprs used for D mma tile 23: [92, 93, 94, 95]
// Agprs used for D mma tile 24: [96, 97, 98, 99]
// Agprs used for D mma tile 25: [100, 101, 102, 103]
// Agprs used for D mma tile 26: [104, 105, 106, 107]
// Agprs used for D mma tile 27: [108, 109, 110, 111]
// Agprs used for D mma tile 28: [112, 113, 114, 115]
// Agprs used for D mma tile 29: [116, 117, 118, 119]
// Agprs used for D mma tile 30: [120, 121, 122, 123]
// Agprs used for D mma tile 31: [124, 125, 126, 127]
s_cmp_eq_u32 s[sgprLoopCounterL], 0                // K < DepthU? skip prefetch GR to initC
s_cbranch_scc1 label_SkipPreloopGR                 // K < DepthU: skip prefetch GR, still run initC
// s4trace: exact global addresses of packed two-tile scale words
v_lshrrev_b32 v127, 6, v[vgprSerial]
v_and_b32 v125, 1, v127
v_lshlrev_b32 v125, 2, v125
v_mul_lo_u32 v125, s[sgprScaleGroupSpanMXSA], v125
v_lshrrev_b32 v126, 1, v127
v_lshlrev_b32 v126, 1, v126
v_mul_lo_u32 v126, s[sgprScaleGroupSpanMXSB], v126
v_and_b32 v127, 63, v[vgprSerial]
v_lshlrev_b32 v127, 2, v127
v_add_u32 v125, v125, v127
v_add_u32 v126, v126, v127
/* PRELOOP start */
/* partition=0 subIterK=0 */
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s56 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 8192
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s57 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 12288
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s58 offen offset:0 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s88 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s89 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s90 offen offset:0 lds // grBaseId = 3, i= 0
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_nop 0 // hazscan: m0-ldsdma
// s4trace: direct scale prefetch for the following two DU128 tiles
buffer_load_dword v119, v125, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen
v_add_u32 v127, v125, s[sgprScaleGroupSpanMXSA]
buffer_load_dword v120, v127, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen
v_add_u32 v127, v127, s[sgprScaleGroupSpanMXSA]
buffer_load_dword v121, v127, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen
v_add_u32 v127, v127, s[sgprScaleGroupSpanMXSA]
buffer_load_dword v122, v127, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen
buffer_load_dword v123, v126, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen
v_add_u32 v127, v126, s[sgprScaleGroupSpanMXSB]
buffer_load_dword v124, v127, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_nop 0 // hazscan: m0-ldsdma
s_add_u32 s[sgprSrdA], s[sgprSrdA], 128            // A: advance SRD by 128 bytes
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
/* Emit code to swap A GR m0 offsets */
s_add_u32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], 32768
s_cmp_ge_u32 s[sgprLocalWriteBaseAddrA], 98304
s_cselect_b32 s[sgprSwapA], 98304, 0
s_sub_u32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 128            // B: advance SRD by 128 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
label_SkipPreloopGR:
/* Init D vgprTiles to zero */
v_accvgpr_write acc112, 0                          // initD zero-src v112
v_accvgpr_write acc113, 0                          // initD zero-src v113
v_accvgpr_write acc114, 0                          // initD zero-src v114
v_accvgpr_write acc115, 0                          // initD zero-src v115
v_accvgpr_write acc116, 0                          // initD zero-src v116
v_accvgpr_write acc117, 0                          // initD zero-src v117
v_accvgpr_write acc118, 0                          // initD zero-src v118
v_accvgpr_write acc119, 0                          // initD zero-src v119
v_accvgpr_write acc120, 0                          // initD zero-src v120
v_accvgpr_write acc121, 0                          // initD zero-src v121
v_accvgpr_write acc122, 0                          // initD zero-src v122
v_accvgpr_write acc123, 0                          // initD zero-src v123
v_accvgpr_write acc124, 0                          // initD zero-src v124
v_accvgpr_write acc125, 0                          // initD zero-src v125
v_accvgpr_write acc126, 0                          // initD zero-src v126
v_accvgpr_write acc127, 0                          // initD zero-src v127
s_nop 1                                            // wait for vgpr before matrix inst
v_mfma_i32_32x32x16_i8 acc[0:15], acc[112:113], acc[112:113], 0 // initD: [0:15]
v_mfma_i32_32x32x16_i8 acc[16:31], acc[112:113], acc[112:113], 0 // initD: [16:31]
v_mfma_i32_32x32x16_i8 acc[32:47], acc[112:113], acc[112:113], 0 // initD: [32:47]
v_mfma_i32_32x32x16_i8 acc[48:63], acc[112:113], acc[112:113], 0 // initD: [48:63]
v_mfma_i32_32x32x16_i8 acc[64:79], acc[112:113], acc[112:113], 0 // initD: [64:79]
v_mfma_i32_32x32x16_i8 acc[80:95], acc[112:113], acc[112:113], 0 // initD: [80:95]
v_mfma_i32_32x32x16_i8 acc[96:111], acc[112:113], acc[112:113], 0 // initD: [96:111]
s_cmp_eq_u32 s[sgprLoopCounterL], 0                // K < DepthU? initC done, run tail only
s_cbranch_scc1 label_SkipToEnd                     // K < DepthU: jump to tail loop
s_cmp_le_u32 s[sgprLoopCounterL], 1                // LoopCounter LE 1?
s_cbranch_scc1 label_SubtilePreloopNoMT1           // skip MT1 prefetch on NLL path
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s56 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s88 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s89 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s90 offen offset:0 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 8192
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s57 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 12288
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s58 offen offset:0 lds // grBaseId = 3, i= 0
s_waitcnt vmcnt(8)                                 // Wait GR (per-subIterK): A=4 B=4 SA=0 SB=0
s_branch label_SubtilePreloopWaitDone              // join guarded preloop wait paths
label_SubtilePreloopNoMT1:
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
label_SubtilePreloopWaitDone:
s_barrier                                          // Barrier
ds_read_b128 v[20:23], v2 offset:0                 // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[24:27], v4 offset:0                 // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[28:31], v2 offset:2048              // SubtileA[1, 0] subIterK=0 read=0
ds_read_b128 v[32:35], v4 offset:2048              // SubtileA[1, 0] subIterK=0 read=1
ds_read_b128 v[36:39], v2 offset:4096              // SubtileA[2, 0] subIterK=0 read=0
ds_read_b128 v[40:43], v4 offset:4096              // SubtileA[2, 0] subIterK=0 read=1
ds_read_b128 v[44:47], v2 offset:6144              // SubtileA[3, 0] subIterK=0 read=0
ds_read_b128 v[48:51], v4 offset:6144              // SubtileA[3, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v7 offset:0                 // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[88:91], v9 offset:0                 // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[92:95], v7 offset:2048              // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[96:99], v9 offset:2048              // SubtileB[1, 0] subIterK=0 read=1
s_cmp_le_u32 s[sgprLoopCounterL], 1                // LoopCounter LE 1?
s_cbranch_scc1 label_SkipToNLL                     // skip to NLL
s_cmp_le_u32 s[sgprLoopCounterL], 2                // LoopCounter LE 2?
s_cbranch_scc1 label_SkipToNGLL                    // skip to NGLL
/* PRELOOP end */
/* MAINLOOP */
.align 16
label_LoopBeginL:
/* MAINLOOP_C0 start */
/* partition=0 subIterK=0 */
s_waitcnt vmcnt(8) // s4trace: scales ready; retain eight newer operand DMAs
v_mov_b32 v17, v119 // s4trace: use prefetched scale
v_mov_b32 v18, v120 // s4trace: use prefetched scale
v_mov_b32 v19, v121 // s4trace: use prefetched scale
v_mov_b32 v116, v122 // s4trace: use prefetched scale
/* Emit code to swap MXSA LR vgpr offsets */
v_mov_b32 v117, v123 // s4trace: use prefetched scale
v_mov_b32 v118, v124 // s4trace: use prefetched scale
/* Emit code to swap MXSB LR vgpr offsets */
ds_read_b128 v[52:55], v2 offset:8192              // SubtileA[4, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v4 offset:8192              // SubtileA[4, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v2 offset:10240             // SubtileA[5, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v4 offset:10240             // SubtileA[5, 0] subIterK=0 read=1
ds_read_b128 v[100:103], v7 offset:4096            // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[104:107], v9 offset:4096            // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[108:111], v7 offset:6144            // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[112:115], v9 offset:6144            // SubtileB[3, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v2 offset:12288             // SubtileA[6, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v4 offset:12288             // SubtileA[6, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v2 offset:14336             // SubtileA[7, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v4 offset:14336             // SubtileA[7, 0] subIterK=0 read=1
s_setprio 1 // s4trace: prioritize current MFMA partition
s_waitcnt lgkmcnt(14) // s4trace: exact operand readiness
// s4trace: issue A lookahead into the third ring slot
s_add_u32 s[sgprSrdA], s[sgprSrdA], 128
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_add_u32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], 32768 // static A write phase
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // A lookahead vector 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4096
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s56 offen offset:0 lds // A lookahead vector 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 8192
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s57 offen offset:0 lds // A lookahead vector 2
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 12288
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s58 offen offset:0 lds // A lookahead vector 3
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[84:91], acc[0:3], v17, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt lgkmcnt(12) // s4trace: exact operand readiness
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[92:99], acc[32:35], v17, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[84:91], acc[4:7], v17, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=0] * B[0,K=0]
/* Emit code to swap A GR m0 offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[92:99], acc[36:39], v17, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[84:91], acc[8:11], v18, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,0] += A[2,K=0] * B[0,K=0]
s_waitcnt lgkmcnt(0) // s4trace: drain reads before existing barrier
s_barrier // s4eight: single reuse barrier before first DMA
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[92:99], acc[40:43], v18, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,1] += A[2,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[84:91], acc[12:15], v18, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,0] += A[3,K=0] * B[0,K=0]
s_nop 0 // hazscan: m0-ldsdma
s_add_u32 s[sgprSrdB], s[sgprSrdB], 128            // B: advance SRD by 128 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[92:99], acc[44:47], v18, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,1] += A[3,K=0] * B[1,K=0]
s_setprio 0 // s4trace: restore ordinary issue priority
/* partition=1 subIterK=0 */
s_setprio 1 // s4trace: prioritize current MFMA partition
v_mfma_scale_f32_16x16x128_f8f6f4 acc[64:67], v[20:27], v[100:107], acc[64:67], v17, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[96:99], v[20:27], v[108:115], acc[96:99], v17, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[68:71], v[28:35], v[100:107], acc[68:71], v17, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[100:103], v[28:35], v[108:115], acc[100:103], v17, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[72:75], v[36:43], v[100:107], acc[72:75], v18, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,2] += A[2,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[104:107], v[36:43], v[108:115], acc[104:107], v18, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,3] += A[2,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[76:79], v[44:51], v[100:107], acc[76:79], v18, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,2] += A[3,K=0] * B[2,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s88 offen offset:0 lds // grBaseId = 1, i= 0
/* Scale SRD update: MXSA += 256 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
s_sub_u32 s[sgprSrdMXSA+2], s[sgprSrdMXSA+2], 256  // shrink num_records in lock-step with base advance
/* Emit code to swap MXSA GR m0 offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[108:111], v[44:51], v[108:115], acc[108:111], v18, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,3] += A[3,K=0] * B[3,K=0]
s_setprio 0 // s4trace: restore ordinary issue priority
/* partition=2 subIterK=0 */
s_waitcnt vmcnt(6)                                 // Wait GR (per-subIterK): A=4 B=4 SA=1 SB=0 // p2: four A plus two B newer DMAs
s_barrier                                          // Barrier
v_add_u32 v2, 32768, v2 // static A read phase
v_add_u32 v4, 32768, v4
s_setprio 1 // s4trace: prioritize current MFMA partition
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[52:59], v[84:91], acc[16:19], v19, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,0] += A[4,K=0] * B[0,K=0]
ds_read_b128 v[20:23], v2 offset:0                 // SubtileA[0, 0] subIterK=0 read=0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
v_mfma_scale_f32_16x16x128_f8f6f4 acc[48:51], v[52:59], v[92:99], acc[48:51], v19, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,1] += A[4,K=0] * B[1,K=0]
ds_read_b128 v[24:27], v4 offset:0                 // SubtileA[0, 0] subIterK=0 read=1
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s89 offen offset:0 lds // grBaseId = 2, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[60:67], v[84:91], acc[20:23], v19, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,0] += A[5,K=0] * B[0,K=0]
ds_read_b128 v[28:31], v2 offset:2048              // SubtileA[1, 0] subIterK=0 read=0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
v_mfma_scale_f32_16x16x128_f8f6f4 acc[52:55], v[60:67], v[92:99], acc[52:55], v19, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,1] += A[5,K=0] * B[1,K=0]
ds_read_b128 v[32:35], v4 offset:2048              // SubtileA[1, 0] subIterK=0 read=1
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s90 offen offset:0 lds // grBaseId = 3, i= 0
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[68:75], v[84:91], acc[24:27], v116, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,0] += A[6,K=0] * B[0,K=0]
ds_read_b128 v[36:39], v2 offset:4096              // SubtileA[2, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[56:59], v[68:75], v[92:99], acc[56:59], v116, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,1] += A[6,K=0] * B[1,K=0]
ds_read_b128 v[40:43], v4 offset:4096              // SubtileA[2, 0] subIterK=0 read=1
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[76:83], v[84:91], acc[28:31], v116, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,0] += A[7,K=0] * B[0,K=0]
ds_read_b128 v[44:47], v2 offset:6144              // SubtileA[3, 0] subIterK=0 read=0
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
s_sub_u32 s[sgprSrdMXSB+2], s[sgprSrdMXSB+2], 256  // shrink num_records in lock-step with base advance
/* Emit code to swap MXSB GR m0 offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[60:63], v[76:83], v[92:99], acc[60:63], v116, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,1] += A[7,K=0] * B[1,K=0]
s_setprio 0 // s4trace: restore ordinary issue priority
ds_read_b128 v[48:51], v4 offset:6144              // SubtileA[3, 0] subIterK=0 read=1
/* partition=3 subIterK=0 */
// s4trace: direct scale prefetch for the following two DU128 tiles
buffer_load_dword v119, v125, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen
v_add_u32 v127, v125, s[sgprScaleGroupSpanMXSA]
buffer_load_dword v120, v127, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen
v_add_u32 v127, v127, s[sgprScaleGroupSpanMXSA]
buffer_load_dword v121, v127, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen
v_add_u32 v127, v127, s[sgprScaleGroupSpanMXSA]
buffer_load_dword v122, v127, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen
buffer_load_dword v123, v126, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen
v_add_u32 v127, v126, s[sgprScaleGroupSpanMXSB]
buffer_load_dword v124, v127, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen

s_setprio 1 // s4trace: prioritize current MFMA partition
v_mfma_scale_f32_16x16x128_f8f6f4 acc[80:83], v[52:59], v[100:107], acc[80:83], v19, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,2] += A[4,K=0] * B[2,K=0]
/* Emit code to swap A LR vgpr offsets */
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v7, v7, v8
v_xor_b32 v9, v9, v10
ds_read_b128 v[84:87], v7 offset:0                 // SubtileB[0, 0] subIterK=0 read=0
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[112:115], v[52:59], v[108:115], acc[112:115], v19, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,3] += A[4,K=0] * B[3,K=0]
ds_read_b128 v[88:91], v9 offset:0                 // SubtileB[0, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[84:87], v[60:67], v[100:107], acc[84:87], v19, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,2] += A[5,K=0] * B[2,K=0]
ds_read_b128 v[92:95], v7 offset:2048              // SubtileB[1, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[116:119], v[60:67], v[108:115], acc[116:119], v19, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,3] += A[5,K=0] * B[3,K=0]
ds_read_b128 v[96:99], v9 offset:2048              // SubtileB[1, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[88:91], v[68:75], v[100:107], acc[88:91], v116, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,2] += A[6,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[120:123], v[68:75], v[108:115], acc[120:123], v116, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,3] += A[6,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[92:95], v[76:83], v[100:107], acc[92:95], v116, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,2] += A[7,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[124:127], v[76:83], v[108:115], acc[124:127], v116, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,3] += A[7,K=0] * B[3,K=0]
s_setprio 0 // s4trace: restore ordinary issue priority
/* MAINLOOP_C0 end */
s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], 1
/* MAINLOOP_C1 start */
/* partition=0 subIterK=0 */
ds_read_b128 v[52:55], v2 offset:8192              // SubtileA[4, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v4 offset:8192              // SubtileA[4, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v2 offset:10240             // SubtileA[5, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v4 offset:10240             // SubtileA[5, 0] subIterK=0 read=1
ds_read_b128 v[100:103], v7 offset:4096            // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[104:107], v9 offset:4096            // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[108:111], v7 offset:6144            // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[112:115], v9 offset:6144            // SubtileB[3, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v2 offset:12288             // SubtileA[6, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v4 offset:12288             // SubtileA[6, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v2 offset:14336             // SubtileA[7, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v4 offset:14336             // SubtileA[7, 0] subIterK=0 read=1
s_setprio 1 // s4trace: prioritize current MFMA partition
s_waitcnt lgkmcnt(14) // s4trace: exact operand readiness
// s4trace: issue A lookahead into the third ring slot
s_add_u32 s[sgprSrdA], s[sgprSrdA], 128
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_add_u32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], -65536 // static A write phase
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // A lookahead vector 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4096
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s56 offen offset:0 lds // A lookahead vector 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 8192
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s57 offen offset:0 lds // A lookahead vector 2
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 12288
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s58 offen offset:0 lds // A lookahead vector 3
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[84:91], acc[0:3], v17, v117 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt lgkmcnt(12) // s4trace: exact operand readiness
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[92:99], acc[32:35], v17, v117 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[84:91], acc[4:7], v17, v117 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=1] * B[0,K=1]
/* Emit code to swap A GR m0 offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[92:99], acc[36:39], v17, v117 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[84:91], acc[8:11], v18, v117 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,0] += A[2,K=1] * B[0,K=1]
s_waitcnt lgkmcnt(0) // s4trace: drain reads before existing barrier
s_barrier // s4eight: single reuse barrier before first DMA
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[92:99], acc[40:43], v18, v117 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,1] += A[2,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[84:91], acc[12:15], v18, v117 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,0] += A[3,K=1] * B[0,K=1]
s_nop 0 // hazscan: m0-ldsdma
s_add_u32 s[sgprSrdB], s[sgprSrdB], 128            // B: advance SRD by 128 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[92:99], acc[44:47], v18, v117 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,1] += A[3,K=1] * B[1,K=1]
s_setprio 0 // s4trace: restore ordinary issue priority
/* partition=1 subIterK=0 */
s_setprio 1 // s4trace: prioritize current MFMA partition
v_mfma_scale_f32_16x16x128_f8f6f4 acc[64:67], v[20:27], v[100:107], acc[64:67], v17, v118 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[96:99], v[20:27], v[108:115], acc[96:99], v17, v118 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[68:71], v[28:35], v[100:107], acc[68:71], v17, v118 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[100:103], v[28:35], v[108:115], acc[100:103], v17, v118 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[72:75], v[36:43], v[100:107], acc[72:75], v18, v118 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,2] += A[2,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[104:107], v[36:43], v[108:115], acc[104:107], v18, v118 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,3] += A[2,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[76:79], v[44:51], v[100:107], acc[76:79], v18, v118 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,2] += A[3,K=1] * B[2,K=1]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s88 offen offset:0 lds // grBaseId = 1, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[108:111], v[44:51], v[108:115], acc[108:111], v18, v118 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,3] += A[3,K=1] * B[3,K=1]
s_setprio 0 // s4trace: restore ordinary issue priority
/* partition=2 subIterK=0 */
s_waitcnt vmcnt(6)                                 // Wait GR (per-subIterK): A=4 B=4 SA=0 SB=0 // p2: four A plus two B newer DMAs
s_barrier                                          // Barrier
v_add_u32 v2, 32768, v2 // static A read phase
v_add_u32 v4, 32768, v4
s_setprio 1 // s4trace: prioritize current MFMA partition
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[52:59], v[84:91], acc[16:19], v19, v117 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,0] += A[4,K=1] * B[0,K=1]
ds_read_b128 v[20:23], v2 offset:0                 // SubtileA[0, 0] subIterK=0 read=0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
v_mfma_scale_f32_16x16x128_f8f6f4 acc[48:51], v[52:59], v[92:99], acc[48:51], v19, v117 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,1] += A[4,K=1] * B[1,K=1]
ds_read_b128 v[24:27], v4 offset:0                 // SubtileA[0, 0] subIterK=0 read=1
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s89 offen offset:0 lds // grBaseId = 2, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[60:67], v[84:91], acc[20:23], v19, v117 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,0] += A[5,K=1] * B[0,K=1]
ds_read_b128 v[28:31], v2 offset:2048              // SubtileA[1, 0] subIterK=0 read=0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
v_mfma_scale_f32_16x16x128_f8f6f4 acc[52:55], v[60:67], v[92:99], acc[52:55], v19, v117 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,1] += A[5,K=1] * B[1,K=1]
ds_read_b128 v[32:35], v4 offset:2048              // SubtileA[1, 0] subIterK=0 read=1
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s90 offen offset:0 lds // grBaseId = 3, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[68:75], v[84:91], acc[24:27], v116, v117 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,0] += A[6,K=1] * B[0,K=1]
ds_read_b128 v[36:39], v2 offset:4096              // SubtileA[2, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[56:59], v[68:75], v[92:99], acc[56:59], v116, v117 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,1] += A[6,K=1] * B[1,K=1]
ds_read_b128 v[40:43], v4 offset:4096              // SubtileA[2, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[76:83], v[84:91], acc[28:31], v116, v117 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,0] += A[7,K=1] * B[0,K=1]
ds_read_b128 v[44:47], v2 offset:6144              // SubtileA[3, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[60:63], v[76:83], v[92:99], acc[60:63], v116, v117 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,1] += A[7,K=1] * B[1,K=1]
s_setprio 0 // s4trace: restore ordinary issue priority
ds_read_b128 v[48:51], v4 offset:6144              // SubtileA[3, 0] subIterK=0 read=1
/* partition=3 subIterK=0 */
s_setprio 1 // s4trace: prioritize current MFMA partition
v_mfma_scale_f32_16x16x128_f8f6f4 acc[80:83], v[52:59], v[100:107], acc[80:83], v19, v118 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,2] += A[4,K=1] * B[2,K=1]
/* Emit code to swap A LR vgpr offsets */
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v7, v7, v8
v_xor_b32 v9, v9, v10
ds_read_b128 v[84:87], v7 offset:0                 // SubtileB[0, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[112:115], v[52:59], v[108:115], acc[112:115], v19, v118 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,3] += A[4,K=1] * B[3,K=1]
ds_read_b128 v[88:91], v9 offset:0                 // SubtileB[0, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[84:87], v[60:67], v[100:107], acc[84:87], v19, v118 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,2] += A[5,K=1] * B[2,K=1]
ds_read_b128 v[92:95], v7 offset:2048              // SubtileB[1, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[116:119], v[60:67], v[108:115], acc[116:119], v19, v118 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,3] += A[5,K=1] * B[3,K=1]
ds_read_b128 v[96:99], v9 offset:2048              // SubtileB[1, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[88:91], v[68:75], v[100:107], acc[88:91], v116, v118 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,2] += A[6,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[120:123], v[68:75], v[108:115], acc[120:123], v116, v118 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,3] += A[6,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[92:95], v[76:83], v[100:107], acc[92:95], v116, v118 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,2] += A[7,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[124:127], v[76:83], v[108:115], acc[124:127], v116, v118 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,3] += A[7,K=1] * B[3,K=1]
s_setprio 0 // s4trace: restore ordinary issue priority
/* MAINLOOP_C1 end */
s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], 1
s_cmp_eq_u32 s[sgprLoopCounterL], 2
s_cbranch_scc1 label_SkipMainloop
/* MAINLOOP_C0 start */
/* partition=0 subIterK=0 */
s_waitcnt vmcnt(8) // s4trace: scales ready; retain eight newer operand DMAs
v_mov_b32 v17, v119 // s4trace: use prefetched scale
v_mov_b32 v18, v120 // s4trace: use prefetched scale
v_mov_b32 v19, v121 // s4trace: use prefetched scale
v_mov_b32 v116, v122 // s4trace: use prefetched scale
/* Emit code to swap MXSA LR vgpr offsets */
v_mov_b32 v117, v123 // s4trace: use prefetched scale
v_mov_b32 v118, v124 // s4trace: use prefetched scale
/* Emit code to swap MXSB LR vgpr offsets */
ds_read_b128 v[52:55], v2 offset:8192              // SubtileA[4, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v4 offset:8192              // SubtileA[4, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v2 offset:10240             // SubtileA[5, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v4 offset:10240             // SubtileA[5, 0] subIterK=0 read=1
ds_read_b128 v[100:103], v7 offset:4096            // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[104:107], v9 offset:4096            // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[108:111], v7 offset:6144            // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[112:115], v9 offset:6144            // SubtileB[3, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v2 offset:12288             // SubtileA[6, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v4 offset:12288             // SubtileA[6, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v2 offset:14336             // SubtileA[7, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v4 offset:14336             // SubtileA[7, 0] subIterK=0 read=1
s_setprio 1 // s4trace: prioritize current MFMA partition
s_waitcnt lgkmcnt(14) // s4trace: exact operand readiness
// s4trace: issue A lookahead into the third ring slot
s_add_u32 s[sgprSrdA], s[sgprSrdA], 128
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_add_u32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], 32768 // static A write phase
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // A lookahead vector 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4096
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s56 offen offset:0 lds // A lookahead vector 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 8192
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s57 offen offset:0 lds // A lookahead vector 2
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 12288
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s58 offen offset:0 lds // A lookahead vector 3
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[84:91], acc[0:3], v17, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt lgkmcnt(12) // s4trace: exact operand readiness
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[92:99], acc[32:35], v17, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[84:91], acc[4:7], v17, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=0] * B[0,K=0]
/* Emit code to swap A GR m0 offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[92:99], acc[36:39], v17, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[84:91], acc[8:11], v18, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,0] += A[2,K=0] * B[0,K=0]
s_waitcnt lgkmcnt(0) // s4trace: drain reads before existing barrier
s_barrier // s4eight: single reuse barrier before first DMA
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[92:99], acc[40:43], v18, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,1] += A[2,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[84:91], acc[12:15], v18, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,0] += A[3,K=0] * B[0,K=0]
s_nop 0 // hazscan: m0-ldsdma
s_add_u32 s[sgprSrdB], s[sgprSrdB], 128            // B: advance SRD by 128 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[92:99], acc[44:47], v18, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,1] += A[3,K=0] * B[1,K=0]
s_setprio 0 // s4trace: restore ordinary issue priority
/* partition=1 subIterK=0 */
s_setprio 1 // s4trace: prioritize current MFMA partition
v_mfma_scale_f32_16x16x128_f8f6f4 acc[64:67], v[20:27], v[100:107], acc[64:67], v17, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[96:99], v[20:27], v[108:115], acc[96:99], v17, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[68:71], v[28:35], v[100:107], acc[68:71], v17, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[100:103], v[28:35], v[108:115], acc[100:103], v17, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[72:75], v[36:43], v[100:107], acc[72:75], v18, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,2] += A[2,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[104:107], v[36:43], v[108:115], acc[104:107], v18, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,3] += A[2,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[76:79], v[44:51], v[100:107], acc[76:79], v18, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,2] += A[3,K=0] * B[2,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s88 offen offset:0 lds // grBaseId = 1, i= 0
/* Scale SRD update: MXSA += 256 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
s_sub_u32 s[sgprSrdMXSA+2], s[sgprSrdMXSA+2], 256  // shrink num_records in lock-step with base advance
/* Emit code to swap MXSA GR m0 offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[108:111], v[44:51], v[108:115], acc[108:111], v18, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,3] += A[3,K=0] * B[3,K=0]
s_setprio 0 // s4trace: restore ordinary issue priority
/* partition=2 subIterK=0 */
s_waitcnt vmcnt(6)                                 // Wait GR (per-subIterK): A=4 B=4 SA=1 SB=0 // p2: four A plus two B newer DMAs
s_barrier                                          // Barrier
v_add_u32 v2, -65536, v2 // static A read phase
v_add_u32 v4, -65536, v4
s_setprio 1 // s4trace: prioritize current MFMA partition
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[52:59], v[84:91], acc[16:19], v19, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,0] += A[4,K=0] * B[0,K=0]
ds_read_b128 v[20:23], v2 offset:0                 // SubtileA[0, 0] subIterK=0 read=0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
v_mfma_scale_f32_16x16x128_f8f6f4 acc[48:51], v[52:59], v[92:99], acc[48:51], v19, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,1] += A[4,K=0] * B[1,K=0]
ds_read_b128 v[24:27], v4 offset:0                 // SubtileA[0, 0] subIterK=0 read=1
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s89 offen offset:0 lds // grBaseId = 2, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[60:67], v[84:91], acc[20:23], v19, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,0] += A[5,K=0] * B[0,K=0]
ds_read_b128 v[28:31], v2 offset:2048              // SubtileA[1, 0] subIterK=0 read=0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
v_mfma_scale_f32_16x16x128_f8f6f4 acc[52:55], v[60:67], v[92:99], acc[52:55], v19, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,1] += A[5,K=0] * B[1,K=0]
ds_read_b128 v[32:35], v4 offset:2048              // SubtileA[1, 0] subIterK=0 read=1
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s90 offen offset:0 lds // grBaseId = 3, i= 0
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[68:75], v[84:91], acc[24:27], v116, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,0] += A[6,K=0] * B[0,K=0]
ds_read_b128 v[36:39], v2 offset:4096              // SubtileA[2, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[56:59], v[68:75], v[92:99], acc[56:59], v116, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,1] += A[6,K=0] * B[1,K=0]
ds_read_b128 v[40:43], v4 offset:4096              // SubtileA[2, 0] subIterK=0 read=1
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[76:83], v[84:91], acc[28:31], v116, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,0] += A[7,K=0] * B[0,K=0]
ds_read_b128 v[44:47], v2 offset:6144              // SubtileA[3, 0] subIterK=0 read=0
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
s_sub_u32 s[sgprSrdMXSB+2], s[sgprSrdMXSB+2], 256  // shrink num_records in lock-step with base advance
/* Emit code to swap MXSB GR m0 offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[60:63], v[76:83], v[92:99], acc[60:63], v116, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,1] += A[7,K=0] * B[1,K=0]
s_setprio 0 // s4trace: restore ordinary issue priority
ds_read_b128 v[48:51], v4 offset:6144              // SubtileA[3, 0] subIterK=0 read=1
/* partition=3 subIterK=0 */
// s4trace: direct scale prefetch for the following two DU128 tiles
buffer_load_dword v119, v125, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen
v_add_u32 v127, v125, s[sgprScaleGroupSpanMXSA]
buffer_load_dword v120, v127, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen
v_add_u32 v127, v127, s[sgprScaleGroupSpanMXSA]
buffer_load_dword v121, v127, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen
v_add_u32 v127, v127, s[sgprScaleGroupSpanMXSA]
buffer_load_dword v122, v127, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen
buffer_load_dword v123, v126, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen
v_add_u32 v127, v126, s[sgprScaleGroupSpanMXSB]
buffer_load_dword v124, v127, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen

s_setprio 1 // s4trace: prioritize current MFMA partition
v_mfma_scale_f32_16x16x128_f8f6f4 acc[80:83], v[52:59], v[100:107], acc[80:83], v19, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,2] += A[4,K=0] * B[2,K=0]
/* Emit code to swap A LR vgpr offsets */
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v7, v7, v8
v_xor_b32 v9, v9, v10
ds_read_b128 v[84:87], v7 offset:0                 // SubtileB[0, 0] subIterK=0 read=0
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[112:115], v[52:59], v[108:115], acc[112:115], v19, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,3] += A[4,K=0] * B[3,K=0]
ds_read_b128 v[88:91], v9 offset:0                 // SubtileB[0, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[84:87], v[60:67], v[100:107], acc[84:87], v19, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,2] += A[5,K=0] * B[2,K=0]
ds_read_b128 v[92:95], v7 offset:2048              // SubtileB[1, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[116:119], v[60:67], v[108:115], acc[116:119], v19, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,3] += A[5,K=0] * B[3,K=0]
ds_read_b128 v[96:99], v9 offset:2048              // SubtileB[1, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[88:91], v[68:75], v[100:107], acc[88:91], v116, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,2] += A[6,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[120:123], v[68:75], v[108:115], acc[120:123], v116, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,3] += A[6,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[92:95], v[76:83], v[100:107], acc[92:95], v116, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,2] += A[7,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[124:127], v[76:83], v[108:115], acc[124:127], v116, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,3] += A[7,K=0] * B[3,K=0]
s_setprio 0 // s4trace: restore ordinary issue priority
/* MAINLOOP_C0 end */
s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], 1
/* MAINLOOP_C1 start */
/* partition=0 subIterK=0 */
ds_read_b128 v[52:55], v2 offset:8192              // SubtileA[4, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v4 offset:8192              // SubtileA[4, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v2 offset:10240             // SubtileA[5, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v4 offset:10240             // SubtileA[5, 0] subIterK=0 read=1
ds_read_b128 v[100:103], v7 offset:4096            // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[104:107], v9 offset:4096            // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[108:111], v7 offset:6144            // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[112:115], v9 offset:6144            // SubtileB[3, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v2 offset:12288             // SubtileA[6, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v4 offset:12288             // SubtileA[6, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v2 offset:14336             // SubtileA[7, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v4 offset:14336             // SubtileA[7, 0] subIterK=0 read=1
s_setprio 1 // s4trace: prioritize current MFMA partition
s_waitcnt lgkmcnt(14) // s4trace: exact operand readiness
// s4trace: issue A lookahead into the third ring slot
s_add_u32 s[sgprSrdA], s[sgprSrdA], 128
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_add_u32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], 32768 // static A write phase
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // A lookahead vector 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4096
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s56 offen offset:0 lds // A lookahead vector 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 8192
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s57 offen offset:0 lds // A lookahead vector 2
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 12288
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s58 offen offset:0 lds // A lookahead vector 3
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[84:91], acc[0:3], v17, v117 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt lgkmcnt(12) // s4trace: exact operand readiness
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[92:99], acc[32:35], v17, v117 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[84:91], acc[4:7], v17, v117 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=1] * B[0,K=1]
/* Emit code to swap A GR m0 offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[92:99], acc[36:39], v17, v117 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[84:91], acc[8:11], v18, v117 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,0] += A[2,K=1] * B[0,K=1]
s_waitcnt lgkmcnt(0) // s4trace: drain reads before existing barrier
s_barrier // s4eight: single reuse barrier before first DMA
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[92:99], acc[40:43], v18, v117 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,1] += A[2,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[84:91], acc[12:15], v18, v117 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,0] += A[3,K=1] * B[0,K=1]
s_nop 0 // hazscan: m0-ldsdma
s_add_u32 s[sgprSrdB], s[sgprSrdB], 128            // B: advance SRD by 128 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[92:99], acc[44:47], v18, v117 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,1] += A[3,K=1] * B[1,K=1]
s_setprio 0 // s4trace: restore ordinary issue priority
/* partition=1 subIterK=0 */
s_setprio 1 // s4trace: prioritize current MFMA partition
v_mfma_scale_f32_16x16x128_f8f6f4 acc[64:67], v[20:27], v[100:107], acc[64:67], v17, v118 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[96:99], v[20:27], v[108:115], acc[96:99], v17, v118 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[68:71], v[28:35], v[100:107], acc[68:71], v17, v118 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[100:103], v[28:35], v[108:115], acc[100:103], v17, v118 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[72:75], v[36:43], v[100:107], acc[72:75], v18, v118 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,2] += A[2,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[104:107], v[36:43], v[108:115], acc[104:107], v18, v118 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,3] += A[2,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[76:79], v[44:51], v[100:107], acc[76:79], v18, v118 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,2] += A[3,K=1] * B[2,K=1]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s88 offen offset:0 lds // grBaseId = 1, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[108:111], v[44:51], v[108:115], acc[108:111], v18, v118 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,3] += A[3,K=1] * B[3,K=1]
s_setprio 0 // s4trace: restore ordinary issue priority
/* partition=2 subIterK=0 */
s_waitcnt vmcnt(6)                                 // Wait GR (per-subIterK): A=4 B=4 SA=0 SB=0 // p2: four A plus two B newer DMAs
s_barrier                                          // Barrier
v_add_u32 v2, 32768, v2 // static A read phase
v_add_u32 v4, 32768, v4
s_setprio 1 // s4trace: prioritize current MFMA partition
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[52:59], v[84:91], acc[16:19], v19, v117 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,0] += A[4,K=1] * B[0,K=1]
ds_read_b128 v[20:23], v2 offset:0                 // SubtileA[0, 0] subIterK=0 read=0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
v_mfma_scale_f32_16x16x128_f8f6f4 acc[48:51], v[52:59], v[92:99], acc[48:51], v19, v117 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,1] += A[4,K=1] * B[1,K=1]
ds_read_b128 v[24:27], v4 offset:0                 // SubtileA[0, 0] subIterK=0 read=1
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s89 offen offset:0 lds // grBaseId = 2, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[60:67], v[84:91], acc[20:23], v19, v117 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,0] += A[5,K=1] * B[0,K=1]
ds_read_b128 v[28:31], v2 offset:2048              // SubtileA[1, 0] subIterK=0 read=0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
v_mfma_scale_f32_16x16x128_f8f6f4 acc[52:55], v[60:67], v[92:99], acc[52:55], v19, v117 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,1] += A[5,K=1] * B[1,K=1]
ds_read_b128 v[32:35], v4 offset:2048              // SubtileA[1, 0] subIterK=0 read=1
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s90 offen offset:0 lds // grBaseId = 3, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[68:75], v[84:91], acc[24:27], v116, v117 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,0] += A[6,K=1] * B[0,K=1]
ds_read_b128 v[36:39], v2 offset:4096              // SubtileA[2, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[56:59], v[68:75], v[92:99], acc[56:59], v116, v117 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,1] += A[6,K=1] * B[1,K=1]
ds_read_b128 v[40:43], v4 offset:4096              // SubtileA[2, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[76:83], v[84:91], acc[28:31], v116, v117 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,0] += A[7,K=1] * B[0,K=1]
ds_read_b128 v[44:47], v2 offset:6144              // SubtileA[3, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[60:63], v[76:83], v[92:99], acc[60:63], v116, v117 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,1] += A[7,K=1] * B[1,K=1]
s_setprio 0 // s4trace: restore ordinary issue priority
ds_read_b128 v[48:51], v4 offset:6144              // SubtileA[3, 0] subIterK=0 read=1
/* partition=3 subIterK=0 */
s_setprio 1 // s4trace: prioritize current MFMA partition
v_mfma_scale_f32_16x16x128_f8f6f4 acc[80:83], v[52:59], v[100:107], acc[80:83], v19, v118 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,2] += A[4,K=1] * B[2,K=1]
/* Emit code to swap A LR vgpr offsets */
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v7, v7, v8
v_xor_b32 v9, v9, v10
ds_read_b128 v[84:87], v7 offset:0                 // SubtileB[0, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[112:115], v[52:59], v[108:115], acc[112:115], v19, v118 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,3] += A[4,K=1] * B[3,K=1]
ds_read_b128 v[88:91], v9 offset:0                 // SubtileB[0, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[84:87], v[60:67], v[100:107], acc[84:87], v19, v118 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,2] += A[5,K=1] * B[2,K=1]
ds_read_b128 v[92:95], v7 offset:2048              // SubtileB[1, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[116:119], v[60:67], v[108:115], acc[116:119], v19, v118 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,3] += A[5,K=1] * B[3,K=1]
ds_read_b128 v[96:99], v9 offset:2048              // SubtileB[1, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[88:91], v[68:75], v[100:107], acc[88:91], v116, v118 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,2] += A[6,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[120:123], v[68:75], v[108:115], acc[120:123], v116, v118 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,3] += A[6,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[92:95], v[76:83], v[100:107], acc[92:95], v116, v118 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,2] += A[7,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[124:127], v[76:83], v[108:115], acc[124:127], v116, v118 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,3] += A[7,K=1] * B[3,K=1]
s_setprio 0 // s4trace: restore ordinary issue priority
/* MAINLOOP_C1 end */
s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], 1
s_cmp_eq_u32 s[sgprLoopCounterL], 2
s_cbranch_scc1 label_SkipMainloop
/* MAINLOOP_C0 start */
/* partition=0 subIterK=0 */
s_waitcnt vmcnt(8) // s4trace: scales ready; retain eight newer operand DMAs
v_mov_b32 v17, v119 // s4trace: use prefetched scale
v_mov_b32 v18, v120 // s4trace: use prefetched scale
v_mov_b32 v19, v121 // s4trace: use prefetched scale
v_mov_b32 v116, v122 // s4trace: use prefetched scale
/* Emit code to swap MXSA LR vgpr offsets */
v_mov_b32 v117, v123 // s4trace: use prefetched scale
v_mov_b32 v118, v124 // s4trace: use prefetched scale
/* Emit code to swap MXSB LR vgpr offsets */
ds_read_b128 v[52:55], v2 offset:8192              // SubtileA[4, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v4 offset:8192              // SubtileA[4, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v2 offset:10240             // SubtileA[5, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v4 offset:10240             // SubtileA[5, 0] subIterK=0 read=1
ds_read_b128 v[100:103], v7 offset:4096            // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[104:107], v9 offset:4096            // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[108:111], v7 offset:6144            // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[112:115], v9 offset:6144            // SubtileB[3, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v2 offset:12288             // SubtileA[6, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v4 offset:12288             // SubtileA[6, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v2 offset:14336             // SubtileA[7, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v4 offset:14336             // SubtileA[7, 0] subIterK=0 read=1
s_setprio 1 // s4trace: prioritize current MFMA partition
s_waitcnt lgkmcnt(14) // s4trace: exact operand readiness
// s4trace: issue A lookahead into the third ring slot
s_add_u32 s[sgprSrdA], s[sgprSrdA], 128
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_add_u32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], -65536 // static A write phase
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // A lookahead vector 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4096
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s56 offen offset:0 lds // A lookahead vector 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 8192
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s57 offen offset:0 lds // A lookahead vector 2
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 12288
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s58 offen offset:0 lds // A lookahead vector 3
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[84:91], acc[0:3], v17, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt lgkmcnt(12) // s4trace: exact operand readiness
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[92:99], acc[32:35], v17, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[84:91], acc[4:7], v17, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=0] * B[0,K=0]
/* Emit code to swap A GR m0 offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[92:99], acc[36:39], v17, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[84:91], acc[8:11], v18, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,0] += A[2,K=0] * B[0,K=0]
s_waitcnt lgkmcnt(0) // s4trace: drain reads before existing barrier
s_barrier // s4eight: single reuse barrier before first DMA
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[92:99], acc[40:43], v18, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,1] += A[2,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[84:91], acc[12:15], v18, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,0] += A[3,K=0] * B[0,K=0]
s_nop 0 // hazscan: m0-ldsdma
s_add_u32 s[sgprSrdB], s[sgprSrdB], 128            // B: advance SRD by 128 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[92:99], acc[44:47], v18, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,1] += A[3,K=0] * B[1,K=0]
s_setprio 0 // s4trace: restore ordinary issue priority
/* partition=1 subIterK=0 */
s_setprio 1 // s4trace: prioritize current MFMA partition
v_mfma_scale_f32_16x16x128_f8f6f4 acc[64:67], v[20:27], v[100:107], acc[64:67], v17, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[96:99], v[20:27], v[108:115], acc[96:99], v17, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[68:71], v[28:35], v[100:107], acc[68:71], v17, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[100:103], v[28:35], v[108:115], acc[100:103], v17, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[72:75], v[36:43], v[100:107], acc[72:75], v18, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,2] += A[2,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[104:107], v[36:43], v[108:115], acc[104:107], v18, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,3] += A[2,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[76:79], v[44:51], v[100:107], acc[76:79], v18, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,2] += A[3,K=0] * B[2,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s88 offen offset:0 lds // grBaseId = 1, i= 0
/* Scale SRD update: MXSA += 256 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
s_sub_u32 s[sgprSrdMXSA+2], s[sgprSrdMXSA+2], 256  // shrink num_records in lock-step with base advance
/* Emit code to swap MXSA GR m0 offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[108:111], v[44:51], v[108:115], acc[108:111], v18, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,3] += A[3,K=0] * B[3,K=0]
s_setprio 0 // s4trace: restore ordinary issue priority
/* partition=2 subIterK=0 */
s_waitcnt vmcnt(6)                                 // Wait GR (per-subIterK): A=4 B=4 SA=1 SB=0 // p2: four A plus two B newer DMAs
s_barrier                                          // Barrier
v_add_u32 v2, 32768, v2 // static A read phase
v_add_u32 v4, 32768, v4
s_setprio 1 // s4trace: prioritize current MFMA partition
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[52:59], v[84:91], acc[16:19], v19, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,0] += A[4,K=0] * B[0,K=0]
ds_read_b128 v[20:23], v2 offset:0                 // SubtileA[0, 0] subIterK=0 read=0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
v_mfma_scale_f32_16x16x128_f8f6f4 acc[48:51], v[52:59], v[92:99], acc[48:51], v19, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,1] += A[4,K=0] * B[1,K=0]
ds_read_b128 v[24:27], v4 offset:0                 // SubtileA[0, 0] subIterK=0 read=1
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s89 offen offset:0 lds // grBaseId = 2, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[60:67], v[84:91], acc[20:23], v19, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,0] += A[5,K=0] * B[0,K=0]
ds_read_b128 v[28:31], v2 offset:2048              // SubtileA[1, 0] subIterK=0 read=0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
v_mfma_scale_f32_16x16x128_f8f6f4 acc[52:55], v[60:67], v[92:99], acc[52:55], v19, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,1] += A[5,K=0] * B[1,K=0]
ds_read_b128 v[32:35], v4 offset:2048              // SubtileA[1, 0] subIterK=0 read=1
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s90 offen offset:0 lds // grBaseId = 3, i= 0
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[68:75], v[84:91], acc[24:27], v116, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,0] += A[6,K=0] * B[0,K=0]
ds_read_b128 v[36:39], v2 offset:4096              // SubtileA[2, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[56:59], v[68:75], v[92:99], acc[56:59], v116, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,1] += A[6,K=0] * B[1,K=0]
ds_read_b128 v[40:43], v4 offset:4096              // SubtileA[2, 0] subIterK=0 read=1
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[76:83], v[84:91], acc[28:31], v116, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,0] += A[7,K=0] * B[0,K=0]
ds_read_b128 v[44:47], v2 offset:6144              // SubtileA[3, 0] subIterK=0 read=0
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
s_sub_u32 s[sgprSrdMXSB+2], s[sgprSrdMXSB+2], 256  // shrink num_records in lock-step with base advance
/* Emit code to swap MXSB GR m0 offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[60:63], v[76:83], v[92:99], acc[60:63], v116, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,1] += A[7,K=0] * B[1,K=0]
s_setprio 0 // s4trace: restore ordinary issue priority
ds_read_b128 v[48:51], v4 offset:6144              // SubtileA[3, 0] subIterK=0 read=1
/* partition=3 subIterK=0 */
// s4trace: direct scale prefetch for the following two DU128 tiles
buffer_load_dword v119, v125, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen
v_add_u32 v127, v125, s[sgprScaleGroupSpanMXSA]
buffer_load_dword v120, v127, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen
v_add_u32 v127, v127, s[sgprScaleGroupSpanMXSA]
buffer_load_dword v121, v127, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen
v_add_u32 v127, v127, s[sgprScaleGroupSpanMXSA]
buffer_load_dword v122, v127, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen
buffer_load_dword v123, v126, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen
v_add_u32 v127, v126, s[sgprScaleGroupSpanMXSB]
buffer_load_dword v124, v127, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen

s_setprio 1 // s4trace: prioritize current MFMA partition
v_mfma_scale_f32_16x16x128_f8f6f4 acc[80:83], v[52:59], v[100:107], acc[80:83], v19, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,2] += A[4,K=0] * B[2,K=0]
/* Emit code to swap A LR vgpr offsets */
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v7, v7, v8
v_xor_b32 v9, v9, v10
ds_read_b128 v[84:87], v7 offset:0                 // SubtileB[0, 0] subIterK=0 read=0
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[112:115], v[52:59], v[108:115], acc[112:115], v19, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,3] += A[4,K=0] * B[3,K=0]
ds_read_b128 v[88:91], v9 offset:0                 // SubtileB[0, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[84:87], v[60:67], v[100:107], acc[84:87], v19, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,2] += A[5,K=0] * B[2,K=0]
ds_read_b128 v[92:95], v7 offset:2048              // SubtileB[1, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[116:119], v[60:67], v[108:115], acc[116:119], v19, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,3] += A[5,K=0] * B[3,K=0]
ds_read_b128 v[96:99], v9 offset:2048              // SubtileB[1, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[88:91], v[68:75], v[100:107], acc[88:91], v116, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,2] += A[6,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[120:123], v[68:75], v[108:115], acc[120:123], v116, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,3] += A[6,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[92:95], v[76:83], v[100:107], acc[92:95], v116, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,2] += A[7,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[124:127], v[76:83], v[108:115], acc[124:127], v116, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,3] += A[7,K=0] * B[3,K=0]
s_setprio 0 // s4trace: restore ordinary issue priority
/* MAINLOOP_C0 end */
s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], 1
/* MAINLOOP_C1 start */
/* partition=0 subIterK=0 */
ds_read_b128 v[52:55], v2 offset:8192              // SubtileA[4, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v4 offset:8192              // SubtileA[4, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v2 offset:10240             // SubtileA[5, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v4 offset:10240             // SubtileA[5, 0] subIterK=0 read=1
ds_read_b128 v[100:103], v7 offset:4096            // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[104:107], v9 offset:4096            // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[108:111], v7 offset:6144            // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[112:115], v9 offset:6144            // SubtileB[3, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v2 offset:12288             // SubtileA[6, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v4 offset:12288             // SubtileA[6, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v2 offset:14336             // SubtileA[7, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v4 offset:14336             // SubtileA[7, 0] subIterK=0 read=1
s_setprio 1 // s4trace: prioritize current MFMA partition
s_waitcnt lgkmcnt(14) // s4trace: exact operand readiness
// s4trace: issue A lookahead into the third ring slot
s_add_u32 s[sgprSrdA], s[sgprSrdA], 128
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_add_u32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], 32768 // static A write phase
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // A lookahead vector 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4096
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s56 offen offset:0 lds // A lookahead vector 1
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 8192
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s57 offen offset:0 lds // A lookahead vector 2
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 12288
s_nop 0
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s58 offen offset:0 lds // A lookahead vector 3
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[84:91], acc[0:3], v17, v117 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt lgkmcnt(12) // s4trace: exact operand readiness
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[92:99], acc[32:35], v17, v117 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[84:91], acc[4:7], v17, v117 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=1] * B[0,K=1]
/* Emit code to swap A GR m0 offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[92:99], acc[36:39], v17, v117 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[84:91], acc[8:11], v18, v117 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,0] += A[2,K=1] * B[0,K=1]
s_waitcnt lgkmcnt(0) // s4trace: drain reads before existing barrier
s_barrier // s4eight: single reuse barrier before first DMA
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[92:99], acc[40:43], v18, v117 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,1] += A[2,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[84:91], acc[12:15], v18, v117 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,0] += A[3,K=1] * B[0,K=1]
s_nop 0 // hazscan: m0-ldsdma
s_add_u32 s[sgprSrdB], s[sgprSrdB], 128            // B: advance SRD by 128 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[92:99], acc[44:47], v18, v117 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,1] += A[3,K=1] * B[1,K=1]
s_setprio 0 // s4trace: restore ordinary issue priority
/* partition=1 subIterK=0 */
s_setprio 1 // s4trace: prioritize current MFMA partition
v_mfma_scale_f32_16x16x128_f8f6f4 acc[64:67], v[20:27], v[100:107], acc[64:67], v17, v118 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[96:99], v[20:27], v[108:115], acc[96:99], v17, v118 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[68:71], v[28:35], v[100:107], acc[68:71], v17, v118 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[100:103], v[28:35], v[108:115], acc[100:103], v17, v118 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[72:75], v[36:43], v[100:107], acc[72:75], v18, v118 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,2] += A[2,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[104:107], v[36:43], v[108:115], acc[104:107], v18, v118 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,3] += A[2,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[76:79], v[44:51], v[100:107], acc[76:79], v18, v118 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,2] += A[3,K=1] * B[2,K=1]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s88 offen offset:0 lds // grBaseId = 1, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[108:111], v[44:51], v[108:115], acc[108:111], v18, v118 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,3] += A[3,K=1] * B[3,K=1]
s_setprio 0 // s4trace: restore ordinary issue priority
/* partition=2 subIterK=0 */
s_waitcnt vmcnt(6)                                 // Wait GR (per-subIterK): A=4 B=4 SA=0 SB=0 // p2: four A plus two B newer DMAs
s_barrier                                          // Barrier
v_add_u32 v2, -65536, v2 // static A read phase
v_add_u32 v4, -65536, v4
s_setprio 1 // s4trace: prioritize current MFMA partition
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[52:59], v[84:91], acc[16:19], v19, v117 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,0] += A[4,K=1] * B[0,K=1]
ds_read_b128 v[20:23], v2 offset:0                 // SubtileA[0, 0] subIterK=0 read=0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
v_mfma_scale_f32_16x16x128_f8f6f4 acc[48:51], v[52:59], v[92:99], acc[48:51], v19, v117 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,1] += A[4,K=1] * B[1,K=1]
ds_read_b128 v[24:27], v4 offset:0                 // SubtileA[0, 0] subIterK=0 read=1
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s89 offen offset:0 lds // grBaseId = 2, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[60:67], v[84:91], acc[20:23], v19, v117 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,0] += A[5,K=1] * B[0,K=1]
ds_read_b128 v[28:31], v2 offset:2048              // SubtileA[1, 0] subIterK=0 read=0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
v_mfma_scale_f32_16x16x128_f8f6f4 acc[52:55], v[60:67], v[92:99], acc[52:55], v19, v117 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,1] += A[5,K=1] * B[1,K=1]
ds_read_b128 v[32:35], v4 offset:2048              // SubtileA[1, 0] subIterK=0 read=1
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s90 offen offset:0 lds // grBaseId = 3, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[68:75], v[84:91], acc[24:27], v116, v117 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,0] += A[6,K=1] * B[0,K=1]
ds_read_b128 v[36:39], v2 offset:4096              // SubtileA[2, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[56:59], v[68:75], v[92:99], acc[56:59], v116, v117 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,1] += A[6,K=1] * B[1,K=1]
ds_read_b128 v[40:43], v4 offset:4096              // SubtileA[2, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[76:83], v[84:91], acc[28:31], v116, v117 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,0] += A[7,K=1] * B[0,K=1]
ds_read_b128 v[44:47], v2 offset:6144              // SubtileA[3, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[60:63], v[76:83], v[92:99], acc[60:63], v116, v117 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,1] += A[7,K=1] * B[1,K=1]
s_setprio 0 // s4trace: restore ordinary issue priority
ds_read_b128 v[48:51], v4 offset:6144              // SubtileA[3, 0] subIterK=0 read=1
/* partition=3 subIterK=0 */
s_setprio 1 // s4trace: prioritize current MFMA partition
v_mfma_scale_f32_16x16x128_f8f6f4 acc[80:83], v[52:59], v[100:107], acc[80:83], v19, v118 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,2] += A[4,K=1] * B[2,K=1]
/* Emit code to swap A LR vgpr offsets */
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v7, v7, v8
v_xor_b32 v9, v9, v10
ds_read_b128 v[84:87], v7 offset:0                 // SubtileB[0, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[112:115], v[52:59], v[108:115], acc[112:115], v19, v118 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,3] += A[4,K=1] * B[3,K=1]
ds_read_b128 v[88:91], v9 offset:0                 // SubtileB[0, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[84:87], v[60:67], v[100:107], acc[84:87], v19, v118 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,2] += A[5,K=1] * B[2,K=1]
ds_read_b128 v[92:95], v7 offset:2048              // SubtileB[1, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[116:119], v[60:67], v[108:115], acc[116:119], v19, v118 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,3] += A[5,K=1] * B[3,K=1]
ds_read_b128 v[96:99], v9 offset:2048              // SubtileB[1, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[88:91], v[68:75], v[100:107], acc[88:91], v116, v118 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,2] += A[6,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[120:123], v[68:75], v[108:115], acc[120:123], v116, v118 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,3] += A[6,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[92:95], v[76:83], v[100:107], acc[92:95], v116, v118 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,2] += A[7,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[124:127], v[76:83], v[108:115], acc[124:127], v116, v118 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,3] += A[7,K=1] * B[3,K=1]
s_setprio 0 // s4trace: restore ordinary issue priority
/* MAINLOOP_C1 end */
s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], 1
s_cmp_eq_u32 s[sgprLoopCounterL], 2
s_cbranch_scc1 label_SkipMainloop
s_branch label_LoopBeginL
label_SkipMainloop:
label_SkipToNGLL:
/* NGLL_C1 */
/* NGLL_C1 start */
/* partition=0 subIterK=0 */
ds_read_b128 v[52:55], v2 offset:8192              // SubtileA[4, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v4 offset:8192              // SubtileA[4, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v2 offset:10240             // SubtileA[5, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v4 offset:10240             // SubtileA[5, 0] subIterK=0 read=1
ds_read_b128 v[100:103], v7 offset:4096            // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[104:107], v9 offset:4096            // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[108:111], v7 offset:6144            // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[112:115], v9 offset:6144            // SubtileB[3, 0] subIterK=0 read=1
s_waitcnt vmcnt(0) // s4trace: prefetched scale words and prior data ready
s_waitcnt lgkmcnt(0) // s4trace: prior operand reads ready
v_mov_b32 v17, v119 // s4trace: use prefetched scale
v_mov_b32 v18, v120 // s4trace: use prefetched scale
v_mov_b32 v19, v121 // s4trace: use prefetched scale
v_mov_b32 v116, v122 // s4trace: use prefetched scale
/* Emit code to swap MXSA LR vgpr offsets */
v_mov_b32 v117, v123 // s4trace: use prefetched scale
v_mov_b32 v118, v124 // s4trace: use prefetched scale
/* Emit code to swap MXSB LR vgpr offsets */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[84:91], acc[0:3], v17, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[92:99], acc[32:35], v17, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
s_add_u32 s[sgprSrdA], s[sgprSrdA], 128            // A: advance SRD by 128 bytes
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[84:91], acc[4:7], v17, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=0] * B[0,K=0]
/* Emit code to swap A GR m0 offsets */
s_add_u32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], 32768
s_cmp_ge_u32 s[sgprLocalWriteBaseAddrA], 98304
s_cselect_b32 s[sgprSwapA], 98304, 0
s_sub_u32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[92:99], acc[36:39], v17, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=0] * B[1,K=0]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 128            // B: advance SRD by 128 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[84:91], acc[8:11], v18, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,0] += A[2,K=0] * B[0,K=0]
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[92:99], acc[40:43], v18, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,1] += A[2,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[84:91], acc[12:15], v18, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,0] += A[3,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[92:99], acc[44:47], v18, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,1] += A[3,K=0] * B[1,K=0]
/* partition=1 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[64:67], v[20:27], v[100:107], acc[64:67], v17, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
ds_read_b128 v[68:71], v2 offset:12288             // SubtileA[6, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[96:99], v[20:27], v[108:115], acc[96:99], v17, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
ds_read_b128 v[72:75], v4 offset:12288             // SubtileA[6, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[68:71], v[28:35], v[100:107], acc[68:71], v17, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=0] * B[2,K=0]
ds_read_b128 v[76:79], v2 offset:14336             // SubtileA[7, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[100:103], v[28:35], v[108:115], acc[100:103], v17, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=0] * B[3,K=0]
ds_read_b128 v[80:83], v4 offset:14336             // SubtileA[7, 0] subIterK=0 read=1
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[72:75], v[36:43], v[100:107], acc[72:75], v18, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,2] += A[2,K=0] * B[2,K=0]
s_barrier                                          // Barrier
/* Scale SRD update: MXSA += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[104:107], v[36:43], v[108:115], acc[104:107], v18, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,3] += A[2,K=0] * B[3,K=0]
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[76:79], v[44:51], v[100:107], acc[76:79], v18, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,2] += A[3,K=0] * B[2,K=0]
s_sub_u32 s[sgprSrdMXSA+2], s[sgprSrdMXSA+2], 256  // shrink num_records in lock-step with base advance
/* Emit code to swap MXSA GR m0 offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[108:111], v[44:51], v[108:115], acc[108:111], v18, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,3] += A[3,K=0] * B[3,K=0]
/* partition=2 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[52:59], v[84:91], acc[16:19], v19, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,0] += A[4,K=0] * B[0,K=0]
/* Scale SRD update: MXSB += 256 */
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
v_mfma_scale_f32_16x16x128_f8f6f4 acc[48:51], v[52:59], v[92:99], acc[48:51], v19, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,1] += A[4,K=0] * B[1,K=0]
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
s_sub_u32 s[sgprSrdMXSB+2], s[sgprSrdMXSB+2], 256  // shrink num_records in lock-step with base advance
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[60:67], v[84:91], acc[20:23], v19, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,0] += A[5,K=0] * B[0,K=0]
/* Emit code to swap MXSB GR m0 offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[52:55], v[60:67], v[92:99], acc[52:55], v19, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,1] += A[5,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[68:75], v[84:91], acc[24:27], v116, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,0] += A[6,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[56:59], v[68:75], v[92:99], acc[56:59], v116, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,1] += A[6,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[76:83], v[84:91], acc[28:31], v116, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,0] += A[7,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[60:63], v[76:83], v[92:99], acc[60:63], v116, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,1] += A[7,K=0] * B[1,K=0]
/* partition=3 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[80:83], v[52:59], v[100:107], acc[80:83], v19, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,2] += A[4,K=0] * B[2,K=0]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_add_u32 v2, 32768, v2 // s4trace: next A ring slot
v_subrev_u32 v12, 98304, v2
v_cmp_le_u32 vcc, 98304, v2
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v2, v2, v12, vcc
v_add_u32 v4, 32768, v4 // s4trace: next A ring slot
v_subrev_u32 v12, 98304, v4
v_cmp_le_u32 vcc, 98304, v4
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v4, v4, v12, vcc
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v7, v7, v8
v_xor_b32 v9, v9, v10
ds_read_b128 v[20:23], v2 offset:0                 // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[24:27], v4 offset:0                 // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[28:31], v2 offset:2048              // SubtileA[1, 0] subIterK=0 read=0
ds_read_b128 v[32:35], v4 offset:2048              // SubtileA[1, 0] subIterK=0 read=1
ds_read_b128 v[36:39], v2 offset:4096              // SubtileA[2, 0] subIterK=0 read=0
ds_read_b128 v[40:43], v4 offset:4096              // SubtileA[2, 0] subIterK=0 read=1
ds_read_b128 v[44:47], v2 offset:6144              // SubtileA[3, 0] subIterK=0 read=0
ds_read_b128 v[48:51], v4 offset:6144              // SubtileA[3, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v7 offset:0                 // SubtileB[0, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[112:115], v[52:59], v[108:115], acc[112:115], v19, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,3] += A[4,K=0] * B[3,K=0]
ds_read_b128 v[88:91], v9 offset:0                 // SubtileB[0, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[84:87], v[60:67], v[100:107], acc[84:87], v19, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,2] += A[5,K=0] * B[2,K=0]
ds_read_b128 v[92:95], v7 offset:2048              // SubtileB[1, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[116:119], v[60:67], v[108:115], acc[116:119], v19, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,3] += A[5,K=0] * B[3,K=0]
ds_read_b128 v[96:99], v9 offset:2048              // SubtileB[1, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[88:91], v[68:75], v[100:107], acc[88:91], v116, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,2] += A[6,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[120:123], v[68:75], v[108:115], acc[120:123], v116, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,3] += A[6,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[92:95], v[76:83], v[100:107], acc[92:95], v116, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,2] += A[7,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[124:127], v[76:83], v[108:115], acc[124:127], v116, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,3] += A[7,K=0] * B[3,K=0]
/* NGLL_C1 end */
/* NLL_C1 */
/* NLL_C1 start */
/* partition=0 subIterK=0 */
ds_read_b128 v[52:55], v2 offset:8192              // SubtileA[4, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v4 offset:8192              // SubtileA[4, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v2 offset:10240             // SubtileA[5, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v4 offset:10240             // SubtileA[5, 0] subIterK=0 read=1
ds_read_b128 v[100:103], v7 offset:4096            // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[104:107], v9 offset:4096            // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[108:111], v7 offset:6144            // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[112:115], v9 offset:6144            // SubtileB[3, 0] subIterK=0 read=1
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[84:91], acc[0:3], v17, v117 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[92:99], acc[32:35], v17, v117 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[84:91], acc[4:7], v17, v117 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[92:99], acc[36:39], v17, v117 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[84:91], acc[8:11], v18, v117 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,0] += A[2,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[92:99], acc[40:43], v18, v117 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,1] += A[2,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[84:91], acc[12:15], v18, v117 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,0] += A[3,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[92:99], acc[44:47], v18, v117 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,1] += A[3,K=1] * B[1,K=1]
/* partition=1 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[64:67], v[20:27], v[100:107], acc[64:67], v17, v118 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
ds_read_b128 v[68:71], v2 offset:12288             // SubtileA[6, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[96:99], v[20:27], v[108:115], acc[96:99], v17, v118 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
ds_read_b128 v[72:75], v4 offset:12288             // SubtileA[6, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[68:71], v[28:35], v[100:107], acc[68:71], v17, v118 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=1] * B[2,K=1]
ds_read_b128 v[76:79], v2 offset:14336             // SubtileA[7, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[100:103], v[28:35], v[108:115], acc[100:103], v17, v118 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=1] * B[3,K=1]
ds_read_b128 v[80:83], v4 offset:14336             // SubtileA[7, 0] subIterK=0 read=1
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[72:75], v[36:43], v[100:107], acc[72:75], v18, v118 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,2] += A[2,K=1] * B[2,K=1]
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[104:107], v[36:43], v[108:115], acc[104:107], v18, v118 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,3] += A[2,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[76:79], v[44:51], v[100:107], acc[76:79], v18, v118 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,2] += A[3,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[108:111], v[44:51], v[108:115], acc[108:111], v18, v118 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,3] += A[3,K=1] * B[3,K=1]
/* partition=2 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[52:59], v[84:91], acc[16:19], v19, v117 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,0] += A[4,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[48:51], v[52:59], v[92:99], acc[48:51], v19, v117 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,1] += A[4,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[60:67], v[84:91], acc[20:23], v19, v117 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,0] += A[5,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[52:55], v[60:67], v[92:99], acc[52:55], v19, v117 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,1] += A[5,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[68:75], v[84:91], acc[24:27], v116, v117 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,0] += A[6,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[56:59], v[68:75], v[92:99], acc[56:59], v116, v117 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,1] += A[6,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[76:83], v[84:91], acc[28:31], v116, v117 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,0] += A[7,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[60:63], v[76:83], v[92:99], acc[60:63], v116, v117 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,1] += A[7,K=1] * B[1,K=1]
/* partition=3 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[80:83], v[52:59], v[100:107], acc[80:83], v19, v118 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,2] += A[4,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[112:115], v[52:59], v[108:115], acc[112:115], v19, v118 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,3] += A[4,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[84:87], v[60:67], v[100:107], acc[84:87], v19, v118 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,2] += A[5,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[116:119], v[60:67], v[108:115], acc[116:119], v19, v118 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,3] += A[5,K=1] * B[3,K=1]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[88:91], v[68:75], v[100:107], acc[88:91], v116, v118 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,2] += A[6,K=1] * B[2,K=1]
/* Emit code to swap A LR vgpr offsets */
v_add_u32 v2, 32768, v2 // s4trace: next A ring slot
v_subrev_u32 v12, 98304, v2
v_cmp_le_u32 vcc, 98304, v2
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v2, v2, v12, vcc
v_mfma_scale_f32_16x16x128_f8f6f4 acc[120:123], v[68:75], v[108:115], acc[120:123], v116, v118 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,3] += A[6,K=1] * B[3,K=1]
v_add_u32 v4, 32768, v4 // s4trace: next A ring slot
v_subrev_u32 v12, 98304, v4
v_cmp_le_u32 vcc, 98304, v4
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v4, v4, v12, vcc
/* Emit code to swap B LR vgpr offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[92:95], v[76:83], v[100:107], acc[92:95], v116, v118 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,2] += A[7,K=1] * B[2,K=1]
v_xor_b32 v7, v7, v8
v_xor_b32 v9, v9, v10
v_mfma_scale_f32_16x16x128_f8f6f4 acc[124:127], v[76:83], v[108:115], acc[124:127], v116, v118 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,3] += A[7,K=1] * B[3,K=1]
/* NLL_C1 end */
s_branch label_SkipToEnd                           // skip other exit paths
label_ExitC0:
/* NGLL_C0 */
/* NGLL_C0 start */
/* partition=0 subIterK=0 */
ds_read_b128 v[52:55], v2 offset:8192              // SubtileA[4, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v4 offset:8192              // SubtileA[4, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v2 offset:10240             // SubtileA[5, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v4 offset:10240             // SubtileA[5, 0] subIterK=0 read=1
ds_read_b128 v[100:103], v7 offset:4096            // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[104:107], v9 offset:4096            // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[108:111], v7 offset:6144            // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[112:115], v9 offset:6144            // SubtileB[3, 0] subIterK=0 read=1
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[84:91], acc[0:3], v17, v117 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[92:99], acc[32:35], v17, v117 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
s_add_u32 s[sgprSrdA], s[sgprSrdA], 128            // A: advance SRD by 128 bytes
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[84:91], acc[4:7], v17, v117 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=1] * B[0,K=1]
/* Emit code to swap A GR m0 offsets */
s_add_u32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], 32768
s_cmp_ge_u32 s[sgprLocalWriteBaseAddrA], 98304
s_cselect_b32 s[sgprSwapA], 98304, 0
s_sub_u32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[92:99], acc[36:39], v17, v117 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=1] * B[1,K=1]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 128            // B: advance SRD by 128 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[84:91], acc[8:11], v18, v117 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,0] += A[2,K=1] * B[0,K=1]
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[92:99], acc[40:43], v18, v117 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,1] += A[2,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[84:91], acc[12:15], v18, v117 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,0] += A[3,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[92:99], acc[44:47], v18, v117 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,1] += A[3,K=1] * B[1,K=1]
/* partition=1 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[64:67], v[20:27], v[100:107], acc[64:67], v17, v118 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
ds_read_b128 v[68:71], v2 offset:12288             // SubtileA[6, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[96:99], v[20:27], v[108:115], acc[96:99], v17, v118 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
ds_read_b128 v[72:75], v4 offset:12288             // SubtileA[6, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[68:71], v[28:35], v[100:107], acc[68:71], v17, v118 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=1] * B[2,K=1]
ds_read_b128 v[76:79], v2 offset:14336             // SubtileA[7, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[100:103], v[28:35], v[108:115], acc[100:103], v17, v118 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=1] * B[3,K=1]
ds_read_b128 v[80:83], v4 offset:14336             // SubtileA[7, 0] subIterK=0 read=1
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[72:75], v[36:43], v[100:107], acc[72:75], v18, v118 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,2] += A[2,K=1] * B[2,K=1]
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[104:107], v[36:43], v[108:115], acc[104:107], v18, v118 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,3] += A[2,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[76:79], v[44:51], v[100:107], acc[76:79], v18, v118 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,2] += A[3,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[108:111], v[44:51], v[108:115], acc[108:111], v18, v118 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,3] += A[3,K=1] * B[3,K=1]
/* partition=2 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[52:59], v[84:91], acc[16:19], v19, v117 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,0] += A[4,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[48:51], v[52:59], v[92:99], acc[48:51], v19, v117 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,1] += A[4,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[60:67], v[84:91], acc[20:23], v19, v117 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,0] += A[5,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[52:55], v[60:67], v[92:99], acc[52:55], v19, v117 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,1] += A[5,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[68:75], v[84:91], acc[24:27], v116, v117 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,0] += A[6,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[56:59], v[68:75], v[92:99], acc[56:59], v116, v117 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,1] += A[6,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[76:83], v[84:91], acc[28:31], v116, v117 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,0] += A[7,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[60:63], v[76:83], v[92:99], acc[60:63], v116, v117 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,1] += A[7,K=1] * B[1,K=1]
/* partition=3 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[80:83], v[52:59], v[100:107], acc[80:83], v19, v118 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,2] += A[4,K=1] * B[2,K=1]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_add_u32 v2, 32768, v2 // s4trace: next A ring slot
v_subrev_u32 v12, 98304, v2
v_cmp_le_u32 vcc, 98304, v2
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v2, v2, v12, vcc
v_add_u32 v4, 32768, v4 // s4trace: next A ring slot
v_subrev_u32 v12, 98304, v4
v_cmp_le_u32 vcc, 98304, v4
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v4, v4, v12, vcc
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v7, v7, v8
v_xor_b32 v9, v9, v10
ds_read_b128 v[20:23], v2 offset:0                 // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[24:27], v4 offset:0                 // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[28:31], v2 offset:2048              // SubtileA[1, 0] subIterK=0 read=0
ds_read_b128 v[32:35], v4 offset:2048              // SubtileA[1, 0] subIterK=0 read=1
ds_read_b128 v[36:39], v2 offset:4096              // SubtileA[2, 0] subIterK=0 read=0
ds_read_b128 v[40:43], v4 offset:4096              // SubtileA[2, 0] subIterK=0 read=1
ds_read_b128 v[44:47], v2 offset:6144              // SubtileA[3, 0] subIterK=0 read=0
ds_read_b128 v[48:51], v4 offset:6144              // SubtileA[3, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v7 offset:0                 // SubtileB[0, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[112:115], v[52:59], v[108:115], acc[112:115], v19, v118 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,3] += A[4,K=1] * B[3,K=1]
ds_read_b128 v[88:91], v9 offset:0                 // SubtileB[0, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[84:87], v[60:67], v[100:107], acc[84:87], v19, v118 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,2] += A[5,K=1] * B[2,K=1]
ds_read_b128 v[92:95], v7 offset:2048              // SubtileB[1, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[116:119], v[60:67], v[108:115], acc[116:119], v19, v118 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,3] += A[5,K=1] * B[3,K=1]
ds_read_b128 v[96:99], v9 offset:2048              // SubtileB[1, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[88:91], v[68:75], v[100:107], acc[88:91], v116, v118 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,2] += A[6,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[120:123], v[68:75], v[108:115], acc[120:123], v116, v118 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,3] += A[6,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[92:95], v[76:83], v[100:107], acc[92:95], v116, v118 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,2] += A[7,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[124:127], v[76:83], v[108:115], acc[124:127], v116, v118 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,3] += A[7,K=1] * B[3,K=1]
/* NGLL_C0 end */
label_SkipToNLL:
/* NLL_C0 */
/* NLL_C0 start */
/* partition=0 subIterK=0 */
ds_read_b128 v[52:55], v2 offset:8192              // SubtileA[4, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v4 offset:8192              // SubtileA[4, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v2 offset:10240             // SubtileA[5, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v4 offset:10240             // SubtileA[5, 0] subIterK=0 read=1
ds_read_b128 v[100:103], v7 offset:4096            // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[104:107], v9 offset:4096            // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[108:111], v7 offset:6144            // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[112:115], v9 offset:6144            // SubtileB[3, 0] subIterK=0 read=1
s_waitcnt vmcnt(0) // s4trace: prefetched scale words and prior data ready
s_waitcnt lgkmcnt(0) // s4trace: prior operand reads ready
v_mov_b32 v17, v119 // s4trace: use prefetched scale
v_mov_b32 v18, v120 // s4trace: use prefetched scale
v_mov_b32 v19, v121 // s4trace: use prefetched scale
v_mov_b32 v116, v122 // s4trace: use prefetched scale
/* Emit code to swap MXSA LR vgpr offsets */
v_mov_b32 v117, v123 // s4trace: use prefetched scale
v_mov_b32 v118, v124 // s4trace: use prefetched scale
/* Emit code to swap MXSB LR vgpr offsets */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[84:91], acc[0:3], v17, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[92:99], acc[32:35], v17, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[84:91], acc[4:7], v17, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[92:99], acc[36:39], v17, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[84:91], acc[8:11], v18, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,0] += A[2,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[92:99], acc[40:43], v18, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,1] += A[2,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[84:91], acc[12:15], v18, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,0] += A[3,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[92:99], acc[44:47], v18, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,1] += A[3,K=0] * B[1,K=0]
/* partition=1 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[64:67], v[20:27], v[100:107], acc[64:67], v17, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
ds_read_b128 v[68:71], v2 offset:12288             // SubtileA[6, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[96:99], v[20:27], v[108:115], acc[96:99], v17, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
ds_read_b128 v[72:75], v4 offset:12288             // SubtileA[6, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[68:71], v[28:35], v[100:107], acc[68:71], v17, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=0] * B[2,K=0]
ds_read_b128 v[76:79], v2 offset:14336             // SubtileA[7, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[100:103], v[28:35], v[108:115], acc[100:103], v17, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=0] * B[3,K=0]
ds_read_b128 v[80:83], v4 offset:14336             // SubtileA[7, 0] subIterK=0 read=1
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[72:75], v[36:43], v[100:107], acc[72:75], v18, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,2] += A[2,K=0] * B[2,K=0]
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[104:107], v[36:43], v[108:115], acc[104:107], v18, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,3] += A[2,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[76:79], v[44:51], v[100:107], acc[76:79], v18, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,2] += A[3,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[108:111], v[44:51], v[108:115], acc[108:111], v18, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,3] += A[3,K=0] * B[3,K=0]
/* partition=2 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[52:59], v[84:91], acc[16:19], v19, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,0] += A[4,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[48:51], v[52:59], v[92:99], acc[48:51], v19, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,1] += A[4,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[60:67], v[84:91], acc[20:23], v19, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,0] += A[5,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[52:55], v[60:67], v[92:99], acc[52:55], v19, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,1] += A[5,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[68:75], v[84:91], acc[24:27], v116, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,0] += A[6,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[56:59], v[68:75], v[92:99], acc[56:59], v116, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,1] += A[6,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[76:83], v[84:91], acc[28:31], v116, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,0] += A[7,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[60:63], v[76:83], v[92:99], acc[60:63], v116, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,1] += A[7,K=0] * B[1,K=0]
/* partition=3 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[80:83], v[52:59], v[100:107], acc[80:83], v19, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,2] += A[4,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[112:115], v[52:59], v[108:115], acc[112:115], v19, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,3] += A[4,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[84:87], v[60:67], v[100:107], acc[84:87], v19, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,2] += A[5,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[116:119], v[60:67], v[108:115], acc[116:119], v19, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,3] += A[5,K=0] * B[3,K=0]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[88:91], v[68:75], v[100:107], acc[88:91], v116, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,2] += A[6,K=0] * B[2,K=0]
/* Emit code to swap A LR vgpr offsets */
v_add_u32 v2, 32768, v2 // s4trace: next A ring slot
v_subrev_u32 v12, 98304, v2
v_cmp_le_u32 vcc, 98304, v2
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v2, v2, v12, vcc
v_mfma_scale_f32_16x16x128_f8f6f4 acc[120:123], v[68:75], v[108:115], acc[120:123], v116, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,3] += A[6,K=0] * B[3,K=0]
v_add_u32 v4, 32768, v4 // s4trace: next A ring slot
v_subrev_u32 v12, 98304, v4
v_cmp_le_u32 vcc, 98304, v4
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v4, v4, v12, vcc
/* Emit code to swap B LR vgpr offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[92:95], v[76:83], v[100:107], acc[92:95], v116, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,2] += A[7,K=0] * B[2,K=0]
v_xor_b32 v7, v7, v8
v_xor_b32 v9, v9, v10
v_mfma_scale_f32_16x16x128_f8f6f4 acc[124:127], v[76:83], v[108:115], acc[124:127], v116, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,3] += A[7,K=0] * B[3,K=0]
/* NLL_C0 end */
label_SkipToEnd:

// numIterL = LOCAL_SPLITU * min(sizeL % LOCAL_DEPTHU, DEPTHU / LOCAL_SPLITU)
s_and_b32 s[sgprLoopCounterL], 127, s[sgprSizesSum+0] // s[sgprLoopCounterL] = s[sgprSizesSum+0] % 128
s_cmp_lt_u32 s[sgprStreamKLocalEnd], s[sgprItersPerTile] // Check if WG processes final iteration of tile
s_cmov_b32 s[sgprLoopCounterL], 0                  // This WG not completing tile
s_cmp_eq_u32 s[sgprLoopCounterL], 0                // numIterL == 0
s_mov_b32 s[sgprOrigLoopCounter], 0                // repurpose to count each localRead increment
s_cbranch_scc1 label_SkipTailLoopL                 // skip to end of tail loop b/c numIter==0

/* Tighten Srd{A,B}+2 for tail loop: -= (DepthU - roundUp(K_rem,1)) * bpe (* K-row stride when TLU=1) */
s_sub_u32 s92, 128, s[sgprLoopCounterL]            // delta_K = DepthU - K_rem
s_lshl_b32 s93, s92, 0                             // delta_bytes (multiple bpe)
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], s93        // SrdA+2 -= delta_bytes (tail-loop tight)
s_lshl_b32 s93, s92, 0                             // delta_bytes (multiple bpe)
s_sub_u32 s[sgprSrdB+2], s[sgprSrdB+2], s93        // SrdB+2 -= delta_bytes (tail-loop tight)
s_bitcmp1_b32 s[sgprSizesSum+0], 7                 // dual-period tail: test completed-DepthU parity for scale LDS
s_cbranch_scc0 label_SubtileTailScalePhased        // even completed DepthU count: scale LDS halves already in phase
/* Emit code to swap MXSA GR m0 offsets */
/* Emit code to swap MXSB GR m0 offsets */
label_SubtileTailScalePhased:
/* TAILLOOP */
v_and_b32 v119, 63, v[vgprSerial]                  // tail_kReg = Serial & 63 (Serial % 64)
v_lshrrev_b32 v119, 4, v119                        // tail_kReg >>= 4 (tail_kReg / 16)
v_lshlrev_b32 v120, 5, v119                        // laneK_0 = tail_kReg << 5 (tail_kReg * 32)
v_sub_i32 v121, s[sgprLoopCounterL], v120          // diff = rem - laneK_0 (shared across all subIterK)
/* TAILLOOP start */
/* partition=0 subIterK=0 */
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s56 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 8192
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s57 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 12288
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s58 offen offset:0 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s88 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s89 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s90 offen offset:0 lds // grBaseId = 3, i= 0
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_nop 0 // hazscan: m0-ldsdma
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_nop 0 // hazscan: m0-ldsdma
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* partition=0 subIterK=1 */
ds_read_b128 v[20:23], v2 offset:0                 // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[24:27], v4 offset:0                 // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[28:31], v2 offset:2048              // SubtileA[1, 0] subIterK=0 read=0
ds_read_b128 v[32:35], v4 offset:2048              // SubtileA[1, 0] subIterK=0 read=1
ds_read_b128 v[36:39], v2 offset:4096              // SubtileA[2, 0] subIterK=0 read=0
ds_read_b128 v[40:43], v4 offset:4096              // SubtileA[2, 0] subIterK=0 read=1
ds_read_b128 v[44:47], v2 offset:6144              // SubtileA[3, 0] subIterK=0 read=0
ds_read_b128 v[48:51], v4 offset:6144              // SubtileA[3, 0] subIterK=0 read=1
ds_read_b128 v[84:87], v7 offset:0                 // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[88:91], v9 offset:0                 // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[92:95], v7 offset:2048              // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[96:99], v9 offset:2048              // SubtileB[1, 0] subIterK=0 read=1
s_waitcnt vmcnt(0) // s4trace: prefetched scale words and prior data ready
s_waitcnt lgkmcnt(0) // s4trace: prior operand reads ready
v_mov_b32 v17, v119 // s4trace: use prefetched scale
v_mov_b32 v18, v120 // s4trace: use prefetched scale
v_mov_b32 v117, v123 // s4trace: use prefetched scale
ds_read_b128 v[100:103], v7 offset:4096            // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[104:107], v9 offset:4096            // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[108:111], v7 offset:6144            // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[112:115], v9 offset:6144            // SubtileB[3, 0] subIterK=0 read=1
v_mov_b32 v118, v124 // s4trace: use prefetched scale
ds_read_b128 v[52:55], v2 offset:8192              // SubtileA[4, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v4 offset:8192              // SubtileA[4, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v2 offset:10240             // SubtileA[5, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v4 offset:10240             // SubtileA[5, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v2 offset:12288             // SubtileA[6, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v4 offset:12288             // SubtileA[6, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v2 offset:14336             // SubtileA[7, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v4 offset:14336             // SubtileA[7, 0] subIterK=0 read=1
v_mov_b32 v19, v121 // s4trace: use prefetched scale
v_mov_b32 v116, v122 // s4trace: use prefetched scale
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_cmp_lt_i32 s[92:93], v121, 1                     // mask: diff < 1 (laneK_0 >= rem)
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v119, -1, 0, s[92:93]                // mask = (diff < 1) ? 0 : -1
v_and_b32 v17, v17, v119                           // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v18, v18, v119                           // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v19, v19, v119                           // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v116, v116, v119                         // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v117, v117, v119                         // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v118, v118, v119                         // mask scale vgpr (reuse A/B mask, subIterK=0)
s_bitcmp1_b32 s[sgprSizesSum+0], 7                 // dual-period tail: test completed-DepthU parity
s_cbranch_scc0 label_SubtileTailScalePhase0_k0     // even completed DepthU count: tail owns phase 0
v_lshrrev_b32 v17, 16, v17                         // odd count: advance scale dword to phase 1
v_lshrrev_b32 v18, 16, v18                         // odd count: advance scale dword to phase 1
v_lshrrev_b32 v19, 16, v19                         // odd count: advance scale dword to phase 1
v_lshrrev_b32 v116, 16, v116                       // odd count: advance scale dword to phase 1
v_lshrrev_b32 v117, 16, v117                       // odd count: advance scale dword to phase 1
v_lshrrev_b32 v118, 16, v118                       // odd count: advance scale dword to phase 1
label_SubtileTailScalePhase0_k0:
s_nop 0 // hazscan: valu-mfma-src
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[84:91], acc[0:3], v17, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[92:99], acc[32:35], v17, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[84:91], acc[4:7], v17, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[92:99], acc[36:39], v17, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[84:91], acc[8:11], v18, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,0] += A[2,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[92:99], acc[40:43], v18, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,1] += A[2,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[84:91], acc[12:15], v18, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,0] += A[3,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[92:99], acc[44:47], v18, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,1] += A[3,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[64:67], v[20:27], v[100:107], acc[64:67], v17, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[96:99], v[20:27], v[108:115], acc[96:99], v17, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[68:71], v[28:35], v[100:107], acc[68:71], v17, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[100:103], v[28:35], v[108:115], acc[100:103], v17, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[72:75], v[36:43], v[100:107], acc[72:75], v18, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,2] += A[2,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[104:107], v[36:43], v[108:115], acc[104:107], v18, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,3] += A[2,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[76:79], v[44:51], v[100:107], acc[76:79], v18, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,2] += A[3,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[108:111], v[44:51], v[108:115], acc[108:111], v18, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,3] += A[3,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[52:59], v[84:91], acc[16:19], v19, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,0] += A[4,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[48:51], v[52:59], v[92:99], acc[48:51], v19, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,1] += A[4,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[60:67], v[84:91], acc[20:23], v19, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,0] += A[5,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[52:55], v[60:67], v[92:99], acc[52:55], v19, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,1] += A[5,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[68:75], v[84:91], acc[24:27], v116, v117 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,0] += A[6,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[56:59], v[68:75], v[92:99], acc[56:59], v116, v117 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,1] += A[6,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[76:83], v[84:91], acc[28:31], v116, v117 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,0] += A[7,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[60:63], v[76:83], v[92:99], acc[60:63], v116, v117 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,1] += A[7,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[80:83], v[52:59], v[100:107], acc[80:83], v19, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,2] += A[4,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[112:115], v[52:59], v[108:115], acc[112:115], v19, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,3] += A[4,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[84:87], v[60:67], v[100:107], acc[84:87], v19, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,2] += A[5,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[116:119], v[60:67], v[108:115], acc[116:119], v19, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,3] += A[5,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[88:91], v[68:75], v[100:107], acc[88:91], v116, v118 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,2] += A[6,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[120:123], v[68:75], v[108:115], acc[120:123], v116, v118 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,3] += A[6,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[92:95], v[76:83], v[100:107], acc[92:95], v116, v118 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,2] += A[7,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[124:127], v[76:83], v[108:115], acc[124:127], v116, v118 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,3] += A[7,K=0] * B[3,K=0]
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
/* ValuC range: [4-132),  */
.set vgprValuC, 4
label_Summation_End_6:
.set sgprLoopCounterL, UNDEF
.set sgprOrigLoopCounter, UNDEF
.set sgprSrdA, UNDEF
.set sgprSrdB, UNDEF
.set sgprSrdMXSA, UNDEF
.set sgprSrdMXSB, UNDEF
/* load store sgprs */
.set sgprAddressScaleA, 12
.set sgprAddressScaleB, 14
/* Check if custom structure pointer is null */
s_and_b32 s8, s[sgprArgType], 0xff                 // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s8, 2                                 // ArgType == 2 ?
s_cbranch_scc1 label_LoadExternalEpilogueStruct    // branch if ArgType == 2
s_load_dwordx4 s[12:15], s[sgprKernArgAddress:sgprKernArgAddress+1], 160 // 160
s_branch label_LoadExternalEpilogueStructEnd
label_LoadExternalEpilogueStruct:
label_LoadExternalEpilogueStructEnd:
.set sgprSrdC, 76
.set sgprSrdD, 64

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
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xb8 // Load batchOffsetC from kernel args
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
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xb0 // Load batchOffsetD from kernel args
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
v_lshrrev_b32 v7, 1, v6                            // 7 = 6 / 2
v_lshlrev_b32 v2, 6, v7                            // wave coordination offset 1
v_and_b32 v7, 15, v[vgprSerial]                    // v7 = v[vgprSerial] % 16
v_add_lshl_u32 v2, v7, v2, 0                       // coordination 1 = vwB *(wave_id1 + tid1)
v_mul_lo_u32 v3, v2, s[sgprStrideC1J]              //  offset 1
v_mul_lo_u32 v5, v2, s[sgprStrideD1J]              //  offset 1
v_and_b32 v7, 1, v6                                // v7 = v6 % 2
v_lshlrev_b32 v7, 7, v7                            // wave coordination offset 0
v_and_b32 v1, 63, v[vgprSerial]                    // v1 = v[vgprSerial] % 64
v_lshrrev_b32 v1, 4, v1                            // 1 = 1 / 16
v_lshlrev_b32 v1, 2, v1                            // thread0 * continuous_output
v_add_lshl_u32 v1, v7, v1, 0                       // coordination 0 = vwA *(wave_id0 + tid0)
s_mul_i32 s8, 256, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v1, s8, v1                               // coord 0 = (tid0/MI_m)*4 + waveG0*MIB_m + MT0*SG0
s_mul_i32 s8, 256, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v2, s8, v2                               // coord 1 = (tid0%MI_m) + waveG1*MIB_n + MT1*SG1

/******************************************/
/* Global Write Elements                  */
/******************************************/
s_waitcnt lgkmcnt(0)                               // wait for 16 bytes of kern args.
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
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s14, label_KernelEnd, 4                  // target branch offset
s_add_u32 s12, s12, s14                            // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_KernelEnd
label_GSU:
.set sgprAddressScaleA, 12
.set sgprAddressScaleB, 14
.set sgprAddressScaleA, UNDEF
.set sgprAddressScaleB, UNDEF
s_cmp_eq_u32 s[sgprStreamKLocalStart], 0           // does wg start tile?
s_cbranch_scc1 label_NoBranch_7                    // Only branch on scc0
s_getpc_b64 s[80:81]                               // addr of next instr
s_add_i32 s82, label_SK_Partials_1, 4              // target branch offset
s_add_u32 s80, s80, s82                            // add target branch offset
s_addc_u32 s81, s81, 0                             // add high and carry
s_setpc_b64 s[80:81]                               // branch to label_SK_Partials_1
label_NoBranch_7:
s_cmp_eq_u32 s[sgprStreamKLocalEnd], s[sgprItersPerTile] // does wg finish tile?
s_cbranch_scc1 label_SK_Store                      // Branch if started and finished tile, go to regular store code
s_add_u32 s8, s[sgprPersistentWorkGroupIndex], 1   // input partial tile index
s_mul_hi_u32 s13, s[sgprPersistentIterationEnd], s[sgprMagicNumberItersPerTile] // s_magic mul, div alg 2
s_lshr_b32 s14, s[sgprMagicShiftItersPerTile], 31  // tmpS = extract abit
s_mul_i32 s12, s[sgprPersistentIterationEnd], s14  // s_magic mul, div alg 2
s_add_u32 s12, s12, s13
s_and_b32 s14, s[sgprMagicShiftItersPerTile], 2147483647 // tmpS = remove abit to final shift
s_lshr_b32 s12, s12, s14                           // sMagicDiv Alg 2
s_add_u32 s62, s[sgprItersPerTile], 1              // ItersPerTile rounded up to a whole scale epoch
s_and_b32 s62, s62, 0xfffffffe                     // mask to the epoch boundary; with the +g-1 above, rounds up
s_mul_i32 s12, s12, s62                            // start iteration of partial tile
s_sub_u32 s9, s[sgprPersistentIterationEnd], s12   // calc iterations completed by this WG
label_SK_Fixup:
s_lshl_b32 s12, s8, 2                              // flag offset based on physical partial slot
s_waitcnt vmcnt(0)                                 // acquire: drain before reading partials
v_mov_b32 v17, 0                                   // zero vaddr offset
s_mov_b64 s[80:81], s[sgprAddressFlags:sgprAddressFlags+1]
s_mov_b32 s82, BufferOOB
s_mov_b32 s83, Srd127_96
buffer_load_dword v9, v17, s[80:83], s12 offen offset:0 sc0 sc1 // acquire: get flag (VMEM)
s_waitcnt vmcnt(0)                                 // acquire: wait VMEM flag load
v_readfirstlane_b32 s14, v9                        // move VMEM flag to SGPR for compare
s_cmp_eq_u32 s14, 1                                // check if ready
s_cbranch_scc0 label_SK_Fixup                      // if flag not set, wait and check again
s_waitcnt vmcnt(0)                                 // acquire: drain before reading partials
s_barrier                                          // wait for all workgroups before resetting flag
v_readfirstlane_b32 s14, v[vgprSerial]             // Wave 0 updates flags
s_cmp_eq_u32 s14, 0                                // Check for wave 0
s_cbranch_scc0 label_SK_SkipFlagReset              // Skip flag reset
v_mov_b32 v9, s14                                  // move flag value to vgpr
v_mov_b32 v17, 0                                   // zero vaddr offset
s_mov_b64 s[80:81], s[sgprAddressFlags:sgprAddressFlags+1]
s_mov_b32 s82, BufferOOB
s_mov_b32 s83, Srd127_96
s_sub_u32 s62, 0, exec_lo
s_subb_u32 s63, 0, exec_hi
s_and_saveexec_b64 s[62:63], s[62:63]
buffer_store_dword v9, v17, s[80:83], s12 offen offset:0 sc0 sc1 // reset flag
s_waitcnt vmcnt(0)                                 // release: wait for partials stores before flag
s_mov_b64 exec, s[62:63]
label_SK_SkipFlagReset:
label_Fixup_E0:
// jump to deferred fixup block
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s14, label_Fixup_E0_Deferred, 4          // target branch offset
s_add_u32 s12, s12, s14                            // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_Fixup_E0_Deferred
/* ============================================================ */
/*  Fixup block deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_Fixup_E0_Deferred_Return:
s_add_u32 s13, s[sgprItersPerTile], 1              // ItersPerTile rounded up to a whole scale epoch
s_and_b32 s13, s13, 0xfffffffe                     // mask to the epoch boundary; with the +g-1 above, rounds up
s_mul_i32 s12, s[sgprskTiles], s13
s_mul_i32 s13, s[sgprSKItersPerWG], s[sgprskGrid]
s_sub_u32 s12, s12, s13                            // skTiles * ItersPerTile - SKItersPerWG * skGrid
s_bitcmp1_b32 s[sgprMagicShiftItersPerTile], 29    // USO on? (bit 29 of MagicShiftItersPerTile); off -> historical global peer size
s_cbranch_scc0 label_SK_PeerGlobal                 // USO off -> historical global mapping
s_cmp_eq_u32 s[sgprskTiles], 0                     // skTiles == 0?
s_cbranch_scc1 label_SK_PeerNoTiles                // global peer size
v_cvt_f32_u32 v17, s[sgprskTiles]                  // skGrid % skTiles
v_rcp_iflag_f32 v17, v17                           // skGrid % skTiles
v_mov_b32 v18, 0x4f7ffffe                          // 2^32 - 512
v_mul_f32 v17, v18, v17                            // 2^32 / divisor
v_cvt_u32_f32 v17, v17                             // skGrid % skTiles
v_mul_lo_u32 v18, v17, s[sgprskTiles]              // refine 2^32 / divisor
v_sub_u32 v18, 0, v18                              // refine 2^32 / divisor
v_mul_hi_u32 v18, v17, v18                         // refine 2^32 / divisor
v_add_u32 v17, v17, v18                            // refine 2^32 / divisor
v_mul_hi_u32 v17, s[sgprskGrid], v17               // skGrid % skTiles
v_mul_lo_u32 v18, v17, s[sgprskTiles]              // skGrid % skTiles
v_sub_u32 v18, s[sgprskGrid], v18                  // skGrid % skTiles
v_cmpx_ge_u32 exec, v18, s[sgprskTiles]            // remainder >= divisor?
v_add_u32 v17, 1, v17                              // quotient + 1
v_sub_u32 v18, v18, s[sgprskTiles]                 // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v18, s[sgprskTiles]            // remainder >= divisor?
v_add_u32 v17, 1, v17                              // quotient + 1
v_sub_u32 v18, v18, s[sgprskTiles]                 // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s13, v17                       // quotient
v_readfirstlane_b32 s13, v18                       // remainder
s_cmp_eq_u32 s13, 0                                // skGrid % skTiles == 0?
s_cbranch_scc0 label_SK_PeerGlobal                 // ragged -> global peer
label_SK_PeerPerTile:
v_cvt_f32_u32 v17, s[sgprskTiles]                  // F = skGrid / skTiles
v_rcp_iflag_f32 v17, v17                           // F = skGrid / skTiles
v_mov_b32 v18, 0x4f7ffffe                          // 2^32 - 512
v_mul_f32 v17, v18, v17                            // 2^32 / divisor
v_cvt_u32_f32 v17, v17                             // F = skGrid / skTiles
v_mul_lo_u32 v18, v17, s[sgprskTiles]              // refine 2^32 / divisor
v_sub_u32 v18, 0, v18                              // refine 2^32 / divisor
v_mul_hi_u32 v18, v17, v18                         // refine 2^32 / divisor
v_add_u32 v17, v17, v18                            // refine 2^32 / divisor
v_mul_hi_u32 v17, s[sgprskGrid], v17               // F = skGrid / skTiles
v_mul_lo_u32 v18, v17, s[sgprskTiles]              // F = skGrid / skTiles
v_sub_u32 v18, s[sgprskGrid], v18                  // F = skGrid / skTiles
v_cmpx_ge_u32 exec, v18, s[sgprskTiles]            // remainder >= divisor?
v_add_u32 v17, 1, v17                              // quotient + 1
v_sub_u32 v18, v18, s[sgprskTiles]                 // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v18, s[sgprskTiles]            // remainder >= divisor?
v_add_u32 v17, 1, v17                              // quotient + 1
v_sub_u32 v18, v18, s[sgprskTiles]                 // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s13, v17                       // quotient
s_mov_b32 s12, s13                                 // F = skGrid / skTiles
v_cvt_f32_u32 v17, s12                             // s = cta % F
v_rcp_iflag_f32 v17, v17                           // s = cta % F
v_mov_b32 v18, 0x4f7ffffe                          // 2^32 - 512
v_mul_f32 v17, v18, v17                            // 2^32 / divisor
v_cvt_u32_f32 v17, v17                             // s = cta % F
v_mul_lo_u32 v18, v17, s12                         // refine 2^32 / divisor
v_sub_u32 v18, 0, v18                              // refine 2^32 / divisor
v_mul_hi_u32 v18, v17, v18                         // refine 2^32 / divisor
v_add_u32 v17, v17, v18                            // refine 2^32 / divisor
v_mul_hi_u32 v17, s8, v17                          // s = cta % F
v_mul_lo_u32 v18, v17, s12                         // s = cta % F
v_sub_u32 v18, s8, v18                             // s = cta % F
v_cmpx_ge_u32 exec, v18, s12                       // remainder >= divisor?
v_add_u32 v17, 1, v17                              // quotient + 1
v_sub_u32 v18, v18, s12                            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v18, s12                       // remainder >= divisor?
v_add_u32 v17, 1, v17                              // quotient + 1
v_sub_u32 v18, v18, s12                            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s13, v17                       // quotient
v_readfirstlane_b32 s13, v18                       // remainder
s_mul_i32 s12, s12, s[sgprSKItersPerWG]            // F * SKItersPerWG
s_add_u32 s14, s[sgprItersPerTile], 1              // ItersPerTile rounded up to a whole scale epoch
s_and_b32 s14, s14, 0xfffffffe                     // mask to the epoch boundary; with the +g-1 above, rounds up
s_sub_u32 s12, s14, s12                            // remI = ItersPerTile - F*W
s_lshr_b32 s12, s12, 1                             // remI in epochs
s_cmp_lt_u32 s13, s12                              // s < remI?
s_cselect_b32 s13, 2, 0                            // extra iter within tile
s_add_u32 s13, s[sgprSKItersPerWG], s13            // chunk = W + (s < remI)
s_branch label_SK_PeerDone                         // skip global peer
label_SK_PeerNoTiles:
label_SK_PeerGlobal:
s_add_u32 s13, s[sgprSKItersPerWG], 2              // Add extra iter
s_lshr_b32 s12, s12, 1                             // extra epochs = leftover iters / granularity
s_cmp_lt_u32 s8, s12                               // Check if next WG had an extra iteration
s_cselect_b32 s13, s13, s[sgprSKItersPerWG]        // Select correct number of iterations for next WG
label_SK_PeerDone:
s_add_u32 s9, s9, s13                              // next partial tile iteration
s_add_u32 s8, s8, 1                                // next partial tile index
s_cmp_lt_u32 s9, s[sgprItersPerTile]               // done loading partial tiles?
s_cbranch_scc1 label_SK_Fixup                      // Branch to continue fixup loop
label_SK_Store:
label_GW_B0_GSU1:
label_GW_B0_FD0_GSU1:

/* Edge/NonEdge store path check (M): subtile-aligned remainder -> NonEdge paired store; unaligned -> Edge scalar store */
s_and_b32 s12, 255, s[sgprSizeI]                   // s12 = s[sgprSizeI] % 256
s_add_u32 s13, -0x1, s[sgprNumWorkGroups0]
s_cmp_ge_u32 s[sgprWorkGroup0], s13                // wg0 >= nwg0-1 ?
s_cselect_b32 s12, s12, 0                          // myRem = last WG ? rem : 0
s_and_b32 s12, s12, 7                              // myRem % 8 (subtile alignment check)
s_cmpk_gt_u32 s12, 0                               // not subtile-aligned → edge
s_cbranch_scc1 label_GW_B0_FD0_VW4_GSU1_Else       // jump to edge if not subtile-aligned

/* Edge/NonEdge store path check (N (isSize1)): subtile-aligned remainder -> NonEdge paired store; unaligned -> Edge scalar store */
s_and_b32 s12, 255, s[sgprSizeJ]                   // s12 = s[sgprSizeJ] % 256
s_add_u32 s13, -0x1, s[sgprNumWorkGroups1]
s_cmp_ge_u32 s[sgprWorkGroup1], s13                // wg1 >= nwg1-1 ?
s_cselect_b32 s12, s12, 0                          // myRem = last WG ? rem : 0
s_and_b32 s12, s12, 0                              // myRem % 1 (subtile alignment check)
s_cmpk_gt_u32 s12, 0                               // not subtile-aligned → edge
s_cbranch_scc1 label_GW_B0_FD0_VW4_GSU1_Then       // jump to edge if not subtile-aligned
label_GW_B0_FD0_VW4_GSU1_NonEdge:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=24 */

/* UseSubtileImpl NonEdge guards: numValidD1Steps (MatrixInstM=16) and numValid16NBlocks */
v_readfirstlane_b32 s8, v[vgprSerial]              // lane 0 serial of this wave
s_lshr_b32 s8, s8, 6                               // waveId = serial >> 6
s_lshr_b32 s9, s8, 1                               // waveIdN = waveId >> log2(numWavesM=2)
s_and_b32 s8, s8, 1                                // waveIdM = waveId & (numWavesM-1=1)
/* M-guard: numValidD1Steps = min(ceil(max(validM-waveBase,0)/16), MIWaveTile[0]=8) */
s_mul_i32 s[sgprSubtileMGuard], s[sgprWorkGroup0], 256 // WG0 * MT0
s_mul_i32 s8, s8, 128                              // waveBase = waveIdM * waveGroupM(128)
s_add_u32 s8, s8, s[sgprSubtileMGuard]             // totalMOffset = waveBase + WG0*MT0
s_sub_u32 s[sgprSubtileMGuard], s[sgprSizeI], s8   // validM_wave = SizeI - totalMOffset; SCC=1 if OOB
s_cselect_b32 s[sgprSubtileMGuard], 0, s[sgprSubtileMGuard] // remainder = 0 if OOB
s_min_u32 s8, s[sgprSubtileMGuard], 128            // validM_wave = min(remainder, waveGroupM=128) (precomputed for exec mask)
s_add_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 15 // ceil: remainder + (16-1)
s_lshr_b32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 4 // numValidD1Steps = ceil(remainder / 16)
s_min_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 8 // clamp to MIWaveTile[0]=8
/* N-guard: numValid16NBlocks = min(max(validN-waveBaseN,0), waveSpanN=64) >> 4 */
s_mul_i32 s[sgprSubtileNGuard], s[sgprWorkGroup1], 256 // WG1 * MT1
s_sub_u32 s[sgprSubtileNGuard], s[sgprSizeJ], s[sgprSubtileNGuard] // validN = SizeJ - WG1*MT1
s_mul_i32 s9, s9, 64                               // waveBaseN = waveIdN * waveGroupN(64)
s_sub_u32 s[sgprSubtileNGuard], s[sgprSubtileNGuard], s9 // validN - waveBaseN; SCC=1 if OOB
s_cselect_b32 s[sgprSubtileNGuard], 0, s[sgprSubtileNGuard] // validN_wave = 0 if OOB
s_sub_u32 s9, s[sgprSubtileNGuard], 64             // validN_wave - waveSpanN; SCC=1 if validN_wave < waveSpanN
s_cselect_b32 s[sgprSubtileNGuard], s[sgprSubtileNGuard], 64 // min(validN_wave, waveSpanN)
/* SubtileStoreAlign8: SubtileNGuard stores clamped (not >>4) for arbitrary N mask */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (0,1,0,0:vw4); (0,2,0,0:vw4); (0,3,0,0:vw4); (0,4,0,0:vw4); (0,5,0,0:vw4); (0,6,0,0:vw4); (0,7,0,0:vw4); (1,0,0,0:vw4); (1,1,0,0:vw4); (1,2,0,0:vw4); (1,3,0,0:vw4); (1,4,0,0:vw4); (1,5,0,0:vw4); (1,6,0,0:vw4); (1,7,0,0:vw4); (2,0,0,0:vw4); (2,1,0,0:vw4); (2,2,0,0:vw4); (2,3,0,0:vw4); (2,4,0,0:vw4); (2,5,0,0:vw4); (2,6,0,0:vw4); (2,7,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
/* (d1,vc1,d0,vc0)=(0,0,1,0) */
/* (d1,vc1,d0,vc0)=(0,0,2,0) */
/* (d1,vc1,d0,vc0)=(0,0,3,0) */
/* (d1,vc1,d0,vc0)=(0,0,4,0) */
/* (d1,vc1,d0,vc0)=(0,0,5,0) */
/* (d1,vc1,d0,vc0)=(0,0,6,0) */
/* (d1,vc1,d0,vc0)=(0,0,7,0) */
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
/* (d1,vc1,d0,vc0)=(1,0,1,0) */
/* (d1,vc1,d0,vc0)=(1,0,2,0) */
/* (d1,vc1,d0,vc0)=(1,0,3,0) */
/* (d1,vc1,d0,vc0)=(1,0,4,0) */
/* (d1,vc1,d0,vc0)=(1,0,5,0) */
/* (d1,vc1,d0,vc0)=(1,0,6,0) */
/* (d1,vc1,d0,vc0)=(1,0,7,0) */
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
/* (d1,vc1,d0,vc0)=(2,0,1,0) */
/* (d1,vc1,d0,vc0)=(2,0,2,0) */
/* (d1,vc1,d0,vc0)=(2,0,3,0) */
/* (d1,vc1,d0,vc0)=(2,0,4,0) */
/* (d1,vc1,d0,vc0)=(2,0,5,0) */
/* (d1,vc1,d0,vc0)=(2,0,6,0) */
/* (d1,vc1,d0,vc0)=(2,0,7,0) */
v_add_lshl_u32 v9, v5, v1, 1                       // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=1, coord0Vgpr=1 (multiple bpe)

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 1, 0, 0), (0, 2, 0, 0), (0, 3, 0, 0), (0, 4, 0, 0), (0, 5, 0, 0), (0, 6, 0, 0), (0, 7, 0, 0), (1, 0, 0, 0), (1, 1, 0, 0), (1, 2, 0, 0), (1, 3, 0, 0), (1, 4, 0, 0), (1, 5, 0, 0), (1, 6, 0, 0), (1, 7, 0, 0), (2, 0, 0, 0), (2, 1, 0, 0), (2, 2, 0, 0), (2, 3, 0, 0), (2, 4, 0, 0), (2, 5, 0, 0), (2, 6, 0, 0), (2, 7, 0, 0)] */
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+16:vgprValuC+16+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+18:vgprValuC+18+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+20:vgprValuC+20+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+22:vgprValuC+22+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+24:vgprValuC+24+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+24:vgprValuC+24+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+26:vgprValuC+26+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+26:vgprValuC+26+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+36:vgprValuC+36+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+36:vgprValuC+36+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+38:vgprValuC+38+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+38:vgprValuC+38+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+40:vgprValuC+40+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+40:vgprValuC+40+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+42:vgprValuC+42+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+42:vgprValuC+42+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+44:vgprValuC+44+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+44:vgprValuC+44+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+46:vgprValuC+46+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+46:vgprValuC+46+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+48:vgprValuC+48+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+48:vgprValuC+48+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+50:vgprValuC+50+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+50:vgprValuC+50+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+52:vgprValuC+52+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+52:vgprValuC+52+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+54:vgprValuC+54+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+54:vgprValuC+54+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+56:vgprValuC+56+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+56:vgprValuC+56+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+58:vgprValuC+58+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+58:vgprValuC+58+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+60:vgprValuC+60+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+60:vgprValuC+60+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+62:vgprValuC+62+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+62:vgprValuC+62+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+64:vgprValuC+64+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+64:vgprValuC+64+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+66:vgprValuC+66+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+66:vgprValuC+66+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+68:vgprValuC+68+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+68:vgprValuC+68+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+70:vgprValuC+70+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+70:vgprValuC+70+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+72:vgprValuC+72+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+72:vgprValuC+72+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+74:vgprValuC+74+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+74:vgprValuC+74+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+76:vgprValuC+76+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+76:vgprValuC+76+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+78:vgprValuC+78+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+78:vgprValuC+78+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+80:vgprValuC+80+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+80:vgprValuC+80+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+82:vgprValuC+82+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+82:vgprValuC+82+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+84:vgprValuC+84+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+84:vgprValuC+84+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+86:vgprValuC+86+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+86:vgprValuC+86+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+88:vgprValuC+88+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+88:vgprValuC+88+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+90:vgprValuC+90+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+90:vgprValuC+90+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+92:vgprValuC+92+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+92:vgprValuC+92+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+94:vgprValuC+94+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+94:vgprValuC+94+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+96:vgprValuC+96+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+96:vgprValuC+96+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+98:vgprValuC+98+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+98:vgprValuC+98+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+100:vgprValuC+100+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+100:vgprValuC+100+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+102:vgprValuC+102+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+102:vgprValuC+102+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+104:vgprValuC+104+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+104:vgprValuC+104+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+106:vgprValuC+106+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+106:vgprValuC+106+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+108:vgprValuC+108+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+108:vgprValuC+108+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+110:vgprValuC+110+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+110:vgprValuC+110+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16

/* 16bit dwordx4 UseSubtileImpl: compute ds_permute partner-lane address */
v_and_b32 v10, 63, v[vgprSerial]                   // lane_id & (WS-1)
v_and_b32 v14, 63, v[vgprSerial]                   // copy of lane_id
s_nop 0 // hazscan: valu-permlane
v_permlane32_swap_b32 v10, v10                     // lane XOR 32 swap
s_nop 0                                            // delay after v_permlane32_swap
s_nop 0 // hazscan: valu-permlane
v_permlane16_swap_b32 v10, v10                     // lane XOR 16 swap
s_mov_b32 s62, 0x0000ffff                          // select lanes 0-15, 32-47
s_mov_b32 s63, 0xffff0000
v_cndmask_b32 v10, v10, v14, s[62:63]              // restore original lane_id for selected lanes
v_lshlrev_b32 v14, 2, v10                          // partner_lane * 4 = ds_permute byte addr

/* 16bit dwordx4: pre-compute lane_group*8 row-byte correction */
v_and_b32 v15, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v15, 4, v15                          // lane_group = lane_id >> 4
v_lshlrev_b32 v15, 3, v15                          // vgprLaneGroupDelta = lane_group * 8
s_cmpk_gt_u32 s[sgprSubtileNGuard], 0              // quick-exit: clamped > 0? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end        // quick-exit: N OOB at blockIdxN=0, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N0_end     // quick-exit: M OOB at blockIdxM=0, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // paired store: both M-blocks valid? (MGuard > 1)
s_cbranch_scc0 label_subtile_scalar_fallback       // only d0=0 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=0 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]
v_cvt_pk_bf16_f32 v10, v[vgprValuC+16], v[vgprValuC+17] // sba=0 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+18], v[vgprValuC+19] // sba=0 tt0=0[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+20], v[vgprValuC+21] // sba=1 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+22], v[vgprValuC+23] // sba=1 tt0=0[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
v_mov_b32 v4, v10 // preserve original output lane
v_mov_b32 v5, v11 // preserve original output lane
v_mov_b32 v6, v12 // preserve original output lane
v_mov_b32 v7, v13 // preserve original output lane
v_permlane32_swap_b32 v10, v10
v_permlane32_swap_b32 v11, v11
v_permlane32_swap_b32 v12, v12
v_permlane32_swap_b32 v13, v13
v_permlane16_swap_b32 v10, v10
v_permlane16_swap_b32 v11, v11
v_permlane16_swap_b32 v12, v12
v_permlane16_swap_b32 v13, v13
s_mov_b32 s62, 0x0000ffff
s_mov_b32 s63, 0xffff0000
v_cndmask_b32 v10, v10, v4, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v11, v11, v5, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v12, v12, v6, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v13, v13, v7, s[62:63] // restore lane groups zero/two
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // SubtileMGuard > 2? (block fully interior)
s_cbranch_scc1 label_align8_m_done                 // interior M block -> mask stays -1
s_lshl_b32 s14, s8, 1                              // validM_wave * 2
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done                 // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full                 // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full:
label_align8_n_done:
// register-only permutation: no LDS completion wait

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // 16bit paired dwordx4 store tt0=0,1
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired                // skip scalar fallback
label_subtile_scalar_fallback:  /// scalar fallback for d0=0 when d0=1 is OOB
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]
v_accvgpr_read_b32 v[vgprValuC+24], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+25], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+26], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+27], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+28], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+29], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+30], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+31], acc15          // copy acc to vreg[15]
v_accvgpr_read_b32 v[vgprValuC+32], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+33], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+34], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+35], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+36], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+37], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+38], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+39], acc23          // copy acc to vreg[23]
v_accvgpr_read_b32 v[vgprValuC+40], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+41], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+42], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+43], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+44], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+45], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+46], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+47], acc31          // copy acc to vreg[31]
v_accvgpr_read_b32 v[vgprValuC+48], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+49], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+50], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+51], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+52], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+53], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+54], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+55], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+56], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+57], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+58], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+59], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+60], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+61], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+62], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+63], acc47          // copy acc to vreg[47]
v_accvgpr_read_b32 v[vgprValuC+64], acc48          // copy acc to vreg[48]
v_accvgpr_read_b32 v[vgprValuC+65], acc49          // copy acc to vreg[49]
v_accvgpr_read_b32 v[vgprValuC+66], acc50          // copy acc to vreg[50]
v_accvgpr_read_b32 v[vgprValuC+67], acc51          // copy acc to vreg[51]
v_accvgpr_read_b32 v[vgprValuC+68], acc52          // copy acc to vreg[52]
v_accvgpr_read_b32 v[vgprValuC+69], acc53          // copy acc to vreg[53]
v_accvgpr_read_b32 v[vgprValuC+70], acc54          // copy acc to vreg[54]
v_accvgpr_read_b32 v[vgprValuC+71], acc55          // copy acc to vreg[55]
v_accvgpr_read_b32 v[vgprValuC+72], acc56          // copy acc to vreg[56]
v_accvgpr_read_b32 v[vgprValuC+73], acc57          // copy acc to vreg[57]
v_accvgpr_read_b32 v[vgprValuC+74], acc58          // copy acc to vreg[58]
v_accvgpr_read_b32 v[vgprValuC+75], acc59          // copy acc to vreg[59]
v_accvgpr_read_b32 v[vgprValuC+76], acc60          // copy acc to vreg[60]
v_accvgpr_read_b32 v[vgprValuC+77], acc61          // copy acc to vreg[61]
v_accvgpr_read_b32 v[vgprValuC+78], acc62          // copy acc to vreg[62]
v_accvgpr_read_b32 v[vgprValuC+79], acc63          // copy acc to vreg[63]
v_accvgpr_read_b32 v[vgprValuC+80], acc64          // copy acc to vreg[64]
v_accvgpr_read_b32 v[vgprValuC+81], acc65          // copy acc to vreg[65]
v_accvgpr_read_b32 v[vgprValuC+82], acc66          // copy acc to vreg[66]
v_accvgpr_read_b32 v[vgprValuC+83], acc67          // copy acc to vreg[67]
v_accvgpr_read_b32 v[vgprValuC+84], acc68          // copy acc to vreg[68]
v_accvgpr_read_b32 v[vgprValuC+85], acc69          // copy acc to vreg[69]
v_accvgpr_read_b32 v[vgprValuC+86], acc70          // copy acc to vreg[70]
v_accvgpr_read_b32 v[vgprValuC+87], acc71          // copy acc to vreg[71]
v_accvgpr_read_b32 v[vgprValuC+88], acc72          // copy acc to vreg[72]
v_accvgpr_read_b32 v[vgprValuC+89], acc73          // copy acc to vreg[73]
v_accvgpr_read_b32 v[vgprValuC+90], acc74          // copy acc to vreg[74]
v_accvgpr_read_b32 v[vgprValuC+91], acc75          // copy acc to vreg[75]
v_accvgpr_read_b32 v[vgprValuC+92], acc76          // copy acc to vreg[76]
v_accvgpr_read_b32 v[vgprValuC+93], acc77          // copy acc to vreg[77]
v_accvgpr_read_b32 v[vgprValuC+94], acc78          // copy acc to vreg[78]
v_accvgpr_read_b32 v[vgprValuC+95], acc79          // copy acc to vreg[79]
v_accvgpr_read_b32 v[vgprValuC+96], acc80          // copy acc to vreg[80]
v_accvgpr_read_b32 v[vgprValuC+97], acc81          // copy acc to vreg[81]
v_accvgpr_read_b32 v[vgprValuC+98], acc82          // copy acc to vreg[82]
v_accvgpr_read_b32 v[vgprValuC+99], acc83          // copy acc to vreg[83]
v_accvgpr_read_b32 v[vgprValuC+100], acc84         // copy acc to vreg[84]
v_accvgpr_read_b32 v[vgprValuC+101], acc85         // copy acc to vreg[85]
v_accvgpr_read_b32 v[vgprValuC+102], acc86         // copy acc to vreg[86]
v_accvgpr_read_b32 v[vgprValuC+103], acc87         // copy acc to vreg[87]
v_accvgpr_read_b32 v[vgprValuC+104], acc88         // copy acc to vreg[88]
v_accvgpr_read_b32 v[vgprValuC+105], acc89         // copy acc to vreg[89]
v_accvgpr_read_b32 v[vgprValuC+106], acc90         // copy acc to vreg[90]
v_accvgpr_read_b32 v[vgprValuC+107], acc91         // copy acc to vreg[91]
v_accvgpr_read_b32 v[vgprValuC+108], acc92         // copy acc to vreg[92]
v_accvgpr_read_b32 v[vgprValuC+109], acc93         // copy acc to vreg[93]
v_accvgpr_read_b32 v[vgprValuC+110], acc94         // copy acc to vreg[94]
v_accvgpr_read_b32 v[vgprValuC+111], acc95         // copy acc to vreg[95]

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s12, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s12                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s12, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s12                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s12, 128                                 // waveN_stride_bpe=128
v_mul_lo_u32 v13, v13, s12                         // waveId1 * 128
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 128 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+16], v[vgprValuC+17] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+18], v[vgprValuC+19] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_1               // interior M block -> mask stays -1
s_lshl_b32 s14, s8, 2                              // validM_wave * 4
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_1:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_1               // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_1               // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_1:
label_align8_n_done_1:
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired:  /// after paired/fallback store tt0=1
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // quick-exit: numValidMBlocks > 2? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N0_end     // quick-exit: M OOB at blockIdxM=2, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // paired store: both M-blocks valid? (MGuard > 3)
s_cbranch_scc0 label_subtile_scalar_fallback_1     // only d0=2 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=2 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_accvgpr_read_b32 v[vgprValuC+24], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+25], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+26], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+27], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+28], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+29], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+30], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+31], acc15          // copy acc to vreg[15]
v_cvt_pk_bf16_f32 v10, v[vgprValuC+24], v[vgprValuC+25] // sba=0 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+26], v[vgprValuC+27] // sba=0 tt0=2[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+28], v[vgprValuC+29] // sba=1 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+30], v[vgprValuC+31] // sba=1 tt0=2[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
v_mov_b32 v4, v10 // preserve original output lane
v_mov_b32 v5, v11 // preserve original output lane
v_mov_b32 v6, v12 // preserve original output lane
v_mov_b32 v7, v13 // preserve original output lane
v_permlane32_swap_b32 v10, v10
v_permlane32_swap_b32 v11, v11
v_permlane32_swap_b32 v12, v12
v_permlane32_swap_b32 v13, v13
v_permlane16_swap_b32 v10, v10
v_permlane16_swap_b32 v11, v11
v_permlane16_swap_b32 v12, v12
v_permlane16_swap_b32 v13, v13
s_mov_b32 s62, 0x0000ffff
s_mov_b32 s63, 0xffff0000
v_cndmask_b32 v10, v10, v4, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v11, v11, v5, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v12, v12, v6, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v13, v13, v7, s[62:63] // restore lane groups zero/two
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // SubtileMGuard > 4? (block fully interior)
s_cbranch_scc1 label_align8_m_done_2               // interior M block -> mask stays -1
s_sub_u32 s14, s8, 32                              // validRows = validM_wave - 32
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 1                             // validRows * 2
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_2:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_2               // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_2               // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_2:
label_align8_n_done_2:
// register-only permutation: no LDS completion wait

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 sc1 // 16bit paired dwordx4 store tt0=2,3
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_1              // skip scalar fallback
label_subtile_scalar_fallback_1:  /// scalar fallback for d0=2 when d0=3 is OOB
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]
v_accvgpr_read_b32 v[vgprValuC+24], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+25], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+26], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+27], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+28], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+29], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+30], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+31], acc15          // copy acc to vreg[15]
v_accvgpr_read_b32 v[vgprValuC+32], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+33], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+34], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+35], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+36], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+37], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+38], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+39], acc23          // copy acc to vreg[23]
v_accvgpr_read_b32 v[vgprValuC+40], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+41], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+42], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+43], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+44], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+45], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+46], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+47], acc31          // copy acc to vreg[31]
v_accvgpr_read_b32 v[vgprValuC+48], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+49], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+50], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+51], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+52], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+53], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+54], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+55], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+56], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+57], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+58], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+59], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+60], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+61], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+62], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+63], acc47          // copy acc to vreg[47]
v_accvgpr_read_b32 v[vgprValuC+64], acc48          // copy acc to vreg[48]
v_accvgpr_read_b32 v[vgprValuC+65], acc49          // copy acc to vreg[49]
v_accvgpr_read_b32 v[vgprValuC+66], acc50          // copy acc to vreg[50]
v_accvgpr_read_b32 v[vgprValuC+67], acc51          // copy acc to vreg[51]
v_accvgpr_read_b32 v[vgprValuC+68], acc52          // copy acc to vreg[52]
v_accvgpr_read_b32 v[vgprValuC+69], acc53          // copy acc to vreg[53]
v_accvgpr_read_b32 v[vgprValuC+70], acc54          // copy acc to vreg[54]
v_accvgpr_read_b32 v[vgprValuC+71], acc55          // copy acc to vreg[55]
v_accvgpr_read_b32 v[vgprValuC+72], acc56          // copy acc to vreg[56]
v_accvgpr_read_b32 v[vgprValuC+73], acc57          // copy acc to vreg[57]
v_accvgpr_read_b32 v[vgprValuC+74], acc58          // copy acc to vreg[58]
v_accvgpr_read_b32 v[vgprValuC+75], acc59          // copy acc to vreg[59]
v_accvgpr_read_b32 v[vgprValuC+76], acc60          // copy acc to vreg[60]
v_accvgpr_read_b32 v[vgprValuC+77], acc61          // copy acc to vreg[61]
v_accvgpr_read_b32 v[vgprValuC+78], acc62          // copy acc to vreg[62]
v_accvgpr_read_b32 v[vgprValuC+79], acc63          // copy acc to vreg[63]
v_accvgpr_read_b32 v[vgprValuC+80], acc64          // copy acc to vreg[64]
v_accvgpr_read_b32 v[vgprValuC+81], acc65          // copy acc to vreg[65]
v_accvgpr_read_b32 v[vgprValuC+82], acc66          // copy acc to vreg[66]
v_accvgpr_read_b32 v[vgprValuC+83], acc67          // copy acc to vreg[67]
v_accvgpr_read_b32 v[vgprValuC+84], acc68          // copy acc to vreg[68]
v_accvgpr_read_b32 v[vgprValuC+85], acc69          // copy acc to vreg[69]
v_accvgpr_read_b32 v[vgprValuC+86], acc70          // copy acc to vreg[70]
v_accvgpr_read_b32 v[vgprValuC+87], acc71          // copy acc to vreg[71]
v_accvgpr_read_b32 v[vgprValuC+88], acc72          // copy acc to vreg[72]
v_accvgpr_read_b32 v[vgprValuC+89], acc73          // copy acc to vreg[73]
v_accvgpr_read_b32 v[vgprValuC+90], acc74          // copy acc to vreg[74]
v_accvgpr_read_b32 v[vgprValuC+91], acc75          // copy acc to vreg[75]
v_accvgpr_read_b32 v[vgprValuC+92], acc76          // copy acc to vreg[76]
v_accvgpr_read_b32 v[vgprValuC+93], acc77          // copy acc to vreg[77]
v_accvgpr_read_b32 v[vgprValuC+94], acc78          // copy acc to vreg[78]
v_accvgpr_read_b32 v[vgprValuC+95], acc79          // copy acc to vreg[79]
v_accvgpr_read_b32 v[vgprValuC+96], acc80          // copy acc to vreg[80]
v_accvgpr_read_b32 v[vgprValuC+97], acc81          // copy acc to vreg[81]
v_accvgpr_read_b32 v[vgprValuC+98], acc82          // copy acc to vreg[82]
v_accvgpr_read_b32 v[vgprValuC+99], acc83          // copy acc to vreg[83]
v_accvgpr_read_b32 v[vgprValuC+100], acc84         // copy acc to vreg[84]
v_accvgpr_read_b32 v[vgprValuC+101], acc85         // copy acc to vreg[85]
v_accvgpr_read_b32 v[vgprValuC+102], acc86         // copy acc to vreg[86]
v_accvgpr_read_b32 v[vgprValuC+103], acc87         // copy acc to vreg[87]
v_accvgpr_read_b32 v[vgprValuC+104], acc88         // copy acc to vreg[88]
v_accvgpr_read_b32 v[vgprValuC+105], acc89         // copy acc to vreg[89]
v_accvgpr_read_b32 v[vgprValuC+106], acc90         // copy acc to vreg[90]
v_accvgpr_read_b32 v[vgprValuC+107], acc91         // copy acc to vreg[91]
v_accvgpr_read_b32 v[vgprValuC+108], acc92         // copy acc to vreg[92]
v_accvgpr_read_b32 v[vgprValuC+109], acc93         // copy acc to vreg[93]
v_accvgpr_read_b32 v[vgprValuC+110], acc94         // copy acc to vreg[94]
v_accvgpr_read_b32 v[vgprValuC+111], acc95         // copy acc to vreg[95]

/* bf16 orphan subtile tt0=2: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s12, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s12                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s12, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s12                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s12, 128                                 // waveN_stride_bpe=128
v_mul_lo_u32 v13, v13, s12                         // waveId1 * 128
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 128 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+24], v[vgprValuC+25] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+26], v[vgprValuC+27] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // SubtileMGuard > 3? (block fully interior)
s_cbranch_scc1 label_align8_m_done_3               // interior M block -> mask stays -1
s_sub_u32 s14, s8, 32                              // validRows = validM_wave - 32
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 2                             // validRows * 4
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_3:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_3               // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_3               // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_3:
label_align8_n_done_3:
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 sc1 // orphan tt0=2 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_1:  /// after paired/fallback store tt0=3
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // quick-exit: numValidMBlocks > 4? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N0_end     // quick-exit: M OOB at blockIdxM=4, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // paired store: both M-blocks valid? (MGuard > 5)
s_cbranch_scc0 label_subtile_scalar_fallback_2     // only d0=4 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=4 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_accvgpr_read_b32 v[vgprValuC+32], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+33], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+34], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+35], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+36], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+37], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+38], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+39], acc23          // copy acc to vreg[23]
v_cvt_pk_bf16_f32 v10, v[vgprValuC+32], v[vgprValuC+33] // sba=0 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+34], v[vgprValuC+35] // sba=0 tt0=4[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+36], v[vgprValuC+37] // sba=1 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+38], v[vgprValuC+39] // sba=1 tt0=4[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
v_mov_b32 v4, v10 // preserve original output lane
v_mov_b32 v5, v11 // preserve original output lane
v_mov_b32 v6, v12 // preserve original output lane
v_mov_b32 v7, v13 // preserve original output lane
v_permlane32_swap_b32 v10, v10
v_permlane32_swap_b32 v11, v11
v_permlane32_swap_b32 v12, v12
v_permlane32_swap_b32 v13, v13
v_permlane16_swap_b32 v10, v10
v_permlane16_swap_b32 v11, v11
v_permlane16_swap_b32 v12, v12
v_permlane16_swap_b32 v13, v13
s_mov_b32 s62, 0x0000ffff
s_mov_b32 s63, 0xffff0000
v_cndmask_b32 v10, v10, v4, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v11, v11, v5, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v12, v12, v6, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v13, v13, v7, s[62:63] // restore lane groups zero/two
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // SubtileMGuard > 6? (block fully interior)
s_cbranch_scc1 label_align8_m_done_4               // interior M block -> mask stays -1
s_sub_u32 s14, s8, 64                              // validRows = validM_wave - 64
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 1                             // validRows * 2
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_4:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_4               // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_4               // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_4:
label_align8_n_done_4:
// register-only permutation: no LDS completion wait

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 sc1 // 16bit paired dwordx4 store tt0=4,5
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_2              // skip scalar fallback
label_subtile_scalar_fallback_2:  /// scalar fallback for d0=4 when d0=5 is OOB
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]
v_accvgpr_read_b32 v[vgprValuC+24], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+25], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+26], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+27], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+28], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+29], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+30], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+31], acc15          // copy acc to vreg[15]
v_accvgpr_read_b32 v[vgprValuC+32], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+33], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+34], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+35], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+36], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+37], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+38], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+39], acc23          // copy acc to vreg[23]
v_accvgpr_read_b32 v[vgprValuC+40], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+41], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+42], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+43], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+44], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+45], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+46], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+47], acc31          // copy acc to vreg[31]
v_accvgpr_read_b32 v[vgprValuC+48], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+49], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+50], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+51], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+52], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+53], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+54], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+55], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+56], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+57], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+58], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+59], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+60], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+61], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+62], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+63], acc47          // copy acc to vreg[47]
v_accvgpr_read_b32 v[vgprValuC+64], acc48          // copy acc to vreg[48]
v_accvgpr_read_b32 v[vgprValuC+65], acc49          // copy acc to vreg[49]
v_accvgpr_read_b32 v[vgprValuC+66], acc50          // copy acc to vreg[50]
v_accvgpr_read_b32 v[vgprValuC+67], acc51          // copy acc to vreg[51]
v_accvgpr_read_b32 v[vgprValuC+68], acc52          // copy acc to vreg[52]
v_accvgpr_read_b32 v[vgprValuC+69], acc53          // copy acc to vreg[53]
v_accvgpr_read_b32 v[vgprValuC+70], acc54          // copy acc to vreg[54]
v_accvgpr_read_b32 v[vgprValuC+71], acc55          // copy acc to vreg[55]
v_accvgpr_read_b32 v[vgprValuC+72], acc56          // copy acc to vreg[56]
v_accvgpr_read_b32 v[vgprValuC+73], acc57          // copy acc to vreg[57]
v_accvgpr_read_b32 v[vgprValuC+74], acc58          // copy acc to vreg[58]
v_accvgpr_read_b32 v[vgprValuC+75], acc59          // copy acc to vreg[59]
v_accvgpr_read_b32 v[vgprValuC+76], acc60          // copy acc to vreg[60]
v_accvgpr_read_b32 v[vgprValuC+77], acc61          // copy acc to vreg[61]
v_accvgpr_read_b32 v[vgprValuC+78], acc62          // copy acc to vreg[62]
v_accvgpr_read_b32 v[vgprValuC+79], acc63          // copy acc to vreg[63]
v_accvgpr_read_b32 v[vgprValuC+80], acc64          // copy acc to vreg[64]
v_accvgpr_read_b32 v[vgprValuC+81], acc65          // copy acc to vreg[65]
v_accvgpr_read_b32 v[vgprValuC+82], acc66          // copy acc to vreg[66]
v_accvgpr_read_b32 v[vgprValuC+83], acc67          // copy acc to vreg[67]
v_accvgpr_read_b32 v[vgprValuC+84], acc68          // copy acc to vreg[68]
v_accvgpr_read_b32 v[vgprValuC+85], acc69          // copy acc to vreg[69]
v_accvgpr_read_b32 v[vgprValuC+86], acc70          // copy acc to vreg[70]
v_accvgpr_read_b32 v[vgprValuC+87], acc71          // copy acc to vreg[71]
v_accvgpr_read_b32 v[vgprValuC+88], acc72          // copy acc to vreg[72]
v_accvgpr_read_b32 v[vgprValuC+89], acc73          // copy acc to vreg[73]
v_accvgpr_read_b32 v[vgprValuC+90], acc74          // copy acc to vreg[74]
v_accvgpr_read_b32 v[vgprValuC+91], acc75          // copy acc to vreg[75]
v_accvgpr_read_b32 v[vgprValuC+92], acc76          // copy acc to vreg[76]
v_accvgpr_read_b32 v[vgprValuC+93], acc77          // copy acc to vreg[77]
v_accvgpr_read_b32 v[vgprValuC+94], acc78          // copy acc to vreg[78]
v_accvgpr_read_b32 v[vgprValuC+95], acc79          // copy acc to vreg[79]
v_accvgpr_read_b32 v[vgprValuC+96], acc80          // copy acc to vreg[80]
v_accvgpr_read_b32 v[vgprValuC+97], acc81          // copy acc to vreg[81]
v_accvgpr_read_b32 v[vgprValuC+98], acc82          // copy acc to vreg[82]
v_accvgpr_read_b32 v[vgprValuC+99], acc83          // copy acc to vreg[83]
v_accvgpr_read_b32 v[vgprValuC+100], acc84         // copy acc to vreg[84]
v_accvgpr_read_b32 v[vgprValuC+101], acc85         // copy acc to vreg[85]
v_accvgpr_read_b32 v[vgprValuC+102], acc86         // copy acc to vreg[86]
v_accvgpr_read_b32 v[vgprValuC+103], acc87         // copy acc to vreg[87]
v_accvgpr_read_b32 v[vgprValuC+104], acc88         // copy acc to vreg[88]
v_accvgpr_read_b32 v[vgprValuC+105], acc89         // copy acc to vreg[89]
v_accvgpr_read_b32 v[vgprValuC+106], acc90         // copy acc to vreg[90]
v_accvgpr_read_b32 v[vgprValuC+107], acc91         // copy acc to vreg[91]
v_accvgpr_read_b32 v[vgprValuC+108], acc92         // copy acc to vreg[92]
v_accvgpr_read_b32 v[vgprValuC+109], acc93         // copy acc to vreg[93]
v_accvgpr_read_b32 v[vgprValuC+110], acc94         // copy acc to vreg[94]
v_accvgpr_read_b32 v[vgprValuC+111], acc95         // copy acc to vreg[95]

/* bf16 orphan subtile tt0=4: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s12, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s12                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s12, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s12                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s12, 128                                 // waveN_stride_bpe=128
v_mul_lo_u32 v13, v13, s12                         // waveId1 * 128
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 128 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+32], v[vgprValuC+33] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+34], v[vgprValuC+35] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // SubtileMGuard > 5? (block fully interior)
s_cbranch_scc1 label_align8_m_done_5               // interior M block -> mask stays -1
s_sub_u32 s14, s8, 64                              // validRows = validM_wave - 64
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 2                             // validRows * 4
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_5:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_5               // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_5               // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_5:
label_align8_n_done_5:
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 sc1 // orphan tt0=4 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_2:  /// after paired/fallback store tt0=5
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // quick-exit: numValidMBlocks > 6? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N0_end     // quick-exit: M OOB at blockIdxM=6, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // paired store: both M-blocks valid? (MGuard > 7)
s_cbranch_scc0 label_subtile_scalar_fallback_3     // only d0=6 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=6 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_accvgpr_read_b32 v[vgprValuC+40], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+41], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+42], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+43], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+44], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+45], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+46], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+47], acc31          // copy acc to vreg[31]
v_cvt_pk_bf16_f32 v10, v[vgprValuC+40], v[vgprValuC+41] // sba=0 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+42], v[vgprValuC+43] // sba=0 tt0=6[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+44], v[vgprValuC+45] // sba=1 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+46], v[vgprValuC+47] // sba=1 tt0=6[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
v_mov_b32 v4, v10 // preserve original output lane
v_mov_b32 v5, v11 // preserve original output lane
v_mov_b32 v6, v12 // preserve original output lane
v_mov_b32 v7, v13 // preserve original output lane
v_permlane32_swap_b32 v10, v10
v_permlane32_swap_b32 v11, v11
v_permlane32_swap_b32 v12, v12
v_permlane32_swap_b32 v13, v13
v_permlane16_swap_b32 v10, v10
v_permlane16_swap_b32 v11, v11
v_permlane16_swap_b32 v12, v12
v_permlane16_swap_b32 v13, v13
s_mov_b32 s62, 0x0000ffff
s_mov_b32 s63, 0xffff0000
v_cndmask_b32 v10, v10, v4, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v11, v11, v5, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v12, v12, v6, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v13, v13, v7, s[62:63] // restore lane groups zero/two
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 8              // SubtileMGuard > 8? (block fully interior)
s_cbranch_scc1 label_align8_m_done_6               // interior M block -> mask stays -1
s_sub_u32 s14, s8, 96                              // validRows = validM_wave - 96
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 1                             // validRows * 2
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_6:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_6               // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_6               // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_6:
label_align8_n_done_6:
// register-only permutation: no LDS completion wait

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 sc1 // 16bit paired dwordx4 store tt0=6,7
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_3              // skip scalar fallback
label_subtile_scalar_fallback_3:  /// scalar fallback for d0=6 when d0=7 is OOB
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]
v_accvgpr_read_b32 v[vgprValuC+24], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+25], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+26], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+27], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+28], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+29], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+30], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+31], acc15          // copy acc to vreg[15]
v_accvgpr_read_b32 v[vgprValuC+32], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+33], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+34], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+35], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+36], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+37], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+38], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+39], acc23          // copy acc to vreg[23]
v_accvgpr_read_b32 v[vgprValuC+40], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+41], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+42], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+43], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+44], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+45], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+46], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+47], acc31          // copy acc to vreg[31]
v_accvgpr_read_b32 v[vgprValuC+48], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+49], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+50], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+51], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+52], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+53], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+54], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+55], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+56], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+57], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+58], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+59], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+60], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+61], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+62], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+63], acc47          // copy acc to vreg[47]
v_accvgpr_read_b32 v[vgprValuC+64], acc48          // copy acc to vreg[48]
v_accvgpr_read_b32 v[vgprValuC+65], acc49          // copy acc to vreg[49]
v_accvgpr_read_b32 v[vgprValuC+66], acc50          // copy acc to vreg[50]
v_accvgpr_read_b32 v[vgprValuC+67], acc51          // copy acc to vreg[51]
v_accvgpr_read_b32 v[vgprValuC+68], acc52          // copy acc to vreg[52]
v_accvgpr_read_b32 v[vgprValuC+69], acc53          // copy acc to vreg[53]
v_accvgpr_read_b32 v[vgprValuC+70], acc54          // copy acc to vreg[54]
v_accvgpr_read_b32 v[vgprValuC+71], acc55          // copy acc to vreg[55]
v_accvgpr_read_b32 v[vgprValuC+72], acc56          // copy acc to vreg[56]
v_accvgpr_read_b32 v[vgprValuC+73], acc57          // copy acc to vreg[57]
v_accvgpr_read_b32 v[vgprValuC+74], acc58          // copy acc to vreg[58]
v_accvgpr_read_b32 v[vgprValuC+75], acc59          // copy acc to vreg[59]
v_accvgpr_read_b32 v[vgprValuC+76], acc60          // copy acc to vreg[60]
v_accvgpr_read_b32 v[vgprValuC+77], acc61          // copy acc to vreg[61]
v_accvgpr_read_b32 v[vgprValuC+78], acc62          // copy acc to vreg[62]
v_accvgpr_read_b32 v[vgprValuC+79], acc63          // copy acc to vreg[63]
v_accvgpr_read_b32 v[vgprValuC+80], acc64          // copy acc to vreg[64]
v_accvgpr_read_b32 v[vgprValuC+81], acc65          // copy acc to vreg[65]
v_accvgpr_read_b32 v[vgprValuC+82], acc66          // copy acc to vreg[66]
v_accvgpr_read_b32 v[vgprValuC+83], acc67          // copy acc to vreg[67]
v_accvgpr_read_b32 v[vgprValuC+84], acc68          // copy acc to vreg[68]
v_accvgpr_read_b32 v[vgprValuC+85], acc69          // copy acc to vreg[69]
v_accvgpr_read_b32 v[vgprValuC+86], acc70          // copy acc to vreg[70]
v_accvgpr_read_b32 v[vgprValuC+87], acc71          // copy acc to vreg[71]
v_accvgpr_read_b32 v[vgprValuC+88], acc72          // copy acc to vreg[72]
v_accvgpr_read_b32 v[vgprValuC+89], acc73          // copy acc to vreg[73]
v_accvgpr_read_b32 v[vgprValuC+90], acc74          // copy acc to vreg[74]
v_accvgpr_read_b32 v[vgprValuC+91], acc75          // copy acc to vreg[75]
v_accvgpr_read_b32 v[vgprValuC+92], acc76          // copy acc to vreg[76]
v_accvgpr_read_b32 v[vgprValuC+93], acc77          // copy acc to vreg[77]
v_accvgpr_read_b32 v[vgprValuC+94], acc78          // copy acc to vreg[78]
v_accvgpr_read_b32 v[vgprValuC+95], acc79          // copy acc to vreg[79]
v_accvgpr_read_b32 v[vgprValuC+96], acc80          // copy acc to vreg[80]
v_accvgpr_read_b32 v[vgprValuC+97], acc81          // copy acc to vreg[81]
v_accvgpr_read_b32 v[vgprValuC+98], acc82          // copy acc to vreg[82]
v_accvgpr_read_b32 v[vgprValuC+99], acc83          // copy acc to vreg[83]
v_accvgpr_read_b32 v[vgprValuC+100], acc84         // copy acc to vreg[84]
v_accvgpr_read_b32 v[vgprValuC+101], acc85         // copy acc to vreg[85]
v_accvgpr_read_b32 v[vgprValuC+102], acc86         // copy acc to vreg[86]
v_accvgpr_read_b32 v[vgprValuC+103], acc87         // copy acc to vreg[87]
v_accvgpr_read_b32 v[vgprValuC+104], acc88         // copy acc to vreg[88]
v_accvgpr_read_b32 v[vgprValuC+105], acc89         // copy acc to vreg[89]
v_accvgpr_read_b32 v[vgprValuC+106], acc90         // copy acc to vreg[90]
v_accvgpr_read_b32 v[vgprValuC+107], acc91         // copy acc to vreg[91]
v_accvgpr_read_b32 v[vgprValuC+108], acc92         // copy acc to vreg[92]
v_accvgpr_read_b32 v[vgprValuC+109], acc93         // copy acc to vreg[93]
v_accvgpr_read_b32 v[vgprValuC+110], acc94         // copy acc to vreg[94]
v_accvgpr_read_b32 v[vgprValuC+111], acc95         // copy acc to vreg[95]

/* bf16 orphan subtile tt0=6: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s12, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s12                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s12, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s12                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s12, 128                                 // waveN_stride_bpe=128
v_mul_lo_u32 v13, v13, s12                         // waveId1 * 128
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 128 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+40], v[vgprValuC+41] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+42], v[vgprValuC+43] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // SubtileMGuard > 7? (block fully interior)
s_cbranch_scc1 label_align8_m_done_7               // interior M block -> mask stays -1
s_sub_u32 s14, s8, 96                              // validRows = validM_wave - 96
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 2                             // validRows * 4
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_7:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_7               // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_7               // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_7:
label_align8_n_done_7:
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 sc1 // orphan tt0=6 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_3:  /// after paired/fallback store tt0=7
label_subtile_skip_store_N0_end:  /// end of N group blockIdxN=0 (M cbranch target)
s_mul_i32 s12, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s12        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // quick-exit: clamped > 16? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end        // quick-exit: N OOB at blockIdxN=1, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N1_end     // quick-exit: M OOB at blockIdxM=0, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // paired store: both M-blocks valid? (MGuard > 1)
s_cbranch_scc0 label_subtile_scalar_fallback_4     // only d0=0 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=0 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_accvgpr_read_b32 v[vgprValuC+48], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+49], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+50], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+51], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+52], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+53], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+54], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+55], acc39          // copy acc to vreg[39]
v_cvt_pk_bf16_f32 v10, v[vgprValuC+48], v[vgprValuC+49] // sba=0 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+50], v[vgprValuC+51] // sba=0 tt0=0[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+52], v[vgprValuC+53] // sba=1 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+54], v[vgprValuC+55] // sba=1 tt0=0[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
v_mov_b32 v4, v10 // preserve original output lane
v_mov_b32 v5, v11 // preserve original output lane
v_mov_b32 v6, v12 // preserve original output lane
v_mov_b32 v7, v13 // preserve original output lane
v_permlane32_swap_b32 v10, v10
v_permlane32_swap_b32 v11, v11
v_permlane32_swap_b32 v12, v12
v_permlane32_swap_b32 v13, v13
v_permlane16_swap_b32 v10, v10
v_permlane16_swap_b32 v11, v11
v_permlane16_swap_b32 v12, v12
v_permlane16_swap_b32 v13, v13
s_mov_b32 s62, 0x0000ffff
s_mov_b32 s63, 0xffff0000
v_cndmask_b32 v10, v10, v4, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v11, v11, v5, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v12, v12, v6, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v13, v13, v7, s[62:63] // restore lane groups zero/two
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // SubtileMGuard > 2? (block fully interior)
s_cbranch_scc1 label_align8_m_done_8               // interior M block -> mask stays -1
s_lshl_b32 s14, s8, 1                              // validM_wave * 2
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_8:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_8               // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_8               // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_8:
label_align8_n_done_8:
// register-only permutation: no LDS completion wait

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // 16bit paired dwordx4 store tt0=0,1
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_4              // skip scalar fallback
label_subtile_scalar_fallback_4:  /// scalar fallback for d0=0 when d0=1 is OOB
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]
v_accvgpr_read_b32 v[vgprValuC+24], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+25], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+26], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+27], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+28], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+29], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+30], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+31], acc15          // copy acc to vreg[15]
v_accvgpr_read_b32 v[vgprValuC+32], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+33], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+34], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+35], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+36], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+37], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+38], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+39], acc23          // copy acc to vreg[23]
v_accvgpr_read_b32 v[vgprValuC+40], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+41], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+42], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+43], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+44], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+45], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+46], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+47], acc31          // copy acc to vreg[31]
v_accvgpr_read_b32 v[vgprValuC+48], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+49], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+50], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+51], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+52], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+53], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+54], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+55], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+56], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+57], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+58], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+59], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+60], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+61], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+62], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+63], acc47          // copy acc to vreg[47]
v_accvgpr_read_b32 v[vgprValuC+64], acc48          // copy acc to vreg[48]
v_accvgpr_read_b32 v[vgprValuC+65], acc49          // copy acc to vreg[49]
v_accvgpr_read_b32 v[vgprValuC+66], acc50          // copy acc to vreg[50]
v_accvgpr_read_b32 v[vgprValuC+67], acc51          // copy acc to vreg[51]
v_accvgpr_read_b32 v[vgprValuC+68], acc52          // copy acc to vreg[52]
v_accvgpr_read_b32 v[vgprValuC+69], acc53          // copy acc to vreg[53]
v_accvgpr_read_b32 v[vgprValuC+70], acc54          // copy acc to vreg[54]
v_accvgpr_read_b32 v[vgprValuC+71], acc55          // copy acc to vreg[55]
v_accvgpr_read_b32 v[vgprValuC+72], acc56          // copy acc to vreg[56]
v_accvgpr_read_b32 v[vgprValuC+73], acc57          // copy acc to vreg[57]
v_accvgpr_read_b32 v[vgprValuC+74], acc58          // copy acc to vreg[58]
v_accvgpr_read_b32 v[vgprValuC+75], acc59          // copy acc to vreg[59]
v_accvgpr_read_b32 v[vgprValuC+76], acc60          // copy acc to vreg[60]
v_accvgpr_read_b32 v[vgprValuC+77], acc61          // copy acc to vreg[61]
v_accvgpr_read_b32 v[vgprValuC+78], acc62          // copy acc to vreg[62]
v_accvgpr_read_b32 v[vgprValuC+79], acc63          // copy acc to vreg[63]
v_accvgpr_read_b32 v[vgprValuC+80], acc64          // copy acc to vreg[64]
v_accvgpr_read_b32 v[vgprValuC+81], acc65          // copy acc to vreg[65]
v_accvgpr_read_b32 v[vgprValuC+82], acc66          // copy acc to vreg[66]
v_accvgpr_read_b32 v[vgprValuC+83], acc67          // copy acc to vreg[67]
v_accvgpr_read_b32 v[vgprValuC+84], acc68          // copy acc to vreg[68]
v_accvgpr_read_b32 v[vgprValuC+85], acc69          // copy acc to vreg[69]
v_accvgpr_read_b32 v[vgprValuC+86], acc70          // copy acc to vreg[70]
v_accvgpr_read_b32 v[vgprValuC+87], acc71          // copy acc to vreg[71]
v_accvgpr_read_b32 v[vgprValuC+88], acc72          // copy acc to vreg[72]
v_accvgpr_read_b32 v[vgprValuC+89], acc73          // copy acc to vreg[73]
v_accvgpr_read_b32 v[vgprValuC+90], acc74          // copy acc to vreg[74]
v_accvgpr_read_b32 v[vgprValuC+91], acc75          // copy acc to vreg[75]
v_accvgpr_read_b32 v[vgprValuC+92], acc76          // copy acc to vreg[76]
v_accvgpr_read_b32 v[vgprValuC+93], acc77          // copy acc to vreg[77]
v_accvgpr_read_b32 v[vgprValuC+94], acc78          // copy acc to vreg[78]
v_accvgpr_read_b32 v[vgprValuC+95], acc79          // copy acc to vreg[79]
v_accvgpr_read_b32 v[vgprValuC+96], acc80          // copy acc to vreg[80]
v_accvgpr_read_b32 v[vgprValuC+97], acc81          // copy acc to vreg[81]
v_accvgpr_read_b32 v[vgprValuC+98], acc82          // copy acc to vreg[82]
v_accvgpr_read_b32 v[vgprValuC+99], acc83          // copy acc to vreg[83]
v_accvgpr_read_b32 v[vgprValuC+100], acc84         // copy acc to vreg[84]
v_accvgpr_read_b32 v[vgprValuC+101], acc85         // copy acc to vreg[85]
v_accvgpr_read_b32 v[vgprValuC+102], acc86         // copy acc to vreg[86]
v_accvgpr_read_b32 v[vgprValuC+103], acc87         // copy acc to vreg[87]
v_accvgpr_read_b32 v[vgprValuC+104], acc88         // copy acc to vreg[88]
v_accvgpr_read_b32 v[vgprValuC+105], acc89         // copy acc to vreg[89]
v_accvgpr_read_b32 v[vgprValuC+106], acc90         // copy acc to vreg[90]
v_accvgpr_read_b32 v[vgprValuC+107], acc91         // copy acc to vreg[91]
v_accvgpr_read_b32 v[vgprValuC+108], acc92         // copy acc to vreg[92]
v_accvgpr_read_b32 v[vgprValuC+109], acc93         // copy acc to vreg[93]
v_accvgpr_read_b32 v[vgprValuC+110], acc94         // copy acc to vreg[94]
v_accvgpr_read_b32 v[vgprValuC+111], acc95         // copy acc to vreg[95]

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s12, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s12                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s12, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s12                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s12, 128                                 // waveN_stride_bpe=128
v_mul_lo_u32 v13, v13, s12                         // waveId1 * 128
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 128 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+48], v[vgprValuC+49] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+50], v[vgprValuC+51] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_9               // interior M block -> mask stays -1
s_lshl_b32 s14, s8, 2                              // validM_wave * 4
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_9:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_9               // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_9               // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_9:
label_align8_n_done_9:
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_4:  /// after paired/fallback store tt0=1
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // quick-exit: numValidMBlocks > 2? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N1_end     // quick-exit: M OOB at blockIdxM=2, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // paired store: both M-blocks valid? (MGuard > 3)
s_cbranch_scc0 label_subtile_scalar_fallback_5     // only d0=2 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=2 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_accvgpr_read_b32 v[vgprValuC+56], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+57], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+58], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+59], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+60], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+61], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+62], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+63], acc47          // copy acc to vreg[47]
v_cvt_pk_bf16_f32 v10, v[vgprValuC+56], v[vgprValuC+57] // sba=0 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+58], v[vgprValuC+59] // sba=0 tt0=2[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+60], v[vgprValuC+61] // sba=1 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+62], v[vgprValuC+63] // sba=1 tt0=2[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
v_mov_b32 v4, v10 // preserve original output lane
v_mov_b32 v5, v11 // preserve original output lane
v_mov_b32 v6, v12 // preserve original output lane
v_mov_b32 v7, v13 // preserve original output lane
v_permlane32_swap_b32 v10, v10
v_permlane32_swap_b32 v11, v11
v_permlane32_swap_b32 v12, v12
v_permlane32_swap_b32 v13, v13
v_permlane16_swap_b32 v10, v10
v_permlane16_swap_b32 v11, v11
v_permlane16_swap_b32 v12, v12
v_permlane16_swap_b32 v13, v13
s_mov_b32 s62, 0x0000ffff
s_mov_b32 s63, 0xffff0000
v_cndmask_b32 v10, v10, v4, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v11, v11, v5, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v12, v12, v6, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v13, v13, v7, s[62:63] // restore lane groups zero/two
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // SubtileMGuard > 4? (block fully interior)
s_cbranch_scc1 label_align8_m_done_10              // interior M block -> mask stays -1
s_sub_u32 s14, s8, 32                              // validRows = validM_wave - 32
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 1                             // validRows * 2
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_10:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_10              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_10              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_10:
label_align8_n_done_10:
// register-only permutation: no LDS completion wait

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 sc1 // 16bit paired dwordx4 store tt0=2,3
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_5              // skip scalar fallback
label_subtile_scalar_fallback_5:  /// scalar fallback for d0=2 when d0=3 is OOB
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]
v_accvgpr_read_b32 v[vgprValuC+24], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+25], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+26], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+27], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+28], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+29], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+30], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+31], acc15          // copy acc to vreg[15]
v_accvgpr_read_b32 v[vgprValuC+32], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+33], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+34], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+35], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+36], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+37], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+38], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+39], acc23          // copy acc to vreg[23]
v_accvgpr_read_b32 v[vgprValuC+40], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+41], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+42], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+43], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+44], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+45], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+46], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+47], acc31          // copy acc to vreg[31]
v_accvgpr_read_b32 v[vgprValuC+48], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+49], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+50], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+51], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+52], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+53], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+54], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+55], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+56], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+57], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+58], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+59], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+60], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+61], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+62], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+63], acc47          // copy acc to vreg[47]
v_accvgpr_read_b32 v[vgprValuC+64], acc48          // copy acc to vreg[48]
v_accvgpr_read_b32 v[vgprValuC+65], acc49          // copy acc to vreg[49]
v_accvgpr_read_b32 v[vgprValuC+66], acc50          // copy acc to vreg[50]
v_accvgpr_read_b32 v[vgprValuC+67], acc51          // copy acc to vreg[51]
v_accvgpr_read_b32 v[vgprValuC+68], acc52          // copy acc to vreg[52]
v_accvgpr_read_b32 v[vgprValuC+69], acc53          // copy acc to vreg[53]
v_accvgpr_read_b32 v[vgprValuC+70], acc54          // copy acc to vreg[54]
v_accvgpr_read_b32 v[vgprValuC+71], acc55          // copy acc to vreg[55]
v_accvgpr_read_b32 v[vgprValuC+72], acc56          // copy acc to vreg[56]
v_accvgpr_read_b32 v[vgprValuC+73], acc57          // copy acc to vreg[57]
v_accvgpr_read_b32 v[vgprValuC+74], acc58          // copy acc to vreg[58]
v_accvgpr_read_b32 v[vgprValuC+75], acc59          // copy acc to vreg[59]
v_accvgpr_read_b32 v[vgprValuC+76], acc60          // copy acc to vreg[60]
v_accvgpr_read_b32 v[vgprValuC+77], acc61          // copy acc to vreg[61]
v_accvgpr_read_b32 v[vgprValuC+78], acc62          // copy acc to vreg[62]
v_accvgpr_read_b32 v[vgprValuC+79], acc63          // copy acc to vreg[63]
v_accvgpr_read_b32 v[vgprValuC+80], acc64          // copy acc to vreg[64]
v_accvgpr_read_b32 v[vgprValuC+81], acc65          // copy acc to vreg[65]
v_accvgpr_read_b32 v[vgprValuC+82], acc66          // copy acc to vreg[66]
v_accvgpr_read_b32 v[vgprValuC+83], acc67          // copy acc to vreg[67]
v_accvgpr_read_b32 v[vgprValuC+84], acc68          // copy acc to vreg[68]
v_accvgpr_read_b32 v[vgprValuC+85], acc69          // copy acc to vreg[69]
v_accvgpr_read_b32 v[vgprValuC+86], acc70          // copy acc to vreg[70]
v_accvgpr_read_b32 v[vgprValuC+87], acc71          // copy acc to vreg[71]
v_accvgpr_read_b32 v[vgprValuC+88], acc72          // copy acc to vreg[72]
v_accvgpr_read_b32 v[vgprValuC+89], acc73          // copy acc to vreg[73]
v_accvgpr_read_b32 v[vgprValuC+90], acc74          // copy acc to vreg[74]
v_accvgpr_read_b32 v[vgprValuC+91], acc75          // copy acc to vreg[75]
v_accvgpr_read_b32 v[vgprValuC+92], acc76          // copy acc to vreg[76]
v_accvgpr_read_b32 v[vgprValuC+93], acc77          // copy acc to vreg[77]
v_accvgpr_read_b32 v[vgprValuC+94], acc78          // copy acc to vreg[78]
v_accvgpr_read_b32 v[vgprValuC+95], acc79          // copy acc to vreg[79]
v_accvgpr_read_b32 v[vgprValuC+96], acc80          // copy acc to vreg[80]
v_accvgpr_read_b32 v[vgprValuC+97], acc81          // copy acc to vreg[81]
v_accvgpr_read_b32 v[vgprValuC+98], acc82          // copy acc to vreg[82]
v_accvgpr_read_b32 v[vgprValuC+99], acc83          // copy acc to vreg[83]
v_accvgpr_read_b32 v[vgprValuC+100], acc84         // copy acc to vreg[84]
v_accvgpr_read_b32 v[vgprValuC+101], acc85         // copy acc to vreg[85]
v_accvgpr_read_b32 v[vgprValuC+102], acc86         // copy acc to vreg[86]
v_accvgpr_read_b32 v[vgprValuC+103], acc87         // copy acc to vreg[87]
v_accvgpr_read_b32 v[vgprValuC+104], acc88         // copy acc to vreg[88]
v_accvgpr_read_b32 v[vgprValuC+105], acc89         // copy acc to vreg[89]
v_accvgpr_read_b32 v[vgprValuC+106], acc90         // copy acc to vreg[90]
v_accvgpr_read_b32 v[vgprValuC+107], acc91         // copy acc to vreg[91]
v_accvgpr_read_b32 v[vgprValuC+108], acc92         // copy acc to vreg[92]
v_accvgpr_read_b32 v[vgprValuC+109], acc93         // copy acc to vreg[93]
v_accvgpr_read_b32 v[vgprValuC+110], acc94         // copy acc to vreg[94]
v_accvgpr_read_b32 v[vgprValuC+111], acc95         // copy acc to vreg[95]

/* bf16 orphan subtile tt0=2: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s12, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s12                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s12, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s12                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s12, 128                                 // waveN_stride_bpe=128
v_mul_lo_u32 v13, v13, s12                         // waveId1 * 128
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 128 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+56], v[vgprValuC+57] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+58], v[vgprValuC+59] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // SubtileMGuard > 3? (block fully interior)
s_cbranch_scc1 label_align8_m_done_11              // interior M block -> mask stays -1
s_sub_u32 s14, s8, 32                              // validRows = validM_wave - 32
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 2                             // validRows * 4
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_11:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_11              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_11              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_11:
label_align8_n_done_11:
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 sc1 // orphan tt0=2 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_5:  /// after paired/fallback store tt0=3
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // quick-exit: numValidMBlocks > 4? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N1_end     // quick-exit: M OOB at blockIdxM=4, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // paired store: both M-blocks valid? (MGuard > 5)
s_cbranch_scc0 label_subtile_scalar_fallback_6     // only d0=4 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=4 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_accvgpr_read_b32 v[vgprValuC+64], acc48          // copy acc to vreg[48]
v_accvgpr_read_b32 v[vgprValuC+65], acc49          // copy acc to vreg[49]
v_accvgpr_read_b32 v[vgprValuC+66], acc50          // copy acc to vreg[50]
v_accvgpr_read_b32 v[vgprValuC+67], acc51          // copy acc to vreg[51]
v_accvgpr_read_b32 v[vgprValuC+68], acc52          // copy acc to vreg[52]
v_accvgpr_read_b32 v[vgprValuC+69], acc53          // copy acc to vreg[53]
v_accvgpr_read_b32 v[vgprValuC+70], acc54          // copy acc to vreg[54]
v_accvgpr_read_b32 v[vgprValuC+71], acc55          // copy acc to vreg[55]
v_cvt_pk_bf16_f32 v10, v[vgprValuC+64], v[vgprValuC+65] // sba=0 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+66], v[vgprValuC+67] // sba=0 tt0=4[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+68], v[vgprValuC+69] // sba=1 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+70], v[vgprValuC+71] // sba=1 tt0=4[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
v_mov_b32 v4, v10 // preserve original output lane
v_mov_b32 v5, v11 // preserve original output lane
v_mov_b32 v6, v12 // preserve original output lane
v_mov_b32 v7, v13 // preserve original output lane
v_permlane32_swap_b32 v10, v10
v_permlane32_swap_b32 v11, v11
v_permlane32_swap_b32 v12, v12
v_permlane32_swap_b32 v13, v13
v_permlane16_swap_b32 v10, v10
v_permlane16_swap_b32 v11, v11
v_permlane16_swap_b32 v12, v12
v_permlane16_swap_b32 v13, v13
s_mov_b32 s62, 0x0000ffff
s_mov_b32 s63, 0xffff0000
v_cndmask_b32 v10, v10, v4, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v11, v11, v5, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v12, v12, v6, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v13, v13, v7, s[62:63] // restore lane groups zero/two
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // SubtileMGuard > 6? (block fully interior)
s_cbranch_scc1 label_align8_m_done_12              // interior M block -> mask stays -1
s_sub_u32 s14, s8, 64                              // validRows = validM_wave - 64
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 1                             // validRows * 2
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_12:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_12              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_12              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_12:
label_align8_n_done_12:
// register-only permutation: no LDS completion wait

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 sc1 // 16bit paired dwordx4 store tt0=4,5
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_6              // skip scalar fallback
label_subtile_scalar_fallback_6:  /// scalar fallback for d0=4 when d0=5 is OOB
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]
v_accvgpr_read_b32 v[vgprValuC+24], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+25], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+26], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+27], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+28], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+29], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+30], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+31], acc15          // copy acc to vreg[15]
v_accvgpr_read_b32 v[vgprValuC+32], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+33], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+34], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+35], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+36], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+37], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+38], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+39], acc23          // copy acc to vreg[23]
v_accvgpr_read_b32 v[vgprValuC+40], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+41], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+42], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+43], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+44], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+45], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+46], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+47], acc31          // copy acc to vreg[31]
v_accvgpr_read_b32 v[vgprValuC+48], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+49], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+50], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+51], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+52], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+53], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+54], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+55], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+56], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+57], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+58], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+59], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+60], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+61], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+62], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+63], acc47          // copy acc to vreg[47]
v_accvgpr_read_b32 v[vgprValuC+64], acc48          // copy acc to vreg[48]
v_accvgpr_read_b32 v[vgprValuC+65], acc49          // copy acc to vreg[49]
v_accvgpr_read_b32 v[vgprValuC+66], acc50          // copy acc to vreg[50]
v_accvgpr_read_b32 v[vgprValuC+67], acc51          // copy acc to vreg[51]
v_accvgpr_read_b32 v[vgprValuC+68], acc52          // copy acc to vreg[52]
v_accvgpr_read_b32 v[vgprValuC+69], acc53          // copy acc to vreg[53]
v_accvgpr_read_b32 v[vgprValuC+70], acc54          // copy acc to vreg[54]
v_accvgpr_read_b32 v[vgprValuC+71], acc55          // copy acc to vreg[55]
v_accvgpr_read_b32 v[vgprValuC+72], acc56          // copy acc to vreg[56]
v_accvgpr_read_b32 v[vgprValuC+73], acc57          // copy acc to vreg[57]
v_accvgpr_read_b32 v[vgprValuC+74], acc58          // copy acc to vreg[58]
v_accvgpr_read_b32 v[vgprValuC+75], acc59          // copy acc to vreg[59]
v_accvgpr_read_b32 v[vgprValuC+76], acc60          // copy acc to vreg[60]
v_accvgpr_read_b32 v[vgprValuC+77], acc61          // copy acc to vreg[61]
v_accvgpr_read_b32 v[vgprValuC+78], acc62          // copy acc to vreg[62]
v_accvgpr_read_b32 v[vgprValuC+79], acc63          // copy acc to vreg[63]
v_accvgpr_read_b32 v[vgprValuC+80], acc64          // copy acc to vreg[64]
v_accvgpr_read_b32 v[vgprValuC+81], acc65          // copy acc to vreg[65]
v_accvgpr_read_b32 v[vgprValuC+82], acc66          // copy acc to vreg[66]
v_accvgpr_read_b32 v[vgprValuC+83], acc67          // copy acc to vreg[67]
v_accvgpr_read_b32 v[vgprValuC+84], acc68          // copy acc to vreg[68]
v_accvgpr_read_b32 v[vgprValuC+85], acc69          // copy acc to vreg[69]
v_accvgpr_read_b32 v[vgprValuC+86], acc70          // copy acc to vreg[70]
v_accvgpr_read_b32 v[vgprValuC+87], acc71          // copy acc to vreg[71]
v_accvgpr_read_b32 v[vgprValuC+88], acc72          // copy acc to vreg[72]
v_accvgpr_read_b32 v[vgprValuC+89], acc73          // copy acc to vreg[73]
v_accvgpr_read_b32 v[vgprValuC+90], acc74          // copy acc to vreg[74]
v_accvgpr_read_b32 v[vgprValuC+91], acc75          // copy acc to vreg[75]
v_accvgpr_read_b32 v[vgprValuC+92], acc76          // copy acc to vreg[76]
v_accvgpr_read_b32 v[vgprValuC+93], acc77          // copy acc to vreg[77]
v_accvgpr_read_b32 v[vgprValuC+94], acc78          // copy acc to vreg[78]
v_accvgpr_read_b32 v[vgprValuC+95], acc79          // copy acc to vreg[79]
v_accvgpr_read_b32 v[vgprValuC+96], acc80          // copy acc to vreg[80]
v_accvgpr_read_b32 v[vgprValuC+97], acc81          // copy acc to vreg[81]
v_accvgpr_read_b32 v[vgprValuC+98], acc82          // copy acc to vreg[82]
v_accvgpr_read_b32 v[vgprValuC+99], acc83          // copy acc to vreg[83]
v_accvgpr_read_b32 v[vgprValuC+100], acc84         // copy acc to vreg[84]
v_accvgpr_read_b32 v[vgprValuC+101], acc85         // copy acc to vreg[85]
v_accvgpr_read_b32 v[vgprValuC+102], acc86         // copy acc to vreg[86]
v_accvgpr_read_b32 v[vgprValuC+103], acc87         // copy acc to vreg[87]
v_accvgpr_read_b32 v[vgprValuC+104], acc88         // copy acc to vreg[88]
v_accvgpr_read_b32 v[vgprValuC+105], acc89         // copy acc to vreg[89]
v_accvgpr_read_b32 v[vgprValuC+106], acc90         // copy acc to vreg[90]
v_accvgpr_read_b32 v[vgprValuC+107], acc91         // copy acc to vreg[91]
v_accvgpr_read_b32 v[vgprValuC+108], acc92         // copy acc to vreg[92]
v_accvgpr_read_b32 v[vgprValuC+109], acc93         // copy acc to vreg[93]
v_accvgpr_read_b32 v[vgprValuC+110], acc94         // copy acc to vreg[94]
v_accvgpr_read_b32 v[vgprValuC+111], acc95         // copy acc to vreg[95]

/* bf16 orphan subtile tt0=4: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s12, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s12                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s12, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s12                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s12, 128                                 // waveN_stride_bpe=128
v_mul_lo_u32 v13, v13, s12                         // waveId1 * 128
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 128 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+64], v[vgprValuC+65] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+66], v[vgprValuC+67] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // SubtileMGuard > 5? (block fully interior)
s_cbranch_scc1 label_align8_m_done_13              // interior M block -> mask stays -1
s_sub_u32 s14, s8, 64                              // validRows = validM_wave - 64
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 2                             // validRows * 4
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_13:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_13              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_13              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_13:
label_align8_n_done_13:
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 sc1 // orphan tt0=4 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_6:  /// after paired/fallback store tt0=5
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // quick-exit: numValidMBlocks > 6? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N1_end     // quick-exit: M OOB at blockIdxM=6, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // paired store: both M-blocks valid? (MGuard > 7)
s_cbranch_scc0 label_subtile_scalar_fallback_7     // only d0=6 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=6 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_accvgpr_read_b32 v[vgprValuC+72], acc56          // copy acc to vreg[56]
v_accvgpr_read_b32 v[vgprValuC+73], acc57          // copy acc to vreg[57]
v_accvgpr_read_b32 v[vgprValuC+74], acc58          // copy acc to vreg[58]
v_accvgpr_read_b32 v[vgprValuC+75], acc59          // copy acc to vreg[59]
v_accvgpr_read_b32 v[vgprValuC+76], acc60          // copy acc to vreg[60]
v_accvgpr_read_b32 v[vgprValuC+77], acc61          // copy acc to vreg[61]
v_accvgpr_read_b32 v[vgprValuC+78], acc62          // copy acc to vreg[62]
v_accvgpr_read_b32 v[vgprValuC+79], acc63          // copy acc to vreg[63]
v_cvt_pk_bf16_f32 v10, v[vgprValuC+72], v[vgprValuC+73] // sba=0 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+74], v[vgprValuC+75] // sba=0 tt0=6[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+76], v[vgprValuC+77] // sba=1 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+78], v[vgprValuC+79] // sba=1 tt0=6[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
v_mov_b32 v4, v10 // preserve original output lane
v_mov_b32 v5, v11 // preserve original output lane
v_mov_b32 v6, v12 // preserve original output lane
v_mov_b32 v7, v13 // preserve original output lane
v_permlane32_swap_b32 v10, v10
v_permlane32_swap_b32 v11, v11
v_permlane32_swap_b32 v12, v12
v_permlane32_swap_b32 v13, v13
v_permlane16_swap_b32 v10, v10
v_permlane16_swap_b32 v11, v11
v_permlane16_swap_b32 v12, v12
v_permlane16_swap_b32 v13, v13
s_mov_b32 s62, 0x0000ffff
s_mov_b32 s63, 0xffff0000
v_cndmask_b32 v10, v10, v4, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v11, v11, v5, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v12, v12, v6, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v13, v13, v7, s[62:63] // restore lane groups zero/two
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 8              // SubtileMGuard > 8? (block fully interior)
s_cbranch_scc1 label_align8_m_done_14              // interior M block -> mask stays -1
s_sub_u32 s14, s8, 96                              // validRows = validM_wave - 96
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 1                             // validRows * 2
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_14:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_14              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_14              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_14:
label_align8_n_done_14:
// register-only permutation: no LDS completion wait

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 sc1 // 16bit paired dwordx4 store tt0=6,7
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_7              // skip scalar fallback
label_subtile_scalar_fallback_7:  /// scalar fallback for d0=6 when d0=7 is OOB
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]
v_accvgpr_read_b32 v[vgprValuC+24], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+25], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+26], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+27], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+28], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+29], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+30], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+31], acc15          // copy acc to vreg[15]
v_accvgpr_read_b32 v[vgprValuC+32], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+33], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+34], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+35], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+36], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+37], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+38], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+39], acc23          // copy acc to vreg[23]
v_accvgpr_read_b32 v[vgprValuC+40], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+41], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+42], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+43], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+44], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+45], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+46], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+47], acc31          // copy acc to vreg[31]
v_accvgpr_read_b32 v[vgprValuC+48], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+49], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+50], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+51], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+52], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+53], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+54], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+55], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+56], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+57], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+58], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+59], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+60], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+61], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+62], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+63], acc47          // copy acc to vreg[47]
v_accvgpr_read_b32 v[vgprValuC+64], acc48          // copy acc to vreg[48]
v_accvgpr_read_b32 v[vgprValuC+65], acc49          // copy acc to vreg[49]
v_accvgpr_read_b32 v[vgprValuC+66], acc50          // copy acc to vreg[50]
v_accvgpr_read_b32 v[vgprValuC+67], acc51          // copy acc to vreg[51]
v_accvgpr_read_b32 v[vgprValuC+68], acc52          // copy acc to vreg[52]
v_accvgpr_read_b32 v[vgprValuC+69], acc53          // copy acc to vreg[53]
v_accvgpr_read_b32 v[vgprValuC+70], acc54          // copy acc to vreg[54]
v_accvgpr_read_b32 v[vgprValuC+71], acc55          // copy acc to vreg[55]
v_accvgpr_read_b32 v[vgprValuC+72], acc56          // copy acc to vreg[56]
v_accvgpr_read_b32 v[vgprValuC+73], acc57          // copy acc to vreg[57]
v_accvgpr_read_b32 v[vgprValuC+74], acc58          // copy acc to vreg[58]
v_accvgpr_read_b32 v[vgprValuC+75], acc59          // copy acc to vreg[59]
v_accvgpr_read_b32 v[vgprValuC+76], acc60          // copy acc to vreg[60]
v_accvgpr_read_b32 v[vgprValuC+77], acc61          // copy acc to vreg[61]
v_accvgpr_read_b32 v[vgprValuC+78], acc62          // copy acc to vreg[62]
v_accvgpr_read_b32 v[vgprValuC+79], acc63          // copy acc to vreg[63]
v_accvgpr_read_b32 v[vgprValuC+80], acc64          // copy acc to vreg[64]
v_accvgpr_read_b32 v[vgprValuC+81], acc65          // copy acc to vreg[65]
v_accvgpr_read_b32 v[vgprValuC+82], acc66          // copy acc to vreg[66]
v_accvgpr_read_b32 v[vgprValuC+83], acc67          // copy acc to vreg[67]
v_accvgpr_read_b32 v[vgprValuC+84], acc68          // copy acc to vreg[68]
v_accvgpr_read_b32 v[vgprValuC+85], acc69          // copy acc to vreg[69]
v_accvgpr_read_b32 v[vgprValuC+86], acc70          // copy acc to vreg[70]
v_accvgpr_read_b32 v[vgprValuC+87], acc71          // copy acc to vreg[71]
v_accvgpr_read_b32 v[vgprValuC+88], acc72          // copy acc to vreg[72]
v_accvgpr_read_b32 v[vgprValuC+89], acc73          // copy acc to vreg[73]
v_accvgpr_read_b32 v[vgprValuC+90], acc74          // copy acc to vreg[74]
v_accvgpr_read_b32 v[vgprValuC+91], acc75          // copy acc to vreg[75]
v_accvgpr_read_b32 v[vgprValuC+92], acc76          // copy acc to vreg[76]
v_accvgpr_read_b32 v[vgprValuC+93], acc77          // copy acc to vreg[77]
v_accvgpr_read_b32 v[vgprValuC+94], acc78          // copy acc to vreg[78]
v_accvgpr_read_b32 v[vgprValuC+95], acc79          // copy acc to vreg[79]
v_accvgpr_read_b32 v[vgprValuC+96], acc80          // copy acc to vreg[80]
v_accvgpr_read_b32 v[vgprValuC+97], acc81          // copy acc to vreg[81]
v_accvgpr_read_b32 v[vgprValuC+98], acc82          // copy acc to vreg[82]
v_accvgpr_read_b32 v[vgprValuC+99], acc83          // copy acc to vreg[83]
v_accvgpr_read_b32 v[vgprValuC+100], acc84         // copy acc to vreg[84]
v_accvgpr_read_b32 v[vgprValuC+101], acc85         // copy acc to vreg[85]
v_accvgpr_read_b32 v[vgprValuC+102], acc86         // copy acc to vreg[86]
v_accvgpr_read_b32 v[vgprValuC+103], acc87         // copy acc to vreg[87]
v_accvgpr_read_b32 v[vgprValuC+104], acc88         // copy acc to vreg[88]
v_accvgpr_read_b32 v[vgprValuC+105], acc89         // copy acc to vreg[89]
v_accvgpr_read_b32 v[vgprValuC+106], acc90         // copy acc to vreg[90]
v_accvgpr_read_b32 v[vgprValuC+107], acc91         // copy acc to vreg[91]
v_accvgpr_read_b32 v[vgprValuC+108], acc92         // copy acc to vreg[92]
v_accvgpr_read_b32 v[vgprValuC+109], acc93         // copy acc to vreg[93]
v_accvgpr_read_b32 v[vgprValuC+110], acc94         // copy acc to vreg[94]
v_accvgpr_read_b32 v[vgprValuC+111], acc95         // copy acc to vreg[95]

/* bf16 orphan subtile tt0=6: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s12, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s12                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s12, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s12                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s12, 128                                 // waveN_stride_bpe=128
v_mul_lo_u32 v13, v13, s12                         // waveId1 * 128
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 128 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+72], v[vgprValuC+73] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+74], v[vgprValuC+75] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // SubtileMGuard > 7? (block fully interior)
s_cbranch_scc1 label_align8_m_done_15              // interior M block -> mask stays -1
s_sub_u32 s14, s8, 96                              // validRows = validM_wave - 96
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 2                             // validRows * 4
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_15:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_15              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_15              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_15:
label_align8_n_done_15:
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 sc1 // orphan tt0=6 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_7:  /// after paired/fallback store tt0=7
label_subtile_skip_store_N1_end:  /// end of N group blockIdxN=1 (M cbranch target)
s_mul_i32 s12, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s12        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // quick-exit: clamped > 32? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end        // quick-exit: N OOB at blockIdxN=2, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N2_end     // quick-exit: M OOB at blockIdxM=0, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // paired store: both M-blocks valid? (MGuard > 1)
s_cbranch_scc0 label_subtile_scalar_fallback_8     // only d0=0 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=0 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_accvgpr_read_b32 v[vgprValuC+80], acc64          // copy acc to vreg[64]
v_accvgpr_read_b32 v[vgprValuC+81], acc65          // copy acc to vreg[65]
v_accvgpr_read_b32 v[vgprValuC+82], acc66          // copy acc to vreg[66]
v_accvgpr_read_b32 v[vgprValuC+83], acc67          // copy acc to vreg[67]
v_accvgpr_read_b32 v[vgprValuC+84], acc68          // copy acc to vreg[68]
v_accvgpr_read_b32 v[vgprValuC+85], acc69          // copy acc to vreg[69]
v_accvgpr_read_b32 v[vgprValuC+86], acc70          // copy acc to vreg[70]
v_accvgpr_read_b32 v[vgprValuC+87], acc71          // copy acc to vreg[71]
v_cvt_pk_bf16_f32 v10, v[vgprValuC+80], v[vgprValuC+81] // sba=0 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+82], v[vgprValuC+83] // sba=0 tt0=0[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+84], v[vgprValuC+85] // sba=1 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+86], v[vgprValuC+87] // sba=1 tt0=0[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
v_mov_b32 v4, v10 // preserve original output lane
v_mov_b32 v5, v11 // preserve original output lane
v_mov_b32 v6, v12 // preserve original output lane
v_mov_b32 v7, v13 // preserve original output lane
v_permlane32_swap_b32 v10, v10
v_permlane32_swap_b32 v11, v11
v_permlane32_swap_b32 v12, v12
v_permlane32_swap_b32 v13, v13
v_permlane16_swap_b32 v10, v10
v_permlane16_swap_b32 v11, v11
v_permlane16_swap_b32 v12, v12
v_permlane16_swap_b32 v13, v13
s_mov_b32 s62, 0x0000ffff
s_mov_b32 s63, 0xffff0000
v_cndmask_b32 v10, v10, v4, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v11, v11, v5, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v12, v12, v6, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v13, v13, v7, s[62:63] // restore lane groups zero/two
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // SubtileMGuard > 2? (block fully interior)
s_cbranch_scc1 label_align8_m_done_16              // interior M block -> mask stays -1
s_lshl_b32 s14, s8, 1                              // validM_wave * 2
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_16:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_16              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_16              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_16:
label_align8_n_done_16:
// register-only permutation: no LDS completion wait

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // 16bit paired dwordx4 store tt0=0,1
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_8              // skip scalar fallback
label_subtile_scalar_fallback_8:  /// scalar fallback for d0=0 when d0=1 is OOB
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]
v_accvgpr_read_b32 v[vgprValuC+24], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+25], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+26], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+27], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+28], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+29], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+30], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+31], acc15          // copy acc to vreg[15]
v_accvgpr_read_b32 v[vgprValuC+32], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+33], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+34], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+35], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+36], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+37], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+38], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+39], acc23          // copy acc to vreg[23]
v_accvgpr_read_b32 v[vgprValuC+40], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+41], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+42], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+43], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+44], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+45], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+46], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+47], acc31          // copy acc to vreg[31]
v_accvgpr_read_b32 v[vgprValuC+48], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+49], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+50], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+51], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+52], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+53], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+54], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+55], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+56], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+57], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+58], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+59], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+60], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+61], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+62], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+63], acc47          // copy acc to vreg[47]
v_accvgpr_read_b32 v[vgprValuC+64], acc48          // copy acc to vreg[48]
v_accvgpr_read_b32 v[vgprValuC+65], acc49          // copy acc to vreg[49]
v_accvgpr_read_b32 v[vgprValuC+66], acc50          // copy acc to vreg[50]
v_accvgpr_read_b32 v[vgprValuC+67], acc51          // copy acc to vreg[51]
v_accvgpr_read_b32 v[vgprValuC+68], acc52          // copy acc to vreg[52]
v_accvgpr_read_b32 v[vgprValuC+69], acc53          // copy acc to vreg[53]
v_accvgpr_read_b32 v[vgprValuC+70], acc54          // copy acc to vreg[54]
v_accvgpr_read_b32 v[vgprValuC+71], acc55          // copy acc to vreg[55]
v_accvgpr_read_b32 v[vgprValuC+72], acc56          // copy acc to vreg[56]
v_accvgpr_read_b32 v[vgprValuC+73], acc57          // copy acc to vreg[57]
v_accvgpr_read_b32 v[vgprValuC+74], acc58          // copy acc to vreg[58]
v_accvgpr_read_b32 v[vgprValuC+75], acc59          // copy acc to vreg[59]
v_accvgpr_read_b32 v[vgprValuC+76], acc60          // copy acc to vreg[60]
v_accvgpr_read_b32 v[vgprValuC+77], acc61          // copy acc to vreg[61]
v_accvgpr_read_b32 v[vgprValuC+78], acc62          // copy acc to vreg[62]
v_accvgpr_read_b32 v[vgprValuC+79], acc63          // copy acc to vreg[63]
v_accvgpr_read_b32 v[vgprValuC+80], acc64          // copy acc to vreg[64]
v_accvgpr_read_b32 v[vgprValuC+81], acc65          // copy acc to vreg[65]
v_accvgpr_read_b32 v[vgprValuC+82], acc66          // copy acc to vreg[66]
v_accvgpr_read_b32 v[vgprValuC+83], acc67          // copy acc to vreg[67]
v_accvgpr_read_b32 v[vgprValuC+84], acc68          // copy acc to vreg[68]
v_accvgpr_read_b32 v[vgprValuC+85], acc69          // copy acc to vreg[69]
v_accvgpr_read_b32 v[vgprValuC+86], acc70          // copy acc to vreg[70]
v_accvgpr_read_b32 v[vgprValuC+87], acc71          // copy acc to vreg[71]
v_accvgpr_read_b32 v[vgprValuC+88], acc72          // copy acc to vreg[72]
v_accvgpr_read_b32 v[vgprValuC+89], acc73          // copy acc to vreg[73]
v_accvgpr_read_b32 v[vgprValuC+90], acc74          // copy acc to vreg[74]
v_accvgpr_read_b32 v[vgprValuC+91], acc75          // copy acc to vreg[75]
v_accvgpr_read_b32 v[vgprValuC+92], acc76          // copy acc to vreg[76]
v_accvgpr_read_b32 v[vgprValuC+93], acc77          // copy acc to vreg[77]
v_accvgpr_read_b32 v[vgprValuC+94], acc78          // copy acc to vreg[78]
v_accvgpr_read_b32 v[vgprValuC+95], acc79          // copy acc to vreg[79]
v_accvgpr_read_b32 v[vgprValuC+96], acc80          // copy acc to vreg[80]
v_accvgpr_read_b32 v[vgprValuC+97], acc81          // copy acc to vreg[81]
v_accvgpr_read_b32 v[vgprValuC+98], acc82          // copy acc to vreg[82]
v_accvgpr_read_b32 v[vgprValuC+99], acc83          // copy acc to vreg[83]
v_accvgpr_read_b32 v[vgprValuC+100], acc84         // copy acc to vreg[84]
v_accvgpr_read_b32 v[vgprValuC+101], acc85         // copy acc to vreg[85]
v_accvgpr_read_b32 v[vgprValuC+102], acc86         // copy acc to vreg[86]
v_accvgpr_read_b32 v[vgprValuC+103], acc87         // copy acc to vreg[87]
v_accvgpr_read_b32 v[vgprValuC+104], acc88         // copy acc to vreg[88]
v_accvgpr_read_b32 v[vgprValuC+105], acc89         // copy acc to vreg[89]
v_accvgpr_read_b32 v[vgprValuC+106], acc90         // copy acc to vreg[90]
v_accvgpr_read_b32 v[vgprValuC+107], acc91         // copy acc to vreg[91]
v_accvgpr_read_b32 v[vgprValuC+108], acc92         // copy acc to vreg[92]
v_accvgpr_read_b32 v[vgprValuC+109], acc93         // copy acc to vreg[93]
v_accvgpr_read_b32 v[vgprValuC+110], acc94         // copy acc to vreg[94]
v_accvgpr_read_b32 v[vgprValuC+111], acc95         // copy acc to vreg[95]

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s12, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s12                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s12, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s12                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s12, 128                                 // waveN_stride_bpe=128
v_mul_lo_u32 v13, v13, s12                         // waveId1 * 128
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 128 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+80], v[vgprValuC+81] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+82], v[vgprValuC+83] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_17              // interior M block -> mask stays -1
s_lshl_b32 s14, s8, 2                              // validM_wave * 4
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_17:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_17              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_17              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_17:
label_align8_n_done_17:
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_8:  /// after paired/fallback store tt0=1
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // quick-exit: numValidMBlocks > 2? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N2_end     // quick-exit: M OOB at blockIdxM=2, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // paired store: both M-blocks valid? (MGuard > 3)
s_cbranch_scc0 label_subtile_scalar_fallback_9     // only d0=2 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=2 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_accvgpr_read_b32 v[vgprValuC+88], acc72          // copy acc to vreg[72]
v_accvgpr_read_b32 v[vgprValuC+89], acc73          // copy acc to vreg[73]
v_accvgpr_read_b32 v[vgprValuC+90], acc74          // copy acc to vreg[74]
v_accvgpr_read_b32 v[vgprValuC+91], acc75          // copy acc to vreg[75]
v_accvgpr_read_b32 v[vgprValuC+92], acc76          // copy acc to vreg[76]
v_accvgpr_read_b32 v[vgprValuC+93], acc77          // copy acc to vreg[77]
v_accvgpr_read_b32 v[vgprValuC+94], acc78          // copy acc to vreg[78]
v_accvgpr_read_b32 v[vgprValuC+95], acc79          // copy acc to vreg[79]
v_cvt_pk_bf16_f32 v10, v[vgprValuC+88], v[vgprValuC+89] // sba=0 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+90], v[vgprValuC+91] // sba=0 tt0=2[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+92], v[vgprValuC+93] // sba=1 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+94], v[vgprValuC+95] // sba=1 tt0=2[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
v_mov_b32 v4, v10 // preserve original output lane
v_mov_b32 v5, v11 // preserve original output lane
v_mov_b32 v6, v12 // preserve original output lane
v_mov_b32 v7, v13 // preserve original output lane
v_permlane32_swap_b32 v10, v10
v_permlane32_swap_b32 v11, v11
v_permlane32_swap_b32 v12, v12
v_permlane32_swap_b32 v13, v13
v_permlane16_swap_b32 v10, v10
v_permlane16_swap_b32 v11, v11
v_permlane16_swap_b32 v12, v12
v_permlane16_swap_b32 v13, v13
s_mov_b32 s62, 0x0000ffff
s_mov_b32 s63, 0xffff0000
v_cndmask_b32 v10, v10, v4, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v11, v11, v5, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v12, v12, v6, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v13, v13, v7, s[62:63] // restore lane groups zero/two
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // SubtileMGuard > 4? (block fully interior)
s_cbranch_scc1 label_align8_m_done_18              // interior M block -> mask stays -1
s_sub_u32 s14, s8, 32                              // validRows = validM_wave - 32
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 1                             // validRows * 2
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_18:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_18              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_18              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_18:
label_align8_n_done_18:
// register-only permutation: no LDS completion wait

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 sc1 // 16bit paired dwordx4 store tt0=2,3
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_9              // skip scalar fallback
label_subtile_scalar_fallback_9:  /// scalar fallback for d0=2 when d0=3 is OOB
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]
v_accvgpr_read_b32 v[vgprValuC+24], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+25], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+26], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+27], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+28], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+29], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+30], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+31], acc15          // copy acc to vreg[15]
v_accvgpr_read_b32 v[vgprValuC+32], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+33], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+34], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+35], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+36], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+37], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+38], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+39], acc23          // copy acc to vreg[23]
v_accvgpr_read_b32 v[vgprValuC+40], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+41], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+42], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+43], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+44], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+45], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+46], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+47], acc31          // copy acc to vreg[31]
v_accvgpr_read_b32 v[vgprValuC+48], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+49], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+50], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+51], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+52], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+53], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+54], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+55], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+56], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+57], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+58], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+59], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+60], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+61], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+62], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+63], acc47          // copy acc to vreg[47]
v_accvgpr_read_b32 v[vgprValuC+64], acc48          // copy acc to vreg[48]
v_accvgpr_read_b32 v[vgprValuC+65], acc49          // copy acc to vreg[49]
v_accvgpr_read_b32 v[vgprValuC+66], acc50          // copy acc to vreg[50]
v_accvgpr_read_b32 v[vgprValuC+67], acc51          // copy acc to vreg[51]
v_accvgpr_read_b32 v[vgprValuC+68], acc52          // copy acc to vreg[52]
v_accvgpr_read_b32 v[vgprValuC+69], acc53          // copy acc to vreg[53]
v_accvgpr_read_b32 v[vgprValuC+70], acc54          // copy acc to vreg[54]
v_accvgpr_read_b32 v[vgprValuC+71], acc55          // copy acc to vreg[55]
v_accvgpr_read_b32 v[vgprValuC+72], acc56          // copy acc to vreg[56]
v_accvgpr_read_b32 v[vgprValuC+73], acc57          // copy acc to vreg[57]
v_accvgpr_read_b32 v[vgprValuC+74], acc58          // copy acc to vreg[58]
v_accvgpr_read_b32 v[vgprValuC+75], acc59          // copy acc to vreg[59]
v_accvgpr_read_b32 v[vgprValuC+76], acc60          // copy acc to vreg[60]
v_accvgpr_read_b32 v[vgprValuC+77], acc61          // copy acc to vreg[61]
v_accvgpr_read_b32 v[vgprValuC+78], acc62          // copy acc to vreg[62]
v_accvgpr_read_b32 v[vgprValuC+79], acc63          // copy acc to vreg[63]
v_accvgpr_read_b32 v[vgprValuC+80], acc64          // copy acc to vreg[64]
v_accvgpr_read_b32 v[vgprValuC+81], acc65          // copy acc to vreg[65]
v_accvgpr_read_b32 v[vgprValuC+82], acc66          // copy acc to vreg[66]
v_accvgpr_read_b32 v[vgprValuC+83], acc67          // copy acc to vreg[67]
v_accvgpr_read_b32 v[vgprValuC+84], acc68          // copy acc to vreg[68]
v_accvgpr_read_b32 v[vgprValuC+85], acc69          // copy acc to vreg[69]
v_accvgpr_read_b32 v[vgprValuC+86], acc70          // copy acc to vreg[70]
v_accvgpr_read_b32 v[vgprValuC+87], acc71          // copy acc to vreg[71]
v_accvgpr_read_b32 v[vgprValuC+88], acc72          // copy acc to vreg[72]
v_accvgpr_read_b32 v[vgprValuC+89], acc73          // copy acc to vreg[73]
v_accvgpr_read_b32 v[vgprValuC+90], acc74          // copy acc to vreg[74]
v_accvgpr_read_b32 v[vgprValuC+91], acc75          // copy acc to vreg[75]
v_accvgpr_read_b32 v[vgprValuC+92], acc76          // copy acc to vreg[76]
v_accvgpr_read_b32 v[vgprValuC+93], acc77          // copy acc to vreg[77]
v_accvgpr_read_b32 v[vgprValuC+94], acc78          // copy acc to vreg[78]
v_accvgpr_read_b32 v[vgprValuC+95], acc79          // copy acc to vreg[79]
v_accvgpr_read_b32 v[vgprValuC+96], acc80          // copy acc to vreg[80]
v_accvgpr_read_b32 v[vgprValuC+97], acc81          // copy acc to vreg[81]
v_accvgpr_read_b32 v[vgprValuC+98], acc82          // copy acc to vreg[82]
v_accvgpr_read_b32 v[vgprValuC+99], acc83          // copy acc to vreg[83]
v_accvgpr_read_b32 v[vgprValuC+100], acc84         // copy acc to vreg[84]
v_accvgpr_read_b32 v[vgprValuC+101], acc85         // copy acc to vreg[85]
v_accvgpr_read_b32 v[vgprValuC+102], acc86         // copy acc to vreg[86]
v_accvgpr_read_b32 v[vgprValuC+103], acc87         // copy acc to vreg[87]
v_accvgpr_read_b32 v[vgprValuC+104], acc88         // copy acc to vreg[88]
v_accvgpr_read_b32 v[vgprValuC+105], acc89         // copy acc to vreg[89]
v_accvgpr_read_b32 v[vgprValuC+106], acc90         // copy acc to vreg[90]
v_accvgpr_read_b32 v[vgprValuC+107], acc91         // copy acc to vreg[91]
v_accvgpr_read_b32 v[vgprValuC+108], acc92         // copy acc to vreg[92]
v_accvgpr_read_b32 v[vgprValuC+109], acc93         // copy acc to vreg[93]
v_accvgpr_read_b32 v[vgprValuC+110], acc94         // copy acc to vreg[94]
v_accvgpr_read_b32 v[vgprValuC+111], acc95         // copy acc to vreg[95]

/* bf16 orphan subtile tt0=2: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s12, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s12                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s12, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s12                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s12, 128                                 // waveN_stride_bpe=128
v_mul_lo_u32 v13, v13, s12                         // waveId1 * 128
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 128 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+88], v[vgprValuC+89] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+90], v[vgprValuC+91] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // SubtileMGuard > 3? (block fully interior)
s_cbranch_scc1 label_align8_m_done_19              // interior M block -> mask stays -1
s_sub_u32 s14, s8, 32                              // validRows = validM_wave - 32
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 2                             // validRows * 4
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_19:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_19              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_19              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_19:
label_align8_n_done_19:
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 sc1 // orphan tt0=2 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_9:  /// after paired/fallback store tt0=3
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // quick-exit: numValidMBlocks > 4? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N2_end     // quick-exit: M OOB at blockIdxM=4, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // paired store: both M-blocks valid? (MGuard > 5)
s_cbranch_scc0 label_subtile_scalar_fallback_10    // only d0=4 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=4 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_accvgpr_read_b32 v[vgprValuC+96], acc80          // copy acc to vreg[80]
v_accvgpr_read_b32 v[vgprValuC+97], acc81          // copy acc to vreg[81]
v_accvgpr_read_b32 v[vgprValuC+98], acc82          // copy acc to vreg[82]
v_accvgpr_read_b32 v[vgprValuC+99], acc83          // copy acc to vreg[83]
v_accvgpr_read_b32 v[vgprValuC+100], acc84         // copy acc to vreg[84]
v_accvgpr_read_b32 v[vgprValuC+101], acc85         // copy acc to vreg[85]
v_accvgpr_read_b32 v[vgprValuC+102], acc86         // copy acc to vreg[86]
v_accvgpr_read_b32 v[vgprValuC+103], acc87         // copy acc to vreg[87]
v_cvt_pk_bf16_f32 v10, v[vgprValuC+96], v[vgprValuC+97] // sba=0 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+98], v[vgprValuC+99] // sba=0 tt0=4[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+100], v[vgprValuC+101] // sba=1 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+102], v[vgprValuC+103] // sba=1 tt0=4[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
v_mov_b32 v4, v10 // preserve original output lane
v_mov_b32 v5, v11 // preserve original output lane
v_mov_b32 v6, v12 // preserve original output lane
v_mov_b32 v7, v13 // preserve original output lane
v_permlane32_swap_b32 v10, v10
v_permlane32_swap_b32 v11, v11
v_permlane32_swap_b32 v12, v12
v_permlane32_swap_b32 v13, v13
v_permlane16_swap_b32 v10, v10
v_permlane16_swap_b32 v11, v11
v_permlane16_swap_b32 v12, v12
v_permlane16_swap_b32 v13, v13
s_mov_b32 s62, 0x0000ffff
s_mov_b32 s63, 0xffff0000
v_cndmask_b32 v10, v10, v4, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v11, v11, v5, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v12, v12, v6, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v13, v13, v7, s[62:63] // restore lane groups zero/two
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // SubtileMGuard > 6? (block fully interior)
s_cbranch_scc1 label_align8_m_done_20              // interior M block -> mask stays -1
s_sub_u32 s14, s8, 64                              // validRows = validM_wave - 64
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 1                             // validRows * 2
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_20:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_20              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_20              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_20:
label_align8_n_done_20:
// register-only permutation: no LDS completion wait

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 sc1 // 16bit paired dwordx4 store tt0=4,5
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_10             // skip scalar fallback
label_subtile_scalar_fallback_10:  /// scalar fallback for d0=4 when d0=5 is OOB
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]
v_accvgpr_read_b32 v[vgprValuC+24], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+25], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+26], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+27], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+28], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+29], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+30], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+31], acc15          // copy acc to vreg[15]
v_accvgpr_read_b32 v[vgprValuC+32], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+33], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+34], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+35], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+36], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+37], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+38], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+39], acc23          // copy acc to vreg[23]
v_accvgpr_read_b32 v[vgprValuC+40], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+41], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+42], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+43], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+44], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+45], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+46], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+47], acc31          // copy acc to vreg[31]
v_accvgpr_read_b32 v[vgprValuC+48], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+49], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+50], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+51], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+52], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+53], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+54], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+55], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+56], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+57], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+58], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+59], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+60], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+61], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+62], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+63], acc47          // copy acc to vreg[47]
v_accvgpr_read_b32 v[vgprValuC+64], acc48          // copy acc to vreg[48]
v_accvgpr_read_b32 v[vgprValuC+65], acc49          // copy acc to vreg[49]
v_accvgpr_read_b32 v[vgprValuC+66], acc50          // copy acc to vreg[50]
v_accvgpr_read_b32 v[vgprValuC+67], acc51          // copy acc to vreg[51]
v_accvgpr_read_b32 v[vgprValuC+68], acc52          // copy acc to vreg[52]
v_accvgpr_read_b32 v[vgprValuC+69], acc53          // copy acc to vreg[53]
v_accvgpr_read_b32 v[vgprValuC+70], acc54          // copy acc to vreg[54]
v_accvgpr_read_b32 v[vgprValuC+71], acc55          // copy acc to vreg[55]
v_accvgpr_read_b32 v[vgprValuC+72], acc56          // copy acc to vreg[56]
v_accvgpr_read_b32 v[vgprValuC+73], acc57          // copy acc to vreg[57]
v_accvgpr_read_b32 v[vgprValuC+74], acc58          // copy acc to vreg[58]
v_accvgpr_read_b32 v[vgprValuC+75], acc59          // copy acc to vreg[59]
v_accvgpr_read_b32 v[vgprValuC+76], acc60          // copy acc to vreg[60]
v_accvgpr_read_b32 v[vgprValuC+77], acc61          // copy acc to vreg[61]
v_accvgpr_read_b32 v[vgprValuC+78], acc62          // copy acc to vreg[62]
v_accvgpr_read_b32 v[vgprValuC+79], acc63          // copy acc to vreg[63]
v_accvgpr_read_b32 v[vgprValuC+80], acc64          // copy acc to vreg[64]
v_accvgpr_read_b32 v[vgprValuC+81], acc65          // copy acc to vreg[65]
v_accvgpr_read_b32 v[vgprValuC+82], acc66          // copy acc to vreg[66]
v_accvgpr_read_b32 v[vgprValuC+83], acc67          // copy acc to vreg[67]
v_accvgpr_read_b32 v[vgprValuC+84], acc68          // copy acc to vreg[68]
v_accvgpr_read_b32 v[vgprValuC+85], acc69          // copy acc to vreg[69]
v_accvgpr_read_b32 v[vgprValuC+86], acc70          // copy acc to vreg[70]
v_accvgpr_read_b32 v[vgprValuC+87], acc71          // copy acc to vreg[71]
v_accvgpr_read_b32 v[vgprValuC+88], acc72          // copy acc to vreg[72]
v_accvgpr_read_b32 v[vgprValuC+89], acc73          // copy acc to vreg[73]
v_accvgpr_read_b32 v[vgprValuC+90], acc74          // copy acc to vreg[74]
v_accvgpr_read_b32 v[vgprValuC+91], acc75          // copy acc to vreg[75]
v_accvgpr_read_b32 v[vgprValuC+92], acc76          // copy acc to vreg[76]
v_accvgpr_read_b32 v[vgprValuC+93], acc77          // copy acc to vreg[77]
v_accvgpr_read_b32 v[vgprValuC+94], acc78          // copy acc to vreg[78]
v_accvgpr_read_b32 v[vgprValuC+95], acc79          // copy acc to vreg[79]
v_accvgpr_read_b32 v[vgprValuC+96], acc80          // copy acc to vreg[80]
v_accvgpr_read_b32 v[vgprValuC+97], acc81          // copy acc to vreg[81]
v_accvgpr_read_b32 v[vgprValuC+98], acc82          // copy acc to vreg[82]
v_accvgpr_read_b32 v[vgprValuC+99], acc83          // copy acc to vreg[83]
v_accvgpr_read_b32 v[vgprValuC+100], acc84         // copy acc to vreg[84]
v_accvgpr_read_b32 v[vgprValuC+101], acc85         // copy acc to vreg[85]
v_accvgpr_read_b32 v[vgprValuC+102], acc86         // copy acc to vreg[86]
v_accvgpr_read_b32 v[vgprValuC+103], acc87         // copy acc to vreg[87]
v_accvgpr_read_b32 v[vgprValuC+104], acc88         // copy acc to vreg[88]
v_accvgpr_read_b32 v[vgprValuC+105], acc89         // copy acc to vreg[89]
v_accvgpr_read_b32 v[vgprValuC+106], acc90         // copy acc to vreg[90]
v_accvgpr_read_b32 v[vgprValuC+107], acc91         // copy acc to vreg[91]
v_accvgpr_read_b32 v[vgprValuC+108], acc92         // copy acc to vreg[92]
v_accvgpr_read_b32 v[vgprValuC+109], acc93         // copy acc to vreg[93]
v_accvgpr_read_b32 v[vgprValuC+110], acc94         // copy acc to vreg[94]
v_accvgpr_read_b32 v[vgprValuC+111], acc95         // copy acc to vreg[95]

/* bf16 orphan subtile tt0=4: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s12, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s12                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s12, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s12                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s12, 128                                 // waveN_stride_bpe=128
v_mul_lo_u32 v13, v13, s12                         // waveId1 * 128
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 128 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+96], v[vgprValuC+97] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+98], v[vgprValuC+99] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // SubtileMGuard > 5? (block fully interior)
s_cbranch_scc1 label_align8_m_done_21              // interior M block -> mask stays -1
s_sub_u32 s14, s8, 64                              // validRows = validM_wave - 64
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 2                             // validRows * 4
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_21:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_21              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_21              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_21:
label_align8_n_done_21:
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 sc1 // orphan tt0=4 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_10:  /// after paired/fallback store tt0=5
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // quick-exit: numValidMBlocks > 6? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N2_end     // quick-exit: M OOB at blockIdxM=6, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // paired store: both M-blocks valid? (MGuard > 7)
s_cbranch_scc0 label_subtile_scalar_fallback_11    // only d0=6 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=6 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_accvgpr_read_b32 v[vgprValuC+104], acc88         // copy acc to vreg[88]
v_accvgpr_read_b32 v[vgprValuC+105], acc89         // copy acc to vreg[89]
v_accvgpr_read_b32 v[vgprValuC+106], acc90         // copy acc to vreg[90]
v_accvgpr_read_b32 v[vgprValuC+107], acc91         // copy acc to vreg[91]
v_accvgpr_read_b32 v[vgprValuC+108], acc92         // copy acc to vreg[92]
v_accvgpr_read_b32 v[vgprValuC+109], acc93         // copy acc to vreg[93]
v_accvgpr_read_b32 v[vgprValuC+110], acc94         // copy acc to vreg[94]
v_accvgpr_read_b32 v[vgprValuC+111], acc95         // copy acc to vreg[95]
v_cvt_pk_bf16_f32 v10, v[vgprValuC+104], v[vgprValuC+105] // sba=0 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+106], v[vgprValuC+107] // sba=0 tt0=6[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+108], v[vgprValuC+109] // sba=1 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+110], v[vgprValuC+111] // sba=1 tt0=6[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
v_mov_b32 v4, v10 // preserve original output lane
v_mov_b32 v5, v11 // preserve original output lane
v_mov_b32 v6, v12 // preserve original output lane
v_mov_b32 v7, v13 // preserve original output lane
v_permlane32_swap_b32 v10, v10
v_permlane32_swap_b32 v11, v11
v_permlane32_swap_b32 v12, v12
v_permlane32_swap_b32 v13, v13
v_permlane16_swap_b32 v10, v10
v_permlane16_swap_b32 v11, v11
v_permlane16_swap_b32 v12, v12
v_permlane16_swap_b32 v13, v13
s_mov_b32 s62, 0x0000ffff
s_mov_b32 s63, 0xffff0000
v_cndmask_b32 v10, v10, v4, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v11, v11, v5, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v12, v12, v6, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v13, v13, v7, s[62:63] // restore lane groups zero/two
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 8              // SubtileMGuard > 8? (block fully interior)
s_cbranch_scc1 label_align8_m_done_22              // interior M block -> mask stays -1
s_sub_u32 s14, s8, 96                              // validRows = validM_wave - 96
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 1                             // validRows * 2
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_22:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_22              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_22              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_22:
label_align8_n_done_22:
// register-only permutation: no LDS completion wait

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 sc1 // 16bit paired dwordx4 store tt0=6,7
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_11             // skip scalar fallback
label_subtile_scalar_fallback_11:  /// scalar fallback for d0=6 when d0=7 is OOB
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]
v_accvgpr_read_b32 v[vgprValuC+24], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+25], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+26], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+27], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+28], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+29], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+30], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+31], acc15          // copy acc to vreg[15]
v_accvgpr_read_b32 v[vgprValuC+32], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+33], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+34], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+35], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+36], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+37], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+38], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+39], acc23          // copy acc to vreg[23]
v_accvgpr_read_b32 v[vgprValuC+40], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+41], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+42], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+43], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+44], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+45], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+46], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+47], acc31          // copy acc to vreg[31]
v_accvgpr_read_b32 v[vgprValuC+48], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+49], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+50], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+51], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+52], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+53], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+54], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+55], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+56], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+57], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+58], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+59], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+60], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+61], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+62], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+63], acc47          // copy acc to vreg[47]
v_accvgpr_read_b32 v[vgprValuC+64], acc48          // copy acc to vreg[48]
v_accvgpr_read_b32 v[vgprValuC+65], acc49          // copy acc to vreg[49]
v_accvgpr_read_b32 v[vgprValuC+66], acc50          // copy acc to vreg[50]
v_accvgpr_read_b32 v[vgprValuC+67], acc51          // copy acc to vreg[51]
v_accvgpr_read_b32 v[vgprValuC+68], acc52          // copy acc to vreg[52]
v_accvgpr_read_b32 v[vgprValuC+69], acc53          // copy acc to vreg[53]
v_accvgpr_read_b32 v[vgprValuC+70], acc54          // copy acc to vreg[54]
v_accvgpr_read_b32 v[vgprValuC+71], acc55          // copy acc to vreg[55]
v_accvgpr_read_b32 v[vgprValuC+72], acc56          // copy acc to vreg[56]
v_accvgpr_read_b32 v[vgprValuC+73], acc57          // copy acc to vreg[57]
v_accvgpr_read_b32 v[vgprValuC+74], acc58          // copy acc to vreg[58]
v_accvgpr_read_b32 v[vgprValuC+75], acc59          // copy acc to vreg[59]
v_accvgpr_read_b32 v[vgprValuC+76], acc60          // copy acc to vreg[60]
v_accvgpr_read_b32 v[vgprValuC+77], acc61          // copy acc to vreg[61]
v_accvgpr_read_b32 v[vgprValuC+78], acc62          // copy acc to vreg[62]
v_accvgpr_read_b32 v[vgprValuC+79], acc63          // copy acc to vreg[63]
v_accvgpr_read_b32 v[vgprValuC+80], acc64          // copy acc to vreg[64]
v_accvgpr_read_b32 v[vgprValuC+81], acc65          // copy acc to vreg[65]
v_accvgpr_read_b32 v[vgprValuC+82], acc66          // copy acc to vreg[66]
v_accvgpr_read_b32 v[vgprValuC+83], acc67          // copy acc to vreg[67]
v_accvgpr_read_b32 v[vgprValuC+84], acc68          // copy acc to vreg[68]
v_accvgpr_read_b32 v[vgprValuC+85], acc69          // copy acc to vreg[69]
v_accvgpr_read_b32 v[vgprValuC+86], acc70          // copy acc to vreg[70]
v_accvgpr_read_b32 v[vgprValuC+87], acc71          // copy acc to vreg[71]
v_accvgpr_read_b32 v[vgprValuC+88], acc72          // copy acc to vreg[72]
v_accvgpr_read_b32 v[vgprValuC+89], acc73          // copy acc to vreg[73]
v_accvgpr_read_b32 v[vgprValuC+90], acc74          // copy acc to vreg[74]
v_accvgpr_read_b32 v[vgprValuC+91], acc75          // copy acc to vreg[75]
v_accvgpr_read_b32 v[vgprValuC+92], acc76          // copy acc to vreg[76]
v_accvgpr_read_b32 v[vgprValuC+93], acc77          // copy acc to vreg[77]
v_accvgpr_read_b32 v[vgprValuC+94], acc78          // copy acc to vreg[78]
v_accvgpr_read_b32 v[vgprValuC+95], acc79          // copy acc to vreg[79]
v_accvgpr_read_b32 v[vgprValuC+96], acc80          // copy acc to vreg[80]
v_accvgpr_read_b32 v[vgprValuC+97], acc81          // copy acc to vreg[81]
v_accvgpr_read_b32 v[vgprValuC+98], acc82          // copy acc to vreg[82]
v_accvgpr_read_b32 v[vgprValuC+99], acc83          // copy acc to vreg[83]
v_accvgpr_read_b32 v[vgprValuC+100], acc84         // copy acc to vreg[84]
v_accvgpr_read_b32 v[vgprValuC+101], acc85         // copy acc to vreg[85]
v_accvgpr_read_b32 v[vgprValuC+102], acc86         // copy acc to vreg[86]
v_accvgpr_read_b32 v[vgprValuC+103], acc87         // copy acc to vreg[87]
v_accvgpr_read_b32 v[vgprValuC+104], acc88         // copy acc to vreg[88]
v_accvgpr_read_b32 v[vgprValuC+105], acc89         // copy acc to vreg[89]
v_accvgpr_read_b32 v[vgprValuC+106], acc90         // copy acc to vreg[90]
v_accvgpr_read_b32 v[vgprValuC+107], acc91         // copy acc to vreg[91]
v_accvgpr_read_b32 v[vgprValuC+108], acc92         // copy acc to vreg[92]
v_accvgpr_read_b32 v[vgprValuC+109], acc93         // copy acc to vreg[93]
v_accvgpr_read_b32 v[vgprValuC+110], acc94         // copy acc to vreg[94]
v_accvgpr_read_b32 v[vgprValuC+111], acc95         // copy acc to vreg[95]

/* bf16 orphan subtile tt0=6: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s12, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s12                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s12, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s12                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s12, 128                                 // waveN_stride_bpe=128
v_mul_lo_u32 v13, v13, s12                         // waveId1 * 128
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 128 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+104], v[vgprValuC+105] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+106], v[vgprValuC+107] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // SubtileMGuard > 7? (block fully interior)
s_cbranch_scc1 label_align8_m_done_23              // interior M block -> mask stays -1
s_sub_u32 s14, s8, 96                              // validRows = validM_wave - 96
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 2                             // validRows * 4
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_23:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_23              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_23              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_23:
label_align8_n_done_23:
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 sc1 // orphan tt0=6 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_11:  /// after paired/fallback store tt0=7
label_subtile_skip_store_N2_end:  /// end of N group blockIdxN=2 (M cbranch target)
label_subtile_all_stores_end:  /// end of all subtile NonEdge D stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #1 (d1,d0,vc1,vc0) = */
/*    (3,0,0,0:vw4); (3,1,0,0:vw4); (3,2,0,0:vw4); (3,3,0,0:vw4); (3,4,0,0:vw4); (3,5,0,0:vw4); (3,6,0,0:vw4); (3,7,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
/* (d1,vc1,d0,vc0)=(3,0,1,0) */
/* (d1,vc1,d0,vc0)=(3,0,2,0) */
/* (d1,vc1,d0,vc0)=(3,0,3,0) */
/* (d1,vc1,d0,vc0)=(3,0,4,0) */
/* (d1,vc1,d0,vc0)=(3,0,5,0) */
/* (d1,vc1,d0,vc0)=(3,0,6,0) */
/* (d1,vc1,d0,vc0)=(3,0,7,0) */

/* rC *= alpha batchElements=[(3, 0, 0, 0), (3, 1, 0, 0), (3, 2, 0, 0), (3, 3, 0, 0), (3, 4, 0, 0), (3, 5, 0, 0), (3, 6, 0, 0), (3, 7, 0, 0)] */
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+16:vgprValuC+16+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+18:vgprValuC+18+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+20:vgprValuC+20+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+22:vgprValuC+22+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+24:vgprValuC+24+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+24:vgprValuC+24+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+26:vgprValuC+26+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+26:vgprValuC+26+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+36:vgprValuC+36+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+36:vgprValuC+36+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+38:vgprValuC+38+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+38:vgprValuC+38+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+40:vgprValuC+40+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+40:vgprValuC+40+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+42:vgprValuC+42+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+42:vgprValuC+42+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+44:vgprValuC+44+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+44:vgprValuC+44+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+46:vgprValuC+46+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+46:vgprValuC+46+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16

/* 16bit dwordx4 UseSubtileImpl: compute ds_permute partner-lane address */
v_and_b32 v10, 63, v[vgprSerial]                   // lane_id & (WS-1)
v_and_b32 v14, 63, v[vgprSerial]                   // copy of lane_id
s_nop 0 // hazscan: valu-permlane
v_permlane32_swap_b32 v10, v10                     // lane XOR 32 swap
s_nop 0                                            // delay after v_permlane32_swap
s_nop 0 // hazscan: valu-permlane
v_permlane16_swap_b32 v10, v10                     // lane XOR 16 swap
s_mov_b32 s62, 0x0000ffff                          // select lanes 0-15, 32-47
s_mov_b32 s63, 0xffff0000
v_cndmask_b32 v10, v10, v14, s[62:63]              // restore original lane_id for selected lanes
v_lshlrev_b32 v14, 2, v10                          // partner_lane * 4 = ds_permute byte addr

/* 16bit dwordx4: pre-compute lane_group*8 row-byte correction */
v_and_b32 v15, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v15, 4, v15                          // lane_group = lane_id >> 4
v_lshlrev_b32 v15, 3, v15                          // vgprLaneGroupDelta = lane_group * 8
s_mul_i32 s12, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s12        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // quick-exit: clamped > 48? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_1      // quick-exit: N OOB at blockIdxN=3, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N3_end     // quick-exit: M OOB at blockIdxM=0, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // paired store: both M-blocks valid? (MGuard > 1)
s_cbranch_scc0 label_subtile_scalar_fallback_12    // only d0=0 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=0 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_accvgpr_read_b32 v[vgprValuC+16], acc96          // copy acc to vreg[96]
v_accvgpr_read_b32 v[vgprValuC+17], acc97          // copy acc to vreg[97]
v_accvgpr_read_b32 v[vgprValuC+18], acc98          // copy acc to vreg[98]
v_accvgpr_read_b32 v[vgprValuC+19], acc99          // copy acc to vreg[99]
v_accvgpr_read_b32 v[vgprValuC+20], acc100         // copy acc to vreg[100]
v_accvgpr_read_b32 v[vgprValuC+21], acc101         // copy acc to vreg[101]
v_accvgpr_read_b32 v[vgprValuC+22], acc102         // copy acc to vreg[102]
v_accvgpr_read_b32 v[vgprValuC+23], acc103         // copy acc to vreg[103]
v_cvt_pk_bf16_f32 v10, v[vgprValuC+16], v[vgprValuC+17] // sba=0 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+18], v[vgprValuC+19] // sba=0 tt0=0[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+20], v[vgprValuC+21] // sba=1 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+22], v[vgprValuC+23] // sba=1 tt0=0[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
v_mov_b32 v4, v10 // preserve original output lane
v_mov_b32 v5, v11 // preserve original output lane
v_mov_b32 v6, v12 // preserve original output lane
v_mov_b32 v7, v13 // preserve original output lane
v_permlane32_swap_b32 v10, v10
v_permlane32_swap_b32 v11, v11
v_permlane32_swap_b32 v12, v12
v_permlane32_swap_b32 v13, v13
v_permlane16_swap_b32 v10, v10
v_permlane16_swap_b32 v11, v11
v_permlane16_swap_b32 v12, v12
v_permlane16_swap_b32 v13, v13
s_mov_b32 s62, 0x0000ffff
s_mov_b32 s63, 0xffff0000
v_cndmask_b32 v10, v10, v4, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v11, v11, v5, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v12, v12, v6, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v13, v13, v7, s[62:63] // restore lane groups zero/two
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // SubtileMGuard > 2? (block fully interior)
s_cbranch_scc1 label_align8_m_done_24              // interior M block -> mask stays -1
s_lshl_b32 s14, s8, 1                              // validM_wave * 2
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_24:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // clamped > 64? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_24              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_24              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_24:
label_align8_n_done_24:
// register-only permutation: no LDS completion wait

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // 16bit paired dwordx4 store tt0=0,1
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_12             // skip scalar fallback
label_subtile_scalar_fallback_12:  /// scalar fallback for d0=0 when d0=1 is OOB
v_accvgpr_read_b32 v[vgprValuC+16], acc96          // copy acc to vreg[96]
v_accvgpr_read_b32 v[vgprValuC+17], acc97          // copy acc to vreg[97]
v_accvgpr_read_b32 v[vgprValuC+18], acc98          // copy acc to vreg[98]
v_accvgpr_read_b32 v[vgprValuC+19], acc99          // copy acc to vreg[99]
v_accvgpr_read_b32 v[vgprValuC+20], acc100         // copy acc to vreg[100]
v_accvgpr_read_b32 v[vgprValuC+21], acc101         // copy acc to vreg[101]
v_accvgpr_read_b32 v[vgprValuC+22], acc102         // copy acc to vreg[102]
v_accvgpr_read_b32 v[vgprValuC+23], acc103         // copy acc to vreg[103]
v_accvgpr_read_b32 v[vgprValuC+24], acc104         // copy acc to vreg[104]
v_accvgpr_read_b32 v[vgprValuC+25], acc105         // copy acc to vreg[105]
v_accvgpr_read_b32 v[vgprValuC+26], acc106         // copy acc to vreg[106]
v_accvgpr_read_b32 v[vgprValuC+27], acc107         // copy acc to vreg[107]
v_accvgpr_read_b32 v[vgprValuC+28], acc108         // copy acc to vreg[108]
v_accvgpr_read_b32 v[vgprValuC+29], acc109         // copy acc to vreg[109]
v_accvgpr_read_b32 v[vgprValuC+30], acc110         // copy acc to vreg[110]
v_accvgpr_read_b32 v[vgprValuC+31], acc111         // copy acc to vreg[111]
v_accvgpr_read_b32 v[vgprValuC+32], acc112         // copy acc to vreg[112]
v_accvgpr_read_b32 v[vgprValuC+33], acc113         // copy acc to vreg[113]
v_accvgpr_read_b32 v[vgprValuC+34], acc114         // copy acc to vreg[114]
v_accvgpr_read_b32 v[vgprValuC+35], acc115         // copy acc to vreg[115]
v_accvgpr_read_b32 v[vgprValuC+36], acc116         // copy acc to vreg[116]
v_accvgpr_read_b32 v[vgprValuC+37], acc117         // copy acc to vreg[117]
v_accvgpr_read_b32 v[vgprValuC+38], acc118         // copy acc to vreg[118]
v_accvgpr_read_b32 v[vgprValuC+39], acc119         // copy acc to vreg[119]
v_accvgpr_read_b32 v[vgprValuC+40], acc120         // copy acc to vreg[120]
v_accvgpr_read_b32 v[vgprValuC+41], acc121         // copy acc to vreg[121]
v_accvgpr_read_b32 v[vgprValuC+42], acc122         // copy acc to vreg[122]
v_accvgpr_read_b32 v[vgprValuC+43], acc123         // copy acc to vreg[123]
v_accvgpr_read_b32 v[vgprValuC+44], acc124         // copy acc to vreg[124]
v_accvgpr_read_b32 v[vgprValuC+45], acc125         // copy acc to vreg[125]
v_accvgpr_read_b32 v[vgprValuC+46], acc126         // copy acc to vreg[126]
v_accvgpr_read_b32 v[vgprValuC+47], acc127         // copy acc to vreg[127]

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s12, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s12                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s12, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s12                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s12, 128                                 // waveN_stride_bpe=128
v_mul_lo_u32 v13, v13, s12                         // waveId1 * 128
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 128 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+16], v[vgprValuC+17] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+18], v[vgprValuC+19] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_25              // interior M block -> mask stays -1
s_lshl_b32 s14, s8, 2                              // validM_wave * 4
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_25:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // clamped > 64? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_25              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_25              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_25:
label_align8_n_done_25:
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_12:  /// after paired/fallback store tt0=1
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // quick-exit: numValidMBlocks > 2? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N3_end     // quick-exit: M OOB at blockIdxM=2, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // paired store: both M-blocks valid? (MGuard > 3)
s_cbranch_scc0 label_subtile_scalar_fallback_13    // only d0=2 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=2 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_accvgpr_read_b32 v[vgprValuC+24], acc104         // copy acc to vreg[104]
v_accvgpr_read_b32 v[vgprValuC+25], acc105         // copy acc to vreg[105]
v_accvgpr_read_b32 v[vgprValuC+26], acc106         // copy acc to vreg[106]
v_accvgpr_read_b32 v[vgprValuC+27], acc107         // copy acc to vreg[107]
v_accvgpr_read_b32 v[vgprValuC+28], acc108         // copy acc to vreg[108]
v_accvgpr_read_b32 v[vgprValuC+29], acc109         // copy acc to vreg[109]
v_accvgpr_read_b32 v[vgprValuC+30], acc110         // copy acc to vreg[110]
v_accvgpr_read_b32 v[vgprValuC+31], acc111         // copy acc to vreg[111]
v_cvt_pk_bf16_f32 v10, v[vgprValuC+24], v[vgprValuC+25] // sba=0 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+26], v[vgprValuC+27] // sba=0 tt0=2[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+28], v[vgprValuC+29] // sba=1 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+30], v[vgprValuC+31] // sba=1 tt0=2[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
v_mov_b32 v4, v10 // preserve original output lane
v_mov_b32 v5, v11 // preserve original output lane
v_mov_b32 v6, v12 // preserve original output lane
v_mov_b32 v7, v13 // preserve original output lane
v_permlane32_swap_b32 v10, v10
v_permlane32_swap_b32 v11, v11
v_permlane32_swap_b32 v12, v12
v_permlane32_swap_b32 v13, v13
v_permlane16_swap_b32 v10, v10
v_permlane16_swap_b32 v11, v11
v_permlane16_swap_b32 v12, v12
v_permlane16_swap_b32 v13, v13
s_mov_b32 s62, 0x0000ffff
s_mov_b32 s63, 0xffff0000
v_cndmask_b32 v10, v10, v4, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v11, v11, v5, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v12, v12, v6, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v13, v13, v7, s[62:63] // restore lane groups zero/two
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // SubtileMGuard > 4? (block fully interior)
s_cbranch_scc1 label_align8_m_done_26              // interior M block -> mask stays -1
s_sub_u32 s14, s8, 32                              // validRows = validM_wave - 32
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 1                             // validRows * 2
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_26:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // clamped > 64? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_26              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_26              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_26:
label_align8_n_done_26:
// register-only permutation: no LDS completion wait

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 sc1 // 16bit paired dwordx4 store tt0=2,3
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_13             // skip scalar fallback
label_subtile_scalar_fallback_13:  /// scalar fallback for d0=2 when d0=3 is OOB
v_accvgpr_read_b32 v[vgprValuC+16], acc96          // copy acc to vreg[96]
v_accvgpr_read_b32 v[vgprValuC+17], acc97          // copy acc to vreg[97]
v_accvgpr_read_b32 v[vgprValuC+18], acc98          // copy acc to vreg[98]
v_accvgpr_read_b32 v[vgprValuC+19], acc99          // copy acc to vreg[99]
v_accvgpr_read_b32 v[vgprValuC+20], acc100         // copy acc to vreg[100]
v_accvgpr_read_b32 v[vgprValuC+21], acc101         // copy acc to vreg[101]
v_accvgpr_read_b32 v[vgprValuC+22], acc102         // copy acc to vreg[102]
v_accvgpr_read_b32 v[vgprValuC+23], acc103         // copy acc to vreg[103]
v_accvgpr_read_b32 v[vgprValuC+24], acc104         // copy acc to vreg[104]
v_accvgpr_read_b32 v[vgprValuC+25], acc105         // copy acc to vreg[105]
v_accvgpr_read_b32 v[vgprValuC+26], acc106         // copy acc to vreg[106]
v_accvgpr_read_b32 v[vgprValuC+27], acc107         // copy acc to vreg[107]
v_accvgpr_read_b32 v[vgprValuC+28], acc108         // copy acc to vreg[108]
v_accvgpr_read_b32 v[vgprValuC+29], acc109         // copy acc to vreg[109]
v_accvgpr_read_b32 v[vgprValuC+30], acc110         // copy acc to vreg[110]
v_accvgpr_read_b32 v[vgprValuC+31], acc111         // copy acc to vreg[111]
v_accvgpr_read_b32 v[vgprValuC+32], acc112         // copy acc to vreg[112]
v_accvgpr_read_b32 v[vgprValuC+33], acc113         // copy acc to vreg[113]
v_accvgpr_read_b32 v[vgprValuC+34], acc114         // copy acc to vreg[114]
v_accvgpr_read_b32 v[vgprValuC+35], acc115         // copy acc to vreg[115]
v_accvgpr_read_b32 v[vgprValuC+36], acc116         // copy acc to vreg[116]
v_accvgpr_read_b32 v[vgprValuC+37], acc117         // copy acc to vreg[117]
v_accvgpr_read_b32 v[vgprValuC+38], acc118         // copy acc to vreg[118]
v_accvgpr_read_b32 v[vgprValuC+39], acc119         // copy acc to vreg[119]
v_accvgpr_read_b32 v[vgprValuC+40], acc120         // copy acc to vreg[120]
v_accvgpr_read_b32 v[vgprValuC+41], acc121         // copy acc to vreg[121]
v_accvgpr_read_b32 v[vgprValuC+42], acc122         // copy acc to vreg[122]
v_accvgpr_read_b32 v[vgprValuC+43], acc123         // copy acc to vreg[123]
v_accvgpr_read_b32 v[vgprValuC+44], acc124         // copy acc to vreg[124]
v_accvgpr_read_b32 v[vgprValuC+45], acc125         // copy acc to vreg[125]
v_accvgpr_read_b32 v[vgprValuC+46], acc126         // copy acc to vreg[126]
v_accvgpr_read_b32 v[vgprValuC+47], acc127         // copy acc to vreg[127]

/* bf16 orphan subtile tt0=2: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s12, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s12                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s12, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s12                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s12, 128                                 // waveN_stride_bpe=128
v_mul_lo_u32 v13, v13, s12                         // waveId1 * 128
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 128 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+24], v[vgprValuC+25] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+26], v[vgprValuC+27] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // SubtileMGuard > 3? (block fully interior)
s_cbranch_scc1 label_align8_m_done_27              // interior M block -> mask stays -1
s_sub_u32 s14, s8, 32                              // validRows = validM_wave - 32
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 2                             // validRows * 4
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_27:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // clamped > 64? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_27              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_27              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_27:
label_align8_n_done_27:
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 sc1 // orphan tt0=2 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_13:  /// after paired/fallback store tt0=3
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // quick-exit: numValidMBlocks > 4? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N3_end     // quick-exit: M OOB at blockIdxM=4, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // paired store: both M-blocks valid? (MGuard > 5)
s_cbranch_scc0 label_subtile_scalar_fallback_14    // only d0=4 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=4 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_accvgpr_read_b32 v[vgprValuC+32], acc112         // copy acc to vreg[112]
v_accvgpr_read_b32 v[vgprValuC+33], acc113         // copy acc to vreg[113]
v_accvgpr_read_b32 v[vgprValuC+34], acc114         // copy acc to vreg[114]
v_accvgpr_read_b32 v[vgprValuC+35], acc115         // copy acc to vreg[115]
v_accvgpr_read_b32 v[vgprValuC+36], acc116         // copy acc to vreg[116]
v_accvgpr_read_b32 v[vgprValuC+37], acc117         // copy acc to vreg[117]
v_accvgpr_read_b32 v[vgprValuC+38], acc118         // copy acc to vreg[118]
v_accvgpr_read_b32 v[vgprValuC+39], acc119         // copy acc to vreg[119]
v_cvt_pk_bf16_f32 v10, v[vgprValuC+32], v[vgprValuC+33] // sba=0 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+34], v[vgprValuC+35] // sba=0 tt0=4[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+36], v[vgprValuC+37] // sba=1 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+38], v[vgprValuC+39] // sba=1 tt0=4[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
v_mov_b32 v4, v10 // preserve original output lane
v_mov_b32 v5, v11 // preserve original output lane
v_mov_b32 v6, v12 // preserve original output lane
v_mov_b32 v7, v13 // preserve original output lane
v_permlane32_swap_b32 v10, v10
v_permlane32_swap_b32 v11, v11
v_permlane32_swap_b32 v12, v12
v_permlane32_swap_b32 v13, v13
v_permlane16_swap_b32 v10, v10
v_permlane16_swap_b32 v11, v11
v_permlane16_swap_b32 v12, v12
v_permlane16_swap_b32 v13, v13
s_mov_b32 s62, 0x0000ffff
s_mov_b32 s63, 0xffff0000
v_cndmask_b32 v10, v10, v4, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v11, v11, v5, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v12, v12, v6, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v13, v13, v7, s[62:63] // restore lane groups zero/two
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // SubtileMGuard > 6? (block fully interior)
s_cbranch_scc1 label_align8_m_done_28              // interior M block -> mask stays -1
s_sub_u32 s14, s8, 64                              // validRows = validM_wave - 64
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 1                             // validRows * 2
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_28:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // clamped > 64? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_28              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_28              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_28:
label_align8_n_done_28:
// register-only permutation: no LDS completion wait

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 sc1 // 16bit paired dwordx4 store tt0=4,5
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_14             // skip scalar fallback
label_subtile_scalar_fallback_14:  /// scalar fallback for d0=4 when d0=5 is OOB
v_accvgpr_read_b32 v[vgprValuC+16], acc96          // copy acc to vreg[96]
v_accvgpr_read_b32 v[vgprValuC+17], acc97          // copy acc to vreg[97]
v_accvgpr_read_b32 v[vgprValuC+18], acc98          // copy acc to vreg[98]
v_accvgpr_read_b32 v[vgprValuC+19], acc99          // copy acc to vreg[99]
v_accvgpr_read_b32 v[vgprValuC+20], acc100         // copy acc to vreg[100]
v_accvgpr_read_b32 v[vgprValuC+21], acc101         // copy acc to vreg[101]
v_accvgpr_read_b32 v[vgprValuC+22], acc102         // copy acc to vreg[102]
v_accvgpr_read_b32 v[vgprValuC+23], acc103         // copy acc to vreg[103]
v_accvgpr_read_b32 v[vgprValuC+24], acc104         // copy acc to vreg[104]
v_accvgpr_read_b32 v[vgprValuC+25], acc105         // copy acc to vreg[105]
v_accvgpr_read_b32 v[vgprValuC+26], acc106         // copy acc to vreg[106]
v_accvgpr_read_b32 v[vgprValuC+27], acc107         // copy acc to vreg[107]
v_accvgpr_read_b32 v[vgprValuC+28], acc108         // copy acc to vreg[108]
v_accvgpr_read_b32 v[vgprValuC+29], acc109         // copy acc to vreg[109]
v_accvgpr_read_b32 v[vgprValuC+30], acc110         // copy acc to vreg[110]
v_accvgpr_read_b32 v[vgprValuC+31], acc111         // copy acc to vreg[111]
v_accvgpr_read_b32 v[vgprValuC+32], acc112         // copy acc to vreg[112]
v_accvgpr_read_b32 v[vgprValuC+33], acc113         // copy acc to vreg[113]
v_accvgpr_read_b32 v[vgprValuC+34], acc114         // copy acc to vreg[114]
v_accvgpr_read_b32 v[vgprValuC+35], acc115         // copy acc to vreg[115]
v_accvgpr_read_b32 v[vgprValuC+36], acc116         // copy acc to vreg[116]
v_accvgpr_read_b32 v[vgprValuC+37], acc117         // copy acc to vreg[117]
v_accvgpr_read_b32 v[vgprValuC+38], acc118         // copy acc to vreg[118]
v_accvgpr_read_b32 v[vgprValuC+39], acc119         // copy acc to vreg[119]
v_accvgpr_read_b32 v[vgprValuC+40], acc120         // copy acc to vreg[120]
v_accvgpr_read_b32 v[vgprValuC+41], acc121         // copy acc to vreg[121]
v_accvgpr_read_b32 v[vgprValuC+42], acc122         // copy acc to vreg[122]
v_accvgpr_read_b32 v[vgprValuC+43], acc123         // copy acc to vreg[123]
v_accvgpr_read_b32 v[vgprValuC+44], acc124         // copy acc to vreg[124]
v_accvgpr_read_b32 v[vgprValuC+45], acc125         // copy acc to vreg[125]
v_accvgpr_read_b32 v[vgprValuC+46], acc126         // copy acc to vreg[126]
v_accvgpr_read_b32 v[vgprValuC+47], acc127         // copy acc to vreg[127]

/* bf16 orphan subtile tt0=4: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s12, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s12                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s12, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s12                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s12, 128                                 // waveN_stride_bpe=128
v_mul_lo_u32 v13, v13, s12                         // waveId1 * 128
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 128 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+32], v[vgprValuC+33] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+34], v[vgprValuC+35] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // SubtileMGuard > 5? (block fully interior)
s_cbranch_scc1 label_align8_m_done_29              // interior M block -> mask stays -1
s_sub_u32 s14, s8, 64                              // validRows = validM_wave - 64
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 2                             // validRows * 4
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_29:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // clamped > 64? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_29              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_29              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_29:
label_align8_n_done_29:
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 sc1 // orphan tt0=4 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_14:  /// after paired/fallback store tt0=5
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // quick-exit: numValidMBlocks > 6? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N3_end     // quick-exit: M OOB at blockIdxM=6, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // paired store: both M-blocks valid? (MGuard > 7)
s_cbranch_scc0 label_subtile_scalar_fallback_15    // only d0=6 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=6 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_accvgpr_read_b32 v[vgprValuC+40], acc120         // copy acc to vreg[120]
v_accvgpr_read_b32 v[vgprValuC+41], acc121         // copy acc to vreg[121]
v_accvgpr_read_b32 v[vgprValuC+42], acc122         // copy acc to vreg[122]
v_accvgpr_read_b32 v[vgprValuC+43], acc123         // copy acc to vreg[123]
v_accvgpr_read_b32 v[vgprValuC+44], acc124         // copy acc to vreg[124]
v_accvgpr_read_b32 v[vgprValuC+45], acc125         // copy acc to vreg[125]
v_accvgpr_read_b32 v[vgprValuC+46], acc126         // copy acc to vreg[126]
v_accvgpr_read_b32 v[vgprValuC+47], acc127         // copy acc to vreg[127]
v_cvt_pk_bf16_f32 v10, v[vgprValuC+40], v[vgprValuC+41] // sba=0 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+42], v[vgprValuC+43] // sba=0 tt0=6[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+44], v[vgprValuC+45] // sba=1 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+46], v[vgprValuC+47] // sba=1 tt0=6[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
v_mov_b32 v4, v10 // preserve original output lane
v_mov_b32 v5, v11 // preserve original output lane
v_mov_b32 v6, v12 // preserve original output lane
v_mov_b32 v7, v13 // preserve original output lane
v_permlane32_swap_b32 v10, v10
v_permlane32_swap_b32 v11, v11
v_permlane32_swap_b32 v12, v12
v_permlane32_swap_b32 v13, v13
v_permlane16_swap_b32 v10, v10
v_permlane16_swap_b32 v11, v11
v_permlane16_swap_b32 v12, v12
v_permlane16_swap_b32 v13, v13
s_mov_b32 s62, 0x0000ffff
s_mov_b32 s63, 0xffff0000
v_cndmask_b32 v10, v10, v4, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v11, v11, v5, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v12, v12, v6, s[62:63] // restore lane groups zero/two
v_cndmask_b32 v13, v13, v7, s[62:63] // restore lane groups zero/two
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 8              // SubtileMGuard > 8? (block fully interior)
s_cbranch_scc1 label_align8_m_done_30              // interior M block -> mask stays -1
s_sub_u32 s14, s8, 96                              // validRows = validM_wave - 96
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 1                             // validRows * 2
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_30:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // clamped > 64? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_30              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_30              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_30:
label_align8_n_done_30:
// register-only permutation: no LDS completion wait

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 sc1 // 16bit paired dwordx4 store tt0=6,7
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_15             // skip scalar fallback
label_subtile_scalar_fallback_15:  /// scalar fallback for d0=6 when d0=7 is OOB
v_accvgpr_read_b32 v[vgprValuC+16], acc96          // copy acc to vreg[96]
v_accvgpr_read_b32 v[vgprValuC+17], acc97          // copy acc to vreg[97]
v_accvgpr_read_b32 v[vgprValuC+18], acc98          // copy acc to vreg[98]
v_accvgpr_read_b32 v[vgprValuC+19], acc99          // copy acc to vreg[99]
v_accvgpr_read_b32 v[vgprValuC+20], acc100         // copy acc to vreg[100]
v_accvgpr_read_b32 v[vgprValuC+21], acc101         // copy acc to vreg[101]
v_accvgpr_read_b32 v[vgprValuC+22], acc102         // copy acc to vreg[102]
v_accvgpr_read_b32 v[vgprValuC+23], acc103         // copy acc to vreg[103]
v_accvgpr_read_b32 v[vgprValuC+24], acc104         // copy acc to vreg[104]
v_accvgpr_read_b32 v[vgprValuC+25], acc105         // copy acc to vreg[105]
v_accvgpr_read_b32 v[vgprValuC+26], acc106         // copy acc to vreg[106]
v_accvgpr_read_b32 v[vgprValuC+27], acc107         // copy acc to vreg[107]
v_accvgpr_read_b32 v[vgprValuC+28], acc108         // copy acc to vreg[108]
v_accvgpr_read_b32 v[vgprValuC+29], acc109         // copy acc to vreg[109]
v_accvgpr_read_b32 v[vgprValuC+30], acc110         // copy acc to vreg[110]
v_accvgpr_read_b32 v[vgprValuC+31], acc111         // copy acc to vreg[111]
v_accvgpr_read_b32 v[vgprValuC+32], acc112         // copy acc to vreg[112]
v_accvgpr_read_b32 v[vgprValuC+33], acc113         // copy acc to vreg[113]
v_accvgpr_read_b32 v[vgprValuC+34], acc114         // copy acc to vreg[114]
v_accvgpr_read_b32 v[vgprValuC+35], acc115         // copy acc to vreg[115]
v_accvgpr_read_b32 v[vgprValuC+36], acc116         // copy acc to vreg[116]
v_accvgpr_read_b32 v[vgprValuC+37], acc117         // copy acc to vreg[117]
v_accvgpr_read_b32 v[vgprValuC+38], acc118         // copy acc to vreg[118]
v_accvgpr_read_b32 v[vgprValuC+39], acc119         // copy acc to vreg[119]
v_accvgpr_read_b32 v[vgprValuC+40], acc120         // copy acc to vreg[120]
v_accvgpr_read_b32 v[vgprValuC+41], acc121         // copy acc to vreg[121]
v_accvgpr_read_b32 v[vgprValuC+42], acc122         // copy acc to vreg[122]
v_accvgpr_read_b32 v[vgprValuC+43], acc123         // copy acc to vreg[123]
v_accvgpr_read_b32 v[vgprValuC+44], acc124         // copy acc to vreg[124]
v_accvgpr_read_b32 v[vgprValuC+45], acc125         // copy acc to vreg[125]
v_accvgpr_read_b32 v[vgprValuC+46], acc126         // copy acc to vreg[126]
v_accvgpr_read_b32 v[vgprValuC+47], acc127         // copy acc to vreg[127]

/* bf16 orphan subtile tt0=6: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s12, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s12                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s12, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s12                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s12, 128                                 // waveN_stride_bpe=128
v_mul_lo_u32 v13, v13, s12                         // waveId1 * 128
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 128 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+40], v[vgprValuC+41] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+42], v[vgprValuC+43] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[12:13], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // SubtileMGuard > 7? (block fully interior)
s_cbranch_scc1 label_align8_m_done_31              // interior M block -> mask stays -1
s_sub_u32 s14, s8, 96                              // validRows = validM_wave - 96
s_cselect_b32 s14, 0, s14                          // clamp to 0
s_lshl_b32 s14, s14, 2                             // validRows * 4
s_sub_u32 s14, 64, s14                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[12:13], -1, s14                       // M mask = -1 >> shiftAmt
label_align8_m_done_31:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // clamped > 64? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_31              // interior N block -> mask unchanged
s_and_b32 s14, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_31              // partialN==0 -> full 16-col block
s_lshl_b32 s14, 1, s14                             // 1 << partialN
s_sub_u32 s14, s14, 1                              // (1 << partialN) - 1
s_lshl_b32 s15, s14, 16                            // replicate to hi16
s_or_b32 s14, s14, s15                             // N mask word = lo16 | hi16
s_and_b32 s12, s12, s14                            // mask_lo &= N mask
s_and_b32 s13, s13, s14                            // mask_hi &= N mask
label_align8_n_full_31:
label_align8_n_done_31:
s_mov_b64 exec, s[12:13]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 sc1 // orphan tt0=6 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_15:  /// after paired/fallback store tt0=7
label_subtile_skip_store_N3_end:  /// end of N group blockIdxN=3 (M cbranch target)
label_subtile_all_stores_end_1:  /// end of all subtile NonEdge D stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End_1                            // jump to end
label_GW_B0_FD0_VW4_GSU1_NonEdgeEnd:
label_GW_B0_FD0_VW4_GSU1_Then:
// edge store (deferred)
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s14, label_GW_B0_FD0_VW4_Then_Deferred_1, 4 // target branch offset
s_cmp_ge_i32 s14, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_3             // jump when positive
s_abs_i32 s14, s14                                 // abs offset
s_sub_u32 s12, s12, s14                            // sub target branch offset
s_subb_u32 s13, s13, 0                             // sub high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_1
label_ThenDeferredDir_3:
s_add_u32 s12, s12, s14                            // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_1
/* ============================================================ */
/*  Edge store B0 FD0 VW4 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_FD0_VW4_Then_Deferred_Return_1:
// jump to end
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s12, label_GW_End_1, 4                   // target branch offset
s_cmp_ge_i32 s12, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_3       // jump when positive
s_abs_i32 s12, s12                                 // abs offset
s_sub_u32 s8, s8, s12                              // sub target branch offset
s_subb_u32 s9, s9, 0                               // sub high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End_1
label_ThenDeferredReturnDir_3:
s_add_u32 s8, s8, s12                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End_1
label_GW_B0_FD0_VW4_GSU1_Else:
label_GW_B0_FD0_VW1_GSU1_Else:
label_GW_B0_FD0_VW1_GSU1_Then:
// edge store (deferred)
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s14, label_GW_B0_FD0_VW1_Then_Deferred_1, 4 // target branch offset
s_cmp_ge_i32 s14, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_2             // jump when positive
s_abs_i32 s14, s14                                 // abs offset
s_sub_u32 s12, s12, s14                            // sub target branch offset
s_subb_u32 s13, s13, 0                             // sub high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_1
label_ThenDeferredDir_2:
s_add_u32 s12, s12, s14                            // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_1
/* ============================================================ */
/*  Edge store B0 FD0 VW1 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_FD0_VW1_Then_Deferred_Return_1:
// jump to end
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s12, label_GW_End_1, 4                   // target branch offset
s_cmp_ge_i32 s12, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_2       // jump when positive
s_abs_i32 s12, s12                                 // abs offset
s_sub_u32 s8, s8, s12                              // sub target branch offset
s_subb_u32 s9, s9, 0                               // sub high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End_1
label_ThenDeferredReturnDir_2:
s_add_u32 s8, s8, s12                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End_1
label_SK_Partials_1:
label_GW_Partials_E0:
// writePartials (deferred)
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s14, label_GW_Partials_E0_Deferred, 4    // target branch offset
s_add_u32 s12, s12, s14                            // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_Partials_E0_Deferred
/* ============================================================ */
/*  WritePartials block deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_Partials_E0_Deferred_Return:
s_branch label_GW_End_1                            // jump to end
label_GW_End_1:
label_PersistentLoopClose:
s_cmp_ge_u32 s[sgprPersistentIteration], s[sgprPersistentIterationEnd] // Check whether assigned work is exhausted
s_cbranch_scc1 label_StaticGrid_CloseDone
s_waitcnt lgkmcnt(0)                               // finish LDS reads before next persistent tile
s_barrier                                          // Sync before persistent re-entry
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s14, label_PersistentLoopStart, 4        // target branch offset
s_abs_i32 s14, s14                                 // abs offset
s_sub_u32 s12, s12, s14                            // sub target branch offset
s_subb_u32 s13, s13, 0                             // sub high and carry
s_setpc_b64 s[12:13]                               // branch to label_PersistentLoopStart
label_StaticGrid_CloseDone:
// persistent loop done, skip deferred blocks
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s14, label_KernelEnd, 4                  // target branch offset
s_add_u32 s12, s12, s14                            // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_KernelEnd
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

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=13 */
s_mov_b64 s[sgprSrdWS:sgprSrdWS+1], s[sgprAddressWS:sgprAddressWS+1]
s_mov_b32 s[sgprSrdWS+2], BufferOOB
s_mov_b32 s[sgprSrdWS+3], Srd127_96

s_mul_i32 s12, 0x40000, s8                         // Offset to correct partials tile (low word)
s_mul_hi_u32 s62, 0x40000, s8                      // partials tile offset (high word) for 64-bit SRD
s_add_u32 s[sgprSrdWS+0], s[sgprSrdWS+0], s12      // add lo to SRD
s_addc_u32 s[sgprSrdWS+1], s[sgprSrdWS+1], s62     // add hi (offset high word + lo carry) to SRD
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 */

/******************************************/
/* Fixup Batch #0 (d1,d0,vc1,vc0) =       */
/*      (0,0,0,0:vw4); (0,1,0,0:vw4); (0,2,0,0:vw4); (0,3,0,0:vw4); (0,4,0,0:vw4); (0,5,0,0:vw4); (0,6,0,0:vw4); (0,7,0,0:vw4); (1,0,0,0:vw4); (1,1,0,0:vw4); (1,2,0,0:vw4); (1,3,0,0:vw4); (1,4,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_lshlrev_b32 v9, 4, v[vgprSerial]                 // v9 = v[vgprSerial] * 16
s_mov_b32 s12, 0                                   // Init sgpr offset
buffer_load_dwordx4 v[72:75], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[76:79], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[80:83], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[84:87], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[88:91], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[92:95], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[96:99], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[100:103], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[104:107], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[108:111], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[112:115], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[116:119], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[120:123], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]
v_accvgpr_read_b32 v[vgprValuC+24], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+25], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+26], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+27], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+28], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+29], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+30], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+31], acc15          // copy acc to vreg[15]
v_accvgpr_read_b32 v[vgprValuC+32], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+33], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+34], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+35], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+36], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+37], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+38], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+39], acc23          // copy acc to vreg[23]
v_accvgpr_read_b32 v[vgprValuC+40], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+41], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+42], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+43], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+44], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+45], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+46], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+47], acc31          // copy acc to vreg[31]
v_accvgpr_read_b32 v[vgprValuC+48], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+49], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+50], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+51], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+52], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+53], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+54], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+55], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+56], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+57], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+58], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+59], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+60], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+61], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+62], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+63], acc47          // copy acc to vreg[47]
v_accvgpr_read_b32 v[vgprValuC+64], acc48          // copy acc to vreg[48]
v_accvgpr_read_b32 v[vgprValuC+65], acc49          // copy acc to vreg[49]
v_accvgpr_read_b32 v[vgprValuC+66], acc50          // copy acc to vreg[50]
v_accvgpr_read_b32 v[vgprValuC+67], acc51          // copy acc to vreg[51]
s_nop 1                                            // 2 wait states required before reading vgpr

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16

s_waitcnt vmcnt(12)                                // wait C (interleaved) 12 = 13 - 0 + 0 - 1
v_add_f32 v[vgprValuC+16], v[vgprValuC+16], v72    // accum partials
v_add_f32 v[vgprValuC+17], v[vgprValuC+17], v73    // accum partials
v_add_f32 v[vgprValuC+18], v[vgprValuC+18], v74    // accum partials
v_add_f32 v[vgprValuC+19], v[vgprValuC+19], v75    // accum partials

s_waitcnt vmcnt(11)                                // wait C (interleaved) 11 = 13 - 1 + 0 - 1
v_add_f32 v[vgprValuC+20], v[vgprValuC+20], v76    // accum partials
v_add_f32 v[vgprValuC+21], v[vgprValuC+21], v77    // accum partials
v_add_f32 v[vgprValuC+22], v[vgprValuC+22], v78    // accum partials
v_add_f32 v[vgprValuC+23], v[vgprValuC+23], v79    // accum partials

s_waitcnt vmcnt(10)                                // wait C (interleaved) 10 = 13 - 2 + 0 - 1
v_add_f32 v[vgprValuC+24], v[vgprValuC+24], v80    // accum partials
v_add_f32 v[vgprValuC+25], v[vgprValuC+25], v81    // accum partials
v_add_f32 v[vgprValuC+26], v[vgprValuC+26], v82    // accum partials
v_add_f32 v[vgprValuC+27], v[vgprValuC+27], v83    // accum partials

s_waitcnt vmcnt(9)                                 // wait C (interleaved) 9 = 13 - 3 + 0 - 1
v_add_f32 v[vgprValuC+28], v[vgprValuC+28], v84    // accum partials
v_add_f32 v[vgprValuC+29], v[vgprValuC+29], v85    // accum partials
v_add_f32 v[vgprValuC+30], v[vgprValuC+30], v86    // accum partials
v_add_f32 v[vgprValuC+31], v[vgprValuC+31], v87    // accum partials

s_waitcnt vmcnt(8)                                 // wait C (interleaved) 8 = 13 - 4 + 0 - 1
v_add_f32 v[vgprValuC+32], v[vgprValuC+32], v88    // accum partials
v_add_f32 v[vgprValuC+33], v[vgprValuC+33], v89    // accum partials
v_add_f32 v[vgprValuC+34], v[vgprValuC+34], v90    // accum partials
v_add_f32 v[vgprValuC+35], v[vgprValuC+35], v91    // accum partials

s_waitcnt vmcnt(7)                                 // wait C (interleaved) 7 = 13 - 5 + 0 - 1
v_add_f32 v[vgprValuC+36], v[vgprValuC+36], v92    // accum partials
v_add_f32 v[vgprValuC+37], v[vgprValuC+37], v93    // accum partials
v_add_f32 v[vgprValuC+38], v[vgprValuC+38], v94    // accum partials
v_add_f32 v[vgprValuC+39], v[vgprValuC+39], v95    // accum partials

s_waitcnt vmcnt(6)                                 // wait C (interleaved) 6 = 13 - 6 + 0 - 1
v_add_f32 v[vgprValuC+40], v[vgprValuC+40], v96    // accum partials
v_add_f32 v[vgprValuC+41], v[vgprValuC+41], v97    // accum partials
v_add_f32 v[vgprValuC+42], v[vgprValuC+42], v98    // accum partials
v_add_f32 v[vgprValuC+43], v[vgprValuC+43], v99    // accum partials

s_waitcnt vmcnt(5)                                 // wait C (interleaved) 5 = 13 - 7 + 0 - 1
v_add_f32 v[vgprValuC+44], v[vgprValuC+44], v100   // accum partials
v_add_f32 v[vgprValuC+45], v[vgprValuC+45], v101   // accum partials
v_add_f32 v[vgprValuC+46], v[vgprValuC+46], v102   // accum partials
v_add_f32 v[vgprValuC+47], v[vgprValuC+47], v103   // accum partials

s_waitcnt vmcnt(4)                                 // wait C (interleaved) 4 = 13 - 8 + 0 - 1
v_add_f32 v[vgprValuC+48], v[vgprValuC+48], v104   // accum partials
v_add_f32 v[vgprValuC+49], v[vgprValuC+49], v105   // accum partials
v_add_f32 v[vgprValuC+50], v[vgprValuC+50], v106   // accum partials
v_add_f32 v[vgprValuC+51], v[vgprValuC+51], v107   // accum partials

s_waitcnt vmcnt(3)                                 // wait C (interleaved) 3 = 13 - 9 + 0 - 1
v_add_f32 v[vgprValuC+52], v[vgprValuC+52], v108   // accum partials
v_add_f32 v[vgprValuC+53], v[vgprValuC+53], v109   // accum partials
v_add_f32 v[vgprValuC+54], v[vgprValuC+54], v110   // accum partials
v_add_f32 v[vgprValuC+55], v[vgprValuC+55], v111   // accum partials

s_waitcnt vmcnt(2)                                 // wait C (interleaved) 2 = 13 - 10 + 0 - 1
v_add_f32 v[vgprValuC+56], v[vgprValuC+56], v112   // accum partials
v_add_f32 v[vgprValuC+57], v[vgprValuC+57], v113   // accum partials
v_add_f32 v[vgprValuC+58], v[vgprValuC+58], v114   // accum partials
v_add_f32 v[vgprValuC+59], v[vgprValuC+59], v115   // accum partials

s_waitcnt vmcnt(1)                                 // wait C (interleaved) 1 = 13 - 11 + 0 - 1
v_add_f32 v[vgprValuC+60], v[vgprValuC+60], v116   // accum partials
v_add_f32 v[vgprValuC+61], v[vgprValuC+61], v117   // accum partials
v_add_f32 v[vgprValuC+62], v[vgprValuC+62], v118   // accum partials
v_add_f32 v[vgprValuC+63], v[vgprValuC+63], v119   // accum partials

s_waitcnt vmcnt(0)                                 // wait C (interleaved) 0 = 13 - 12 + 0 - 1
v_add_f32 v[vgprValuC+64], v[vgprValuC+64], v120   // accum partials
v_add_f32 v[vgprValuC+65], v[vgprValuC+65], v121   // accum partials
v_add_f32 v[vgprValuC+66], v[vgprValuC+66], v122   // accum partials
v_add_f32 v[vgprValuC+67], v[vgprValuC+67], v123   // accum partials
v_accvgpr_write_b32 acc0, v[vgprValuC+16]          // copy vreg[0] to acc
v_accvgpr_write_b32 acc1, v[vgprValuC+17]          // copy vreg[1] to acc
v_accvgpr_write_b32 acc2, v[vgprValuC+18]          // copy vreg[2] to acc
v_accvgpr_write_b32 acc3, v[vgprValuC+19]          // copy vreg[3] to acc
v_accvgpr_write_b32 acc4, v[vgprValuC+20]          // copy vreg[4] to acc
v_accvgpr_write_b32 acc5, v[vgprValuC+21]          // copy vreg[5] to acc
v_accvgpr_write_b32 acc6, v[vgprValuC+22]          // copy vreg[6] to acc
v_accvgpr_write_b32 acc7, v[vgprValuC+23]          // copy vreg[7] to acc
v_accvgpr_write_b32 acc8, v[vgprValuC+24]          // copy vreg[8] to acc
v_accvgpr_write_b32 acc9, v[vgprValuC+25]          // copy vreg[9] to acc
v_accvgpr_write_b32 acc10, v[vgprValuC+26]         // copy vreg[10] to acc
v_accvgpr_write_b32 acc11, v[vgprValuC+27]         // copy vreg[11] to acc
v_accvgpr_write_b32 acc12, v[vgprValuC+28]         // copy vreg[12] to acc
v_accvgpr_write_b32 acc13, v[vgprValuC+29]         // copy vreg[13] to acc
v_accvgpr_write_b32 acc14, v[vgprValuC+30]         // copy vreg[14] to acc
v_accvgpr_write_b32 acc15, v[vgprValuC+31]         // copy vreg[15] to acc
v_accvgpr_write_b32 acc16, v[vgprValuC+32]         // copy vreg[16] to acc
v_accvgpr_write_b32 acc17, v[vgprValuC+33]         // copy vreg[17] to acc
v_accvgpr_write_b32 acc18, v[vgprValuC+34]         // copy vreg[18] to acc
v_accvgpr_write_b32 acc19, v[vgprValuC+35]         // copy vreg[19] to acc
v_accvgpr_write_b32 acc20, v[vgprValuC+36]         // copy vreg[20] to acc
v_accvgpr_write_b32 acc21, v[vgprValuC+37]         // copy vreg[21] to acc
v_accvgpr_write_b32 acc22, v[vgprValuC+38]         // copy vreg[22] to acc
v_accvgpr_write_b32 acc23, v[vgprValuC+39]         // copy vreg[23] to acc
v_accvgpr_write_b32 acc24, v[vgprValuC+40]         // copy vreg[24] to acc
v_accvgpr_write_b32 acc25, v[vgprValuC+41]         // copy vreg[25] to acc
v_accvgpr_write_b32 acc26, v[vgprValuC+42]         // copy vreg[26] to acc
v_accvgpr_write_b32 acc27, v[vgprValuC+43]         // copy vreg[27] to acc
v_accvgpr_write_b32 acc28, v[vgprValuC+44]         // copy vreg[28] to acc
v_accvgpr_write_b32 acc29, v[vgprValuC+45]         // copy vreg[29] to acc
v_accvgpr_write_b32 acc30, v[vgprValuC+46]         // copy vreg[30] to acc
v_accvgpr_write_b32 acc31, v[vgprValuC+47]         // copy vreg[31] to acc
v_accvgpr_write_b32 acc32, v[vgprValuC+48]         // copy vreg[32] to acc
v_accvgpr_write_b32 acc33, v[vgprValuC+49]         // copy vreg[33] to acc
v_accvgpr_write_b32 acc34, v[vgprValuC+50]         // copy vreg[34] to acc
v_accvgpr_write_b32 acc35, v[vgprValuC+51]         // copy vreg[35] to acc
v_accvgpr_write_b32 acc36, v[vgprValuC+52]         // copy vreg[36] to acc
v_accvgpr_write_b32 acc37, v[vgprValuC+53]         // copy vreg[37] to acc
v_accvgpr_write_b32 acc38, v[vgprValuC+54]         // copy vreg[38] to acc
v_accvgpr_write_b32 acc39, v[vgprValuC+55]         // copy vreg[39] to acc
v_accvgpr_write_b32 acc40, v[vgprValuC+56]         // copy vreg[40] to acc
v_accvgpr_write_b32 acc41, v[vgprValuC+57]         // copy vreg[41] to acc
v_accvgpr_write_b32 acc42, v[vgprValuC+58]         // copy vreg[42] to acc
v_accvgpr_write_b32 acc43, v[vgprValuC+59]         // copy vreg[43] to acc
v_accvgpr_write_b32 acc44, v[vgprValuC+60]         // copy vreg[44] to acc
v_accvgpr_write_b32 acc45, v[vgprValuC+61]         // copy vreg[45] to acc
v_accvgpr_write_b32 acc46, v[vgprValuC+62]         // copy vreg[46] to acc
v_accvgpr_write_b32 acc47, v[vgprValuC+63]         // copy vreg[47] to acc
v_accvgpr_write_b32 acc48, v[vgprValuC+64]         // copy vreg[48] to acc
v_accvgpr_write_b32 acc49, v[vgprValuC+65]         // copy vreg[49] to acc
v_accvgpr_write_b32 acc50, v[vgprValuC+66]         // copy vreg[50] to acc
v_accvgpr_write_b32 acc51, v[vgprValuC+67]         // copy vreg[51] to acc
s_nop 1                                            // 2 wait states required before reading vgpr
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 */

/******************************************/
/* Fixup Batch #1 (d1,d0,vc1,vc0) =       */
/*      (1,5,0,0:vw4); (1,6,0,0:vw4); (1,7,0,0:vw4); (2,0,0,0:vw4); (2,1,0,0:vw4); (2,2,0,0:vw4); (2,3,0,0:vw4); (2,4,0,0:vw4); (2,5,0,0:vw4); (2,6,0,0:vw4); (2,7,0,0:vw4); (3,0,0,0:vw4); (3,1,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[72:75], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[76:79], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[80:83], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[84:87], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[88:91], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[92:95], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[96:99], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[100:103], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[104:107], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[108:111], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[112:115], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[116:119], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[120:123], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
v_accvgpr_read_b32 v[vgprValuC+16], acc52          // copy acc to vreg[52]
v_accvgpr_read_b32 v[vgprValuC+17], acc53          // copy acc to vreg[53]
v_accvgpr_read_b32 v[vgprValuC+18], acc54          // copy acc to vreg[54]
v_accvgpr_read_b32 v[vgprValuC+19], acc55          // copy acc to vreg[55]
v_accvgpr_read_b32 v[vgprValuC+20], acc56          // copy acc to vreg[56]
v_accvgpr_read_b32 v[vgprValuC+21], acc57          // copy acc to vreg[57]
v_accvgpr_read_b32 v[vgprValuC+22], acc58          // copy acc to vreg[58]
v_accvgpr_read_b32 v[vgprValuC+23], acc59          // copy acc to vreg[59]
v_accvgpr_read_b32 v[vgprValuC+24], acc60          // copy acc to vreg[60]
v_accvgpr_read_b32 v[vgprValuC+25], acc61          // copy acc to vreg[61]
v_accvgpr_read_b32 v[vgprValuC+26], acc62          // copy acc to vreg[62]
v_accvgpr_read_b32 v[vgprValuC+27], acc63          // copy acc to vreg[63]
v_accvgpr_read_b32 v[vgprValuC+28], acc64          // copy acc to vreg[64]
v_accvgpr_read_b32 v[vgprValuC+29], acc65          // copy acc to vreg[65]
v_accvgpr_read_b32 v[vgprValuC+30], acc66          // copy acc to vreg[66]
v_accvgpr_read_b32 v[vgprValuC+31], acc67          // copy acc to vreg[67]
v_accvgpr_read_b32 v[vgprValuC+32], acc68          // copy acc to vreg[68]
v_accvgpr_read_b32 v[vgprValuC+33], acc69          // copy acc to vreg[69]
v_accvgpr_read_b32 v[vgprValuC+34], acc70          // copy acc to vreg[70]
v_accvgpr_read_b32 v[vgprValuC+35], acc71          // copy acc to vreg[71]
v_accvgpr_read_b32 v[vgprValuC+36], acc72          // copy acc to vreg[72]
v_accvgpr_read_b32 v[vgprValuC+37], acc73          // copy acc to vreg[73]
v_accvgpr_read_b32 v[vgprValuC+38], acc74          // copy acc to vreg[74]
v_accvgpr_read_b32 v[vgprValuC+39], acc75          // copy acc to vreg[75]
v_accvgpr_read_b32 v[vgprValuC+40], acc76          // copy acc to vreg[76]
v_accvgpr_read_b32 v[vgprValuC+41], acc77          // copy acc to vreg[77]
v_accvgpr_read_b32 v[vgprValuC+42], acc78          // copy acc to vreg[78]
v_accvgpr_read_b32 v[vgprValuC+43], acc79          // copy acc to vreg[79]
v_accvgpr_read_b32 v[vgprValuC+44], acc80          // copy acc to vreg[80]
v_accvgpr_read_b32 v[vgprValuC+45], acc81          // copy acc to vreg[81]
v_accvgpr_read_b32 v[vgprValuC+46], acc82          // copy acc to vreg[82]
v_accvgpr_read_b32 v[vgprValuC+47], acc83          // copy acc to vreg[83]
v_accvgpr_read_b32 v[vgprValuC+48], acc84          // copy acc to vreg[84]
v_accvgpr_read_b32 v[vgprValuC+49], acc85          // copy acc to vreg[85]
v_accvgpr_read_b32 v[vgprValuC+50], acc86          // copy acc to vreg[86]
v_accvgpr_read_b32 v[vgprValuC+51], acc87          // copy acc to vreg[87]
v_accvgpr_read_b32 v[vgprValuC+52], acc88          // copy acc to vreg[88]
v_accvgpr_read_b32 v[vgprValuC+53], acc89          // copy acc to vreg[89]
v_accvgpr_read_b32 v[vgprValuC+54], acc90          // copy acc to vreg[90]
v_accvgpr_read_b32 v[vgprValuC+55], acc91          // copy acc to vreg[91]
v_accvgpr_read_b32 v[vgprValuC+56], acc92          // copy acc to vreg[92]
v_accvgpr_read_b32 v[vgprValuC+57], acc93          // copy acc to vreg[93]
v_accvgpr_read_b32 v[vgprValuC+58], acc94          // copy acc to vreg[94]
v_accvgpr_read_b32 v[vgprValuC+59], acc95          // copy acc to vreg[95]
v_accvgpr_read_b32 v[vgprValuC+60], acc96          // copy acc to vreg[96]
v_accvgpr_read_b32 v[vgprValuC+61], acc97          // copy acc to vreg[97]
v_accvgpr_read_b32 v[vgprValuC+62], acc98          // copy acc to vreg[98]
v_accvgpr_read_b32 v[vgprValuC+63], acc99          // copy acc to vreg[99]
v_accvgpr_read_b32 v[vgprValuC+64], acc100         // copy acc to vreg[100]
v_accvgpr_read_b32 v[vgprValuC+65], acc101         // copy acc to vreg[101]
v_accvgpr_read_b32 v[vgprValuC+66], acc102         // copy acc to vreg[102]
v_accvgpr_read_b32 v[vgprValuC+67], acc103         // copy acc to vreg[103]
s_nop 1                                            // 2 wait states required before reading vgpr

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16

s_waitcnt vmcnt(12)                                // wait C (interleaved) 12 = 13 - 0 + 0 - 1
v_add_f32 v[vgprValuC+16], v[vgprValuC+16], v72    // accum partials
v_add_f32 v[vgprValuC+17], v[vgprValuC+17], v73    // accum partials
v_add_f32 v[vgprValuC+18], v[vgprValuC+18], v74    // accum partials
v_add_f32 v[vgprValuC+19], v[vgprValuC+19], v75    // accum partials

s_waitcnt vmcnt(11)                                // wait C (interleaved) 11 = 13 - 1 + 0 - 1
v_add_f32 v[vgprValuC+20], v[vgprValuC+20], v76    // accum partials
v_add_f32 v[vgprValuC+21], v[vgprValuC+21], v77    // accum partials
v_add_f32 v[vgprValuC+22], v[vgprValuC+22], v78    // accum partials
v_add_f32 v[vgprValuC+23], v[vgprValuC+23], v79    // accum partials

s_waitcnt vmcnt(10)                                // wait C (interleaved) 10 = 13 - 2 + 0 - 1
v_add_f32 v[vgprValuC+24], v[vgprValuC+24], v80    // accum partials
v_add_f32 v[vgprValuC+25], v[vgprValuC+25], v81    // accum partials
v_add_f32 v[vgprValuC+26], v[vgprValuC+26], v82    // accum partials
v_add_f32 v[vgprValuC+27], v[vgprValuC+27], v83    // accum partials

s_waitcnt vmcnt(9)                                 // wait C (interleaved) 9 = 13 - 3 + 0 - 1
v_add_f32 v[vgprValuC+28], v[vgprValuC+28], v84    // accum partials
v_add_f32 v[vgprValuC+29], v[vgprValuC+29], v85    // accum partials
v_add_f32 v[vgprValuC+30], v[vgprValuC+30], v86    // accum partials
v_add_f32 v[vgprValuC+31], v[vgprValuC+31], v87    // accum partials

s_waitcnt vmcnt(8)                                 // wait C (interleaved) 8 = 13 - 4 + 0 - 1
v_add_f32 v[vgprValuC+32], v[vgprValuC+32], v88    // accum partials
v_add_f32 v[vgprValuC+33], v[vgprValuC+33], v89    // accum partials
v_add_f32 v[vgprValuC+34], v[vgprValuC+34], v90    // accum partials
v_add_f32 v[vgprValuC+35], v[vgprValuC+35], v91    // accum partials

s_waitcnt vmcnt(7)                                 // wait C (interleaved) 7 = 13 - 5 + 0 - 1
v_add_f32 v[vgprValuC+36], v[vgprValuC+36], v92    // accum partials
v_add_f32 v[vgprValuC+37], v[vgprValuC+37], v93    // accum partials
v_add_f32 v[vgprValuC+38], v[vgprValuC+38], v94    // accum partials
v_add_f32 v[vgprValuC+39], v[vgprValuC+39], v95    // accum partials

s_waitcnt vmcnt(6)                                 // wait C (interleaved) 6 = 13 - 6 + 0 - 1
v_add_f32 v[vgprValuC+40], v[vgprValuC+40], v96    // accum partials
v_add_f32 v[vgprValuC+41], v[vgprValuC+41], v97    // accum partials
v_add_f32 v[vgprValuC+42], v[vgprValuC+42], v98    // accum partials
v_add_f32 v[vgprValuC+43], v[vgprValuC+43], v99    // accum partials

s_waitcnt vmcnt(5)                                 // wait C (interleaved) 5 = 13 - 7 + 0 - 1
v_add_f32 v[vgprValuC+44], v[vgprValuC+44], v100   // accum partials
v_add_f32 v[vgprValuC+45], v[vgprValuC+45], v101   // accum partials
v_add_f32 v[vgprValuC+46], v[vgprValuC+46], v102   // accum partials
v_add_f32 v[vgprValuC+47], v[vgprValuC+47], v103   // accum partials

s_waitcnt vmcnt(4)                                 // wait C (interleaved) 4 = 13 - 8 + 0 - 1
v_add_f32 v[vgprValuC+48], v[vgprValuC+48], v104   // accum partials
v_add_f32 v[vgprValuC+49], v[vgprValuC+49], v105   // accum partials
v_add_f32 v[vgprValuC+50], v[vgprValuC+50], v106   // accum partials
v_add_f32 v[vgprValuC+51], v[vgprValuC+51], v107   // accum partials

s_waitcnt vmcnt(3)                                 // wait C (interleaved) 3 = 13 - 9 + 0 - 1
v_add_f32 v[vgprValuC+52], v[vgprValuC+52], v108   // accum partials
v_add_f32 v[vgprValuC+53], v[vgprValuC+53], v109   // accum partials
v_add_f32 v[vgprValuC+54], v[vgprValuC+54], v110   // accum partials
v_add_f32 v[vgprValuC+55], v[vgprValuC+55], v111   // accum partials

s_waitcnt vmcnt(2)                                 // wait C (interleaved) 2 = 13 - 10 + 0 - 1
v_add_f32 v[vgprValuC+56], v[vgprValuC+56], v112   // accum partials
v_add_f32 v[vgprValuC+57], v[vgprValuC+57], v113   // accum partials
v_add_f32 v[vgprValuC+58], v[vgprValuC+58], v114   // accum partials
v_add_f32 v[vgprValuC+59], v[vgprValuC+59], v115   // accum partials

s_waitcnt vmcnt(1)                                 // wait C (interleaved) 1 = 13 - 11 + 0 - 1
v_add_f32 v[vgprValuC+60], v[vgprValuC+60], v116   // accum partials
v_add_f32 v[vgprValuC+61], v[vgprValuC+61], v117   // accum partials
v_add_f32 v[vgprValuC+62], v[vgprValuC+62], v118   // accum partials
v_add_f32 v[vgprValuC+63], v[vgprValuC+63], v119   // accum partials

s_waitcnt vmcnt(0)                                 // wait C (interleaved) 0 = 13 - 12 + 0 - 1
v_add_f32 v[vgprValuC+64], v[vgprValuC+64], v120   // accum partials
v_add_f32 v[vgprValuC+65], v[vgprValuC+65], v121   // accum partials
v_add_f32 v[vgprValuC+66], v[vgprValuC+66], v122   // accum partials
v_add_f32 v[vgprValuC+67], v[vgprValuC+67], v123   // accum partials
v_accvgpr_write_b32 acc52, v[vgprValuC+16]         // copy vreg[52] to acc
v_accvgpr_write_b32 acc53, v[vgprValuC+17]         // copy vreg[53] to acc
v_accvgpr_write_b32 acc54, v[vgprValuC+18]         // copy vreg[54] to acc
v_accvgpr_write_b32 acc55, v[vgprValuC+19]         // copy vreg[55] to acc
v_accvgpr_write_b32 acc56, v[vgprValuC+20]         // copy vreg[56] to acc
v_accvgpr_write_b32 acc57, v[vgprValuC+21]         // copy vreg[57] to acc
v_accvgpr_write_b32 acc58, v[vgprValuC+22]         // copy vreg[58] to acc
v_accvgpr_write_b32 acc59, v[vgprValuC+23]         // copy vreg[59] to acc
v_accvgpr_write_b32 acc60, v[vgprValuC+24]         // copy vreg[60] to acc
v_accvgpr_write_b32 acc61, v[vgprValuC+25]         // copy vreg[61] to acc
v_accvgpr_write_b32 acc62, v[vgprValuC+26]         // copy vreg[62] to acc
v_accvgpr_write_b32 acc63, v[vgprValuC+27]         // copy vreg[63] to acc
v_accvgpr_write_b32 acc64, v[vgprValuC+28]         // copy vreg[64] to acc
v_accvgpr_write_b32 acc65, v[vgprValuC+29]         // copy vreg[65] to acc
v_accvgpr_write_b32 acc66, v[vgprValuC+30]         // copy vreg[66] to acc
v_accvgpr_write_b32 acc67, v[vgprValuC+31]         // copy vreg[67] to acc
v_accvgpr_write_b32 acc68, v[vgprValuC+32]         // copy vreg[68] to acc
v_accvgpr_write_b32 acc69, v[vgprValuC+33]         // copy vreg[69] to acc
v_accvgpr_write_b32 acc70, v[vgprValuC+34]         // copy vreg[70] to acc
v_accvgpr_write_b32 acc71, v[vgprValuC+35]         // copy vreg[71] to acc
v_accvgpr_write_b32 acc72, v[vgprValuC+36]         // copy vreg[72] to acc
v_accvgpr_write_b32 acc73, v[vgprValuC+37]         // copy vreg[73] to acc
v_accvgpr_write_b32 acc74, v[vgprValuC+38]         // copy vreg[74] to acc
v_accvgpr_write_b32 acc75, v[vgprValuC+39]         // copy vreg[75] to acc
v_accvgpr_write_b32 acc76, v[vgprValuC+40]         // copy vreg[76] to acc
v_accvgpr_write_b32 acc77, v[vgprValuC+41]         // copy vreg[77] to acc
v_accvgpr_write_b32 acc78, v[vgprValuC+42]         // copy vreg[78] to acc
v_accvgpr_write_b32 acc79, v[vgprValuC+43]         // copy vreg[79] to acc
v_accvgpr_write_b32 acc80, v[vgprValuC+44]         // copy vreg[80] to acc
v_accvgpr_write_b32 acc81, v[vgprValuC+45]         // copy vreg[81] to acc
v_accvgpr_write_b32 acc82, v[vgprValuC+46]         // copy vreg[82] to acc
v_accvgpr_write_b32 acc83, v[vgprValuC+47]         // copy vreg[83] to acc
v_accvgpr_write_b32 acc84, v[vgprValuC+48]         // copy vreg[84] to acc
v_accvgpr_write_b32 acc85, v[vgprValuC+49]         // copy vreg[85] to acc
v_accvgpr_write_b32 acc86, v[vgprValuC+50]         // copy vreg[86] to acc
v_accvgpr_write_b32 acc87, v[vgprValuC+51]         // copy vreg[87] to acc
v_accvgpr_write_b32 acc88, v[vgprValuC+52]         // copy vreg[88] to acc
v_accvgpr_write_b32 acc89, v[vgprValuC+53]         // copy vreg[89] to acc
v_accvgpr_write_b32 acc90, v[vgprValuC+54]         // copy vreg[90] to acc
v_accvgpr_write_b32 acc91, v[vgprValuC+55]         // copy vreg[91] to acc
v_accvgpr_write_b32 acc92, v[vgprValuC+56]         // copy vreg[92] to acc
v_accvgpr_write_b32 acc93, v[vgprValuC+57]         // copy vreg[93] to acc
v_accvgpr_write_b32 acc94, v[vgprValuC+58]         // copy vreg[94] to acc
v_accvgpr_write_b32 acc95, v[vgprValuC+59]         // copy vreg[95] to acc
v_accvgpr_write_b32 acc96, v[vgprValuC+60]         // copy vreg[96] to acc
v_accvgpr_write_b32 acc97, v[vgprValuC+61]         // copy vreg[97] to acc
v_accvgpr_write_b32 acc98, v[vgprValuC+62]         // copy vreg[98] to acc
v_accvgpr_write_b32 acc99, v[vgprValuC+63]         // copy vreg[99] to acc
v_accvgpr_write_b32 acc100, v[vgprValuC+64]        // copy vreg[100] to acc
v_accvgpr_write_b32 acc101, v[vgprValuC+65]        // copy vreg[101] to acc
v_accvgpr_write_b32 acc102, v[vgprValuC+66]        // copy vreg[102] to acc
v_accvgpr_write_b32 acc103, v[vgprValuC+67]        // copy vreg[103] to acc
s_nop 1                                            // 2 wait states required before reading vgpr
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 */

/******************************************/
/* Fixup Batch #2 (d1,d0,vc1,vc0) =       */
/*      (3,2,0,0:vw4); (3,3,0,0:vw4); (3,4,0,0:vw4); (3,5,0,0:vw4); (3,6,0,0:vw4); (3,7,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[44:47], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[48:51], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[52:55], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[56:59], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[60:63], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_load_dwordx4 v[64:67], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // load WS
v_accvgpr_read_b32 v[vgprValuC+16], acc104         // copy acc to vreg[104]
v_accvgpr_read_b32 v[vgprValuC+17], acc105         // copy acc to vreg[105]
v_accvgpr_read_b32 v[vgprValuC+18], acc106         // copy acc to vreg[106]
v_accvgpr_read_b32 v[vgprValuC+19], acc107         // copy acc to vreg[107]
v_accvgpr_read_b32 v[vgprValuC+20], acc108         // copy acc to vreg[108]
v_accvgpr_read_b32 v[vgprValuC+21], acc109         // copy acc to vreg[109]
v_accvgpr_read_b32 v[vgprValuC+22], acc110         // copy acc to vreg[110]
v_accvgpr_read_b32 v[vgprValuC+23], acc111         // copy acc to vreg[111]
v_accvgpr_read_b32 v[vgprValuC+24], acc112         // copy acc to vreg[112]
v_accvgpr_read_b32 v[vgprValuC+25], acc113         // copy acc to vreg[113]
v_accvgpr_read_b32 v[vgprValuC+26], acc114         // copy acc to vreg[114]
v_accvgpr_read_b32 v[vgprValuC+27], acc115         // copy acc to vreg[115]
v_accvgpr_read_b32 v[vgprValuC+28], acc116         // copy acc to vreg[116]
v_accvgpr_read_b32 v[vgprValuC+29], acc117         // copy acc to vreg[117]
v_accvgpr_read_b32 v[vgprValuC+30], acc118         // copy acc to vreg[118]
v_accvgpr_read_b32 v[vgprValuC+31], acc119         // copy acc to vreg[119]
v_accvgpr_read_b32 v[vgprValuC+32], acc120         // copy acc to vreg[120]
v_accvgpr_read_b32 v[vgprValuC+33], acc121         // copy acc to vreg[121]
v_accvgpr_read_b32 v[vgprValuC+34], acc122         // copy acc to vreg[122]
v_accvgpr_read_b32 v[vgprValuC+35], acc123         // copy acc to vreg[123]
v_accvgpr_read_b32 v[vgprValuC+36], acc124         // copy acc to vreg[124]
v_accvgpr_read_b32 v[vgprValuC+37], acc125         // copy acc to vreg[125]
v_accvgpr_read_b32 v[vgprValuC+38], acc126         // copy acc to vreg[126]
v_accvgpr_read_b32 v[vgprValuC+39], acc127         // copy acc to vreg[127]
s_nop 1                                            // 2 wait states required before reading vgpr

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16

s_waitcnt vmcnt(5)                                 // wait C (interleaved) 5 = 6 - 0 + 0 - 1
v_add_f32 v[vgprValuC+16], v[vgprValuC+16], v44    // accum partials
v_add_f32 v[vgprValuC+17], v[vgprValuC+17], v45    // accum partials
v_add_f32 v[vgprValuC+18], v[vgprValuC+18], v46    // accum partials
v_add_f32 v[vgprValuC+19], v[vgprValuC+19], v47    // accum partials

s_waitcnt vmcnt(4)                                 // wait C (interleaved) 4 = 6 - 1 + 0 - 1
v_add_f32 v[vgprValuC+20], v[vgprValuC+20], v48    // accum partials
v_add_f32 v[vgprValuC+21], v[vgprValuC+21], v49    // accum partials
v_add_f32 v[vgprValuC+22], v[vgprValuC+22], v50    // accum partials
v_add_f32 v[vgprValuC+23], v[vgprValuC+23], v51    // accum partials

s_waitcnt vmcnt(3)                                 // wait C (interleaved) 3 = 6 - 2 + 0 - 1
v_add_f32 v[vgprValuC+24], v[vgprValuC+24], v52    // accum partials
v_add_f32 v[vgprValuC+25], v[vgprValuC+25], v53    // accum partials
v_add_f32 v[vgprValuC+26], v[vgprValuC+26], v54    // accum partials
v_add_f32 v[vgprValuC+27], v[vgprValuC+27], v55    // accum partials

s_waitcnt vmcnt(2)                                 // wait C (interleaved) 2 = 6 - 3 + 0 - 1
v_add_f32 v[vgprValuC+28], v[vgprValuC+28], v56    // accum partials
v_add_f32 v[vgprValuC+29], v[vgprValuC+29], v57    // accum partials
v_add_f32 v[vgprValuC+30], v[vgprValuC+30], v58    // accum partials
v_add_f32 v[vgprValuC+31], v[vgprValuC+31], v59    // accum partials

s_waitcnt vmcnt(1)                                 // wait C (interleaved) 1 = 6 - 4 + 0 - 1
v_add_f32 v[vgprValuC+32], v[vgprValuC+32], v60    // accum partials
v_add_f32 v[vgprValuC+33], v[vgprValuC+33], v61    // accum partials
v_add_f32 v[vgprValuC+34], v[vgprValuC+34], v62    // accum partials
v_add_f32 v[vgprValuC+35], v[vgprValuC+35], v63    // accum partials

s_waitcnt vmcnt(0)                                 // wait C (interleaved) 0 = 6 - 5 + 0 - 1
v_add_f32 v[vgprValuC+36], v[vgprValuC+36], v64    // accum partials
v_add_f32 v[vgprValuC+37], v[vgprValuC+37], v65    // accum partials
v_add_f32 v[vgprValuC+38], v[vgprValuC+38], v66    // accum partials
v_add_f32 v[vgprValuC+39], v[vgprValuC+39], v67    // accum partials
v_accvgpr_write_b32 acc104, v[vgprValuC+16]        // copy vreg[104] to acc
v_accvgpr_write_b32 acc105, v[vgprValuC+17]        // copy vreg[105] to acc
v_accvgpr_write_b32 acc106, v[vgprValuC+18]        // copy vreg[106] to acc
v_accvgpr_write_b32 acc107, v[vgprValuC+19]        // copy vreg[107] to acc
v_accvgpr_write_b32 acc108, v[vgprValuC+20]        // copy vreg[108] to acc
v_accvgpr_write_b32 acc109, v[vgprValuC+21]        // copy vreg[109] to acc
v_accvgpr_write_b32 acc110, v[vgprValuC+22]        // copy vreg[110] to acc
v_accvgpr_write_b32 acc111, v[vgprValuC+23]        // copy vreg[111] to acc
v_accvgpr_write_b32 acc112, v[vgprValuC+24]        // copy vreg[112] to acc
v_accvgpr_write_b32 acc113, v[vgprValuC+25]        // copy vreg[113] to acc
v_accvgpr_write_b32 acc114, v[vgprValuC+26]        // copy vreg[114] to acc
v_accvgpr_write_b32 acc115, v[vgprValuC+27]        // copy vreg[115] to acc
v_accvgpr_write_b32 acc116, v[vgprValuC+28]        // copy vreg[116] to acc
v_accvgpr_write_b32 acc117, v[vgprValuC+29]        // copy vreg[117] to acc
v_accvgpr_write_b32 acc118, v[vgprValuC+30]        // copy vreg[118] to acc
v_accvgpr_write_b32 acc119, v[vgprValuC+31]        // copy vreg[119] to acc
v_accvgpr_write_b32 acc120, v[vgprValuC+32]        // copy vreg[120] to acc
v_accvgpr_write_b32 acc121, v[vgprValuC+33]        // copy vreg[121] to acc
v_accvgpr_write_b32 acc122, v[vgprValuC+34]        // copy vreg[122] to acc
v_accvgpr_write_b32 acc123, v[vgprValuC+35]        // copy vreg[123] to acc
v_accvgpr_write_b32 acc124, v[vgprValuC+36]        // copy vreg[124] to acc
v_accvgpr_write_b32 acc125, v[vgprValuC+37]        // copy vreg[125] to acc
v_accvgpr_write_b32 acc126, v[vgprValuC+38]        // copy vreg[126] to acc
v_accvgpr_write_b32 acc127, v[vgprValuC+39]        // copy vreg[127] to acc
s_nop 1                                            // 2 wait states required before reading vgpr
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// return from deferred fixup block
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s14, label_Fixup_E0_Deferred_Return, 4   // target branch offset
s_cmp_ge_i32 s14, 0                                // check positive or negative
s_cbranch_scc1 label_FixupDeferredReturnDir        // jump when positive
s_abs_i32 s14, s14                                 // abs offset
s_sub_u32 s12, s12, s14                            // sub target branch offset
s_subb_u32 s13, s13, 0                             // sub high and carry
s_setpc_b64 s[12:13]                               // branch to label_Fixup_E0_Deferred_Return
label_FixupDeferredReturnDir:
s_add_u32 s12, s12, s14                            // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_Fixup_E0_Deferred_Return
label_GW_B0_FD0_VW1_Then_Deferred:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=32 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw1); (0,0,0,1:vw1); (0,0,0,2:vw1); (0,0,0,3:vw1); (0,1,0,0:vw1); (0,1,0,1:vw1); (0,1,0,2:vw1); (0,1,0,3:vw1); (0,2,0,0:vw1); (0,2,0,1:vw1); (0,2,0,2:vw1); (0,2,0,3:vw1); (0,3,0,0:vw1); (0,3,0,1:vw1); (0,3,0,2:vw1); (0,3,0,3:vw1); (0,4,0,0:vw1); (0,4,0,1:vw1); (0,4,0,2:vw1); (0,4,0,3:vw1); (0,5,0,0:vw1); (0,5,0,1:vw1); (0,5,0,2:vw1); (0,5,0,3:vw1); (0,6,0,0:vw1); (0,6,0,1:vw1); (0,6,0,2:vw1); (0,6,0,3:vw1); (0,7,0,0:vw1); (0,7,0,1:vw1); (0,7,0,2:vw1); (0,7,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[80:81], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v48, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v48, v8, v48, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v49, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v49, v8, v49, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v50, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v8, v50, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v51, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v51, v8, v51, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v52, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v8, v52, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,1,1) */
v_add_co_u32 v6, vcc, v1, 17                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v53, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v53, v8, v53, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,1,2) */
v_add_co_u32 v6, vcc, v1, 18                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v54, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v54, v8, v54, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,1,3) */
v_add_co_u32 v6, vcc, v1, 19                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v55, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v55, v8, v55, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v56, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v56, v8, v56, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,2,1) */
v_add_co_u32 v6, vcc, v1, 33                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v57, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v8, v57, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,2,2) */
v_add_co_u32 v6, vcc, v1, 34                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v58, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v58, v8, v58, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,2,3) */
v_add_co_u32 v6, vcc, v1, 35                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v59, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v59, v8, v59, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v60, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v60, v8, v60, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,3,1) */
v_add_co_u32 v6, vcc, v1, 49                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v61, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v61, v8, v61, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,3,2) */
v_add_co_u32 v6, vcc, v1, 50                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v62, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v8, v62, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,3,3) */
v_add_co_u32 v6, vcc, v1, 51                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v63, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v63, v8, v63, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v64, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v64, v8, v64, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,4,1) */
s_mov_b32 s80, 65                                  // coordOffset0 d0=4 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v65, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v65, v8, v65, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,4,2) */
s_mov_b32 s80, 66                                  // coordOffset0 d0=4 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v66, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v66, v8, v66, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,4,3) */
s_mov_b32 s80, 67                                  // coordOffset0 d0=4 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v67, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v67, v8, v67, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,5,0) */
s_mov_b32 s80, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v68, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v68, v8, v68, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,5,1) */
s_mov_b32 s80, 81                                  // coordOffset0 d0=5 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v69, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v69, v8, v69, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,5,2) */
s_mov_b32 s80, 82                                  // coordOffset0 d0=5 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v70, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v8, v70, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,5,3) */
s_mov_b32 s80, 83                                  // coordOffset0 d0=5 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v71, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v71, v8, v71, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,6,0) */
s_mov_b32 s80, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v72, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v72, v8, v72, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,6,1) */
s_mov_b32 s80, 97                                  // coordOffset0 d0=6 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v73, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v73, v8, v73, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,6,2) */
s_mov_b32 s80, 98                                  // coordOffset0 d0=6 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v74, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v74, v8, v74, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,6,3) */
s_mov_b32 s80, 99                                  // coordOffset0 d0=6 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v75, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v75, v8, v75, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,7,0) */
s_mov_b32 s80, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v76, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v76, v8, v76, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,7,1) */
s_mov_b32 s80, 113                                 // coordOffset0 d0=7 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v77, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v77, v8, v77, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,7,2) */
s_mov_b32 s80, 114                                 // coordOffset0 d0=7 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v78, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v78, v8, v78, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,7,3) */
s_mov_b32 s80, 115                                 // coordOffset0 d0=7 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v79, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v79, v8, v79, s[84:85]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc0            // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+13], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+14], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+15], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+16], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+17], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+18], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+19], acc7           // copy acc to vreg[7]
v_accvgpr_read_b32 v[vgprValuC+20], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+21], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+22], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+23], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+24], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+25], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+26], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+27], acc15          // copy acc to vreg[15]
v_accvgpr_read_b32 v[vgprValuC+28], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+29], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+30], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+31], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+32], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+33], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+34], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+35], acc23          // copy acc to vreg[23]
v_accvgpr_read_b32 v[vgprValuC+36], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+37], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+38], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+39], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+40], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+41], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+42], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+43], acc31          // copy acc to vreg[31]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 0, 0, 1), (0, 0, 0, 2), (0, 0, 0, 3), (0, 1, 0, 0), (0, 1, 0, 1), (0, 1, 0, 2), (0, 1, 0, 3), (0, 2, 0, 0), (0, 2, 0, 1), (0, 2, 0, 2), (0, 2, 0, 3), (0, 3, 0, 0), (0, 3, 0, 1), (0, 3, 0, 2), (0, 3, 0, 3), (0, 4, 0, 0), (0, 4, 0, 1), (0, 4, 0, 2), (0, 4, 0, 3), (0, 5, 0, 0), (0, 5, 0, 1), (0, 5, 0, 2), (0, 5, 0, 3), (0, 6, 0, 0), (0, 6, 0, 1), (0, 6, 0, 2), (0, 6, 0, 3), (0, 7, 0, 0), (0, 7, 0, 1), (0, 7, 0, 2), (0, 7, 0, 3)] */

/* apply mask, calc new C and issue writes */
buffer_store_dword v9, v48, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v17, v49, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v18, v50, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v19, v51, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v20, v52, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v21, v53, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v22, v54, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v23, v55, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v24, v56, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v25, v57, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v26, v58, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v27, v59, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v28, v60, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v29, v61, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v30, v62, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v31, v63, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v32, v64, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v33, v65, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v34, v66, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v35, v67, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v36, v68, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v37, v69, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v38, v70, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v39, v71, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v40, v72, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v41, v73, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v42, v74, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v43, v75, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v44, v76, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v45, v77, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v46, v78, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v47, v79, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (1,0,0,0:vw1); (1,0,0,1:vw1); (1,0,0,2:vw1); (1,0,0,3:vw1); (1,1,0,0:vw1); (1,1,0,1:vw1); (1,1,0,2:vw1); (1,1,0,3:vw1); (1,2,0,0:vw1); (1,2,0,1:vw1); (1,2,0,2:vw1); (1,2,0,3:vw1); (1,3,0,0:vw1); (1,3,0,1:vw1); (1,3,0,2:vw1); (1,3,0,3:vw1); (1,4,0,0:vw1); (1,4,0,1:vw1); (1,4,0,2:vw1); (1,4,0,3:vw1); (1,5,0,0:vw1); (1,5,0,1:vw1); (1,5,0,2:vw1); (1,5,0,3:vw1); (1,6,0,0:vw1); (1,6,0,1:vw1); (1,6,0,2:vw1); (1,6,0,3:vw1); (1,7,0,0:vw1); (1,7,0,1:vw1); (1,7,0,2:vw1); (1,7,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s80, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s80                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s80, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s80                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[80:81], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v48, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v48, v8, v48, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v49, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v49, v8, v49, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v50, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v8, v50, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v51, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v51, v8, v51, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v52, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v8, v52, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,1,1) */
v_add_co_u32 v6, vcc, v1, 17                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v53, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v53, v8, v53, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,1,2) */
v_add_co_u32 v6, vcc, v1, 18                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v54, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v54, v8, v54, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,1,3) */
v_add_co_u32 v6, vcc, v1, 19                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v55, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v55, v8, v55, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v56, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v56, v8, v56, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,2,1) */
v_add_co_u32 v6, vcc, v1, 33                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v57, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v8, v57, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,2,2) */
v_add_co_u32 v6, vcc, v1, 34                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v58, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v58, v8, v58, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,2,3) */
v_add_co_u32 v6, vcc, v1, 35                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v59, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v59, v8, v59, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v60, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v60, v8, v60, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,3,1) */
v_add_co_u32 v6, vcc, v1, 49                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v61, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v61, v8, v61, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,3,2) */
v_add_co_u32 v6, vcc, v1, 50                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v62, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v8, v62, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,3,3) */
v_add_co_u32 v6, vcc, v1, 51                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v63, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v63, v8, v63, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v64, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v64, v8, v64, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,4,1) */
s_mov_b32 s80, 65                                  // coordOffset0 d0=4 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v65, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v65, v8, v65, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,4,2) */
s_mov_b32 s80, 66                                  // coordOffset0 d0=4 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v66, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v66, v8, v66, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,4,3) */
s_mov_b32 s80, 67                                  // coordOffset0 d0=4 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v67, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v67, v8, v67, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,5,0) */
s_mov_b32 s80, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v68, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v68, v8, v68, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,5,1) */
s_mov_b32 s80, 81                                  // coordOffset0 d0=5 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v69, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v69, v8, v69, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,5,2) */
s_mov_b32 s80, 82                                  // coordOffset0 d0=5 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v70, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v8, v70, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,5,3) */
s_mov_b32 s80, 83                                  // coordOffset0 d0=5 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v71, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v71, v8, v71, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,6,0) */
s_mov_b32 s80, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v72, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v72, v8, v72, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,6,1) */
s_mov_b32 s80, 97                                  // coordOffset0 d0=6 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v73, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v73, v8, v73, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,6,2) */
s_mov_b32 s80, 98                                  // coordOffset0 d0=6 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v74, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v74, v8, v74, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,6,3) */
s_mov_b32 s80, 99                                  // coordOffset0 d0=6 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v75, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v75, v8, v75, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,7,0) */
s_mov_b32 s80, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v76, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v76, v8, v76, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,7,1) */
s_mov_b32 s80, 113                                 // coordOffset0 d0=7 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v77, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v77, v8, v77, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,7,2) */
s_mov_b32 s80, 114                                 // coordOffset0 d0=7 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v78, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v78, v8, v78, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,7,3) */
s_mov_b32 s80, 115                                 // coordOffset0 d0=7 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v79, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v79, v8, v79, s[84:85]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc32           // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+13], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+14], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+15], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+16], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+17], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+18], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+19], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+20], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+21], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+22], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+23], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+24], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+25], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+26], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+27], acc47          // copy acc to vreg[47]
v_accvgpr_read_b32 v[vgprValuC+28], acc48          // copy acc to vreg[48]
v_accvgpr_read_b32 v[vgprValuC+29], acc49          // copy acc to vreg[49]
v_accvgpr_read_b32 v[vgprValuC+30], acc50          // copy acc to vreg[50]
v_accvgpr_read_b32 v[vgprValuC+31], acc51          // copy acc to vreg[51]
v_accvgpr_read_b32 v[vgprValuC+32], acc52          // copy acc to vreg[52]
v_accvgpr_read_b32 v[vgprValuC+33], acc53          // copy acc to vreg[53]
v_accvgpr_read_b32 v[vgprValuC+34], acc54          // copy acc to vreg[54]
v_accvgpr_read_b32 v[vgprValuC+35], acc55          // copy acc to vreg[55]
v_accvgpr_read_b32 v[vgprValuC+36], acc56          // copy acc to vreg[56]
v_accvgpr_read_b32 v[vgprValuC+37], acc57          // copy acc to vreg[57]
v_accvgpr_read_b32 v[vgprValuC+38], acc58          // copy acc to vreg[58]
v_accvgpr_read_b32 v[vgprValuC+39], acc59          // copy acc to vreg[59]
v_accvgpr_read_b32 v[vgprValuC+40], acc60          // copy acc to vreg[60]
v_accvgpr_read_b32 v[vgprValuC+41], acc61          // copy acc to vreg[61]
v_accvgpr_read_b32 v[vgprValuC+42], acc62          // copy acc to vreg[62]
v_accvgpr_read_b32 v[vgprValuC+43], acc63          // copy acc to vreg[63]

/* rC *= alpha batchElements=[(1, 0, 0, 0), (1, 0, 0, 1), (1, 0, 0, 2), (1, 0, 0, 3), (1, 1, 0, 0), (1, 1, 0, 1), (1, 1, 0, 2), (1, 1, 0, 3), (1, 2, 0, 0), (1, 2, 0, 1), (1, 2, 0, 2), (1, 2, 0, 3), (1, 3, 0, 0), (1, 3, 0, 1), (1, 3, 0, 2), (1, 3, 0, 3), (1, 4, 0, 0), (1, 4, 0, 1), (1, 4, 0, 2), (1, 4, 0, 3), (1, 5, 0, 0), (1, 5, 0, 1), (1, 5, 0, 2), (1, 5, 0, 3), (1, 6, 0, 0), (1, 6, 0, 1), (1, 6, 0, 2), (1, 6, 0, 3), (1, 7, 0, 0), (1, 7, 0, 1), (1, 7, 0, 2), (1, 7, 0, 3)] */

/* apply mask, calc new C and issue writes */
buffer_store_dword v9, v48, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v17, v49, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v18, v50, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v19, v51, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v20, v52, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v21, v53, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v22, v54, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v23, v55, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v24, v56, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v25, v57, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v26, v58, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v27, v59, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v28, v60, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v29, v61, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v30, v62, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v31, v63, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v32, v64, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v33, v65, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v34, v66, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v35, v67, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v36, v68, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v37, v69, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v38, v70, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v39, v71, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v40, v72, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v41, v73, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v42, v74, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v43, v75, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v44, v76, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v45, v77, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v46, v78, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v47, v79, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #2 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw1); (2,0,0,1:vw1); (2,0,0,2:vw1); (2,0,0,3:vw1); (2,1,0,0:vw1); (2,1,0,1:vw1); (2,1,0,2:vw1); (2,1,0,3:vw1); (2,2,0,0:vw1); (2,2,0,1:vw1); (2,2,0,2:vw1); (2,2,0,3:vw1); (2,3,0,0:vw1); (2,3,0,1:vw1); (2,3,0,2:vw1); (2,3,0,3:vw1); (2,4,0,0:vw1); (2,4,0,1:vw1); (2,4,0,2:vw1); (2,4,0,3:vw1); (2,5,0,0:vw1); (2,5,0,1:vw1); (2,5,0,2:vw1); (2,5,0,3:vw1); (2,6,0,0:vw1); (2,6,0,1:vw1); (2,6,0,2:vw1); (2,6,0,3:vw1); (2,7,0,0:vw1); (2,7,0,1:vw1); (2,7,0,2:vw1); (2,7,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s80, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s80                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s80, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s80                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[80:81], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v48, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v48, v8, v48, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v49, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v49, v8, v49, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v50, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v8, v50, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v51, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v51, v8, v51, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v52, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v8, v52, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,1,1) */
v_add_co_u32 v6, vcc, v1, 17                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v53, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v53, v8, v53, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,1,2) */
v_add_co_u32 v6, vcc, v1, 18                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v54, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v54, v8, v54, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,1,3) */
v_add_co_u32 v6, vcc, v1, 19                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v55, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v55, v8, v55, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v56, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v56, v8, v56, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,2,1) */
v_add_co_u32 v6, vcc, v1, 33                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v57, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v8, v57, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,2,2) */
v_add_co_u32 v6, vcc, v1, 34                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v58, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v58, v8, v58, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,2,3) */
v_add_co_u32 v6, vcc, v1, 35                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v59, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v59, v8, v59, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v60, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v60, v8, v60, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,3,1) */
v_add_co_u32 v6, vcc, v1, 49                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v61, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v61, v8, v61, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,3,2) */
v_add_co_u32 v6, vcc, v1, 50                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v62, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v8, v62, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,3,3) */
v_add_co_u32 v6, vcc, v1, 51                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v63, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v63, v8, v63, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v64, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v64, v8, v64, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,4,1) */
s_mov_b32 s80, 65                                  // coordOffset0 d0=4 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v65, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v65, v8, v65, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,4,2) */
s_mov_b32 s80, 66                                  // coordOffset0 d0=4 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v66, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v66, v8, v66, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,4,3) */
s_mov_b32 s80, 67                                  // coordOffset0 d0=4 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v67, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v67, v8, v67, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,5,0) */
s_mov_b32 s80, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v68, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v68, v8, v68, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,5,1) */
s_mov_b32 s80, 81                                  // coordOffset0 d0=5 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v69, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v69, v8, v69, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,5,2) */
s_mov_b32 s80, 82                                  // coordOffset0 d0=5 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v70, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v8, v70, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,5,3) */
s_mov_b32 s80, 83                                  // coordOffset0 d0=5 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v71, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v71, v8, v71, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,6,0) */
s_mov_b32 s80, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v72, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v72, v8, v72, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,6,1) */
s_mov_b32 s80, 97                                  // coordOffset0 d0=6 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v73, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v73, v8, v73, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,6,2) */
s_mov_b32 s80, 98                                  // coordOffset0 d0=6 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v74, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v74, v8, v74, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,6,3) */
s_mov_b32 s80, 99                                  // coordOffset0 d0=6 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v75, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v75, v8, v75, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,7,0) */
s_mov_b32 s80, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v76, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v76, v8, v76, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,7,1) */
s_mov_b32 s80, 113                                 // coordOffset0 d0=7 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v77, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v77, v8, v77, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,7,2) */
s_mov_b32 s80, 114                                 // coordOffset0 d0=7 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v78, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v78, v8, v78, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,7,3) */
s_mov_b32 s80, 115                                 // coordOffset0 d0=7 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v79, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v79, v8, v79, s[84:85]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc64           // copy acc to vreg[64]
v_accvgpr_read_b32 v[vgprValuC+13], acc65          // copy acc to vreg[65]
v_accvgpr_read_b32 v[vgprValuC+14], acc66          // copy acc to vreg[66]
v_accvgpr_read_b32 v[vgprValuC+15], acc67          // copy acc to vreg[67]
v_accvgpr_read_b32 v[vgprValuC+16], acc68          // copy acc to vreg[68]
v_accvgpr_read_b32 v[vgprValuC+17], acc69          // copy acc to vreg[69]
v_accvgpr_read_b32 v[vgprValuC+18], acc70          // copy acc to vreg[70]
v_accvgpr_read_b32 v[vgprValuC+19], acc71          // copy acc to vreg[71]
v_accvgpr_read_b32 v[vgprValuC+20], acc72          // copy acc to vreg[72]
v_accvgpr_read_b32 v[vgprValuC+21], acc73          // copy acc to vreg[73]
v_accvgpr_read_b32 v[vgprValuC+22], acc74          // copy acc to vreg[74]
v_accvgpr_read_b32 v[vgprValuC+23], acc75          // copy acc to vreg[75]
v_accvgpr_read_b32 v[vgprValuC+24], acc76          // copy acc to vreg[76]
v_accvgpr_read_b32 v[vgprValuC+25], acc77          // copy acc to vreg[77]
v_accvgpr_read_b32 v[vgprValuC+26], acc78          // copy acc to vreg[78]
v_accvgpr_read_b32 v[vgprValuC+27], acc79          // copy acc to vreg[79]
v_accvgpr_read_b32 v[vgprValuC+28], acc80          // copy acc to vreg[80]
v_accvgpr_read_b32 v[vgprValuC+29], acc81          // copy acc to vreg[81]
v_accvgpr_read_b32 v[vgprValuC+30], acc82          // copy acc to vreg[82]
v_accvgpr_read_b32 v[vgprValuC+31], acc83          // copy acc to vreg[83]
v_accvgpr_read_b32 v[vgprValuC+32], acc84          // copy acc to vreg[84]
v_accvgpr_read_b32 v[vgprValuC+33], acc85          // copy acc to vreg[85]
v_accvgpr_read_b32 v[vgprValuC+34], acc86          // copy acc to vreg[86]
v_accvgpr_read_b32 v[vgprValuC+35], acc87          // copy acc to vreg[87]
v_accvgpr_read_b32 v[vgprValuC+36], acc88          // copy acc to vreg[88]
v_accvgpr_read_b32 v[vgprValuC+37], acc89          // copy acc to vreg[89]
v_accvgpr_read_b32 v[vgprValuC+38], acc90          // copy acc to vreg[90]
v_accvgpr_read_b32 v[vgprValuC+39], acc91          // copy acc to vreg[91]
v_accvgpr_read_b32 v[vgprValuC+40], acc92          // copy acc to vreg[92]
v_accvgpr_read_b32 v[vgprValuC+41], acc93          // copy acc to vreg[93]
v_accvgpr_read_b32 v[vgprValuC+42], acc94          // copy acc to vreg[94]
v_accvgpr_read_b32 v[vgprValuC+43], acc95          // copy acc to vreg[95]

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 0, 0, 1), (2, 0, 0, 2), (2, 0, 0, 3), (2, 1, 0, 0), (2, 1, 0, 1), (2, 1, 0, 2), (2, 1, 0, 3), (2, 2, 0, 0), (2, 2, 0, 1), (2, 2, 0, 2), (2, 2, 0, 3), (2, 3, 0, 0), (2, 3, 0, 1), (2, 3, 0, 2), (2, 3, 0, 3), (2, 4, 0, 0), (2, 4, 0, 1), (2, 4, 0, 2), (2, 4, 0, 3), (2, 5, 0, 0), (2, 5, 0, 1), (2, 5, 0, 2), (2, 5, 0, 3), (2, 6, 0, 0), (2, 6, 0, 1), (2, 6, 0, 2), (2, 6, 0, 3), (2, 7, 0, 0), (2, 7, 0, 1), (2, 7, 0, 2), (2, 7, 0, 3)] */

/* apply mask, calc new C and issue writes */
buffer_store_dword v9, v48, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v17, v49, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v18, v50, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v19, v51, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v20, v52, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v21, v53, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v22, v54, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v23, v55, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v24, v56, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v25, v57, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v26, v58, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v27, v59, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v28, v60, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v29, v61, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v30, v62, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v31, v63, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v32, v64, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v33, v65, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v34, v66, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v35, v67, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v36, v68, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v37, v69, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v38, v70, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v39, v71, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v40, v72, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v41, v73, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v42, v74, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v43, v75, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v44, v76, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v45, v77, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v46, v78, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v47, v79, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #3 (d1,d0,vc1,vc0) = */
/*    (3,0,0,0:vw1); (3,0,0,1:vw1); (3,0,0,2:vw1); (3,0,0,3:vw1); (3,1,0,0:vw1); (3,1,0,1:vw1); (3,1,0,2:vw1); (3,1,0,3:vw1); (3,2,0,0:vw1); (3,2,0,1:vw1); (3,2,0,2:vw1); (3,2,0,3:vw1); (3,3,0,0:vw1); (3,3,0,1:vw1); (3,3,0,2:vw1); (3,3,0,3:vw1); (3,4,0,0:vw1); (3,4,0,1:vw1); (3,4,0,2:vw1); (3,4,0,3:vw1); (3,5,0,0:vw1); (3,5,0,1:vw1); (3,5,0,2:vw1); (3,5,0,3:vw1); (3,6,0,0:vw1); (3,6,0,1:vw1); (3,6,0,2:vw1); (3,6,0,3:vw1); (3,7,0,0:vw1); (3,7,0,1:vw1); (3,7,0,2:vw1); (3,7,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s80, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s80                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s80, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s80                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[80:81], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v48, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v48, v8, v48, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v49, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v49, v8, v49, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v50, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v8, v50, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v51, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v51, v8, v51, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v52, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v8, v52, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,1,1) */
v_add_co_u32 v6, vcc, v1, 17                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v53, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v53, v8, v53, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,1,2) */
v_add_co_u32 v6, vcc, v1, 18                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v54, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v54, v8, v54, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,1,3) */
v_add_co_u32 v6, vcc, v1, 19                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v55, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v55, v8, v55, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v56, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v56, v8, v56, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,2,1) */
v_add_co_u32 v6, vcc, v1, 33                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v57, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v8, v57, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,2,2) */
v_add_co_u32 v6, vcc, v1, 34                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v58, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v58, v8, v58, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,2,3) */
v_add_co_u32 v6, vcc, v1, 35                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v59, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v59, v8, v59, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v60, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v60, v8, v60, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,3,1) */
v_add_co_u32 v6, vcc, v1, 49                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v61, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v61, v8, v61, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,3,2) */
v_add_co_u32 v6, vcc, v1, 50                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v62, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v8, v62, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,3,3) */
v_add_co_u32 v6, vcc, v1, 51                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v63, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v63, v8, v63, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v64, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v64, v8, v64, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,4,1) */
s_mov_b32 s80, 65                                  // coordOffset0 d0=4 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v65, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v65, v8, v65, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,4,2) */
s_mov_b32 s80, 66                                  // coordOffset0 d0=4 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v66, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v66, v8, v66, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,4,3) */
s_mov_b32 s80, 67                                  // coordOffset0 d0=4 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v67, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v67, v8, v67, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,5,0) */
s_mov_b32 s80, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v68, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v68, v8, v68, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,5,1) */
s_mov_b32 s80, 81                                  // coordOffset0 d0=5 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v69, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v69, v8, v69, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,5,2) */
s_mov_b32 s80, 82                                  // coordOffset0 d0=5 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v70, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v8, v70, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,5,3) */
s_mov_b32 s80, 83                                  // coordOffset0 d0=5 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v71, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v71, v8, v71, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,6,0) */
s_mov_b32 s80, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v72, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v72, v8, v72, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,6,1) */
s_mov_b32 s80, 97                                  // coordOffset0 d0=6 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v73, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v73, v8, v73, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,6,2) */
s_mov_b32 s80, 98                                  // coordOffset0 d0=6 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v74, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v74, v8, v74, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,6,3) */
s_mov_b32 s80, 99                                  // coordOffset0 d0=6 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v75, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v75, v8, v75, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,7,0) */
s_mov_b32 s80, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v76, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v76, v8, v76, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,7,1) */
s_mov_b32 s80, 113                                 // coordOffset0 d0=7 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v77, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v77, v8, v77, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,7,2) */
s_mov_b32 s80, 114                                 // coordOffset0 d0=7 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v78, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v78, v8, v78, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,7,3) */
s_mov_b32 s80, 115                                 // coordOffset0 d0=7 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v79, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v79, v8, v79, s[84:85]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc96           // copy acc to vreg[96]
v_accvgpr_read_b32 v[vgprValuC+13], acc97          // copy acc to vreg[97]
v_accvgpr_read_b32 v[vgprValuC+14], acc98          // copy acc to vreg[98]
v_accvgpr_read_b32 v[vgprValuC+15], acc99          // copy acc to vreg[99]
v_accvgpr_read_b32 v[vgprValuC+16], acc100         // copy acc to vreg[100]
v_accvgpr_read_b32 v[vgprValuC+17], acc101         // copy acc to vreg[101]
v_accvgpr_read_b32 v[vgprValuC+18], acc102         // copy acc to vreg[102]
v_accvgpr_read_b32 v[vgprValuC+19], acc103         // copy acc to vreg[103]
v_accvgpr_read_b32 v[vgprValuC+20], acc104         // copy acc to vreg[104]
v_accvgpr_read_b32 v[vgprValuC+21], acc105         // copy acc to vreg[105]
v_accvgpr_read_b32 v[vgprValuC+22], acc106         // copy acc to vreg[106]
v_accvgpr_read_b32 v[vgprValuC+23], acc107         // copy acc to vreg[107]
v_accvgpr_read_b32 v[vgprValuC+24], acc108         // copy acc to vreg[108]
v_accvgpr_read_b32 v[vgprValuC+25], acc109         // copy acc to vreg[109]
v_accvgpr_read_b32 v[vgprValuC+26], acc110         // copy acc to vreg[110]
v_accvgpr_read_b32 v[vgprValuC+27], acc111         // copy acc to vreg[111]
v_accvgpr_read_b32 v[vgprValuC+28], acc112         // copy acc to vreg[112]
v_accvgpr_read_b32 v[vgprValuC+29], acc113         // copy acc to vreg[113]
v_accvgpr_read_b32 v[vgprValuC+30], acc114         // copy acc to vreg[114]
v_accvgpr_read_b32 v[vgprValuC+31], acc115         // copy acc to vreg[115]
v_accvgpr_read_b32 v[vgprValuC+32], acc116         // copy acc to vreg[116]
v_accvgpr_read_b32 v[vgprValuC+33], acc117         // copy acc to vreg[117]
v_accvgpr_read_b32 v[vgprValuC+34], acc118         // copy acc to vreg[118]
v_accvgpr_read_b32 v[vgprValuC+35], acc119         // copy acc to vreg[119]
v_accvgpr_read_b32 v[vgprValuC+36], acc120         // copy acc to vreg[120]
v_accvgpr_read_b32 v[vgprValuC+37], acc121         // copy acc to vreg[121]
v_accvgpr_read_b32 v[vgprValuC+38], acc122         // copy acc to vreg[122]
v_accvgpr_read_b32 v[vgprValuC+39], acc123         // copy acc to vreg[123]
v_accvgpr_read_b32 v[vgprValuC+40], acc124         // copy acc to vreg[124]
v_accvgpr_read_b32 v[vgprValuC+41], acc125         // copy acc to vreg[125]
v_accvgpr_read_b32 v[vgprValuC+42], acc126         // copy acc to vreg[126]
v_accvgpr_read_b32 v[vgprValuC+43], acc127         // copy acc to vreg[127]

/* rC *= alpha batchElements=[(3, 0, 0, 0), (3, 0, 0, 1), (3, 0, 0, 2), (3, 0, 0, 3), (3, 1, 0, 0), (3, 1, 0, 1), (3, 1, 0, 2), (3, 1, 0, 3), (3, 2, 0, 0), (3, 2, 0, 1), (3, 2, 0, 2), (3, 2, 0, 3), (3, 3, 0, 0), (3, 3, 0, 1), (3, 3, 0, 2), (3, 3, 0, 3), (3, 4, 0, 0), (3, 4, 0, 1), (3, 4, 0, 2), (3, 4, 0, 3), (3, 5, 0, 0), (3, 5, 0, 1), (3, 5, 0, 2), (3, 5, 0, 3), (3, 6, 0, 0), (3, 6, 0, 1), (3, 6, 0, 2), (3, 6, 0, 3), (3, 7, 0, 0), (3, 7, 0, 1), (3, 7, 0, 2), (3, 7, 0, 3)] */

/* apply mask, calc new C and issue writes */
buffer_store_dword v9, v48, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v17, v49, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v18, v50, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v19, v51, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v20, v52, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v21, v53, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v22, v54, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v23, v55, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v24, v56, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v25, v57, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v26, v58, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v27, v59, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v28, v60, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v29, v61, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v30, v62, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v31, v63, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v32, v64, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v33, v65, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v34, v66, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v35, v67, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v36, v68, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v37, v69, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v38, v70, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v39, v71, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v40, v72, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v41, v73, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v42, v74, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v43, v75, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v44, v76, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v45, v77, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v46, v78, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dword v47, v79, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s14, label_GW_B0_FD0_VW1_Then_Deferred_Return, 4 // target branch offset
s_cmp_ge_i32 s14, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir             // jump when positive
s_abs_i32 s14, s14                                 // abs offset
s_sub_u32 s12, s12, s14                            // sub target branch offset
s_subb_u32 s13, s13, 0                             // sub high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_Return
label_DeferredReturnDir:
s_add_u32 s12, s12, s14                            // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_Return
label_GW_B0_FD0_VW4_Then_Deferred:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=16 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (0,1,0,0:vw4); (0,2,0,0:vw4); (0,3,0,0:vw4); (0,4,0,0:vw4); (0,5,0,0:vw4); (0,6,0,0:vw4); (0,7,0,0:vw4); (1,0,0,0:vw4); (1,1,0,0:vw4); (1,2,0,0:vw4); (1,3,0,0:vw4); (1,4,0,0:vw4); (1,5,0,0:vw4); (1,6,0,0:vw4); (1,7,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[80:81], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v9, v5, v1, 2                       // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v9, v8, v9, s[84:85]                 // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v17, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v17, v8, v17, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v18, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v18, v8, v18, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v19, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v19, v8, v19, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v84, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v84, v8, v84, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,5,0) */
s_mov_b32 s80, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v85, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v85, v8, v85, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,6,0) */
s_mov_b32 s80, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v86, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v86, v8, v86, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,7,0) */
s_mov_b32 s80, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v87, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v87, v8, v87, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s80, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s80                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s80, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s80                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[80:81], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v88, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v88, v8, v88, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v89, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v89, v8, v89, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v90, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v90, v8, v90, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v91, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v91, v8, v91, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v92, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v92, v8, v92, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,5,0) */
s_mov_b32 s80, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v93, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v93, v8, v93, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,6,0) */
s_mov_b32 s80, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v94, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v94, v8, v94, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,7,0) */
s_mov_b32 s80, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v95, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v95, v8, v95, s[84:85]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]
v_accvgpr_read_b32 v[vgprValuC+24], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+25], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+26], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+27], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+28], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+29], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+30], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+31], acc15          // copy acc to vreg[15]
v_accvgpr_read_b32 v[vgprValuC+32], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+33], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+34], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+35], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+36], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+37], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+38], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+39], acc23          // copy acc to vreg[23]
v_accvgpr_read_b32 v[vgprValuC+40], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+41], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+42], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+43], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+44], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+45], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+46], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+47], acc31          // copy acc to vreg[31]
v_accvgpr_read_b32 v[vgprValuC+48], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+49], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+50], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+51], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+52], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+53], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+54], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+55], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+56], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+57], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+58], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+59], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+60], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+61], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+62], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+63], acc47          // copy acc to vreg[47]
v_accvgpr_read_b32 v[vgprValuC+64], acc48          // copy acc to vreg[48]
v_accvgpr_read_b32 v[vgprValuC+65], acc49          // copy acc to vreg[49]
v_accvgpr_read_b32 v[vgprValuC+66], acc50          // copy acc to vreg[50]
v_accvgpr_read_b32 v[vgprValuC+67], acc51          // copy acc to vreg[51]
v_accvgpr_read_b32 v[vgprValuC+68], acc52          // copy acc to vreg[52]
v_accvgpr_read_b32 v[vgprValuC+69], acc53          // copy acc to vreg[53]
v_accvgpr_read_b32 v[vgprValuC+70], acc54          // copy acc to vreg[54]
v_accvgpr_read_b32 v[vgprValuC+71], acc55          // copy acc to vreg[55]
v_accvgpr_read_b32 v[vgprValuC+72], acc56          // copy acc to vreg[56]
v_accvgpr_read_b32 v[vgprValuC+73], acc57          // copy acc to vreg[57]
v_accvgpr_read_b32 v[vgprValuC+74], acc58          // copy acc to vreg[58]
v_accvgpr_read_b32 v[vgprValuC+75], acc59          // copy acc to vreg[59]
v_accvgpr_read_b32 v[vgprValuC+76], acc60          // copy acc to vreg[60]
v_accvgpr_read_b32 v[vgprValuC+77], acc61          // copy acc to vreg[61]
v_accvgpr_read_b32 v[vgprValuC+78], acc62          // copy acc to vreg[62]
v_accvgpr_read_b32 v[vgprValuC+79], acc63          // copy acc to vreg[63]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 1, 0, 0), (0, 2, 0, 0), (0, 3, 0, 0), (0, 4, 0, 0), (0, 5, 0, 0), (0, 6, 0, 0), (0, 7, 0, 0), (1, 0, 0, 0), (1, 1, 0, 0), (1, 2, 0, 0), (1, 3, 0, 0), (1, 4, 0, 0), (1, 5, 0, 0), (1, 6, 0, 0), (1, 7, 0, 0)] */

/* apply mask, calc new C and issue writes */
buffer_store_dwordx4 v[20:23], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[24:27], v17, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[28:31], v18, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[32:35], v19, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[36:39], v84, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[40:43], v85, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[44:47], v86, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[48:51], v87, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[52:55], v88, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[56:59], v89, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[60:63], v90, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[64:67], v91, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[68:71], v92, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[72:75], v93, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[76:79], v94, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[80:83], v95, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw4); (2,1,0,0:vw4); (2,2,0,0:vw4); (2,3,0,0:vw4); (2,4,0,0:vw4); (2,5,0,0:vw4); (2,6,0,0:vw4); (2,7,0,0:vw4); (3,0,0,0:vw4); (3,1,0,0:vw4); (3,2,0,0:vw4); (3,3,0,0:vw4); (3,4,0,0:vw4); (3,5,0,0:vw4); (3,6,0,0:vw4); (3,7,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s80, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s80                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s80, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s80                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[80:81], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v9, v5, v1, 2                       // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v9, v8, v9, s[84:85]                 // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v17, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v17, v8, v17, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v18, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v18, v8, v18, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v19, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v19, v8, v19, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v84, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v84, v8, v84, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,5,0) */
s_mov_b32 s80, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v85, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v85, v8, v85, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,6,0) */
s_mov_b32 s80, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v86, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v86, v8, v86, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,7,0) */
s_mov_b32 s80, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v87, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v87, v8, v87, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s80, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s80                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s80, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s80                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[80:81], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v88, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v88, v8, v88, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v89, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v89, v8, v89, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v90, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v90, v8, v90, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v91, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v91, v8, v91, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v92, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v92, v8, v92, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,5,0) */
s_mov_b32 s80, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v93, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v93, v8, v93, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,6,0) */
s_mov_b32 s80, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v94, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v94, v8, v94, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,7,0) */
s_mov_b32 s80, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v95, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v95, v8, v95, s[84:85]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+16], acc64          // copy acc to vreg[64]
v_accvgpr_read_b32 v[vgprValuC+17], acc65          // copy acc to vreg[65]
v_accvgpr_read_b32 v[vgprValuC+18], acc66          // copy acc to vreg[66]
v_accvgpr_read_b32 v[vgprValuC+19], acc67          // copy acc to vreg[67]
v_accvgpr_read_b32 v[vgprValuC+20], acc68          // copy acc to vreg[68]
v_accvgpr_read_b32 v[vgprValuC+21], acc69          // copy acc to vreg[69]
v_accvgpr_read_b32 v[vgprValuC+22], acc70          // copy acc to vreg[70]
v_accvgpr_read_b32 v[vgprValuC+23], acc71          // copy acc to vreg[71]
v_accvgpr_read_b32 v[vgprValuC+24], acc72          // copy acc to vreg[72]
v_accvgpr_read_b32 v[vgprValuC+25], acc73          // copy acc to vreg[73]
v_accvgpr_read_b32 v[vgprValuC+26], acc74          // copy acc to vreg[74]
v_accvgpr_read_b32 v[vgprValuC+27], acc75          // copy acc to vreg[75]
v_accvgpr_read_b32 v[vgprValuC+28], acc76          // copy acc to vreg[76]
v_accvgpr_read_b32 v[vgprValuC+29], acc77          // copy acc to vreg[77]
v_accvgpr_read_b32 v[vgprValuC+30], acc78          // copy acc to vreg[78]
v_accvgpr_read_b32 v[vgprValuC+31], acc79          // copy acc to vreg[79]
v_accvgpr_read_b32 v[vgprValuC+32], acc80          // copy acc to vreg[80]
v_accvgpr_read_b32 v[vgprValuC+33], acc81          // copy acc to vreg[81]
v_accvgpr_read_b32 v[vgprValuC+34], acc82          // copy acc to vreg[82]
v_accvgpr_read_b32 v[vgprValuC+35], acc83          // copy acc to vreg[83]
v_accvgpr_read_b32 v[vgprValuC+36], acc84          // copy acc to vreg[84]
v_accvgpr_read_b32 v[vgprValuC+37], acc85          // copy acc to vreg[85]
v_accvgpr_read_b32 v[vgprValuC+38], acc86          // copy acc to vreg[86]
v_accvgpr_read_b32 v[vgprValuC+39], acc87          // copy acc to vreg[87]
v_accvgpr_read_b32 v[vgprValuC+40], acc88          // copy acc to vreg[88]
v_accvgpr_read_b32 v[vgprValuC+41], acc89          // copy acc to vreg[89]
v_accvgpr_read_b32 v[vgprValuC+42], acc90          // copy acc to vreg[90]
v_accvgpr_read_b32 v[vgprValuC+43], acc91          // copy acc to vreg[91]
v_accvgpr_read_b32 v[vgprValuC+44], acc92          // copy acc to vreg[92]
v_accvgpr_read_b32 v[vgprValuC+45], acc93          // copy acc to vreg[93]
v_accvgpr_read_b32 v[vgprValuC+46], acc94          // copy acc to vreg[94]
v_accvgpr_read_b32 v[vgprValuC+47], acc95          // copy acc to vreg[95]
v_accvgpr_read_b32 v[vgprValuC+48], acc96          // copy acc to vreg[96]
v_accvgpr_read_b32 v[vgprValuC+49], acc97          // copy acc to vreg[97]
v_accvgpr_read_b32 v[vgprValuC+50], acc98          // copy acc to vreg[98]
v_accvgpr_read_b32 v[vgprValuC+51], acc99          // copy acc to vreg[99]
v_accvgpr_read_b32 v[vgprValuC+52], acc100         // copy acc to vreg[100]
v_accvgpr_read_b32 v[vgprValuC+53], acc101         // copy acc to vreg[101]
v_accvgpr_read_b32 v[vgprValuC+54], acc102         // copy acc to vreg[102]
v_accvgpr_read_b32 v[vgprValuC+55], acc103         // copy acc to vreg[103]
v_accvgpr_read_b32 v[vgprValuC+56], acc104         // copy acc to vreg[104]
v_accvgpr_read_b32 v[vgprValuC+57], acc105         // copy acc to vreg[105]
v_accvgpr_read_b32 v[vgprValuC+58], acc106         // copy acc to vreg[106]
v_accvgpr_read_b32 v[vgprValuC+59], acc107         // copy acc to vreg[107]
v_accvgpr_read_b32 v[vgprValuC+60], acc108         // copy acc to vreg[108]
v_accvgpr_read_b32 v[vgprValuC+61], acc109         // copy acc to vreg[109]
v_accvgpr_read_b32 v[vgprValuC+62], acc110         // copy acc to vreg[110]
v_accvgpr_read_b32 v[vgprValuC+63], acc111         // copy acc to vreg[111]
v_accvgpr_read_b32 v[vgprValuC+64], acc112         // copy acc to vreg[112]
v_accvgpr_read_b32 v[vgprValuC+65], acc113         // copy acc to vreg[113]
v_accvgpr_read_b32 v[vgprValuC+66], acc114         // copy acc to vreg[114]
v_accvgpr_read_b32 v[vgprValuC+67], acc115         // copy acc to vreg[115]
v_accvgpr_read_b32 v[vgprValuC+68], acc116         // copy acc to vreg[116]
v_accvgpr_read_b32 v[vgprValuC+69], acc117         // copy acc to vreg[117]
v_accvgpr_read_b32 v[vgprValuC+70], acc118         // copy acc to vreg[118]
v_accvgpr_read_b32 v[vgprValuC+71], acc119         // copy acc to vreg[119]
v_accvgpr_read_b32 v[vgprValuC+72], acc120         // copy acc to vreg[120]
v_accvgpr_read_b32 v[vgprValuC+73], acc121         // copy acc to vreg[121]
v_accvgpr_read_b32 v[vgprValuC+74], acc122         // copy acc to vreg[122]
v_accvgpr_read_b32 v[vgprValuC+75], acc123         // copy acc to vreg[123]
v_accvgpr_read_b32 v[vgprValuC+76], acc124         // copy acc to vreg[124]
v_accvgpr_read_b32 v[vgprValuC+77], acc125         // copy acc to vreg[125]
v_accvgpr_read_b32 v[vgprValuC+78], acc126         // copy acc to vreg[126]
v_accvgpr_read_b32 v[vgprValuC+79], acc127         // copy acc to vreg[127]

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 1, 0, 0), (2, 2, 0, 0), (2, 3, 0, 0), (2, 4, 0, 0), (2, 5, 0, 0), (2, 6, 0, 0), (2, 7, 0, 0), (3, 0, 0, 0), (3, 1, 0, 0), (3, 2, 0, 0), (3, 3, 0, 0), (3, 4, 0, 0), (3, 5, 0, 0), (3, 6, 0, 0), (3, 7, 0, 0)] */

/* apply mask, calc new C and issue writes */
buffer_store_dwordx4 v[20:23], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[24:27], v17, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[28:31], v18, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[32:35], v19, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[36:39], v84, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[40:43], v85, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[44:47], v86, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[48:51], v87, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[52:55], v88, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[56:59], v89, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[60:63], v90, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[64:67], v91, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[68:71], v92, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[72:75], v93, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[76:79], v94, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[80:83], v95, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s14, label_GW_B0_FD0_VW4_Then_Deferred_Return, 4 // target branch offset
s_cmp_ge_i32 s14, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_1           // jump when positive
s_abs_i32 s14, s14                                 // abs offset
s_sub_u32 s12, s12, s14                            // sub target branch offset
s_subb_u32 s13, s13, 0                             // sub high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_Return
label_DeferredReturnDir_1:
s_add_u32 s12, s12, s14                            // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_Return
label_GW_B0_FD0_VW1_Then_Deferred_1:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=32 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw1); (0,0,0,1:vw1); (0,0,0,2:vw1); (0,0,0,3:vw1); (0,1,0,0:vw1); (0,1,0,1:vw1); (0,1,0,2:vw1); (0,1,0,3:vw1); (0,2,0,0:vw1); (0,2,0,1:vw1); (0,2,0,2:vw1); (0,2,0,3:vw1); (0,3,0,0:vw1); (0,3,0,1:vw1); (0,3,0,2:vw1); (0,3,0,3:vw1); (0,4,0,0:vw1); (0,4,0,1:vw1); (0,4,0,2:vw1); (0,4,0,3:vw1); (0,5,0,0:vw1); (0,5,0,1:vw1); (0,5,0,2:vw1); (0,5,0,3:vw1); (0,6,0,0:vw1); (0,6,0,1:vw1); (0,6,0,2:vw1); (0,6,0,3:vw1); (0,7,0,0:vw1); (0,7,0,1:vw1); (0,7,0,2:vw1); (0,7,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[80:81], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v48, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v48, v8, v48, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v49, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v49, v8, v49, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v50, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v8, v50, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v51, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v51, v8, v51, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v52, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v8, v52, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,1,1) */
v_add_co_u32 v6, vcc, v1, 17                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v53, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v53, v8, v53, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,1,2) */
v_add_co_u32 v6, vcc, v1, 18                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v54, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v54, v8, v54, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,1,3) */
v_add_co_u32 v6, vcc, v1, 19                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v55, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v55, v8, v55, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v56, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v56, v8, v56, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,2,1) */
v_add_co_u32 v6, vcc, v1, 33                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v57, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v8, v57, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,2,2) */
v_add_co_u32 v6, vcc, v1, 34                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v58, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v58, v8, v58, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,2,3) */
v_add_co_u32 v6, vcc, v1, 35                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v59, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v59, v8, v59, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v60, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v60, v8, v60, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,3,1) */
v_add_co_u32 v6, vcc, v1, 49                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v61, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v61, v8, v61, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,3,2) */
v_add_co_u32 v6, vcc, v1, 50                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v62, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v8, v62, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,3,3) */
v_add_co_u32 v6, vcc, v1, 51                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v63, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v63, v8, v63, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v64, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v64, v8, v64, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,4,1) */
s_mov_b32 s80, 65                                  // coordOffset0 d0=4 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v65, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v65, v8, v65, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,4,2) */
s_mov_b32 s80, 66                                  // coordOffset0 d0=4 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v66, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v66, v8, v66, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,4,3) */
s_mov_b32 s80, 67                                  // coordOffset0 d0=4 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v67, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v67, v8, v67, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,5,0) */
s_mov_b32 s80, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v68, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v68, v8, v68, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,5,1) */
s_mov_b32 s80, 81                                  // coordOffset0 d0=5 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v69, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v69, v8, v69, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,5,2) */
s_mov_b32 s80, 82                                  // coordOffset0 d0=5 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v70, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v8, v70, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,5,3) */
s_mov_b32 s80, 83                                  // coordOffset0 d0=5 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v71, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v71, v8, v71, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,6,0) */
s_mov_b32 s80, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v72, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v72, v8, v72, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,6,1) */
s_mov_b32 s80, 97                                  // coordOffset0 d0=6 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v73, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v73, v8, v73, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,6,2) */
s_mov_b32 s80, 98                                  // coordOffset0 d0=6 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v74, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v74, v8, v74, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,6,3) */
s_mov_b32 s80, 99                                  // coordOffset0 d0=6 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v75, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v75, v8, v75, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,7,0) */
s_mov_b32 s80, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v76, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v76, v8, v76, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,7,1) */
s_mov_b32 s80, 113                                 // coordOffset0 d0=7 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v77, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v77, v8, v77, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,7,2) */
s_mov_b32 s80, 114                                 // coordOffset0 d0=7 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v78, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v78, v8, v78, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,7,3) */
s_mov_b32 s80, 115                                 // coordOffset0 d0=7 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v79, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v79, v8, v79, s[84:85]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc0            // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+13], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+14], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+15], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+16], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+17], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+18], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+19], acc7           // copy acc to vreg[7]
v_accvgpr_read_b32 v[vgprValuC+20], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+21], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+22], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+23], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+24], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+25], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+26], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+27], acc15          // copy acc to vreg[15]
v_accvgpr_read_b32 v[vgprValuC+28], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+29], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+30], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+31], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+32], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+33], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+34], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+35], acc23          // copy acc to vreg[23]
v_accvgpr_read_b32 v[vgprValuC+36], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+37], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+38], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+39], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+40], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+41], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+42], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+43], acc31          // copy acc to vreg[31]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 0, 0, 1), (0, 0, 0, 2), (0, 0, 0, 3), (0, 1, 0, 0), (0, 1, 0, 1), (0, 1, 0, 2), (0, 1, 0, 3), (0, 2, 0, 0), (0, 2, 0, 1), (0, 2, 0, 2), (0, 2, 0, 3), (0, 3, 0, 0), (0, 3, 0, 1), (0, 3, 0, 2), (0, 3, 0, 3), (0, 4, 0, 0), (0, 4, 0, 1), (0, 4, 0, 2), (0, 4, 0, 3), (0, 5, 0, 0), (0, 5, 0, 1), (0, 5, 0, 2), (0, 5, 0, 3), (0, 6, 0, 0), (0, 6, 0, 1), (0, 6, 0, 2), (0, 6, 0, 3), (0, 7, 0, 0), (0, 7, 0, 1), (0, 7, 0, 2), (0, 7, 0, 3)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+14:vgprValuC+14+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+14:vgprValuC+14+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+16:vgprValuC+16+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+18:vgprValuC+18+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+20:vgprValuC+20+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+22:vgprValuC+22+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+24:vgprValuC+24+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+24:vgprValuC+24+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+26:vgprValuC+26+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+26:vgprValuC+26+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+36:vgprValuC+36+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+36:vgprValuC+36+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+38:vgprValuC+38+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+38:vgprValuC+38+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+40:vgprValuC+40+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+40:vgprValuC+40+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+42:vgprValuC+42+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+42:vgprValuC+42+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_cvt_pk_bf16_f32 v9, v[vgprValuC+5], v[vgprValuC+5] // convert C to bf16 in gwvw==1
buffer_store_short v9, v48, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v17, v[vgprValuC+13], v[vgprValuC+13] // convert C to bf16 in gwvw==1
buffer_store_short v17, v49, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v18, v[vgprValuC+14], v[vgprValuC+14] // convert C to bf16 in gwvw==1
buffer_store_short v18, v50, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v19, v[vgprValuC+15], v[vgprValuC+15] // convert C to bf16 in gwvw==1
buffer_store_short v19, v51, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v20, v[vgprValuC+16], v[vgprValuC+16] // convert C to bf16 in gwvw==1
buffer_store_short v20, v52, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v21, v[vgprValuC+17], v[vgprValuC+17] // convert C to bf16 in gwvw==1
buffer_store_short v21, v53, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v22, v[vgprValuC+18], v[vgprValuC+18] // convert C to bf16 in gwvw==1
buffer_store_short v22, v54, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v23, v[vgprValuC+19], v[vgprValuC+19] // convert C to bf16 in gwvw==1
buffer_store_short v23, v55, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v24, v[vgprValuC+20], v[vgprValuC+20] // convert C to bf16 in gwvw==1
buffer_store_short v24, v56, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v25, v[vgprValuC+21], v[vgprValuC+21] // convert C to bf16 in gwvw==1
buffer_store_short v25, v57, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v26, v[vgprValuC+22], v[vgprValuC+22] // convert C to bf16 in gwvw==1
buffer_store_short v26, v58, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v27, v[vgprValuC+23], v[vgprValuC+23] // convert C to bf16 in gwvw==1
buffer_store_short v27, v59, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v28, v[vgprValuC+24], v[vgprValuC+24] // convert C to bf16 in gwvw==1
buffer_store_short v28, v60, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v29, v[vgprValuC+25], v[vgprValuC+25] // convert C to bf16 in gwvw==1
buffer_store_short v29, v61, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v30, v[vgprValuC+26], v[vgprValuC+26] // convert C to bf16 in gwvw==1
buffer_store_short v30, v62, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v31, v[vgprValuC+27], v[vgprValuC+27] // convert C to bf16 in gwvw==1
buffer_store_short v31, v63, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+28] // convert C to bf16 in gwvw==1
buffer_store_short v32, v64, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v33, v[vgprValuC+29], v[vgprValuC+29] // convert C to bf16 in gwvw==1
buffer_store_short v33, v65, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v34, v[vgprValuC+30], v[vgprValuC+30] // convert C to bf16 in gwvw==1
buffer_store_short v34, v66, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v35, v[vgprValuC+31], v[vgprValuC+31] // convert C to bf16 in gwvw==1
buffer_store_short v35, v67, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+32] // convert C to bf16 in gwvw==1
buffer_store_short v36, v68, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v37, v[vgprValuC+33], v[vgprValuC+33] // convert C to bf16 in gwvw==1
buffer_store_short v37, v69, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v38, v[vgprValuC+34], v[vgprValuC+34] // convert C to bf16 in gwvw==1
buffer_store_short v38, v70, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v39, v[vgprValuC+35], v[vgprValuC+35] // convert C to bf16 in gwvw==1
buffer_store_short v39, v71, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v40, v[vgprValuC+36], v[vgprValuC+36] // convert C to bf16 in gwvw==1
buffer_store_short v40, v72, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v41, v[vgprValuC+37], v[vgprValuC+37] // convert C to bf16 in gwvw==1
buffer_store_short v41, v73, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v42, v[vgprValuC+38], v[vgprValuC+38] // convert C to bf16 in gwvw==1
buffer_store_short v42, v74, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v43, v[vgprValuC+39], v[vgprValuC+39] // convert C to bf16 in gwvw==1
buffer_store_short v43, v75, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v44, v[vgprValuC+40], v[vgprValuC+40] // convert C to bf16 in gwvw==1
buffer_store_short v44, v76, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v45, v[vgprValuC+41], v[vgprValuC+41] // convert C to bf16 in gwvw==1
buffer_store_short v45, v77, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v46, v[vgprValuC+42], v[vgprValuC+42] // convert C to bf16 in gwvw==1
buffer_store_short v46, v78, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v47, v[vgprValuC+43], v[vgprValuC+43] // convert C to bf16 in gwvw==1
buffer_store_short v47, v79, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (1,0,0,0:vw1); (1,0,0,1:vw1); (1,0,0,2:vw1); (1,0,0,3:vw1); (1,1,0,0:vw1); (1,1,0,1:vw1); (1,1,0,2:vw1); (1,1,0,3:vw1); (1,2,0,0:vw1); (1,2,0,1:vw1); (1,2,0,2:vw1); (1,2,0,3:vw1); (1,3,0,0:vw1); (1,3,0,1:vw1); (1,3,0,2:vw1); (1,3,0,3:vw1); (1,4,0,0:vw1); (1,4,0,1:vw1); (1,4,0,2:vw1); (1,4,0,3:vw1); (1,5,0,0:vw1); (1,5,0,1:vw1); (1,5,0,2:vw1); (1,5,0,3:vw1); (1,6,0,0:vw1); (1,6,0,1:vw1); (1,6,0,2:vw1); (1,6,0,3:vw1); (1,7,0,0:vw1); (1,7,0,1:vw1); (1,7,0,2:vw1); (1,7,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s80, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s80                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s80, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s80                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[80:81], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v48, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v48, v8, v48, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v49, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v49, v8, v49, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v50, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v8, v50, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v51, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v51, v8, v51, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v52, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v8, v52, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,1,1) */
v_add_co_u32 v6, vcc, v1, 17                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v53, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v53, v8, v53, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,1,2) */
v_add_co_u32 v6, vcc, v1, 18                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v54, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v54, v8, v54, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,1,3) */
v_add_co_u32 v6, vcc, v1, 19                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v55, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v55, v8, v55, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v56, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v56, v8, v56, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,2,1) */
v_add_co_u32 v6, vcc, v1, 33                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v57, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v8, v57, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,2,2) */
v_add_co_u32 v6, vcc, v1, 34                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v58, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v58, v8, v58, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,2,3) */
v_add_co_u32 v6, vcc, v1, 35                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v59, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v59, v8, v59, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v60, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v60, v8, v60, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,3,1) */
v_add_co_u32 v6, vcc, v1, 49                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v61, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v61, v8, v61, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,3,2) */
v_add_co_u32 v6, vcc, v1, 50                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v62, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v8, v62, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,3,3) */
v_add_co_u32 v6, vcc, v1, 51                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v63, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v63, v8, v63, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v64, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v64, v8, v64, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,4,1) */
s_mov_b32 s80, 65                                  // coordOffset0 d0=4 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v65, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v65, v8, v65, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,4,2) */
s_mov_b32 s80, 66                                  // coordOffset0 d0=4 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v66, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v66, v8, v66, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,4,3) */
s_mov_b32 s80, 67                                  // coordOffset0 d0=4 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v67, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v67, v8, v67, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,5,0) */
s_mov_b32 s80, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v68, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v68, v8, v68, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,5,1) */
s_mov_b32 s80, 81                                  // coordOffset0 d0=5 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v69, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v69, v8, v69, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,5,2) */
s_mov_b32 s80, 82                                  // coordOffset0 d0=5 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v70, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v8, v70, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,5,3) */
s_mov_b32 s80, 83                                  // coordOffset0 d0=5 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v71, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v71, v8, v71, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,6,0) */
s_mov_b32 s80, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v72, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v72, v8, v72, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,6,1) */
s_mov_b32 s80, 97                                  // coordOffset0 d0=6 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v73, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v73, v8, v73, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,6,2) */
s_mov_b32 s80, 98                                  // coordOffset0 d0=6 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v74, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v74, v8, v74, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,6,3) */
s_mov_b32 s80, 99                                  // coordOffset0 d0=6 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v75, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v75, v8, v75, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,7,0) */
s_mov_b32 s80, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v76, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v76, v8, v76, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,7,1) */
s_mov_b32 s80, 113                                 // coordOffset0 d0=7 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v77, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v77, v8, v77, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,7,2) */
s_mov_b32 s80, 114                                 // coordOffset0 d0=7 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v78, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v78, v8, v78, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,7,3) */
s_mov_b32 s80, 115                                 // coordOffset0 d0=7 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v79, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v79, v8, v79, s[84:85]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc32           // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+13], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+14], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+15], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+16], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+17], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+18], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+19], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+20], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+21], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+22], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+23], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+24], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+25], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+26], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+27], acc47          // copy acc to vreg[47]
v_accvgpr_read_b32 v[vgprValuC+28], acc48          // copy acc to vreg[48]
v_accvgpr_read_b32 v[vgprValuC+29], acc49          // copy acc to vreg[49]
v_accvgpr_read_b32 v[vgprValuC+30], acc50          // copy acc to vreg[50]
v_accvgpr_read_b32 v[vgprValuC+31], acc51          // copy acc to vreg[51]
v_accvgpr_read_b32 v[vgprValuC+32], acc52          // copy acc to vreg[52]
v_accvgpr_read_b32 v[vgprValuC+33], acc53          // copy acc to vreg[53]
v_accvgpr_read_b32 v[vgprValuC+34], acc54          // copy acc to vreg[54]
v_accvgpr_read_b32 v[vgprValuC+35], acc55          // copy acc to vreg[55]
v_accvgpr_read_b32 v[vgprValuC+36], acc56          // copy acc to vreg[56]
v_accvgpr_read_b32 v[vgprValuC+37], acc57          // copy acc to vreg[57]
v_accvgpr_read_b32 v[vgprValuC+38], acc58          // copy acc to vreg[58]
v_accvgpr_read_b32 v[vgprValuC+39], acc59          // copy acc to vreg[59]
v_accvgpr_read_b32 v[vgprValuC+40], acc60          // copy acc to vreg[60]
v_accvgpr_read_b32 v[vgprValuC+41], acc61          // copy acc to vreg[61]
v_accvgpr_read_b32 v[vgprValuC+42], acc62          // copy acc to vreg[62]
v_accvgpr_read_b32 v[vgprValuC+43], acc63          // copy acc to vreg[63]

/* rC *= alpha batchElements=[(1, 0, 0, 0), (1, 0, 0, 1), (1, 0, 0, 2), (1, 0, 0, 3), (1, 1, 0, 0), (1, 1, 0, 1), (1, 1, 0, 2), (1, 1, 0, 3), (1, 2, 0, 0), (1, 2, 0, 1), (1, 2, 0, 2), (1, 2, 0, 3), (1, 3, 0, 0), (1, 3, 0, 1), (1, 3, 0, 2), (1, 3, 0, 3), (1, 4, 0, 0), (1, 4, 0, 1), (1, 4, 0, 2), (1, 4, 0, 3), (1, 5, 0, 0), (1, 5, 0, 1), (1, 5, 0, 2), (1, 5, 0, 3), (1, 6, 0, 0), (1, 6, 0, 1), (1, 6, 0, 2), (1, 6, 0, 3), (1, 7, 0, 0), (1, 7, 0, 1), (1, 7, 0, 2), (1, 7, 0, 3)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+14:vgprValuC+14+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+14:vgprValuC+14+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+16:vgprValuC+16+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+18:vgprValuC+18+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+20:vgprValuC+20+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+22:vgprValuC+22+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+24:vgprValuC+24+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+24:vgprValuC+24+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+26:vgprValuC+26+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+26:vgprValuC+26+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+36:vgprValuC+36+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+36:vgprValuC+36+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+38:vgprValuC+38+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+38:vgprValuC+38+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+40:vgprValuC+40+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+40:vgprValuC+40+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+42:vgprValuC+42+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+42:vgprValuC+42+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_cvt_pk_bf16_f32 v9, v[vgprValuC+5], v[vgprValuC+5] // convert C to bf16 in gwvw==1
buffer_store_short v9, v48, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v17, v[vgprValuC+13], v[vgprValuC+13] // convert C to bf16 in gwvw==1
buffer_store_short v17, v49, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v18, v[vgprValuC+14], v[vgprValuC+14] // convert C to bf16 in gwvw==1
buffer_store_short v18, v50, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v19, v[vgprValuC+15], v[vgprValuC+15] // convert C to bf16 in gwvw==1
buffer_store_short v19, v51, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v20, v[vgprValuC+16], v[vgprValuC+16] // convert C to bf16 in gwvw==1
buffer_store_short v20, v52, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v21, v[vgprValuC+17], v[vgprValuC+17] // convert C to bf16 in gwvw==1
buffer_store_short v21, v53, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v22, v[vgprValuC+18], v[vgprValuC+18] // convert C to bf16 in gwvw==1
buffer_store_short v22, v54, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v23, v[vgprValuC+19], v[vgprValuC+19] // convert C to bf16 in gwvw==1
buffer_store_short v23, v55, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v24, v[vgprValuC+20], v[vgprValuC+20] // convert C to bf16 in gwvw==1
buffer_store_short v24, v56, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v25, v[vgprValuC+21], v[vgprValuC+21] // convert C to bf16 in gwvw==1
buffer_store_short v25, v57, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v26, v[vgprValuC+22], v[vgprValuC+22] // convert C to bf16 in gwvw==1
buffer_store_short v26, v58, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v27, v[vgprValuC+23], v[vgprValuC+23] // convert C to bf16 in gwvw==1
buffer_store_short v27, v59, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v28, v[vgprValuC+24], v[vgprValuC+24] // convert C to bf16 in gwvw==1
buffer_store_short v28, v60, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v29, v[vgprValuC+25], v[vgprValuC+25] // convert C to bf16 in gwvw==1
buffer_store_short v29, v61, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v30, v[vgprValuC+26], v[vgprValuC+26] // convert C to bf16 in gwvw==1
buffer_store_short v30, v62, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v31, v[vgprValuC+27], v[vgprValuC+27] // convert C to bf16 in gwvw==1
buffer_store_short v31, v63, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+28] // convert C to bf16 in gwvw==1
buffer_store_short v32, v64, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v33, v[vgprValuC+29], v[vgprValuC+29] // convert C to bf16 in gwvw==1
buffer_store_short v33, v65, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v34, v[vgprValuC+30], v[vgprValuC+30] // convert C to bf16 in gwvw==1
buffer_store_short v34, v66, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v35, v[vgprValuC+31], v[vgprValuC+31] // convert C to bf16 in gwvw==1
buffer_store_short v35, v67, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+32] // convert C to bf16 in gwvw==1
buffer_store_short v36, v68, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v37, v[vgprValuC+33], v[vgprValuC+33] // convert C to bf16 in gwvw==1
buffer_store_short v37, v69, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v38, v[vgprValuC+34], v[vgprValuC+34] // convert C to bf16 in gwvw==1
buffer_store_short v38, v70, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v39, v[vgprValuC+35], v[vgprValuC+35] // convert C to bf16 in gwvw==1
buffer_store_short v39, v71, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v40, v[vgprValuC+36], v[vgprValuC+36] // convert C to bf16 in gwvw==1
buffer_store_short v40, v72, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v41, v[vgprValuC+37], v[vgprValuC+37] // convert C to bf16 in gwvw==1
buffer_store_short v41, v73, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v42, v[vgprValuC+38], v[vgprValuC+38] // convert C to bf16 in gwvw==1
buffer_store_short v42, v74, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v43, v[vgprValuC+39], v[vgprValuC+39] // convert C to bf16 in gwvw==1
buffer_store_short v43, v75, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v44, v[vgprValuC+40], v[vgprValuC+40] // convert C to bf16 in gwvw==1
buffer_store_short v44, v76, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v45, v[vgprValuC+41], v[vgprValuC+41] // convert C to bf16 in gwvw==1
buffer_store_short v45, v77, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v46, v[vgprValuC+42], v[vgprValuC+42] // convert C to bf16 in gwvw==1
buffer_store_short v46, v78, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v47, v[vgprValuC+43], v[vgprValuC+43] // convert C to bf16 in gwvw==1
buffer_store_short v47, v79, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #2 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw1); (2,0,0,1:vw1); (2,0,0,2:vw1); (2,0,0,3:vw1); (2,1,0,0:vw1); (2,1,0,1:vw1); (2,1,0,2:vw1); (2,1,0,3:vw1); (2,2,0,0:vw1); (2,2,0,1:vw1); (2,2,0,2:vw1); (2,2,0,3:vw1); (2,3,0,0:vw1); (2,3,0,1:vw1); (2,3,0,2:vw1); (2,3,0,3:vw1); (2,4,0,0:vw1); (2,4,0,1:vw1); (2,4,0,2:vw1); (2,4,0,3:vw1); (2,5,0,0:vw1); (2,5,0,1:vw1); (2,5,0,2:vw1); (2,5,0,3:vw1); (2,6,0,0:vw1); (2,6,0,1:vw1); (2,6,0,2:vw1); (2,6,0,3:vw1); (2,7,0,0:vw1); (2,7,0,1:vw1); (2,7,0,2:vw1); (2,7,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s80, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s80                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s80, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s80                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[80:81], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v48, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v48, v8, v48, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v49, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v49, v8, v49, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v50, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v8, v50, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v51, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v51, v8, v51, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v52, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v8, v52, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,1,1) */
v_add_co_u32 v6, vcc, v1, 17                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v53, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v53, v8, v53, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,1,2) */
v_add_co_u32 v6, vcc, v1, 18                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v54, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v54, v8, v54, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,1,3) */
v_add_co_u32 v6, vcc, v1, 19                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v55, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v55, v8, v55, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v56, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v56, v8, v56, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,2,1) */
v_add_co_u32 v6, vcc, v1, 33                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v57, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v8, v57, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,2,2) */
v_add_co_u32 v6, vcc, v1, 34                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v58, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v58, v8, v58, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,2,3) */
v_add_co_u32 v6, vcc, v1, 35                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v59, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v59, v8, v59, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v60, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v60, v8, v60, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,3,1) */
v_add_co_u32 v6, vcc, v1, 49                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v61, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v61, v8, v61, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,3,2) */
v_add_co_u32 v6, vcc, v1, 50                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v62, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v8, v62, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,3,3) */
v_add_co_u32 v6, vcc, v1, 51                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v63, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v63, v8, v63, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v64, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v64, v8, v64, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,4,1) */
s_mov_b32 s80, 65                                  // coordOffset0 d0=4 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v65, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v65, v8, v65, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,4,2) */
s_mov_b32 s80, 66                                  // coordOffset0 d0=4 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v66, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v66, v8, v66, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,4,3) */
s_mov_b32 s80, 67                                  // coordOffset0 d0=4 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v67, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v67, v8, v67, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,5,0) */
s_mov_b32 s80, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v68, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v68, v8, v68, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,5,1) */
s_mov_b32 s80, 81                                  // coordOffset0 d0=5 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v69, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v69, v8, v69, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,5,2) */
s_mov_b32 s80, 82                                  // coordOffset0 d0=5 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v70, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v8, v70, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,5,3) */
s_mov_b32 s80, 83                                  // coordOffset0 d0=5 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v71, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v71, v8, v71, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,6,0) */
s_mov_b32 s80, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v72, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v72, v8, v72, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,6,1) */
s_mov_b32 s80, 97                                  // coordOffset0 d0=6 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v73, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v73, v8, v73, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,6,2) */
s_mov_b32 s80, 98                                  // coordOffset0 d0=6 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v74, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v74, v8, v74, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,6,3) */
s_mov_b32 s80, 99                                  // coordOffset0 d0=6 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v75, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v75, v8, v75, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,7,0) */
s_mov_b32 s80, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v76, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v76, v8, v76, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,7,1) */
s_mov_b32 s80, 113                                 // coordOffset0 d0=7 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v77, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v77, v8, v77, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,7,2) */
s_mov_b32 s80, 114                                 // coordOffset0 d0=7 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v78, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v78, v8, v78, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,7,3) */
s_mov_b32 s80, 115                                 // coordOffset0 d0=7 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v79, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v79, v8, v79, s[84:85]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc64           // copy acc to vreg[64]
v_accvgpr_read_b32 v[vgprValuC+13], acc65          // copy acc to vreg[65]
v_accvgpr_read_b32 v[vgprValuC+14], acc66          // copy acc to vreg[66]
v_accvgpr_read_b32 v[vgprValuC+15], acc67          // copy acc to vreg[67]
v_accvgpr_read_b32 v[vgprValuC+16], acc68          // copy acc to vreg[68]
v_accvgpr_read_b32 v[vgprValuC+17], acc69          // copy acc to vreg[69]
v_accvgpr_read_b32 v[vgprValuC+18], acc70          // copy acc to vreg[70]
v_accvgpr_read_b32 v[vgprValuC+19], acc71          // copy acc to vreg[71]
v_accvgpr_read_b32 v[vgprValuC+20], acc72          // copy acc to vreg[72]
v_accvgpr_read_b32 v[vgprValuC+21], acc73          // copy acc to vreg[73]
v_accvgpr_read_b32 v[vgprValuC+22], acc74          // copy acc to vreg[74]
v_accvgpr_read_b32 v[vgprValuC+23], acc75          // copy acc to vreg[75]
v_accvgpr_read_b32 v[vgprValuC+24], acc76          // copy acc to vreg[76]
v_accvgpr_read_b32 v[vgprValuC+25], acc77          // copy acc to vreg[77]
v_accvgpr_read_b32 v[vgprValuC+26], acc78          // copy acc to vreg[78]
v_accvgpr_read_b32 v[vgprValuC+27], acc79          // copy acc to vreg[79]
v_accvgpr_read_b32 v[vgprValuC+28], acc80          // copy acc to vreg[80]
v_accvgpr_read_b32 v[vgprValuC+29], acc81          // copy acc to vreg[81]
v_accvgpr_read_b32 v[vgprValuC+30], acc82          // copy acc to vreg[82]
v_accvgpr_read_b32 v[vgprValuC+31], acc83          // copy acc to vreg[83]
v_accvgpr_read_b32 v[vgprValuC+32], acc84          // copy acc to vreg[84]
v_accvgpr_read_b32 v[vgprValuC+33], acc85          // copy acc to vreg[85]
v_accvgpr_read_b32 v[vgprValuC+34], acc86          // copy acc to vreg[86]
v_accvgpr_read_b32 v[vgprValuC+35], acc87          // copy acc to vreg[87]
v_accvgpr_read_b32 v[vgprValuC+36], acc88          // copy acc to vreg[88]
v_accvgpr_read_b32 v[vgprValuC+37], acc89          // copy acc to vreg[89]
v_accvgpr_read_b32 v[vgprValuC+38], acc90          // copy acc to vreg[90]
v_accvgpr_read_b32 v[vgprValuC+39], acc91          // copy acc to vreg[91]
v_accvgpr_read_b32 v[vgprValuC+40], acc92          // copy acc to vreg[92]
v_accvgpr_read_b32 v[vgprValuC+41], acc93          // copy acc to vreg[93]
v_accvgpr_read_b32 v[vgprValuC+42], acc94          // copy acc to vreg[94]
v_accvgpr_read_b32 v[vgprValuC+43], acc95          // copy acc to vreg[95]

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 0, 0, 1), (2, 0, 0, 2), (2, 0, 0, 3), (2, 1, 0, 0), (2, 1, 0, 1), (2, 1, 0, 2), (2, 1, 0, 3), (2, 2, 0, 0), (2, 2, 0, 1), (2, 2, 0, 2), (2, 2, 0, 3), (2, 3, 0, 0), (2, 3, 0, 1), (2, 3, 0, 2), (2, 3, 0, 3), (2, 4, 0, 0), (2, 4, 0, 1), (2, 4, 0, 2), (2, 4, 0, 3), (2, 5, 0, 0), (2, 5, 0, 1), (2, 5, 0, 2), (2, 5, 0, 3), (2, 6, 0, 0), (2, 6, 0, 1), (2, 6, 0, 2), (2, 6, 0, 3), (2, 7, 0, 0), (2, 7, 0, 1), (2, 7, 0, 2), (2, 7, 0, 3)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+14:vgprValuC+14+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+14:vgprValuC+14+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+16:vgprValuC+16+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+18:vgprValuC+18+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+20:vgprValuC+20+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+22:vgprValuC+22+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+24:vgprValuC+24+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+24:vgprValuC+24+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+26:vgprValuC+26+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+26:vgprValuC+26+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+36:vgprValuC+36+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+36:vgprValuC+36+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+38:vgprValuC+38+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+38:vgprValuC+38+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+40:vgprValuC+40+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+40:vgprValuC+40+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+42:vgprValuC+42+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+42:vgprValuC+42+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_cvt_pk_bf16_f32 v9, v[vgprValuC+5], v[vgprValuC+5] // convert C to bf16 in gwvw==1
buffer_store_short v9, v48, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v17, v[vgprValuC+13], v[vgprValuC+13] // convert C to bf16 in gwvw==1
buffer_store_short v17, v49, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v18, v[vgprValuC+14], v[vgprValuC+14] // convert C to bf16 in gwvw==1
buffer_store_short v18, v50, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v19, v[vgprValuC+15], v[vgprValuC+15] // convert C to bf16 in gwvw==1
buffer_store_short v19, v51, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v20, v[vgprValuC+16], v[vgprValuC+16] // convert C to bf16 in gwvw==1
buffer_store_short v20, v52, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v21, v[vgprValuC+17], v[vgprValuC+17] // convert C to bf16 in gwvw==1
buffer_store_short v21, v53, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v22, v[vgprValuC+18], v[vgprValuC+18] // convert C to bf16 in gwvw==1
buffer_store_short v22, v54, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v23, v[vgprValuC+19], v[vgprValuC+19] // convert C to bf16 in gwvw==1
buffer_store_short v23, v55, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v24, v[vgprValuC+20], v[vgprValuC+20] // convert C to bf16 in gwvw==1
buffer_store_short v24, v56, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v25, v[vgprValuC+21], v[vgprValuC+21] // convert C to bf16 in gwvw==1
buffer_store_short v25, v57, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v26, v[vgprValuC+22], v[vgprValuC+22] // convert C to bf16 in gwvw==1
buffer_store_short v26, v58, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v27, v[vgprValuC+23], v[vgprValuC+23] // convert C to bf16 in gwvw==1
buffer_store_short v27, v59, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v28, v[vgprValuC+24], v[vgprValuC+24] // convert C to bf16 in gwvw==1
buffer_store_short v28, v60, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v29, v[vgprValuC+25], v[vgprValuC+25] // convert C to bf16 in gwvw==1
buffer_store_short v29, v61, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v30, v[vgprValuC+26], v[vgprValuC+26] // convert C to bf16 in gwvw==1
buffer_store_short v30, v62, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v31, v[vgprValuC+27], v[vgprValuC+27] // convert C to bf16 in gwvw==1
buffer_store_short v31, v63, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+28] // convert C to bf16 in gwvw==1
buffer_store_short v32, v64, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v33, v[vgprValuC+29], v[vgprValuC+29] // convert C to bf16 in gwvw==1
buffer_store_short v33, v65, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v34, v[vgprValuC+30], v[vgprValuC+30] // convert C to bf16 in gwvw==1
buffer_store_short v34, v66, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v35, v[vgprValuC+31], v[vgprValuC+31] // convert C to bf16 in gwvw==1
buffer_store_short v35, v67, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+32] // convert C to bf16 in gwvw==1
buffer_store_short v36, v68, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v37, v[vgprValuC+33], v[vgprValuC+33] // convert C to bf16 in gwvw==1
buffer_store_short v37, v69, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v38, v[vgprValuC+34], v[vgprValuC+34] // convert C to bf16 in gwvw==1
buffer_store_short v38, v70, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v39, v[vgprValuC+35], v[vgprValuC+35] // convert C to bf16 in gwvw==1
buffer_store_short v39, v71, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v40, v[vgprValuC+36], v[vgprValuC+36] // convert C to bf16 in gwvw==1
buffer_store_short v40, v72, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v41, v[vgprValuC+37], v[vgprValuC+37] // convert C to bf16 in gwvw==1
buffer_store_short v41, v73, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v42, v[vgprValuC+38], v[vgprValuC+38] // convert C to bf16 in gwvw==1
buffer_store_short v42, v74, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v43, v[vgprValuC+39], v[vgprValuC+39] // convert C to bf16 in gwvw==1
buffer_store_short v43, v75, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v44, v[vgprValuC+40], v[vgprValuC+40] // convert C to bf16 in gwvw==1
buffer_store_short v44, v76, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v45, v[vgprValuC+41], v[vgprValuC+41] // convert C to bf16 in gwvw==1
buffer_store_short v45, v77, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v46, v[vgprValuC+42], v[vgprValuC+42] // convert C to bf16 in gwvw==1
buffer_store_short v46, v78, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v47, v[vgprValuC+43], v[vgprValuC+43] // convert C to bf16 in gwvw==1
buffer_store_short v47, v79, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #3 (d1,d0,vc1,vc0) = */
/*    (3,0,0,0:vw1); (3,0,0,1:vw1); (3,0,0,2:vw1); (3,0,0,3:vw1); (3,1,0,0:vw1); (3,1,0,1:vw1); (3,1,0,2:vw1); (3,1,0,3:vw1); (3,2,0,0:vw1); (3,2,0,1:vw1); (3,2,0,2:vw1); (3,2,0,3:vw1); (3,3,0,0:vw1); (3,3,0,1:vw1); (3,3,0,2:vw1); (3,3,0,3:vw1); (3,4,0,0:vw1); (3,4,0,1:vw1); (3,4,0,2:vw1); (3,4,0,3:vw1); (3,5,0,0:vw1); (3,5,0,1:vw1); (3,5,0,2:vw1); (3,5,0,3:vw1); (3,6,0,0:vw1); (3,6,0,1:vw1); (3,6,0,2:vw1); (3,6,0,3:vw1); (3,7,0,0:vw1); (3,7,0,1:vw1); (3,7,0,2:vw1); (3,7,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s80, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s80                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s80, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s80                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[80:81], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v48, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v48, v8, v48, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v49, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v49, v8, v49, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v50, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v50, v8, v50, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v51, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v51, v8, v51, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v52, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v52, v8, v52, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,1,1) */
v_add_co_u32 v6, vcc, v1, 17                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v53, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v53, v8, v53, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,1,2) */
v_add_co_u32 v6, vcc, v1, 18                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v54, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v54, v8, v54, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,1,3) */
v_add_co_u32 v6, vcc, v1, 19                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v55, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v55, v8, v55, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v56, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v56, v8, v56, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,2,1) */
v_add_co_u32 v6, vcc, v1, 33                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v57, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v57, v8, v57, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,2,2) */
v_add_co_u32 v6, vcc, v1, 34                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v58, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v58, v8, v58, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,2,3) */
v_add_co_u32 v6, vcc, v1, 35                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v59, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v59, v8, v59, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v60, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v60, v8, v60, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,3,1) */
v_add_co_u32 v6, vcc, v1, 49                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v61, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v61, v8, v61, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,3,2) */
v_add_co_u32 v6, vcc, v1, 50                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v62, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v62, v8, v62, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,3,3) */
v_add_co_u32 v6, vcc, v1, 51                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v63, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v63, v8, v63, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v64, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v64, v8, v64, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,4,1) */
s_mov_b32 s80, 65                                  // coordOffset0 d0=4 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v65, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v65, v8, v65, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,4,2) */
s_mov_b32 s80, 66                                  // coordOffset0 d0=4 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v66, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v66, v8, v66, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,4,3) */
s_mov_b32 s80, 67                                  // coordOffset0 d0=4 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v67, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v67, v8, v67, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,5,0) */
s_mov_b32 s80, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v68, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v68, v8, v68, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,5,1) */
s_mov_b32 s80, 81                                  // coordOffset0 d0=5 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v69, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v69, v8, v69, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,5,2) */
s_mov_b32 s80, 82                                  // coordOffset0 d0=5 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v70, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v70, v8, v70, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,5,3) */
s_mov_b32 s80, 83                                  // coordOffset0 d0=5 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v71, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v71, v8, v71, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,6,0) */
s_mov_b32 s80, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v72, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v72, v8, v72, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,6,1) */
s_mov_b32 s80, 97                                  // coordOffset0 d0=6 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v73, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v73, v8, v73, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,6,2) */
s_mov_b32 s80, 98                                  // coordOffset0 d0=6 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v74, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v74, v8, v74, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,6,3) */
s_mov_b32 s80, 99                                  // coordOffset0 d0=6 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v75, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v75, v8, v75, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,7,0) */
s_mov_b32 s80, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v76, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v76, v8, v76, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,7,1) */
s_mov_b32 s80, 113                                 // coordOffset0 d0=7 vc0=1
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v77, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v77, v8, v77, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,7,2) */
s_mov_b32 s80, 114                                 // coordOffset0 d0=7 vc0=2
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v78, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v78, v8, v78, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,7,3) */
s_mov_b32 s80, 115                                 // coordOffset0 d0=7 vc0=3
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v79, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v79, v8, v79, s[84:85]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc96           // copy acc to vreg[96]
v_accvgpr_read_b32 v[vgprValuC+13], acc97          // copy acc to vreg[97]
v_accvgpr_read_b32 v[vgprValuC+14], acc98          // copy acc to vreg[98]
v_accvgpr_read_b32 v[vgprValuC+15], acc99          // copy acc to vreg[99]
v_accvgpr_read_b32 v[vgprValuC+16], acc100         // copy acc to vreg[100]
v_accvgpr_read_b32 v[vgprValuC+17], acc101         // copy acc to vreg[101]
v_accvgpr_read_b32 v[vgprValuC+18], acc102         // copy acc to vreg[102]
v_accvgpr_read_b32 v[vgprValuC+19], acc103         // copy acc to vreg[103]
v_accvgpr_read_b32 v[vgprValuC+20], acc104         // copy acc to vreg[104]
v_accvgpr_read_b32 v[vgprValuC+21], acc105         // copy acc to vreg[105]
v_accvgpr_read_b32 v[vgprValuC+22], acc106         // copy acc to vreg[106]
v_accvgpr_read_b32 v[vgprValuC+23], acc107         // copy acc to vreg[107]
v_accvgpr_read_b32 v[vgprValuC+24], acc108         // copy acc to vreg[108]
v_accvgpr_read_b32 v[vgprValuC+25], acc109         // copy acc to vreg[109]
v_accvgpr_read_b32 v[vgprValuC+26], acc110         // copy acc to vreg[110]
v_accvgpr_read_b32 v[vgprValuC+27], acc111         // copy acc to vreg[111]
v_accvgpr_read_b32 v[vgprValuC+28], acc112         // copy acc to vreg[112]
v_accvgpr_read_b32 v[vgprValuC+29], acc113         // copy acc to vreg[113]
v_accvgpr_read_b32 v[vgprValuC+30], acc114         // copy acc to vreg[114]
v_accvgpr_read_b32 v[vgprValuC+31], acc115         // copy acc to vreg[115]
v_accvgpr_read_b32 v[vgprValuC+32], acc116         // copy acc to vreg[116]
v_accvgpr_read_b32 v[vgprValuC+33], acc117         // copy acc to vreg[117]
v_accvgpr_read_b32 v[vgprValuC+34], acc118         // copy acc to vreg[118]
v_accvgpr_read_b32 v[vgprValuC+35], acc119         // copy acc to vreg[119]
v_accvgpr_read_b32 v[vgprValuC+36], acc120         // copy acc to vreg[120]
v_accvgpr_read_b32 v[vgprValuC+37], acc121         // copy acc to vreg[121]
v_accvgpr_read_b32 v[vgprValuC+38], acc122         // copy acc to vreg[122]
v_accvgpr_read_b32 v[vgprValuC+39], acc123         // copy acc to vreg[123]
v_accvgpr_read_b32 v[vgprValuC+40], acc124         // copy acc to vreg[124]
v_accvgpr_read_b32 v[vgprValuC+41], acc125         // copy acc to vreg[125]
v_accvgpr_read_b32 v[vgprValuC+42], acc126         // copy acc to vreg[126]
v_accvgpr_read_b32 v[vgprValuC+43], acc127         // copy acc to vreg[127]

/* rC *= alpha batchElements=[(3, 0, 0, 0), (3, 0, 0, 1), (3, 0, 0, 2), (3, 0, 0, 3), (3, 1, 0, 0), (3, 1, 0, 1), (3, 1, 0, 2), (3, 1, 0, 3), (3, 2, 0, 0), (3, 2, 0, 1), (3, 2, 0, 2), (3, 2, 0, 3), (3, 3, 0, 0), (3, 3, 0, 1), (3, 3, 0, 2), (3, 3, 0, 3), (3, 4, 0, 0), (3, 4, 0, 1), (3, 4, 0, 2), (3, 4, 0, 3), (3, 5, 0, 0), (3, 5, 0, 1), (3, 5, 0, 2), (3, 5, 0, 3), (3, 6, 0, 0), (3, 6, 0, 1), (3, 6, 0, 2), (3, 6, 0, 3), (3, 7, 0, 0), (3, 7, 0, 1), (3, 7, 0, 2), (3, 7, 0, 3)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+14:vgprValuC+14+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+14:vgprValuC+14+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+16:vgprValuC+16+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+18:vgprValuC+18+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+20:vgprValuC+20+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+22:vgprValuC+22+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+24:vgprValuC+24+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+24:vgprValuC+24+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+26:vgprValuC+26+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+26:vgprValuC+26+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+36:vgprValuC+36+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+36:vgprValuC+36+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+38:vgprValuC+38+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+38:vgprValuC+38+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+40:vgprValuC+40+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+40:vgprValuC+40+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+42:vgprValuC+42+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+42:vgprValuC+42+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_cvt_pk_bf16_f32 v9, v[vgprValuC+5], v[vgprValuC+5] // convert C to bf16 in gwvw==1
buffer_store_short v9, v48, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v17, v[vgprValuC+13], v[vgprValuC+13] // convert C to bf16 in gwvw==1
buffer_store_short v17, v49, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v18, v[vgprValuC+14], v[vgprValuC+14] // convert C to bf16 in gwvw==1
buffer_store_short v18, v50, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v19, v[vgprValuC+15], v[vgprValuC+15] // convert C to bf16 in gwvw==1
buffer_store_short v19, v51, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v20, v[vgprValuC+16], v[vgprValuC+16] // convert C to bf16 in gwvw==1
buffer_store_short v20, v52, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v21, v[vgprValuC+17], v[vgprValuC+17] // convert C to bf16 in gwvw==1
buffer_store_short v21, v53, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v22, v[vgprValuC+18], v[vgprValuC+18] // convert C to bf16 in gwvw==1
buffer_store_short v22, v54, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v23, v[vgprValuC+19], v[vgprValuC+19] // convert C to bf16 in gwvw==1
buffer_store_short v23, v55, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v24, v[vgprValuC+20], v[vgprValuC+20] // convert C to bf16 in gwvw==1
buffer_store_short v24, v56, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v25, v[vgprValuC+21], v[vgprValuC+21] // convert C to bf16 in gwvw==1
buffer_store_short v25, v57, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v26, v[vgprValuC+22], v[vgprValuC+22] // convert C to bf16 in gwvw==1
buffer_store_short v26, v58, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v27, v[vgprValuC+23], v[vgprValuC+23] // convert C to bf16 in gwvw==1
buffer_store_short v27, v59, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v28, v[vgprValuC+24], v[vgprValuC+24] // convert C to bf16 in gwvw==1
buffer_store_short v28, v60, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v29, v[vgprValuC+25], v[vgprValuC+25] // convert C to bf16 in gwvw==1
buffer_store_short v29, v61, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v30, v[vgprValuC+26], v[vgprValuC+26] // convert C to bf16 in gwvw==1
buffer_store_short v30, v62, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v31, v[vgprValuC+27], v[vgprValuC+27] // convert C to bf16 in gwvw==1
buffer_store_short v31, v63, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+28] // convert C to bf16 in gwvw==1
buffer_store_short v32, v64, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v33, v[vgprValuC+29], v[vgprValuC+29] // convert C to bf16 in gwvw==1
buffer_store_short v33, v65, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v34, v[vgprValuC+30], v[vgprValuC+30] // convert C to bf16 in gwvw==1
buffer_store_short v34, v66, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v35, v[vgprValuC+31], v[vgprValuC+31] // convert C to bf16 in gwvw==1
buffer_store_short v35, v67, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+32] // convert C to bf16 in gwvw==1
buffer_store_short v36, v68, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v37, v[vgprValuC+33], v[vgprValuC+33] // convert C to bf16 in gwvw==1
buffer_store_short v37, v69, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v38, v[vgprValuC+34], v[vgprValuC+34] // convert C to bf16 in gwvw==1
buffer_store_short v38, v70, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v39, v[vgprValuC+35], v[vgprValuC+35] // convert C to bf16 in gwvw==1
buffer_store_short v39, v71, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v40, v[vgprValuC+36], v[vgprValuC+36] // convert C to bf16 in gwvw==1
buffer_store_short v40, v72, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v41, v[vgprValuC+37], v[vgprValuC+37] // convert C to bf16 in gwvw==1
buffer_store_short v41, v73, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v42, v[vgprValuC+38], v[vgprValuC+38] // convert C to bf16 in gwvw==1
buffer_store_short v42, v74, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v43, v[vgprValuC+39], v[vgprValuC+39] // convert C to bf16 in gwvw==1
buffer_store_short v43, v75, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v44, v[vgprValuC+40], v[vgprValuC+40] // convert C to bf16 in gwvw==1
buffer_store_short v44, v76, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v45, v[vgprValuC+41], v[vgprValuC+41] // convert C to bf16 in gwvw==1
buffer_store_short v45, v77, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v46, v[vgprValuC+42], v[vgprValuC+42] // convert C to bf16 in gwvw==1
buffer_store_short v46, v78, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v47, v[vgprValuC+43], v[vgprValuC+43] // convert C to bf16 in gwvw==1
buffer_store_short v47, v79, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s14, label_GW_B0_FD0_VW1_Then_Deferred_Return_1, 4 // target branch offset
s_cmp_ge_i32 s14, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_2           // jump when positive
s_abs_i32 s14, s14                                 // abs offset
s_sub_u32 s12, s12, s14                            // sub target branch offset
s_subb_u32 s13, s13, 0                             // sub high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_Return_1
label_DeferredReturnDir_2:
s_add_u32 s12, s12, s14                            // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_Return_1
label_GW_B0_FD0_VW4_Then_Deferred_1:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=16 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (0,1,0,0:vw4); (0,2,0,0:vw4); (0,3,0,0:vw4); (0,4,0,0:vw4); (0,5,0,0:vw4); (0,6,0,0:vw4); (0,7,0,0:vw4); (1,0,0,0:vw4); (1,1,0,0:vw4); (1,2,0,0:vw4); (1,3,0,0:vw4); (1,4,0,0:vw4); (1,5,0,0:vw4); (1,6,0,0:vw4); (1,7,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[80:81], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v9, v5, v1, 1                       // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v9, v8, v9, s[84:85]                 // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v17, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v17, v8, v17, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v18, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v18, v8, v18, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v19, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v19, v8, v19, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v84, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v84, v8, v84, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,5,0) */
s_mov_b32 s80, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v85, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v85, v8, v85, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,6,0) */
s_mov_b32 s80, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v86, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v86, v8, v86, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,7,0) */
s_mov_b32 s80, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v87, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v87, v8, v87, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s80, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s80                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s80, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s80                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[80:81], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v88, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v88, v8, v88, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v89, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v89, v8, v89, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v90, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v90, v8, v90, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v91, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v91, v8, v91, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v92, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v92, v8, v92, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,5,0) */
s_mov_b32 s80, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v93, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v93, v8, v93, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,6,0) */
s_mov_b32 s80, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v94, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v94, v8, v94, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,7,0) */
s_mov_b32 s80, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v95, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v95, v8, v95, s[84:85]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]
v_accvgpr_read_b32 v[vgprValuC+24], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+25], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+26], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+27], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+28], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+29], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+30], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+31], acc15          // copy acc to vreg[15]
v_accvgpr_read_b32 v[vgprValuC+32], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+33], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+34], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+35], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+36], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+37], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+38], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+39], acc23          // copy acc to vreg[23]
v_accvgpr_read_b32 v[vgprValuC+40], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+41], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+42], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+43], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+44], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+45], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+46], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+47], acc31          // copy acc to vreg[31]
v_accvgpr_read_b32 v[vgprValuC+48], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+49], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+50], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+51], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+52], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+53], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+54], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+55], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+56], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+57], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+58], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+59], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+60], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+61], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+62], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+63], acc47          // copy acc to vreg[47]
v_accvgpr_read_b32 v[vgprValuC+64], acc48          // copy acc to vreg[48]
v_accvgpr_read_b32 v[vgprValuC+65], acc49          // copy acc to vreg[49]
v_accvgpr_read_b32 v[vgprValuC+66], acc50          // copy acc to vreg[50]
v_accvgpr_read_b32 v[vgprValuC+67], acc51          // copy acc to vreg[51]
v_accvgpr_read_b32 v[vgprValuC+68], acc52          // copy acc to vreg[52]
v_accvgpr_read_b32 v[vgprValuC+69], acc53          // copy acc to vreg[53]
v_accvgpr_read_b32 v[vgprValuC+70], acc54          // copy acc to vreg[54]
v_accvgpr_read_b32 v[vgprValuC+71], acc55          // copy acc to vreg[55]
v_accvgpr_read_b32 v[vgprValuC+72], acc56          // copy acc to vreg[56]
v_accvgpr_read_b32 v[vgprValuC+73], acc57          // copy acc to vreg[57]
v_accvgpr_read_b32 v[vgprValuC+74], acc58          // copy acc to vreg[58]
v_accvgpr_read_b32 v[vgprValuC+75], acc59          // copy acc to vreg[59]
v_accvgpr_read_b32 v[vgprValuC+76], acc60          // copy acc to vreg[60]
v_accvgpr_read_b32 v[vgprValuC+77], acc61          // copy acc to vreg[61]
v_accvgpr_read_b32 v[vgprValuC+78], acc62          // copy acc to vreg[62]
v_accvgpr_read_b32 v[vgprValuC+79], acc63          // copy acc to vreg[63]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 1, 0, 0), (0, 2, 0, 0), (0, 3, 0, 0), (0, 4, 0, 0), (0, 5, 0, 0), (0, 6, 0, 0), (0, 7, 0, 0), (1, 0, 0, 0), (1, 1, 0, 0), (1, 2, 0, 0), (1, 3, 0, 0), (1, 4, 0, 0), (1, 5, 0, 0), (1, 6, 0, 0), (1, 7, 0, 0)] */
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+16:vgprValuC+16+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+18:vgprValuC+18+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+20:vgprValuC+20+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+22:vgprValuC+22+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+24:vgprValuC+24+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+24:vgprValuC+24+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+26:vgprValuC+26+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+26:vgprValuC+26+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+36:vgprValuC+36+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+36:vgprValuC+36+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+38:vgprValuC+38+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+38:vgprValuC+38+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+40:vgprValuC+40+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+40:vgprValuC+40+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+42:vgprValuC+42+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+42:vgprValuC+42+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+44:vgprValuC+44+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+44:vgprValuC+44+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+46:vgprValuC+46+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+46:vgprValuC+46+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+48:vgprValuC+48+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+48:vgprValuC+48+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+50:vgprValuC+50+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+50:vgprValuC+50+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+52:vgprValuC+52+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+52:vgprValuC+52+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+54:vgprValuC+54+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+54:vgprValuC+54+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+56:vgprValuC+56+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+56:vgprValuC+56+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+58:vgprValuC+58+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+58:vgprValuC+58+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+60:vgprValuC+60+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+60:vgprValuC+60+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+62:vgprValuC+62+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+62:vgprValuC+62+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+64:vgprValuC+64+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+64:vgprValuC+64+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+66:vgprValuC+66+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+66:vgprValuC+66+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+68:vgprValuC+68+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+68:vgprValuC+68+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+70:vgprValuC+70+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+70:vgprValuC+70+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+72:vgprValuC+72+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+72:vgprValuC+72+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+74:vgprValuC+74+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+74:vgprValuC+74+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+76:vgprValuC+76+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+76:vgprValuC+76+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+78:vgprValuC+78+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+78:vgprValuC+78+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_cvt_pk_bf16_f32 v20, v[vgprValuC+16], v[vgprValuC+17] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v21, v[vgprValuC+18], v[vgprValuC+19] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[20:21], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v24, v[vgprValuC+20], v[vgprValuC+21] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v25, v[vgprValuC+22], v[vgprValuC+23] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[24:25], v17, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v28, v[vgprValuC+24], v[vgprValuC+25] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v29, v[vgprValuC+26], v[vgprValuC+27] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[28:29], v18, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+29] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v33, v[vgprValuC+30], v[vgprValuC+31] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[32:33], v19, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+33] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v37, v[vgprValuC+34], v[vgprValuC+35] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[36:37], v84, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v40, v[vgprValuC+36], v[vgprValuC+37] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v41, v[vgprValuC+38], v[vgprValuC+39] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[40:41], v85, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v44, v[vgprValuC+40], v[vgprValuC+41] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v45, v[vgprValuC+42], v[vgprValuC+43] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[44:45], v86, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v48, v[vgprValuC+44], v[vgprValuC+45] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v49, v[vgprValuC+46], v[vgprValuC+47] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[48:49], v87, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v52, v[vgprValuC+48], v[vgprValuC+49] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v53, v[vgprValuC+50], v[vgprValuC+51] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[52:53], v88, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v56, v[vgprValuC+52], v[vgprValuC+53] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v57, v[vgprValuC+54], v[vgprValuC+55] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[56:57], v89, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v60, v[vgprValuC+56], v[vgprValuC+57] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v61, v[vgprValuC+58], v[vgprValuC+59] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[60:61], v90, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v64, v[vgprValuC+60], v[vgprValuC+61] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v65, v[vgprValuC+62], v[vgprValuC+63] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[64:65], v91, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v68, v[vgprValuC+64], v[vgprValuC+65] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v69, v[vgprValuC+66], v[vgprValuC+67] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[68:69], v92, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v72, v[vgprValuC+68], v[vgprValuC+69] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v73, v[vgprValuC+70], v[vgprValuC+71] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[72:73], v93, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v76, v[vgprValuC+72], v[vgprValuC+73] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v77, v[vgprValuC+74], v[vgprValuC+75] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[76:77], v94, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v80, v[vgprValuC+76], v[vgprValuC+77] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v81, v[vgprValuC+78], v[vgprValuC+79] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[80:81], v95, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw4); (2,1,0,0:vw4); (2,2,0,0:vw4); (2,3,0,0:vw4); (2,4,0,0:vw4); (2,5,0,0:vw4); (2,6,0,0:vw4); (2,7,0,0:vw4); (3,0,0,0:vw4); (3,1,0,0:vw4); (3,2,0,0:vw4); (3,3,0,0:vw4); (3,4,0,0:vw4); (3,5,0,0:vw4); (3,6,0,0:vw4); (3,7,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s80, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s80                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s80, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s80                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[80:81], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v9, v5, v1, 1                       // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v9, v8, v9, s[84:85]                 // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v17, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v17, v8, v17, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v18, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v18, v8, v18, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v19, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v19, v8, v19, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v84, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v84, v8, v84, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,5,0) */
s_mov_b32 s80, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v85, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v85, v8, v85, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,6,0) */
s_mov_b32 s80, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v86, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v86, v8, v86, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,7,0) */
s_mov_b32 s80, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v87, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v87, v8, v87, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s80, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s80                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s80, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s80                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[80:81], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v88, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v88, v8, v88, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v89, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v89, v8, v89, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v90, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v90, v8, v90, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v91, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v91, v8, v91, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v92, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v92, v8, v92, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,5,0) */
s_mov_b32 s80, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v93, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v93, v8, v93, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,6,0) */
s_mov_b32 s80, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v94, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v94, v8, v94, s[84:85]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,7,0) */
s_mov_b32 s80, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s80                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[80:81], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[84:85], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[84:85], s[80:81], s[84:85]             // in0 && in1
v_add_lshl_u32 v95, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v95, v8, v95, s[84:85]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+16], acc64          // copy acc to vreg[64]
v_accvgpr_read_b32 v[vgprValuC+17], acc65          // copy acc to vreg[65]
v_accvgpr_read_b32 v[vgprValuC+18], acc66          // copy acc to vreg[66]
v_accvgpr_read_b32 v[vgprValuC+19], acc67          // copy acc to vreg[67]
v_accvgpr_read_b32 v[vgprValuC+20], acc68          // copy acc to vreg[68]
v_accvgpr_read_b32 v[vgprValuC+21], acc69          // copy acc to vreg[69]
v_accvgpr_read_b32 v[vgprValuC+22], acc70          // copy acc to vreg[70]
v_accvgpr_read_b32 v[vgprValuC+23], acc71          // copy acc to vreg[71]
v_accvgpr_read_b32 v[vgprValuC+24], acc72          // copy acc to vreg[72]
v_accvgpr_read_b32 v[vgprValuC+25], acc73          // copy acc to vreg[73]
v_accvgpr_read_b32 v[vgprValuC+26], acc74          // copy acc to vreg[74]
v_accvgpr_read_b32 v[vgprValuC+27], acc75          // copy acc to vreg[75]
v_accvgpr_read_b32 v[vgprValuC+28], acc76          // copy acc to vreg[76]
v_accvgpr_read_b32 v[vgprValuC+29], acc77          // copy acc to vreg[77]
v_accvgpr_read_b32 v[vgprValuC+30], acc78          // copy acc to vreg[78]
v_accvgpr_read_b32 v[vgprValuC+31], acc79          // copy acc to vreg[79]
v_accvgpr_read_b32 v[vgprValuC+32], acc80          // copy acc to vreg[80]
v_accvgpr_read_b32 v[vgprValuC+33], acc81          // copy acc to vreg[81]
v_accvgpr_read_b32 v[vgprValuC+34], acc82          // copy acc to vreg[82]
v_accvgpr_read_b32 v[vgprValuC+35], acc83          // copy acc to vreg[83]
v_accvgpr_read_b32 v[vgprValuC+36], acc84          // copy acc to vreg[84]
v_accvgpr_read_b32 v[vgprValuC+37], acc85          // copy acc to vreg[85]
v_accvgpr_read_b32 v[vgprValuC+38], acc86          // copy acc to vreg[86]
v_accvgpr_read_b32 v[vgprValuC+39], acc87          // copy acc to vreg[87]
v_accvgpr_read_b32 v[vgprValuC+40], acc88          // copy acc to vreg[88]
v_accvgpr_read_b32 v[vgprValuC+41], acc89          // copy acc to vreg[89]
v_accvgpr_read_b32 v[vgprValuC+42], acc90          // copy acc to vreg[90]
v_accvgpr_read_b32 v[vgprValuC+43], acc91          // copy acc to vreg[91]
v_accvgpr_read_b32 v[vgprValuC+44], acc92          // copy acc to vreg[92]
v_accvgpr_read_b32 v[vgprValuC+45], acc93          // copy acc to vreg[93]
v_accvgpr_read_b32 v[vgprValuC+46], acc94          // copy acc to vreg[94]
v_accvgpr_read_b32 v[vgprValuC+47], acc95          // copy acc to vreg[95]
v_accvgpr_read_b32 v[vgprValuC+48], acc96          // copy acc to vreg[96]
v_accvgpr_read_b32 v[vgprValuC+49], acc97          // copy acc to vreg[97]
v_accvgpr_read_b32 v[vgprValuC+50], acc98          // copy acc to vreg[98]
v_accvgpr_read_b32 v[vgprValuC+51], acc99          // copy acc to vreg[99]
v_accvgpr_read_b32 v[vgprValuC+52], acc100         // copy acc to vreg[100]
v_accvgpr_read_b32 v[vgprValuC+53], acc101         // copy acc to vreg[101]
v_accvgpr_read_b32 v[vgprValuC+54], acc102         // copy acc to vreg[102]
v_accvgpr_read_b32 v[vgprValuC+55], acc103         // copy acc to vreg[103]
v_accvgpr_read_b32 v[vgprValuC+56], acc104         // copy acc to vreg[104]
v_accvgpr_read_b32 v[vgprValuC+57], acc105         // copy acc to vreg[105]
v_accvgpr_read_b32 v[vgprValuC+58], acc106         // copy acc to vreg[106]
v_accvgpr_read_b32 v[vgprValuC+59], acc107         // copy acc to vreg[107]
v_accvgpr_read_b32 v[vgprValuC+60], acc108         // copy acc to vreg[108]
v_accvgpr_read_b32 v[vgprValuC+61], acc109         // copy acc to vreg[109]
v_accvgpr_read_b32 v[vgprValuC+62], acc110         // copy acc to vreg[110]
v_accvgpr_read_b32 v[vgprValuC+63], acc111         // copy acc to vreg[111]
v_accvgpr_read_b32 v[vgprValuC+64], acc112         // copy acc to vreg[112]
v_accvgpr_read_b32 v[vgprValuC+65], acc113         // copy acc to vreg[113]
v_accvgpr_read_b32 v[vgprValuC+66], acc114         // copy acc to vreg[114]
v_accvgpr_read_b32 v[vgprValuC+67], acc115         // copy acc to vreg[115]
v_accvgpr_read_b32 v[vgprValuC+68], acc116         // copy acc to vreg[116]
v_accvgpr_read_b32 v[vgprValuC+69], acc117         // copy acc to vreg[117]
v_accvgpr_read_b32 v[vgprValuC+70], acc118         // copy acc to vreg[118]
v_accvgpr_read_b32 v[vgprValuC+71], acc119         // copy acc to vreg[119]
v_accvgpr_read_b32 v[vgprValuC+72], acc120         // copy acc to vreg[120]
v_accvgpr_read_b32 v[vgprValuC+73], acc121         // copy acc to vreg[121]
v_accvgpr_read_b32 v[vgprValuC+74], acc122         // copy acc to vreg[122]
v_accvgpr_read_b32 v[vgprValuC+75], acc123         // copy acc to vreg[123]
v_accvgpr_read_b32 v[vgprValuC+76], acc124         // copy acc to vreg[124]
v_accvgpr_read_b32 v[vgprValuC+77], acc125         // copy acc to vreg[125]
v_accvgpr_read_b32 v[vgprValuC+78], acc126         // copy acc to vreg[126]
v_accvgpr_read_b32 v[vgprValuC+79], acc127         // copy acc to vreg[127]

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 1, 0, 0), (2, 2, 0, 0), (2, 3, 0, 0), (2, 4, 0, 0), (2, 5, 0, 0), (2, 6, 0, 0), (2, 7, 0, 0), (3, 0, 0, 0), (3, 1, 0, 0), (3, 2, 0, 0), (3, 3, 0, 0), (3, 4, 0, 0), (3, 5, 0, 0), (3, 6, 0, 0), (3, 7, 0, 0)] */
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+16:vgprValuC+16+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+18:vgprValuC+18+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+20:vgprValuC+20+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+22:vgprValuC+22+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+24:vgprValuC+24+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+24:vgprValuC+24+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+26:vgprValuC+26+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+26:vgprValuC+26+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+28:vgprValuC+28+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+28:vgprValuC+28+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+30:vgprValuC+30+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+30:vgprValuC+30+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+32:vgprValuC+32+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+32:vgprValuC+32+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+34:vgprValuC+34+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+34:vgprValuC+34+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+36:vgprValuC+36+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+36:vgprValuC+36+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+38:vgprValuC+38+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+38:vgprValuC+38+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+40:vgprValuC+40+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+40:vgprValuC+40+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+42:vgprValuC+42+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+42:vgprValuC+42+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+44:vgprValuC+44+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+44:vgprValuC+44+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+46:vgprValuC+46+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+46:vgprValuC+46+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+48:vgprValuC+48+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+48:vgprValuC+48+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+50:vgprValuC+50+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+50:vgprValuC+50+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+52:vgprValuC+52+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+52:vgprValuC+52+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+54:vgprValuC+54+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+54:vgprValuC+54+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+56:vgprValuC+56+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+56:vgprValuC+56+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+58:vgprValuC+58+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+58:vgprValuC+58+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+60:vgprValuC+60+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+60:vgprValuC+60+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+62:vgprValuC+62+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+62:vgprValuC+62+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+64:vgprValuC+64+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+64:vgprValuC+64+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+66:vgprValuC+66+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+66:vgprValuC+66+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+68:vgprValuC+68+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+68:vgprValuC+68+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+70:vgprValuC+70+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+70:vgprValuC+70+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+72:vgprValuC+72+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+72:vgprValuC+72+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+74:vgprValuC+74+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+74:vgprValuC+74+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+76:vgprValuC+76+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+76:vgprValuC+76+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+78:vgprValuC+78+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+78:vgprValuC+78+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_cvt_pk_bf16_f32 v20, v[vgprValuC+16], v[vgprValuC+17] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v21, v[vgprValuC+18], v[vgprValuC+19] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[20:21], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v24, v[vgprValuC+20], v[vgprValuC+21] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v25, v[vgprValuC+22], v[vgprValuC+23] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[24:25], v17, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v28, v[vgprValuC+24], v[vgprValuC+25] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v29, v[vgprValuC+26], v[vgprValuC+27] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[28:29], v18, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+29] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v33, v[vgprValuC+30], v[vgprValuC+31] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[32:33], v19, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+33] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v37, v[vgprValuC+34], v[vgprValuC+35] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[36:37], v84, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v40, v[vgprValuC+36], v[vgprValuC+37] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v41, v[vgprValuC+38], v[vgprValuC+39] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[40:41], v85, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v44, v[vgprValuC+40], v[vgprValuC+41] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v45, v[vgprValuC+42], v[vgprValuC+43] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[44:45], v86, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v48, v[vgprValuC+44], v[vgprValuC+45] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v49, v[vgprValuC+46], v[vgprValuC+47] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[48:49], v87, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v52, v[vgprValuC+48], v[vgprValuC+49] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v53, v[vgprValuC+50], v[vgprValuC+51] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[52:53], v88, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v56, v[vgprValuC+52], v[vgprValuC+53] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v57, v[vgprValuC+54], v[vgprValuC+55] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[56:57], v89, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v60, v[vgprValuC+56], v[vgprValuC+57] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v61, v[vgprValuC+58], v[vgprValuC+59] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[60:61], v90, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v64, v[vgprValuC+60], v[vgprValuC+61] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v65, v[vgprValuC+62], v[vgprValuC+63] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[64:65], v91, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v68, v[vgprValuC+64], v[vgprValuC+65] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v69, v[vgprValuC+66], v[vgprValuC+67] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[68:69], v92, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v72, v[vgprValuC+68], v[vgprValuC+69] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v73, v[vgprValuC+70], v[vgprValuC+71] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[72:73], v93, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v76, v[vgprValuC+72], v[vgprValuC+73] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v77, v[vgprValuC+74], v[vgprValuC+75] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[76:77], v94, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
v_cvt_pk_bf16_f32 v80, v[vgprValuC+76], v[vgprValuC+77] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v81, v[vgprValuC+78], v[vgprValuC+79] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[80:81], v95, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s14, label_GW_B0_FD0_VW4_Then_Deferred_Return_1, 4 // target branch offset
s_cmp_ge_i32 s14, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_3           // jump when positive
s_abs_i32 s14, s14                                 // abs offset
s_sub_u32 s12, s12, s14                            // sub target branch offset
s_subb_u32 s13, s13, 0                             // sub high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_Return_1
label_DeferredReturnDir_3:
s_add_u32 s12, s12, s14                            // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_Return_1
label_GW_Partials_E0_Deferred:
.set vgprValuC, 0
s_mov_b64 s[sgprSrdWS:sgprSrdWS+1], s[sgprAddressWS:sgprAddressWS+1]
s_mov_b32 s[sgprSrdWS+2], BufferOOB
s_mov_b32 s[sgprSrdWS+3], Srd127_96

s_mul_i32 s8, 0x40000, s[sgprPersistentWorkGroupIndex] // Offset to correct partials tile (low word)
s_mul_hi_u32 s9, 0x40000, s[sgprPersistentWorkGroupIndex] // partials tile offset (high word) for 64-bit SRD
s_add_u32 s[sgprSrdWS+0], s[sgprSrdWS+0], s8       // add lo to SRD
s_addc_u32 s[sgprSrdWS+1], s[sgprSrdWS+1], s9      // add hi (offset high word + lo carry) to SRD

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=24 */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 */

/******************************************/
/* Partials Write Batch #0 (d1,d0,vc1,vc0) = */
/*      (0,0,0,0:vw4); (0,1,0,0:vw4); (0,2,0,0:vw4); (0,3,0,0:vw4); (0,4,0,0:vw4); (0,5,0,0:vw4); (0,6,0,0:vw4); (0,7,0,0:vw4); (1,0,0,0:vw4); (1,1,0,0:vw4); (1,2,0,0:vw4); (1,3,0,0:vw4); (1,4,0,0:vw4); (1,5,0,0:vw4); (1,6,0,0:vw4); (1,7,0,0:vw4); (2,0,0,0:vw4); (2,1,0,0:vw4); (2,2,0,0:vw4); (2,3,0,0:vw4); (2,4,0,0:vw4); (2,5,0,0:vw4); (2,6,0,0:vw4); (2,7,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_accvgpr_read_b32 v[vgprValuC+20], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+21], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+22], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+23], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+24], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+25], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+26], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+27], acc7           // copy acc to vreg[7]
v_accvgpr_read_b32 v[vgprValuC+28], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+29], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+30], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+31], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+32], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+33], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+34], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+35], acc15          // copy acc to vreg[15]
v_accvgpr_read_b32 v[vgprValuC+36], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+37], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+38], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+39], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+40], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+41], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+42], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+43], acc23          // copy acc to vreg[23]
v_accvgpr_read_b32 v[vgprValuC+44], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+45], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+46], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+47], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+48], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+49], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+50], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+51], acc31          // copy acc to vreg[31]
v_accvgpr_read_b32 v[vgprValuC+52], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+53], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+54], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+55], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+56], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+57], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+58], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+59], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+60], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+61], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+62], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+63], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+64], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+65], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+66], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+67], acc47          // copy acc to vreg[47]
v_accvgpr_read_b32 v[vgprValuC+68], acc48          // copy acc to vreg[48]
v_accvgpr_read_b32 v[vgprValuC+69], acc49          // copy acc to vreg[49]
v_accvgpr_read_b32 v[vgprValuC+70], acc50          // copy acc to vreg[50]
v_accvgpr_read_b32 v[vgprValuC+71], acc51          // copy acc to vreg[51]
v_accvgpr_read_b32 v[vgprValuC+72], acc52          // copy acc to vreg[52]
v_accvgpr_read_b32 v[vgprValuC+73], acc53          // copy acc to vreg[53]
v_accvgpr_read_b32 v[vgprValuC+74], acc54          // copy acc to vreg[54]
v_accvgpr_read_b32 v[vgprValuC+75], acc55          // copy acc to vreg[55]
v_accvgpr_read_b32 v[vgprValuC+76], acc56          // copy acc to vreg[56]
v_accvgpr_read_b32 v[vgprValuC+77], acc57          // copy acc to vreg[57]
v_accvgpr_read_b32 v[vgprValuC+78], acc58          // copy acc to vreg[58]
v_accvgpr_read_b32 v[vgprValuC+79], acc59          // copy acc to vreg[59]
v_accvgpr_read_b32 v[vgprValuC+80], acc60          // copy acc to vreg[60]
v_accvgpr_read_b32 v[vgprValuC+81], acc61          // copy acc to vreg[61]
v_accvgpr_read_b32 v[vgprValuC+82], acc62          // copy acc to vreg[62]
v_accvgpr_read_b32 v[vgprValuC+83], acc63          // copy acc to vreg[63]
v_accvgpr_read_b32 v[vgprValuC+84], acc64          // copy acc to vreg[64]
v_accvgpr_read_b32 v[vgprValuC+85], acc65          // copy acc to vreg[65]
v_accvgpr_read_b32 v[vgprValuC+86], acc66          // copy acc to vreg[66]
v_accvgpr_read_b32 v[vgprValuC+87], acc67          // copy acc to vreg[67]
v_accvgpr_read_b32 v[vgprValuC+88], acc68          // copy acc to vreg[68]
v_accvgpr_read_b32 v[vgprValuC+89], acc69          // copy acc to vreg[69]
v_accvgpr_read_b32 v[vgprValuC+90], acc70          // copy acc to vreg[70]
v_accvgpr_read_b32 v[vgprValuC+91], acc71          // copy acc to vreg[71]
v_accvgpr_read_b32 v[vgprValuC+92], acc72          // copy acc to vreg[72]
v_accvgpr_read_b32 v[vgprValuC+93], acc73          // copy acc to vreg[73]
v_accvgpr_read_b32 v[vgprValuC+94], acc74          // copy acc to vreg[74]
v_accvgpr_read_b32 v[vgprValuC+95], acc75          // copy acc to vreg[75]
v_accvgpr_read_b32 v[vgprValuC+96], acc76          // copy acc to vreg[76]
v_accvgpr_read_b32 v[vgprValuC+97], acc77          // copy acc to vreg[77]
v_accvgpr_read_b32 v[vgprValuC+98], acc78          // copy acc to vreg[78]
v_accvgpr_read_b32 v[vgprValuC+99], acc79          // copy acc to vreg[79]
v_accvgpr_read_b32 v[vgprValuC+100], acc80         // copy acc to vreg[80]
v_accvgpr_read_b32 v[vgprValuC+101], acc81         // copy acc to vreg[81]
v_accvgpr_read_b32 v[vgprValuC+102], acc82         // copy acc to vreg[82]
v_accvgpr_read_b32 v[vgprValuC+103], acc83         // copy acc to vreg[83]
v_accvgpr_read_b32 v[vgprValuC+104], acc84         // copy acc to vreg[84]
v_accvgpr_read_b32 v[vgprValuC+105], acc85         // copy acc to vreg[85]
v_accvgpr_read_b32 v[vgprValuC+106], acc86         // copy acc to vreg[86]
v_accvgpr_read_b32 v[vgprValuC+107], acc87         // copy acc to vreg[87]
v_accvgpr_read_b32 v[vgprValuC+108], acc88         // copy acc to vreg[88]
v_accvgpr_read_b32 v[vgprValuC+109], acc89         // copy acc to vreg[89]
v_accvgpr_read_b32 v[vgprValuC+110], acc90         // copy acc to vreg[90]
v_accvgpr_read_b32 v[vgprValuC+111], acc91         // copy acc to vreg[91]
v_accvgpr_read_b32 v[vgprValuC+112], acc92         // copy acc to vreg[92]
v_accvgpr_read_b32 v[vgprValuC+113], acc93         // copy acc to vreg[93]
v_accvgpr_read_b32 v[vgprValuC+114], acc94         // copy acc to vreg[94]
v_accvgpr_read_b32 v[vgprValuC+115], acc95         // copy acc to vreg[95]
s_nop 1                                            // 2 wait states required before reading vgpr

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_lshlrev_b32 v9, 4, v[vgprSerial]                 // v9 = v[vgprSerial] * 16
s_mov_b32 s12, 0                                   // Init sgpr offset
buffer_store_dwordx4 v[20:23], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[24:27], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[28:31], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[32:35], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[36:39], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[40:43], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[44:47], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[48:51], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[52:55], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[56:59], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[60:63], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[64:67], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[68:71], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[72:75], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[76:79], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[80:83], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[84:87], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[88:91], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[92:95], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[96:99], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[100:103], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[104:107], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[108:111], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[112:115], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 */

/******************************************/
/* Partials Write Batch #1 (d1,d0,vc1,vc0) = */
/*      (3,0,0,0:vw4); (3,1,0,0:vw4); (3,2,0,0:vw4); (3,3,0,0:vw4); (3,4,0,0:vw4); (3,5,0,0:vw4); (3,6,0,0:vw4); (3,7,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_accvgpr_read_b32 v[vgprValuC+20], acc96          // copy acc to vreg[96]
v_accvgpr_read_b32 v[vgprValuC+21], acc97          // copy acc to vreg[97]
v_accvgpr_read_b32 v[vgprValuC+22], acc98          // copy acc to vreg[98]
v_accvgpr_read_b32 v[vgprValuC+23], acc99          // copy acc to vreg[99]
v_accvgpr_read_b32 v[vgprValuC+24], acc100         // copy acc to vreg[100]
v_accvgpr_read_b32 v[vgprValuC+25], acc101         // copy acc to vreg[101]
v_accvgpr_read_b32 v[vgprValuC+26], acc102         // copy acc to vreg[102]
v_accvgpr_read_b32 v[vgprValuC+27], acc103         // copy acc to vreg[103]
v_accvgpr_read_b32 v[vgprValuC+28], acc104         // copy acc to vreg[104]
v_accvgpr_read_b32 v[vgprValuC+29], acc105         // copy acc to vreg[105]
v_accvgpr_read_b32 v[vgprValuC+30], acc106         // copy acc to vreg[106]
v_accvgpr_read_b32 v[vgprValuC+31], acc107         // copy acc to vreg[107]
v_accvgpr_read_b32 v[vgprValuC+32], acc108         // copy acc to vreg[108]
v_accvgpr_read_b32 v[vgprValuC+33], acc109         // copy acc to vreg[109]
v_accvgpr_read_b32 v[vgprValuC+34], acc110         // copy acc to vreg[110]
v_accvgpr_read_b32 v[vgprValuC+35], acc111         // copy acc to vreg[111]
v_accvgpr_read_b32 v[vgprValuC+36], acc112         // copy acc to vreg[112]
v_accvgpr_read_b32 v[vgprValuC+37], acc113         // copy acc to vreg[113]
v_accvgpr_read_b32 v[vgprValuC+38], acc114         // copy acc to vreg[114]
v_accvgpr_read_b32 v[vgprValuC+39], acc115         // copy acc to vreg[115]
v_accvgpr_read_b32 v[vgprValuC+40], acc116         // copy acc to vreg[116]
v_accvgpr_read_b32 v[vgprValuC+41], acc117         // copy acc to vreg[117]
v_accvgpr_read_b32 v[vgprValuC+42], acc118         // copy acc to vreg[118]
v_accvgpr_read_b32 v[vgprValuC+43], acc119         // copy acc to vreg[119]
v_accvgpr_read_b32 v[vgprValuC+44], acc120         // copy acc to vreg[120]
v_accvgpr_read_b32 v[vgprValuC+45], acc121         // copy acc to vreg[121]
v_accvgpr_read_b32 v[vgprValuC+46], acc122         // copy acc to vreg[122]
v_accvgpr_read_b32 v[vgprValuC+47], acc123         // copy acc to vreg[123]
v_accvgpr_read_b32 v[vgprValuC+48], acc124         // copy acc to vreg[124]
v_accvgpr_read_b32 v[vgprValuC+49], acc125         // copy acc to vreg[125]
v_accvgpr_read_b32 v[vgprValuC+50], acc126         // copy acc to vreg[126]
v_accvgpr_read_b32 v[vgprValuC+51], acc127         // copy acc to vreg[127]
s_nop 1                                            // 2 wait states required before reading vgpr

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[20:23], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[24:27], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[28:31], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[32:35], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[36:39], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[40:43], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[44:47], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_add_u32 s12, s12, 8192                           // Inc sgpr offset
buffer_store_dwordx4 v[48:51], v9, s[sgprSrdWS:sgprSrdWS+3], s12 offen offset:0 sc0 sc1 // addStore
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_waitcnt vmcnt(0)                                 // release: wait for partials stores before flag
s_barrier                                          // store all data before setting flag
s_lshl_b32 s12, s[sgprPersistentWorkGroupIndex], 2 // flag offset based on physical partial slot
v_readfirstlane_b32 s8, v[vgprSerial]              // Wave 0 updates flags
s_cmp_eq_u32 s8, 0                                 // Check for wave 0
s_cbranch_scc0 label_SK_SkipFlagSet                // Skip flag set
s_mov_b32 s8, 1                                    // flag data
v_mov_b32 v17, s8                                  // move flag value to vgpr
v_mov_b32 v18, 0                                   // zero vaddr offset
s_mov_b64 s[80:81], s[sgprAddressFlags:sgprAddressFlags+1]
s_mov_b32 s82, BufferOOB
s_mov_b32 s83, Srd127_96
s_sub_u32 s62, 0, exec_lo
s_subb_u32 s63, 0, exec_hi
s_and_saveexec_b64 s[62:63], s[62:63]
buffer_store_dword v17, v18, s[80:83], s12 offen offset:0 sc0 sc1 // set flag
s_waitcnt vmcnt(0)                                 // release: wait for partials stores before flag
s_mov_b64 exec, s[62:63]
label_SK_SkipFlagSet:
// jump to end
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s14, label_GW_Partials_E0_Deferred_Return, 4 // target branch offset
s_cmp_ge_i32 s14, 0                                // check positive or negative
s_cbranch_scc1 label_PartialsDeferredReturnDir     // jump when positive
s_abs_i32 s14, s14                                 // abs offset
s_sub_u32 s12, s12, s14                            // sub target branch offset
s_subb_u32 s13, s13, 0                             // sub high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_Partials_E0_Deferred_Return
label_PartialsDeferredReturnDir:
s_add_u32 s12, s12, s14                            // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_Partials_E0_Deferred_Return
.set vgprValuC, 4
label_GW_B0_Deferred:
.set sgprAddressScaleA, UNDEF
.set sgprAddressScaleB, UNDEF
label_GW_B0_MB:
label_GW_B0_FD0_MB:

/* Edge/NonEdge store path check (M): Size % 256 > 0 -> Edge store; else -> NonEdge store */
s_and_b32 s12, 255, s[sgprSizeI]                   // s12 = s[sgprSizeI] % 256
s_add_u32 s13, -0x1, s[sgprNumWorkGroups0]
s_cmp_ge_u32 s[sgprWorkGroup0], s13                // wg0 >= nwg0-1 ?
s_cselect_b32 s12, s12, 0                          // set rem
s_cmpk_gt_u32 s12, 0                               // rem > 0
s_cbranch_scc1 label_GW_B0_FD0_VW4_MB_Else         // jump if edges required

/* Edge/NonEdge store path check (N (isSize1)): Size % 256 > 0 -> Edge store; else -> NonEdge store */
s_and_b32 s12, 255, s[sgprSizeJ]                   // s12 = s[sgprSizeJ] % 256
s_add_u32 s13, -0x1, s[sgprNumWorkGroups1]
s_cmp_ge_u32 s[sgprWorkGroup1], s13                // wg1 >= nwg1-1
s_cselect_b32 s12, s12, 0                          // set rem
s_cmpk_gt_u32 s12, 0                               // rem > 0
s_cbranch_scc1 label_GW_B0_FD0_VW4_MB_Then         // jump if edges required
label_GW_B0_FD0_VW4_MB_NonEdge:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=24 */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (0,1,0,0:vw4); (0,2,0,0:vw4); (0,3,0,0:vw4); (0,4,0,0:vw4); (0,5,0,0:vw4); (0,6,0,0:vw4); (0,7,0,0:vw4); (1,0,0,0:vw4); (1,1,0,0:vw4); (1,2,0,0:vw4); (1,3,0,0:vw4); (1,4,0,0:vw4); (1,5,0,0:vw4); (1,6,0,0:vw4); (1,7,0,0:vw4); (2,0,0,0:vw4); (2,1,0,0:vw4); (2,2,0,0:vw4); (2,3,0,0:vw4); (2,4,0,0:vw4); (2,5,0,0:vw4); (2,6,0,0:vw4); (2,7,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
/* (d1,vc1,d0,vc0)=(0,0,1,0) */
/* (d1,vc1,d0,vc0)=(0,0,2,0) */
/* (d1,vc1,d0,vc0)=(0,0,3,0) */
/* (d1,vc1,d0,vc0)=(0,0,4,0) */
/* (d1,vc1,d0,vc0)=(0,0,5,0) */
/* (d1,vc1,d0,vc0)=(0,0,6,0) */
/* (d1,vc1,d0,vc0)=(0,0,7,0) */
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
/* (d1,vc1,d0,vc0)=(1,0,1,0) */
/* (d1,vc1,d0,vc0)=(1,0,2,0) */
/* (d1,vc1,d0,vc0)=(1,0,3,0) */
/* (d1,vc1,d0,vc0)=(1,0,4,0) */
/* (d1,vc1,d0,vc0)=(1,0,5,0) */
/* (d1,vc1,d0,vc0)=(1,0,6,0) */
/* (d1,vc1,d0,vc0)=(1,0,7,0) */
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
/* (d1,vc1,d0,vc0)=(2,0,1,0) */
/* (d1,vc1,d0,vc0)=(2,0,2,0) */
/* (d1,vc1,d0,vc0)=(2,0,3,0) */
/* (d1,vc1,d0,vc0)=(2,0,4,0) */
/* (d1,vc1,d0,vc0)=(2,0,5,0) */
/* (d1,vc1,d0,vc0)=(2,0,6,0) */
/* (d1,vc1,d0,vc0)=(2,0,7,0) */
v_add_lshl_u32 v9, v5, v1, 2                       // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=1, coord0Vgpr=1 (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]
v_accvgpr_read_b32 v[vgprValuC+24], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+25], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+26], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+27], acc11          // copy acc to vreg[11]
v_accvgpr_read_b32 v[vgprValuC+28], acc12          // copy acc to vreg[12]
v_accvgpr_read_b32 v[vgprValuC+29], acc13          // copy acc to vreg[13]
v_accvgpr_read_b32 v[vgprValuC+30], acc14          // copy acc to vreg[14]
v_accvgpr_read_b32 v[vgprValuC+31], acc15          // copy acc to vreg[15]
v_accvgpr_read_b32 v[vgprValuC+32], acc16          // copy acc to vreg[16]
v_accvgpr_read_b32 v[vgprValuC+33], acc17          // copy acc to vreg[17]
v_accvgpr_read_b32 v[vgprValuC+34], acc18          // copy acc to vreg[18]
v_accvgpr_read_b32 v[vgprValuC+35], acc19          // copy acc to vreg[19]
v_accvgpr_read_b32 v[vgprValuC+36], acc20          // copy acc to vreg[20]
v_accvgpr_read_b32 v[vgprValuC+37], acc21          // copy acc to vreg[21]
v_accvgpr_read_b32 v[vgprValuC+38], acc22          // copy acc to vreg[22]
v_accvgpr_read_b32 v[vgprValuC+39], acc23          // copy acc to vreg[23]
v_accvgpr_read_b32 v[vgprValuC+40], acc24          // copy acc to vreg[24]
v_accvgpr_read_b32 v[vgprValuC+41], acc25          // copy acc to vreg[25]
v_accvgpr_read_b32 v[vgprValuC+42], acc26          // copy acc to vreg[26]
v_accvgpr_read_b32 v[vgprValuC+43], acc27          // copy acc to vreg[27]
v_accvgpr_read_b32 v[vgprValuC+44], acc28          // copy acc to vreg[28]
v_accvgpr_read_b32 v[vgprValuC+45], acc29          // copy acc to vreg[29]
v_accvgpr_read_b32 v[vgprValuC+46], acc30          // copy acc to vreg[30]
v_accvgpr_read_b32 v[vgprValuC+47], acc31          // copy acc to vreg[31]
v_accvgpr_read_b32 v[vgprValuC+48], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+49], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+50], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+51], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+52], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+53], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+54], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+55], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+56], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+57], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+58], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+59], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+60], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+61], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+62], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+63], acc47          // copy acc to vreg[47]
v_accvgpr_read_b32 v[vgprValuC+64], acc48          // copy acc to vreg[48]
v_accvgpr_read_b32 v[vgprValuC+65], acc49          // copy acc to vreg[49]
v_accvgpr_read_b32 v[vgprValuC+66], acc50          // copy acc to vreg[50]
v_accvgpr_read_b32 v[vgprValuC+67], acc51          // copy acc to vreg[51]
v_accvgpr_read_b32 v[vgprValuC+68], acc52          // copy acc to vreg[52]
v_accvgpr_read_b32 v[vgprValuC+69], acc53          // copy acc to vreg[53]
v_accvgpr_read_b32 v[vgprValuC+70], acc54          // copy acc to vreg[54]
v_accvgpr_read_b32 v[vgprValuC+71], acc55          // copy acc to vreg[55]
v_accvgpr_read_b32 v[vgprValuC+72], acc56          // copy acc to vreg[56]
v_accvgpr_read_b32 v[vgprValuC+73], acc57          // copy acc to vreg[57]
v_accvgpr_read_b32 v[vgprValuC+74], acc58          // copy acc to vreg[58]
v_accvgpr_read_b32 v[vgprValuC+75], acc59          // copy acc to vreg[59]
v_accvgpr_read_b32 v[vgprValuC+76], acc60          // copy acc to vreg[60]
v_accvgpr_read_b32 v[vgprValuC+77], acc61          // copy acc to vreg[61]
v_accvgpr_read_b32 v[vgprValuC+78], acc62          // copy acc to vreg[62]
v_accvgpr_read_b32 v[vgprValuC+79], acc63          // copy acc to vreg[63]
v_accvgpr_read_b32 v[vgprValuC+80], acc64          // copy acc to vreg[64]
v_accvgpr_read_b32 v[vgprValuC+81], acc65          // copy acc to vreg[65]
v_accvgpr_read_b32 v[vgprValuC+82], acc66          // copy acc to vreg[66]
v_accvgpr_read_b32 v[vgprValuC+83], acc67          // copy acc to vreg[67]
v_accvgpr_read_b32 v[vgprValuC+84], acc68          // copy acc to vreg[68]
v_accvgpr_read_b32 v[vgprValuC+85], acc69          // copy acc to vreg[69]
v_accvgpr_read_b32 v[vgprValuC+86], acc70          // copy acc to vreg[70]
v_accvgpr_read_b32 v[vgprValuC+87], acc71          // copy acc to vreg[71]
v_accvgpr_read_b32 v[vgprValuC+88], acc72          // copy acc to vreg[72]
v_accvgpr_read_b32 v[vgprValuC+89], acc73          // copy acc to vreg[73]
v_accvgpr_read_b32 v[vgprValuC+90], acc74          // copy acc to vreg[74]
v_accvgpr_read_b32 v[vgprValuC+91], acc75          // copy acc to vreg[75]
v_accvgpr_read_b32 v[vgprValuC+92], acc76          // copy acc to vreg[76]
v_accvgpr_read_b32 v[vgprValuC+93], acc77          // copy acc to vreg[77]
v_accvgpr_read_b32 v[vgprValuC+94], acc78          // copy acc to vreg[78]
v_accvgpr_read_b32 v[vgprValuC+95], acc79          // copy acc to vreg[79]
v_accvgpr_read_b32 v[vgprValuC+96], acc80          // copy acc to vreg[80]
v_accvgpr_read_b32 v[vgprValuC+97], acc81          // copy acc to vreg[81]
v_accvgpr_read_b32 v[vgprValuC+98], acc82          // copy acc to vreg[82]
v_accvgpr_read_b32 v[vgprValuC+99], acc83          // copy acc to vreg[83]
v_accvgpr_read_b32 v[vgprValuC+100], acc84         // copy acc to vreg[84]
v_accvgpr_read_b32 v[vgprValuC+101], acc85         // copy acc to vreg[85]
v_accvgpr_read_b32 v[vgprValuC+102], acc86         // copy acc to vreg[86]
v_accvgpr_read_b32 v[vgprValuC+103], acc87         // copy acc to vreg[87]
v_accvgpr_read_b32 v[vgprValuC+104], acc88         // copy acc to vreg[88]
v_accvgpr_read_b32 v[vgprValuC+105], acc89         // copy acc to vreg[89]
v_accvgpr_read_b32 v[vgprValuC+106], acc90         // copy acc to vreg[90]
v_accvgpr_read_b32 v[vgprValuC+107], acc91         // copy acc to vreg[91]
v_accvgpr_read_b32 v[vgprValuC+108], acc92         // copy acc to vreg[92]
v_accvgpr_read_b32 v[vgprValuC+109], acc93         // copy acc to vreg[93]
v_accvgpr_read_b32 v[vgprValuC+110], acc94         // copy acc to vreg[94]
v_accvgpr_read_b32 v[vgprValuC+111], acc95         // copy acc to vreg[95]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 1, 0, 0), (0, 2, 0, 0), (0, 3, 0, 0), (0, 4, 0, 0), (0, 5, 0, 0), (0, 6, 0, 0), (0, 7, 0, 0), (1, 0, 0, 0), (1, 1, 0, 0), (1, 2, 0, 0), (1, 3, 0, 0), (1, 4, 0, 0), (1, 5, 0, 0), (1, 6, 0, 0), (1, 7, 0, 0), (2, 0, 0, 0), (2, 1, 0, 0), (2, 2, 0, 0), (2, 3, 0, 0), (2, 4, 0, 0), (2, 5, 0, 0), (2, 6, 0, 0), (2, 7, 0, 0)] */

/* apply mask, calc new C and issue writes */
buffer_store_dwordx4 v[20:23], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[24:27], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 sc1 // store D
buffer_store_dwordx4 v[28:31], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 sc1 // store D
buffer_store_dwordx4 v[32:35], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 sc1 // store D
buffer_store_dwordx4 v[36:39], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:256 sc1 // store D
buffer_store_dwordx4 v[40:43], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:320 sc1 // store D
buffer_store_dwordx4 v[44:47], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:384 sc1 // store D
buffer_store_dwordx4 v[48:51], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:448 sc1 // store D
s_mul_i32 s12, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s12        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_store_dwordx4 v[52:55], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[56:59], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 sc1 // store D
buffer_store_dwordx4 v[60:63], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 sc1 // store D
buffer_store_dwordx4 v[64:67], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 sc1 // store D
buffer_store_dwordx4 v[68:71], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:256 sc1 // store D
buffer_store_dwordx4 v[72:75], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:320 sc1 // store D
buffer_store_dwordx4 v[76:79], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:384 sc1 // store D
buffer_store_dwordx4 v[80:83], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:448 sc1 // store D
s_mul_i32 s12, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s12        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_store_dwordx4 v[84:87], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[88:91], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 sc1 // store D
buffer_store_dwordx4 v[92:95], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 sc1 // store D
buffer_store_dwordx4 v[96:99], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 sc1 // store D
buffer_store_dwordx4 v[100:103], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:256 sc1 // store D
buffer_store_dwordx4 v[104:107], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:320 sc1 // store D
buffer_store_dwordx4 v[108:111], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:384 sc1 // store D
buffer_store_dwordx4 v[112:115], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:448 sc1 // store D
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #1 (d1,d0,vc1,vc0) = */
/*    (3,0,0,0:vw4); (3,1,0,0:vw4); (3,2,0,0:vw4); (3,3,0,0:vw4); (3,4,0,0:vw4); (3,5,0,0:vw4); (3,6,0,0:vw4); (3,7,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
/* (d1,vc1,d0,vc0)=(3,0,1,0) */
/* (d1,vc1,d0,vc0)=(3,0,2,0) */
/* (d1,vc1,d0,vc0)=(3,0,3,0) */
/* (d1,vc1,d0,vc0)=(3,0,4,0) */
/* (d1,vc1,d0,vc0)=(3,0,5,0) */
/* (d1,vc1,d0,vc0)=(3,0,6,0) */
/* (d1,vc1,d0,vc0)=(3,0,7,0) */
v_accvgpr_read_b32 v[vgprValuC+16], acc96          // copy acc to vreg[96]
v_accvgpr_read_b32 v[vgprValuC+17], acc97          // copy acc to vreg[97]
v_accvgpr_read_b32 v[vgprValuC+18], acc98          // copy acc to vreg[98]
v_accvgpr_read_b32 v[vgprValuC+19], acc99          // copy acc to vreg[99]
v_accvgpr_read_b32 v[vgprValuC+20], acc100         // copy acc to vreg[100]
v_accvgpr_read_b32 v[vgprValuC+21], acc101         // copy acc to vreg[101]
v_accvgpr_read_b32 v[vgprValuC+22], acc102         // copy acc to vreg[102]
v_accvgpr_read_b32 v[vgprValuC+23], acc103         // copy acc to vreg[103]
v_accvgpr_read_b32 v[vgprValuC+24], acc104         // copy acc to vreg[104]
v_accvgpr_read_b32 v[vgprValuC+25], acc105         // copy acc to vreg[105]
v_accvgpr_read_b32 v[vgprValuC+26], acc106         // copy acc to vreg[106]
v_accvgpr_read_b32 v[vgprValuC+27], acc107         // copy acc to vreg[107]
v_accvgpr_read_b32 v[vgprValuC+28], acc108         // copy acc to vreg[108]
v_accvgpr_read_b32 v[vgprValuC+29], acc109         // copy acc to vreg[109]
v_accvgpr_read_b32 v[vgprValuC+30], acc110         // copy acc to vreg[110]
v_accvgpr_read_b32 v[vgprValuC+31], acc111         // copy acc to vreg[111]
v_accvgpr_read_b32 v[vgprValuC+32], acc112         // copy acc to vreg[112]
v_accvgpr_read_b32 v[vgprValuC+33], acc113         // copy acc to vreg[113]
v_accvgpr_read_b32 v[vgprValuC+34], acc114         // copy acc to vreg[114]
v_accvgpr_read_b32 v[vgprValuC+35], acc115         // copy acc to vreg[115]
v_accvgpr_read_b32 v[vgprValuC+36], acc116         // copy acc to vreg[116]
v_accvgpr_read_b32 v[vgprValuC+37], acc117         // copy acc to vreg[117]
v_accvgpr_read_b32 v[vgprValuC+38], acc118         // copy acc to vreg[118]
v_accvgpr_read_b32 v[vgprValuC+39], acc119         // copy acc to vreg[119]
v_accvgpr_read_b32 v[vgprValuC+40], acc120         // copy acc to vreg[120]
v_accvgpr_read_b32 v[vgprValuC+41], acc121         // copy acc to vreg[121]
v_accvgpr_read_b32 v[vgprValuC+42], acc122         // copy acc to vreg[122]
v_accvgpr_read_b32 v[vgprValuC+43], acc123         // copy acc to vreg[123]
v_accvgpr_read_b32 v[vgprValuC+44], acc124         // copy acc to vreg[124]
v_accvgpr_read_b32 v[vgprValuC+45], acc125         // copy acc to vreg[125]
v_accvgpr_read_b32 v[vgprValuC+46], acc126         // copy acc to vreg[126]
v_accvgpr_read_b32 v[vgprValuC+47], acc127         // copy acc to vreg[127]

/* rC *= alpha batchElements=[(3, 0, 0, 0), (3, 1, 0, 0), (3, 2, 0, 0), (3, 3, 0, 0), (3, 4, 0, 0), (3, 5, 0, 0), (3, 6, 0, 0), (3, 7, 0, 0)] */

/* apply mask, calc new C and issue writes */
s_mul_i32 s12, s[sgprStrideD1J], 64                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s12        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_store_dwordx4 v[20:23], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 sc1 // store D
buffer_store_dwordx4 v[24:27], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 sc1 // store D
buffer_store_dwordx4 v[28:31], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 sc1 // store D
buffer_store_dwordx4 v[32:35], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 sc1 // store D
buffer_store_dwordx4 v[36:39], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:256 sc1 // store D
buffer_store_dwordx4 v[40:43], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:320 sc1 // store D
buffer_store_dwordx4 v[44:47], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:384 sc1 // store D
buffer_store_dwordx4 v[48:51], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:448 sc1 // store D
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End                              // jump to end
label_GW_B0_FD0_VW4_MB_NonEdgeEnd:
label_GW_B0_FD0_VW4_MB_Then:
// edge store (deferred)
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s14, label_GW_B0_FD0_VW4_Then_Deferred, 4 // target branch offset
s_cmp_ge_i32 s14, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_1             // jump when positive
s_abs_i32 s14, s14                                 // abs offset
s_sub_u32 s12, s12, s14                            // sub target branch offset
s_subb_u32 s13, s13, 0                             // sub high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred
label_ThenDeferredDir_1:
s_add_u32 s12, s12, s14                            // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred
/* ============================================================ */
/*  Edge store B0 FD0 VW4 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_FD0_VW4_Then_Deferred_Return:
// jump to end
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s12, label_GW_End, 4                     // target branch offset
s_cmp_ge_i32 s12, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_1       // jump when positive
s_abs_i32 s12, s12                                 // abs offset
s_sub_u32 s8, s8, s12                              // sub target branch offset
s_subb_u32 s9, s9, 0                               // sub high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End
label_ThenDeferredReturnDir_1:
s_add_u32 s8, s8, s12                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End
label_GW_B0_FD0_VW4_MB_Else:
label_GW_B0_FD0_VW1_MB_Else:
label_GW_B0_FD0_VW1_MB_Then:
// edge store (deferred)
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s14, label_GW_B0_FD0_VW1_Then_Deferred, 4 // target branch offset
s_cmp_ge_i32 s14, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir               // jump when positive
s_abs_i32 s14, s14                                 // abs offset
s_sub_u32 s12, s12, s14                            // sub target branch offset
s_subb_u32 s13, s13, 0                             // sub high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred
label_ThenDeferredDir:
s_add_u32 s12, s12, s14                            // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred
/* ============================================================ */
/*  Edge store B0 FD0 VW1 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_FD0_VW1_Then_Deferred_Return:
// jump to end
s_getpc_b64 s[8:9]                                 // addr of next instr
s_add_i32 s12, label_GW_End, 4                     // target branch offset
s_cmp_ge_i32 s12, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir         // jump when positive
s_abs_i32 s12, s12                                 // abs offset
s_sub_u32 s8, s8, s12                              // sub target branch offset
s_subb_u32 s9, s9, 0                               // sub high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End
label_ThenDeferredReturnDir:
s_add_u32 s8, s8, s12                              // add target branch offset
s_addc_u32 s9, s9, 0                               // add high and carry
s_setpc_b64 s[8:9]                                 // branch to label_GW_End
label_GW_End:
label_KernelEnd:
s_endpgm                                           // Kernel End
label_ASM_End:  /// The end of the kernel
