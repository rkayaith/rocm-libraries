
/******************************************/
/* Begin Kernel                           */
/******************************************/
.amdgcn_target "amdgcn-amd-amdhsa--gfx950"
.text
.protected Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_H_UserArgs_MT256x256x128_MI16x16x1_SN_PLAV1_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA0_DTLB0_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUASB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT8_8_MXLIBL_MXSFHPS_MO64_MGRIPM3_NTn1_NTA0_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP1_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSDP_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG32_8_1_WGMXCC1_WQS0
.globl Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_H_UserArgs_MT256x256x128_MI16x16x1_SN_PLAV1_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA0_DTLB0_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUASB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT8_8_MXLIBL_MXSFHPS_MO64_MGRIPM3_NTn1_NTA0_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP1_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSDP_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG32_8_1_WGMXCC1_WQS0
.p2align 8
.type Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_H_UserArgs_MT256x256x128_MI16x16x1_SN_PLAV1_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA0_DTLB0_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUASB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT8_8_MXLIBL_MXSFHPS_MO64_MGRIPM3_NTn1_NTA0_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP1_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSDP_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG32_8_1_WGMXCC1_WQS0,@function
.section .rodata,#alloc
.p2align 6
.amdhsa_kernel Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_H_UserArgs_MT256x256x128_MI16x16x1_SN_PLAV1_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA0_DTLB0_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUASB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT8_8_MXLIBL_MXSFHPS_MO64_MGRIPM3_NTn1_NTA0_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP1_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSDP_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG32_8_1_WGMXCC1_WQS0
  .amdhsa_user_sgpr_kernarg_segment_ptr 1
  .amdhsa_accum_offset 248 // accvgpr offset
  .amdhsa_next_free_vgpr 504 // vgprs
  .amdhsa_next_free_sgpr 92 // sgprs
  .amdhsa_group_segment_fixed_size 147456 // lds bytes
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
/* Num VGPR   =244 */
/* Num AccVGPR=256 */
/* Num SGPR   =92 */

/******************************************/
/* Optimizations and Config:              */
/******************************************/
/* ThreadTile= 32 x 8 */
/* SubGroup= 8 x 32 */
/* VectorWidthA=1 */
/* VectorWidthB=1 */
/* GlobalReadVectorWidthA=16, GlobalReadVectorWidthB=16 */
/* DirectToLdsA=False */
/* DirectToLdsB=False */
/* UseSgprForGRO=True */
.amdgpu_metadata
---
custom.config:
  TileProcessingStrategy: DataParallel
  WorkAssignment: StaticGrid
  InternalSupportParams:
    KernArgsVersion: 3
    PersistentLoopArgsVersion: 1
amdhsa.version:
  - 1
  - 1
amdhsa.kernels:
  - .name: Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_H_UserArgs_MT256x256x128_MI16x16x1_SN_PLAV1_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA0_DTLB0_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUASB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT8_8_MXLIBL_MXSFHPS_MO64_MGRIPM3_NTn1_NTA0_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP1_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSDP_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG32_8_1_WGMXCC1_WQS0
    .symbol: 'Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_H_UserArgs_MT256x256x128_MI16x16x1_SN_PLAV1_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA0_DTLB0_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUASB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT8_8_MXLIBL_MXSFHPS_MO64_MGRIPM3_NTn1_NTA0_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP1_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSDP_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG32_8_1_WGMXCC1_WQS0.kd'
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
      - .name:            ItersPerTile
        .size:            4
        .offset:          96
        .value_kind:      by_value
        .value_type:      u32
      - .name:            PersistentGrid
        .size:            4
        .offset:          100
        .value_kind:      by_value
        .value_type:      u32
      - .name:            alpha
        .size:            4
        .offset:          104
        .value_kind:      by_value
        .value_type:      f32
      - .name:            betapad
        .size:            4
        .offset:          108
        .value_kind:      by_value
        .value_type:      f32
      - .name:            D
        .size:            8
        .offset:          112
        .value_kind:      global_buffer
        .value_type:      bf16
        .address_space:   generic
      - .name:            C
        .size:            8
        .offset:          120
        .value_kind:      global_buffer
        .value_type:      bf16
        .address_space:   generic
      - .name:            strideD0
        .size:            4
        .offset:          128
        .value_kind:      by_value
        .value_type:      u32
      - .name:            strideD1
        .size:            4
        .offset:          132
        .value_kind:      by_value
        .value_type:      u32
      - .name:            strideC0
        .size:            4
        .offset:          136
        .value_kind:      by_value
        .value_type:      u32
      - .name:            strideC1
        .size:            4
        .offset:          140
        .value_kind:      by_value
        .value_type:      u32
      - .name:            AddressScaleA
        .size:            8
        .offset:          144
        .value_kind:      global_buffer
        .value_type:      f32
        .address_space:   generic
      - .name:            AddressScaleB
        .size:            8
        .offset:          152
        .value_kind:      global_buffer
        .value_type:      f32
        .address_space:   generic
      - .name:            batchOffsetD
        .size:            8
        .offset:          160
        .value_kind:      by_value
        .value_type:      u64
      - .name:            batchOffsetC
        .size:            8
        .offset:          168
        .value_kind:      by_value
        .value_type:      u64
      - .name:            batchOffsetA
        .size:            8
        .offset:          176
        .value_kind:      by_value
        .value_type:      u64
      - .name:            batchOffsetB
        .size:            8
        .offset:          184
        .value_kind:      by_value
        .value_type:      u64
    .group_segment_fixed_size:   147456
    .kernarg_segment_align:      8
    .kernarg_segment_size:       192
    .max_flat_workgroup_size:    256
    .private_segment_fixed_size: 0
    .sgpr_count:                 92
    .sgpr_spill_count:           0
    .vgpr_count:                 244
    .vgpr_spill_count:           0
    .wavefront_size:             64
...
.end_amdgpu_metadata
Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_H_UserArgs_MT256x256x128_MI16x16x1_SN_PLAV1_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM1_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA0_DTLB0_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSU0_GSUASB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT8_8_MXLIBL_MXSFHPS_MO64_MGRIPM3_NTn1_NTA0_NTB0_NTC0_NTD0_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PXCCM0_PAP1_PGL0_PGR2_PLR0_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSDP_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB0_WS64_WASG_WG32_8_1_WGMXCC1_WQS0:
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
.set sgprItersPerTile, 36
.set sgprPersistentGrid, 37
.set sgprAlpha, 38
.set sgprBetapad, 39
.set sgprAddressD, 40
.set sgprAddressC, 42
.set sgprStridesD, 44
.set sgprStridesC, 46
.set sgprSwapMXSB, 48
.set sgprSwapMXSA, 49
.set sgprSwapB, 50
.set sgprSwapA, 51
.set sgprLocalWriteBaseAddrMXSB, 52
.set sgprLocalWriteBaseAddrMXSA, 53
.set sgprLocalWriteBaseAddrB, 54
.set sgprLocalWriteBaseAddrA, 55
.set sgprPersistentPrefetchState, 56
.set sgprTotalTiles, 57
.set sgprNextTile, 58

/* MX scale group span (Strides<tc> renamed after the prologue rewrites it) */
.set sgprScaleGroupSpanMXSA, sgprStridesMXSA+0
.set sgprScaleGroupSpanMXSB, sgprStridesMXSB+0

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

/******************************************/
/* Allocate Resources                     */
/******************************************/

/* Load num of Gemms */
s_load_dword s59, s[sgprKernArgAddress:sgprKernArgAddress+1], 0

/* Load packed kernel args (StaggerU/GSU) */
s_load_dword s61, s[sgprKernArgAddress:sgprKernArgAddress+1], 4

/* Load WGM data */
s_load_dword s[sgprWGM], s[sgprKernArgAddress:sgprKernArgAddress+1], 8

/* Load num of WGs */
s_load_dword s62, s[sgprKernArgAddress:sgprKernArgAddress+1], 12
s_waitcnt lgkmcnt(0)                               // load args
s_lshr_b32 s60, s59, 0x1e                          // Get arg type
s_and_b32 s59, 0x3fffffff, s59                     // Get nums of gemm
s_cmp_eq_u32 s60, 3                                // Is kernel argType == 3
s_cbranch_scc1 label_Bypass_ArgType3_to_ArgType0_Instance1
s_cmp_eq_u32 s60, 0                                // Is kernel args
s_cbranch_scc0 label_HBMArgs
label_Bypass_ArgType3_to_ArgType0_Instance1:
s_add_u32 s[sgprKernArgAddress], s[sgprKernArgAddress], 0x10 // Shift common args
s_addc_u32 s[sgprKernArgAddress+1], s[sgprKernArgAddress+1], 0

/* Load Kernel Args */
s_load_dwordx16 s[16:31], s[sgprKernArgAddress:sgprKernArgAddress+1], 0 // 0
s_load_dwordx16 s[32:47], s[sgprKernArgAddress:sgprKernArgAddress+1], 64 // 64
s_waitcnt lgkmcnt(0)                               // preload
s_branch label_LoadArgsEnd
label_HBMArgs:

/* Load address of kernel arguments */
s_load_dwordx2 s[sgprKernArgAddress:sgprKernArgAddress+1], s[sgprKernArgAddress:sgprKernArgAddress+1], 16
s_waitcnt lgkmcnt(0)                               // wait for args to load
label_LoadArgsEnd:
s_branch label_common_kernel_entry

/* pad 37 snops to satisfy 0x100 code size for Preload Backward Compatibility Prologue */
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
label_Preload_Offset_Start:
s_and_b32 s59, 0x3fffffff, s2                      // Get nums of gemm
s_lshr_b32 s60, s2, 0x1e                           // Get arg type
s_mov_b32 s61, s3                                  // Preload internal args
s_cmp_eq_u32 s60, 3                                // Is kernel argType == 3
s_cbranch_scc1 label_Bypass_ArgType3_to_ArgType0_Instance2
s_cmp_eq_u32 s60, 0                                // Is kernel args
s_cbranch_scc0 label_Preload_HBMArgs
label_Bypass_ArgType3_to_ArgType0_Instance2:
s_add_u32 s[sgprKernArgAddress], s[sgprKernArgAddress], 0x10 // Shift common args
s_addc_u32 s[sgprKernArgAddress+1], s[sgprKernArgAddress+1], 0

/* Load Kernel Args */
s_load_dword s23, s[sgprKernArgAddress:sgprKernArgAddress+1], 28 // 28
s_load_dwordx16 s[24:39], s[sgprKernArgAddress:sgprKernArgAddress+1], 32 // 32
s_load_dwordx8 s[40:47], s[sgprKernArgAddress:sgprKernArgAddress+1], 96 // 96
s_mov_b64 s[16:17], s[6:7]                         // move preload data to correct sgpr
s_mov_b64 s[18:19], s[8:9]                         // move preload data to correct sgpr
s_mov_b64 s[20:21], s[10:11]                       // move preload data to correct sgpr
s_mov_b32 s22, s12                                 // move preload data to correct sgpr
s_branch label_Preload_LoadArgsEnd
label_Preload_HBMArgs:
s_mov_b64 s[sgprKernArgAddress:sgprKernArgAddress+1], s[6:7] // Load address of kernel arguments
label_Preload_LoadArgsEnd:
s_mov_b32 s[sgprWGM], s4                           // Preload internal args2
s_mov_b32 s62, s5                                  // Load num of WGs
label_common_kernel_entry:  /// for both preload/non-preload common code
s_mov_b32 s[sgprWorkGroup0+0], s13                 // restore workgroup id
s_mov_b32 s[sgprWorkGroup0+1], s14                 // restore workgroup id
s_mov_b32 s[sgprWorkGroup0+2], s15                 // restore workgroup id
s_and_b32 s[sgprStaggerU], s61, 0xffff0000         // Restore StaggerU related vars
s_lshr_b32 s[sgprStaggerU], s[sgprStaggerU], 0x10
s_mov_b32 s[sgprArgType], s60
s_mov_b32 m0, 0x24000                              // LDS clamp at 147456 bytes
v_mov_b32 v[vgprSerial], v0                        // thread serial id

/* remap workgroup to XCCs */
s_lshr_b32 s68, s[sgprWGM], 0x10                   // Get WGMXCC
s_ff1_i32_b32 s68, s68                             // Get log(WGMXCC)
s_lshr_b32 s69, s[sgprWGM], 0x16                   // Get CU_Count
/* remap WGs if WGMXCC > 1 ( log(WGMXCC) > 0 ) */
s_cmp_gt_i32 s68, 0
s_cbranch_scc0 label_skip_WGMXCC
/* only remap WGs in the range */
s_lshr_b32 s65, s62, s68
s_lshl_b32 s65, s65, s68
s_cmp_ge_u32 s[sgprWorkGroup0], s65
s_cbranch_scc1 label_skip_WGMXCC
s_cmp_eq_u32 s69, 0                                // CU_Count == 0 ?
s_cbranch_scc0 label_XCCG_nonzero
s_lshr_b32 s65, s[sgprWorkGroup0], s68
s_bfm_b32 s66, s68, 0
s_and_b32 s66, s[sgprWorkGroup0], s66
s_lshr_b32 s67, s62, s68
s_mul_i32 s66, s66, s67
s_add_u32 s[sgprWorkGroup0], s65, s66
s_branch label_skip_WGMXCC
label_XCCG_nonzero:
/* temp0 = (wg//CU_Count)*CU_Count */
v_cvt_f64_u32 v[2:3], s69                          // s65 = s[sgprWorkGroup0] / s69
v_rcp_f64 v[2:3], v[2:3]                           // s65 = s[sgprWorkGroup0] / s69
v_cvt_f64_u32 v[4:5], s[sgprWorkGroup0]            // s65 = s[sgprWorkGroup0] / s69
v_mul_f64 v[2:3], v[2:3], v[4:5]                   // s65 = s[sgprWorkGroup0] / s69
v_cvt_u32_f64 v2, v[2:3]                           // s65 = s[sgprWorkGroup0] / s69
v_mul_lo_u32 v3, v2, s69                           // s65 = s[sgprWorkGroup0] / s69
v_sub_u32 v4, s[sgprWorkGroup0], v3                // s65 = s[sgprWorkGroup0] / s69
v_cmpx_ge_u32 exec, v4, s69                        // s65 = s[sgprWorkGroup0] / s69
v_add_u32 v2, v2, 1                                // s65 = s[sgprWorkGroup0] / s69
s_mov_b64 exec, -1                                 // Reset exec
v_mul_lo_u32 v3, v2, s69                           // s65 = s[sgprWorkGroup0] / s69
v_sub_u32 v4, s[sgprWorkGroup0], v3                // s65 = s[sgprWorkGroup0] / s69
v_readfirstlane_b32 s65, v2                        // quotient
v_readfirstlane_b32 s66, v4                        // remainder
s_mul_i32 s65, s65, s69
/* temp1 = (wg%CU_Count)//WGMXCC */
s_lshr_b32 s66, s66, s68
/* temp0 = temp0 + temp1 */
s_add_u32 s65, s65, s66
/* temp1 = (wg%WGMXCC) * ((WGs - (WGs//CU_Count) * CU_Count) if (wg > (WGs//CU_Count) * CU_Count) else CU_Count)//WGMXCC */
v_cvt_f64_u32 v[2:3], s69                          // s66 = s62 / s69
v_rcp_f64 v[2:3], v[2:3]                           // s66 = s62 / s69
v_cvt_f64_u32 v[4:5], s62                          // s66 = s62 / s69
v_mul_f64 v[2:3], v[2:3], v[4:5]                   // s66 = s62 / s69
v_cvt_u32_f64 v2, v[2:3]                           // s66 = s62 / s69
v_mul_lo_u32 v3, v2, s69                           // s66 = s62 / s69
v_sub_u32 v4, s62, v3                              // s66 = s62 / s69
v_cmpx_ge_u32 exec, v4, s69                        // s66 = s62 / s69
v_add_u32 v2, v2, 1                                // s66 = s62 / s69
s_mov_b64 exec, -1                                 // Reset exec
s_nop 1 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s66, v2                        // quotient
s_mul_i32 s66, s66, s69
s_sub_u32 s67, s62, s66
s_cmp_gt_u32 s[sgprWorkGroup0], s66
s_cselect_b32 s66, s67, s69
s_lshr_b32 s66, s66, s68
s_bfm_b32 s67, s68, 0
s_and_b32 s67, s[sgprWorkGroup0], s67
s_mul_i32 s66, s66, s67
/* WorkGroup0 = temp0 + temp1 */
s_add_u32 s[sgprWorkGroup0], s65, s66
label_skip_WGMXCC:  /// skip WGMXCC if no enough WGs to remap
s_cmp_eq_u32 s60, 3
s_cbranch_scc1 label_ArgType3_Routed_To_ArgType0
s_cmp_eq_u32 s60, 0
s_cbranch_scc0 label_MultiGemm
label_ArgType3_Routed_To_ArgType0:
s_lshr_b32 s[sgprNumWorkGroups0], s[sgprSizesFree+0], 8 // s[sgprNumWorkGroups0] = s[sgprSizesFree+0] / 256
s_and_b32 s61, 255, s[sgprSizesFree+0]             // s61 = s[sgprSizesFree+0] % 256
s_cmp_gt_u32 s61, 0                                // Check if remainder > 0
s_addc_u32 s[sgprNumWorkGroups0], s[sgprNumWorkGroups0], 0 // Increment if remainder > 0
s_lshr_b32 s[sgprNumWorkGroups1], s[sgprSizesFree+1], 8 // s[sgprNumWorkGroups1] = s[sgprSizesFree+1] / 256
s_and_b32 s61, 255, s[sgprSizesFree+1]             // s61 = s[sgprSizesFree+1] % 256
s_cmp_gt_u32 s61, 0                                // Check if remainder > 0
s_addc_u32 s[sgprNumWorkGroups1], s[sgprNumWorkGroups1], 0 // Increment if remainder > 0
s_waitcnt lgkmcnt(0)                               // wait for 100/0 bytes of kern args over preload
s_branch label_MultiGemmEnd
label_MultiGemm:

/* Check if custom structure pointer is null */
s_and_b32 s12, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s12, 2                                // ArgType == 2 ?
s_cbranch_scc1 label_IsExternalValid               // branch if ArgType == 2
s_mov_b32 s11, 144                                 // KernArgAddressOffset
s_mul_i32 s66, s59, 4
s_mov_b64 s[60:61], s[sgprKernArgAddress:sgprKernArgAddress+1]
s_branch label_IsExternalValidEnd
label_IsExternalValid:
s_mov_b32 s11, 268
s_mov_b32 s66, 0
s_mov_b64 s[60:61], s[sgprKernArgAddress:sgprKernArgAddress+1]
label_IsExternalValidEnd:
s_cmpk_eq_u32 s59, 1                               // if gemm_count is 1?
s_cbranch_scc1 label_GG_WaveSearch_OneGemm         // one gemm: the scalar path below

/* Grouped Gemm:: wave-parallel search, 64 gemms per chunk, 6 chunks per load */
s_waitcnt lgkmcnt(0)
v_and_b32 v28, 63, v[vgprSerial]                   // lane id
s_mov_b32 s10, 0                                   // first gemm of the load
s_mov_b32 s67, 0                                   // tiles before the chunk
label_GG_WaveSearch_Loop:
v_add_u32 v29, s10, v28                            // gemm index
v_cmp_gt_u32 s[62:63], s59, v29                    // index < gemm count
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, 0, v29, s[62:63]                // out-of-range lanes read gemm 0
v_mul_lo_u32 v29, v29, s11                         // gemm index * arg stride
v_add_u32 v29, s66, v29                            // + offset of the first gemm
global_load_dwordx4 v[4:7], v29, s[60:61]          // chunk 0: load M, N, B, K
s_add_u32 s64, s10, 64
s_cmp_ge_u32 s64, s59                              // chunk 1 past the last gemm?
s_cbranch_scc1 label_GG_WaveSearch_LoadsDone
v_add_u32 v29, s10, v28                            // gemm index
v_add_u32 v29, 64, v29
v_cmp_gt_u32 s[62:63], s59, v29                    // index < gemm count
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, 0, v29, s[62:63]                // out-of-range lanes read gemm 0
v_mul_lo_u32 v29, v29, s11                         // gemm index * arg stride
v_add_u32 v29, s66, v29                            // + offset of the first gemm
global_load_dwordx4 v[8:11], v29, s[60:61]         // chunk 1: load M, N, B, K
s_add_u32 s64, s10, 128
s_cmp_ge_u32 s64, s59                              // chunk 2 past the last gemm?
s_cbranch_scc1 label_GG_WaveSearch_LoadsDone
v_add_u32 v29, s10, v28                            // gemm index
v_add_u32 v29, 128, v29
v_cmp_gt_u32 s[62:63], s59, v29                    // index < gemm count
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, 0, v29, s[62:63]                // out-of-range lanes read gemm 0
v_mul_lo_u32 v29, v29, s11                         // gemm index * arg stride
v_add_u32 v29, s66, v29                            // + offset of the first gemm
global_load_dwordx4 v[12:15], v29, s[60:61]        // chunk 2: load M, N, B, K
s_add_u32 s64, s10, 192
s_cmp_ge_u32 s64, s59                              // chunk 3 past the last gemm?
s_cbranch_scc1 label_GG_WaveSearch_LoadsDone
v_add_u32 v29, s10, v28                            // gemm index
v_add_u32 v29, 192, v29
v_cmp_gt_u32 s[62:63], s59, v29                    // index < gemm count
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, 0, v29, s[62:63]                // out-of-range lanes read gemm 0
v_mul_lo_u32 v29, v29, s11                         // gemm index * arg stride
v_add_u32 v29, s66, v29                            // + offset of the first gemm
global_load_dwordx4 v[16:19], v29, s[60:61]        // chunk 3: load M, N, B, K
s_add_u32 s64, s10, 256
s_cmp_ge_u32 s64, s59                              // chunk 4 past the last gemm?
s_cbranch_scc1 label_GG_WaveSearch_LoadsDone
v_add_u32 v29, s10, v28                            // gemm index
v_add_u32 v29, 256, v29
v_cmp_gt_u32 s[62:63], s59, v29                    // index < gemm count
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, 0, v29, s[62:63]                // out-of-range lanes read gemm 0
v_mul_lo_u32 v29, v29, s11                         // gemm index * arg stride
v_add_u32 v29, s66, v29                            // + offset of the first gemm
global_load_dwordx4 v[20:23], v29, s[60:61]        // chunk 4: load M, N, B, K
s_add_u32 s64, s10, 320
s_cmp_ge_u32 s64, s59                              // chunk 5 past the last gemm?
s_cbranch_scc1 label_GG_WaveSearch_LoadsDone
v_add_u32 v29, s10, v28                            // gemm index
v_add_u32 v29, 320, v29
v_cmp_gt_u32 s[62:63], s59, v29                    // index < gemm count
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, 0, v29, s[62:63]                // out-of-range lanes read gemm 0
v_mul_lo_u32 v29, v29, s11                         // gemm index * arg stride
v_add_u32 v29, s66, v29                            // + offset of the first gemm
global_load_dwordx4 v[24:27], v29, s[60:61]        // chunk 5: load M, N, B, K
label_GG_WaveSearch_LoadsDone:
s_waitcnt vmcnt(0)
/* chunk 0 */
v_add_u32 v29, s10, v28                            // gemm index
v_cmp_gt_u32 s[62:63], s59, v29                    // index < gemm count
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
v_cndmask_b32 v30, 0, v30, s[62:63]                // out-of-range lanes own no tiles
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
s_add_u32 s16, s16, s67
s_add_u32 s17, s17, s16                            // tiles through row 1
s_add_u32 s18, s18, s17                            // tiles through row 2
s_add_u32 s19, s19, s18                            // tiles through row 3
v_mov_b32 v29, s67                                 // tiles before this lane's row
v_mov_b32 v32, s16
v_cmp_lt_u32 s[62:63], 15, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[62:63]
v_mov_b32 v32, s17
v_cmp_lt_u32 s[62:63], 31, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[62:63]
v_mov_b32 v32, s18
v_cmp_lt_u32 s[62:63], 47, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[62:63]
v_add_u32 v31, v31, v29                            // inclusive tile prefix
v_cmp_lt_u32 s[62:63], s[sgprWorkGroup0], v31      // wg < prefix
s_or_b32 s64, s62, s63
s_cbranch_scc1 label_GG_WaveSearch_Hit0
s_mov_b32 s67, s19
s_add_u32 s64, s10, 64
s_cmp_ge_u32 s64, s59                              // last chunk?
s_cbranch_scc1 label_GG_WaveSearch_Last0
/* chunk 1 */
v_add_u32 v29, s10, v28                            // gemm index
v_add_u32 v29, 64, v29
v_cmp_gt_u32 s[62:63], s59, v29                    // index < gemm count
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
v_cndmask_b32 v30, 0, v30, s[62:63]                // out-of-range lanes own no tiles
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
s_add_u32 s16, s16, s67
s_add_u32 s17, s17, s16                            // tiles through row 1
s_add_u32 s18, s18, s17                            // tiles through row 2
s_add_u32 s19, s19, s18                            // tiles through row 3
v_mov_b32 v29, s67                                 // tiles before this lane's row
v_mov_b32 v32, s16
v_cmp_lt_u32 s[62:63], 15, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[62:63]
v_mov_b32 v32, s17
v_cmp_lt_u32 s[62:63], 31, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[62:63]
v_mov_b32 v32, s18
v_cmp_lt_u32 s[62:63], 47, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[62:63]
v_add_u32 v31, v31, v29                            // inclusive tile prefix
v_cmp_lt_u32 s[62:63], s[sgprWorkGroup0], v31      // wg < prefix
s_or_b32 s64, s62, s63
s_cbranch_scc1 label_GG_WaveSearch_Hit1
s_mov_b32 s67, s19
s_add_u32 s64, s10, 128
s_cmp_ge_u32 s64, s59                              // last chunk?
s_cbranch_scc1 label_GG_WaveSearch_Last1
/* chunk 2 */
v_add_u32 v29, s10, v28                            // gemm index
v_add_u32 v29, 128, v29
v_cmp_gt_u32 s[62:63], s59, v29                    // index < gemm count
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
v_cndmask_b32 v30, 0, v30, s[62:63]                // out-of-range lanes own no tiles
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
s_add_u32 s16, s16, s67
s_add_u32 s17, s17, s16                            // tiles through row 1
s_add_u32 s18, s18, s17                            // tiles through row 2
s_add_u32 s19, s19, s18                            // tiles through row 3
v_mov_b32 v29, s67                                 // tiles before this lane's row
v_mov_b32 v32, s16
v_cmp_lt_u32 s[62:63], 15, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[62:63]
v_mov_b32 v32, s17
v_cmp_lt_u32 s[62:63], 31, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[62:63]
v_mov_b32 v32, s18
v_cmp_lt_u32 s[62:63], 47, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[62:63]
v_add_u32 v31, v31, v29                            // inclusive tile prefix
v_cmp_lt_u32 s[62:63], s[sgprWorkGroup0], v31      // wg < prefix
s_or_b32 s64, s62, s63
s_cbranch_scc1 label_GG_WaveSearch_Hit2
s_mov_b32 s67, s19
s_add_u32 s64, s10, 192
s_cmp_ge_u32 s64, s59                              // last chunk?
s_cbranch_scc1 label_GG_WaveSearch_Last2
/* chunk 3 */
v_add_u32 v29, s10, v28                            // gemm index
v_add_u32 v29, 192, v29
v_cmp_gt_u32 s[62:63], s59, v29                    // index < gemm count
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
v_cndmask_b32 v30, 0, v30, s[62:63]                // out-of-range lanes own no tiles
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
s_add_u32 s16, s16, s67
s_add_u32 s17, s17, s16                            // tiles through row 1
s_add_u32 s18, s18, s17                            // tiles through row 2
s_add_u32 s19, s19, s18                            // tiles through row 3
v_mov_b32 v29, s67                                 // tiles before this lane's row
v_mov_b32 v32, s16
v_cmp_lt_u32 s[62:63], 15, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[62:63]
v_mov_b32 v32, s17
v_cmp_lt_u32 s[62:63], 31, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[62:63]
v_mov_b32 v32, s18
v_cmp_lt_u32 s[62:63], 47, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[62:63]
v_add_u32 v31, v31, v29                            // inclusive tile prefix
v_cmp_lt_u32 s[62:63], s[sgprWorkGroup0], v31      // wg < prefix
s_or_b32 s64, s62, s63
s_cbranch_scc1 label_GG_WaveSearch_Hit3
s_mov_b32 s67, s19
s_add_u32 s64, s10, 256
s_cmp_ge_u32 s64, s59                              // last chunk?
s_cbranch_scc1 label_GG_WaveSearch_Last3
/* chunk 4 */
v_add_u32 v29, s10, v28                            // gemm index
v_add_u32 v29, 256, v29
v_cmp_gt_u32 s[62:63], s59, v29                    // index < gemm count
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
v_cndmask_b32 v30, 0, v30, s[62:63]                // out-of-range lanes own no tiles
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
s_add_u32 s16, s16, s67
s_add_u32 s17, s17, s16                            // tiles through row 1
s_add_u32 s18, s18, s17                            // tiles through row 2
s_add_u32 s19, s19, s18                            // tiles through row 3
v_mov_b32 v29, s67                                 // tiles before this lane's row
v_mov_b32 v32, s16
v_cmp_lt_u32 s[62:63], 15, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[62:63]
v_mov_b32 v32, s17
v_cmp_lt_u32 s[62:63], 31, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[62:63]
v_mov_b32 v32, s18
v_cmp_lt_u32 s[62:63], 47, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[62:63]
v_add_u32 v31, v31, v29                            // inclusive tile prefix
v_cmp_lt_u32 s[62:63], s[sgprWorkGroup0], v31      // wg < prefix
s_or_b32 s64, s62, s63
s_cbranch_scc1 label_GG_WaveSearch_Hit4
s_mov_b32 s67, s19
s_add_u32 s64, s10, 320
s_cmp_ge_u32 s64, s59                              // last chunk?
s_cbranch_scc1 label_GG_WaveSearch_Last4
/* chunk 5 */
v_add_u32 v29, s10, v28                            // gemm index
v_add_u32 v29, 320, v29
v_cmp_gt_u32 s[62:63], s59, v29                    // index < gemm count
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
v_cndmask_b32 v30, 0, v30, s[62:63]                // out-of-range lanes own no tiles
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
s_add_u32 s16, s16, s67
s_add_u32 s17, s17, s16                            // tiles through row 1
s_add_u32 s18, s18, s17                            // tiles through row 2
s_add_u32 s19, s19, s18                            // tiles through row 3
v_mov_b32 v29, s67                                 // tiles before this lane's row
v_mov_b32 v32, s16
v_cmp_lt_u32 s[62:63], 15, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[62:63]
v_mov_b32 v32, s17
v_cmp_lt_u32 s[62:63], 31, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[62:63]
v_mov_b32 v32, s18
v_cmp_lt_u32 s[62:63], 47, v28
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v29, v29, v32, s[62:63]
v_add_u32 v31, v31, v29                            // inclusive tile prefix
v_cmp_lt_u32 s[62:63], s[sgprWorkGroup0], v31      // wg < prefix
s_or_b32 s64, s62, s63
s_cbranch_scc1 label_GG_WaveSearch_Hit5
s_mov_b32 s67, s19
s_add_u32 s64, s10, 384
s_cmp_ge_u32 s64, s59                              // last chunk?
s_cbranch_scc1 label_GG_WaveSearch_Last5
s_add_u32 s10, s10, 384
s_branch label_GG_WaveSearch_Loop
label_GG_WaveSearch_Last0:
s_sub_u32 s65, s59, 1
s_sub_u32 s65, s65, s10                            // past the last tile: last gemm
s_branch label_GG_WaveSearch_Select0
label_GG_WaveSearch_Hit0:
s_ff1_i32_b32 s64, s63                             // ff1(cmp_hi)
s_add_u32 s64, s64, 32
s_ff1_i32_b32 s65, s62                             // ff1(cmp_lo)
s_cmp_eq_i32 s65, -1
s_cselect_b32 s65, s64, s65
label_GG_WaveSearch_Select0:
v_readlane_b32 s16, v4, s65
v_readlane_b32 s17, v5, s65
v_readlane_b32 s18, v6, s65
v_readlane_b32 s19, v7, s65
v_readlane_b32 s64, v30, s65                       // tiles of the gemm
v_readlane_b32 s67, v31, s65                       // inclusive tile prefix
s_add_u32 s10, s10, s65
s_add_u32 s10, s10, 1                              // gemm index + 1
s_nop 4
s_branch label_FOUND
label_GG_WaveSearch_Last1:
s_sub_u32 s65, s59, 65
s_sub_u32 s65, s65, s10                            // past the last tile: last gemm
s_branch label_GG_WaveSearch_Select1
label_GG_WaveSearch_Hit1:
s_ff1_i32_b32 s64, s63                             // ff1(cmp_hi)
s_add_u32 s64, s64, 32
s_ff1_i32_b32 s65, s62                             // ff1(cmp_lo)
s_cmp_eq_i32 s65, -1
s_cselect_b32 s65, s64, s65
label_GG_WaveSearch_Select1:
v_readlane_b32 s16, v8, s65
v_readlane_b32 s17, v9, s65
v_readlane_b32 s18, v10, s65
v_readlane_b32 s19, v11, s65
v_readlane_b32 s64, v30, s65                       // tiles of the gemm
v_readlane_b32 s67, v31, s65                       // inclusive tile prefix
s_add_u32 s10, s10, s65
s_add_u32 s10, s10, 65                             // gemm index + 1
s_nop 4
s_branch label_FOUND
label_GG_WaveSearch_Last2:
s_sub_u32 s65, s59, 129
s_sub_u32 s65, s65, s10                            // past the last tile: last gemm
s_branch label_GG_WaveSearch_Select2
label_GG_WaveSearch_Hit2:
s_ff1_i32_b32 s64, s63                             // ff1(cmp_hi)
s_add_u32 s64, s64, 32
s_ff1_i32_b32 s65, s62                             // ff1(cmp_lo)
s_cmp_eq_i32 s65, -1
s_cselect_b32 s65, s64, s65
label_GG_WaveSearch_Select2:
v_readlane_b32 s16, v12, s65
v_readlane_b32 s17, v13, s65
v_readlane_b32 s18, v14, s65
v_readlane_b32 s19, v15, s65
v_readlane_b32 s64, v30, s65                       // tiles of the gemm
v_readlane_b32 s67, v31, s65                       // inclusive tile prefix
s_add_u32 s10, s10, s65
s_add_u32 s10, s10, 129                            // gemm index + 1
s_nop 4
s_branch label_FOUND
label_GG_WaveSearch_Last3:
s_sub_u32 s65, s59, 193
s_sub_u32 s65, s65, s10                            // past the last tile: last gemm
s_branch label_GG_WaveSearch_Select3
label_GG_WaveSearch_Hit3:
s_ff1_i32_b32 s64, s63                             // ff1(cmp_hi)
s_add_u32 s64, s64, 32
s_ff1_i32_b32 s65, s62                             // ff1(cmp_lo)
s_cmp_eq_i32 s65, -1
s_cselect_b32 s65, s64, s65
label_GG_WaveSearch_Select3:
v_readlane_b32 s16, v16, s65
v_readlane_b32 s17, v17, s65
v_readlane_b32 s18, v18, s65
v_readlane_b32 s19, v19, s65
v_readlane_b32 s64, v30, s65                       // tiles of the gemm
v_readlane_b32 s67, v31, s65                       // inclusive tile prefix
s_add_u32 s10, s10, s65
s_add_u32 s10, s10, 193                            // gemm index + 1
s_nop 4
s_branch label_FOUND
label_GG_WaveSearch_Last4:
s_sub_u32 s65, s59, 257
s_sub_u32 s65, s65, s10                            // past the last tile: last gemm
s_branch label_GG_WaveSearch_Select4
label_GG_WaveSearch_Hit4:
s_ff1_i32_b32 s64, s63                             // ff1(cmp_hi)
s_add_u32 s64, s64, 32
s_ff1_i32_b32 s65, s62                             // ff1(cmp_lo)
s_cmp_eq_i32 s65, -1
s_cselect_b32 s65, s64, s65
label_GG_WaveSearch_Select4:
v_readlane_b32 s16, v20, s65
v_readlane_b32 s17, v21, s65
v_readlane_b32 s18, v22, s65
v_readlane_b32 s19, v23, s65
v_readlane_b32 s64, v30, s65                       // tiles of the gemm
v_readlane_b32 s67, v31, s65                       // inclusive tile prefix
s_add_u32 s10, s10, s65
s_add_u32 s10, s10, 257                            // gemm index + 1
s_nop 4
s_branch label_FOUND
label_GG_WaveSearch_Last5:
s_sub_u32 s65, s59, 321
s_sub_u32 s65, s65, s10                            // past the last tile: last gemm
s_branch label_GG_WaveSearch_Select5
label_GG_WaveSearch_Hit5:
s_ff1_i32_b32 s64, s63                             // ff1(cmp_hi)
s_add_u32 s64, s64, 32
s_ff1_i32_b32 s65, s62                             // ff1(cmp_lo)
s_cmp_eq_i32 s65, -1
s_cselect_b32 s65, s64, s65
label_GG_WaveSearch_Select5:
v_readlane_b32 s16, v24, s65
v_readlane_b32 s17, v25, s65
v_readlane_b32 s18, v26, s65
v_readlane_b32 s19, v27, s65
v_readlane_b32 s64, v30, s65                       // tiles of the gemm
v_readlane_b32 s67, v31, s65                       // inclusive tile prefix
s_add_u32 s10, s10, s65
s_add_u32 s10, s10, 321                            // gemm index + 1
s_nop 4
s_branch label_FOUND
label_GG_WaveSearch_OneGemm:

/* Grouped Gemm:: prefetch 1 arg load */
s_mov_b32 s10, 1
s_mov_b32 s67, 0
s_load_dwordx4 s[16:19], s[60:61], s66

/* Grouped Gemm:: noLoadLoop */
label_wgTable_noLoadLoop:
s_waitcnt lgkmcnt(0)
s_lshr_b32 s64, s16, 8                             // s64 = s16 / 256
s_and_b32 s62, 255, s16                            // s62 = s16 % 256
s_addc_u32 s64, s64, 0
s_lshr_b32 s65, s17, 8                             // s65 = s17 / 256
s_and_b32 s62, 255, s17                            // s62 = s17 % 256
s_addc_u32 s65, s65, 0
s_mul_i32 s64, s64, s65
s_mul_i32 s64, s64, s18
s_add_u32 s67, s67, s64

/* Grouped Gemm:: gemmIndex found */
label_FOUND:
s_sub_u32 s61, s10, 1
s_sub_u32 s60, s67, s64
s_sub_u32 s[sgprWorkGroup0], s[sgprWorkGroup0], s60
/* Check if custom structure pointer is null */
s_and_b32 s12, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s12, 2                                // ArgType == 2 ?
s_cbranch_scc1 label_LoadExternalStruct            // branch if ArgType == 2

/* Grouped Gemm: offset argument address to gemm */
/* Grouped Gemm: offset address from wg_table_start to args_start */
s_lshl2_add_u32 s[sgprKernArgAddress], s59, s[sgprKernArgAddress]
s_addc_u32 s[sgprKernArgAddress+1], s[sgprKernArgAddress+1], 0
/* Grouped Gemm: offset address from args_start to gemm_start */
s_mul_i32 s61, s61, 144                            // KernArgAddressOffset
s_add_u32 s[sgprKernArgAddress], s[sgprKernArgAddress], s61
s_addc_u32 s[sgprKernArgAddress+1], s[sgprKernArgAddress+1], 0

/* Load Kernel Args */
s_load_dwordx16 s[20:35], s[sgprKernArgAddress:sgprKernArgAddress+1], 16 // 16
s_load_dwordx8 s[36:43], s[sgprKernArgAddress:sgprKernArgAddress+1], 80 // 80
s_load_dwordx4 s[44:47], s[sgprKernArgAddress:sgprKernArgAddress+1], 112 // 112
s_branch label_LoadExternalStructEnd
label_LoadExternalStruct:
/* Grouped Gemm: offset address from args_start to gemm_start */
s_mul_i32 s61, s61, 268
s_add_u32 s[sgprKernArgAddress], s[sgprKernArgAddress], s61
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
s_and_b32 s61, 255, s[sgprSizesFree+0]             // s61 = s[sgprSizesFree+0] % 256
s_cmp_gt_u32 s61, 0                                // Check if remainder > 0
s_addc_u32 s[sgprNumWorkGroups0], s[sgprNumWorkGroups0], 0 // Increment if remainder > 0
s_lshr_b32 s[sgprNumWorkGroups1], s[sgprSizesFree+1], 8 // s[sgprNumWorkGroups1] = s[sgprSizesFree+1] / 256
s_and_b32 s61, 255, s[sgprSizesFree+1]             // s61 = s[sgprSizesFree+1] % 256
s_cmp_gt_u32 s61, 0                                // Check if remainder > 0
s_addc_u32 s[sgprNumWorkGroups1], s[sgprNumWorkGroups1], 0 // Increment if remainder > 0
s_waitcnt lgkmcnt(0)                               // wait for 100/0 bytes of kern args over preload

/* Early stop if N(SizeFreeJ) == 0 */
s_cmp_eq_u32 s[sgprSizeJ], 0
s_cbranch_scc0 label_NoEarlyStop_N0
label_EarlyStop_if_N_is_0:
s_endpgm
label_NoEarlyStop_N0:

label_MultiGemmEnd:
.set sgprSrdA, 12
.set sgprSrdB, 60
.set sgprSrdMXSA, 64
.set sgprSrdMXSB, 68

/* Short circuit condition if Alpha == 0, then sumDims=0 */
v_cmp_eq_f32 vcc, s[sgprAlpha], 0.0                // s[Alpha] == 0.0f ?
s_cbranch_vccz label_AlphaNonZero                  // branch if s[Alpha] != 0
s_mov_b32 s[sgprSizesSum+0], 0                     // Set summation dim=0 if Alpha == 0
label_AlphaNonZero:
s_mov_b32 s[sgprNextTile], s[sgprWorkGroup0]       // Save mapped persistent rank
s_mul_i32 s[sgprTotalTiles], s[sgprNumWorkGroups0], s[sgprNumWorkGroups1] // totalTiles = nwg0 * nwg1
s_mul_i32 s[sgprTotalTiles], s[sgprTotalTiles], s[sgprSizesFree+2] // totalTiles *= batch dim 0
s_cmp_lt_u32 s[sgprNextTile], s[sgprTotalTiles]    // Initial tile is in range
s_cbranch_scc1 label_NoBranch_0                    // Only branch on scc0
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s14, label_KernelEnd, 4                  // target branch offset
s_add_u32 s12, s12, s14                            // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_KernelEnd
label_NoBranch_0:
s_mov_b32 s[sgprPersistentPrefetchState], 0        // PrefetchAcrossPersistent: not primed at kernel entry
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
s_mov_b32 s12, s[sgprNextTile]                     // Assigned output tile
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

s_add_u32 s[sgprNextTile], s[sgprNextTile], s[sgprPersistentGrid] // Advance by the persistent grid in tile units
s_cselect_b32 s[sgprNextTile], s[sgprTotalTiles], s[sgprNextTile] // A wrapped cursor is exhausted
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
s_mul_i32 s59, s13, s12                            // quotient * non-magic divisor
s_sub_u32 s59, s[sgprWorkGroup0], s59              // WorkGroup0=remainder
s_mul_i32 s59, s59, s[sgprNumWorkGroups1]          // (wg1 % WGM)*NumWorkGroups1
s_add_u32 s59, s59, s[sgprWorkGroup1]              // wgSerial = wg0 + (wg1 % WGM)*NumWorkGroups1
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
v_cvt_f64_u32 v[2:3], s14                          // s[sgprWorkGroup1] = s59 / s14
v_rcp_f64 v[2:3], v[2:3]                           // s[sgprWorkGroup1] = s59 / s14
v_cvt_f64_u32 v[4:5], s59                          // s[sgprWorkGroup1] = s59 / s14
v_mul_f64 v[2:3], v[2:3], v[4:5]                   // s[sgprWorkGroup1] = s59 / s14
v_cvt_u32_f64 v2, v[2:3]                           // s[sgprWorkGroup1] = s59 / s14
v_mul_lo_u32 v3, v2, s14                           // s[sgprWorkGroup1] = s59 / s14
v_sub_u32 v4, s59, v3                              // s[sgprWorkGroup1] = s59 / s14
v_cmpx_ge_u32 exec, v4, s14                        // s[sgprWorkGroup1] = s59 / s14
v_add_u32 v2, v2, 1                                // s[sgprWorkGroup1] = s59 / s14
s_mov_b64 exec, -1                                 // Reset exec
v_mul_lo_u32 v3, v2, s14                           // s[sgprWorkGroup1] = s59 / s14
v_sub_u32 v4, s59, v3                              // s[sgprWorkGroup1] = s59 / s14
v_readfirstlane_b32 s[sgprWorkGroup1], v2          // quotient
v_readfirstlane_b32 s[sgprWorkGroup0], v4          // remainder
s_mul_i32 s[sgprWorkGroup0], s[sgprWorkGroup1], s14 // quotient * non-magic divisor
s_sub_u32 s[sgprWorkGroup0], s59, s[sgprWorkGroup0] // WorkGroup0=remainder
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
s_mul_i32 s59, s13, s12                            // quotient * non-magic divisor
s_sub_u32 s59, s[sgprWorkGroup1], s59              // WorkGroup1=remainder
s_mul_i32 s59, s59, s[sgprNumWorkGroups0]          // (wg1 % WGM)*NumWorkGroups0
s_add_u32 s59, s59, s[sgprWorkGroup0]              // wgSerial = wg0 + (wg1 % WGM)*NumWorkGroups0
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
v_cvt_f64_u32 v[2:3], s14                          // s[sgprWorkGroup0] = s59 / s14
v_rcp_f64 v[2:3], v[2:3]                           // s[sgprWorkGroup0] = s59 / s14
v_cvt_f64_u32 v[4:5], s59                          // s[sgprWorkGroup0] = s59 / s14
v_mul_f64 v[2:3], v[2:3], v[4:5]                   // s[sgprWorkGroup0] = s59 / s14
v_cvt_u32_f64 v2, v[2:3]                           // s[sgprWorkGroup0] = s59 / s14
v_mul_lo_u32 v3, v2, s14                           // s[sgprWorkGroup0] = s59 / s14
v_sub_u32 v4, s59, v3                              // s[sgprWorkGroup0] = s59 / s14
v_cmpx_ge_u32 exec, v4, s14                        // s[sgprWorkGroup0] = s59 / s14
v_add_u32 v2, v2, 1                                // s[sgprWorkGroup0] = s59 / s14
s_mov_b64 exec, -1                                 // Reset exec
v_mul_lo_u32 v3, v2, s14                           // s[sgprWorkGroup0] = s59 / s14
v_sub_u32 v4, s59, v3                              // s[sgprWorkGroup0] = s59 / s14
v_readfirstlane_b32 s[sgprWorkGroup0], v2          // quotient
v_readfirstlane_b32 s[sgprWorkGroup1], v4          // remainder
s_mul_i32 s[sgprWorkGroup1], s[sgprWorkGroup0], s14 // quotient * non-magic divisor
s_sub_u32 s[sgprWorkGroup1], s59, s[sgprWorkGroup1] // WorkGroup1=remainder
s_mul_i32 s13, s13, s12                            // blockId * WGM
s_add_u32 s[sgprWorkGroup1], s[sgprWorkGroup1], s13 // wg1 += blockId * WGM
label_WGM:

/******************************************/
/* End setupNewTile                       */
/******************************************/
/* Compute shared offsets used by m0 in DTL loads */
v_lshrrev_b32 v1, 0x6, v[vgprSerial]               // Wave Id
s_mov_b32 s59, 128                                 // A: row offset
v_and_b32 v4, 0x1, v1                              // A: waveId % 2
v_lshrrev_b32 v5, 0x1, v1                          // A: waveId / 2
v_lshlrev_b32 v4, 0x3, v4                          // A: local row offset
v_mul_lo_u32 v5, s59, v5                           // A: wave row offset
v_add_u32 v2, v4, v5                               // A: row offset
s_mov_b32 s59, 128                                 // B: row offset
v_and_b32 v4, 0x1, v1                              // B: waveId % 2
v_lshrrev_b32 v5, 0x1, v1                          // B: waveId / 2
v_lshlrev_b32 v4, 0x3, v4                          // B: local row offset
v_mul_lo_u32 v5, s59, v5                           // B: wave row offset
v_add_u32 v3, v4, v5                               // B: row offset
v_lshlrev_b32 v2, 0x7, v2                          // Apply wave-specific offset for A
v_lshlrev_b32 v3, 0x7, v3                          // Apply wave-specific offset for B
s_nop 0                                            // Wait for VGPR to be ready
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrA], v2 // Store base LDS offset, will be modified
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrB], v3 // Store base LDS offset, will be modified
s_add_u32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], 0x8000
s_add_u32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], 73728
s_xor_b32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSwapB], s[sgprLocalWriteBaseAddrB], 73728
s_xor_b32 s[sgprSwapB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Compute shared offsets used by m0 in DTL loads */
v_lshrrev_b32 v1, 0x6, v[vgprSerial]               // Wave Id
v_lshlrev_b32 v1, 0xa, v1                          // Apply wave-specific common offset (1024) for A/B
s_nop 0                                            // Wait for VGPR to be ready
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrMXSA], v1 // Store base LDS offset, will be modified
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrMXSB], v1 // Store base LDS offset, will be modified
s_add_u32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], 0x10000
s_add_u32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], 0x11000
s_add_u32 s[sgprSwapMXSA], s[sgprLocalWriteBaseAddrMXSA], 73728
s_xor_b32 s[sgprSwapMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
s_add_u32 s[sgprSwapMXSB], s[sgprLocalWriteBaseAddrMXSB], 73728
s_xor_b32 s[sgprSwapMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]

/* global read addresses: addresses a */
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s75, s[sgprWorkGroup0], 256           // WorkGroup[01] * roundup(MT/1)
s_mul_i32 s74, s[sgprWorkGroup0], 256              // WorkGroup[01] * roundup(MT/1)
s_sub_u32 s72, s[sgprSizeI], s74                   // numToEnd = size - WG*MT
s_min_u32 s72, s72, 256                            // min (numBlkToEnd, roundup(MT/1))
s_sub_u32 s72, s72, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s73, s72, s[sgprStrideA0I]            // numLine * stride
s_mul_i32 s72, s72, s[sgprStrideA0I]               // numLine * stride
s_add_u32 s72, s72, 128                            // + DepthU (one K step)
s_lshl_b32 s[sgprSrdA+2], s72, 0                   // buffer_load limit for A (tile-boundary, avoids 32-bit overflow) (multiple bpe)
s_mul_hi_u32 s75, s74, s[sgprStrideA0I]            // tlu=0, scaled tile-offset by stride
s_mul_i32 s74, s74, s[sgprStrideA0I]               // tlu=0, scaled tile-offset by stride
s_and_b32 s59, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s59, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadA
s_mul_i32 s72, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadA_End
s_add_u32 s72, s72, s[sgprAddressA+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s73, s[sgprAddressA+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdA:sgprSrdA+1], s[72:73], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[72:73], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xa0 // Load batchOffsetA from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdA+0], s[sgprSrdA+0], s72        // Add batch offset to A address (low)
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], s73       // Add batch offset to A address (high)
s_sub_u32 s[sgprSrdA+0], s[sgprSrdA+0], 0          // pre-pad to make room for possible pointer shift
s_subb_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // pre-pad to make room for possible pointer shift
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdA+0], s74, s[sgprSrdA+0]        // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdA+1], s75, s[sgprSrdA+1]       // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadA_End
label_StridedBatchedGemmLoadA:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s73, s[sgprStrideAK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s72, s[sgprStrideAK], s[sgprWorkGroup2]  // Stride*WG
s_add_u32 s74, s74, s72                            // accum wg term to tilestart
s_addc_u32 s75, s75, s73                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdA+0], s[sgprAddressA+0], s74    // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdA+1], s[sgprAddressA+1], s75   // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadA_End:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdA+3], Srd127_96                 // Set bits 127_96 in SRD

/* global read addresses: addresses mxsa */
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s75, s[sgprWorkGroup0], 8             // WorkGroup[01] * roundup(MT/32)
s_mul_i32 s74, s[sgprWorkGroup0], 8                // WorkGroup[01] * roundup(MT/32)
s_add_u32 s72, s[sgprSizeI], 31                    // size + 32 - 1
s_lshr_b32 s72, s72, 5                             // roundup(size/32)
s_sub_u32 s72, s72, s74                            // numBlkToEnd = roundUp(size/32) - tileStart_blk
s_min_u32 s72, s72, 8                              // min (numBlkToEnd, roundup(MT/32))
s_sub_u32 s72, s72, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s73, s72, s[sgprStrideMXSA0I]         // numLine * stride
s_mul_i32 s72, s72, s[sgprStrideMXSA0I]            // numLine * stride
s_add_u32 s[sgprSrdMXSA+2], s72, s[sgprStrideMXSA0I] // (numLine+1)*span buffer_load limit for MXSA
s_mul_hi_u32 s75, s74, s[sgprStrideMXSA0I]         // tlu=0, scaled tile-offset by stride
s_mul_i32 s74, s74, s[sgprStrideMXSA0I]            // tlu=0, scaled tile-offset by stride
s_and_b32 s59, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s59, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadMXSA
s_mul_i32 s72, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadMXSA_End
s_add_u32 s72, s72, s[sgprAddressMXSA+0]           // Offsetting to the location [Lower half of address]
s_addc_u32 s73, s[sgprAddressMXSA+1], 0            // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdMXSA:sgprSrdMXSA+1], s[72:73], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[72:73], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xa8 // Load batchOffsetMXSA from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdMXSA+0], s[sgprSrdMXSA+0], s72  // Add batch offset to MXSA address (low)
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], s73 // Add batch offset to MXSA address (high)
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSA+0], s74, s[sgprSrdMXSA+0]  // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSA+1], s75, s[sgprSrdMXSA+1] // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadMXSA_End
label_StridedBatchedGemmLoadMXSA:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s73, s[sgprStrideMXSAK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s72, s[sgprStrideMXSAK], s[sgprWorkGroup2] // Stride*WG
s_add_u32 s74, s74, s72                            // accum wg term to tilestart
s_addc_u32 s75, s75, s73                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSA+0], s[sgprAddressMXSA+0], s74 // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSA+1], s[sgprAddressMXSA+1], s75 // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadMXSA_End:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdMXSA+3], Srd127_96              // Set bits 127_96 in SRD

/* global read addresses: addresses b */
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s75, s[sgprWorkGroup1], 256           // WorkGroup[01] * roundup(MT/1)
s_mul_i32 s74, s[sgprWorkGroup1], 256              // WorkGroup[01] * roundup(MT/1)
s_sub_u32 s72, s[sgprSizeJ], s74                   // numToEnd = size - WG*MT
s_min_u32 s72, s72, 256                            // min (numBlkToEnd, roundup(MT/1))
s_sub_u32 s72, s72, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s73, s72, s[sgprStrideB1J]            // numLine * stride
s_mul_i32 s72, s72, s[sgprStrideB1J]               // numLine * stride
s_add_u32 s72, s72, 128                            // + DepthU (one K step)
s_lshl_b32 s[sgprSrdB+2], s72, 0                   // buffer_load limit for B (tile-boundary, avoids 32-bit overflow) (multiple bpe)
s_mul_hi_u32 s75, s74, s[sgprStrideB1J]            // tlu=0, scaled tile-offset by stride
s_mul_i32 s74, s74, s[sgprStrideB1J]               // tlu=0, scaled tile-offset by stride
s_and_b32 s59, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s59, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadB
s_mul_i32 s72, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadB_End
s_add_u32 s72, s72, s[sgprAddressB+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s73, s[sgprAddressB+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdB:sgprSrdB+1], s[72:73], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[72:73], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xa8 // Load batchOffsetB from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdB+0], s[sgprSrdB+0], s72        // Add batch offset to B address (low)
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], s73       // Add batch offset to B address (high)
s_sub_u32 s[sgprSrdB+0], s[sgprSrdB+0], 0          // pre-pad to make room for possible pointer shift
s_subb_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // pre-pad to make room for possible pointer shift
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdB+0], s74, s[sgprSrdB+0]        // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdB+1], s75, s[sgprSrdB+1]       // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadB_End
label_StridedBatchedGemmLoadB:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s73, s[sgprStrideBK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s72, s[sgprStrideBK], s[sgprWorkGroup2]  // Stride*WG
s_add_u32 s74, s74, s72                            // accum wg term to tilestart
s_addc_u32 s75, s75, s73                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdB+0], s[sgprAddressB+0], s74    // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdB+1], s[sgprAddressB+1], s75   // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadB_End:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdB+3], Srd127_96                 // Set bits 127_96 in SRD

/* global read addresses: addresses mxsb */
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s75, s[sgprWorkGroup1], 8             // WorkGroup[01] * roundup(MT/32)
s_mul_i32 s74, s[sgprWorkGroup1], 8                // WorkGroup[01] * roundup(MT/32)
s_add_u32 s72, s[sgprSizeJ], 31                    // size + 32 - 1
s_lshr_b32 s72, s72, 5                             // roundup(size/32)
s_sub_u32 s72, s72, s74                            // numBlkToEnd = roundUp(size/32) - tileStart_blk
s_min_u32 s72, s72, 8                              // min (numBlkToEnd, roundup(MT/32))
s_sub_u32 s72, s72, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s73, s72, s[sgprStrideMXSB1J]         // numLine * stride
s_mul_i32 s72, s72, s[sgprStrideMXSB1J]            // numLine * stride
s_add_u32 s[sgprSrdMXSB+2], s72, s[sgprStrideMXSB1J] // (numLine+1)*span buffer_load limit for MXSB
s_mul_hi_u32 s75, s74, s[sgprStrideMXSB1J]         // tlu=0, scaled tile-offset by stride
s_mul_i32 s74, s74, s[sgprStrideMXSB1J]            // tlu=0, scaled tile-offset by stride
s_and_b32 s59, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s59, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadMXSB
s_mul_i32 s72, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadMXSB_End
s_add_u32 s72, s72, s[sgprAddressMXSB+0]           // Offsetting to the location [Lower half of address]
s_addc_u32 s73, s[sgprAddressMXSB+1], 0            // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdMXSB:sgprSrdMXSB+1], s[72:73], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[72:73], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xa8 // Load batchOffsetMXSB from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdMXSB+0], s[sgprSrdMXSB+0], s72  // Add batch offset to MXSB address (low)
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], s73 // Add batch offset to MXSB address (high)
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSB+0], s74, s[sgprSrdMXSB+0]  // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSB+1], s75, s[sgprSrdMXSB+1] // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadMXSB_End
label_StridedBatchedGemmLoadMXSB:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s73, s[sgprStrideMXSBK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s72, s[sgprStrideMXSBK], s[sgprWorkGroup2] // Stride*WG
s_add_u32 s74, s74, s72                            // accum wg term to tilestart
s_addc_u32 s75, s75, s73                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSB+0], s[sgprAddressMXSB+0], s74 // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSB+1], s[sgprAddressMXSB+1], s75 // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadMXSB_End:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdMXSB+3], Srd127_96              // Set bits 127_96 in SRD
/* TileInfo(tc=A, geometry=ABTilePair, mmaTileShape=[16, 128], localMMATileGrid=[8, 1], localSubtileGrid=[8, 1]) */
/* TileInfo(tc=B, geometry=ABTilePair, mmaTileShape=[16, 128], localMMATileGrid=[8, 1], localSubtileGrid=[8, 1]) */
/* TileInfo(tc=MXSA, geometry=MXScaleTilePair, mmaTileShape=[16, 4], localMMATileGrid=[8, 2], localSubtileGrid=[1, 1]) */
/* TileInfo(tc=MXSB, geometry=MXScaleTilePair, mmaTileShape=[16, 4], localMMATileGrid=[8, 2], localSubtileGrid=[1, 1]) */
/* TileInfo(tc=D, geometry=CDTile_1x1, mmaTileShape=[16, 16], localMMATileGrid=[8, 8], localSubtileGrid=[8.0, 8.0]) */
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
s_mov_b32 s85, 128                                 // A: row offset
v_and_b32 v24, 0x1, v22                            // A: waveId % 2
v_lshrrev_b32 v25, 0x1, v22                        // A: waveId / 2
v_lshlrev_b32 v24, 0x3, v24                        // A: local row offset
v_mul_lo_u32 v25, s85, v25                         // A: wave row offset
v_add_u32 v20, v24, v25                            // A: row offset
s_mov_b32 s85, 128                                 // B: row offset
v_and_b32 v24, 0x1, v22                            // B: waveId % 2
v_lshrrev_b32 v25, 0x1, v22                        // B: waveId / 2
v_lshlrev_b32 v24, 0x3, v24                        // B: local row offset
v_mul_lo_u32 v25, s85, v25                         // B: wave row offset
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
s_mul_i32 s59, 0x10, s[sgprStrideA0I]              // A: 16 rows offset, stride 16, 1
s_mul_i32 s72, 0x20, s[sgprStrideA0I]              // A: 16 rows offset, stride 16, 2
s_mul_i32 s73, 0x30, s[sgprStrideA0I]              // A: 16 rows offset, stride 16, 3
s_mul_i32 s74, 0x40, s[sgprStrideA0I]              // A: 16 rows offset, stride 16, 4
s_mul_i32 s75, 0x50, s[sgprStrideA0I]              // A: 16 rows offset, stride 16, 5
s_mul_i32 s76, 0x60, s[sgprStrideA0I]              // A: 16 rows offset, stride 16, 6
s_mul_i32 s77, 0x70, s[sgprStrideA0I]              // A: 16 rows offset, stride 16, 7
s_mul_i32 s78, 0x10, s[sgprStrideB1J]              // B: 16 rows offset, stride 16, 1
s_mul_i32 s79, 0x20, s[sgprStrideB1J]              // B: 16 rows offset, stride 16, 2
s_mul_i32 s80, 0x30, s[sgprStrideB1J]              // B: 16 rows offset, stride 16, 3
s_mul_i32 s81, 0x40, s[sgprStrideB1J]              // B: 16 rows offset, stride 16, 4
s_mul_i32 s82, 0x50, s[sgprStrideB1J]              // B: 16 rows offset, stride 16, 5
s_mul_i32 s83, 0x60, s[sgprStrideB1J]              // B: 16 rows offset, stride 16, 6
s_mul_i32 s84, 0x70, s[sgprStrideB1J]              // B: 16 rows offset, stride 16, 7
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
s_mov_b32 s85, 0x4000                              // A: interleave stride
v_mul_lo_u32 v17, s85, v17
v_add_u32 v2, v2, v17                              // A: wave partition LR offset
v_add_u32 v4, v4, v17                              // A: wave partition LR offset
v_lshrrev_b32 v17, 0x6, v[vgprSerial]              // waveId
v_lshrrev_b32 v17, 0x1, v17                        // B: waveId / 2
s_mov_b32 s85, 0x4000                              // B: interleave stride
v_mul_lo_u32 v17, s85, v17
v_add_u32 v7, v7, v17                              // B: wave partition LR offset
v_add_u32 v9, v9, v17                              // B: wave partition LR offset
s_mov_b32 s85, 32768                               // ldsStartOffsetB
v_add_u32 v7, s85, v7                              // B matrix offset in LDS
v_add_u32 v9, s85, v9                              // B matrix offset in LDS
s_mov_b32 s85, 73728                               // Store Total Lds Size for one buffer
v_add_u32 v3, v2, s85
v_xor_b32 v3, v2, v3
v_add_u32 v5, v4, s85
v_xor_b32 v5, v4, v5
v_add_u32 v8, v7, s85
v_xor_b32 v8, v7, v8
v_add_u32 v10, v9, s85
v_xor_b32 v10, v9, v10
// Computing GR Offset for MXSA
v_lshrrev_b32 v17, 0x4, v[vgprSerial]              // MXSA: groupId = serial / 16, threadId = serial % 16
v_and_b32 v11, 0xf, v[vgprSerial]                  // MXSA: groupId = serial / 16, threadId = serial % 16
s_lshl_b32 s85, s[sgprScaleGroupSpanMXSA], 0       // *= bpe (1)
v_mul_lo_u32 v17, s85, v17                         // Apply scaleMXSA stride to each group
v_lshlrev_b32 v11, 0x4, v11                        // Scale by load width for each thread in group
v_add_u32 v11, v11, v17                            // Final offset calc
// Computing GR Offset for MXSB
v_lshrrev_b32 v17, 0x4, v[vgprSerial]              // MXSB: groupId = serial / 16, threadId = serial % 16
v_and_b32 v14, 0xf, v[vgprSerial]                  // MXSB: groupId = serial / 16, threadId = serial % 16
s_lshl_b32 s85, s[sgprScaleGroupSpanMXSB], 0       // *= bpe (1)
v_mul_lo_u32 v17, s85, v17                         // Apply scaleMXSB stride to each group
v_lshlrev_b32 v14, 0x4, v14                        // Scale by load width for each thread in group
v_add_u32 v14, v14, v17                            // Final offset calc
/* LR Offset Calculation for Scale Tensors */
v_lshrrev_b32 v17, 0x6, v[vgprSerial]              // scale: waveId
v_and_b32 v18, 1, v17                              // scaleMXSA: waveId % 2
s_mov_b32 s85, 1024                                // scaleMXSA: scale region
v_mul_lo_u32 v12, s85, v18                         // scaleMXSA: partition offset
v_lshrrev_b32 v18, 1, v17                          // scaleMXSB: waveId / numWavesM
s_mov_b32 s85, 1024                                // scaleMXSB: scale region
v_mul_lo_u32 v15, s85, v18                         // scaleMXSB: partition offset
v_and_b32 v17, v[vgprSerial], 63                   // scale: laneId
v_lshlrev_b32 v17, 0x2, v17                        // scale: laneId * 4
v_add_u32 v12, v17, v12                            // scaleA: lrOffset = laneId * 4
v_add_u32 v15, v17, v15                            // scaleB: lrOffset = laneId * 4
s_mov_b32 s85, 0x10000                             // scale: LDS offset for A scale
v_add_u32 v12, v12, s85                            // scaleA: +=LDS offset
s_mov_b32 s85, 0x11000                             // scale: LDS offset for B scale
v_add_u32 v15, v15, s85                            // scaleB: +=LDS offset
s_mov_b32 s85, 73728                               // scale: total LDS size for swap
v_add_u32 v13, v12, s85                            // scaleMXSA: LR swap
v_xor_b32 v13, v12, v13                            // scaleMXSA: LR swap
v_add_u32 v16, v15, s85                            // scaleMXSB: LR swap
v_xor_b32 v16, v15, v16                            // scaleMXSB: LR swap
s_mov_b32 s[sgprLoopCounterL], s[sgprItersPerTile] // Full-tile K loop count
s_cmp_eq_u32 s[sgprSizesSum+0], 0                  // Empty summation
s_cselect_b32 s[sgprLoopCounterL], 0, s[sgprLoopCounterL] // K=0 still stores the tile but issues no compute
v_cmp_eq_f32 vcc, s[sgprAlpha], 0.0                // s[Alpha] == 0.0f ?
s_cbranch_vccz label_PersistentAlphaCheck          // branch if s[Alpha] != 0
s_mov_b32 s[sgprLoopCounterL], 0                   // Skip iterations
label_PersistentAlphaCheck:
s_and_b32 s87, 127, s[sgprSizesSum+0]              // s87 = s[sgprSizesSum+0] % 128
s_cmp_eq_u32 s87, 0                                // numIterL == 0
s_cselect_b32 s86, 0, 1                            // check if size uses tail loop
s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], s86 // Adjust loop counter for tail loop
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
// Agprs used for D mma tile 32: [128, 129, 130, 131]
// Agprs used for D mma tile 33: [132, 133, 134, 135]
// Agprs used for D mma tile 34: [136, 137, 138, 139]
// Agprs used for D mma tile 35: [140, 141, 142, 143]
// Agprs used for D mma tile 36: [144, 145, 146, 147]
// Agprs used for D mma tile 37: [148, 149, 150, 151]
// Agprs used for D mma tile 38: [152, 153, 154, 155]
// Agprs used for D mma tile 39: [156, 157, 158, 159]
// Agprs used for D mma tile 40: [160, 161, 162, 163]
// Agprs used for D mma tile 41: [164, 165, 166, 167]
// Agprs used for D mma tile 42: [168, 169, 170, 171]
// Agprs used for D mma tile 43: [172, 173, 174, 175]
// Agprs used for D mma tile 44: [176, 177, 178, 179]
// Agprs used for D mma tile 45: [180, 181, 182, 183]
// Agprs used for D mma tile 46: [184, 185, 186, 187]
// Agprs used for D mma tile 47: [188, 189, 190, 191]
// Agprs used for D mma tile 48: [192, 193, 194, 195]
// Agprs used for D mma tile 49: [196, 197, 198, 199]
// Agprs used for D mma tile 50: [200, 201, 202, 203]
// Agprs used for D mma tile 51: [204, 205, 206, 207]
// Agprs used for D mma tile 52: [208, 209, 210, 211]
// Agprs used for D mma tile 53: [212, 213, 214, 215]
// Agprs used for D mma tile 54: [216, 217, 218, 219]
// Agprs used for D mma tile 55: [220, 221, 222, 223]
// Agprs used for D mma tile 56: [224, 225, 226, 227]
// Agprs used for D mma tile 57: [228, 229, 230, 231]
// Agprs used for D mma tile 58: [232, 233, 234, 235]
// Agprs used for D mma tile 59: [236, 237, 238, 239]
// Agprs used for D mma tile 60: [240, 241, 242, 243]
// Agprs used for D mma tile 61: [244, 245, 246, 247]
// Agprs used for D mma tile 62: [248, 249, 250, 251]
// Agprs used for D mma tile 63: [252, 253, 254, 255]
s_cmp_eq_u32 s[sgprLoopCounterL], 0                // K < DepthU? skip prefetch GR to initC
s_cbranch_scc1 label_SkipPreloopGR                 // K < DepthU: skip prefetch GR, still run initC
/* PRELOOP start */
/* partition=0 subIterK=0 */
s_bitcmp1_b32 s[sgprPersistentPrefetchState], 0    // Subtile PAP: first PRELOOP GR already issued?
s_cbranch_scc1 label_SubtilePAPPreloopFirstGRMerge // skip first PRELOOP GR group if primed
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s59 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s72 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s73 offen offset:0 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 8192
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s74 offen offset:0 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 10240
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s75 offen offset:0 lds // grBaseId = 5, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 12288
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s76 offen offset:0 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 14336
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s77 offen offset:0 lds // grBaseId = 7, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s78 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s79 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s80 offen offset:0 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8192
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s81 offen offset:0 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 10240
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s82 offen offset:0 lds // grBaseId = 5, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12288
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s83 offen offset:0 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 14336
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s84 offen offset:0 lds // grBaseId = 7, i= 0
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v11, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
label_SubtilePAPPreloopFirstGRMerge:
s_mov_b32 s[sgprPersistentPrefetchState], 0        // Subtile PAP: clear after first PRELOOP GR merge
s_add_u32 s[sgprSrdA], s[sgprSrdA], 128            // A: advance SRD by 128 bytes
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
/* Emit code to swap A GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 128            // B: advance SRD by 128 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
label_SkipPreloopGR:
/* Init D vgprTiles to zero */
v_accvgpr_write acc240, 0                          // initD zero-src v240
v_accvgpr_write acc241, 0                          // initD zero-src v241
v_accvgpr_write acc242, 0                          // initD zero-src v242
v_accvgpr_write acc243, 0                          // initD zero-src v243
v_accvgpr_write acc244, 0                          // initD zero-src v244
v_accvgpr_write acc245, 0                          // initD zero-src v245
v_accvgpr_write acc246, 0                          // initD zero-src v246
v_accvgpr_write acc247, 0                          // initD zero-src v247
v_accvgpr_write acc248, 0                          // initD zero-src v248
v_accvgpr_write acc249, 0                          // initD zero-src v249
v_accvgpr_write acc250, 0                          // initD zero-src v250
v_accvgpr_write acc251, 0                          // initD zero-src v251
v_accvgpr_write acc252, 0                          // initD zero-src v252
v_accvgpr_write acc253, 0                          // initD zero-src v253
v_accvgpr_write acc254, 0                          // initD zero-src v254
v_accvgpr_write acc255, 0                          // initD zero-src v255
s_nop 1                                            // wait for vgpr before matrix inst
v_mfma_i32_32x32x16_i8 acc[0:15], acc[240:241], acc[240:241], 0 // initD: [0:15]
v_mfma_i32_32x32x16_i8 acc[16:31], acc[240:241], acc[240:241], 0 // initD: [16:31]
v_mfma_i32_32x32x16_i8 acc[32:47], acc[240:241], acc[240:241], 0 // initD: [32:47]
v_mfma_i32_32x32x16_i8 acc[48:63], acc[240:241], acc[240:241], 0 // initD: [48:63]
v_mfma_i32_32x32x16_i8 acc[64:79], acc[240:241], acc[240:241], 0 // initD: [64:79]
v_mfma_i32_32x32x16_i8 acc[80:95], acc[240:241], acc[240:241], 0 // initD: [80:95]
v_mfma_i32_32x32x16_i8 acc[96:111], acc[240:241], acc[240:241], 0 // initD: [96:111]
v_mfma_i32_32x32x16_i8 acc[112:127], acc[240:241], acc[240:241], 0 // initD: [112:127]
v_mfma_i32_32x32x16_i8 acc[128:143], acc[240:241], acc[240:241], 0 // initD: [128:143]
v_mfma_i32_32x32x16_i8 acc[144:159], acc[240:241], acc[240:241], 0 // initD: [144:159]
v_mfma_i32_32x32x16_i8 acc[160:175], acc[240:241], acc[240:241], 0 // initD: [160:175]
v_mfma_i32_32x32x16_i8 acc[176:191], acc[240:241], acc[240:241], 0 // initD: [176:191]
v_mfma_i32_32x32x16_i8 acc[192:207], acc[240:241], acc[240:241], 0 // initD: [192:207]
v_mfma_i32_32x32x16_i8 acc[208:223], acc[240:241], acc[240:241], 0 // initD: [208:223]
v_mfma_i32_32x32x16_i8 acc[224:239], acc[240:241], acc[240:241], 0 // initD: [224:239]
s_cmp_eq_u32 s[sgprLoopCounterL], 0                // K < DepthU? initC done, run tail only
s_cbranch_scc1 label_SkipToEnd                     // K < DepthU: jump to tail loop
s_cmp_le_u32 s[sgprLoopCounterL], 1                // LoopCounter LE 1?
s_cbranch_scc1 label_SubtilePreloopNoMT1           // skip MT1 prefetch on NLL path
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s59 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s72 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s73 offen offset:0 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s78 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s79 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s80 offen offset:0 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8192
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s81 offen offset:0 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 10240
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s82 offen offset:0 lds // grBaseId = 5, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12288
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s83 offen offset:0 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 14336
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s84 offen offset:0 lds // grBaseId = 7, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 8192
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s74 offen offset:0 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 10240
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s75 offen offset:0 lds // grBaseId = 5, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 12288
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s76 offen offset:0 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 14336
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s77 offen offset:0 lds // grBaseId = 7, i= 0
s_waitcnt vmcnt(16)                                // Wait GR (per-subIterK): A=8 B=8 SA=0 SB=0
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
ds_read_b128 v[100:103], v7 offset:4096            // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[104:107], v9 offset:4096            // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[108:111], v7 offset:6144            // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[112:115], v9 offset:6144            // SubtileB[3, 0] subIterK=0 read=1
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
ds_read_b128 v[52:55], v2 offset:8192              // SubtileA[4, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v4 offset:8192              // SubtileA[4, 0] subIterK=0 read=1
ds_read_b128 v[116:119], v7 offset:8192            // SubtileB[4, 0] subIterK=0 read=0
ds_read_b128 v[120:123], v9 offset:8192            // SubtileB[4, 0] subIterK=0 read=1
ds_read_b128 v[124:127], v7 offset:10240           // SubtileB[5, 0] subIterK=0 read=0
ds_read_b128 v[128:131], v9 offset:10240           // SubtileB[5, 0] subIterK=0 read=1
ds_read_b128 v[132:135], v7 offset:12288           // SubtileB[6, 0] subIterK=0 read=0
ds_read_b128 v[136:139], v9 offset:12288           // SubtileB[6, 0] subIterK=0 read=1
ds_read_b128 v[140:143], v7 offset:14336           // SubtileB[7, 0] subIterK=0 read=0
ds_read_b128 v[144:147], v9 offset:14336           // SubtileB[7, 0] subIterK=0 read=1
ds_read_b32 v17, v12 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
ds_read_b32 v18, v12 offset:256                    // scaleMXSA[group1,K=0]: load 4B from LDS
ds_read_b32 v19, v12 offset:512                    // scaleMXSA[group2,K=0]: load 4B from LDS
ds_read_b32 v148, v12 offset:768                   // scaleMXSA[group3,K=0]: load 4B from LDS
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v12, v12, v13
ds_read_b32 v149, v15 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
ds_read_b32 v150, v15 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
ds_read_b32 v151, v15 offset:512                   // scaleMXSB[group2,K=0]: load 4B from LDS
ds_read_b32 v152, v15 offset:768                   // scaleMXSB[group3,K=0]: load 4B from LDS
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v15, v15, v16
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[84:91], acc[0:3], v17, v149 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[92:99], acc[32:35], v17, v149 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
s_add_u32 s[sgprSrdA], s[sgprSrdA], 128            // A: advance SRD by 128 bytes
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[64:67], v[20:27], v[100:107], acc[64:67], v17, v150 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
/* Emit code to swap A GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[96:99], v[20:27], v[108:115], acc[96:99], v17, v150 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[84:91], acc[4:7], v17, v149 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=0] * B[0,K=0]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[92:99], acc[36:39], v17, v149 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=0] * B[1,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 2048
v_mfma_scale_f32_16x16x128_f8f6f4 acc[68:71], v[28:35], v[100:107], acc[68:71], v17, v150 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=0] * B[2,K=0]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s59 offen offset:0 lds // grBaseId = 1, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[100:103], v[28:35], v[108:115], acc[100:103], v17, v150 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=0] * B[3,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4096
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[84:91], acc[8:11], v18, v149 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,0] += A[2,K=0] * B[0,K=0]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s72 offen offset:0 lds // grBaseId = 2, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[92:99], acc[40:43], v18, v149 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,1] += A[2,K=0] * B[1,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 6144
v_mfma_scale_f32_16x16x128_f8f6f4 acc[72:75], v[36:43], v[100:107], acc[72:75], v18, v150 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,2] += A[2,K=0] * B[2,K=0]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s73 offen offset:0 lds // grBaseId = 3, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[104:107], v[36:43], v[108:115], acc[104:107], v18, v150 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,3] += A[2,K=0] * B[3,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 8192
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[84:91], acc[12:15], v18, v149 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,0] += A[3,K=0] * B[0,K=0]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s74 offen offset:0 lds // grBaseId = 4, i= 0
s_add_u32 s[sgprSrdB], s[sgprSrdB], 128            // B: advance SRD by 128 bytes
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[92:99], acc[44:47], v18, v149 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,1] += A[3,K=0] * B[1,K=0]
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[76:79], v[44:51], v[100:107], acc[76:79], v18, v150 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,2] += A[3,K=0] * B[2,K=0]
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[108:111], v[44:51], v[108:115], acc[108:111], v18, v150 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,3] += A[3,K=0] * B[3,K=0]
/* partition=1 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[128:131], v[20:27], v[116:123], acc[128:131], v17, v151 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,4] += A[0,K=0] * B[4,K=0]
ds_read_b128 v[60:63], v2 offset:10240             // SubtileA[5, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[160:163], v[20:27], v[124:131], acc[160:163], v17, v151 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,5] += A[0,K=0] * B[5,K=0]
ds_read_b128 v[64:67], v4 offset:10240             // SubtileA[5, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[192:195], v[20:27], v[132:139], acc[192:195], v17, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,6] += A[0,K=0] * B[6,K=0]
ds_read_b128 v[68:71], v2 offset:12288             // SubtileA[6, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[224:227], v[20:27], v[140:147], acc[224:227], v17, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,7] += A[0,K=0] * B[7,K=0]
ds_read_b128 v[72:75], v4 offset:12288             // SubtileA[6, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[132:135], v[28:35], v[116:123], acc[132:135], v17, v151 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,4] += A[1,K=0] * B[4,K=0]
ds_read_b128 v[76:79], v2 offset:14336             // SubtileA[7, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[164:167], v[28:35], v[124:131], acc[164:167], v17, v151 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,5] += A[1,K=0] * B[5,K=0]
ds_read_b128 v[80:83], v4 offset:14336             // SubtileA[7, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[196:199], v[28:35], v[132:139], acc[196:199], v17, v152 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,6] += A[1,K=0] * B[6,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[228:231], v[28:35], v[140:147], acc[228:231], v17, v152 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,7] += A[1,K=0] * B[7,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[136:139], v[36:43], v[116:123], acc[136:139], v18, v151 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,4] += A[2,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[168:171], v[36:43], v[124:131], acc[168:171], v18, v151 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,5] += A[2,K=0] * B[5,K=0]
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[200:203], v[36:43], v[132:139], acc[200:203], v18, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,6] += A[2,K=0] * B[6,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 10240
v_mfma_scale_f32_16x16x128_f8f6f4 acc[232:235], v[36:43], v[140:147], acc[232:235], v18, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,7] += A[2,K=0] * B[7,K=0]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s75 offen offset:0 lds // grBaseId = 5, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[140:143], v[44:51], v[116:123], acc[140:143], v18, v151 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,4] += A[3,K=0] * B[4,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 12288
v_mfma_scale_f32_16x16x128_f8f6f4 acc[172:175], v[44:51], v[124:131], acc[172:175], v18, v151 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,5] += A[3,K=0] * B[5,K=0]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s76 offen offset:0 lds // grBaseId = 6, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[204:207], v[44:51], v[132:139], acc[204:207], v18, v152 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,6] += A[3,K=0] * B[6,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 14336
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s77 offen offset:0 lds // grBaseId = 7, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s78 offen offset:0 lds // grBaseId = 1, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[236:239], v[44:51], v[140:147], acc[236:239], v18, v152 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,7] += A[3,K=0] * B[7,K=0]
/* partition=2 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[52:59], v[84:91], acc[16:19], v19, v149 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,0] += A[4,K=0] * B[0,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
v_mfma_scale_f32_16x16x128_f8f6f4 acc[48:51], v[52:59], v[92:99], acc[48:51], v19, v149 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,1] += A[4,K=0] * B[1,K=0]
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s79 offen offset:0 lds // grBaseId = 2, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[80:83], v[52:59], v[100:107], acc[80:83], v19, v150 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,2] += A[4,K=0] * B[2,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
v_mfma_scale_f32_16x16x128_f8f6f4 acc[112:115], v[52:59], v[108:115], acc[112:115], v19, v150 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,3] += A[4,K=0] * B[3,K=0]
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s80 offen offset:0 lds // grBaseId = 3, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[60:67], v[84:91], acc[20:23], v19, v149 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,0] += A[5,K=0] * B[0,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8192
v_mfma_scale_f32_16x16x128_f8f6f4 acc[52:55], v[60:67], v[92:99], acc[52:55], v19, v149 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,1] += A[5,K=0] * B[1,K=0]
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s81 offen offset:0 lds // grBaseId = 4, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[84:87], v[60:67], v[100:107], acc[84:87], v19, v150 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,2] += A[5,K=0] * B[2,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 10240
v_mfma_scale_f32_16x16x128_f8f6f4 acc[116:119], v[60:67], v[108:115], acc[116:119], v19, v150 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,3] += A[5,K=0] * B[3,K=0]
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s82 offen offset:0 lds // grBaseId = 5, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[68:75], v[84:91], acc[24:27], v148, v149 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,0] += A[6,K=0] * B[0,K=0]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12288
v_mfma_scale_f32_16x16x128_f8f6f4 acc[56:59], v[68:75], v[92:99], acc[56:59], v148, v149 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,1] += A[6,K=0] * B[1,K=0]
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s83 offen offset:0 lds // grBaseId = 6, i= 0
/* Scale SRD update: MXSA += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[88:91], v[68:75], v[100:107], acc[88:91], v148, v150 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,2] += A[6,K=0] * B[2,K=0]
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[120:123], v[68:75], v[108:115], acc[120:123], v148, v150 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,3] += A[6,K=0] * B[3,K=0]
s_sub_u32 s[sgprSrdMXSA+2], s[sgprSrdMXSA+2], 256  // shrink num_records in lock-step with base advance
/* Emit code to swap MXSA GR m0 offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[76:83], v[84:91], acc[28:31], v148, v149 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,0] += A[7,K=0] * B[0,K=0]
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[60:63], v[76:83], v[92:99], acc[60:63], v148, v149 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,1] += A[7,K=0] * B[1,K=0]
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[92:95], v[76:83], v[100:107], acc[92:95], v148, v150 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,2] += A[7,K=0] * B[2,K=0]
s_sub_u32 s[sgprSrdMXSB+2], s[sgprSrdMXSB+2], 256  // shrink num_records in lock-step with base advance
/* Emit code to swap MXSB GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[124:127], v[76:83], v[108:115], acc[124:127], v148, v150 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,3] += A[7,K=0] * B[3,K=0]
/* partition=3 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[144:147], v[52:59], v[116:123], acc[144:147], v19, v151 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,4] += A[4,K=0] * B[4,K=0]
s_waitcnt vmcnt(15)                                // Wait GR (per-subIterK): A=8 B=7 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v2, v2, v3
v_xor_b32 v4, v4, v5
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v7, v7, v8
v_xor_b32 v9, v9, v10
ds_read_b128 v[20:23], v2 offset:0                 // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[24:27], v4 offset:0                 // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[28:31], v2 offset:2048              // SubtileA[1, 0] subIterK=0 read=0
ds_read_b128 v[32:35], v4 offset:2048              // SubtileA[1, 0] subIterK=0 read=1
ds_read_b128 v[36:39], v2 offset:4096              // SubtileA[2, 0] subIterK=0 read=0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 14336
v_mfma_scale_f32_16x16x128_f8f6f4 acc[176:179], v[52:59], v[124:131], acc[176:179], v19, v151 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,5] += A[4,K=0] * B[5,K=0]
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s84 offen offset:0 lds // grBaseId = 7, i= 0
ds_read_b128 v[40:43], v4 offset:4096              // SubtileA[2, 0] subIterK=0 read=1
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[208:211], v[52:59], v[132:139], acc[208:211], v19, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,6] += A[4,K=0] * B[6,K=0]
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
ds_read_b128 v[44:47], v2 offset:6144              // SubtileA[3, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[240:243], v[52:59], v[140:147], acc[240:243], v19, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,7] += A[4,K=0] * B[7,K=0]
ds_read_b128 v[48:51], v4 offset:6144              // SubtileA[3, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[148:151], v[60:67], v[116:123], acc[148:151], v19, v151 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,4] += A[5,K=0] * B[4,K=0]
ds_read_b128 v[84:87], v7 offset:0                 // SubtileB[0, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[180:183], v[60:67], v[124:131], acc[180:183], v19, v151 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,5] += A[5,K=0] * B[5,K=0]
ds_read_b128 v[88:91], v9 offset:0                 // SubtileB[0, 0] subIterK=0 read=1
buffer_load_dwordx4 v11, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
v_mfma_scale_f32_16x16x128_f8f6f4 acc[212:215], v[60:67], v[132:139], acc[212:215], v19, v152 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,6] += A[5,K=0] * B[6,K=0]
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
ds_read_b128 v[92:95], v7 offset:2048              // SubtileB[1, 0] subIterK=0 read=0
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
v_mfma_scale_f32_16x16x128_f8f6f4 acc[244:247], v[60:67], v[140:147], acc[244:247], v19, v152 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,7] += A[5,K=0] * B[7,K=0]
ds_read_b128 v[96:99], v9 offset:2048              // SubtileB[1, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[152:155], v[68:75], v[116:123], acc[152:155], v148, v151 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,4] += A[6,K=0] * B[4,K=0]
ds_read_b128 v[100:103], v7 offset:4096            // SubtileB[2, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[184:187], v[68:75], v[124:131], acc[184:187], v148, v151 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,5] += A[6,K=0] * B[5,K=0]
ds_read_b128 v[104:107], v9 offset:4096            // SubtileB[2, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[216:219], v[68:75], v[132:139], acc[216:219], v148, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,6] += A[6,K=0] * B[6,K=0]
buffer_load_dwordx4 v14, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
ds_read_b128 v[108:111], v7 offset:6144            // SubtileB[3, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[248:251], v[68:75], v[140:147], acc[248:251], v148, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,7] += A[6,K=0] * B[7,K=0]
ds_read_b128 v[112:115], v9 offset:6144            // SubtileB[3, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[156:159], v[76:83], v[116:123], acc[156:159], v148, v151 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,4] += A[7,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[188:191], v[76:83], v[124:131], acc[188:191], v148, v151 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,5] += A[7,K=0] * B[5,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[220:223], v[76:83], v[132:139], acc[220:223], v148, v152 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,6] += A[7,K=0] * B[6,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[252:255], v[76:83], v[140:147], acc[252:255], v148, v152 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,7] += A[7,K=0] * B[7,K=0]
/* MAINLOOP_C0 end */
s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], 1 // dec counterL (copy 0)
s_cmp_eq_u32 s[sgprLoopCounterL], 2                // counterL == 2? (copy 0 exit)
s_cbranch_scc1 label_ExitC0                        // copy 0 exit → NGLL_C0
/* MAINLOOP_C1 start */
/* partition=0 subIterK=0 */
ds_read_b128 v[52:55], v2 offset:8192              // SubtileA[4, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v4 offset:8192              // SubtileA[4, 0] subIterK=0 read=1
ds_read_b128 v[116:119], v7 offset:8192            // SubtileB[4, 0] subIterK=0 read=0
ds_read_b128 v[120:123], v9 offset:8192            // SubtileB[4, 0] subIterK=0 read=1
ds_read_b128 v[124:127], v7 offset:10240           // SubtileB[5, 0] subIterK=0 read=0
ds_read_b128 v[128:131], v9 offset:10240           // SubtileB[5, 0] subIterK=0 read=1
ds_read_b128 v[132:135], v7 offset:12288           // SubtileB[6, 0] subIterK=0 read=0
ds_read_b128 v[136:139], v9 offset:12288           // SubtileB[6, 0] subIterK=0 read=1
ds_read_b128 v[140:143], v7 offset:14336           // SubtileB[7, 0] subIterK=0 read=0
ds_read_b128 v[144:147], v9 offset:14336           // SubtileB[7, 0] subIterK=0 read=1
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[84:91], acc[0:3], v17, v149 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[92:99], acc[32:35], v17, v149 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
s_add_u32 s[sgprSrdA], s[sgprSrdA], 128            // A: advance SRD by 128 bytes
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[64:67], v[20:27], v[100:107], acc[64:67], v17, v150 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
/* Emit code to swap A GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[96:99], v[20:27], v[108:115], acc[96:99], v17, v150 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[84:91], acc[4:7], v17, v149 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=1] * B[0,K=1]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[92:99], acc[36:39], v17, v149 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=1] * B[1,K=1]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 2048
v_mfma_scale_f32_16x16x128_f8f6f4 acc[68:71], v[28:35], v[100:107], acc[68:71], v17, v150 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=1] * B[2,K=1]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s59 offen offset:0 lds // grBaseId = 1, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[100:103], v[28:35], v[108:115], acc[100:103], v17, v150 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=1] * B[3,K=1]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4096
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[84:91], acc[8:11], v18, v149 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,0] += A[2,K=1] * B[0,K=1]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s72 offen offset:0 lds // grBaseId = 2, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[92:99], acc[40:43], v18, v149 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,1] += A[2,K=1] * B[1,K=1]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 6144
v_mfma_scale_f32_16x16x128_f8f6f4 acc[72:75], v[36:43], v[100:107], acc[72:75], v18, v150 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,2] += A[2,K=1] * B[2,K=1]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s73 offen offset:0 lds // grBaseId = 3, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[104:107], v[36:43], v[108:115], acc[104:107], v18, v150 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,3] += A[2,K=1] * B[3,K=1]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 8192
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[84:91], acc[12:15], v18, v149 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,0] += A[3,K=1] * B[0,K=1]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s74 offen offset:0 lds // grBaseId = 4, i= 0
s_add_u32 s[sgprSrdB], s[sgprSrdB], 128            // B: advance SRD by 128 bytes
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[92:99], acc[44:47], v18, v149 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,1] += A[3,K=1] * B[1,K=1]
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[76:79], v[44:51], v[100:107], acc[76:79], v18, v150 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,2] += A[3,K=1] * B[2,K=1]
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[108:111], v[44:51], v[108:115], acc[108:111], v18, v150 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,3] += A[3,K=1] * B[3,K=1]
/* partition=1 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[128:131], v[20:27], v[116:123], acc[128:131], v17, v151 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,4] += A[0,K=1] * B[4,K=1]
ds_read_b128 v[60:63], v2 offset:10240             // SubtileA[5, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[160:163], v[20:27], v[124:131], acc[160:163], v17, v151 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,5] += A[0,K=1] * B[5,K=1]
ds_read_b128 v[64:67], v4 offset:10240             // SubtileA[5, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[192:195], v[20:27], v[132:139], acc[192:195], v17, v152 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,6] += A[0,K=1] * B[6,K=1]
ds_read_b128 v[68:71], v2 offset:12288             // SubtileA[6, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[224:227], v[20:27], v[140:147], acc[224:227], v17, v152 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,7] += A[0,K=1] * B[7,K=1]
ds_read_b128 v[72:75], v4 offset:12288             // SubtileA[6, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[132:135], v[28:35], v[116:123], acc[132:135], v17, v151 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,4] += A[1,K=1] * B[4,K=1]
ds_read_b128 v[76:79], v2 offset:14336             // SubtileA[7, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[164:167], v[28:35], v[124:131], acc[164:167], v17, v151 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,5] += A[1,K=1] * B[5,K=1]
ds_read_b128 v[80:83], v4 offset:14336             // SubtileA[7, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[196:199], v[28:35], v[132:139], acc[196:199], v17, v152 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,6] += A[1,K=1] * B[6,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[228:231], v[28:35], v[140:147], acc[228:231], v17, v152 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,7] += A[1,K=1] * B[7,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[136:139], v[36:43], v[116:123], acc[136:139], v18, v151 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,4] += A[2,K=1] * B[4,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[168:171], v[36:43], v[124:131], acc[168:171], v18, v151 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,5] += A[2,K=1] * B[5,K=1]
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[200:203], v[36:43], v[132:139], acc[200:203], v18, v152 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,6] += A[2,K=1] * B[6,K=1]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 10240
v_mfma_scale_f32_16x16x128_f8f6f4 acc[232:235], v[36:43], v[140:147], acc[232:235], v18, v152 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,7] += A[2,K=1] * B[7,K=1]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s75 offen offset:0 lds // grBaseId = 5, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[140:143], v[44:51], v[116:123], acc[140:143], v18, v151 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,4] += A[3,K=1] * B[4,K=1]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 12288
v_mfma_scale_f32_16x16x128_f8f6f4 acc[172:175], v[44:51], v[124:131], acc[172:175], v18, v151 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,5] += A[3,K=1] * B[5,K=1]
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s76 offen offset:0 lds // grBaseId = 6, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[204:207], v[44:51], v[132:139], acc[204:207], v18, v152 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,6] += A[3,K=1] * B[6,K=1]
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 14336
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s77 offen offset:0 lds // grBaseId = 7, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s78 offen offset:0 lds // grBaseId = 1, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[236:239], v[44:51], v[140:147], acc[236:239], v18, v152 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,7] += A[3,K=1] * B[7,K=1]
/* partition=2 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[52:59], v[84:91], acc[16:19], v19, v149 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,0] += A[4,K=1] * B[0,K=1]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
v_mfma_scale_f32_16x16x128_f8f6f4 acc[48:51], v[52:59], v[92:99], acc[48:51], v19, v149 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,1] += A[4,K=1] * B[1,K=1]
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s79 offen offset:0 lds // grBaseId = 2, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[80:83], v[52:59], v[100:107], acc[80:83], v19, v150 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,2] += A[4,K=1] * B[2,K=1]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
v_mfma_scale_f32_16x16x128_f8f6f4 acc[112:115], v[52:59], v[108:115], acc[112:115], v19, v150 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,3] += A[4,K=1] * B[3,K=1]
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s80 offen offset:0 lds // grBaseId = 3, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[60:67], v[84:91], acc[20:23], v19, v149 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,0] += A[5,K=1] * B[0,K=1]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8192
v_mfma_scale_f32_16x16x128_f8f6f4 acc[52:55], v[60:67], v[92:99], acc[52:55], v19, v149 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,1] += A[5,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[84:87], v[60:67], v[100:107], acc[84:87], v19, v150 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,2] += A[5,K=1] * B[2,K=1]
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s81 offen offset:0 lds // grBaseId = 4, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[116:119], v[60:67], v[108:115], acc[116:119], v19, v150 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,3] += A[5,K=1] * B[3,K=1]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 10240
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[68:75], v[84:91], acc[24:27], v148, v149 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,0] += A[6,K=1] * B[0,K=1]
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s82 offen offset:0 lds // grBaseId = 5, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[56:59], v[68:75], v[92:99], acc[56:59], v148, v149 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,1] += A[6,K=1] * B[1,K=1]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12288
v_mfma_scale_f32_16x16x128_f8f6f4 acc[88:91], v[68:75], v[100:107], acc[88:91], v148, v150 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,2] += A[6,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[120:123], v[68:75], v[108:115], acc[120:123], v148, v150 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,3] += A[6,K=1] * B[3,K=1]
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s83 offen offset:0 lds // grBaseId = 6, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[76:83], v[84:91], acc[28:31], v148, v149 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,0] += A[7,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[60:63], v[76:83], v[92:99], acc[60:63], v148, v149 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,1] += A[7,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[92:95], v[76:83], v[100:107], acc[92:95], v148, v150 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,2] += A[7,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[124:127], v[76:83], v[108:115], acc[124:127], v148, v150 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,3] += A[7,K=1] * B[3,K=1]
/* partition=3 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[144:147], v[52:59], v[116:123], acc[144:147], v19, v151 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,4] += A[4,K=1] * B[4,K=1]
s_waitcnt vmcnt(15)                                // Wait GR (per-subIterK): A=8 B=7 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v2, v2, v3
v_xor_b32 v4, v4, v5
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v7, v7, v8
v_xor_b32 v9, v9, v10
ds_read_b128 v[20:23], v2 offset:0                 // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[24:27], v4 offset:0                 // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[28:31], v2 offset:2048              // SubtileA[1, 0] subIterK=0 read=0
ds_read_b128 v[32:35], v4 offset:2048              // SubtileA[1, 0] subIterK=0 read=1
ds_read_b128 v[36:39], v2 offset:4096              // SubtileA[2, 0] subIterK=0 read=0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 14336
v_mfma_scale_f32_16x16x128_f8f6f4 acc[176:179], v[52:59], v[124:131], acc[176:179], v19, v151 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,5] += A[4,K=1] * B[5,K=1]
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s84 offen offset:0 lds // grBaseId = 7, i= 0
ds_read_b128 v[40:43], v4 offset:4096              // SubtileA[2, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[208:211], v[52:59], v[132:139], acc[208:211], v19, v152 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,6] += A[4,K=1] * B[6,K=1]
ds_read_b128 v[44:47], v2 offset:6144              // SubtileA[3, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[240:243], v[52:59], v[140:147], acc[240:243], v19, v152 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,7] += A[4,K=1] * B[7,K=1]
ds_read_b128 v[48:51], v4 offset:6144              // SubtileA[3, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[148:151], v[60:67], v[116:123], acc[148:151], v19, v151 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,4] += A[5,K=1] * B[4,K=1]
ds_read_b128 v[84:87], v7 offset:0                 // SubtileB[0, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[180:183], v[60:67], v[124:131], acc[180:183], v19, v151 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,5] += A[5,K=1] * B[5,K=1]
ds_read_b128 v[88:91], v9 offset:0                 // SubtileB[0, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[212:215], v[60:67], v[132:139], acc[212:215], v19, v152 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,6] += A[5,K=1] * B[6,K=1]
ds_read_b128 v[92:95], v7 offset:2048              // SubtileB[1, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[244:247], v[60:67], v[140:147], acc[244:247], v19, v152 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,7] += A[5,K=1] * B[7,K=1]
ds_read_b128 v[96:99], v9 offset:2048              // SubtileB[1, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[152:155], v[68:75], v[116:123], acc[152:155], v148, v151 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,4] += A[6,K=1] * B[4,K=1]
ds_read_b128 v[100:103], v7 offset:4096            // SubtileB[2, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[184:187], v[68:75], v[124:131], acc[184:187], v148, v151 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,5] += A[6,K=1] * B[5,K=1]
ds_read_b128 v[104:107], v9 offset:4096            // SubtileB[2, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[216:219], v[68:75], v[132:139], acc[216:219], v148, v152 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,6] += A[6,K=1] * B[6,K=1]
ds_read_b128 v[108:111], v7 offset:6144            // SubtileB[3, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[248:251], v[68:75], v[140:147], acc[248:251], v148, v152 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,7] += A[6,K=1] * B[7,K=1]
ds_read_b128 v[112:115], v9 offset:6144            // SubtileB[3, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[156:159], v[76:83], v[116:123], acc[156:159], v148, v151 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,4] += A[7,K=1] * B[4,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[188:191], v[76:83], v[124:131], acc[188:191], v148, v151 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,5] += A[7,K=1] * B[5,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[220:223], v[76:83], v[132:139], acc[220:223], v148, v152 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,6] += A[7,K=1] * B[6,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[252:255], v[76:83], v[140:147], acc[252:255], v148, v152 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,7] += A[7,K=1] * B[7,K=1]
/* MAINLOOP_C1 end */
s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], 1 // dec counterL (copy 1)
s_cmp_eq_u32 s[sgprLoopCounterL], 2                // counterL == 2? (copy 1 exit)
s_cbranch_scc0 label_LoopBeginL                    // restart mainloop
label_SkipMainloop:
label_SkipToNGLL:
/* NGLL_C1 */
/* NGLL_C1 start */
/* partition=0 subIterK=0 */
ds_read_b128 v[52:55], v2 offset:8192              // SubtileA[4, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v4 offset:8192              // SubtileA[4, 0] subIterK=0 read=1
ds_read_b128 v[116:119], v7 offset:8192            // SubtileB[4, 0] subIterK=0 read=0
ds_read_b128 v[120:123], v9 offset:8192            // SubtileB[4, 0] subIterK=0 read=1
ds_read_b128 v[124:127], v7 offset:10240           // SubtileB[5, 0] subIterK=0 read=0
ds_read_b128 v[128:131], v9 offset:10240           // SubtileB[5, 0] subIterK=0 read=1
ds_read_b128 v[132:135], v7 offset:12288           // SubtileB[6, 0] subIterK=0 read=0
ds_read_b128 v[136:139], v9 offset:12288           // SubtileB[6, 0] subIterK=0 read=1
ds_read_b128 v[140:143], v7 offset:14336           // SubtileB[7, 0] subIterK=0 read=0
ds_read_b128 v[144:147], v9 offset:14336           // SubtileB[7, 0] subIterK=0 read=1
ds_read_b32 v17, v12 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
ds_read_b32 v18, v12 offset:256                    // scaleMXSA[group1,K=0]: load 4B from LDS
ds_read_b32 v19, v12 offset:512                    // scaleMXSA[group2,K=0]: load 4B from LDS
ds_read_b32 v148, v12 offset:768                   // scaleMXSA[group3,K=0]: load 4B from LDS
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v12, v12, v13
ds_read_b32 v149, v15 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
ds_read_b32 v150, v15 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
ds_read_b32 v151, v15 offset:512                   // scaleMXSB[group2,K=0]: load 4B from LDS
ds_read_b32 v152, v15 offset:768                   // scaleMXSB[group3,K=0]: load 4B from LDS
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v15, v15, v16
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[84:91], acc[0:3], v17, v149 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[92:99], acc[32:35], v17, v149 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
s_add_u32 s[sgprSrdA], s[sgprSrdA], 128            // A: advance SRD by 128 bytes
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[64:67], v[20:27], v[100:107], acc[64:67], v17, v150 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
/* Emit code to swap A GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[96:99], v[20:27], v[108:115], acc[96:99], v17, v150 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 128            // B: advance SRD by 128 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[84:91], acc[4:7], v17, v149 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=0] * B[0,K=0]
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[92:99], acc[36:39], v17, v149 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[68:71], v[28:35], v[100:107], acc[68:71], v17, v150 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[100:103], v[28:35], v[108:115], acc[100:103], v17, v150 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[84:91], acc[8:11], v18, v149 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,0] += A[2,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[92:99], acc[40:43], v18, v149 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,1] += A[2,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[72:75], v[36:43], v[100:107], acc[72:75], v18, v150 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,2] += A[2,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[104:107], v[36:43], v[108:115], acc[104:107], v18, v150 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,3] += A[2,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[84:91], acc[12:15], v18, v149 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,0] += A[3,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[92:99], acc[44:47], v18, v149 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,1] += A[3,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[76:79], v[44:51], v[100:107], acc[76:79], v18, v150 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,2] += A[3,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[108:111], v[44:51], v[108:115], acc[108:111], v18, v150 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,3] += A[3,K=0] * B[3,K=0]
/* partition=1 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[128:131], v[20:27], v[116:123], acc[128:131], v17, v151 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,4] += A[0,K=0] * B[4,K=0]
ds_read_b128 v[60:63], v2 offset:10240             // SubtileA[5, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[160:163], v[20:27], v[124:131], acc[160:163], v17, v151 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,5] += A[0,K=0] * B[5,K=0]
ds_read_b128 v[64:67], v4 offset:10240             // SubtileA[5, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[192:195], v[20:27], v[132:139], acc[192:195], v17, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,6] += A[0,K=0] * B[6,K=0]
ds_read_b128 v[68:71], v2 offset:12288             // SubtileA[6, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[224:227], v[20:27], v[140:147], acc[224:227], v17, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,7] += A[0,K=0] * B[7,K=0]
ds_read_b128 v[72:75], v4 offset:12288             // SubtileA[6, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[132:135], v[28:35], v[116:123], acc[132:135], v17, v151 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,4] += A[1,K=0] * B[4,K=0]
ds_read_b128 v[76:79], v2 offset:14336             // SubtileA[7, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[164:167], v[28:35], v[124:131], acc[164:167], v17, v151 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,5] += A[1,K=0] * B[5,K=0]
ds_read_b128 v[80:83], v4 offset:14336             // SubtileA[7, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[196:199], v[28:35], v[132:139], acc[196:199], v17, v152 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,6] += A[1,K=0] * B[6,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[228:231], v[28:35], v[140:147], acc[228:231], v17, v152 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,7] += A[1,K=0] * B[7,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[136:139], v[36:43], v[116:123], acc[136:139], v18, v151 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,4] += A[2,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[168:171], v[36:43], v[124:131], acc[168:171], v18, v151 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,5] += A[2,K=0] * B[5,K=0]
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[200:203], v[36:43], v[132:139], acc[200:203], v18, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,6] += A[2,K=0] * B[6,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[232:235], v[36:43], v[140:147], acc[232:235], v18, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,7] += A[2,K=0] * B[7,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[140:143], v[44:51], v[116:123], acc[140:143], v18, v151 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,4] += A[3,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[172:175], v[44:51], v[124:131], acc[172:175], v18, v151 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,5] += A[3,K=0] * B[5,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[204:207], v[44:51], v[132:139], acc[204:207], v18, v152 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,6] += A[3,K=0] * B[6,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[236:239], v[44:51], v[140:147], acc[236:239], v18, v152 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,7] += A[3,K=0] * B[7,K=0]
/* partition=2 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[52:59], v[84:91], acc[16:19], v19, v149 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,0] += A[4,K=0] * B[0,K=0]
/* Scale SRD update: MXSA += 256 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256      // MXSA: advance SRD by 256 bytes
v_mfma_scale_f32_16x16x128_f8f6f4 acc[48:51], v[52:59], v[92:99], acc[48:51], v19, v149 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,1] += A[4,K=0] * B[1,K=0]
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
s_sub_u32 s[sgprSrdMXSA+2], s[sgprSrdMXSA+2], 256  // shrink num_records in lock-step with base advance
v_mfma_scale_f32_16x16x128_f8f6f4 acc[80:83], v[52:59], v[100:107], acc[80:83], v19, v150 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,2] += A[4,K=0] * B[2,K=0]
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[112:115], v[52:59], v[108:115], acc[112:115], v19, v150 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,3] += A[4,K=0] * B[3,K=0]
/* Scale SRD update: MXSB += 256 */
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[60:67], v[84:91], acc[20:23], v19, v149 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,0] += A[5,K=0] * B[0,K=0]
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
s_sub_u32 s[sgprSrdMXSB+2], s[sgprSrdMXSB+2], 256  // shrink num_records in lock-step with base advance
v_mfma_scale_f32_16x16x128_f8f6f4 acc[52:55], v[60:67], v[92:99], acc[52:55], v19, v149 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,1] += A[5,K=0] * B[1,K=0]
/* Emit code to swap MXSB GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[84:87], v[60:67], v[100:107], acc[84:87], v19, v150 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,2] += A[5,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[116:119], v[60:67], v[108:115], acc[116:119], v19, v150 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,3] += A[5,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[68:75], v[84:91], acc[24:27], v148, v149 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,0] += A[6,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[56:59], v[68:75], v[92:99], acc[56:59], v148, v149 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,1] += A[6,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[88:91], v[68:75], v[100:107], acc[88:91], v148, v150 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,2] += A[6,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[120:123], v[68:75], v[108:115], acc[120:123], v148, v150 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,3] += A[6,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[76:83], v[84:91], acc[28:31], v148, v149 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,0] += A[7,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[60:63], v[76:83], v[92:99], acc[60:63], v148, v149 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,1] += A[7,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[92:95], v[76:83], v[100:107], acc[92:95], v148, v150 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,2] += A[7,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[124:127], v[76:83], v[108:115], acc[124:127], v148, v150 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,3] += A[7,K=0] * B[3,K=0]
/* partition=3 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[144:147], v[52:59], v[116:123], acc[144:147], v19, v151 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,4] += A[4,K=0] * B[4,K=0]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v2, v2, v3
v_xor_b32 v4, v4, v5
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v7, v7, v8
v_xor_b32 v9, v9, v10
ds_read_b128 v[20:23], v2 offset:0                 // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[24:27], v4 offset:0                 // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[28:31], v2 offset:2048              // SubtileA[1, 0] subIterK=0 read=0
ds_read_b128 v[32:35], v4 offset:2048              // SubtileA[1, 0] subIterK=0 read=1
ds_read_b128 v[36:39], v2 offset:4096              // SubtileA[2, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[176:179], v[52:59], v[124:131], acc[176:179], v19, v151 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,5] += A[4,K=0] * B[5,K=0]
ds_read_b128 v[40:43], v4 offset:4096              // SubtileA[2, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[208:211], v[52:59], v[132:139], acc[208:211], v19, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,6] += A[4,K=0] * B[6,K=0]
ds_read_b128 v[44:47], v2 offset:6144              // SubtileA[3, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[240:243], v[52:59], v[140:147], acc[240:243], v19, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,7] += A[4,K=0] * B[7,K=0]
ds_read_b128 v[48:51], v4 offset:6144              // SubtileA[3, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[148:151], v[60:67], v[116:123], acc[148:151], v19, v151 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,4] += A[5,K=0] * B[4,K=0]
ds_read_b128 v[84:87], v7 offset:0                 // SubtileB[0, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[180:183], v[60:67], v[124:131], acc[180:183], v19, v151 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,5] += A[5,K=0] * B[5,K=0]
ds_read_b128 v[88:91], v9 offset:0                 // SubtileB[0, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[212:215], v[60:67], v[132:139], acc[212:215], v19, v152 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,6] += A[5,K=0] * B[6,K=0]
ds_read_b128 v[92:95], v7 offset:2048              // SubtileB[1, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[244:247], v[60:67], v[140:147], acc[244:247], v19, v152 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,7] += A[5,K=0] * B[7,K=0]
ds_read_b128 v[96:99], v9 offset:2048              // SubtileB[1, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[152:155], v[68:75], v[116:123], acc[152:155], v148, v151 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,4] += A[6,K=0] * B[4,K=0]
ds_read_b128 v[100:103], v7 offset:4096            // SubtileB[2, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[184:187], v[68:75], v[124:131], acc[184:187], v148, v151 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,5] += A[6,K=0] * B[5,K=0]
ds_read_b128 v[104:107], v9 offset:4096            // SubtileB[2, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[216:219], v[68:75], v[132:139], acc[216:219], v148, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,6] += A[6,K=0] * B[6,K=0]
ds_read_b128 v[108:111], v7 offset:6144            // SubtileB[3, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[248:251], v[68:75], v[140:147], acc[248:251], v148, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,7] += A[6,K=0] * B[7,K=0]
ds_read_b128 v[112:115], v9 offset:6144            // SubtileB[3, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[156:159], v[76:83], v[116:123], acc[156:159], v148, v151 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,4] += A[7,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[188:191], v[76:83], v[124:131], acc[188:191], v148, v151 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,5] += A[7,K=0] * B[5,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[220:223], v[76:83], v[132:139], acc[220:223], v148, v152 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,6] += A[7,K=0] * B[6,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[252:255], v[76:83], v[140:147], acc[252:255], v148, v152 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,7] += A[7,K=0] * B[7,K=0]
/* NGLL_C1 end */
/* NLL_C1 */
/* NLL_C1 start */
/* partition=0 subIterK=0 */
ds_read_b128 v[52:55], v2 offset:8192              // SubtileA[4, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v4 offset:8192              // SubtileA[4, 0] subIterK=0 read=1
ds_read_b128 v[116:119], v7 offset:8192            // SubtileB[4, 0] subIterK=0 read=0
ds_read_b128 v[120:123], v9 offset:8192            // SubtileB[4, 0] subIterK=0 read=1
ds_read_b128 v[124:127], v7 offset:10240           // SubtileB[5, 0] subIterK=0 read=0
ds_read_b128 v[128:131], v9 offset:10240           // SubtileB[5, 0] subIterK=0 read=1
ds_read_b128 v[132:135], v7 offset:12288           // SubtileB[6, 0] subIterK=0 read=0
ds_read_b128 v[136:139], v9 offset:12288           // SubtileB[6, 0] subIterK=0 read=1
ds_read_b128 v[140:143], v7 offset:14336           // SubtileB[7, 0] subIterK=0 read=0
ds_read_b128 v[144:147], v9 offset:14336           // SubtileB[7, 0] subIterK=0 read=1
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[84:91], acc[0:3], v17, v149 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[92:99], acc[32:35], v17, v149 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[64:67], v[20:27], v[100:107], acc[64:67], v17, v150 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[96:99], v[20:27], v[108:115], acc[96:99], v17, v150 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[84:91], acc[4:7], v17, v149 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[92:99], acc[36:39], v17, v149 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[68:71], v[28:35], v[100:107], acc[68:71], v17, v150 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[100:103], v[28:35], v[108:115], acc[100:103], v17, v150 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[84:91], acc[8:11], v18, v149 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,0] += A[2,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[92:99], acc[40:43], v18, v149 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,1] += A[2,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[72:75], v[36:43], v[100:107], acc[72:75], v18, v150 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,2] += A[2,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[104:107], v[36:43], v[108:115], acc[104:107], v18, v150 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,3] += A[2,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[84:91], acc[12:15], v18, v149 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,0] += A[3,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[92:99], acc[44:47], v18, v149 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,1] += A[3,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[76:79], v[44:51], v[100:107], acc[76:79], v18, v150 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,2] += A[3,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[108:111], v[44:51], v[108:115], acc[108:111], v18, v150 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,3] += A[3,K=1] * B[3,K=1]
/* partition=1 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[128:131], v[20:27], v[116:123], acc[128:131], v17, v151 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,4] += A[0,K=1] * B[4,K=1]
ds_read_b128 v[60:63], v2 offset:10240             // SubtileA[5, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[160:163], v[20:27], v[124:131], acc[160:163], v17, v151 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,5] += A[0,K=1] * B[5,K=1]
ds_read_b128 v[64:67], v4 offset:10240             // SubtileA[5, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[192:195], v[20:27], v[132:139], acc[192:195], v17, v152 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,6] += A[0,K=1] * B[6,K=1]
ds_read_b128 v[68:71], v2 offset:12288             // SubtileA[6, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[224:227], v[20:27], v[140:147], acc[224:227], v17, v152 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,7] += A[0,K=1] * B[7,K=1]
ds_read_b128 v[72:75], v4 offset:12288             // SubtileA[6, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[132:135], v[28:35], v[116:123], acc[132:135], v17, v151 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,4] += A[1,K=1] * B[4,K=1]
ds_read_b128 v[76:79], v2 offset:14336             // SubtileA[7, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[164:167], v[28:35], v[124:131], acc[164:167], v17, v151 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,5] += A[1,K=1] * B[5,K=1]
ds_read_b128 v[80:83], v4 offset:14336             // SubtileA[7, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[196:199], v[28:35], v[132:139], acc[196:199], v17, v152 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,6] += A[1,K=1] * B[6,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[228:231], v[28:35], v[140:147], acc[228:231], v17, v152 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,7] += A[1,K=1] * B[7,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[136:139], v[36:43], v[116:123], acc[136:139], v18, v151 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,4] += A[2,K=1] * B[4,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[168:171], v[36:43], v[124:131], acc[168:171], v18, v151 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,5] += A[2,K=1] * B[5,K=1]
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[200:203], v[36:43], v[132:139], acc[200:203], v18, v152 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,6] += A[2,K=1] * B[6,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[232:235], v[36:43], v[140:147], acc[232:235], v18, v152 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,7] += A[2,K=1] * B[7,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[140:143], v[44:51], v[116:123], acc[140:143], v18, v151 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,4] += A[3,K=1] * B[4,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[172:175], v[44:51], v[124:131], acc[172:175], v18, v151 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,5] += A[3,K=1] * B[5,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[204:207], v[44:51], v[132:139], acc[204:207], v18, v152 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,6] += A[3,K=1] * B[6,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[236:239], v[44:51], v[140:147], acc[236:239], v18, v152 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,7] += A[3,K=1] * B[7,K=1]
/* partition=2 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[52:59], v[84:91], acc[16:19], v19, v149 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,0] += A[4,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[48:51], v[52:59], v[92:99], acc[48:51], v19, v149 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,1] += A[4,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[80:83], v[52:59], v[100:107], acc[80:83], v19, v150 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,2] += A[4,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[112:115], v[52:59], v[108:115], acc[112:115], v19, v150 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,3] += A[4,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[60:67], v[84:91], acc[20:23], v19, v149 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,0] += A[5,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[52:55], v[60:67], v[92:99], acc[52:55], v19, v149 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,1] += A[5,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[84:87], v[60:67], v[100:107], acc[84:87], v19, v150 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,2] += A[5,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[116:119], v[60:67], v[108:115], acc[116:119], v19, v150 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,3] += A[5,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[68:75], v[84:91], acc[24:27], v148, v149 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,0] += A[6,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[56:59], v[68:75], v[92:99], acc[56:59], v148, v149 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,1] += A[6,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[88:91], v[68:75], v[100:107], acc[88:91], v148, v150 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,2] += A[6,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[120:123], v[68:75], v[108:115], acc[120:123], v148, v150 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,3] += A[6,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[76:83], v[84:91], acc[28:31], v148, v149 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,0] += A[7,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[60:63], v[76:83], v[92:99], acc[60:63], v148, v149 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,1] += A[7,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[92:95], v[76:83], v[100:107], acc[92:95], v148, v150 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,2] += A[7,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[124:127], v[76:83], v[108:115], acc[124:127], v148, v150 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,3] += A[7,K=1] * B[3,K=1]
/* partition=3 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[144:147], v[52:59], v[116:123], acc[144:147], v19, v151 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,4] += A[4,K=1] * B[4,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[176:179], v[52:59], v[124:131], acc[176:179], v19, v151 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,5] += A[4,K=1] * B[5,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[208:211], v[52:59], v[132:139], acc[208:211], v19, v152 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,6] += A[4,K=1] * B[6,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[240:243], v[52:59], v[140:147], acc[240:243], v19, v152 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,7] += A[4,K=1] * B[7,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[148:151], v[60:67], v[116:123], acc[148:151], v19, v151 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,4] += A[5,K=1] * B[4,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[180:183], v[60:67], v[124:131], acc[180:183], v19, v151 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,5] += A[5,K=1] * B[5,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[212:215], v[60:67], v[132:139], acc[212:215], v19, v152 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,6] += A[5,K=1] * B[6,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[244:247], v[60:67], v[140:147], acc[244:247], v19, v152 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,7] += A[5,K=1] * B[7,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[152:155], v[68:75], v[116:123], acc[152:155], v148, v151 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,4] += A[6,K=1] * B[4,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[184:187], v[68:75], v[124:131], acc[184:187], v148, v151 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,5] += A[6,K=1] * B[5,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[216:219], v[68:75], v[132:139], acc[216:219], v148, v152 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,6] += A[6,K=1] * B[6,K=1]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[248:251], v[68:75], v[140:147], acc[248:251], v148, v152 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,7] += A[6,K=1] * B[7,K=1]
s_barrier                                          // Barrier
s_cmp_eq_u32 s[sgprPersistentPrefetchState], 0     // Reserve next static assignment once
s_cmov_b32 s[sgprPersistentPrefetchState], 0x80000000 // Reserved; no data issued yet
s_cmp_ge_u32 s[sgprNextTile], s[sgprTotalTiles]    // No next persistent iteration
s_cbranch_scc1 label_PersistentSkipSubtilePrefetch
s_bitcmp1_b32 s[sgprPersistentPrefetchState], 0    // Next assignment data already issued?
s_cbranch_scc1 label_PersistentSkipSubtilePrefetch // Do not prefetch a reservation twice
v_mov_b32 v153, s[sgprWorkGroup0]                  // checkpoint WorkGroup0 for PAP restore
v_mov_b32 v154, s[sgprWorkGroup1]                  // checkpoint WorkGroup1 for PAP restore
v_mov_b32 v155, s[sgprWorkGroup2]                  // checkpoint WorkGroup2 for PAP restore
s_mov_b32 s86, s[sgprNextTile]                     // Assigned output tile
/* Map persistent tile index to wg0/1/2 */
s_mul_i32 s87, s[sgprNumWorkGroups0], s[sgprNumWorkGroups1] // Total tiles
v_cvt_f32_u32 v156, s87                            // TileID // nWG0*nWG1
v_rcp_iflag_f32 v156, v156                         // TileID // nWG0*nWG1
v_mov_b32 v157, 0x4f7ffffe                         // 2^32 - 512
v_mul_f32 v156, v157, v156                         // 2^32 / divisor
v_cvt_u32_f32 v156, v156                           // TileID // nWG0*nWG1
v_mul_lo_u32 v157, v156, s87                       // refine 2^32 / divisor
v_sub_u32 v157, 0, v157                            // refine 2^32 / divisor
v_mul_hi_u32 v157, v156, v157                      // refine 2^32 / divisor
v_add_u32 v156, v156, v157                         // refine 2^32 / divisor
v_mul_hi_u32 v156, s86, v156                       // TileID // nWG0*nWG1
v_mul_lo_u32 v157, v156, s87                       // TileID // nWG0*nWG1
v_sub_u32 v157, s86, v157                          // TileID // nWG0*nWG1
v_cmpx_ge_u32 exec, v157, s87                      // remainder >= divisor?
v_add_u32 v156, 1, v156                            // quotient + 1
v_sub_u32 v157, v157, s87                          // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v157, s87                      // remainder >= divisor?
v_add_u32 v156, 1, v156                            // quotient + 1
v_sub_u32 v157, v157, s87                          // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s[sgprWorkGroup2], v156        // quotient
v_readfirstlane_b32 s88, v157                      // remainder
v_cvt_f32_u32 v156, s[sgprNumWorkGroups0]          // TileID // nWG0
v_rcp_iflag_f32 v156, v156                         // TileID // nWG0
v_mov_b32 v157, 0x4f7ffffe                         // 2^32 - 512
v_mul_f32 v156, v157, v156                         // 2^32 / divisor
v_cvt_u32_f32 v156, v156                           // TileID // nWG0
v_mul_lo_u32 v157, v156, s[sgprNumWorkGroups0]     // refine 2^32 / divisor
v_sub_u32 v157, 0, v157                            // refine 2^32 / divisor
v_mul_hi_u32 v157, v156, v157                      // refine 2^32 / divisor
v_add_u32 v156, v156, v157                         // refine 2^32 / divisor
v_mul_hi_u32 v156, s88, v156                       // TileID // nWG0
v_mul_lo_u32 v157, v156, s[sgprNumWorkGroups0]     // TileID // nWG0
v_sub_u32 v157, s88, v157                          // TileID // nWG0
v_cmpx_ge_u32 exec, v157, s[sgprNumWorkGroups0]    // remainder >= divisor?
v_add_u32 v156, 1, v156                            // quotient + 1
v_sub_u32 v157, v157, s[sgprNumWorkGroups0]        // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v157, s[sgprNumWorkGroups0]    // remainder >= divisor?
v_add_u32 v156, 1, v156                            // quotient + 1
v_sub_u32 v157, v157, s[sgprNumWorkGroups0]        // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s[sgprWorkGroup1], v156        // quotient
v_readfirstlane_b32 s[sgprWorkGroup0], v157        // remainder

/* WGM Calculation */
s_mov_b32 s85, s[sgprWGM]                          // Restore WGM
s_sext_i32_i16 s85, s85                            // Restore WGM
s_cmp_gt_i32 s85, 1                                // WGM > 1 ?
s_cbranch_scc1 label_WGMPositive_1                 // branch if WGM > 1
s_cmp_ge_i32 s85, 0                                // WGM >= 0 ?
s_cbranch_scc1 label_WGM_1                         // branch if WGM >= 0
s_abs_i32 s85, s85                                 // abs(WGM)
v_cvt_f64_u32 v[156:157], s85                      // s88 = s[sgprWorkGroup0] / s85
v_rcp_f64 v[156:157], v[156:157]                   // s88 = s[sgprWorkGroup0] / s85
v_cvt_f64_u32 v[158:159], s[sgprWorkGroup0]        // s88 = s[sgprWorkGroup0] / s85
v_mul_f64 v[156:157], v[156:157], v[158:159]       // s88 = s[sgprWorkGroup0] / s85
v_cvt_u32_f64 v156, v[156:157]                     // s88 = s[sgprWorkGroup0] / s85
v_mul_lo_u32 v157, v156, s85                       // s88 = s[sgprWorkGroup0] / s85
v_sub_u32 v158, s[sgprWorkGroup0], v157            // s88 = s[sgprWorkGroup0] / s85
v_cmpx_ge_u32 exec, v158, s85                      // s88 = s[sgprWorkGroup0] / s85
v_add_u32 v156, v156, 1                            // s88 = s[sgprWorkGroup0] / s85
s_mov_b64 exec, -1                                 // Reset exec
s_nop 1 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s88, v156                      // quotient
s_mul_i32 s89, s88, s85                            // quotient * non-magic divisor
s_sub_u32 s89, s[sgprWorkGroup0], s89              // WorkGroup0=remainder
s_mul_i32 s89, s89, s[sgprNumWorkGroups1]          // (wg1 % WGM)*NumWorkGroups1
s_add_u32 s89, s89, s[sgprWorkGroup1]              // wgSerial = wg0 + (wg1 % WGM)*NumWorkGroups1
v_cvt_f64_u32 v[156:157], s85                      // s86 = s[sgprNumWorkGroups0] / s85
v_rcp_f64 v[156:157], v[156:157]                   // s86 = s[sgprNumWorkGroups0] / s85
v_cvt_f64_u32 v[158:159], s[sgprNumWorkGroups0]    // s86 = s[sgprNumWorkGroups0] / s85
v_mul_f64 v[156:157], v[156:157], v[158:159]       // s86 = s[sgprNumWorkGroups0] / s85
v_cvt_u32_f64 v156, v[156:157]                     // s86 = s[sgprNumWorkGroups0] / s85
v_mul_lo_u32 v157, v156, s85                       // s86 = s[sgprNumWorkGroups0] / s85
v_sub_u32 v158, s[sgprNumWorkGroups0], v157        // s86 = s[sgprNumWorkGroups0] / s85
v_cmpx_ge_u32 exec, v158, s85                      // s86 = s[sgprNumWorkGroups0] / s85
v_add_u32 v156, v156, 1                            // s86 = s[sgprNumWorkGroups0] / s85
s_mov_b64 exec, -1                                 // Reset exec
s_nop 1 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s86, v156                      // quotient
s_mul_i32 s87, s85, s86                            // quotient * non-magic divisor
s_sub_u32 s87, s[sgprNumWorkGroups0], s87          // NumWorkGroups0=remainder
s_cmp_eq_u32 s87, 0                                // remainder == 0 ?
s_cmov_b32 s87, s85                                // remainder = WGM if remainder == 0
s_cmp_ge_u32 s88, s86                              // blockId >= numFullBlocks ?
s_cselect_b32 s86, s87, s85
v_cvt_f64_u32 v[156:157], s86                      // s[sgprWorkGroup1] = s89 / s86
v_rcp_f64 v[156:157], v[156:157]                   // s[sgprWorkGroup1] = s89 / s86
v_cvt_f64_u32 v[158:159], s89                      // s[sgprWorkGroup1] = s89 / s86
v_mul_f64 v[156:157], v[156:157], v[158:159]       // s[sgprWorkGroup1] = s89 / s86
v_cvt_u32_f64 v156, v[156:157]                     // s[sgprWorkGroup1] = s89 / s86
v_mul_lo_u32 v157, v156, s86                       // s[sgprWorkGroup1] = s89 / s86
v_sub_u32 v158, s89, v157                          // s[sgprWorkGroup1] = s89 / s86
v_cmpx_ge_u32 exec, v158, s86                      // s[sgprWorkGroup1] = s89 / s86
v_add_u32 v156, v156, 1                            // s[sgprWorkGroup1] = s89 / s86
s_mov_b64 exec, -1                                 // Reset exec
v_mul_lo_u32 v157, v156, s86                       // s[sgprWorkGroup1] = s89 / s86
v_sub_u32 v158, s89, v157                          // s[sgprWorkGroup1] = s89 / s86
v_readfirstlane_b32 s[sgprWorkGroup1], v156        // quotient
v_readfirstlane_b32 s[sgprWorkGroup0], v158        // remainder
s_mul_i32 s[sgprWorkGroup0], s[sgprWorkGroup1], s86 // quotient * non-magic divisor
s_sub_u32 s[sgprWorkGroup0], s89, s[sgprWorkGroup0] // WorkGroup0=remainder
s_mul_i32 s88, s88, s85                            // blockId * WGM
s_add_u32 s[sgprWorkGroup0], s[sgprWorkGroup0], s88 // wg1 += blockId * WGM
s_branch label_WGM_1
label_WGMPositive_1:
s_mov_b32 s85, s85                                 // WGM
v_cvt_f64_u32 v[156:157], s85                      // s88 = s[sgprWorkGroup1] / s85
v_rcp_f64 v[156:157], v[156:157]                   // s88 = s[sgprWorkGroup1] / s85
v_cvt_f64_u32 v[158:159], s[sgprWorkGroup1]        // s88 = s[sgprWorkGroup1] / s85
v_mul_f64 v[156:157], v[156:157], v[158:159]       // s88 = s[sgprWorkGroup1] / s85
v_cvt_u32_f64 v156, v[156:157]                     // s88 = s[sgprWorkGroup1] / s85
v_mul_lo_u32 v157, v156, s85                       // s88 = s[sgprWorkGroup1] / s85
v_sub_u32 v158, s[sgprWorkGroup1], v157            // s88 = s[sgprWorkGroup1] / s85
v_cmpx_ge_u32 exec, v158, s85                      // s88 = s[sgprWorkGroup1] / s85
v_add_u32 v156, v156, 1                            // s88 = s[sgprWorkGroup1] / s85
s_mov_b64 exec, -1                                 // Reset exec
s_nop 1 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s88, v156                      // quotient
s_mul_i32 s89, s88, s85                            // quotient * non-magic divisor
s_sub_u32 s89, s[sgprWorkGroup1], s89              // WorkGroup1=remainder
s_mul_i32 s89, s89, s[sgprNumWorkGroups0]          // (wg1 % WGM)*NumWorkGroups0
s_add_u32 s89, s89, s[sgprWorkGroup0]              // wgSerial = wg0 + (wg1 % WGM)*NumWorkGroups0
v_cvt_f64_u32 v[156:157], s85                      // s86 = s[sgprNumWorkGroups1] / s85
v_rcp_f64 v[156:157], v[156:157]                   // s86 = s[sgprNumWorkGroups1] / s85
v_cvt_f64_u32 v[158:159], s[sgprNumWorkGroups1]    // s86 = s[sgprNumWorkGroups1] / s85
v_mul_f64 v[156:157], v[156:157], v[158:159]       // s86 = s[sgprNumWorkGroups1] / s85
v_cvt_u32_f64 v156, v[156:157]                     // s86 = s[sgprNumWorkGroups1] / s85
v_mul_lo_u32 v157, v156, s85                       // s86 = s[sgprNumWorkGroups1] / s85
v_sub_u32 v158, s[sgprNumWorkGroups1], v157        // s86 = s[sgprNumWorkGroups1] / s85
v_cmpx_ge_u32 exec, v158, s85                      // s86 = s[sgprNumWorkGroups1] / s85
v_add_u32 v156, v156, 1                            // s86 = s[sgprNumWorkGroups1] / s85
s_mov_b64 exec, -1                                 // Reset exec
s_nop 1 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s86, v156                      // quotient
s_mul_i32 s87, s85, s86                            // quotient * non-magic divisor
s_sub_u32 s87, s[sgprNumWorkGroups1], s87          // NumWorkGroups1=remainder
s_cmp_eq_u32 s87, 0                                // remainder == 0 ?
s_cmov_b32 s87, s85                                // remainder = WGM if remainder == 0
s_cmp_ge_u32 s88, s86                              // blockId >= numFullBlocks ?
s_cselect_b32 s86, s87, s85
v_cvt_f64_u32 v[156:157], s86                      // s[sgprWorkGroup0] = s89 / s86
v_rcp_f64 v[156:157], v[156:157]                   // s[sgprWorkGroup0] = s89 / s86
v_cvt_f64_u32 v[158:159], s89                      // s[sgprWorkGroup0] = s89 / s86
v_mul_f64 v[156:157], v[156:157], v[158:159]       // s[sgprWorkGroup0] = s89 / s86
v_cvt_u32_f64 v156, v[156:157]                     // s[sgprWorkGroup0] = s89 / s86
v_mul_lo_u32 v157, v156, s86                       // s[sgprWorkGroup0] = s89 / s86
v_sub_u32 v158, s89, v157                          // s[sgprWorkGroup0] = s89 / s86
v_cmpx_ge_u32 exec, v158, s86                      // s[sgprWorkGroup0] = s89 / s86
v_add_u32 v156, v156, 1                            // s[sgprWorkGroup0] = s89 / s86
s_mov_b64 exec, -1                                 // Reset exec
v_mul_lo_u32 v157, v156, s86                       // s[sgprWorkGroup0] = s89 / s86
v_sub_u32 v158, s89, v157                          // s[sgprWorkGroup0] = s89 / s86
v_readfirstlane_b32 s[sgprWorkGroup0], v156        // quotient
v_readfirstlane_b32 s[sgprWorkGroup1], v158        // remainder
s_mul_i32 s[sgprWorkGroup1], s[sgprWorkGroup0], s86 // quotient * non-magic divisor
s_sub_u32 s[sgprWorkGroup1], s89, s[sgprWorkGroup1] // WorkGroup1=remainder
s_mul_i32 s88, s88, s85                            // blockId * WGM
s_add_u32 s[sgprWorkGroup1], s[sgprWorkGroup1], s88 // wg1 += blockId * WGM
label_WGM_1:

/******************************************/
/* Begin setupPrefetchAcrossPersistentSubtileLoads */
/******************************************/
/* Compute shared offsets used by m0 in DTL loads */
v_lshrrev_b32 v156, 0x6, v[vgprSerial]             // Wave Id
s_mov_b32 s85, 128                                 // A: row offset
v_and_b32 v159, 0x1, v156                          // A: waveId % 2
v_lshrrev_b32 v160, 0x1, v156                      // A: waveId / 2
v_lshlrev_b32 v159, 0x3, v159                      // A: local row offset
v_mul_lo_u32 v160, s85, v160                       // A: wave row offset
v_add_u32 v157, v159, v160                         // A: row offset
s_mov_b32 s85, 128                                 // B: row offset
v_and_b32 v159, 0x1, v156                          // B: waveId % 2
v_lshrrev_b32 v160, 0x1, v156                      // B: waveId / 2
v_lshlrev_b32 v159, 0x3, v159                      // B: local row offset
v_mul_lo_u32 v160, s85, v160                       // B: wave row offset
v_add_u32 v158, v159, v160                         // B: row offset
v_lshlrev_b32 v157, 0x7, v157                      // Apply wave-specific offset for A
v_lshlrev_b32 v158, 0x7, v158                      // Apply wave-specific offset for B
s_nop 0                                            // Wait for VGPR to be ready
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrA], v157 // Store base LDS offset, will be modified
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrB], v158 // Store base LDS offset, will be modified
s_add_u32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], 0x8000
s_add_u32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], 73728
s_xor_b32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSwapB], s[sgprLocalWriteBaseAddrB], 73728
s_xor_b32 s[sgprSwapB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Compute shared offsets used by m0 in DTL loads */
v_lshrrev_b32 v156, 0x6, v[vgprSerial]             // Wave Id
v_lshlrev_b32 v156, 0xa, v156                      // Apply wave-specific common offset (1024) for A/B
s_nop 0                                            // Wait for VGPR to be ready
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrMXSA], v156 // Store base LDS offset, will be modified
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrMXSB], v156 // Store base LDS offset, will be modified
s_add_u32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], 0x10000
s_add_u32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], 0x11000
s_add_u32 s[sgprSwapMXSA], s[sgprLocalWriteBaseAddrMXSA], 73728
s_xor_b32 s[sgprSwapMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
s_add_u32 s[sgprSwapMXSB], s[sgprLocalWriteBaseAddrMXSB], 73728
s_xor_b32 s[sgprSwapMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s89, s[sgprWorkGroup0], 256           // WorkGroup[01] * roundup(MT/1)
s_mul_i32 s88, s[sgprWorkGroup0], 256              // WorkGroup[01] * roundup(MT/1)
s_sub_u32 s86, s[sgprSizeI], s88                   // numToEnd = size - WG*MT
s_min_u32 s86, s86, 256                            // min (numBlkToEnd, roundup(MT/1))
s_sub_u32 s86, s86, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s87, s86, s[sgprStrideA0I]            // numLine * stride
s_mul_i32 s86, s86, s[sgprStrideA0I]               // numLine * stride
s_add_u32 s86, s86, 128                            // + DepthU (one K step)
s_lshl_b32 s[sgprSrdA+2], s86, 0                   // buffer_load limit for A (tile-boundary, avoids 32-bit overflow) (multiple bpe)
s_mul_hi_u32 s89, s88, s[sgprStrideA0I]            // tlu=0, scaled tile-offset by stride
s_mul_i32 s88, s88, s[sgprStrideA0I]               // tlu=0, scaled tile-offset by stride
s_and_b32 s85, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s85, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadA_1
s_mul_i32 s86, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadA_End_1
s_add_u32 s86, s86, s[sgprAddressA+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s87, s[sgprAddressA+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdA:sgprSrdA+1], s[86:87], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[86:87], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xa0 // Load batchOffsetA from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdA+0], s[sgprSrdA+0], s86        // Add batch offset to A address (low)
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], s87       // Add batch offset to A address (high)
s_sub_u32 s[sgprSrdA+0], s[sgprSrdA+0], 0          // pre-pad to make room for possible pointer shift
s_subb_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // pre-pad to make room for possible pointer shift
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdA+0], s88, s[sgprSrdA+0]        // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdA+1], s89, s[sgprSrdA+1]       // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadA_End_1
label_StridedBatchedGemmLoadA_1:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s87, s[sgprStrideAK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s86, s[sgprStrideAK], s[sgprWorkGroup2]  // Stride*WG
s_add_u32 s88, s88, s86                            // accum wg term to tilestart
s_addc_u32 s89, s89, s87                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdA+0], s[sgprAddressA+0], s88    // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdA+1], s[sgprAddressA+1], s89   // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadA_End_1:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdA+3], Srd127_96                 // Set bits 127_96 in SRD
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s89, s[sgprWorkGroup0], 8             // WorkGroup[01] * roundup(MT/32)
s_mul_i32 s88, s[sgprWorkGroup0], 8                // WorkGroup[01] * roundup(MT/32)
s_add_u32 s86, s[sgprSizeI], 31                    // size + 32 - 1
s_lshr_b32 s86, s86, 5                             // roundup(size/32)
s_sub_u32 s86, s86, s88                            // numBlkToEnd = roundUp(size/32) - tileStart_blk
s_min_u32 s86, s86, 8                              // min (numBlkToEnd, roundup(MT/32))
s_sub_u32 s86, s86, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s87, s86, s[sgprStrideMXSA0I]         // numLine * stride
s_mul_i32 s86, s86, s[sgprStrideMXSA0I]            // numLine * stride
s_add_u32 s[sgprSrdMXSA+2], s86, s[sgprStrideMXSA0I] // (numLine+1)*span buffer_load limit for MXSA
s_mul_hi_u32 s89, s88, s[sgprStrideMXSA0I]         // tlu=0, scaled tile-offset by stride
s_mul_i32 s88, s88, s[sgprStrideMXSA0I]            // tlu=0, scaled tile-offset by stride
s_and_b32 s85, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s85, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadMXSA_1
s_mul_i32 s86, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadMXSA_End_1
s_add_u32 s86, s86, s[sgprAddressMXSA+0]           // Offsetting to the location [Lower half of address]
s_addc_u32 s87, s[sgprAddressMXSA+1], 0            // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdMXSA:sgprSrdMXSA+1], s[86:87], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[86:87], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xa8 // Load batchOffsetMXSA from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdMXSA+0], s[sgprSrdMXSA+0], s86  // Add batch offset to MXSA address (low)
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], s87 // Add batch offset to MXSA address (high)
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSA+0], s88, s[sgprSrdMXSA+0]  // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSA+1], s89, s[sgprSrdMXSA+1] // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadMXSA_End_1
label_StridedBatchedGemmLoadMXSA_1:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s87, s[sgprStrideMXSAK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s86, s[sgprStrideMXSAK], s[sgprWorkGroup2] // Stride*WG
s_add_u32 s88, s88, s86                            // accum wg term to tilestart
s_addc_u32 s89, s89, s87                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSA+0], s[sgprAddressMXSA+0], s88 // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSA+1], s[sgprAddressMXSA+1], s89 // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadMXSA_End_1:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdMXSA+3], Srd127_96              // Set bits 127_96 in SRD
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s89, s[sgprWorkGroup1], 256           // WorkGroup[01] * roundup(MT/1)
s_mul_i32 s88, s[sgprWorkGroup1], 256              // WorkGroup[01] * roundup(MT/1)
s_sub_u32 s86, s[sgprSizeJ], s88                   // numToEnd = size - WG*MT
s_min_u32 s86, s86, 256                            // min (numBlkToEnd, roundup(MT/1))
s_sub_u32 s86, s86, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s87, s86, s[sgprStrideB1J]            // numLine * stride
s_mul_i32 s86, s86, s[sgprStrideB1J]               // numLine * stride
s_add_u32 s86, s86, 128                            // + DepthU (one K step)
s_lshl_b32 s[sgprSrdB+2], s86, 0                   // buffer_load limit for B (tile-boundary, avoids 32-bit overflow) (multiple bpe)
s_mul_hi_u32 s89, s88, s[sgprStrideB1J]            // tlu=0, scaled tile-offset by stride
s_mul_i32 s88, s88, s[sgprStrideB1J]               // tlu=0, scaled tile-offset by stride
s_and_b32 s85, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s85, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadB_1
s_mul_i32 s86, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadB_End_1
s_add_u32 s86, s86, s[sgprAddressB+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s87, s[sgprAddressB+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdB:sgprSrdB+1], s[86:87], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[86:87], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xa8 // Load batchOffsetB from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdB+0], s[sgprSrdB+0], s86        // Add batch offset to B address (low)
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], s87       // Add batch offset to B address (high)
s_sub_u32 s[sgprSrdB+0], s[sgprSrdB+0], 0          // pre-pad to make room for possible pointer shift
s_subb_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // pre-pad to make room for possible pointer shift
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdB+0], s88, s[sgprSrdB+0]        // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdB+1], s89, s[sgprSrdB+1]       // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadB_End_1
label_StridedBatchedGemmLoadB_1:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s87, s[sgprStrideBK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s86, s[sgprStrideBK], s[sgprWorkGroup2]  // Stride*WG
s_add_u32 s88, s88, s86                            // accum wg term to tilestart
s_addc_u32 s89, s89, s87                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdB+0], s[sgprAddressB+0], s88    // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdB+1], s[sgprAddressB+1], s89   // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadB_End_1:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdB+3], Srd127_96                 // Set bits 127_96 in SRD
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s89, s[sgprWorkGroup1], 8             // WorkGroup[01] * roundup(MT/32)
s_mul_i32 s88, s[sgprWorkGroup1], 8                // WorkGroup[01] * roundup(MT/32)
s_add_u32 s86, s[sgprSizeJ], 31                    // size + 32 - 1
s_lshr_b32 s86, s86, 5                             // roundup(size/32)
s_sub_u32 s86, s86, s88                            // numBlkToEnd = roundUp(size/32) - tileStart_blk
s_min_u32 s86, s86, 8                              // min (numBlkToEnd, roundup(MT/32))
s_sub_u32 s86, s86, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s87, s86, s[sgprStrideMXSB1J]         // numLine * stride
s_mul_i32 s86, s86, s[sgprStrideMXSB1J]            // numLine * stride
s_add_u32 s[sgprSrdMXSB+2], s86, s[sgprStrideMXSB1J] // (numLine+1)*span buffer_load limit for MXSB
s_mul_hi_u32 s89, s88, s[sgprStrideMXSB1J]         // tlu=0, scaled tile-offset by stride
s_mul_i32 s88, s88, s[sgprStrideMXSB1J]            // tlu=0, scaled tile-offset by stride
s_and_b32 s85, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s85, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadMXSB_1
s_mul_i32 s86, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadMXSB_End_1
s_add_u32 s86, s86, s[sgprAddressMXSB+0]           // Offsetting to the location [Lower half of address]
s_addc_u32 s87, s[sgprAddressMXSB+1], 0            // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdMXSB:sgprSrdMXSB+1], s[86:87], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[86:87], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xa8 // Load batchOffsetMXSB from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdMXSB+0], s[sgprSrdMXSB+0], s86  // Add batch offset to MXSB address (low)
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], s87 // Add batch offset to MXSB address (high)
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSB+0], s88, s[sgprSrdMXSB+0]  // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSB+1], s89, s[sgprSrdMXSB+1] // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadMXSB_End_1
label_StridedBatchedGemmLoadMXSB_1:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s87, s[sgprStrideMXSBK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s86, s[sgprStrideMXSBK], s[sgprWorkGroup2] // Stride*WG
s_add_u32 s88, s88, s86                            // accum wg term to tilestart
s_addc_u32 s89, s89, s87                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSB+0], s[sgprAddressMXSB+0], s88 // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSB+1], s[sgprAddressMXSB+1], s89 // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadMXSB_End_1:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdMXSB+3], Srd127_96              // Set bits 127_96 in SRD
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s59 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s72 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s73 offen offset:0 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 8192
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s74 offen offset:0 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 10240
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s75 offen offset:0 lds // grBaseId = 5, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 12288
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s76 offen offset:0 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 14336
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s77 offen offset:0 lds // grBaseId = 7, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s78 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s79 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s80 offen offset:0 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8192
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s81 offen offset:0 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 10240
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s82 offen offset:0 lds // grBaseId = 5, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12288
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s83 offen offset:0 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 14336
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s84 offen offset:0 lds // grBaseId = 7, i= 0
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v11, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
s_mov_b32 s[sgprPersistentPrefetchState], 1        // Subtile PAP: first PRELOOP GR group prefetched

/******************************************/
/* End setupPrefetchAcrossPersistentSubtileLoads */
/******************************************/
v_readfirstlane_b32 s[sgprWorkGroup0], v153        // restore current WorkGroup0 after PAP
v_readfirstlane_b32 s[sgprWorkGroup1], v154        // restore current WorkGroup1 after PAP
v_readfirstlane_b32 s[sgprWorkGroup2], v155        // restore current WorkGroup2 after PAP
label_PersistentSkipSubtilePrefetch:
v_mfma_scale_f32_16x16x128_f8f6f4 acc[156:159], v[76:83], v[116:123], acc[156:159], v148, v151 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,4] += A[7,K=1] * B[4,K=1]
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v2, v2, v3
v_mfma_scale_f32_16x16x128_f8f6f4 acc[188:191], v[76:83], v[124:131], acc[188:191], v148, v151 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,5] += A[7,K=1] * B[5,K=1]
v_xor_b32 v4, v4, v5
/* Emit code to swap B LR vgpr offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[220:223], v[76:83], v[132:139], acc[220:223], v148, v152 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,6] += A[7,K=1] * B[6,K=1]
v_xor_b32 v7, v7, v8
v_xor_b32 v9, v9, v10
v_mfma_scale_f32_16x16x128_f8f6f4 acc[252:255], v[76:83], v[140:147], acc[252:255], v148, v152 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,7] += A[7,K=1] * B[7,K=1]
/* NLL_C1 end */
s_branch label_SkipToEnd                           // skip other exit paths
label_ExitC0:
/* NGLL_C0 */
/* NGLL_C0 start */
/* partition=0 subIterK=0 */
ds_read_b128 v[52:55], v2 offset:8192              // SubtileA[4, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v4 offset:8192              // SubtileA[4, 0] subIterK=0 read=1
ds_read_b128 v[116:119], v7 offset:8192            // SubtileB[4, 0] subIterK=0 read=0
ds_read_b128 v[120:123], v9 offset:8192            // SubtileB[4, 0] subIterK=0 read=1
ds_read_b128 v[124:127], v7 offset:10240           // SubtileB[5, 0] subIterK=0 read=0
ds_read_b128 v[128:131], v9 offset:10240           // SubtileB[5, 0] subIterK=0 read=1
ds_read_b128 v[132:135], v7 offset:12288           // SubtileB[6, 0] subIterK=0 read=0
ds_read_b128 v[136:139], v9 offset:12288           // SubtileB[6, 0] subIterK=0 read=1
ds_read_b128 v[140:143], v7 offset:14336           // SubtileB[7, 0] subIterK=0 read=0
ds_read_b128 v[144:147], v9 offset:14336           // SubtileB[7, 0] subIterK=0 read=1
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[84:91], acc[0:3], v17, v149 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[92:99], acc[32:35], v17, v149 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
s_add_u32 s[sgprSrdA], s[sgprSrdA], 128            // A: advance SRD by 128 bytes
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[64:67], v[20:27], v[100:107], acc[64:67], v17, v150 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
/* Emit code to swap A GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[96:99], v[20:27], v[108:115], acc[96:99], v17, v150 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=1] * B[3,K=1]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 128            // B: advance SRD by 128 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[84:91], acc[4:7], v17, v149 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=1] * B[0,K=1]
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[92:99], acc[36:39], v17, v149 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[68:71], v[28:35], v[100:107], acc[68:71], v17, v150 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[100:103], v[28:35], v[108:115], acc[100:103], v17, v150 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[84:91], acc[8:11], v18, v149 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,0] += A[2,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[92:99], acc[40:43], v18, v149 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,1] += A[2,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[72:75], v[36:43], v[100:107], acc[72:75], v18, v150 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,2] += A[2,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[104:107], v[36:43], v[108:115], acc[104:107], v18, v150 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,3] += A[2,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[84:91], acc[12:15], v18, v149 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,0] += A[3,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[92:99], acc[44:47], v18, v149 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,1] += A[3,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[76:79], v[44:51], v[100:107], acc[76:79], v18, v150 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,2] += A[3,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[108:111], v[44:51], v[108:115], acc[108:111], v18, v150 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,3] += A[3,K=1] * B[3,K=1]
/* partition=1 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[128:131], v[20:27], v[116:123], acc[128:131], v17, v151 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,4] += A[0,K=1] * B[4,K=1]
ds_read_b128 v[60:63], v2 offset:10240             // SubtileA[5, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[160:163], v[20:27], v[124:131], acc[160:163], v17, v151 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,5] += A[0,K=1] * B[5,K=1]
ds_read_b128 v[64:67], v4 offset:10240             // SubtileA[5, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[192:195], v[20:27], v[132:139], acc[192:195], v17, v152 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,6] += A[0,K=1] * B[6,K=1]
ds_read_b128 v[68:71], v2 offset:12288             // SubtileA[6, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[224:227], v[20:27], v[140:147], acc[224:227], v17, v152 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[0,7] += A[0,K=1] * B[7,K=1]
ds_read_b128 v[72:75], v4 offset:12288             // SubtileA[6, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[132:135], v[28:35], v[116:123], acc[132:135], v17, v151 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,4] += A[1,K=1] * B[4,K=1]
ds_read_b128 v[76:79], v2 offset:14336             // SubtileA[7, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[164:167], v[28:35], v[124:131], acc[164:167], v17, v151 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,5] += A[1,K=1] * B[5,K=1]
ds_read_b128 v[80:83], v4 offset:14336             // SubtileA[7, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[196:199], v[28:35], v[132:139], acc[196:199], v17, v152 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,6] += A[1,K=1] * B[6,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[228:231], v[28:35], v[140:147], acc[228:231], v17, v152 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[1,7] += A[1,K=1] * B[7,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[136:139], v[36:43], v[116:123], acc[136:139], v18, v151 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,4] += A[2,K=1] * B[4,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[168:171], v[36:43], v[124:131], acc[168:171], v18, v151 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,5] += A[2,K=1] * B[5,K=1]
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[200:203], v[36:43], v[132:139], acc[200:203], v18, v152 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,6] += A[2,K=1] * B[6,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[232:235], v[36:43], v[140:147], acc[232:235], v18, v152 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[2,7] += A[2,K=1] * B[7,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[140:143], v[44:51], v[116:123], acc[140:143], v18, v151 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,4] += A[3,K=1] * B[4,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[172:175], v[44:51], v[124:131], acc[172:175], v18, v151 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,5] += A[3,K=1] * B[5,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[204:207], v[44:51], v[132:139], acc[204:207], v18, v152 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,6] += A[3,K=1] * B[6,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[236:239], v[44:51], v[140:147], acc[236:239], v18, v152 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[3,7] += A[3,K=1] * B[7,K=1]
/* partition=2 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[52:59], v[84:91], acc[16:19], v19, v149 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,0] += A[4,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[48:51], v[52:59], v[92:99], acc[48:51], v19, v149 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,1] += A[4,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[80:83], v[52:59], v[100:107], acc[80:83], v19, v150 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,2] += A[4,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[112:115], v[52:59], v[108:115], acc[112:115], v19, v150 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,3] += A[4,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[60:67], v[84:91], acc[20:23], v19, v149 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,0] += A[5,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[52:55], v[60:67], v[92:99], acc[52:55], v19, v149 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,1] += A[5,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[84:87], v[60:67], v[100:107], acc[84:87], v19, v150 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,2] += A[5,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[116:119], v[60:67], v[108:115], acc[116:119], v19, v150 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,3] += A[5,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[68:75], v[84:91], acc[24:27], v148, v149 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,0] += A[6,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[56:59], v[68:75], v[92:99], acc[56:59], v148, v149 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,1] += A[6,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[88:91], v[68:75], v[100:107], acc[88:91], v148, v150 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,2] += A[6,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[120:123], v[68:75], v[108:115], acc[120:123], v148, v150 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,3] += A[6,K=1] * B[3,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[76:83], v[84:91], acc[28:31], v148, v149 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,0] += A[7,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[60:63], v[76:83], v[92:99], acc[60:63], v148, v149 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,1] += A[7,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[92:95], v[76:83], v[100:107], acc[92:95], v148, v150 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,2] += A[7,K=1] * B[2,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[124:127], v[76:83], v[108:115], acc[124:127], v148, v150 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,3] += A[7,K=1] * B[3,K=1]
/* partition=3 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[144:147], v[52:59], v[116:123], acc[144:147], v19, v151 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,4] += A[4,K=1] * B[4,K=1]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v2, v2, v3
v_xor_b32 v4, v4, v5
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v7, v7, v8
v_xor_b32 v9, v9, v10
ds_read_b128 v[20:23], v2 offset:0                 // SubtileA[0, 0] subIterK=0 read=0
ds_read_b128 v[24:27], v4 offset:0                 // SubtileA[0, 0] subIterK=0 read=1
ds_read_b128 v[28:31], v2 offset:2048              // SubtileA[1, 0] subIterK=0 read=0
ds_read_b128 v[32:35], v4 offset:2048              // SubtileA[1, 0] subIterK=0 read=1
ds_read_b128 v[36:39], v2 offset:4096              // SubtileA[2, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[176:179], v[52:59], v[124:131], acc[176:179], v19, v151 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,5] += A[4,K=1] * B[5,K=1]
ds_read_b128 v[40:43], v4 offset:4096              // SubtileA[2, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[208:211], v[52:59], v[132:139], acc[208:211], v19, v152 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,6] += A[4,K=1] * B[6,K=1]
ds_read_b128 v[44:47], v2 offset:6144              // SubtileA[3, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[240:243], v[52:59], v[140:147], acc[240:243], v19, v152 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[4,7] += A[4,K=1] * B[7,K=1]
ds_read_b128 v[48:51], v4 offset:6144              // SubtileA[3, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[148:151], v[60:67], v[116:123], acc[148:151], v19, v151 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,4] += A[5,K=1] * B[4,K=1]
ds_read_b128 v[84:87], v7 offset:0                 // SubtileB[0, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[180:183], v[60:67], v[124:131], acc[180:183], v19, v151 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,5] += A[5,K=1] * B[5,K=1]
ds_read_b128 v[88:91], v9 offset:0                 // SubtileB[0, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[212:215], v[60:67], v[132:139], acc[212:215], v19, v152 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,6] += A[5,K=1] * B[6,K=1]
ds_read_b128 v[92:95], v7 offset:2048              // SubtileB[1, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[244:247], v[60:67], v[140:147], acc[244:247], v19, v152 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[5,7] += A[5,K=1] * B[7,K=1]
ds_read_b128 v[96:99], v9 offset:2048              // SubtileB[1, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[152:155], v[68:75], v[116:123], acc[152:155], v148, v151 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,4] += A[6,K=1] * B[4,K=1]
ds_read_b128 v[100:103], v7 offset:4096            // SubtileB[2, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[184:187], v[68:75], v[124:131], acc[184:187], v148, v151 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,5] += A[6,K=1] * B[5,K=1]
ds_read_b128 v[104:107], v9 offset:4096            // SubtileB[2, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[216:219], v[68:75], v[132:139], acc[216:219], v148, v152 op_sel:[0,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,6] += A[6,K=1] * B[6,K=1]
ds_read_b128 v[108:111], v7 offset:6144            // SubtileB[3, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[248:251], v[68:75], v[140:147], acc[248:251], v148, v152 op_sel:[0,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[6,7] += A[6,K=1] * B[7,K=1]
ds_read_b128 v[112:115], v9 offset:6144            // SubtileB[3, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[156:159], v[76:83], v[116:123], acc[156:159], v148, v151 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,4] += A[7,K=1] * B[4,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[188:191], v[76:83], v[124:131], acc[188:191], v148, v151 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,5] += A[7,K=1] * B[5,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[220:223], v[76:83], v[132:139], acc[220:223], v148, v152 op_sel:[1,0] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,6] += A[7,K=1] * B[6,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[252:255], v[76:83], v[140:147], acc[252:255], v148, v152 op_sel:[1,1] op_sel_hi:[1,1] cbsz:0 blgp:0 // MFMA C[7,7] += A[7,K=1] * B[7,K=1]
/* NGLL_C0 end */
label_SkipToNLL:
/* NLL_C0 */
/* NLL_C0 start */
/* partition=0 subIterK=0 */
ds_read_b128 v[52:55], v2 offset:8192              // SubtileA[4, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v4 offset:8192              // SubtileA[4, 0] subIterK=0 read=1
ds_read_b128 v[116:119], v7 offset:8192            // SubtileB[4, 0] subIterK=0 read=0
ds_read_b128 v[120:123], v9 offset:8192            // SubtileB[4, 0] subIterK=0 read=1
ds_read_b128 v[124:127], v7 offset:10240           // SubtileB[5, 0] subIterK=0 read=0
ds_read_b128 v[128:131], v9 offset:10240           // SubtileB[5, 0] subIterK=0 read=1
ds_read_b128 v[132:135], v7 offset:12288           // SubtileB[6, 0] subIterK=0 read=0
ds_read_b128 v[136:139], v9 offset:12288           // SubtileB[6, 0] subIterK=0 read=1
ds_read_b128 v[140:143], v7 offset:14336           // SubtileB[7, 0] subIterK=0 read=0
ds_read_b128 v[144:147], v9 offset:14336           // SubtileB[7, 0] subIterK=0 read=1
ds_read_b32 v17, v12 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
ds_read_b32 v18, v12 offset:256                    // scaleMXSA[group1,K=0]: load 4B from LDS
ds_read_b32 v19, v12 offset:512                    // scaleMXSA[group2,K=0]: load 4B from LDS
ds_read_b32 v148, v12 offset:768                   // scaleMXSA[group3,K=0]: load 4B from LDS
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v12, v12, v13
ds_read_b32 v149, v15 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
ds_read_b32 v150, v15 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
ds_read_b32 v151, v15 offset:512                   // scaleMXSB[group2,K=0]: load 4B from LDS
ds_read_b32 v152, v15 offset:768                   // scaleMXSB[group3,K=0]: load 4B from LDS
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v15, v15, v16
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[84:91], acc[0:3], v17, v149 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[92:99], acc[32:35], v17, v149 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[64:67], v[20:27], v[100:107], acc[64:67], v17, v150 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[96:99], v[20:27], v[108:115], acc[96:99], v17, v150 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[84:91], acc[4:7], v17, v149 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[92:99], acc[36:39], v17, v149 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[68:71], v[28:35], v[100:107], acc[68:71], v17, v150 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[100:103], v[28:35], v[108:115], acc[100:103], v17, v150 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[84:91], acc[8:11], v18, v149 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,0] += A[2,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[92:99], acc[40:43], v18, v149 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,1] += A[2,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[72:75], v[36:43], v[100:107], acc[72:75], v18, v150 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,2] += A[2,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[104:107], v[36:43], v[108:115], acc[104:107], v18, v150 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,3] += A[2,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[84:91], acc[12:15], v18, v149 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,0] += A[3,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[92:99], acc[44:47], v18, v149 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,1] += A[3,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[76:79], v[44:51], v[100:107], acc[76:79], v18, v150 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,2] += A[3,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[108:111], v[44:51], v[108:115], acc[108:111], v18, v150 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,3] += A[3,K=0] * B[3,K=0]
/* partition=1 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[128:131], v[20:27], v[116:123], acc[128:131], v17, v151 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,4] += A[0,K=0] * B[4,K=0]
ds_read_b128 v[60:63], v2 offset:10240             // SubtileA[5, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[160:163], v[20:27], v[124:131], acc[160:163], v17, v151 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,5] += A[0,K=0] * B[5,K=0]
ds_read_b128 v[64:67], v4 offset:10240             // SubtileA[5, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[192:195], v[20:27], v[132:139], acc[192:195], v17, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,6] += A[0,K=0] * B[6,K=0]
ds_read_b128 v[68:71], v2 offset:12288             // SubtileA[6, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[224:227], v[20:27], v[140:147], acc[224:227], v17, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,7] += A[0,K=0] * B[7,K=0]
ds_read_b128 v[72:75], v4 offset:12288             // SubtileA[6, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[132:135], v[28:35], v[116:123], acc[132:135], v17, v151 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,4] += A[1,K=0] * B[4,K=0]
ds_read_b128 v[76:79], v2 offset:14336             // SubtileA[7, 0] subIterK=0 read=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[164:167], v[28:35], v[124:131], acc[164:167], v17, v151 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,5] += A[1,K=0] * B[5,K=0]
ds_read_b128 v[80:83], v4 offset:14336             // SubtileA[7, 0] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[196:199], v[28:35], v[132:139], acc[196:199], v17, v152 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,6] += A[1,K=0] * B[6,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[228:231], v[28:35], v[140:147], acc[228:231], v17, v152 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,7] += A[1,K=0] * B[7,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[136:139], v[36:43], v[116:123], acc[136:139], v18, v151 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,4] += A[2,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[168:171], v[36:43], v[124:131], acc[168:171], v18, v151 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,5] += A[2,K=0] * B[5,K=0]
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[200:203], v[36:43], v[132:139], acc[200:203], v18, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,6] += A[2,K=0] * B[6,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[232:235], v[36:43], v[140:147], acc[232:235], v18, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,7] += A[2,K=0] * B[7,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[140:143], v[44:51], v[116:123], acc[140:143], v18, v151 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,4] += A[3,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[172:175], v[44:51], v[124:131], acc[172:175], v18, v151 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,5] += A[3,K=0] * B[5,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[204:207], v[44:51], v[132:139], acc[204:207], v18, v152 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,6] += A[3,K=0] * B[6,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[236:239], v[44:51], v[140:147], acc[236:239], v18, v152 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,7] += A[3,K=0] * B[7,K=0]
/* partition=2 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[52:59], v[84:91], acc[16:19], v19, v149 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,0] += A[4,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[48:51], v[52:59], v[92:99], acc[48:51], v19, v149 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,1] += A[4,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[80:83], v[52:59], v[100:107], acc[80:83], v19, v150 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,2] += A[4,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[112:115], v[52:59], v[108:115], acc[112:115], v19, v150 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,3] += A[4,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[60:67], v[84:91], acc[20:23], v19, v149 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,0] += A[5,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[52:55], v[60:67], v[92:99], acc[52:55], v19, v149 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,1] += A[5,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[84:87], v[60:67], v[100:107], acc[84:87], v19, v150 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,2] += A[5,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[116:119], v[60:67], v[108:115], acc[116:119], v19, v150 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,3] += A[5,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[68:75], v[84:91], acc[24:27], v148, v149 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,0] += A[6,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[56:59], v[68:75], v[92:99], acc[56:59], v148, v149 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,1] += A[6,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[88:91], v[68:75], v[100:107], acc[88:91], v148, v150 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,2] += A[6,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[120:123], v[68:75], v[108:115], acc[120:123], v148, v150 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,3] += A[6,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[76:83], v[84:91], acc[28:31], v148, v149 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,0] += A[7,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[60:63], v[76:83], v[92:99], acc[60:63], v148, v149 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,1] += A[7,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[92:95], v[76:83], v[100:107], acc[92:95], v148, v150 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,2] += A[7,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[124:127], v[76:83], v[108:115], acc[124:127], v148, v150 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,3] += A[7,K=0] * B[3,K=0]
/* partition=3 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[144:147], v[52:59], v[116:123], acc[144:147], v19, v151 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,4] += A[4,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[176:179], v[52:59], v[124:131], acc[176:179], v19, v151 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,5] += A[4,K=0] * B[5,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[208:211], v[52:59], v[132:139], acc[208:211], v19, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,6] += A[4,K=0] * B[6,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[240:243], v[52:59], v[140:147], acc[240:243], v19, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,7] += A[4,K=0] * B[7,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[148:151], v[60:67], v[116:123], acc[148:151], v19, v151 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,4] += A[5,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[180:183], v[60:67], v[124:131], acc[180:183], v19, v151 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,5] += A[5,K=0] * B[5,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[212:215], v[60:67], v[132:139], acc[212:215], v19, v152 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,6] += A[5,K=0] * B[6,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[244:247], v[60:67], v[140:147], acc[244:247], v19, v152 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,7] += A[5,K=0] * B[7,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[152:155], v[68:75], v[116:123], acc[152:155], v148, v151 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,4] += A[6,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[184:187], v[68:75], v[124:131], acc[184:187], v148, v151 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,5] += A[6,K=0] * B[5,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[216:219], v[68:75], v[132:139], acc[216:219], v148, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,6] += A[6,K=0] * B[6,K=0]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[248:251], v[68:75], v[140:147], acc[248:251], v148, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,7] += A[6,K=0] * B[7,K=0]
s_barrier                                          // Barrier
s_cmp_eq_u32 s[sgprPersistentPrefetchState], 0     // Reserve next static assignment once
s_cmov_b32 s[sgprPersistentPrefetchState], 0x80000000 // Reserved; no data issued yet
s_cmp_ge_u32 s[sgprNextTile], s[sgprTotalTiles]    // No next persistent iteration
s_cbranch_scc1 label_PersistentSkipSubtilePrefetch_1
s_bitcmp1_b32 s[sgprPersistentPrefetchState], 0    // Next assignment data already issued?
s_cbranch_scc1 label_PersistentSkipSubtilePrefetch_1 // Do not prefetch a reservation twice
v_mov_b32 v153, s[sgprWorkGroup0]                  // checkpoint WorkGroup0 for PAP restore
v_mov_b32 v154, s[sgprWorkGroup1]                  // checkpoint WorkGroup1 for PAP restore
v_mov_b32 v155, s[sgprWorkGroup2]                  // checkpoint WorkGroup2 for PAP restore
s_mov_b32 s86, s[sgprNextTile]                     // Assigned output tile
/* Map persistent tile index to wg0/1/2 */
s_mul_i32 s87, s[sgprNumWorkGroups0], s[sgprNumWorkGroups1] // Total tiles
v_cvt_f32_u32 v156, s87                            // TileID // nWG0*nWG1
v_rcp_iflag_f32 v156, v156                         // TileID // nWG0*nWG1
v_mov_b32 v157, 0x4f7ffffe                         // 2^32 - 512
v_mul_f32 v156, v157, v156                         // 2^32 / divisor
v_cvt_u32_f32 v156, v156                           // TileID // nWG0*nWG1
v_mul_lo_u32 v157, v156, s87                       // refine 2^32 / divisor
v_sub_u32 v157, 0, v157                            // refine 2^32 / divisor
v_mul_hi_u32 v157, v156, v157                      // refine 2^32 / divisor
v_add_u32 v156, v156, v157                         // refine 2^32 / divisor
v_mul_hi_u32 v156, s86, v156                       // TileID // nWG0*nWG1
v_mul_lo_u32 v157, v156, s87                       // TileID // nWG0*nWG1
v_sub_u32 v157, s86, v157                          // TileID // nWG0*nWG1
v_cmpx_ge_u32 exec, v157, s87                      // remainder >= divisor?
v_add_u32 v156, 1, v156                            // quotient + 1
v_sub_u32 v157, v157, s87                          // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v157, s87                      // remainder >= divisor?
v_add_u32 v156, 1, v156                            // quotient + 1
v_sub_u32 v157, v157, s87                          // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s[sgprWorkGroup2], v156        // quotient
v_readfirstlane_b32 s88, v157                      // remainder
v_cvt_f32_u32 v156, s[sgprNumWorkGroups0]          // TileID // nWG0
v_rcp_iflag_f32 v156, v156                         // TileID // nWG0
v_mov_b32 v157, 0x4f7ffffe                         // 2^32 - 512
v_mul_f32 v156, v157, v156                         // 2^32 / divisor
v_cvt_u32_f32 v156, v156                           // TileID // nWG0
v_mul_lo_u32 v157, v156, s[sgprNumWorkGroups0]     // refine 2^32 / divisor
v_sub_u32 v157, 0, v157                            // refine 2^32 / divisor
v_mul_hi_u32 v157, v156, v157                      // refine 2^32 / divisor
v_add_u32 v156, v156, v157                         // refine 2^32 / divisor
v_mul_hi_u32 v156, s88, v156                       // TileID // nWG0
v_mul_lo_u32 v157, v156, s[sgprNumWorkGroups0]     // TileID // nWG0
v_sub_u32 v157, s88, v157                          // TileID // nWG0
v_cmpx_ge_u32 exec, v157, s[sgprNumWorkGroups0]    // remainder >= divisor?
v_add_u32 v156, 1, v156                            // quotient + 1
v_sub_u32 v157, v157, s[sgprNumWorkGroups0]        // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v157, s[sgprNumWorkGroups0]    // remainder >= divisor?
v_add_u32 v156, 1, v156                            // quotient + 1
v_sub_u32 v157, v157, s[sgprNumWorkGroups0]        // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s[sgprWorkGroup1], v156        // quotient
v_readfirstlane_b32 s[sgprWorkGroup0], v157        // remainder

/* WGM Calculation */
s_mov_b32 s85, s[sgprWGM]                          // Restore WGM
s_sext_i32_i16 s85, s85                            // Restore WGM
s_cmp_gt_i32 s85, 1                                // WGM > 1 ?
s_cbranch_scc1 label_WGMPositive_2                 // branch if WGM > 1
s_cmp_ge_i32 s85, 0                                // WGM >= 0 ?
s_cbranch_scc1 label_WGM_2                         // branch if WGM >= 0
s_abs_i32 s85, s85                                 // abs(WGM)
v_cvt_f64_u32 v[156:157], s85                      // s88 = s[sgprWorkGroup0] / s85
v_rcp_f64 v[156:157], v[156:157]                   // s88 = s[sgprWorkGroup0] / s85
v_cvt_f64_u32 v[158:159], s[sgprWorkGroup0]        // s88 = s[sgprWorkGroup0] / s85
v_mul_f64 v[156:157], v[156:157], v[158:159]       // s88 = s[sgprWorkGroup0] / s85
v_cvt_u32_f64 v156, v[156:157]                     // s88 = s[sgprWorkGroup0] / s85
v_mul_lo_u32 v157, v156, s85                       // s88 = s[sgprWorkGroup0] / s85
v_sub_u32 v158, s[sgprWorkGroup0], v157            // s88 = s[sgprWorkGroup0] / s85
v_cmpx_ge_u32 exec, v158, s85                      // s88 = s[sgprWorkGroup0] / s85
v_add_u32 v156, v156, 1                            // s88 = s[sgprWorkGroup0] / s85
s_mov_b64 exec, -1                                 // Reset exec
s_nop 1 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s88, v156                      // quotient
s_mul_i32 s89, s88, s85                            // quotient * non-magic divisor
s_sub_u32 s89, s[sgprWorkGroup0], s89              // WorkGroup0=remainder
s_mul_i32 s89, s89, s[sgprNumWorkGroups1]          // (wg1 % WGM)*NumWorkGroups1
s_add_u32 s89, s89, s[sgprWorkGroup1]              // wgSerial = wg0 + (wg1 % WGM)*NumWorkGroups1
v_cvt_f64_u32 v[156:157], s85                      // s86 = s[sgprNumWorkGroups0] / s85
v_rcp_f64 v[156:157], v[156:157]                   // s86 = s[sgprNumWorkGroups0] / s85
v_cvt_f64_u32 v[158:159], s[sgprNumWorkGroups0]    // s86 = s[sgprNumWorkGroups0] / s85
v_mul_f64 v[156:157], v[156:157], v[158:159]       // s86 = s[sgprNumWorkGroups0] / s85
v_cvt_u32_f64 v156, v[156:157]                     // s86 = s[sgprNumWorkGroups0] / s85
v_mul_lo_u32 v157, v156, s85                       // s86 = s[sgprNumWorkGroups0] / s85
v_sub_u32 v158, s[sgprNumWorkGroups0], v157        // s86 = s[sgprNumWorkGroups0] / s85
v_cmpx_ge_u32 exec, v158, s85                      // s86 = s[sgprNumWorkGroups0] / s85
v_add_u32 v156, v156, 1                            // s86 = s[sgprNumWorkGroups0] / s85
s_mov_b64 exec, -1                                 // Reset exec
s_nop 1 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s86, v156                      // quotient
s_mul_i32 s87, s85, s86                            // quotient * non-magic divisor
s_sub_u32 s87, s[sgprNumWorkGroups0], s87          // NumWorkGroups0=remainder
s_cmp_eq_u32 s87, 0                                // remainder == 0 ?
s_cmov_b32 s87, s85                                // remainder = WGM if remainder == 0
s_cmp_ge_u32 s88, s86                              // blockId >= numFullBlocks ?
s_cselect_b32 s86, s87, s85
v_cvt_f64_u32 v[156:157], s86                      // s[sgprWorkGroup1] = s89 / s86
v_rcp_f64 v[156:157], v[156:157]                   // s[sgprWorkGroup1] = s89 / s86
v_cvt_f64_u32 v[158:159], s89                      // s[sgprWorkGroup1] = s89 / s86
v_mul_f64 v[156:157], v[156:157], v[158:159]       // s[sgprWorkGroup1] = s89 / s86
v_cvt_u32_f64 v156, v[156:157]                     // s[sgprWorkGroup1] = s89 / s86
v_mul_lo_u32 v157, v156, s86                       // s[sgprWorkGroup1] = s89 / s86
v_sub_u32 v158, s89, v157                          // s[sgprWorkGroup1] = s89 / s86
v_cmpx_ge_u32 exec, v158, s86                      // s[sgprWorkGroup1] = s89 / s86
v_add_u32 v156, v156, 1                            // s[sgprWorkGroup1] = s89 / s86
s_mov_b64 exec, -1                                 // Reset exec
v_mul_lo_u32 v157, v156, s86                       // s[sgprWorkGroup1] = s89 / s86
v_sub_u32 v158, s89, v157                          // s[sgprWorkGroup1] = s89 / s86
v_readfirstlane_b32 s[sgprWorkGroup1], v156        // quotient
v_readfirstlane_b32 s[sgprWorkGroup0], v158        // remainder
s_mul_i32 s[sgprWorkGroup0], s[sgprWorkGroup1], s86 // quotient * non-magic divisor
s_sub_u32 s[sgprWorkGroup0], s89, s[sgprWorkGroup0] // WorkGroup0=remainder
s_mul_i32 s88, s88, s85                            // blockId * WGM
s_add_u32 s[sgprWorkGroup0], s[sgprWorkGroup0], s88 // wg1 += blockId * WGM
s_branch label_WGM_2
label_WGMPositive_2:
s_mov_b32 s85, s85                                 // WGM
v_cvt_f64_u32 v[156:157], s85                      // s88 = s[sgprWorkGroup1] / s85
v_rcp_f64 v[156:157], v[156:157]                   // s88 = s[sgprWorkGroup1] / s85
v_cvt_f64_u32 v[158:159], s[sgprWorkGroup1]        // s88 = s[sgprWorkGroup1] / s85
v_mul_f64 v[156:157], v[156:157], v[158:159]       // s88 = s[sgprWorkGroup1] / s85
v_cvt_u32_f64 v156, v[156:157]                     // s88 = s[sgprWorkGroup1] / s85
v_mul_lo_u32 v157, v156, s85                       // s88 = s[sgprWorkGroup1] / s85
v_sub_u32 v158, s[sgprWorkGroup1], v157            // s88 = s[sgprWorkGroup1] / s85
v_cmpx_ge_u32 exec, v158, s85                      // s88 = s[sgprWorkGroup1] / s85
v_add_u32 v156, v156, 1                            // s88 = s[sgprWorkGroup1] / s85
s_mov_b64 exec, -1                                 // Reset exec
s_nop 1 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s88, v156                      // quotient
s_mul_i32 s89, s88, s85                            // quotient * non-magic divisor
s_sub_u32 s89, s[sgprWorkGroup1], s89              // WorkGroup1=remainder
s_mul_i32 s89, s89, s[sgprNumWorkGroups0]          // (wg1 % WGM)*NumWorkGroups0
s_add_u32 s89, s89, s[sgprWorkGroup0]              // wgSerial = wg0 + (wg1 % WGM)*NumWorkGroups0
v_cvt_f64_u32 v[156:157], s85                      // s86 = s[sgprNumWorkGroups1] / s85
v_rcp_f64 v[156:157], v[156:157]                   // s86 = s[sgprNumWorkGroups1] / s85
v_cvt_f64_u32 v[158:159], s[sgprNumWorkGroups1]    // s86 = s[sgprNumWorkGroups1] / s85
v_mul_f64 v[156:157], v[156:157], v[158:159]       // s86 = s[sgprNumWorkGroups1] / s85
v_cvt_u32_f64 v156, v[156:157]                     // s86 = s[sgprNumWorkGroups1] / s85
v_mul_lo_u32 v157, v156, s85                       // s86 = s[sgprNumWorkGroups1] / s85
v_sub_u32 v158, s[sgprNumWorkGroups1], v157        // s86 = s[sgprNumWorkGroups1] / s85
v_cmpx_ge_u32 exec, v158, s85                      // s86 = s[sgprNumWorkGroups1] / s85
v_add_u32 v156, v156, 1                            // s86 = s[sgprNumWorkGroups1] / s85
s_mov_b64 exec, -1                                 // Reset exec
s_nop 1 // hazscan: valu-exec-rwlane
v_readfirstlane_b32 s86, v156                      // quotient
s_mul_i32 s87, s85, s86                            // quotient * non-magic divisor
s_sub_u32 s87, s[sgprNumWorkGroups1], s87          // NumWorkGroups1=remainder
s_cmp_eq_u32 s87, 0                                // remainder == 0 ?
s_cmov_b32 s87, s85                                // remainder = WGM if remainder == 0
s_cmp_ge_u32 s88, s86                              // blockId >= numFullBlocks ?
s_cselect_b32 s86, s87, s85
v_cvt_f64_u32 v[156:157], s86                      // s[sgprWorkGroup0] = s89 / s86
v_rcp_f64 v[156:157], v[156:157]                   // s[sgprWorkGroup0] = s89 / s86
v_cvt_f64_u32 v[158:159], s89                      // s[sgprWorkGroup0] = s89 / s86
v_mul_f64 v[156:157], v[156:157], v[158:159]       // s[sgprWorkGroup0] = s89 / s86
v_cvt_u32_f64 v156, v[156:157]                     // s[sgprWorkGroup0] = s89 / s86
v_mul_lo_u32 v157, v156, s86                       // s[sgprWorkGroup0] = s89 / s86
v_sub_u32 v158, s89, v157                          // s[sgprWorkGroup0] = s89 / s86
v_cmpx_ge_u32 exec, v158, s86                      // s[sgprWorkGroup0] = s89 / s86
v_add_u32 v156, v156, 1                            // s[sgprWorkGroup0] = s89 / s86
s_mov_b64 exec, -1                                 // Reset exec
v_mul_lo_u32 v157, v156, s86                       // s[sgprWorkGroup0] = s89 / s86
v_sub_u32 v158, s89, v157                          // s[sgprWorkGroup0] = s89 / s86
v_readfirstlane_b32 s[sgprWorkGroup0], v156        // quotient
v_readfirstlane_b32 s[sgprWorkGroup1], v158        // remainder
s_mul_i32 s[sgprWorkGroup1], s[sgprWorkGroup0], s86 // quotient * non-magic divisor
s_sub_u32 s[sgprWorkGroup1], s89, s[sgprWorkGroup1] // WorkGroup1=remainder
s_mul_i32 s88, s88, s85                            // blockId * WGM
s_add_u32 s[sgprWorkGroup1], s[sgprWorkGroup1], s88 // wg1 += blockId * WGM
label_WGM_2:

/******************************************/
/* Begin setupPrefetchAcrossPersistentSubtileLoads */
/******************************************/
/* Compute shared offsets used by m0 in DTL loads */
v_lshrrev_b32 v156, 0x6, v[vgprSerial]             // Wave Id
s_mov_b32 s85, 128                                 // A: row offset
v_and_b32 v159, 0x1, v156                          // A: waveId % 2
v_lshrrev_b32 v160, 0x1, v156                      // A: waveId / 2
v_lshlrev_b32 v159, 0x3, v159                      // A: local row offset
v_mul_lo_u32 v160, s85, v160                       // A: wave row offset
v_add_u32 v157, v159, v160                         // A: row offset
s_mov_b32 s85, 128                                 // B: row offset
v_and_b32 v159, 0x1, v156                          // B: waveId % 2
v_lshrrev_b32 v160, 0x1, v156                      // B: waveId / 2
v_lshlrev_b32 v159, 0x3, v159                      // B: local row offset
v_mul_lo_u32 v160, s85, v160                       // B: wave row offset
v_add_u32 v158, v159, v160                         // B: row offset
v_lshlrev_b32 v157, 0x7, v157                      // Apply wave-specific offset for A
v_lshlrev_b32 v158, 0x7, v158                      // Apply wave-specific offset for B
s_nop 0                                            // Wait for VGPR to be ready
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrA], v157 // Store base LDS offset, will be modified
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrB], v158 // Store base LDS offset, will be modified
s_add_u32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], 0x8000
s_add_u32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], 73728
s_xor_b32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSwapB], s[sgprLocalWriteBaseAddrB], 73728
s_xor_b32 s[sgprSwapB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Compute shared offsets used by m0 in DTL loads */
v_lshrrev_b32 v156, 0x6, v[vgprSerial]             // Wave Id
v_lshlrev_b32 v156, 0xa, v156                      // Apply wave-specific common offset (1024) for A/B
s_nop 0                                            // Wait for VGPR to be ready
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrMXSA], v156 // Store base LDS offset, will be modified
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrMXSB], v156 // Store base LDS offset, will be modified
s_add_u32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], 0x10000
s_add_u32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], 0x11000
s_add_u32 s[sgprSwapMXSA], s[sgprLocalWriteBaseAddrMXSA], 73728
s_xor_b32 s[sgprSwapMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
s_add_u32 s[sgprSwapMXSB], s[sgprLocalWriteBaseAddrMXSB], 73728
s_xor_b32 s[sgprSwapMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s89, s[sgprWorkGroup0], 256           // WorkGroup[01] * roundup(MT/1)
s_mul_i32 s88, s[sgprWorkGroup0], 256              // WorkGroup[01] * roundup(MT/1)
s_sub_u32 s86, s[sgprSizeI], s88                   // numToEnd = size - WG*MT
s_min_u32 s86, s86, 256                            // min (numBlkToEnd, roundup(MT/1))
s_sub_u32 s86, s86, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s87, s86, s[sgprStrideA0I]            // numLine * stride
s_mul_i32 s86, s86, s[sgprStrideA0I]               // numLine * stride
s_add_u32 s86, s86, 128                            // + DepthU (one K step)
s_lshl_b32 s[sgprSrdA+2], s86, 0                   // buffer_load limit for A (tile-boundary, avoids 32-bit overflow) (multiple bpe)
s_mul_hi_u32 s89, s88, s[sgprStrideA0I]            // tlu=0, scaled tile-offset by stride
s_mul_i32 s88, s88, s[sgprStrideA0I]               // tlu=0, scaled tile-offset by stride
s_and_b32 s85, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s85, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadA_2
s_mul_i32 s86, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadA_End_2
s_add_u32 s86, s86, s[sgprAddressA+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s87, s[sgprAddressA+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdA:sgprSrdA+1], s[86:87], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[86:87], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xa0 // Load batchOffsetA from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdA+0], s[sgprSrdA+0], s86        // Add batch offset to A address (low)
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], s87       // Add batch offset to A address (high)
s_sub_u32 s[sgprSrdA+0], s[sgprSrdA+0], 0          // pre-pad to make room for possible pointer shift
s_subb_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // pre-pad to make room for possible pointer shift
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdA+0], s88, s[sgprSrdA+0]        // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdA+1], s89, s[sgprSrdA+1]       // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadA_End_2
label_StridedBatchedGemmLoadA_2:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s87, s[sgprStrideAK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s86, s[sgprStrideAK], s[sgprWorkGroup2]  // Stride*WG
s_add_u32 s88, s88, s86                            // accum wg term to tilestart
s_addc_u32 s89, s89, s87                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdA+0], s[sgprAddressA+0], s88    // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdA+1], s[sgprAddressA+1], s89   // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadA_End_2:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdA+3], Srd127_96                 // Set bits 127_96 in SRD
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s89, s[sgprWorkGroup0], 8             // WorkGroup[01] * roundup(MT/32)
s_mul_i32 s88, s[sgprWorkGroup0], 8                // WorkGroup[01] * roundup(MT/32)
s_add_u32 s86, s[sgprSizeI], 31                    // size + 32 - 1
s_lshr_b32 s86, s86, 5                             // roundup(size/32)
s_sub_u32 s86, s86, s88                            // numBlkToEnd = roundUp(size/32) - tileStart_blk
s_min_u32 s86, s86, 8                              // min (numBlkToEnd, roundup(MT/32))
s_sub_u32 s86, s86, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s87, s86, s[sgprStrideMXSA0I]         // numLine * stride
s_mul_i32 s86, s86, s[sgprStrideMXSA0I]            // numLine * stride
s_add_u32 s[sgprSrdMXSA+2], s86, s[sgprStrideMXSA0I] // (numLine+1)*span buffer_load limit for MXSA
s_mul_hi_u32 s89, s88, s[sgprStrideMXSA0I]         // tlu=0, scaled tile-offset by stride
s_mul_i32 s88, s88, s[sgprStrideMXSA0I]            // tlu=0, scaled tile-offset by stride
s_and_b32 s85, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s85, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadMXSA_2
s_mul_i32 s86, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadMXSA_End_2
s_add_u32 s86, s86, s[sgprAddressMXSA+0]           // Offsetting to the location [Lower half of address]
s_addc_u32 s87, s[sgprAddressMXSA+1], 0            // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdMXSA:sgprSrdMXSA+1], s[86:87], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[86:87], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xa8 // Load batchOffsetMXSA from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdMXSA+0], s[sgprSrdMXSA+0], s86  // Add batch offset to MXSA address (low)
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], s87 // Add batch offset to MXSA address (high)
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSA+0], s88, s[sgprSrdMXSA+0]  // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSA+1], s89, s[sgprSrdMXSA+1] // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadMXSA_End_2
label_StridedBatchedGemmLoadMXSA_2:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s87, s[sgprStrideMXSAK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s86, s[sgprStrideMXSAK], s[sgprWorkGroup2] // Stride*WG
s_add_u32 s88, s88, s86                            // accum wg term to tilestart
s_addc_u32 s89, s89, s87                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSA+0], s[sgprAddressMXSA+0], s88 // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSA+1], s[sgprAddressMXSA+1], s89 // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadMXSA_End_2:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdMXSA+3], Srd127_96              // Set bits 127_96 in SRD
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s89, s[sgprWorkGroup1], 256           // WorkGroup[01] * roundup(MT/1)
s_mul_i32 s88, s[sgprWorkGroup1], 256              // WorkGroup[01] * roundup(MT/1)
s_sub_u32 s86, s[sgprSizeJ], s88                   // numToEnd = size - WG*MT
s_min_u32 s86, s86, 256                            // min (numBlkToEnd, roundup(MT/1))
s_sub_u32 s86, s86, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s87, s86, s[sgprStrideB1J]            // numLine * stride
s_mul_i32 s86, s86, s[sgprStrideB1J]               // numLine * stride
s_add_u32 s86, s86, 128                            // + DepthU (one K step)
s_lshl_b32 s[sgprSrdB+2], s86, 0                   // buffer_load limit for B (tile-boundary, avoids 32-bit overflow) (multiple bpe)
s_mul_hi_u32 s89, s88, s[sgprStrideB1J]            // tlu=0, scaled tile-offset by stride
s_mul_i32 s88, s88, s[sgprStrideB1J]               // tlu=0, scaled tile-offset by stride
s_and_b32 s85, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s85, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadB_2
s_mul_i32 s86, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadB_End_2
s_add_u32 s86, s86, s[sgprAddressB+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s87, s[sgprAddressB+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdB:sgprSrdB+1], s[86:87], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[86:87], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xa8 // Load batchOffsetB from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdB+0], s[sgprSrdB+0], s86        // Add batch offset to B address (low)
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], s87       // Add batch offset to B address (high)
s_sub_u32 s[sgprSrdB+0], s[sgprSrdB+0], 0          // pre-pad to make room for possible pointer shift
s_subb_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // pre-pad to make room for possible pointer shift
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdB+0], s88, s[sgprSrdB+0]        // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdB+1], s89, s[sgprSrdB+1]       // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadB_End_2
label_StridedBatchedGemmLoadB_2:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s87, s[sgprStrideBK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s86, s[sgprStrideBK], s[sgprWorkGroup2]  // Stride*WG
s_add_u32 s88, s88, s86                            // accum wg term to tilestart
s_addc_u32 s89, s89, s87                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdB+0], s[sgprAddressB+0], s88    // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdB+1], s[sgprAddressB+1], s89   // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadB_End_2:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdB+3], Srd127_96                 // Set bits 127_96 in SRD
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s89, s[sgprWorkGroup1], 8             // WorkGroup[01] * roundup(MT/32)
s_mul_i32 s88, s[sgprWorkGroup1], 8                // WorkGroup[01] * roundup(MT/32)
s_add_u32 s86, s[sgprSizeJ], 31                    // size + 32 - 1
s_lshr_b32 s86, s86, 5                             // roundup(size/32)
s_sub_u32 s86, s86, s88                            // numBlkToEnd = roundUp(size/32) - tileStart_blk
s_min_u32 s86, s86, 8                              // min (numBlkToEnd, roundup(MT/32))
s_sub_u32 s86, s86, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s87, s86, s[sgprStrideMXSB1J]         // numLine * stride
s_mul_i32 s86, s86, s[sgprStrideMXSB1J]            // numLine * stride
s_add_u32 s[sgprSrdMXSB+2], s86, s[sgprStrideMXSB1J] // (numLine+1)*span buffer_load limit for MXSB
s_mul_hi_u32 s89, s88, s[sgprStrideMXSB1J]         // tlu=0, scaled tile-offset by stride
s_mul_i32 s88, s88, s[sgprStrideMXSB1J]            // tlu=0, scaled tile-offset by stride
s_and_b32 s85, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s85, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadMXSB_2
s_mul_i32 s86, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadMXSB_End_2
s_add_u32 s86, s86, s[sgprAddressMXSB+0]           // Offsetting to the location [Lower half of address]
s_addc_u32 s87, s[sgprAddressMXSB+1], 0            // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdMXSB:sgprSrdMXSB+1], s[86:87], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[86:87], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xa8 // Load batchOffsetMXSB from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdMXSB+0], s[sgprSrdMXSB+0], s86  // Add batch offset to MXSB address (low)
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], s87 // Add batch offset to MXSB address (high)
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSB+0], s88, s[sgprSrdMXSB+0]  // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSB+1], s89, s[sgprSrdMXSB+1] // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadMXSB_End_2
label_StridedBatchedGemmLoadMXSB_2:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s87, s[sgprStrideMXSBK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s86, s[sgprStrideMXSBK], s[sgprWorkGroup2] // Stride*WG
s_add_u32 s88, s88, s86                            // accum wg term to tilestart
s_addc_u32 s89, s89, s87                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSB+0], s[sgprAddressMXSB+0], s88 // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSB+1], s[sgprAddressMXSB+1], s89 // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadMXSB_End_2:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdMXSB+3], Srd127_96              // Set bits 127_96 in SRD
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s59 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s72 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s73 offen offset:0 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 8192
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s74 offen offset:0 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 10240
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s75 offen offset:0 lds // grBaseId = 5, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 12288
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s76 offen offset:0 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 14336
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s77 offen offset:0 lds // grBaseId = 7, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s78 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s79 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s80 offen offset:0 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8192
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s81 offen offset:0 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 10240
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s82 offen offset:0 lds // grBaseId = 5, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12288
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s83 offen offset:0 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 14336
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s84 offen offset:0 lds // grBaseId = 7, i= 0
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v11, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
s_mov_b32 s[sgprPersistentPrefetchState], 1        // Subtile PAP: first PRELOOP GR group prefetched

/******************************************/
/* End setupPrefetchAcrossPersistentSubtileLoads */
/******************************************/
v_readfirstlane_b32 s[sgprWorkGroup0], v153        // restore current WorkGroup0 after PAP
v_readfirstlane_b32 s[sgprWorkGroup1], v154        // restore current WorkGroup1 after PAP
v_readfirstlane_b32 s[sgprWorkGroup2], v155        // restore current WorkGroup2 after PAP
label_PersistentSkipSubtilePrefetch_1:
v_mfma_scale_f32_16x16x128_f8f6f4 acc[156:159], v[76:83], v[116:123], acc[156:159], v148, v151 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,4] += A[7,K=0] * B[4,K=0]
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v2, v2, v3
v_mfma_scale_f32_16x16x128_f8f6f4 acc[188:191], v[76:83], v[124:131], acc[188:191], v148, v151 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,5] += A[7,K=0] * B[5,K=0]
v_xor_b32 v4, v4, v5
/* Emit code to swap B LR vgpr offsets */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[220:223], v[76:83], v[132:139], acc[220:223], v148, v152 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,6] += A[7,K=0] * B[6,K=0]
v_xor_b32 v7, v7, v8
v_xor_b32 v9, v9, v10
v_mfma_scale_f32_16x16x128_f8f6f4 acc[252:255], v[76:83], v[140:147], acc[252:255], v148, v152 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,7] += A[7,K=0] * B[7,K=0]
/* NLL_C0 end */
label_SkipToEnd:

// numIterL = LOCAL_SPLITU * min(sizeL % LOCAL_DEPTHU, DEPTHU / LOCAL_SPLITU)
s_and_b32 s[sgprLoopCounterL], 127, s[sgprSizesSum+0] // s[sgprLoopCounterL] = s[sgprSizesSum+0] % 128
s_cmp_eq_u32 s[sgprLoopCounterL], 0                // numIterL == 0
s_mov_b32 s[sgprOrigLoopCounter], 0                // repurpose to count each localRead increment
s_cbranch_scc1 label_SkipTailLoopL                 // skip to end of tail loop b/c numIter==0

/* Tighten Srd{A,B}+2 for tail loop: -= (DepthU - roundUp(K_rem,1)) * bpe (* K-row stride when TLU=1) */
s_sub_u32 s86, 128, s[sgprLoopCounterL]            // delta_K = DepthU - K_rem
s_lshl_b32 s87, s86, 0                             // delta_bytes (multiple bpe)
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], s87        // SrdA+2 -= delta_bytes (tail-loop tight)
s_lshl_b32 s87, s86, 0                             // delta_bytes (multiple bpe)
s_sub_u32 s[sgprSrdB+2], s[sgprSrdB+2], s87        // SrdB+2 -= delta_bytes (tail-loop tight)
s_bitcmp1_b32 s[sgprSizesSum+0], 7                 // dual-period tail: test completed-DepthU parity for scale LDS
s_cbranch_scc0 label_SubtileTailScalePhased        // even completed DepthU count: scale LDS halves already in phase
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
/* Emit code to swap MXSB GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
label_SubtileTailScalePhased:
/* TAILLOOP */
v_and_b32 v153, 63, v[vgprSerial]                  // tail_kReg = Serial & 63 (Serial % 64)
v_lshrrev_b32 v153, 4, v153                        // tail_kReg >>= 4 (tail_kReg / 16)
v_lshlrev_b32 v154, 5, v153                        // laneK_0 = tail_kReg << 5 (tail_kReg * 32)
v_sub_i32 v155, s[sgprLoopCounterL], v154          // diff = rem - laneK_0 (shared across all subIterK)
/* TAILLOOP start */
/* partition=0 subIterK=0 */
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s59 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s72 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s73 offen offset:0 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 8192
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s74 offen offset:0 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 10240
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s75 offen offset:0 lds // grBaseId = 5, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 12288
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s76 offen offset:0 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrA], 14336
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], s77 offen offset:0 lds // grBaseId = 7, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s78 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 4096
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s79 offen offset:0 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6144
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s80 offen offset:0 lds // grBaseId = 3, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8192
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s81 offen offset:0 lds // grBaseId = 4, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 10240
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s82 offen offset:0 lds // grBaseId = 5, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 12288
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s83 offen offset:0 lds // grBaseId = 6, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 14336
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v6, s[sgprSrdB:sgprSrdB+3], s84 offen offset:0 lds // grBaseId = 7, i= 0
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v11, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
s_nop 0 // hazscan: m0-ldsdma
buffer_load_dwordx4 v14, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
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
ds_read_b128 v[100:103], v7 offset:4096            // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[104:107], v9 offset:4096            // SubtileB[2, 0] subIterK=0 read=1
ds_read_b128 v[108:111], v7 offset:6144            // SubtileB[3, 0] subIterK=0 read=0
ds_read_b128 v[112:115], v9 offset:6144            // SubtileB[3, 0] subIterK=0 read=1
ds_read_b32 v17, v12 offset:0                      // scaleMXSA[group0,K=0]: load 4B from LDS
ds_read_b32 v18, v12 offset:256                    // scaleMXSA[group1,K=0]: load 4B from LDS
ds_read_b32 v149, v15 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
ds_read_b32 v150, v15 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
ds_read_b128 v[116:119], v7 offset:8192            // SubtileB[4, 0] subIterK=0 read=0
ds_read_b128 v[120:123], v9 offset:8192            // SubtileB[4, 0] subIterK=0 read=1
ds_read_b128 v[124:127], v7 offset:10240           // SubtileB[5, 0] subIterK=0 read=0
ds_read_b128 v[128:131], v9 offset:10240           // SubtileB[5, 0] subIterK=0 read=1
ds_read_b128 v[132:135], v7 offset:12288           // SubtileB[6, 0] subIterK=0 read=0
ds_read_b128 v[136:139], v9 offset:12288           // SubtileB[6, 0] subIterK=0 read=1
ds_read_b128 v[140:143], v7 offset:14336           // SubtileB[7, 0] subIterK=0 read=0
ds_read_b128 v[144:147], v9 offset:14336           // SubtileB[7, 0] subIterK=0 read=1
ds_read_b32 v151, v15 offset:512                   // scaleMXSB[group2,K=0]: load 4B from LDS
ds_read_b32 v152, v15 offset:768                   // scaleMXSB[group3,K=0]: load 4B from LDS
ds_read_b128 v[52:55], v2 offset:8192              // SubtileA[4, 0] subIterK=0 read=0
ds_read_b128 v[56:59], v4 offset:8192              // SubtileA[4, 0] subIterK=0 read=1
ds_read_b128 v[60:63], v2 offset:10240             // SubtileA[5, 0] subIterK=0 read=0
ds_read_b128 v[64:67], v4 offset:10240             // SubtileA[5, 0] subIterK=0 read=1
ds_read_b128 v[68:71], v2 offset:12288             // SubtileA[6, 0] subIterK=0 read=0
ds_read_b128 v[72:75], v4 offset:12288             // SubtileA[6, 0] subIterK=0 read=1
ds_read_b128 v[76:79], v2 offset:14336             // SubtileA[7, 0] subIterK=0 read=0
ds_read_b128 v[80:83], v4 offset:14336             // SubtileA[7, 0] subIterK=0 read=1
ds_read_b32 v19, v12 offset:512                    // scaleMXSA[group2,K=0]: load 4B from LDS
ds_read_b32 v148, v12 offset:768                   // scaleMXSA[group3,K=0]: load 4B from LDS
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_cmp_lt_i32 s[86:87], v155, 1                     // mask: diff < 1 (laneK_0 >= rem)
s_nop 1 // hazscan: valu-sgpr-valu
v_cndmask_b32 v153, -1, 0, s[86:87]                // mask = (diff < 1) ? 0 : -1
v_and_b32 v17, v17, v153                           // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v18, v18, v153                           // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v19, v19, v153                           // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v148, v148, v153                         // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v149, v149, v153                         // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v150, v150, v153                         // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v151, v151, v153                         // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v152, v152, v153                         // mask scale vgpr (reuse A/B mask, subIterK=0)
s_bitcmp1_b32 s[sgprSizesSum+0], 7                 // dual-period tail: test completed-DepthU parity
s_cbranch_scc0 label_SubtileTailScalePhase0_k0     // even completed DepthU count: tail owns phase 0
v_lshrrev_b32 v17, 16, v17                         // odd count: advance scale dword to phase 1
v_lshrrev_b32 v18, 16, v18                         // odd count: advance scale dword to phase 1
v_lshrrev_b32 v19, 16, v19                         // odd count: advance scale dword to phase 1
v_lshrrev_b32 v148, 16, v148                       // odd count: advance scale dword to phase 1
v_lshrrev_b32 v149, 16, v149                       // odd count: advance scale dword to phase 1
v_lshrrev_b32 v150, 16, v150                       // odd count: advance scale dword to phase 1
v_lshrrev_b32 v151, 16, v151                       // odd count: advance scale dword to phase 1
v_lshrrev_b32 v152, 16, v152                       // odd count: advance scale dword to phase 1
label_SubtileTailScalePhase0_k0:
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[84:91], acc[0:3], v17, v149 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[32:35], v[20:27], v[92:99], acc[32:35], v17, v149 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[64:67], v[20:27], v[100:107], acc[64:67], v17, v150 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[96:99], v[20:27], v[108:115], acc[96:99], v17, v150 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,3] += A[0,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[84:91], acc[4:7], v17, v149 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,0] += A[1,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[36:39], v[28:35], v[92:99], acc[36:39], v17, v149 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,1] += A[1,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[68:71], v[28:35], v[100:107], acc[68:71], v17, v150 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,2] += A[1,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[100:103], v[28:35], v[108:115], acc[100:103], v17, v150 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,3] += A[1,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[84:91], acc[8:11], v18, v149 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,0] += A[2,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[40:43], v[36:43], v[92:99], acc[40:43], v18, v149 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,1] += A[2,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[72:75], v[36:43], v[100:107], acc[72:75], v18, v150 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,2] += A[2,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[104:107], v[36:43], v[108:115], acc[104:107], v18, v150 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,3] += A[2,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[12:15], v[44:51], v[84:91], acc[12:15], v18, v149 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,0] += A[3,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[44:47], v[44:51], v[92:99], acc[44:47], v18, v149 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,1] += A[3,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[76:79], v[44:51], v[100:107], acc[76:79], v18, v150 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,2] += A[3,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[108:111], v[44:51], v[108:115], acc[108:111], v18, v150 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,3] += A[3,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[128:131], v[20:27], v[116:123], acc[128:131], v17, v151 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,4] += A[0,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[160:163], v[20:27], v[124:131], acc[160:163], v17, v151 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,5] += A[0,K=0] * B[5,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[192:195], v[20:27], v[132:139], acc[192:195], v17, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,6] += A[0,K=0] * B[6,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[224:227], v[20:27], v[140:147], acc[224:227], v17, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,7] += A[0,K=0] * B[7,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[132:135], v[28:35], v[116:123], acc[132:135], v17, v151 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,4] += A[1,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[164:167], v[28:35], v[124:131], acc[164:167], v17, v151 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,5] += A[1,K=0] * B[5,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[196:199], v[28:35], v[132:139], acc[196:199], v17, v152 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,6] += A[1,K=0] * B[6,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[228:231], v[28:35], v[140:147], acc[228:231], v17, v152 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[1,7] += A[1,K=0] * B[7,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[136:139], v[36:43], v[116:123], acc[136:139], v18, v151 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,4] += A[2,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[168:171], v[36:43], v[124:131], acc[168:171], v18, v151 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,5] += A[2,K=0] * B[5,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[200:203], v[36:43], v[132:139], acc[200:203], v18, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,6] += A[2,K=0] * B[6,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[232:235], v[36:43], v[140:147], acc[232:235], v18, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[2,7] += A[2,K=0] * B[7,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[140:143], v[44:51], v[116:123], acc[140:143], v18, v151 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,4] += A[3,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[172:175], v[44:51], v[124:131], acc[172:175], v18, v151 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,5] += A[3,K=0] * B[5,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[204:207], v[44:51], v[132:139], acc[204:207], v18, v152 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,6] += A[3,K=0] * B[6,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[236:239], v[44:51], v[140:147], acc[236:239], v18, v152 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[3,7] += A[3,K=0] * B[7,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[16:19], v[52:59], v[84:91], acc[16:19], v19, v149 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,0] += A[4,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[48:51], v[52:59], v[92:99], acc[48:51], v19, v149 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,1] += A[4,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[80:83], v[52:59], v[100:107], acc[80:83], v19, v150 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,2] += A[4,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[112:115], v[52:59], v[108:115], acc[112:115], v19, v150 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,3] += A[4,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[20:23], v[60:67], v[84:91], acc[20:23], v19, v149 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,0] += A[5,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[52:55], v[60:67], v[92:99], acc[52:55], v19, v149 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,1] += A[5,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[84:87], v[60:67], v[100:107], acc[84:87], v19, v150 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,2] += A[5,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[116:119], v[60:67], v[108:115], acc[116:119], v19, v150 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,3] += A[5,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[24:27], v[68:75], v[84:91], acc[24:27], v148, v149 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,0] += A[6,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[56:59], v[68:75], v[92:99], acc[56:59], v148, v149 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,1] += A[6,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[88:91], v[68:75], v[100:107], acc[88:91], v148, v150 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,2] += A[6,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[120:123], v[68:75], v[108:115], acc[120:123], v148, v150 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,3] += A[6,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[28:31], v[76:83], v[84:91], acc[28:31], v148, v149 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,0] += A[7,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[60:63], v[76:83], v[92:99], acc[60:63], v148, v149 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,1] += A[7,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[92:95], v[76:83], v[100:107], acc[92:95], v148, v150 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,2] += A[7,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[124:127], v[76:83], v[108:115], acc[124:127], v148, v150 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,3] += A[7,K=0] * B[3,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[144:147], v[52:59], v[116:123], acc[144:147], v19, v151 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,4] += A[4,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[176:179], v[52:59], v[124:131], acc[176:179], v19, v151 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,5] += A[4,K=0] * B[5,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[208:211], v[52:59], v[132:139], acc[208:211], v19, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,6] += A[4,K=0] * B[6,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[240:243], v[52:59], v[140:147], acc[240:243], v19, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[4,7] += A[4,K=0] * B[7,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[148:151], v[60:67], v[116:123], acc[148:151], v19, v151 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,4] += A[5,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[180:183], v[60:67], v[124:131], acc[180:183], v19, v151 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,5] += A[5,K=0] * B[5,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[212:215], v[60:67], v[132:139], acc[212:215], v19, v152 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,6] += A[5,K=0] * B[6,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[244:247], v[60:67], v[140:147], acc[244:247], v19, v152 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[5,7] += A[5,K=0] * B[7,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[152:155], v[68:75], v[116:123], acc[152:155], v148, v151 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,4] += A[6,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[184:187], v[68:75], v[124:131], acc[184:187], v148, v151 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,5] += A[6,K=0] * B[5,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[216:219], v[68:75], v[132:139], acc[216:219], v148, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,6] += A[6,K=0] * B[6,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[248:251], v[68:75], v[140:147], acc[248:251], v148, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[6,7] += A[6,K=0] * B[7,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[156:159], v[76:83], v[116:123], acc[156:159], v148, v151 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,4] += A[7,K=0] * B[4,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[188:191], v[76:83], v[124:131], acc[188:191], v148, v151 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,5] += A[7,K=0] * B[5,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[220:223], v[76:83], v[132:139], acc[220:223], v148, v152 op_sel:[1,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,6] += A[7,K=0] * B[6,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[252:255], v[76:83], v[140:147], acc[252:255], v148, v152 op_sel:[1,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[7,7] += A[7,K=0] * B[7,K=0]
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
.set sgprSubtileMGuard, 48
.set sgprSubtileNGuard, 49
/*  ===============================================================  */
/*  =================== Start of post-loop code ===================  */
/*  ===============================================================  */
/* ValuC range: [4-260),  */
.set vgprValuC, 4
label_Summation_End_2:
.set sgprSrdA, UNDEF
.set sgprSrdB, UNDEF
.set sgprSrdMXSA, UNDEF
.set sgprSrdMXSB, UNDEF
/* load store sgprs */
.set sgprAddressScaleA, 12
.set sgprAddressScaleB, 14
/* Check if custom structure pointer is null */
s_and_b32 s50, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s50, 2                                // ArgType == 2 ?
s_cbranch_scc1 label_LoadExternalEpilogueStruct    // branch if ArgType == 2
s_load_dwordx4 s[12:15], s[sgprKernArgAddress:sgprKernArgAddress+1], 128 // 128
s_branch label_LoadExternalEpilogueStructEnd
label_LoadExternalEpilogueStruct:
label_LoadExternalEpilogueStructEnd:
.set sgprSrdC, 60
.set sgprSrdD, 52

/* Mapping of Acc register -> C Vgpr register */
s_nop 1                                            // alpha >= numSgprPreload, wait for kern args before
s_and_b32 s50, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s50, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_RegularSrdInitializationD
s_branch label_GeneralBatchedGemmSrdInitiationD    // DP-only: synchronizer always present, skip flag check
label_RegularSrdInitializationD:  /// Regular SRD initialization for non-General Batched GEMM for D
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], s[sgprAddressD+0:sgprAddressD+0+1] // init SRD base address
s_branch label_GeneralBatchedGemmSrdInitiationD_End
label_GeneralBatchedGemmSrdInitiationD:  /// Handling General Batched GEMM SRD initialization
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], 0            // init SRD to 0
label_GeneralBatchedGemmSrdInitiationD_End:  /// End of handling General Batched GEMM SRD initialization
s_mov_b32 s[sgprSrdD+2], BufferOOB
s_mov_b32 s[sgprSrdD+3], Srd127_96                 // Set bits 127_96 in post-loop SRD

s_and_b32 s50, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s50, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_RegularSrdInitializationC
s_branch label_GeneralBatchedGemmSrdInitiationC    // DP-only: synchronizer always present, skip flag check
label_RegularSrdInitializationC:  /// Regular SRD initialization for non-General Batched GEMM for C
s_mov_b64 s[sgprSrdC+0:sgprSrdC+0+1], s[sgprAddressC+0:sgprAddressC+0+1] // init SRD base address
s_branch label_GeneralBatchedGemmSrdInitiationC_End
label_GeneralBatchedGemmSrdInitiationC:  /// Handling General Batched GEMM SRD initialization
s_mov_b64 s[sgprSrdC+0:sgprSrdC+0+1], 0            // init SRD to 0
label_GeneralBatchedGemmSrdInitiationC_End:  /// End of handling General Batched GEMM SRD initialization
s_mov_b32 s[sgprSrdC+2], BufferOOB
s_mov_b32 s[sgprSrdC+3], Srd127_96                 // Set bits 127_96 in post-loop SRD


s_mul_i32 s66, MT1, s[sgprWorkGroup1]              // <- wg1*MT1
s_mul_hi_u32 s65, s66, s[sgprStrideC1J]            // ScaleC s66 by Stride
s_mul_i32 s64, s66, s[sgprStrideC1J]               // ScaleC s66 by Stride
s_lshl_b64 s[64:65], s[64:65], 1                   // scale by bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s64        // add lo to SRD
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], s65       // add hi to SRD
s_mul_hi_u32 s65, s66, s[sgprStrideD1J]            // ScaleD s66 by Stride
s_mul_i32 s64, s66, s[sgprStrideD1J]               // ScaleD s66 by Stride
s_lshl_b64 s[64:65], s[64:65], 1                   // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s64        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s65       // add hi to SRD

s_and_b32 s50, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s50, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadC
s_branch label_GeneralBatchedGemmLoadC             // General batched output uses the pointer array
label_StridedBatchedGemmLoadC:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s65, s[sgprWorkGroup2], s[sgprStrideCK] // ScaleC s[sgprWorkGroup2] by Stride
s_mul_i32 s64, s[sgprWorkGroup2], s[sgprStrideCK]  // ScaleC s[sgprWorkGroup2] by Stride
s_lshl_b64 s[64:65], s[64:65], 1                   // scale by bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s64        // add lo to SRD
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], s65       // add hi to SRD
s_branch label_GeneralBatchedGemmLoadC_End
label_GeneralBatchedGemmLoadC:  /// Computing the Batch Matrix's base address for General Batched GEMM
s_mul_i32 s64, 8, s[sgprWorkGroup2]                // Compute stride in bytes into Pointer Array
s_add_u32 s64, s64, s[sgprAddressC+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s65, s[sgprAddressC+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[64:65], s[64:65], 0               // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for the Matrix Address Load from the Pointer Array
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s64        // Offsetting within the Batch Matrix [Lower half of address]
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], s65       // Offsetting within the Batch Matrix [Higher half of address]
s_load_dwordx2 s[64:65], s[sgprKernArgAddress:sgprKernArgAddress+1], 0x98 // Load batchOffsetC from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s64        // Add matrix address to SRD (low)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], s65       // Add matrix address to SRD (high)
label_GeneralBatchedGemmLoadC_End:  /// End of label GeneralBatchedGemmLoadC
s_and_b32 s50, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s50, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadD
s_branch label_GeneralBatchedGemmLoadD             // General batched output uses the pointer array
label_StridedBatchedGemmLoadD:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s65, s[sgprWorkGroup2], s[sgprStrideDK] // ScaleD s[sgprWorkGroup2] by Stride
s_mul_i32 s64, s[sgprWorkGroup2], s[sgprStrideDK]  // ScaleD s[sgprWorkGroup2] by Stride
s_lshl_b64 s[64:65], s[64:65], 1                   // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s64        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s65       // add hi to SRD
s_branch label_GeneralBatchedGemmLoadD_End
label_GeneralBatchedGemmLoadD:  /// Computing the Batch Matrix's base address for General Batched GEMM
s_mul_i32 s64, 8, s[sgprWorkGroup2]                // Compute stride in bytes into Pointer Array
s_add_u32 s64, s64, s[sgprAddressD+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s65, s[sgprAddressD+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[64:65], s[64:65], 0               // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for the Matrix Address Load from the Pointer Array
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s64        // Offsetting within the Batch Matrix [Lower half of address]
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s65       // Offsetting within the Batch Matrix [Higher half of address]
s_load_dwordx2 s[64:65], s[sgprKernArgAddress:sgprKernArgAddress+1], 0x90 // Load batchOffsetD from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s64        // Add matrix address to SRD (low)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s65       // Add matrix address to SRD (high)
label_GeneralBatchedGemmLoadD_End:  /// End of label GeneralBatchedGemmLoadD


/* not-LocalSplitU: global write indices */
/* computeStoreVgprs */
v_lshrrev_b32 v6, 6, v[vgprSerial]                 // 6 = Serial / 64
v_lshrrev_b32 v7, 1, v6                            // 7 = 6 / 2
v_lshlrev_b32 v2, 7, v7                            // wave coordination offset 1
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
s_mul_i32 s50, 256, s[sgprWorkGroup0]              // wgp0 * MT0
v_add_u32 v1, s50, v1                              // coord 0 = (tid0/MI_m)*4 + waveG0*MIB_m + MT0*SG0
s_mul_i32 s50, 256, s[sgprWorkGroup1]              // wgp1 * MT1
v_add_u32 v2, s50, v2                              // coord 1 = (tid0%MI_m) + waveG1*MIB_n + MT1*SG1

/******************************************/
/* Global Write Elements                  */
/******************************************/
s_waitcnt lgkmcnt(0)                               // wait for 16 bytes of kern args.
.set sgprAddressScaleA, UNDEF
.set sgprAddressScaleB, UNDEF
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

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=56 */

/* UseSubtileImpl NonEdge guards: numValidD1Steps (MatrixInstM=16) and numValid16NBlocks */
v_readfirstlane_b32 s12, v[vgprSerial]             // lane 0 serial of this wave
s_lshr_b32 s12, s12, 6                             // waveId = serial >> 6
s_lshr_b32 s13, s12, 1                             // waveIdN = waveId >> log2(numWavesM=2)
s_and_b32 s12, s12, 1                              // waveIdM = waveId & (numWavesM-1=1)
/* M-guard: numValidD1Steps = min(ceil(max(validM-waveBase,0)/16), MIWaveTile[0]=8) */
s_mul_i32 s[sgprSubtileMGuard], s[sgprWorkGroup0], 256 // WG0 * MT0
s_mul_i32 s12, s12, 128                            // waveBase = waveIdM * waveGroupM(128)
s_add_u32 s12, s12, s[sgprSubtileMGuard]           // totalMOffset = waveBase + WG0*MT0
s_sub_u32 s[sgprSubtileMGuard], s[sgprSizeI], s12  // validM_wave = SizeI - totalMOffset; SCC=1 if OOB
s_cselect_b32 s[sgprSubtileMGuard], 0, s[sgprSubtileMGuard] // remainder = 0 if OOB
s_min_u32 s12, s[sgprSubtileMGuard], 128           // validM_wave = min(remainder, waveGroupM=128) (precomputed for exec mask)
s_add_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 15 // ceil: remainder + (16-1)
s_lshr_b32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 4 // numValidD1Steps = ceil(remainder / 16)
s_min_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 8 // clamp to MIWaveTile[0]=8
/* N-guard: numValid16NBlocks = min(max(validN-waveBaseN,0), waveGroupN=128) >> 4 */
s_mul_i32 s[sgprSubtileNGuard], s[sgprWorkGroup1], 256 // WG1 * MT1
s_sub_u32 s[sgprSubtileNGuard], s[sgprSizeJ], s[sgprSubtileNGuard] // validN = SizeJ - WG1*MT1
s_mul_i32 s13, s13, 128                            // waveBaseN = waveIdN * waveGroupN(128)
s_sub_u32 s[sgprSubtileNGuard], s[sgprSubtileNGuard], s13 // validN - waveBaseN; SCC=1 if OOB
s_cselect_b32 s[sgprSubtileNGuard], 0, s[sgprSubtileNGuard] // validN_wave = 0 if OOB
s_sub_u32 s13, s[sgprSubtileNGuard], 128           // validN_wave - waveGroupN; SCC=1 if validN_wave < waveGroupN
s_cselect_b32 s[sgprSubtileNGuard], s[sgprSubtileNGuard], 128 // min(validN_wave, waveGroupN)
/* SubtileStoreAlign8: SubtileNGuard stores clamped (not >>4) for arbitrary N mask */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (0,1,0,0:vw4); (0,2,0,0:vw4); (0,3,0,0:vw4); (0,4,0,0:vw4); (0,5,0,0:vw4); (0,6,0,0:vw4); (0,7,0,0:vw4); (1,0,0,0:vw4); (1,1,0,0:vw4); (1,2,0,0:vw4); (1,3,0,0:vw4); (1,4,0,0:vw4); (1,5,0,0:vw4); (1,6,0,0:vw4); (1,7,0,0:vw4); (2,0,0,0:vw4); (2,1,0,0:vw4); (2,2,0,0:vw4); (2,3,0,0:vw4); (2,4,0,0:vw4); (2,5,0,0:vw4); (2,6,0,0:vw4); (2,7,0,0:vw4); (3,0,0,0:vw4); (3,1,0,0:vw4); (3,2,0,0:vw4); (3,3,0,0:vw4); (3,4,0,0:vw4); (3,5,0,0:vw4); (3,6,0,0:vw4); (3,7,0,0:vw4); (4,0,0,0:vw4); (4,1,0,0:vw4); (4,2,0,0:vw4); (4,3,0,0:vw4); (4,4,0,0:vw4); (4,5,0,0:vw4); (4,6,0,0:vw4); (4,7,0,0:vw4); (5,0,0,0:vw4); (5,1,0,0:vw4); (5,2,0,0:vw4); (5,3,0,0:vw4); (5,4,0,0:vw4); (5,5,0,0:vw4); (5,6,0,0:vw4); (5,7,0,0:vw4); (6,0,0,0:vw4); (6,1,0,0:vw4); (6,2,0,0:vw4); (6,3,0,0:vw4); (6,4,0,0:vw4); (6,5,0,0:vw4); (6,6,0,0:vw4); (6,7,0,0:vw4) */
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
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
/* (d1,vc1,d0,vc0)=(3,0,1,0) */
/* (d1,vc1,d0,vc0)=(3,0,2,0) */
/* (d1,vc1,d0,vc0)=(3,0,3,0) */
/* (d1,vc1,d0,vc0)=(3,0,4,0) */
/* (d1,vc1,d0,vc0)=(3,0,5,0) */
/* (d1,vc1,d0,vc0)=(3,0,6,0) */
/* (d1,vc1,d0,vc0)=(3,0,7,0) */
/* (d1,vc1,d0,vc0)=(4,0,0,0) */
/* (d1,vc1,d0,vc0)=(4,0,1,0) */
/* (d1,vc1,d0,vc0)=(4,0,2,0) */
/* (d1,vc1,d0,vc0)=(4,0,3,0) */
/* (d1,vc1,d0,vc0)=(4,0,4,0) */
/* (d1,vc1,d0,vc0)=(4,0,5,0) */
/* (d1,vc1,d0,vc0)=(4,0,6,0) */
/* (d1,vc1,d0,vc0)=(4,0,7,0) */
/* (d1,vc1,d0,vc0)=(5,0,0,0) */
/* (d1,vc1,d0,vc0)=(5,0,1,0) */
/* (d1,vc1,d0,vc0)=(5,0,2,0) */
/* (d1,vc1,d0,vc0)=(5,0,3,0) */
/* (d1,vc1,d0,vc0)=(5,0,4,0) */
/* (d1,vc1,d0,vc0)=(5,0,5,0) */
/* (d1,vc1,d0,vc0)=(5,0,6,0) */
/* (d1,vc1,d0,vc0)=(5,0,7,0) */
/* (d1,vc1,d0,vc0)=(6,0,0,0) */
/* (d1,vc1,d0,vc0)=(6,0,1,0) */
/* (d1,vc1,d0,vc0)=(6,0,2,0) */
/* (d1,vc1,d0,vc0)=(6,0,3,0) */
/* (d1,vc1,d0,vc0)=(6,0,4,0) */
/* (d1,vc1,d0,vc0)=(6,0,5,0) */
/* (d1,vc1,d0,vc0)=(6,0,6,0) */
/* (d1,vc1,d0,vc0)=(6,0,7,0) */
v_add_lshl_u32 v9, v5, v1, 1                       // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=1, coord0Vgpr=1 (multiple bpe)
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
v_accvgpr_read_b32 v[vgprValuC+112], acc96         // copy acc to vreg[96]
v_accvgpr_read_b32 v[vgprValuC+113], acc97         // copy acc to vreg[97]
v_accvgpr_read_b32 v[vgprValuC+114], acc98         // copy acc to vreg[98]
v_accvgpr_read_b32 v[vgprValuC+115], acc99         // copy acc to vreg[99]
v_accvgpr_read_b32 v[vgprValuC+116], acc100        // copy acc to vreg[100]
v_accvgpr_read_b32 v[vgprValuC+117], acc101        // copy acc to vreg[101]
v_accvgpr_read_b32 v[vgprValuC+118], acc102        // copy acc to vreg[102]
v_accvgpr_read_b32 v[vgprValuC+119], acc103        // copy acc to vreg[103]
v_accvgpr_read_b32 v[vgprValuC+120], acc104        // copy acc to vreg[104]
v_accvgpr_read_b32 v[vgprValuC+121], acc105        // copy acc to vreg[105]
v_accvgpr_read_b32 v[vgprValuC+122], acc106        // copy acc to vreg[106]
v_accvgpr_read_b32 v[vgprValuC+123], acc107        // copy acc to vreg[107]
v_accvgpr_read_b32 v[vgprValuC+124], acc108        // copy acc to vreg[108]
v_accvgpr_read_b32 v[vgprValuC+125], acc109        // copy acc to vreg[109]
v_accvgpr_read_b32 v[vgprValuC+126], acc110        // copy acc to vreg[110]
v_accvgpr_read_b32 v[vgprValuC+127], acc111        // copy acc to vreg[111]
v_accvgpr_read_b32 v[vgprValuC+128], acc112        // copy acc to vreg[112]
v_accvgpr_read_b32 v[vgprValuC+129], acc113        // copy acc to vreg[113]
v_accvgpr_read_b32 v[vgprValuC+130], acc114        // copy acc to vreg[114]
v_accvgpr_read_b32 v[vgprValuC+131], acc115        // copy acc to vreg[115]
v_accvgpr_read_b32 v[vgprValuC+132], acc116        // copy acc to vreg[116]
v_accvgpr_read_b32 v[vgprValuC+133], acc117        // copy acc to vreg[117]
v_accvgpr_read_b32 v[vgprValuC+134], acc118        // copy acc to vreg[118]
v_accvgpr_read_b32 v[vgprValuC+135], acc119        // copy acc to vreg[119]
v_accvgpr_read_b32 v[vgprValuC+136], acc120        // copy acc to vreg[120]
v_accvgpr_read_b32 v[vgprValuC+137], acc121        // copy acc to vreg[121]
v_accvgpr_read_b32 v[vgprValuC+138], acc122        // copy acc to vreg[122]
v_accvgpr_read_b32 v[vgprValuC+139], acc123        // copy acc to vreg[123]
v_accvgpr_read_b32 v[vgprValuC+140], acc124        // copy acc to vreg[124]
v_accvgpr_read_b32 v[vgprValuC+141], acc125        // copy acc to vreg[125]
v_accvgpr_read_b32 v[vgprValuC+142], acc126        // copy acc to vreg[126]
v_accvgpr_read_b32 v[vgprValuC+143], acc127        // copy acc to vreg[127]
v_accvgpr_read_b32 v[vgprValuC+144], acc128        // copy acc to vreg[128]
v_accvgpr_read_b32 v[vgprValuC+145], acc129        // copy acc to vreg[129]
v_accvgpr_read_b32 v[vgprValuC+146], acc130        // copy acc to vreg[130]
v_accvgpr_read_b32 v[vgprValuC+147], acc131        // copy acc to vreg[131]
v_accvgpr_read_b32 v[vgprValuC+148], acc132        // copy acc to vreg[132]
v_accvgpr_read_b32 v[vgprValuC+149], acc133        // copy acc to vreg[133]
v_accvgpr_read_b32 v[vgprValuC+150], acc134        // copy acc to vreg[134]
v_accvgpr_read_b32 v[vgprValuC+151], acc135        // copy acc to vreg[135]
v_accvgpr_read_b32 v[vgprValuC+152], acc136        // copy acc to vreg[136]
v_accvgpr_read_b32 v[vgprValuC+153], acc137        // copy acc to vreg[137]
v_accvgpr_read_b32 v[vgprValuC+154], acc138        // copy acc to vreg[138]
v_accvgpr_read_b32 v[vgprValuC+155], acc139        // copy acc to vreg[139]
v_accvgpr_read_b32 v[vgprValuC+156], acc140        // copy acc to vreg[140]
v_accvgpr_read_b32 v[vgprValuC+157], acc141        // copy acc to vreg[141]
v_accvgpr_read_b32 v[vgprValuC+158], acc142        // copy acc to vreg[142]
v_accvgpr_read_b32 v[vgprValuC+159], acc143        // copy acc to vreg[143]
v_accvgpr_read_b32 v[vgprValuC+160], acc144        // copy acc to vreg[144]
v_accvgpr_read_b32 v[vgprValuC+161], acc145        // copy acc to vreg[145]
v_accvgpr_read_b32 v[vgprValuC+162], acc146        // copy acc to vreg[146]
v_accvgpr_read_b32 v[vgprValuC+163], acc147        // copy acc to vreg[147]
v_accvgpr_read_b32 v[vgprValuC+164], acc148        // copy acc to vreg[148]
v_accvgpr_read_b32 v[vgprValuC+165], acc149        // copy acc to vreg[149]
v_accvgpr_read_b32 v[vgprValuC+166], acc150        // copy acc to vreg[150]
v_accvgpr_read_b32 v[vgprValuC+167], acc151        // copy acc to vreg[151]
v_accvgpr_read_b32 v[vgprValuC+168], acc152        // copy acc to vreg[152]
v_accvgpr_read_b32 v[vgprValuC+169], acc153        // copy acc to vreg[153]
v_accvgpr_read_b32 v[vgprValuC+170], acc154        // copy acc to vreg[154]
v_accvgpr_read_b32 v[vgprValuC+171], acc155        // copy acc to vreg[155]
v_accvgpr_read_b32 v[vgprValuC+172], acc156        // copy acc to vreg[156]
v_accvgpr_read_b32 v[vgprValuC+173], acc157        // copy acc to vreg[157]
v_accvgpr_read_b32 v[vgprValuC+174], acc158        // copy acc to vreg[158]
v_accvgpr_read_b32 v[vgprValuC+175], acc159        // copy acc to vreg[159]
v_accvgpr_read_b32 v[vgprValuC+176], acc160        // copy acc to vreg[160]
v_accvgpr_read_b32 v[vgprValuC+177], acc161        // copy acc to vreg[161]
v_accvgpr_read_b32 v[vgprValuC+178], acc162        // copy acc to vreg[162]
v_accvgpr_read_b32 v[vgprValuC+179], acc163        // copy acc to vreg[163]
v_accvgpr_read_b32 v[vgprValuC+180], acc164        // copy acc to vreg[164]
v_accvgpr_read_b32 v[vgprValuC+181], acc165        // copy acc to vreg[165]
v_accvgpr_read_b32 v[vgprValuC+182], acc166        // copy acc to vreg[166]
v_accvgpr_read_b32 v[vgprValuC+183], acc167        // copy acc to vreg[167]
v_accvgpr_read_b32 v[vgprValuC+184], acc168        // copy acc to vreg[168]
v_accvgpr_read_b32 v[vgprValuC+185], acc169        // copy acc to vreg[169]
v_accvgpr_read_b32 v[vgprValuC+186], acc170        // copy acc to vreg[170]
v_accvgpr_read_b32 v[vgprValuC+187], acc171        // copy acc to vreg[171]
v_accvgpr_read_b32 v[vgprValuC+188], acc172        // copy acc to vreg[172]
v_accvgpr_read_b32 v[vgprValuC+189], acc173        // copy acc to vreg[173]
v_accvgpr_read_b32 v[vgprValuC+190], acc174        // copy acc to vreg[174]
v_accvgpr_read_b32 v[vgprValuC+191], acc175        // copy acc to vreg[175]
v_accvgpr_read_b32 v[vgprValuC+192], acc176        // copy acc to vreg[176]
v_accvgpr_read_b32 v[vgprValuC+193], acc177        // copy acc to vreg[177]
v_accvgpr_read_b32 v[vgprValuC+194], acc178        // copy acc to vreg[178]
v_accvgpr_read_b32 v[vgprValuC+195], acc179        // copy acc to vreg[179]
v_accvgpr_read_b32 v[vgprValuC+196], acc180        // copy acc to vreg[180]
v_accvgpr_read_b32 v[vgprValuC+197], acc181        // copy acc to vreg[181]
v_accvgpr_read_b32 v[vgprValuC+198], acc182        // copy acc to vreg[182]
v_accvgpr_read_b32 v[vgprValuC+199], acc183        // copy acc to vreg[183]
v_accvgpr_read_b32 v[vgprValuC+200], acc184        // copy acc to vreg[184]
v_accvgpr_read_b32 v[vgprValuC+201], acc185        // copy acc to vreg[185]
v_accvgpr_read_b32 v[vgprValuC+202], acc186        // copy acc to vreg[186]
v_accvgpr_read_b32 v[vgprValuC+203], acc187        // copy acc to vreg[187]
v_accvgpr_read_b32 v[vgprValuC+204], acc188        // copy acc to vreg[188]
v_accvgpr_read_b32 v[vgprValuC+205], acc189        // copy acc to vreg[189]
v_accvgpr_read_b32 v[vgprValuC+206], acc190        // copy acc to vreg[190]
v_accvgpr_read_b32 v[vgprValuC+207], acc191        // copy acc to vreg[191]
v_accvgpr_read_b32 v[vgprValuC+208], acc192        // copy acc to vreg[192]
v_accvgpr_read_b32 v[vgprValuC+209], acc193        // copy acc to vreg[193]
v_accvgpr_read_b32 v[vgprValuC+210], acc194        // copy acc to vreg[194]
v_accvgpr_read_b32 v[vgprValuC+211], acc195        // copy acc to vreg[195]
v_accvgpr_read_b32 v[vgprValuC+212], acc196        // copy acc to vreg[196]
v_accvgpr_read_b32 v[vgprValuC+213], acc197        // copy acc to vreg[197]
v_accvgpr_read_b32 v[vgprValuC+214], acc198        // copy acc to vreg[198]
v_accvgpr_read_b32 v[vgprValuC+215], acc199        // copy acc to vreg[199]
v_accvgpr_read_b32 v[vgprValuC+216], acc200        // copy acc to vreg[200]
v_accvgpr_read_b32 v[vgprValuC+217], acc201        // copy acc to vreg[201]
v_accvgpr_read_b32 v[vgprValuC+218], acc202        // copy acc to vreg[202]
v_accvgpr_read_b32 v[vgprValuC+219], acc203        // copy acc to vreg[203]
v_accvgpr_read_b32 v[vgprValuC+220], acc204        // copy acc to vreg[204]
v_accvgpr_read_b32 v[vgprValuC+221], acc205        // copy acc to vreg[205]
v_accvgpr_read_b32 v[vgprValuC+222], acc206        // copy acc to vreg[206]
v_accvgpr_read_b32 v[vgprValuC+223], acc207        // copy acc to vreg[207]
v_accvgpr_read_b32 v[vgprValuC+224], acc208        // copy acc to vreg[208]
v_accvgpr_read_b32 v[vgprValuC+225], acc209        // copy acc to vreg[209]
v_accvgpr_read_b32 v[vgprValuC+226], acc210        // copy acc to vreg[210]
v_accvgpr_read_b32 v[vgprValuC+227], acc211        // copy acc to vreg[211]
v_accvgpr_read_b32 v[vgprValuC+228], acc212        // copy acc to vreg[212]
v_accvgpr_read_b32 v[vgprValuC+229], acc213        // copy acc to vreg[213]
v_accvgpr_read_b32 v[vgprValuC+230], acc214        // copy acc to vreg[214]
v_accvgpr_read_b32 v[vgprValuC+231], acc215        // copy acc to vreg[215]
v_accvgpr_read_b32 v[vgprValuC+232], acc216        // copy acc to vreg[216]
v_accvgpr_read_b32 v[vgprValuC+233], acc217        // copy acc to vreg[217]
v_accvgpr_read_b32 v[vgprValuC+234], acc218        // copy acc to vreg[218]
v_accvgpr_read_b32 v[vgprValuC+235], acc219        // copy acc to vreg[219]
v_accvgpr_read_b32 v[vgprValuC+236], acc220        // copy acc to vreg[220]
v_accvgpr_read_b32 v[vgprValuC+237], acc221        // copy acc to vreg[221]
v_accvgpr_read_b32 v[vgprValuC+238], acc222        // copy acc to vreg[222]
v_accvgpr_read_b32 v[vgprValuC+239], acc223        // copy acc to vreg[223]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 1, 0, 0), (0, 2, 0, 0), (0, 3, 0, 0), (0, 4, 0, 0), (0, 5, 0, 0), (0, 6, 0, 0), (0, 7, 0, 0), (1, 0, 0, 0), (1, 1, 0, 0), (1, 2, 0, 0), (1, 3, 0, 0), (1, 4, 0, 0), (1, 5, 0, 0), (1, 6, 0, 0), (1, 7, 0, 0), (2, 0, 0, 0), (2, 1, 0, 0), (2, 2, 0, 0), (2, 3, 0, 0), (2, 4, 0, 0), (2, 5, 0, 0), (2, 6, 0, 0), (2, 7, 0, 0), (3, 0, 0, 0), (3, 1, 0, 0), (3, 2, 0, 0), (3, 3, 0, 0), (3, 4, 0, 0), (3, 5, 0, 0), (3, 6, 0, 0), (3, 7, 0, 0), (4, 0, 0, 0), (4, 1, 0, 0), (4, 2, 0, 0), (4, 3, 0, 0), (4, 4, 0, 0), (4, 5, 0, 0), (4, 6, 0, 0), (4, 7, 0, 0), (5, 0, 0, 0), (5, 1, 0, 0), (5, 2, 0, 0), (5, 3, 0, 0), (5, 4, 0, 0), (5, 5, 0, 0), (5, 6, 0, 0), (5, 7, 0, 0), (6, 0, 0, 0), (6, 1, 0, 0), (6, 2, 0, 0), (6, 3, 0, 0), (6, 4, 0, 0), (6, 5, 0, 0), (6, 6, 0, 0), (6, 7, 0, 0)] */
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
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+112:vgprValuC+112+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+112:vgprValuC+112+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+114:vgprValuC+114+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+114:vgprValuC+114+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+116:vgprValuC+116+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+116:vgprValuC+116+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+118:vgprValuC+118+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+118:vgprValuC+118+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+120:vgprValuC+120+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+120:vgprValuC+120+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+122:vgprValuC+122+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+122:vgprValuC+122+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+124:vgprValuC+124+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+124:vgprValuC+124+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+126:vgprValuC+126+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+126:vgprValuC+126+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+128:vgprValuC+128+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+128:vgprValuC+128+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+130:vgprValuC+130+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+130:vgprValuC+130+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+132:vgprValuC+132+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+132:vgprValuC+132+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+134:vgprValuC+134+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+134:vgprValuC+134+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+136:vgprValuC+136+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+136:vgprValuC+136+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+138:vgprValuC+138+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+138:vgprValuC+138+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+140:vgprValuC+140+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+140:vgprValuC+140+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+142:vgprValuC+142+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+142:vgprValuC+142+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+144:vgprValuC+144+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+144:vgprValuC+144+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+146:vgprValuC+146+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+146:vgprValuC+146+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+148:vgprValuC+148+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+148:vgprValuC+148+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+150:vgprValuC+150+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+150:vgprValuC+150+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+152:vgprValuC+152+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+152:vgprValuC+152+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+154:vgprValuC+154+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+154:vgprValuC+154+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+156:vgprValuC+156+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+156:vgprValuC+156+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+158:vgprValuC+158+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+158:vgprValuC+158+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+160:vgprValuC+160+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+160:vgprValuC+160+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+162:vgprValuC+162+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+162:vgprValuC+162+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+164:vgprValuC+164+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+164:vgprValuC+164+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+166:vgprValuC+166+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+166:vgprValuC+166+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+168:vgprValuC+168+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+168:vgprValuC+168+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+170:vgprValuC+170+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+170:vgprValuC+170+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+172:vgprValuC+172+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+172:vgprValuC+172+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+174:vgprValuC+174+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+174:vgprValuC+174+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+176:vgprValuC+176+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+176:vgprValuC+176+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+178:vgprValuC+178+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+178:vgprValuC+178+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+180:vgprValuC+180+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+180:vgprValuC+180+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+182:vgprValuC+182+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+182:vgprValuC+182+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+184:vgprValuC+184+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+184:vgprValuC+184+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+186:vgprValuC+186+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+186:vgprValuC+186+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+188:vgprValuC+188+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+188:vgprValuC+188+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+190:vgprValuC+190+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+190:vgprValuC+190+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+192:vgprValuC+192+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+192:vgprValuC+192+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+194:vgprValuC+194+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+194:vgprValuC+194+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+196:vgprValuC+196+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+196:vgprValuC+196+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+198:vgprValuC+198+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+198:vgprValuC+198+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+200:vgprValuC+200+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+200:vgprValuC+200+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+202:vgprValuC+202+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+202:vgprValuC+202+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+204:vgprValuC+204+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+204:vgprValuC+204+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+206:vgprValuC+206+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+206:vgprValuC+206+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+208:vgprValuC+208+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+208:vgprValuC+208+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+210:vgprValuC+210+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+210:vgprValuC+210+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+212:vgprValuC+212+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+212:vgprValuC+212+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+214:vgprValuC+214+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+214:vgprValuC+214+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+216:vgprValuC+216+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+216:vgprValuC+216+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+218:vgprValuC+218+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+218:vgprValuC+218+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+220:vgprValuC+220+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+220:vgprValuC+220+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+222:vgprValuC+222+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+222:vgprValuC+222+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+224:vgprValuC+224+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+224:vgprValuC+224+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+226:vgprValuC+226+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+226:vgprValuC+226+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+228:vgprValuC+228+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+228:vgprValuC+228+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+230:vgprValuC+230+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+230:vgprValuC+230+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+232:vgprValuC+232+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+232:vgprValuC+232+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+234:vgprValuC+234+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+234:vgprValuC+234+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+236:vgprValuC+236+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+236:vgprValuC+236+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+238:vgprValuC+238+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+238:vgprValuC+238+1] op_sel_hi:[0,1,1] // *= alpha (pk)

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
s_mov_b32 s14, 0x0000ffff                          // select lanes 0-15, 32-47
s_mov_b32 s15, 0xffff0000
v_cndmask_b32 v10, v10, v14, s[14:15]              // restore original lane_id for selected lanes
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
v_cvt_pk_bf16_f32 v10, v[vgprValuC+16], v[vgprValuC+17] // sba=0 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+18], v[vgprValuC+19] // sba=0 tt0=0[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+20], v[vgprValuC+21] // sba=1 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+22], v[vgprValuC+23] // sba=1 tt0=0[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // SubtileMGuard > 2? (block fully interior)
s_cbranch_scc1 label_align8_m_done                 // interior M block -> mask stays -1
s_lshl_b32 s66, s12, 1                             // validM_wave * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done                 // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full                 // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full:
label_align8_n_done:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // 16bit paired dwordx4 store tt0=0,1
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired                // skip scalar fallback
label_subtile_scalar_fallback:  /// scalar fallback for d0=0 when d0=1 is OOB

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+16], v[vgprValuC+17] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+18], v[vgprValuC+19] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_1               // interior M block -> mask stays -1
s_lshl_b32 s66, s12, 2                             // validM_wave * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_1:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_1               // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_1               // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_1:
label_align8_n_done_1:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired:  /// after paired/fallback store tt0=1
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // quick-exit: numValidMBlocks > 2? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N0_end     // quick-exit: M OOB at blockIdxM=2, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // paired store: both M-blocks valid? (MGuard > 3)
s_cbranch_scc0 label_subtile_scalar_fallback_1     // only d0=2 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=2 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+24], v[vgprValuC+25] // sba=0 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+26], v[vgprValuC+27] // sba=0 tt0=2[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+28], v[vgprValuC+29] // sba=1 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+30], v[vgprValuC+31] // sba=1 tt0=2[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // SubtileMGuard > 4? (block fully interior)
s_cbranch_scc1 label_align8_m_done_2               // interior M block -> mask stays -1
s_sub_u32 s66, s12, 32                             // validRows = validM_wave - 32
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_2:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_2               // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_2               // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_2:
label_align8_n_done_2:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 // 16bit paired dwordx4 store tt0=2,3
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_1              // skip scalar fallback
label_subtile_scalar_fallback_1:  /// scalar fallback for d0=2 when d0=3 is OOB

/* bf16 orphan subtile tt0=2: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+24], v[vgprValuC+25] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+26], v[vgprValuC+27] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // SubtileMGuard > 3? (block fully interior)
s_cbranch_scc1 label_align8_m_done_3               // interior M block -> mask stays -1
s_sub_u32 s66, s12, 32                             // validRows = validM_wave - 32
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_3:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_3               // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_3               // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_3:
label_align8_n_done_3:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 // orphan tt0=2 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_1:  /// after paired/fallback store tt0=3
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // quick-exit: numValidMBlocks > 4? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N0_end     // quick-exit: M OOB at blockIdxM=4, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // paired store: both M-blocks valid? (MGuard > 5)
s_cbranch_scc0 label_subtile_scalar_fallback_2     // only d0=4 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=4 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+32], v[vgprValuC+33] // sba=0 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+34], v[vgprValuC+35] // sba=0 tt0=4[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+36], v[vgprValuC+37] // sba=1 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+38], v[vgprValuC+39] // sba=1 tt0=4[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // SubtileMGuard > 6? (block fully interior)
s_cbranch_scc1 label_align8_m_done_4               // interior M block -> mask stays -1
s_sub_u32 s66, s12, 64                             // validRows = validM_wave - 64
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_4:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_4               // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_4               // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_4:
label_align8_n_done_4:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 // 16bit paired dwordx4 store tt0=4,5
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_2              // skip scalar fallback
label_subtile_scalar_fallback_2:  /// scalar fallback for d0=4 when d0=5 is OOB

/* bf16 orphan subtile tt0=4: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+32], v[vgprValuC+33] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+34], v[vgprValuC+35] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // SubtileMGuard > 5? (block fully interior)
s_cbranch_scc1 label_align8_m_done_5               // interior M block -> mask stays -1
s_sub_u32 s66, s12, 64                             // validRows = validM_wave - 64
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_5:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_5               // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_5               // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_5:
label_align8_n_done_5:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 // orphan tt0=4 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_2:  /// after paired/fallback store tt0=5
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // quick-exit: numValidMBlocks > 6? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N0_end     // quick-exit: M OOB at blockIdxM=6, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // paired store: both M-blocks valid? (MGuard > 7)
s_cbranch_scc0 label_subtile_scalar_fallback_3     // only d0=6 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=6 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+40], v[vgprValuC+41] // sba=0 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+42], v[vgprValuC+43] // sba=0 tt0=6[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+44], v[vgprValuC+45] // sba=1 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+46], v[vgprValuC+47] // sba=1 tt0=6[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 8              // SubtileMGuard > 8? (block fully interior)
s_cbranch_scc1 label_align8_m_done_6               // interior M block -> mask stays -1
s_sub_u32 s66, s12, 96                             // validRows = validM_wave - 96
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_6:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_6               // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_6               // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_6:
label_align8_n_done_6:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 // 16bit paired dwordx4 store tt0=6,7
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_3              // skip scalar fallback
label_subtile_scalar_fallback_3:  /// scalar fallback for d0=6 when d0=7 is OOB

/* bf16 orphan subtile tt0=6: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+40], v[vgprValuC+41] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+42], v[vgprValuC+43] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // SubtileMGuard > 7? (block fully interior)
s_cbranch_scc1 label_align8_m_done_7               // interior M block -> mask stays -1
s_sub_u32 s66, s12, 96                             // validRows = validM_wave - 96
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_7:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_7               // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_7               // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_7:
label_align8_n_done_7:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 // orphan tt0=6 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_3:  /// after paired/fallback store tt0=7
label_subtile_skip_store_N0_end:  /// end of N group blockIdxN=0 (M cbranch target)
s_mul_i32 s64, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s64        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // quick-exit: clamped > 16? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end        // quick-exit: N OOB at blockIdxN=1, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N1_end     // quick-exit: M OOB at blockIdxM=0, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // paired store: both M-blocks valid? (MGuard > 1)
s_cbranch_scc0 label_subtile_scalar_fallback_4     // only d0=0 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=0 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+48], v[vgprValuC+49] // sba=0 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+50], v[vgprValuC+51] // sba=0 tt0=0[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+52], v[vgprValuC+53] // sba=1 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+54], v[vgprValuC+55] // sba=1 tt0=0[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // SubtileMGuard > 2? (block fully interior)
s_cbranch_scc1 label_align8_m_done_8               // interior M block -> mask stays -1
s_lshl_b32 s66, s12, 1                             // validM_wave * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_8:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_8               // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_8               // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_8:
label_align8_n_done_8:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // 16bit paired dwordx4 store tt0=0,1
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_4              // skip scalar fallback
label_subtile_scalar_fallback_4:  /// scalar fallback for d0=0 when d0=1 is OOB

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+48], v[vgprValuC+49] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+50], v[vgprValuC+51] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_9               // interior M block -> mask stays -1
s_lshl_b32 s66, s12, 2                             // validM_wave * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_9:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_9               // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_9               // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_9:
label_align8_n_done_9:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_4:  /// after paired/fallback store tt0=1
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // quick-exit: numValidMBlocks > 2? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N1_end     // quick-exit: M OOB at blockIdxM=2, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // paired store: both M-blocks valid? (MGuard > 3)
s_cbranch_scc0 label_subtile_scalar_fallback_5     // only d0=2 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=2 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+56], v[vgprValuC+57] // sba=0 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+58], v[vgprValuC+59] // sba=0 tt0=2[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+60], v[vgprValuC+61] // sba=1 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+62], v[vgprValuC+63] // sba=1 tt0=2[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // SubtileMGuard > 4? (block fully interior)
s_cbranch_scc1 label_align8_m_done_10              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 32                             // validRows = validM_wave - 32
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_10:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_10              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_10              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_10:
label_align8_n_done_10:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 // 16bit paired dwordx4 store tt0=2,3
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_5              // skip scalar fallback
label_subtile_scalar_fallback_5:  /// scalar fallback for d0=2 when d0=3 is OOB

/* bf16 orphan subtile tt0=2: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+56], v[vgprValuC+57] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+58], v[vgprValuC+59] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // SubtileMGuard > 3? (block fully interior)
s_cbranch_scc1 label_align8_m_done_11              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 32                             // validRows = validM_wave - 32
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_11:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_11              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_11              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_11:
label_align8_n_done_11:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 // orphan tt0=2 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_5:  /// after paired/fallback store tt0=3
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // quick-exit: numValidMBlocks > 4? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N1_end     // quick-exit: M OOB at blockIdxM=4, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // paired store: both M-blocks valid? (MGuard > 5)
s_cbranch_scc0 label_subtile_scalar_fallback_6     // only d0=4 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=4 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+64], v[vgprValuC+65] // sba=0 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+66], v[vgprValuC+67] // sba=0 tt0=4[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+68], v[vgprValuC+69] // sba=1 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+70], v[vgprValuC+71] // sba=1 tt0=4[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // SubtileMGuard > 6? (block fully interior)
s_cbranch_scc1 label_align8_m_done_12              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 64                             // validRows = validM_wave - 64
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_12:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_12              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_12              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_12:
label_align8_n_done_12:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 // 16bit paired dwordx4 store tt0=4,5
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_6              // skip scalar fallback
label_subtile_scalar_fallback_6:  /// scalar fallback for d0=4 when d0=5 is OOB

/* bf16 orphan subtile tt0=4: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+64], v[vgprValuC+65] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+66], v[vgprValuC+67] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // SubtileMGuard > 5? (block fully interior)
s_cbranch_scc1 label_align8_m_done_13              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 64                             // validRows = validM_wave - 64
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_13:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_13              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_13              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_13:
label_align8_n_done_13:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 // orphan tt0=4 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_6:  /// after paired/fallback store tt0=5
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // quick-exit: numValidMBlocks > 6? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N1_end     // quick-exit: M OOB at blockIdxM=6, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // paired store: both M-blocks valid? (MGuard > 7)
s_cbranch_scc0 label_subtile_scalar_fallback_7     // only d0=6 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=6 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+72], v[vgprValuC+73] // sba=0 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+74], v[vgprValuC+75] // sba=0 tt0=6[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+76], v[vgprValuC+77] // sba=1 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+78], v[vgprValuC+79] // sba=1 tt0=6[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 8              // SubtileMGuard > 8? (block fully interior)
s_cbranch_scc1 label_align8_m_done_14              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 96                             // validRows = validM_wave - 96
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_14:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_14              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_14              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_14:
label_align8_n_done_14:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 // 16bit paired dwordx4 store tt0=6,7
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_7              // skip scalar fallback
label_subtile_scalar_fallback_7:  /// scalar fallback for d0=6 when d0=7 is OOB

/* bf16 orphan subtile tt0=6: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+72], v[vgprValuC+73] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+74], v[vgprValuC+75] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // SubtileMGuard > 7? (block fully interior)
s_cbranch_scc1 label_align8_m_done_15              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 96                             // validRows = validM_wave - 96
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_15:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_15              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_15              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_15:
label_align8_n_done_15:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 // orphan tt0=6 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_7:  /// after paired/fallback store tt0=7
label_subtile_skip_store_N1_end:  /// end of N group blockIdxN=1 (M cbranch target)
s_mul_i32 s64, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s64        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // quick-exit: clamped > 32? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end        // quick-exit: N OOB at blockIdxN=2, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N2_end     // quick-exit: M OOB at blockIdxM=0, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // paired store: both M-blocks valid? (MGuard > 1)
s_cbranch_scc0 label_subtile_scalar_fallback_8     // only d0=0 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=0 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+80], v[vgprValuC+81] // sba=0 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+82], v[vgprValuC+83] // sba=0 tt0=0[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+84], v[vgprValuC+85] // sba=1 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+86], v[vgprValuC+87] // sba=1 tt0=0[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // SubtileMGuard > 2? (block fully interior)
s_cbranch_scc1 label_align8_m_done_16              // interior M block -> mask stays -1
s_lshl_b32 s66, s12, 1                             // validM_wave * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_16:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_16              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_16              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_16:
label_align8_n_done_16:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // 16bit paired dwordx4 store tt0=0,1
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_8              // skip scalar fallback
label_subtile_scalar_fallback_8:  /// scalar fallback for d0=0 when d0=1 is OOB

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+80], v[vgprValuC+81] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+82], v[vgprValuC+83] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_17              // interior M block -> mask stays -1
s_lshl_b32 s66, s12, 2                             // validM_wave * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_17:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_17              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_17              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_17:
label_align8_n_done_17:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_8:  /// after paired/fallback store tt0=1
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // quick-exit: numValidMBlocks > 2? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N2_end     // quick-exit: M OOB at blockIdxM=2, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // paired store: both M-blocks valid? (MGuard > 3)
s_cbranch_scc0 label_subtile_scalar_fallback_9     // only d0=2 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=2 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+88], v[vgprValuC+89] // sba=0 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+90], v[vgprValuC+91] // sba=0 tt0=2[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+92], v[vgprValuC+93] // sba=1 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+94], v[vgprValuC+95] // sba=1 tt0=2[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // SubtileMGuard > 4? (block fully interior)
s_cbranch_scc1 label_align8_m_done_18              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 32                             // validRows = validM_wave - 32
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_18:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_18              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_18              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_18:
label_align8_n_done_18:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 // 16bit paired dwordx4 store tt0=2,3
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_9              // skip scalar fallback
label_subtile_scalar_fallback_9:  /// scalar fallback for d0=2 when d0=3 is OOB

/* bf16 orphan subtile tt0=2: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+88], v[vgprValuC+89] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+90], v[vgprValuC+91] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // SubtileMGuard > 3? (block fully interior)
s_cbranch_scc1 label_align8_m_done_19              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 32                             // validRows = validM_wave - 32
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_19:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_19              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_19              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_19:
label_align8_n_done_19:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 // orphan tt0=2 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_9:  /// after paired/fallback store tt0=3
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // quick-exit: numValidMBlocks > 4? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N2_end     // quick-exit: M OOB at blockIdxM=4, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // paired store: both M-blocks valid? (MGuard > 5)
s_cbranch_scc0 label_subtile_scalar_fallback_10    // only d0=4 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=4 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+96], v[vgprValuC+97] // sba=0 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+98], v[vgprValuC+99] // sba=0 tt0=4[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+100], v[vgprValuC+101] // sba=1 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+102], v[vgprValuC+103] // sba=1 tt0=4[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // SubtileMGuard > 6? (block fully interior)
s_cbranch_scc1 label_align8_m_done_20              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 64                             // validRows = validM_wave - 64
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_20:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_20              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_20              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_20:
label_align8_n_done_20:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 // 16bit paired dwordx4 store tt0=4,5
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_10             // skip scalar fallback
label_subtile_scalar_fallback_10:  /// scalar fallback for d0=4 when d0=5 is OOB

/* bf16 orphan subtile tt0=4: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+96], v[vgprValuC+97] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+98], v[vgprValuC+99] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // SubtileMGuard > 5? (block fully interior)
s_cbranch_scc1 label_align8_m_done_21              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 64                             // validRows = validM_wave - 64
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_21:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_21              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_21              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_21:
label_align8_n_done_21:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 // orphan tt0=4 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_10:  /// after paired/fallback store tt0=5
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // quick-exit: numValidMBlocks > 6? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N2_end     // quick-exit: M OOB at blockIdxM=6, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // paired store: both M-blocks valid? (MGuard > 7)
s_cbranch_scc0 label_subtile_scalar_fallback_11    // only d0=6 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=6 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+104], v[vgprValuC+105] // sba=0 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+106], v[vgprValuC+107] // sba=0 tt0=6[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+108], v[vgprValuC+109] // sba=1 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+110], v[vgprValuC+111] // sba=1 tt0=6[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 8              // SubtileMGuard > 8? (block fully interior)
s_cbranch_scc1 label_align8_m_done_22              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 96                             // validRows = validM_wave - 96
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_22:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_22              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_22              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_22:
label_align8_n_done_22:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 // 16bit paired dwordx4 store tt0=6,7
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_11             // skip scalar fallback
label_subtile_scalar_fallback_11:  /// scalar fallback for d0=6 when d0=7 is OOB

/* bf16 orphan subtile tt0=6: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+104], v[vgprValuC+105] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+106], v[vgprValuC+107] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // SubtileMGuard > 7? (block fully interior)
s_cbranch_scc1 label_align8_m_done_23              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 96                             // validRows = validM_wave - 96
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_23:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_23              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_23              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_23:
label_align8_n_done_23:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 // orphan tt0=6 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_11:  /// after paired/fallback store tt0=7
label_subtile_skip_store_N2_end:  /// end of N group blockIdxN=2 (M cbranch target)
s_mul_i32 s64, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s64        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // quick-exit: clamped > 48? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end        // quick-exit: N OOB at blockIdxN=3, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N3_end     // quick-exit: M OOB at blockIdxM=0, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // paired store: both M-blocks valid? (MGuard > 1)
s_cbranch_scc0 label_subtile_scalar_fallback_12    // only d0=0 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=0 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+112], v[vgprValuC+113] // sba=0 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+114], v[vgprValuC+115] // sba=0 tt0=0[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+116], v[vgprValuC+117] // sba=1 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+118], v[vgprValuC+119] // sba=1 tt0=0[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // SubtileMGuard > 2? (block fully interior)
s_cbranch_scc1 label_align8_m_done_24              // interior M block -> mask stays -1
s_lshl_b32 s66, s12, 1                             // validM_wave * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_24:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // clamped > 64? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_24              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_24              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_24:
label_align8_n_done_24:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // 16bit paired dwordx4 store tt0=0,1
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_12             // skip scalar fallback
label_subtile_scalar_fallback_12:  /// scalar fallback for d0=0 when d0=1 is OOB

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+112], v[vgprValuC+113] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+114], v[vgprValuC+115] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_25              // interior M block -> mask stays -1
s_lshl_b32 s66, s12, 2                             // validM_wave * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_25:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // clamped > 64? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_25              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_25              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_25:
label_align8_n_done_25:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_12:  /// after paired/fallback store tt0=1
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // quick-exit: numValidMBlocks > 2? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N3_end     // quick-exit: M OOB at blockIdxM=2, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // paired store: both M-blocks valid? (MGuard > 3)
s_cbranch_scc0 label_subtile_scalar_fallback_13    // only d0=2 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=2 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+120], v[vgprValuC+121] // sba=0 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+122], v[vgprValuC+123] // sba=0 tt0=2[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+124], v[vgprValuC+125] // sba=1 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+126], v[vgprValuC+127] // sba=1 tt0=2[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // SubtileMGuard > 4? (block fully interior)
s_cbranch_scc1 label_align8_m_done_26              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 32                             // validRows = validM_wave - 32
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_26:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // clamped > 64? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_26              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_26              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_26:
label_align8_n_done_26:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 // 16bit paired dwordx4 store tt0=2,3
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_13             // skip scalar fallback
label_subtile_scalar_fallback_13:  /// scalar fallback for d0=2 when d0=3 is OOB

/* bf16 orphan subtile tt0=2: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+120], v[vgprValuC+121] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+122], v[vgprValuC+123] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // SubtileMGuard > 3? (block fully interior)
s_cbranch_scc1 label_align8_m_done_27              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 32                             // validRows = validM_wave - 32
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_27:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // clamped > 64? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_27              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_27              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_27:
label_align8_n_done_27:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 // orphan tt0=2 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_13:  /// after paired/fallback store tt0=3
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // quick-exit: numValidMBlocks > 4? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N3_end     // quick-exit: M OOB at blockIdxM=4, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // paired store: both M-blocks valid? (MGuard > 5)
s_cbranch_scc0 label_subtile_scalar_fallback_14    // only d0=4 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=4 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+128], v[vgprValuC+129] // sba=0 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+130], v[vgprValuC+131] // sba=0 tt0=4[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+132], v[vgprValuC+133] // sba=1 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+134], v[vgprValuC+135] // sba=1 tt0=4[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // SubtileMGuard > 6? (block fully interior)
s_cbranch_scc1 label_align8_m_done_28              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 64                             // validRows = validM_wave - 64
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_28:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // clamped > 64? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_28              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_28              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_28:
label_align8_n_done_28:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 // 16bit paired dwordx4 store tt0=4,5
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_14             // skip scalar fallback
label_subtile_scalar_fallback_14:  /// scalar fallback for d0=4 when d0=5 is OOB

/* bf16 orphan subtile tt0=4: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+128], v[vgprValuC+129] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+130], v[vgprValuC+131] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // SubtileMGuard > 5? (block fully interior)
s_cbranch_scc1 label_align8_m_done_29              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 64                             // validRows = validM_wave - 64
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_29:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // clamped > 64? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_29              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_29              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_29:
label_align8_n_done_29:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 // orphan tt0=4 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_14:  /// after paired/fallback store tt0=5
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // quick-exit: numValidMBlocks > 6? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N3_end     // quick-exit: M OOB at blockIdxM=6, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // paired store: both M-blocks valid? (MGuard > 7)
s_cbranch_scc0 label_subtile_scalar_fallback_15    // only d0=6 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=6 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+136], v[vgprValuC+137] // sba=0 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+138], v[vgprValuC+139] // sba=0 tt0=6[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+140], v[vgprValuC+141] // sba=1 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+142], v[vgprValuC+143] // sba=1 tt0=6[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 8              // SubtileMGuard > 8? (block fully interior)
s_cbranch_scc1 label_align8_m_done_30              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 96                             // validRows = validM_wave - 96
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_30:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // clamped > 64? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_30              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_30              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_30:
label_align8_n_done_30:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 // 16bit paired dwordx4 store tt0=6,7
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_15             // skip scalar fallback
label_subtile_scalar_fallback_15:  /// scalar fallback for d0=6 when d0=7 is OOB

/* bf16 orphan subtile tt0=6: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+136], v[vgprValuC+137] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+138], v[vgprValuC+139] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // SubtileMGuard > 7? (block fully interior)
s_cbranch_scc1 label_align8_m_done_31              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 96                             // validRows = validM_wave - 96
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_31:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // clamped > 64? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_31              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_31              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_31:
label_align8_n_done_31:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 // orphan tt0=6 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_15:  /// after paired/fallback store tt0=7
label_subtile_skip_store_N3_end:  /// end of N group blockIdxN=3 (M cbranch target)
s_mul_i32 s64, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s64        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 64             // quick-exit: clamped > 64? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end        // quick-exit: N OOB at blockIdxN=4, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N4_end     // quick-exit: M OOB at blockIdxM=0, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // paired store: both M-blocks valid? (MGuard > 1)
s_cbranch_scc0 label_subtile_scalar_fallback_16    // only d0=0 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=0 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+144], v[vgprValuC+145] // sba=0 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+146], v[vgprValuC+147] // sba=0 tt0=0[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+148], v[vgprValuC+149] // sba=1 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+150], v[vgprValuC+151] // sba=1 tt0=0[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // SubtileMGuard > 2? (block fully interior)
s_cbranch_scc1 label_align8_m_done_32              // interior M block -> mask stays -1
s_lshl_b32 s66, s12, 1                             // validM_wave * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_32:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 80             // clamped > 80? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_32              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_32              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_32:
label_align8_n_done_32:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // 16bit paired dwordx4 store tt0=0,1
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_16             // skip scalar fallback
label_subtile_scalar_fallback_16:  /// scalar fallback for d0=0 when d0=1 is OOB

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+144], v[vgprValuC+145] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+146], v[vgprValuC+147] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_33              // interior M block -> mask stays -1
s_lshl_b32 s66, s12, 2                             // validM_wave * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_33:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 80             // clamped > 80? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_33              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_33              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_33:
label_align8_n_done_33:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_16:  /// after paired/fallback store tt0=1
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // quick-exit: numValidMBlocks > 2? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N4_end     // quick-exit: M OOB at blockIdxM=2, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // paired store: both M-blocks valid? (MGuard > 3)
s_cbranch_scc0 label_subtile_scalar_fallback_17    // only d0=2 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=2 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+152], v[vgprValuC+153] // sba=0 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+154], v[vgprValuC+155] // sba=0 tt0=2[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+156], v[vgprValuC+157] // sba=1 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+158], v[vgprValuC+159] // sba=1 tt0=2[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // SubtileMGuard > 4? (block fully interior)
s_cbranch_scc1 label_align8_m_done_34              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 32                             // validRows = validM_wave - 32
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_34:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 80             // clamped > 80? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_34              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_34              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_34:
label_align8_n_done_34:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 // 16bit paired dwordx4 store tt0=2,3
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_17             // skip scalar fallback
label_subtile_scalar_fallback_17:  /// scalar fallback for d0=2 when d0=3 is OOB

/* bf16 orphan subtile tt0=2: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+152], v[vgprValuC+153] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+154], v[vgprValuC+155] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // SubtileMGuard > 3? (block fully interior)
s_cbranch_scc1 label_align8_m_done_35              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 32                             // validRows = validM_wave - 32
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_35:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 80             // clamped > 80? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_35              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_35              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_35:
label_align8_n_done_35:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 // orphan tt0=2 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_17:  /// after paired/fallback store tt0=3
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // quick-exit: numValidMBlocks > 4? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N4_end     // quick-exit: M OOB at blockIdxM=4, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // paired store: both M-blocks valid? (MGuard > 5)
s_cbranch_scc0 label_subtile_scalar_fallback_18    // only d0=4 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=4 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+160], v[vgprValuC+161] // sba=0 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+162], v[vgprValuC+163] // sba=0 tt0=4[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+164], v[vgprValuC+165] // sba=1 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+166], v[vgprValuC+167] // sba=1 tt0=4[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // SubtileMGuard > 6? (block fully interior)
s_cbranch_scc1 label_align8_m_done_36              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 64                             // validRows = validM_wave - 64
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_36:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 80             // clamped > 80? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_36              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_36              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_36:
label_align8_n_done_36:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 // 16bit paired dwordx4 store tt0=4,5
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_18             // skip scalar fallback
label_subtile_scalar_fallback_18:  /// scalar fallback for d0=4 when d0=5 is OOB

/* bf16 orphan subtile tt0=4: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+160], v[vgprValuC+161] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+162], v[vgprValuC+163] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // SubtileMGuard > 5? (block fully interior)
s_cbranch_scc1 label_align8_m_done_37              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 64                             // validRows = validM_wave - 64
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_37:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 80             // clamped > 80? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_37              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_37              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_37:
label_align8_n_done_37:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 // orphan tt0=4 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_18:  /// after paired/fallback store tt0=5
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // quick-exit: numValidMBlocks > 6? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N4_end     // quick-exit: M OOB at blockIdxM=6, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // paired store: both M-blocks valid? (MGuard > 7)
s_cbranch_scc0 label_subtile_scalar_fallback_19    // only d0=6 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=6 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+168], v[vgprValuC+169] // sba=0 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+170], v[vgprValuC+171] // sba=0 tt0=6[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+172], v[vgprValuC+173] // sba=1 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+174], v[vgprValuC+175] // sba=1 tt0=6[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 8              // SubtileMGuard > 8? (block fully interior)
s_cbranch_scc1 label_align8_m_done_38              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 96                             // validRows = validM_wave - 96
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_38:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 80             // clamped > 80? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_38              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_38              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_38:
label_align8_n_done_38:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 // 16bit paired dwordx4 store tt0=6,7
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_19             // skip scalar fallback
label_subtile_scalar_fallback_19:  /// scalar fallback for d0=6 when d0=7 is OOB

/* bf16 orphan subtile tt0=6: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+168], v[vgprValuC+169] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+170], v[vgprValuC+171] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // SubtileMGuard > 7? (block fully interior)
s_cbranch_scc1 label_align8_m_done_39              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 96                             // validRows = validM_wave - 96
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_39:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 80             // clamped > 80? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_39              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_39              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_39:
label_align8_n_done_39:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 // orphan tt0=6 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_19:  /// after paired/fallback store tt0=7
label_subtile_skip_store_N4_end:  /// end of N group blockIdxN=4 (M cbranch target)
s_mul_i32 s64, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s64        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 80             // quick-exit: clamped > 80? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end        // quick-exit: N OOB at blockIdxN=5, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N5_end     // quick-exit: M OOB at blockIdxM=0, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // paired store: both M-blocks valid? (MGuard > 1)
s_cbranch_scc0 label_subtile_scalar_fallback_20    // only d0=0 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=0 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+176], v[vgprValuC+177] // sba=0 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+178], v[vgprValuC+179] // sba=0 tt0=0[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+180], v[vgprValuC+181] // sba=1 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+182], v[vgprValuC+183] // sba=1 tt0=0[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // SubtileMGuard > 2? (block fully interior)
s_cbranch_scc1 label_align8_m_done_40              // interior M block -> mask stays -1
s_lshl_b32 s66, s12, 1                             // validM_wave * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_40:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 96             // clamped > 96? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_40              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_40              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_40:
label_align8_n_done_40:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // 16bit paired dwordx4 store tt0=0,1
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_20             // skip scalar fallback
label_subtile_scalar_fallback_20:  /// scalar fallback for d0=0 when d0=1 is OOB

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+176], v[vgprValuC+177] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+178], v[vgprValuC+179] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_41              // interior M block -> mask stays -1
s_lshl_b32 s66, s12, 2                             // validM_wave * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_41:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 96             // clamped > 96? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_41              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_41              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_41:
label_align8_n_done_41:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_20:  /// after paired/fallback store tt0=1
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // quick-exit: numValidMBlocks > 2? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N5_end     // quick-exit: M OOB at blockIdxM=2, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // paired store: both M-blocks valid? (MGuard > 3)
s_cbranch_scc0 label_subtile_scalar_fallback_21    // only d0=2 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=2 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+184], v[vgprValuC+185] // sba=0 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+186], v[vgprValuC+187] // sba=0 tt0=2[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+188], v[vgprValuC+189] // sba=1 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+190], v[vgprValuC+191] // sba=1 tt0=2[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // SubtileMGuard > 4? (block fully interior)
s_cbranch_scc1 label_align8_m_done_42              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 32                             // validRows = validM_wave - 32
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_42:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 96             // clamped > 96? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_42              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_42              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_42:
label_align8_n_done_42:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 // 16bit paired dwordx4 store tt0=2,3
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_21             // skip scalar fallback
label_subtile_scalar_fallback_21:  /// scalar fallback for d0=2 when d0=3 is OOB

/* bf16 orphan subtile tt0=2: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+184], v[vgprValuC+185] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+186], v[vgprValuC+187] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // SubtileMGuard > 3? (block fully interior)
s_cbranch_scc1 label_align8_m_done_43              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 32                             // validRows = validM_wave - 32
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_43:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 96             // clamped > 96? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_43              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_43              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_43:
label_align8_n_done_43:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 // orphan tt0=2 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_21:  /// after paired/fallback store tt0=3
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // quick-exit: numValidMBlocks > 4? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N5_end     // quick-exit: M OOB at blockIdxM=4, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // paired store: both M-blocks valid? (MGuard > 5)
s_cbranch_scc0 label_subtile_scalar_fallback_22    // only d0=4 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=4 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+192], v[vgprValuC+193] // sba=0 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+194], v[vgprValuC+195] // sba=0 tt0=4[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+196], v[vgprValuC+197] // sba=1 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+198], v[vgprValuC+199] // sba=1 tt0=4[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // SubtileMGuard > 6? (block fully interior)
s_cbranch_scc1 label_align8_m_done_44              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 64                             // validRows = validM_wave - 64
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_44:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 96             // clamped > 96? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_44              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_44              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_44:
label_align8_n_done_44:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 // 16bit paired dwordx4 store tt0=4,5
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_22             // skip scalar fallback
label_subtile_scalar_fallback_22:  /// scalar fallback for d0=4 when d0=5 is OOB

/* bf16 orphan subtile tt0=4: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+192], v[vgprValuC+193] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+194], v[vgprValuC+195] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // SubtileMGuard > 5? (block fully interior)
s_cbranch_scc1 label_align8_m_done_45              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 64                             // validRows = validM_wave - 64
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_45:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 96             // clamped > 96? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_45              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_45              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_45:
label_align8_n_done_45:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 // orphan tt0=4 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_22:  /// after paired/fallback store tt0=5
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // quick-exit: numValidMBlocks > 6? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N5_end     // quick-exit: M OOB at blockIdxM=6, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // paired store: both M-blocks valid? (MGuard > 7)
s_cbranch_scc0 label_subtile_scalar_fallback_23    // only d0=6 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=6 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+200], v[vgprValuC+201] // sba=0 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+202], v[vgprValuC+203] // sba=0 tt0=6[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+204], v[vgprValuC+205] // sba=1 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+206], v[vgprValuC+207] // sba=1 tt0=6[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 8              // SubtileMGuard > 8? (block fully interior)
s_cbranch_scc1 label_align8_m_done_46              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 96                             // validRows = validM_wave - 96
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_46:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 96             // clamped > 96? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_46              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_46              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_46:
label_align8_n_done_46:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 // 16bit paired dwordx4 store tt0=6,7
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_23             // skip scalar fallback
label_subtile_scalar_fallback_23:  /// scalar fallback for d0=6 when d0=7 is OOB

/* bf16 orphan subtile tt0=6: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+200], v[vgprValuC+201] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+202], v[vgprValuC+203] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // SubtileMGuard > 7? (block fully interior)
s_cbranch_scc1 label_align8_m_done_47              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 96                             // validRows = validM_wave - 96
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_47:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 96             // clamped > 96? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_47              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_47              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_47:
label_align8_n_done_47:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 // orphan tt0=6 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_23:  /// after paired/fallback store tt0=7
label_subtile_skip_store_N5_end:  /// end of N group blockIdxN=5 (M cbranch target)
s_mul_i32 s64, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s64        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 96             // quick-exit: clamped > 96? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end        // quick-exit: N OOB at blockIdxN=6, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N6_end     // quick-exit: M OOB at blockIdxM=0, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // paired store: both M-blocks valid? (MGuard > 1)
s_cbranch_scc0 label_subtile_scalar_fallback_24    // only d0=0 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=0 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+208], v[vgprValuC+209] // sba=0 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+210], v[vgprValuC+211] // sba=0 tt0=0[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+212], v[vgprValuC+213] // sba=1 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+214], v[vgprValuC+215] // sba=1 tt0=0[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // SubtileMGuard > 2? (block fully interior)
s_cbranch_scc1 label_align8_m_done_48              // interior M block -> mask stays -1
s_lshl_b32 s66, s12, 1                             // validM_wave * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_48:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 112            // clamped > 112? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_48              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_48              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_48:
label_align8_n_done_48:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // 16bit paired dwordx4 store tt0=0,1
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_24             // skip scalar fallback
label_subtile_scalar_fallback_24:  /// scalar fallback for d0=0 when d0=1 is OOB

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+208], v[vgprValuC+209] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+210], v[vgprValuC+211] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_49              // interior M block -> mask stays -1
s_lshl_b32 s66, s12, 2                             // validM_wave * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_49:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 112            // clamped > 112? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_49              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_49              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_49:
label_align8_n_done_49:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_24:  /// after paired/fallback store tt0=1
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // quick-exit: numValidMBlocks > 2? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N6_end     // quick-exit: M OOB at blockIdxM=2, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // paired store: both M-blocks valid? (MGuard > 3)
s_cbranch_scc0 label_subtile_scalar_fallback_25    // only d0=2 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=2 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+216], v[vgprValuC+217] // sba=0 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+218], v[vgprValuC+219] // sba=0 tt0=2[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+220], v[vgprValuC+221] // sba=1 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+222], v[vgprValuC+223] // sba=1 tt0=2[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // SubtileMGuard > 4? (block fully interior)
s_cbranch_scc1 label_align8_m_done_50              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 32                             // validRows = validM_wave - 32
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_50:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 112            // clamped > 112? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_50              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_50              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_50:
label_align8_n_done_50:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 // 16bit paired dwordx4 store tt0=2,3
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_25             // skip scalar fallback
label_subtile_scalar_fallback_25:  /// scalar fallback for d0=2 when d0=3 is OOB

/* bf16 orphan subtile tt0=2: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+216], v[vgprValuC+217] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+218], v[vgprValuC+219] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // SubtileMGuard > 3? (block fully interior)
s_cbranch_scc1 label_align8_m_done_51              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 32                             // validRows = validM_wave - 32
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_51:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 112            // clamped > 112? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_51              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_51              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_51:
label_align8_n_done_51:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 // orphan tt0=2 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_25:  /// after paired/fallback store tt0=3
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // quick-exit: numValidMBlocks > 4? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N6_end     // quick-exit: M OOB at blockIdxM=4, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // paired store: both M-blocks valid? (MGuard > 5)
s_cbranch_scc0 label_subtile_scalar_fallback_26    // only d0=4 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=4 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+224], v[vgprValuC+225] // sba=0 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+226], v[vgprValuC+227] // sba=0 tt0=4[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+228], v[vgprValuC+229] // sba=1 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+230], v[vgprValuC+231] // sba=1 tt0=4[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // SubtileMGuard > 6? (block fully interior)
s_cbranch_scc1 label_align8_m_done_52              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 64                             // validRows = validM_wave - 64
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_52:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 112            // clamped > 112? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_52              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_52              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_52:
label_align8_n_done_52:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 // 16bit paired dwordx4 store tt0=4,5
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_26             // skip scalar fallback
label_subtile_scalar_fallback_26:  /// scalar fallback for d0=4 when d0=5 is OOB

/* bf16 orphan subtile tt0=4: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+224], v[vgprValuC+225] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+226], v[vgprValuC+227] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // SubtileMGuard > 5? (block fully interior)
s_cbranch_scc1 label_align8_m_done_53              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 64                             // validRows = validM_wave - 64
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_53:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 112            // clamped > 112? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_53              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_53              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_53:
label_align8_n_done_53:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 // orphan tt0=4 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_26:  /// after paired/fallback store tt0=5
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // quick-exit: numValidMBlocks > 6? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N6_end     // quick-exit: M OOB at blockIdxM=6, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // paired store: both M-blocks valid? (MGuard > 7)
s_cbranch_scc0 label_subtile_scalar_fallback_27    // only d0=6 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=6 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+232], v[vgprValuC+233] // sba=0 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+234], v[vgprValuC+235] // sba=0 tt0=6[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+236], v[vgprValuC+237] // sba=1 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+238], v[vgprValuC+239] // sba=1 tt0=6[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 8              // SubtileMGuard > 8? (block fully interior)
s_cbranch_scc1 label_align8_m_done_54              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 96                             // validRows = validM_wave - 96
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_54:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 112            // clamped > 112? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_54              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_54              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_54:
label_align8_n_done_54:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 // 16bit paired dwordx4 store tt0=6,7
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_27             // skip scalar fallback
label_subtile_scalar_fallback_27:  /// scalar fallback for d0=6 when d0=7 is OOB

/* bf16 orphan subtile tt0=6: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+232], v[vgprValuC+233] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+234], v[vgprValuC+235] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // SubtileMGuard > 7? (block fully interior)
s_cbranch_scc1 label_align8_m_done_55              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 96                             // validRows = validM_wave - 96
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_55:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 112            // clamped > 112? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_55              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_55              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_55:
label_align8_n_done_55:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 // orphan tt0=6 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_27:  /// after paired/fallback store tt0=7
label_subtile_skip_store_N6_end:  /// end of N group blockIdxN=6 (M cbranch target)
label_subtile_all_stores_end:  /// end of all subtile NonEdge D stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #1 (d1,d0,vc1,vc0) = */
/*    (7,0,0,0:vw4); (7,1,0,0:vw4); (7,2,0,0:vw4); (7,3,0,0:vw4); (7,4,0,0:vw4); (7,5,0,0:vw4); (7,6,0,0:vw4); (7,7,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(7,0,0,0) */
/* (d1,vc1,d0,vc0)=(7,0,1,0) */
/* (d1,vc1,d0,vc0)=(7,0,2,0) */
/* (d1,vc1,d0,vc0)=(7,0,3,0) */
/* (d1,vc1,d0,vc0)=(7,0,4,0) */
/* (d1,vc1,d0,vc0)=(7,0,5,0) */
/* (d1,vc1,d0,vc0)=(7,0,6,0) */
/* (d1,vc1,d0,vc0)=(7,0,7,0) */
v_accvgpr_read_b32 v[vgprValuC+16], acc224         // copy acc to vreg[224]
v_accvgpr_read_b32 v[vgprValuC+17], acc225         // copy acc to vreg[225]
v_accvgpr_read_b32 v[vgprValuC+18], acc226         // copy acc to vreg[226]
v_accvgpr_read_b32 v[vgprValuC+19], acc227         // copy acc to vreg[227]
v_accvgpr_read_b32 v[vgprValuC+20], acc228         // copy acc to vreg[228]
v_accvgpr_read_b32 v[vgprValuC+21], acc229         // copy acc to vreg[229]
v_accvgpr_read_b32 v[vgprValuC+22], acc230         // copy acc to vreg[230]
v_accvgpr_read_b32 v[vgprValuC+23], acc231         // copy acc to vreg[231]
v_accvgpr_read_b32 v[vgprValuC+24], acc232         // copy acc to vreg[232]
v_accvgpr_read_b32 v[vgprValuC+25], acc233         // copy acc to vreg[233]
v_accvgpr_read_b32 v[vgprValuC+26], acc234         // copy acc to vreg[234]
v_accvgpr_read_b32 v[vgprValuC+27], acc235         // copy acc to vreg[235]
v_accvgpr_read_b32 v[vgprValuC+28], acc236         // copy acc to vreg[236]
v_accvgpr_read_b32 v[vgprValuC+29], acc237         // copy acc to vreg[237]
v_accvgpr_read_b32 v[vgprValuC+30], acc238         // copy acc to vreg[238]
v_accvgpr_read_b32 v[vgprValuC+31], acc239         // copy acc to vreg[239]
v_accvgpr_read_b32 v[vgprValuC+32], acc240         // copy acc to vreg[240]
v_accvgpr_read_b32 v[vgprValuC+33], acc241         // copy acc to vreg[241]
v_accvgpr_read_b32 v[vgprValuC+34], acc242         // copy acc to vreg[242]
v_accvgpr_read_b32 v[vgprValuC+35], acc243         // copy acc to vreg[243]
v_accvgpr_read_b32 v[vgprValuC+36], acc244         // copy acc to vreg[244]
v_accvgpr_read_b32 v[vgprValuC+37], acc245         // copy acc to vreg[245]
v_accvgpr_read_b32 v[vgprValuC+38], acc246         // copy acc to vreg[246]
v_accvgpr_read_b32 v[vgprValuC+39], acc247         // copy acc to vreg[247]
v_accvgpr_read_b32 v[vgprValuC+40], acc248         // copy acc to vreg[248]
v_accvgpr_read_b32 v[vgprValuC+41], acc249         // copy acc to vreg[249]
v_accvgpr_read_b32 v[vgprValuC+42], acc250         // copy acc to vreg[250]
v_accvgpr_read_b32 v[vgprValuC+43], acc251         // copy acc to vreg[251]
v_accvgpr_read_b32 v[vgprValuC+44], acc252         // copy acc to vreg[252]
v_accvgpr_read_b32 v[vgprValuC+45], acc253         // copy acc to vreg[253]
v_accvgpr_read_b32 v[vgprValuC+46], acc254         // copy acc to vreg[254]
v_accvgpr_read_b32 v[vgprValuC+47], acc255         // copy acc to vreg[255]

/* rC *= alpha batchElements=[(7, 0, 0, 0), (7, 1, 0, 0), (7, 2, 0, 0), (7, 3, 0, 0), (7, 4, 0, 0), (7, 5, 0, 0), (7, 6, 0, 0), (7, 7, 0, 0)] */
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
s_mov_b32 s14, 0x0000ffff                          // select lanes 0-15, 32-47
s_mov_b32 s15, 0xffff0000
v_cndmask_b32 v10, v10, v14, s[14:15]              // restore original lane_id for selected lanes
v_lshlrev_b32 v14, 2, v10                          // partner_lane * 4 = ds_permute byte addr

/* 16bit dwordx4: pre-compute lane_group*8 row-byte correction */
v_and_b32 v15, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v15, 4, v15                          // lane_group = lane_id >> 4
v_lshlrev_b32 v15, 3, v15                          // vgprLaneGroupDelta = lane_group * 8
s_mul_i32 s64, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s64        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 112            // quick-exit: clamped > 112? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_1      // quick-exit: N OOB at blockIdxN=7, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N7_end     // quick-exit: M OOB at blockIdxM=0, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // paired store: both M-blocks valid? (MGuard > 1)
s_cbranch_scc0 label_subtile_scalar_fallback_28    // only d0=0 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=0 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+16], v[vgprValuC+17] // sba=0 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+18], v[vgprValuC+19] // sba=0 tt0=0[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+20], v[vgprValuC+21] // sba=1 tt0=0[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+22], v[vgprValuC+23] // sba=1 tt0=0[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // SubtileMGuard > 2? (block fully interior)
s_cbranch_scc1 label_align8_m_done_56              // interior M block -> mask stays -1
s_lshl_b32 s66, s12, 1                             // validM_wave * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_56:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 128            // clamped > 128? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_56              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_56              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_56:
label_align8_n_done_56:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // 16bit paired dwordx4 store tt0=0,1
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_28             // skip scalar fallback
label_subtile_scalar_fallback_28:  /// scalar fallback for d0=0 when d0=1 is OOB

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+16], v[vgprValuC+17] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+18], v[vgprValuC+19] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_57              // interior M block -> mask stays -1
s_lshl_b32 s66, s12, 2                             // validM_wave * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_57:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 128            // clamped > 128? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_57              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_57              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_57:
label_align8_n_done_57:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_28:  /// after paired/fallback store tt0=1
s_cmpk_gt_u32 s[sgprSubtileMGuard], 2              // quick-exit: numValidMBlocks > 2? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N7_end     // quick-exit: M OOB at blockIdxM=2, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // paired store: both M-blocks valid? (MGuard > 3)
s_cbranch_scc0 label_subtile_scalar_fallback_29    // only d0=2 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=2 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+24], v[vgprValuC+25] // sba=0 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+26], v[vgprValuC+27] // sba=0 tt0=2[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+28], v[vgprValuC+29] // sba=1 tt0=2[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+30], v[vgprValuC+31] // sba=1 tt0=2[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // SubtileMGuard > 4? (block fully interior)
s_cbranch_scc1 label_align8_m_done_58              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 32                             // validRows = validM_wave - 32
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_58:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 128            // clamped > 128? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_58              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_58              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_58:
label_align8_n_done_58:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 // 16bit paired dwordx4 store tt0=2,3
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_29             // skip scalar fallback
label_subtile_scalar_fallback_29:  /// scalar fallback for d0=2 when d0=3 is OOB

/* bf16 orphan subtile tt0=2: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+24], v[vgprValuC+25] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+26], v[vgprValuC+27] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 3              // SubtileMGuard > 3? (block fully interior)
s_cbranch_scc1 label_align8_m_done_59              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 32                             // validRows = validM_wave - 32
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_59:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 128            // clamped > 128? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_59              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_59              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_59:
label_align8_n_done_59:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:64 // orphan tt0=2 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_29:  /// after paired/fallback store tt0=3
s_cmpk_gt_u32 s[sgprSubtileMGuard], 4              // quick-exit: numValidMBlocks > 4? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N7_end     // quick-exit: M OOB at blockIdxM=4, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // paired store: both M-blocks valid? (MGuard > 5)
s_cbranch_scc0 label_subtile_scalar_fallback_30    // only d0=4 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=4 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+32], v[vgprValuC+33] // sba=0 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+34], v[vgprValuC+35] // sba=0 tt0=4[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+36], v[vgprValuC+37] // sba=1 tt0=4[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+38], v[vgprValuC+39] // sba=1 tt0=4[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // SubtileMGuard > 6? (block fully interior)
s_cbranch_scc1 label_align8_m_done_60              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 64                             // validRows = validM_wave - 64
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_60:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 128            // clamped > 128? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_60              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_60              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_60:
label_align8_n_done_60:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 // 16bit paired dwordx4 store tt0=4,5
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_30             // skip scalar fallback
label_subtile_scalar_fallback_30:  /// scalar fallback for d0=4 when d0=5 is OOB

/* bf16 orphan subtile tt0=4: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+32], v[vgprValuC+33] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+34], v[vgprValuC+35] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 5              // SubtileMGuard > 5? (block fully interior)
s_cbranch_scc1 label_align8_m_done_61              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 64                             // validRows = validM_wave - 64
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_61:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 128            // clamped > 128? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_61              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_61              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_61:
label_align8_n_done_61:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:128 // orphan tt0=4 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_30:  /// after paired/fallback store tt0=5
s_cmpk_gt_u32 s[sgprSubtileMGuard], 6              // quick-exit: numValidMBlocks > 6? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_store_N7_end     // quick-exit: M OOB at blockIdxM=6, skip rest of N group
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // paired store: both M-blocks valid? (MGuard > 7)
s_cbranch_scc0 label_subtile_scalar_fallback_31    // only d0=6 valid -> scalar fallback

/* bf16 paired dwordx4 store tt0=6 (sba=0+sba=1): pack 8 f32 accvgprs -> 4 bf16 dwords */
v_cvt_pk_bf16_f32 v10, v[vgprValuC+40], v[vgprValuC+41] // sba=0 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+42], v[vgprValuC+43] // sba=0 tt0=6[2:3] -> bf16
v_cvt_pk_bf16_f32 v12, v[vgprValuC+44], v[vgprValuC+45] // sba=1 tt0=6[0:1] -> bf16
v_cvt_pk_bf16_f32 v13, v[vgprValuC+46], v[vgprValuC+47] // sba=1 tt0=6[2:3] -> bf16

/* ds_bpermute in-place: gather packed dwords from partner lane-group */
ds_bpermute_b32 v10, v14, v10                      // perm dword 0
ds_bpermute_b32 v11, v14, v11                      // perm dword 1
ds_bpermute_b32 v12, v14, v12                      // perm dword 2
ds_bpermute_b32 v13, v14, v13                      // perm dword 3
v_add_u32 v16, v9, v15                             // adjusted D addr = addrDVgpr + lane_group*8
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 8              // SubtileMGuard > 8? (block fully interior)
s_cbranch_scc1 label_align8_m_done_62              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 96                             // validRows = validM_wave - 96
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 1                             // validRows * 2
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_62:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 128            // clamped > 128? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_62              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_62              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_62:
label_align8_n_done_62:
s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)

/* v_permlane32_swap_b32: swap across lane-32 boundary */
v_permlane32_swap_b32 v10, v12                     // swap dwords 0↔2
v_permlane32_swap_b32 v11, v13                     // swap dwords 1↔3
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_dwordx4: write 8 16bit values (4 dwords, 2-aligned src) */
buffer_store_dwordx4 v[10:13], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 // 16bit paired dwordx4 store tt0=6,7
s_mov_b64 exec, -1                                 // restore exec
s_nop 0                                            // 1 wait state: WAR hazard between store src and next pack dst
s_branch label_subtile_after_paired_31             // skip scalar fallback
label_subtile_scalar_fallback_31:  /// scalar fallback for d0=6 when d0=7 is OOB

/* bf16 orphan subtile tt0=6: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s64, s[sgprWorkGroup0], 512              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s64                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 1, v13                              // waveId0 = waveId & 1
s_mov_b32 s64, 256                                 // waveM_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // wave_M_off = waveId0 * 256
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_lshrrev_b32 v13, 1, v13                          // waveId1 = waveId / 2
s_mov_b32 s64, 256                                 // waveN_stride_bpe=256
v_mul_lo_u32 v13, v13, s64                         // waveId1 * 256
v_mul_lo_u32 v13, v13, s[sgprStrideD1J]            // wave_N_off = waveId1 * 256 * StrideD1J
v_add_u32 v12, v12, v13                            // vaddr += wave_N_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+40], v[vgprValuC+41] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+42], v[vgprValuC+43] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[64:65], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 7              // SubtileMGuard > 7? (block fully interior)
s_cbranch_scc1 label_align8_m_done_63              // interior M block -> mask stays -1
s_sub_u32 s66, s12, 96                             // validRows = validM_wave - 96
s_cselect_b32 s66, 0, s66                          // clamp to 0
s_lshl_b32 s66, s66, 2                             // validRows * 4
s_sub_u32 s66, 64, s66                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[64:65], -1, s66                       // M mask = -1 >> shiftAmt
label_align8_m_done_63:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 128            // clamped > 128? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_63              // interior N block -> mask unchanged
s_and_b32 s66, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_63              // partialN==0 -> full 16-col block
s_lshl_b32 s66, 1, s66                             // 1 << partialN
s_sub_u32 s66, s66, 1                              // (1 << partialN) - 1
s_lshl_b32 s67, s66, 16                            // replicate to hi16
s_or_b32 s66, s66, s67                             // N mask word = lo16 | hi16
s_and_b32 s64, s64, s66                            // mask_lo &= N mask
s_and_b32 s65, s65, s66                            // mask_hi &= N mask
label_align8_n_full_63:
label_align8_n_done_63:
s_mov_b64 exec, s[64:65]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:192 // orphan tt0=6 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_after_paired_31:  /// after paired/fallback store tt0=7
label_subtile_skip_store_N7_end:  /// end of N group blockIdxN=7 (M cbranch target)
label_subtile_all_stores_end_1:  /// end of all subtile NonEdge D stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End                              // jump to end
label_GW_B0_FD0_VW4_GSU1_NonEdgeEnd:
label_GW_B0_FD0_VW4_GSU1_Then:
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
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s14, label_GW_End, 4                     // target branch offset
s_cmp_ge_i32 s14, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_1       // jump when positive
s_abs_i32 s14, s14                                 // abs offset
s_sub_u32 s12, s12, s14                            // sub target branch offset
s_subb_u32 s13, s13, 0                             // sub high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_End
label_ThenDeferredReturnDir_1:
s_add_u32 s12, s12, s14                            // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_End
label_GW_B0_FD0_VW4_GSU1_Else:
label_GW_B0_FD0_VW1_GSU1_Else:
label_GW_B0_FD0_VW1_GSU1_Then:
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
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s14, label_GW_End, 4                     // target branch offset
s_cmp_ge_i32 s14, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir         // jump when positive
s_abs_i32 s14, s14                                 // abs offset
s_sub_u32 s12, s12, s14                            // sub target branch offset
s_subb_u32 s13, s13, 0                             // sub high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_End
label_ThenDeferredReturnDir:
s_add_u32 s12, s12, s14                            // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_End
label_GW_End:
label_PersistentLoopClose:
s_cmp_ge_u32 s[sgprNextTile], s[sgprTotalTiles]    // Check whether assigned work is exhausted
s_cbranch_scc1 label_StaticGrid_CloseDone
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
label_GW_B0_FD0_VW1_Then_Deferred:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=64 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw1); (0,0,0,1:vw1); (0,0,0,2:vw1); (0,0,0,3:vw1); (0,1,0,0:vw1); (0,1,0,1:vw1); (0,1,0,2:vw1); (0,1,0,3:vw1); (0,2,0,0:vw1); (0,2,0,1:vw1); (0,2,0,2:vw1); (0,2,0,3:vw1); (0,3,0,0:vw1); (0,3,0,1:vw1); (0,3,0,2:vw1); (0,3,0,3:vw1); (0,4,0,0:vw1); (0,4,0,1:vw1); (0,4,0,2:vw1); (0,4,0,3:vw1); (0,5,0,0:vw1); (0,5,0,1:vw1); (0,5,0,2:vw1); (0,5,0,3:vw1); (0,6,0,0:vw1); (0,6,0,1:vw1); (0,6,0,2:vw1); (0,6,0,3:vw1); (0,7,0,0:vw1); (0,7,0,1:vw1); (0,7,0,2:vw1); (0,7,0,3:vw1); (1,0,0,0:vw1); (1,0,0,1:vw1); (1,0,0,2:vw1); (1,0,0,3:vw1); (1,1,0,0:vw1); (1,1,0,1:vw1); (1,1,0,2:vw1); (1,1,0,3:vw1); (1,2,0,0:vw1); (1,2,0,1:vw1); (1,2,0,2:vw1); (1,2,0,3:vw1); (1,3,0,0:vw1); (1,3,0,1:vw1); (1,3,0,2:vw1); (1,3,0,3:vw1); (1,4,0,0:vw1); (1,4,0,1:vw1); (1,4,0,2:vw1); (1,4,0,3:vw1); (1,5,0,0:vw1); (1,5,0,1:vw1); (1,5,0,2:vw1); (1,5,0,3:vw1); (1,6,0,0:vw1); (1,6,0,1:vw1); (1,6,0,2:vw1); (1,6,0,3:vw1); (1,7,0,0:vw1); (1,7,0,1:vw1); (1,7,0,2:vw1); (1,7,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[64:65], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v80, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v80, v8, v80, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v81, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v81, v8, v81, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v82, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v82, v8, v82, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v83, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v83, v8, v83, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v84, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v84, v8, v84, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,1,1) */
v_add_co_u32 v6, vcc, v1, 17                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v85, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v85, v8, v85, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,1,2) */
v_add_co_u32 v6, vcc, v1, 18                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v86, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v86, v8, v86, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,1,3) */
v_add_co_u32 v6, vcc, v1, 19                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v87, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v87, v8, v87, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v88, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v88, v8, v88, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,2,1) */
v_add_co_u32 v6, vcc, v1, 33                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v89, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v89, v8, v89, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,2,2) */
v_add_co_u32 v6, vcc, v1, 34                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v90, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v90, v8, v90, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,2,3) */
v_add_co_u32 v6, vcc, v1, 35                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v91, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v91, v8, v91, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v92, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v92, v8, v92, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,3,1) */
v_add_co_u32 v6, vcc, v1, 49                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v93, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v93, v8, v93, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,3,2) */
v_add_co_u32 v6, vcc, v1, 50                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v94, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v94, v8, v94, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,3,3) */
v_add_co_u32 v6, vcc, v1, 51                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v95, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v95, v8, v95, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v96, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v96, v8, v96, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,4,1) */
s_mov_b32 s64, 65                                  // coordOffset0 d0=4 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v97, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v97, v8, v97, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,4,2) */
s_mov_b32 s64, 66                                  // coordOffset0 d0=4 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v98, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v98, v8, v98, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,4,3) */
s_mov_b32 s64, 67                                  // coordOffset0 d0=4 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v99, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v99, v8, v99, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,5,0) */
s_mov_b32 s64, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v100, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v100, v8, v100, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,5,1) */
s_mov_b32 s64, 81                                  // coordOffset0 d0=5 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v101, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v101, v8, v101, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,5,2) */
s_mov_b32 s64, 82                                  // coordOffset0 d0=5 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v102, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v102, v8, v102, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,5,3) */
s_mov_b32 s64, 83                                  // coordOffset0 d0=5 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v103, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v103, v8, v103, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,6,0) */
s_mov_b32 s64, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v104, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v104, v8, v104, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,6,1) */
s_mov_b32 s64, 97                                  // coordOffset0 d0=6 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v105, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v105, v8, v105, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,6,2) */
s_mov_b32 s64, 98                                  // coordOffset0 d0=6 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v106, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v106, v8, v106, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,6,3) */
s_mov_b32 s64, 99                                  // coordOffset0 d0=6 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v107, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v107, v8, v107, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,7,0) */
s_mov_b32 s64, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v108, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v108, v8, v108, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,7,1) */
s_mov_b32 s64, 113                                 // coordOffset0 d0=7 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v109, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v109, v8, v109, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,7,2) */
s_mov_b32 s64, 114                                 // coordOffset0 d0=7 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v110, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v110, v8, v110, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,7,3) */
s_mov_b32 s64, 115                                 // coordOffset0 d0=7 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v111, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v111, v8, v111, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s64, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s64                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s64, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s64                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[64:65], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v112, v5, v1, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v112, v8, v112, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v113, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v113, v8, v113, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v114, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v114, v8, v114, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v115, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v115, v8, v115, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v116, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v116, v8, v116, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,1,1) */
v_add_co_u32 v6, vcc, v1, 17                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v117, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v117, v8, v117, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,1,2) */
v_add_co_u32 v6, vcc, v1, 18                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v118, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v118, v8, v118, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,1,3) */
v_add_co_u32 v6, vcc, v1, 19                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v119, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v119, v8, v119, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v120, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v120, v8, v120, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,2,1) */
v_add_co_u32 v6, vcc, v1, 33                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v121, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v121, v8, v121, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,2,2) */
v_add_co_u32 v6, vcc, v1, 34                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v122, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v122, v8, v122, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,2,3) */
v_add_co_u32 v6, vcc, v1, 35                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v123, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v123, v8, v123, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v124, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v124, v8, v124, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,3,1) */
v_add_co_u32 v6, vcc, v1, 49                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v125, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v125, v8, v125, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,3,2) */
v_add_co_u32 v6, vcc, v1, 50                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v126, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v126, v8, v126, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,3,3) */
v_add_co_u32 v6, vcc, v1, 51                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v127, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v127, v8, v127, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v128, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v128, v8, v128, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,4,1) */
s_mov_b32 s64, 65                                  // coordOffset0 d0=4 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v129, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v129, v8, v129, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,4,2) */
s_mov_b32 s64, 66                                  // coordOffset0 d0=4 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v130, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v130, v8, v130, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,4,3) */
s_mov_b32 s64, 67                                  // coordOffset0 d0=4 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v131, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v131, v8, v131, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,5,0) */
s_mov_b32 s64, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v132, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v132, v8, v132, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,5,1) */
s_mov_b32 s64, 81                                  // coordOffset0 d0=5 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v133, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v133, v8, v133, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,5,2) */
s_mov_b32 s64, 82                                  // coordOffset0 d0=5 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v134, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v134, v8, v134, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,5,3) */
s_mov_b32 s64, 83                                  // coordOffset0 d0=5 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v135, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v135, v8, v135, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,6,0) */
s_mov_b32 s64, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v136, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v136, v8, v136, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,6,1) */
s_mov_b32 s64, 97                                  // coordOffset0 d0=6 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v137, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v137, v8, v137, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,6,2) */
s_mov_b32 s64, 98                                  // coordOffset0 d0=6 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v138, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v138, v8, v138, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,6,3) */
s_mov_b32 s64, 99                                  // coordOffset0 d0=6 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v139, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v139, v8, v139, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,7,0) */
s_mov_b32 s64, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v140, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v140, v8, v140, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,7,1) */
s_mov_b32 s64, 113                                 // coordOffset0 d0=7 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v141, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v141, v8, v141, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,7,2) */
s_mov_b32 s64, 114                                 // coordOffset0 d0=7 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v142, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v142, v8, v142, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,7,3) */
s_mov_b32 s64, 115                                 // coordOffset0 d0=7 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v143, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v143, v8, v143, s[68:69]             // LDD clip if OOB. offset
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
v_accvgpr_read_b32 v[vgprValuC+44], acc32          // copy acc to vreg[32]
v_accvgpr_read_b32 v[vgprValuC+45], acc33          // copy acc to vreg[33]
v_accvgpr_read_b32 v[vgprValuC+46], acc34          // copy acc to vreg[34]
v_accvgpr_read_b32 v[vgprValuC+47], acc35          // copy acc to vreg[35]
v_accvgpr_read_b32 v[vgprValuC+48], acc36          // copy acc to vreg[36]
v_accvgpr_read_b32 v[vgprValuC+49], acc37          // copy acc to vreg[37]
v_accvgpr_read_b32 v[vgprValuC+50], acc38          // copy acc to vreg[38]
v_accvgpr_read_b32 v[vgprValuC+51], acc39          // copy acc to vreg[39]
v_accvgpr_read_b32 v[vgprValuC+52], acc40          // copy acc to vreg[40]
v_accvgpr_read_b32 v[vgprValuC+53], acc41          // copy acc to vreg[41]
v_accvgpr_read_b32 v[vgprValuC+54], acc42          // copy acc to vreg[42]
v_accvgpr_read_b32 v[vgprValuC+55], acc43          // copy acc to vreg[43]
v_accvgpr_read_b32 v[vgprValuC+56], acc44          // copy acc to vreg[44]
v_accvgpr_read_b32 v[vgprValuC+57], acc45          // copy acc to vreg[45]
v_accvgpr_read_b32 v[vgprValuC+58], acc46          // copy acc to vreg[46]
v_accvgpr_read_b32 v[vgprValuC+59], acc47          // copy acc to vreg[47]
v_accvgpr_read_b32 v[vgprValuC+60], acc48          // copy acc to vreg[48]
v_accvgpr_read_b32 v[vgprValuC+61], acc49          // copy acc to vreg[49]
v_accvgpr_read_b32 v[vgprValuC+62], acc50          // copy acc to vreg[50]
v_accvgpr_read_b32 v[vgprValuC+63], acc51          // copy acc to vreg[51]
v_accvgpr_read_b32 v[vgprValuC+64], acc52          // copy acc to vreg[52]
v_accvgpr_read_b32 v[vgprValuC+65], acc53          // copy acc to vreg[53]
v_accvgpr_read_b32 v[vgprValuC+66], acc54          // copy acc to vreg[54]
v_accvgpr_read_b32 v[vgprValuC+67], acc55          // copy acc to vreg[55]
v_accvgpr_read_b32 v[vgprValuC+68], acc56          // copy acc to vreg[56]
v_accvgpr_read_b32 v[vgprValuC+69], acc57          // copy acc to vreg[57]
v_accvgpr_read_b32 v[vgprValuC+70], acc58          // copy acc to vreg[58]
v_accvgpr_read_b32 v[vgprValuC+71], acc59          // copy acc to vreg[59]
v_accvgpr_read_b32 v[vgprValuC+72], acc60          // copy acc to vreg[60]
v_accvgpr_read_b32 v[vgprValuC+73], acc61          // copy acc to vreg[61]
v_accvgpr_read_b32 v[vgprValuC+74], acc62          // copy acc to vreg[62]
v_accvgpr_read_b32 v[vgprValuC+75], acc63          // copy acc to vreg[63]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 0, 0, 1), (0, 0, 0, 2), (0, 0, 0, 3), (0, 1, 0, 0), (0, 1, 0, 1), (0, 1, 0, 2), (0, 1, 0, 3), (0, 2, 0, 0), (0, 2, 0, 1), (0, 2, 0, 2), (0, 2, 0, 3), (0, 3, 0, 0), (0, 3, 0, 1), (0, 3, 0, 2), (0, 3, 0, 3), (0, 4, 0, 0), (0, 4, 0, 1), (0, 4, 0, 2), (0, 4, 0, 3), (0, 5, 0, 0), (0, 5, 0, 1), (0, 5, 0, 2), (0, 5, 0, 3), (0, 6, 0, 0), (0, 6, 0, 1), (0, 6, 0, 2), (0, 6, 0, 3), (0, 7, 0, 0), (0, 7, 0, 1), (0, 7, 0, 2), (0, 7, 0, 3), (1, 0, 0, 0), (1, 0, 0, 1), (1, 0, 0, 2), (1, 0, 0, 3), (1, 1, 0, 0), (1, 1, 0, 1), (1, 1, 0, 2), (1, 1, 0, 3), (1, 2, 0, 0), (1, 2, 0, 1), (1, 2, 0, 2), (1, 2, 0, 3), (1, 3, 0, 0), (1, 3, 0, 1), (1, 3, 0, 2), (1, 3, 0, 3), (1, 4, 0, 0), (1, 4, 0, 1), (1, 4, 0, 2), (1, 4, 0, 3), (1, 5, 0, 0), (1, 5, 0, 1), (1, 5, 0, 2), (1, 5, 0, 3), (1, 6, 0, 0), (1, 6, 0, 1), (1, 6, 0, 2), (1, 6, 0, 3), (1, 7, 0, 0), (1, 7, 0, 1), (1, 7, 0, 2), (1, 7, 0, 3)] */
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

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_cvt_pk_bf16_f32 v9, v[vgprValuC+5], v[vgprValuC+5] // convert C to bf16 in gwvw==1
buffer_store_short v9, v80, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v17, v[vgprValuC+13], v[vgprValuC+13] // convert C to bf16 in gwvw==1
buffer_store_short v17, v81, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v18, v[vgprValuC+14], v[vgprValuC+14] // convert C to bf16 in gwvw==1
buffer_store_short v18, v82, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v19, v[vgprValuC+15], v[vgprValuC+15] // convert C to bf16 in gwvw==1
buffer_store_short v19, v83, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v20, v[vgprValuC+16], v[vgprValuC+16] // convert C to bf16 in gwvw==1
buffer_store_short v20, v84, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v21, v[vgprValuC+17], v[vgprValuC+17] // convert C to bf16 in gwvw==1
buffer_store_short v21, v85, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v22, v[vgprValuC+18], v[vgprValuC+18] // convert C to bf16 in gwvw==1
buffer_store_short v22, v86, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v23, v[vgprValuC+19], v[vgprValuC+19] // convert C to bf16 in gwvw==1
buffer_store_short v23, v87, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v24, v[vgprValuC+20], v[vgprValuC+20] // convert C to bf16 in gwvw==1
buffer_store_short v24, v88, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v25, v[vgprValuC+21], v[vgprValuC+21] // convert C to bf16 in gwvw==1
buffer_store_short v25, v89, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v26, v[vgprValuC+22], v[vgprValuC+22] // convert C to bf16 in gwvw==1
buffer_store_short v26, v90, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v27, v[vgprValuC+23], v[vgprValuC+23] // convert C to bf16 in gwvw==1
buffer_store_short v27, v91, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v28, v[vgprValuC+24], v[vgprValuC+24] // convert C to bf16 in gwvw==1
buffer_store_short v28, v92, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v29, v[vgprValuC+25], v[vgprValuC+25] // convert C to bf16 in gwvw==1
buffer_store_short v29, v93, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v30, v[vgprValuC+26], v[vgprValuC+26] // convert C to bf16 in gwvw==1
buffer_store_short v30, v94, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v31, v[vgprValuC+27], v[vgprValuC+27] // convert C to bf16 in gwvw==1
buffer_store_short v31, v95, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+28] // convert C to bf16 in gwvw==1
buffer_store_short v32, v96, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v33, v[vgprValuC+29], v[vgprValuC+29] // convert C to bf16 in gwvw==1
buffer_store_short v33, v97, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v34, v[vgprValuC+30], v[vgprValuC+30] // convert C to bf16 in gwvw==1
buffer_store_short v34, v98, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v35, v[vgprValuC+31], v[vgprValuC+31] // convert C to bf16 in gwvw==1
buffer_store_short v35, v99, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+32] // convert C to bf16 in gwvw==1
buffer_store_short v36, v100, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v37, v[vgprValuC+33], v[vgprValuC+33] // convert C to bf16 in gwvw==1
buffer_store_short v37, v101, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v38, v[vgprValuC+34], v[vgprValuC+34] // convert C to bf16 in gwvw==1
buffer_store_short v38, v102, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v39, v[vgprValuC+35], v[vgprValuC+35] // convert C to bf16 in gwvw==1
buffer_store_short v39, v103, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v40, v[vgprValuC+36], v[vgprValuC+36] // convert C to bf16 in gwvw==1
buffer_store_short v40, v104, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v41, v[vgprValuC+37], v[vgprValuC+37] // convert C to bf16 in gwvw==1
buffer_store_short v41, v105, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v42, v[vgprValuC+38], v[vgprValuC+38] // convert C to bf16 in gwvw==1
buffer_store_short v42, v106, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v43, v[vgprValuC+39], v[vgprValuC+39] // convert C to bf16 in gwvw==1
buffer_store_short v43, v107, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v44, v[vgprValuC+40], v[vgprValuC+40] // convert C to bf16 in gwvw==1
buffer_store_short v44, v108, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v45, v[vgprValuC+41], v[vgprValuC+41] // convert C to bf16 in gwvw==1
buffer_store_short v45, v109, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v46, v[vgprValuC+42], v[vgprValuC+42] // convert C to bf16 in gwvw==1
buffer_store_short v46, v110, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v47, v[vgprValuC+43], v[vgprValuC+43] // convert C to bf16 in gwvw==1
buffer_store_short v47, v111, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v48, v[vgprValuC+44], v[vgprValuC+44] // convert C to bf16 in gwvw==1
buffer_store_short v48, v112, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v49, v[vgprValuC+45], v[vgprValuC+45] // convert C to bf16 in gwvw==1
buffer_store_short v49, v113, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v50, v[vgprValuC+46], v[vgprValuC+46] // convert C to bf16 in gwvw==1
buffer_store_short v50, v114, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v51, v[vgprValuC+47], v[vgprValuC+47] // convert C to bf16 in gwvw==1
buffer_store_short v51, v115, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v52, v[vgprValuC+48], v[vgprValuC+48] // convert C to bf16 in gwvw==1
buffer_store_short v52, v116, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v53, v[vgprValuC+49], v[vgprValuC+49] // convert C to bf16 in gwvw==1
buffer_store_short v53, v117, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v54, v[vgprValuC+50], v[vgprValuC+50] // convert C to bf16 in gwvw==1
buffer_store_short v54, v118, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v55, v[vgprValuC+51], v[vgprValuC+51] // convert C to bf16 in gwvw==1
buffer_store_short v55, v119, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v56, v[vgprValuC+52], v[vgprValuC+52] // convert C to bf16 in gwvw==1
buffer_store_short v56, v120, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v57, v[vgprValuC+53], v[vgprValuC+53] // convert C to bf16 in gwvw==1
buffer_store_short v57, v121, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v58, v[vgprValuC+54], v[vgprValuC+54] // convert C to bf16 in gwvw==1
buffer_store_short v58, v122, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v59, v[vgprValuC+55], v[vgprValuC+55] // convert C to bf16 in gwvw==1
buffer_store_short v59, v123, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v60, v[vgprValuC+56], v[vgprValuC+56] // convert C to bf16 in gwvw==1
buffer_store_short v60, v124, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v61, v[vgprValuC+57], v[vgprValuC+57] // convert C to bf16 in gwvw==1
buffer_store_short v61, v125, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v62, v[vgprValuC+58], v[vgprValuC+58] // convert C to bf16 in gwvw==1
buffer_store_short v62, v126, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v63, v[vgprValuC+59], v[vgprValuC+59] // convert C to bf16 in gwvw==1
buffer_store_short v63, v127, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v64, v[vgprValuC+60], v[vgprValuC+60] // convert C to bf16 in gwvw==1
buffer_store_short v64, v128, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v65, v[vgprValuC+61], v[vgprValuC+61] // convert C to bf16 in gwvw==1
buffer_store_short v65, v129, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v66, v[vgprValuC+62], v[vgprValuC+62] // convert C to bf16 in gwvw==1
buffer_store_short v66, v130, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v67, v[vgprValuC+63], v[vgprValuC+63] // convert C to bf16 in gwvw==1
buffer_store_short v67, v131, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v68, v[vgprValuC+64], v[vgprValuC+64] // convert C to bf16 in gwvw==1
buffer_store_short v68, v132, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v69, v[vgprValuC+65], v[vgprValuC+65] // convert C to bf16 in gwvw==1
buffer_store_short v69, v133, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v70, v[vgprValuC+66], v[vgprValuC+66] // convert C to bf16 in gwvw==1
buffer_store_short v70, v134, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v71, v[vgprValuC+67], v[vgprValuC+67] // convert C to bf16 in gwvw==1
buffer_store_short v71, v135, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v72, v[vgprValuC+68], v[vgprValuC+68] // convert C to bf16 in gwvw==1
buffer_store_short v72, v136, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v73, v[vgprValuC+69], v[vgprValuC+69] // convert C to bf16 in gwvw==1
buffer_store_short v73, v137, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v74, v[vgprValuC+70], v[vgprValuC+70] // convert C to bf16 in gwvw==1
buffer_store_short v74, v138, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v75, v[vgprValuC+71], v[vgprValuC+71] // convert C to bf16 in gwvw==1
buffer_store_short v75, v139, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v76, v[vgprValuC+72], v[vgprValuC+72] // convert C to bf16 in gwvw==1
buffer_store_short v76, v140, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v77, v[vgprValuC+73], v[vgprValuC+73] // convert C to bf16 in gwvw==1
buffer_store_short v77, v141, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v78, v[vgprValuC+74], v[vgprValuC+74] // convert C to bf16 in gwvw==1
buffer_store_short v78, v142, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v79, v[vgprValuC+75], v[vgprValuC+75] // convert C to bf16 in gwvw==1
buffer_store_short v79, v143, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw1); (2,0,0,1:vw1); (2,0,0,2:vw1); (2,0,0,3:vw1); (2,1,0,0:vw1); (2,1,0,1:vw1); (2,1,0,2:vw1); (2,1,0,3:vw1); (2,2,0,0:vw1); (2,2,0,1:vw1); (2,2,0,2:vw1); (2,2,0,3:vw1); (2,3,0,0:vw1); (2,3,0,1:vw1); (2,3,0,2:vw1); (2,3,0,3:vw1); (2,4,0,0:vw1); (2,4,0,1:vw1); (2,4,0,2:vw1); (2,4,0,3:vw1); (2,5,0,0:vw1); (2,5,0,1:vw1); (2,5,0,2:vw1); (2,5,0,3:vw1); (2,6,0,0:vw1); (2,6,0,1:vw1); (2,6,0,2:vw1); (2,6,0,3:vw1); (2,7,0,0:vw1); (2,7,0,1:vw1); (2,7,0,2:vw1); (2,7,0,3:vw1); (3,0,0,0:vw1); (3,0,0,1:vw1); (3,0,0,2:vw1); (3,0,0,3:vw1); (3,1,0,0:vw1); (3,1,0,1:vw1); (3,1,0,2:vw1); (3,1,0,3:vw1); (3,2,0,0:vw1); (3,2,0,1:vw1); (3,2,0,2:vw1); (3,2,0,3:vw1); (3,3,0,0:vw1); (3,3,0,1:vw1); (3,3,0,2:vw1); (3,3,0,3:vw1); (3,4,0,0:vw1); (3,4,0,1:vw1); (3,4,0,2:vw1); (3,4,0,3:vw1); (3,5,0,0:vw1); (3,5,0,1:vw1); (3,5,0,2:vw1); (3,5,0,3:vw1); (3,6,0,0:vw1); (3,6,0,1:vw1); (3,6,0,2:vw1); (3,6,0,3:vw1); (3,7,0,0:vw1); (3,7,0,1:vw1); (3,7,0,2:vw1); (3,7,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s64, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s64                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s64, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s64                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[64:65], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v80, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v80, v8, v80, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v81, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v81, v8, v81, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v82, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v82, v8, v82, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v83, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v83, v8, v83, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v84, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v84, v8, v84, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,1,1) */
v_add_co_u32 v6, vcc, v1, 17                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v85, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v85, v8, v85, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,1,2) */
v_add_co_u32 v6, vcc, v1, 18                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v86, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v86, v8, v86, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,1,3) */
v_add_co_u32 v6, vcc, v1, 19                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v87, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v87, v8, v87, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v88, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v88, v8, v88, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,2,1) */
v_add_co_u32 v6, vcc, v1, 33                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v89, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v89, v8, v89, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,2,2) */
v_add_co_u32 v6, vcc, v1, 34                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v90, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v90, v8, v90, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,2,3) */
v_add_co_u32 v6, vcc, v1, 35                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v91, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v91, v8, v91, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v92, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v92, v8, v92, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,3,1) */
v_add_co_u32 v6, vcc, v1, 49                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v93, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v93, v8, v93, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,3,2) */
v_add_co_u32 v6, vcc, v1, 50                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v94, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v94, v8, v94, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,3,3) */
v_add_co_u32 v6, vcc, v1, 51                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v95, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v95, v8, v95, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v96, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v96, v8, v96, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,4,1) */
s_mov_b32 s64, 65                                  // coordOffset0 d0=4 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v97, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v97, v8, v97, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,4,2) */
s_mov_b32 s64, 66                                  // coordOffset0 d0=4 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v98, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v98, v8, v98, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,4,3) */
s_mov_b32 s64, 67                                  // coordOffset0 d0=4 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v99, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v99, v8, v99, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,5,0) */
s_mov_b32 s64, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v100, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v100, v8, v100, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,5,1) */
s_mov_b32 s64, 81                                  // coordOffset0 d0=5 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v101, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v101, v8, v101, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,5,2) */
s_mov_b32 s64, 82                                  // coordOffset0 d0=5 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v102, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v102, v8, v102, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,5,3) */
s_mov_b32 s64, 83                                  // coordOffset0 d0=5 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v103, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v103, v8, v103, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,6,0) */
s_mov_b32 s64, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v104, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v104, v8, v104, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,6,1) */
s_mov_b32 s64, 97                                  // coordOffset0 d0=6 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v105, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v105, v8, v105, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,6,2) */
s_mov_b32 s64, 98                                  // coordOffset0 d0=6 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v106, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v106, v8, v106, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,6,3) */
s_mov_b32 s64, 99                                  // coordOffset0 d0=6 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v107, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v107, v8, v107, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,7,0) */
s_mov_b32 s64, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v108, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v108, v8, v108, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,7,1) */
s_mov_b32 s64, 113                                 // coordOffset0 d0=7 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v109, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v109, v8, v109, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,7,2) */
s_mov_b32 s64, 114                                 // coordOffset0 d0=7 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v110, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v110, v8, v110, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,7,3) */
s_mov_b32 s64, 115                                 // coordOffset0 d0=7 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v111, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v111, v8, v111, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s64, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s64                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s64, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s64                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[64:65], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v112, v5, v1, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v112, v8, v112, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v113, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v113, v8, v113, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v114, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v114, v8, v114, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v115, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v115, v8, v115, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v116, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v116, v8, v116, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,1,1) */
v_add_co_u32 v6, vcc, v1, 17                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v117, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v117, v8, v117, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,1,2) */
v_add_co_u32 v6, vcc, v1, 18                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v118, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v118, v8, v118, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,1,3) */
v_add_co_u32 v6, vcc, v1, 19                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v119, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v119, v8, v119, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v120, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v120, v8, v120, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,2,1) */
v_add_co_u32 v6, vcc, v1, 33                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v121, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v121, v8, v121, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,2,2) */
v_add_co_u32 v6, vcc, v1, 34                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v122, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v122, v8, v122, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,2,3) */
v_add_co_u32 v6, vcc, v1, 35                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v123, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v123, v8, v123, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v124, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v124, v8, v124, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,3,1) */
v_add_co_u32 v6, vcc, v1, 49                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v125, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v125, v8, v125, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,3,2) */
v_add_co_u32 v6, vcc, v1, 50                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v126, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v126, v8, v126, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,3,3) */
v_add_co_u32 v6, vcc, v1, 51                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v127, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v127, v8, v127, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v128, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v128, v8, v128, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,4,1) */
s_mov_b32 s64, 65                                  // coordOffset0 d0=4 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v129, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v129, v8, v129, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,4,2) */
s_mov_b32 s64, 66                                  // coordOffset0 d0=4 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v130, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v130, v8, v130, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,4,3) */
s_mov_b32 s64, 67                                  // coordOffset0 d0=4 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v131, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v131, v8, v131, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,5,0) */
s_mov_b32 s64, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v132, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v132, v8, v132, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,5,1) */
s_mov_b32 s64, 81                                  // coordOffset0 d0=5 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v133, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v133, v8, v133, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,5,2) */
s_mov_b32 s64, 82                                  // coordOffset0 d0=5 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v134, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v134, v8, v134, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,5,3) */
s_mov_b32 s64, 83                                  // coordOffset0 d0=5 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v135, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v135, v8, v135, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,6,0) */
s_mov_b32 s64, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v136, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v136, v8, v136, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,6,1) */
s_mov_b32 s64, 97                                  // coordOffset0 d0=6 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v137, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v137, v8, v137, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,6,2) */
s_mov_b32 s64, 98                                  // coordOffset0 d0=6 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v138, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v138, v8, v138, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,6,3) */
s_mov_b32 s64, 99                                  // coordOffset0 d0=6 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v139, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v139, v8, v139, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,7,0) */
s_mov_b32 s64, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v140, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v140, v8, v140, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,7,1) */
s_mov_b32 s64, 113                                 // coordOffset0 d0=7 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v141, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v141, v8, v141, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,7,2) */
s_mov_b32 s64, 114                                 // coordOffset0 d0=7 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v142, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v142, v8, v142, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,7,3) */
s_mov_b32 s64, 115                                 // coordOffset0 d0=7 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v143, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v143, v8, v143, s[68:69]             // LDD clip if OOB. offset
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
v_accvgpr_read_b32 v[vgprValuC+44], acc96          // copy acc to vreg[96]
v_accvgpr_read_b32 v[vgprValuC+45], acc97          // copy acc to vreg[97]
v_accvgpr_read_b32 v[vgprValuC+46], acc98          // copy acc to vreg[98]
v_accvgpr_read_b32 v[vgprValuC+47], acc99          // copy acc to vreg[99]
v_accvgpr_read_b32 v[vgprValuC+48], acc100         // copy acc to vreg[100]
v_accvgpr_read_b32 v[vgprValuC+49], acc101         // copy acc to vreg[101]
v_accvgpr_read_b32 v[vgprValuC+50], acc102         // copy acc to vreg[102]
v_accvgpr_read_b32 v[vgprValuC+51], acc103         // copy acc to vreg[103]
v_accvgpr_read_b32 v[vgprValuC+52], acc104         // copy acc to vreg[104]
v_accvgpr_read_b32 v[vgprValuC+53], acc105         // copy acc to vreg[105]
v_accvgpr_read_b32 v[vgprValuC+54], acc106         // copy acc to vreg[106]
v_accvgpr_read_b32 v[vgprValuC+55], acc107         // copy acc to vreg[107]
v_accvgpr_read_b32 v[vgprValuC+56], acc108         // copy acc to vreg[108]
v_accvgpr_read_b32 v[vgprValuC+57], acc109         // copy acc to vreg[109]
v_accvgpr_read_b32 v[vgprValuC+58], acc110         // copy acc to vreg[110]
v_accvgpr_read_b32 v[vgprValuC+59], acc111         // copy acc to vreg[111]
v_accvgpr_read_b32 v[vgprValuC+60], acc112         // copy acc to vreg[112]
v_accvgpr_read_b32 v[vgprValuC+61], acc113         // copy acc to vreg[113]
v_accvgpr_read_b32 v[vgprValuC+62], acc114         // copy acc to vreg[114]
v_accvgpr_read_b32 v[vgprValuC+63], acc115         // copy acc to vreg[115]
v_accvgpr_read_b32 v[vgprValuC+64], acc116         // copy acc to vreg[116]
v_accvgpr_read_b32 v[vgprValuC+65], acc117         // copy acc to vreg[117]
v_accvgpr_read_b32 v[vgprValuC+66], acc118         // copy acc to vreg[118]
v_accvgpr_read_b32 v[vgprValuC+67], acc119         // copy acc to vreg[119]
v_accvgpr_read_b32 v[vgprValuC+68], acc120         // copy acc to vreg[120]
v_accvgpr_read_b32 v[vgprValuC+69], acc121         // copy acc to vreg[121]
v_accvgpr_read_b32 v[vgprValuC+70], acc122         // copy acc to vreg[122]
v_accvgpr_read_b32 v[vgprValuC+71], acc123         // copy acc to vreg[123]
v_accvgpr_read_b32 v[vgprValuC+72], acc124         // copy acc to vreg[124]
v_accvgpr_read_b32 v[vgprValuC+73], acc125         // copy acc to vreg[125]
v_accvgpr_read_b32 v[vgprValuC+74], acc126         // copy acc to vreg[126]
v_accvgpr_read_b32 v[vgprValuC+75], acc127         // copy acc to vreg[127]

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 0, 0, 1), (2, 0, 0, 2), (2, 0, 0, 3), (2, 1, 0, 0), (2, 1, 0, 1), (2, 1, 0, 2), (2, 1, 0, 3), (2, 2, 0, 0), (2, 2, 0, 1), (2, 2, 0, 2), (2, 2, 0, 3), (2, 3, 0, 0), (2, 3, 0, 1), (2, 3, 0, 2), (2, 3, 0, 3), (2, 4, 0, 0), (2, 4, 0, 1), (2, 4, 0, 2), (2, 4, 0, 3), (2, 5, 0, 0), (2, 5, 0, 1), (2, 5, 0, 2), (2, 5, 0, 3), (2, 6, 0, 0), (2, 6, 0, 1), (2, 6, 0, 2), (2, 6, 0, 3), (2, 7, 0, 0), (2, 7, 0, 1), (2, 7, 0, 2), (2, 7, 0, 3), (3, 0, 0, 0), (3, 0, 0, 1), (3, 0, 0, 2), (3, 0, 0, 3), (3, 1, 0, 0), (3, 1, 0, 1), (3, 1, 0, 2), (3, 1, 0, 3), (3, 2, 0, 0), (3, 2, 0, 1), (3, 2, 0, 2), (3, 2, 0, 3), (3, 3, 0, 0), (3, 3, 0, 1), (3, 3, 0, 2), (3, 3, 0, 3), (3, 4, 0, 0), (3, 4, 0, 1), (3, 4, 0, 2), (3, 4, 0, 3), (3, 5, 0, 0), (3, 5, 0, 1), (3, 5, 0, 2), (3, 5, 0, 3), (3, 6, 0, 0), (3, 6, 0, 1), (3, 6, 0, 2), (3, 6, 0, 3), (3, 7, 0, 0), (3, 7, 0, 1), (3, 7, 0, 2), (3, 7, 0, 3)] */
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

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_cvt_pk_bf16_f32 v9, v[vgprValuC+5], v[vgprValuC+5] // convert C to bf16 in gwvw==1
buffer_store_short v9, v80, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v17, v[vgprValuC+13], v[vgprValuC+13] // convert C to bf16 in gwvw==1
buffer_store_short v17, v81, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v18, v[vgprValuC+14], v[vgprValuC+14] // convert C to bf16 in gwvw==1
buffer_store_short v18, v82, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v19, v[vgprValuC+15], v[vgprValuC+15] // convert C to bf16 in gwvw==1
buffer_store_short v19, v83, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v20, v[vgprValuC+16], v[vgprValuC+16] // convert C to bf16 in gwvw==1
buffer_store_short v20, v84, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v21, v[vgprValuC+17], v[vgprValuC+17] // convert C to bf16 in gwvw==1
buffer_store_short v21, v85, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v22, v[vgprValuC+18], v[vgprValuC+18] // convert C to bf16 in gwvw==1
buffer_store_short v22, v86, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v23, v[vgprValuC+19], v[vgprValuC+19] // convert C to bf16 in gwvw==1
buffer_store_short v23, v87, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v24, v[vgprValuC+20], v[vgprValuC+20] // convert C to bf16 in gwvw==1
buffer_store_short v24, v88, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v25, v[vgprValuC+21], v[vgprValuC+21] // convert C to bf16 in gwvw==1
buffer_store_short v25, v89, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v26, v[vgprValuC+22], v[vgprValuC+22] // convert C to bf16 in gwvw==1
buffer_store_short v26, v90, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v27, v[vgprValuC+23], v[vgprValuC+23] // convert C to bf16 in gwvw==1
buffer_store_short v27, v91, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v28, v[vgprValuC+24], v[vgprValuC+24] // convert C to bf16 in gwvw==1
buffer_store_short v28, v92, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v29, v[vgprValuC+25], v[vgprValuC+25] // convert C to bf16 in gwvw==1
buffer_store_short v29, v93, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v30, v[vgprValuC+26], v[vgprValuC+26] // convert C to bf16 in gwvw==1
buffer_store_short v30, v94, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v31, v[vgprValuC+27], v[vgprValuC+27] // convert C to bf16 in gwvw==1
buffer_store_short v31, v95, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+28] // convert C to bf16 in gwvw==1
buffer_store_short v32, v96, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v33, v[vgprValuC+29], v[vgprValuC+29] // convert C to bf16 in gwvw==1
buffer_store_short v33, v97, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v34, v[vgprValuC+30], v[vgprValuC+30] // convert C to bf16 in gwvw==1
buffer_store_short v34, v98, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v35, v[vgprValuC+31], v[vgprValuC+31] // convert C to bf16 in gwvw==1
buffer_store_short v35, v99, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+32] // convert C to bf16 in gwvw==1
buffer_store_short v36, v100, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v37, v[vgprValuC+33], v[vgprValuC+33] // convert C to bf16 in gwvw==1
buffer_store_short v37, v101, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v38, v[vgprValuC+34], v[vgprValuC+34] // convert C to bf16 in gwvw==1
buffer_store_short v38, v102, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v39, v[vgprValuC+35], v[vgprValuC+35] // convert C to bf16 in gwvw==1
buffer_store_short v39, v103, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v40, v[vgprValuC+36], v[vgprValuC+36] // convert C to bf16 in gwvw==1
buffer_store_short v40, v104, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v41, v[vgprValuC+37], v[vgprValuC+37] // convert C to bf16 in gwvw==1
buffer_store_short v41, v105, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v42, v[vgprValuC+38], v[vgprValuC+38] // convert C to bf16 in gwvw==1
buffer_store_short v42, v106, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v43, v[vgprValuC+39], v[vgprValuC+39] // convert C to bf16 in gwvw==1
buffer_store_short v43, v107, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v44, v[vgprValuC+40], v[vgprValuC+40] // convert C to bf16 in gwvw==1
buffer_store_short v44, v108, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v45, v[vgprValuC+41], v[vgprValuC+41] // convert C to bf16 in gwvw==1
buffer_store_short v45, v109, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v46, v[vgprValuC+42], v[vgprValuC+42] // convert C to bf16 in gwvw==1
buffer_store_short v46, v110, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v47, v[vgprValuC+43], v[vgprValuC+43] // convert C to bf16 in gwvw==1
buffer_store_short v47, v111, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v48, v[vgprValuC+44], v[vgprValuC+44] // convert C to bf16 in gwvw==1
buffer_store_short v48, v112, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v49, v[vgprValuC+45], v[vgprValuC+45] // convert C to bf16 in gwvw==1
buffer_store_short v49, v113, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v50, v[vgprValuC+46], v[vgprValuC+46] // convert C to bf16 in gwvw==1
buffer_store_short v50, v114, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v51, v[vgprValuC+47], v[vgprValuC+47] // convert C to bf16 in gwvw==1
buffer_store_short v51, v115, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v52, v[vgprValuC+48], v[vgprValuC+48] // convert C to bf16 in gwvw==1
buffer_store_short v52, v116, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v53, v[vgprValuC+49], v[vgprValuC+49] // convert C to bf16 in gwvw==1
buffer_store_short v53, v117, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v54, v[vgprValuC+50], v[vgprValuC+50] // convert C to bf16 in gwvw==1
buffer_store_short v54, v118, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v55, v[vgprValuC+51], v[vgprValuC+51] // convert C to bf16 in gwvw==1
buffer_store_short v55, v119, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v56, v[vgprValuC+52], v[vgprValuC+52] // convert C to bf16 in gwvw==1
buffer_store_short v56, v120, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v57, v[vgprValuC+53], v[vgprValuC+53] // convert C to bf16 in gwvw==1
buffer_store_short v57, v121, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v58, v[vgprValuC+54], v[vgprValuC+54] // convert C to bf16 in gwvw==1
buffer_store_short v58, v122, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v59, v[vgprValuC+55], v[vgprValuC+55] // convert C to bf16 in gwvw==1
buffer_store_short v59, v123, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v60, v[vgprValuC+56], v[vgprValuC+56] // convert C to bf16 in gwvw==1
buffer_store_short v60, v124, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v61, v[vgprValuC+57], v[vgprValuC+57] // convert C to bf16 in gwvw==1
buffer_store_short v61, v125, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v62, v[vgprValuC+58], v[vgprValuC+58] // convert C to bf16 in gwvw==1
buffer_store_short v62, v126, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v63, v[vgprValuC+59], v[vgprValuC+59] // convert C to bf16 in gwvw==1
buffer_store_short v63, v127, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v64, v[vgprValuC+60], v[vgprValuC+60] // convert C to bf16 in gwvw==1
buffer_store_short v64, v128, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v65, v[vgprValuC+61], v[vgprValuC+61] // convert C to bf16 in gwvw==1
buffer_store_short v65, v129, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v66, v[vgprValuC+62], v[vgprValuC+62] // convert C to bf16 in gwvw==1
buffer_store_short v66, v130, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v67, v[vgprValuC+63], v[vgprValuC+63] // convert C to bf16 in gwvw==1
buffer_store_short v67, v131, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v68, v[vgprValuC+64], v[vgprValuC+64] // convert C to bf16 in gwvw==1
buffer_store_short v68, v132, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v69, v[vgprValuC+65], v[vgprValuC+65] // convert C to bf16 in gwvw==1
buffer_store_short v69, v133, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v70, v[vgprValuC+66], v[vgprValuC+66] // convert C to bf16 in gwvw==1
buffer_store_short v70, v134, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v71, v[vgprValuC+67], v[vgprValuC+67] // convert C to bf16 in gwvw==1
buffer_store_short v71, v135, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v72, v[vgprValuC+68], v[vgprValuC+68] // convert C to bf16 in gwvw==1
buffer_store_short v72, v136, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v73, v[vgprValuC+69], v[vgprValuC+69] // convert C to bf16 in gwvw==1
buffer_store_short v73, v137, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v74, v[vgprValuC+70], v[vgprValuC+70] // convert C to bf16 in gwvw==1
buffer_store_short v74, v138, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v75, v[vgprValuC+71], v[vgprValuC+71] // convert C to bf16 in gwvw==1
buffer_store_short v75, v139, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v76, v[vgprValuC+72], v[vgprValuC+72] // convert C to bf16 in gwvw==1
buffer_store_short v76, v140, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v77, v[vgprValuC+73], v[vgprValuC+73] // convert C to bf16 in gwvw==1
buffer_store_short v77, v141, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v78, v[vgprValuC+74], v[vgprValuC+74] // convert C to bf16 in gwvw==1
buffer_store_short v78, v142, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v79, v[vgprValuC+75], v[vgprValuC+75] // convert C to bf16 in gwvw==1
buffer_store_short v79, v143, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #2 (d1,d0,vc1,vc0) = */
/*    (4,0,0,0:vw1); (4,0,0,1:vw1); (4,0,0,2:vw1); (4,0,0,3:vw1); (4,1,0,0:vw1); (4,1,0,1:vw1); (4,1,0,2:vw1); (4,1,0,3:vw1); (4,2,0,0:vw1); (4,2,0,1:vw1); (4,2,0,2:vw1); (4,2,0,3:vw1); (4,3,0,0:vw1); (4,3,0,1:vw1); (4,3,0,2:vw1); (4,3,0,3:vw1); (4,4,0,0:vw1); (4,4,0,1:vw1); (4,4,0,2:vw1); (4,4,0,3:vw1); (4,5,0,0:vw1); (4,5,0,1:vw1); (4,5,0,2:vw1); (4,5,0,3:vw1); (4,6,0,0:vw1); (4,6,0,1:vw1); (4,6,0,2:vw1); (4,6,0,3:vw1); (4,7,0,0:vw1); (4,7,0,1:vw1); (4,7,0,2:vw1); (4,7,0,3:vw1); (5,0,0,0:vw1); (5,0,0,1:vw1); (5,0,0,2:vw1); (5,0,0,3:vw1); (5,1,0,0:vw1); (5,1,0,1:vw1); (5,1,0,2:vw1); (5,1,0,3:vw1); (5,2,0,0:vw1); (5,2,0,1:vw1); (5,2,0,2:vw1); (5,2,0,3:vw1); (5,3,0,0:vw1); (5,3,0,1:vw1); (5,3,0,2:vw1); (5,3,0,3:vw1); (5,4,0,0:vw1); (5,4,0,1:vw1); (5,4,0,2:vw1); (5,4,0,3:vw1); (5,5,0,0:vw1); (5,5,0,1:vw1); (5,5,0,2:vw1); (5,5,0,3:vw1); (5,6,0,0:vw1); (5,6,0,1:vw1); (5,6,0,2:vw1); (5,6,0,3:vw1); (5,7,0,0:vw1); (5,7,0,1:vw1); (5,7,0,2:vw1); (5,7,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(4,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s64, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s64                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s64, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s64                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[64:65], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v80, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v80, v8, v80, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v81, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v81, v8, v81, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v82, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v82, v8, v82, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v83, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v83, v8, v83, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v84, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v84, v8, v84, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,1,1) */
v_add_co_u32 v6, vcc, v1, 17                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v85, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v85, v8, v85, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,1,2) */
v_add_co_u32 v6, vcc, v1, 18                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v86, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v86, v8, v86, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,1,3) */
v_add_co_u32 v6, vcc, v1, 19                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v87, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v87, v8, v87, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v88, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v88, v8, v88, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,2,1) */
v_add_co_u32 v6, vcc, v1, 33                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v89, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v89, v8, v89, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,2,2) */
v_add_co_u32 v6, vcc, v1, 34                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v90, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v90, v8, v90, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,2,3) */
v_add_co_u32 v6, vcc, v1, 35                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v91, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v91, v8, v91, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v92, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v92, v8, v92, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,3,1) */
v_add_co_u32 v6, vcc, v1, 49                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v93, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v93, v8, v93, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,3,2) */
v_add_co_u32 v6, vcc, v1, 50                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v94, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v94, v8, v94, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,3,3) */
v_add_co_u32 v6, vcc, v1, 51                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v95, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v95, v8, v95, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v96, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v96, v8, v96, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,4,1) */
s_mov_b32 s64, 65                                  // coordOffset0 d0=4 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v97, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v97, v8, v97, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,4,2) */
s_mov_b32 s64, 66                                  // coordOffset0 d0=4 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v98, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v98, v8, v98, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,4,3) */
s_mov_b32 s64, 67                                  // coordOffset0 d0=4 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v99, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v99, v8, v99, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,5,0) */
s_mov_b32 s64, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v100, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v100, v8, v100, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,5,1) */
s_mov_b32 s64, 81                                  // coordOffset0 d0=5 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v101, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v101, v8, v101, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,5,2) */
s_mov_b32 s64, 82                                  // coordOffset0 d0=5 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v102, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v102, v8, v102, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,5,3) */
s_mov_b32 s64, 83                                  // coordOffset0 d0=5 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v103, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v103, v8, v103, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,6,0) */
s_mov_b32 s64, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v104, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v104, v8, v104, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,6,1) */
s_mov_b32 s64, 97                                  // coordOffset0 d0=6 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v105, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v105, v8, v105, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,6,2) */
s_mov_b32 s64, 98                                  // coordOffset0 d0=6 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v106, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v106, v8, v106, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,6,3) */
s_mov_b32 s64, 99                                  // coordOffset0 d0=6 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v107, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v107, v8, v107, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,7,0) */
s_mov_b32 s64, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v108, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v108, v8, v108, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,7,1) */
s_mov_b32 s64, 113                                 // coordOffset0 d0=7 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v109, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v109, v8, v109, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,7,2) */
s_mov_b32 s64, 114                                 // coordOffset0 d0=7 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v110, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v110, v8, v110, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,7,3) */
s_mov_b32 s64, 115                                 // coordOffset0 d0=7 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v111, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v111, v8, v111, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s64, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s64                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s64, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s64                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[64:65], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v112, v5, v1, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v112, v8, v112, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v113, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v113, v8, v113, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v114, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v114, v8, v114, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v115, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v115, v8, v115, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v116, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v116, v8, v116, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,1,1) */
v_add_co_u32 v6, vcc, v1, 17                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v117, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v117, v8, v117, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,1,2) */
v_add_co_u32 v6, vcc, v1, 18                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v118, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v118, v8, v118, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,1,3) */
v_add_co_u32 v6, vcc, v1, 19                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v119, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v119, v8, v119, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v120, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v120, v8, v120, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,2,1) */
v_add_co_u32 v6, vcc, v1, 33                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v121, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v121, v8, v121, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,2,2) */
v_add_co_u32 v6, vcc, v1, 34                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v122, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v122, v8, v122, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,2,3) */
v_add_co_u32 v6, vcc, v1, 35                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v123, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v123, v8, v123, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v124, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v124, v8, v124, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,3,1) */
v_add_co_u32 v6, vcc, v1, 49                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v125, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v125, v8, v125, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,3,2) */
v_add_co_u32 v6, vcc, v1, 50                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v126, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v126, v8, v126, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,3,3) */
v_add_co_u32 v6, vcc, v1, 51                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v127, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v127, v8, v127, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v128, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v128, v8, v128, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,4,1) */
s_mov_b32 s64, 65                                  // coordOffset0 d0=4 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v129, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v129, v8, v129, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,4,2) */
s_mov_b32 s64, 66                                  // coordOffset0 d0=4 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v130, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v130, v8, v130, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,4,3) */
s_mov_b32 s64, 67                                  // coordOffset0 d0=4 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v131, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v131, v8, v131, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,5,0) */
s_mov_b32 s64, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v132, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v132, v8, v132, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,5,1) */
s_mov_b32 s64, 81                                  // coordOffset0 d0=5 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v133, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v133, v8, v133, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,5,2) */
s_mov_b32 s64, 82                                  // coordOffset0 d0=5 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v134, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v134, v8, v134, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,5,3) */
s_mov_b32 s64, 83                                  // coordOffset0 d0=5 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v135, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v135, v8, v135, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,6,0) */
s_mov_b32 s64, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v136, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v136, v8, v136, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,6,1) */
s_mov_b32 s64, 97                                  // coordOffset0 d0=6 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v137, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v137, v8, v137, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,6,2) */
s_mov_b32 s64, 98                                  // coordOffset0 d0=6 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v138, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v138, v8, v138, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,6,3) */
s_mov_b32 s64, 99                                  // coordOffset0 d0=6 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v139, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v139, v8, v139, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,7,0) */
s_mov_b32 s64, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v140, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v140, v8, v140, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,7,1) */
s_mov_b32 s64, 113                                 // coordOffset0 d0=7 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v141, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v141, v8, v141, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,7,2) */
s_mov_b32 s64, 114                                 // coordOffset0 d0=7 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v142, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v142, v8, v142, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,7,3) */
s_mov_b32 s64, 115                                 // coordOffset0 d0=7 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v143, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v143, v8, v143, s[68:69]             // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc128          // copy acc to vreg[128]
v_accvgpr_read_b32 v[vgprValuC+13], acc129         // copy acc to vreg[129]
v_accvgpr_read_b32 v[vgprValuC+14], acc130         // copy acc to vreg[130]
v_accvgpr_read_b32 v[vgprValuC+15], acc131         // copy acc to vreg[131]
v_accvgpr_read_b32 v[vgprValuC+16], acc132         // copy acc to vreg[132]
v_accvgpr_read_b32 v[vgprValuC+17], acc133         // copy acc to vreg[133]
v_accvgpr_read_b32 v[vgprValuC+18], acc134         // copy acc to vreg[134]
v_accvgpr_read_b32 v[vgprValuC+19], acc135         // copy acc to vreg[135]
v_accvgpr_read_b32 v[vgprValuC+20], acc136         // copy acc to vreg[136]
v_accvgpr_read_b32 v[vgprValuC+21], acc137         // copy acc to vreg[137]
v_accvgpr_read_b32 v[vgprValuC+22], acc138         // copy acc to vreg[138]
v_accvgpr_read_b32 v[vgprValuC+23], acc139         // copy acc to vreg[139]
v_accvgpr_read_b32 v[vgprValuC+24], acc140         // copy acc to vreg[140]
v_accvgpr_read_b32 v[vgprValuC+25], acc141         // copy acc to vreg[141]
v_accvgpr_read_b32 v[vgprValuC+26], acc142         // copy acc to vreg[142]
v_accvgpr_read_b32 v[vgprValuC+27], acc143         // copy acc to vreg[143]
v_accvgpr_read_b32 v[vgprValuC+28], acc144         // copy acc to vreg[144]
v_accvgpr_read_b32 v[vgprValuC+29], acc145         // copy acc to vreg[145]
v_accvgpr_read_b32 v[vgprValuC+30], acc146         // copy acc to vreg[146]
v_accvgpr_read_b32 v[vgprValuC+31], acc147         // copy acc to vreg[147]
v_accvgpr_read_b32 v[vgprValuC+32], acc148         // copy acc to vreg[148]
v_accvgpr_read_b32 v[vgprValuC+33], acc149         // copy acc to vreg[149]
v_accvgpr_read_b32 v[vgprValuC+34], acc150         // copy acc to vreg[150]
v_accvgpr_read_b32 v[vgprValuC+35], acc151         // copy acc to vreg[151]
v_accvgpr_read_b32 v[vgprValuC+36], acc152         // copy acc to vreg[152]
v_accvgpr_read_b32 v[vgprValuC+37], acc153         // copy acc to vreg[153]
v_accvgpr_read_b32 v[vgprValuC+38], acc154         // copy acc to vreg[154]
v_accvgpr_read_b32 v[vgprValuC+39], acc155         // copy acc to vreg[155]
v_accvgpr_read_b32 v[vgprValuC+40], acc156         // copy acc to vreg[156]
v_accvgpr_read_b32 v[vgprValuC+41], acc157         // copy acc to vreg[157]
v_accvgpr_read_b32 v[vgprValuC+42], acc158         // copy acc to vreg[158]
v_accvgpr_read_b32 v[vgprValuC+43], acc159         // copy acc to vreg[159]
v_accvgpr_read_b32 v[vgprValuC+44], acc160         // copy acc to vreg[160]
v_accvgpr_read_b32 v[vgprValuC+45], acc161         // copy acc to vreg[161]
v_accvgpr_read_b32 v[vgprValuC+46], acc162         // copy acc to vreg[162]
v_accvgpr_read_b32 v[vgprValuC+47], acc163         // copy acc to vreg[163]
v_accvgpr_read_b32 v[vgprValuC+48], acc164         // copy acc to vreg[164]
v_accvgpr_read_b32 v[vgprValuC+49], acc165         // copy acc to vreg[165]
v_accvgpr_read_b32 v[vgprValuC+50], acc166         // copy acc to vreg[166]
v_accvgpr_read_b32 v[vgprValuC+51], acc167         // copy acc to vreg[167]
v_accvgpr_read_b32 v[vgprValuC+52], acc168         // copy acc to vreg[168]
v_accvgpr_read_b32 v[vgprValuC+53], acc169         // copy acc to vreg[169]
v_accvgpr_read_b32 v[vgprValuC+54], acc170         // copy acc to vreg[170]
v_accvgpr_read_b32 v[vgprValuC+55], acc171         // copy acc to vreg[171]
v_accvgpr_read_b32 v[vgprValuC+56], acc172         // copy acc to vreg[172]
v_accvgpr_read_b32 v[vgprValuC+57], acc173         // copy acc to vreg[173]
v_accvgpr_read_b32 v[vgprValuC+58], acc174         // copy acc to vreg[174]
v_accvgpr_read_b32 v[vgprValuC+59], acc175         // copy acc to vreg[175]
v_accvgpr_read_b32 v[vgprValuC+60], acc176         // copy acc to vreg[176]
v_accvgpr_read_b32 v[vgprValuC+61], acc177         // copy acc to vreg[177]
v_accvgpr_read_b32 v[vgprValuC+62], acc178         // copy acc to vreg[178]
v_accvgpr_read_b32 v[vgprValuC+63], acc179         // copy acc to vreg[179]
v_accvgpr_read_b32 v[vgprValuC+64], acc180         // copy acc to vreg[180]
v_accvgpr_read_b32 v[vgprValuC+65], acc181         // copy acc to vreg[181]
v_accvgpr_read_b32 v[vgprValuC+66], acc182         // copy acc to vreg[182]
v_accvgpr_read_b32 v[vgprValuC+67], acc183         // copy acc to vreg[183]
v_accvgpr_read_b32 v[vgprValuC+68], acc184         // copy acc to vreg[184]
v_accvgpr_read_b32 v[vgprValuC+69], acc185         // copy acc to vreg[185]
v_accvgpr_read_b32 v[vgprValuC+70], acc186         // copy acc to vreg[186]
v_accvgpr_read_b32 v[vgprValuC+71], acc187         // copy acc to vreg[187]
v_accvgpr_read_b32 v[vgprValuC+72], acc188         // copy acc to vreg[188]
v_accvgpr_read_b32 v[vgprValuC+73], acc189         // copy acc to vreg[189]
v_accvgpr_read_b32 v[vgprValuC+74], acc190         // copy acc to vreg[190]
v_accvgpr_read_b32 v[vgprValuC+75], acc191         // copy acc to vreg[191]

/* rC *= alpha batchElements=[(4, 0, 0, 0), (4, 0, 0, 1), (4, 0, 0, 2), (4, 0, 0, 3), (4, 1, 0, 0), (4, 1, 0, 1), (4, 1, 0, 2), (4, 1, 0, 3), (4, 2, 0, 0), (4, 2, 0, 1), (4, 2, 0, 2), (4, 2, 0, 3), (4, 3, 0, 0), (4, 3, 0, 1), (4, 3, 0, 2), (4, 3, 0, 3), (4, 4, 0, 0), (4, 4, 0, 1), (4, 4, 0, 2), (4, 4, 0, 3), (4, 5, 0, 0), (4, 5, 0, 1), (4, 5, 0, 2), (4, 5, 0, 3), (4, 6, 0, 0), (4, 6, 0, 1), (4, 6, 0, 2), (4, 6, 0, 3), (4, 7, 0, 0), (4, 7, 0, 1), (4, 7, 0, 2), (4, 7, 0, 3), (5, 0, 0, 0), (5, 0, 0, 1), (5, 0, 0, 2), (5, 0, 0, 3), (5, 1, 0, 0), (5, 1, 0, 1), (5, 1, 0, 2), (5, 1, 0, 3), (5, 2, 0, 0), (5, 2, 0, 1), (5, 2, 0, 2), (5, 2, 0, 3), (5, 3, 0, 0), (5, 3, 0, 1), (5, 3, 0, 2), (5, 3, 0, 3), (5, 4, 0, 0), (5, 4, 0, 1), (5, 4, 0, 2), (5, 4, 0, 3), (5, 5, 0, 0), (5, 5, 0, 1), (5, 5, 0, 2), (5, 5, 0, 3), (5, 6, 0, 0), (5, 6, 0, 1), (5, 6, 0, 2), (5, 6, 0, 3), (5, 7, 0, 0), (5, 7, 0, 1), (5, 7, 0, 2), (5, 7, 0, 3)] */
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

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_cvt_pk_bf16_f32 v9, v[vgprValuC+5], v[vgprValuC+5] // convert C to bf16 in gwvw==1
buffer_store_short v9, v80, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v17, v[vgprValuC+13], v[vgprValuC+13] // convert C to bf16 in gwvw==1
buffer_store_short v17, v81, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v18, v[vgprValuC+14], v[vgprValuC+14] // convert C to bf16 in gwvw==1
buffer_store_short v18, v82, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v19, v[vgprValuC+15], v[vgprValuC+15] // convert C to bf16 in gwvw==1
buffer_store_short v19, v83, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v20, v[vgprValuC+16], v[vgprValuC+16] // convert C to bf16 in gwvw==1
buffer_store_short v20, v84, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v21, v[vgprValuC+17], v[vgprValuC+17] // convert C to bf16 in gwvw==1
buffer_store_short v21, v85, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v22, v[vgprValuC+18], v[vgprValuC+18] // convert C to bf16 in gwvw==1
buffer_store_short v22, v86, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v23, v[vgprValuC+19], v[vgprValuC+19] // convert C to bf16 in gwvw==1
buffer_store_short v23, v87, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v24, v[vgprValuC+20], v[vgprValuC+20] // convert C to bf16 in gwvw==1
buffer_store_short v24, v88, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v25, v[vgprValuC+21], v[vgprValuC+21] // convert C to bf16 in gwvw==1
buffer_store_short v25, v89, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v26, v[vgprValuC+22], v[vgprValuC+22] // convert C to bf16 in gwvw==1
buffer_store_short v26, v90, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v27, v[vgprValuC+23], v[vgprValuC+23] // convert C to bf16 in gwvw==1
buffer_store_short v27, v91, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v28, v[vgprValuC+24], v[vgprValuC+24] // convert C to bf16 in gwvw==1
buffer_store_short v28, v92, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v29, v[vgprValuC+25], v[vgprValuC+25] // convert C to bf16 in gwvw==1
buffer_store_short v29, v93, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v30, v[vgprValuC+26], v[vgprValuC+26] // convert C to bf16 in gwvw==1
buffer_store_short v30, v94, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v31, v[vgprValuC+27], v[vgprValuC+27] // convert C to bf16 in gwvw==1
buffer_store_short v31, v95, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+28] // convert C to bf16 in gwvw==1
buffer_store_short v32, v96, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v33, v[vgprValuC+29], v[vgprValuC+29] // convert C to bf16 in gwvw==1
buffer_store_short v33, v97, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v34, v[vgprValuC+30], v[vgprValuC+30] // convert C to bf16 in gwvw==1
buffer_store_short v34, v98, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v35, v[vgprValuC+31], v[vgprValuC+31] // convert C to bf16 in gwvw==1
buffer_store_short v35, v99, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+32] // convert C to bf16 in gwvw==1
buffer_store_short v36, v100, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v37, v[vgprValuC+33], v[vgprValuC+33] // convert C to bf16 in gwvw==1
buffer_store_short v37, v101, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v38, v[vgprValuC+34], v[vgprValuC+34] // convert C to bf16 in gwvw==1
buffer_store_short v38, v102, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v39, v[vgprValuC+35], v[vgprValuC+35] // convert C to bf16 in gwvw==1
buffer_store_short v39, v103, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v40, v[vgprValuC+36], v[vgprValuC+36] // convert C to bf16 in gwvw==1
buffer_store_short v40, v104, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v41, v[vgprValuC+37], v[vgprValuC+37] // convert C to bf16 in gwvw==1
buffer_store_short v41, v105, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v42, v[vgprValuC+38], v[vgprValuC+38] // convert C to bf16 in gwvw==1
buffer_store_short v42, v106, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v43, v[vgprValuC+39], v[vgprValuC+39] // convert C to bf16 in gwvw==1
buffer_store_short v43, v107, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v44, v[vgprValuC+40], v[vgprValuC+40] // convert C to bf16 in gwvw==1
buffer_store_short v44, v108, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v45, v[vgprValuC+41], v[vgprValuC+41] // convert C to bf16 in gwvw==1
buffer_store_short v45, v109, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v46, v[vgprValuC+42], v[vgprValuC+42] // convert C to bf16 in gwvw==1
buffer_store_short v46, v110, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v47, v[vgprValuC+43], v[vgprValuC+43] // convert C to bf16 in gwvw==1
buffer_store_short v47, v111, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v48, v[vgprValuC+44], v[vgprValuC+44] // convert C to bf16 in gwvw==1
buffer_store_short v48, v112, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v49, v[vgprValuC+45], v[vgprValuC+45] // convert C to bf16 in gwvw==1
buffer_store_short v49, v113, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v50, v[vgprValuC+46], v[vgprValuC+46] // convert C to bf16 in gwvw==1
buffer_store_short v50, v114, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v51, v[vgprValuC+47], v[vgprValuC+47] // convert C to bf16 in gwvw==1
buffer_store_short v51, v115, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v52, v[vgprValuC+48], v[vgprValuC+48] // convert C to bf16 in gwvw==1
buffer_store_short v52, v116, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v53, v[vgprValuC+49], v[vgprValuC+49] // convert C to bf16 in gwvw==1
buffer_store_short v53, v117, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v54, v[vgprValuC+50], v[vgprValuC+50] // convert C to bf16 in gwvw==1
buffer_store_short v54, v118, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v55, v[vgprValuC+51], v[vgprValuC+51] // convert C to bf16 in gwvw==1
buffer_store_short v55, v119, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v56, v[vgprValuC+52], v[vgprValuC+52] // convert C to bf16 in gwvw==1
buffer_store_short v56, v120, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v57, v[vgprValuC+53], v[vgprValuC+53] // convert C to bf16 in gwvw==1
buffer_store_short v57, v121, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v58, v[vgprValuC+54], v[vgprValuC+54] // convert C to bf16 in gwvw==1
buffer_store_short v58, v122, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v59, v[vgprValuC+55], v[vgprValuC+55] // convert C to bf16 in gwvw==1
buffer_store_short v59, v123, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v60, v[vgprValuC+56], v[vgprValuC+56] // convert C to bf16 in gwvw==1
buffer_store_short v60, v124, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v61, v[vgprValuC+57], v[vgprValuC+57] // convert C to bf16 in gwvw==1
buffer_store_short v61, v125, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v62, v[vgprValuC+58], v[vgprValuC+58] // convert C to bf16 in gwvw==1
buffer_store_short v62, v126, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v63, v[vgprValuC+59], v[vgprValuC+59] // convert C to bf16 in gwvw==1
buffer_store_short v63, v127, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v64, v[vgprValuC+60], v[vgprValuC+60] // convert C to bf16 in gwvw==1
buffer_store_short v64, v128, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v65, v[vgprValuC+61], v[vgprValuC+61] // convert C to bf16 in gwvw==1
buffer_store_short v65, v129, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v66, v[vgprValuC+62], v[vgprValuC+62] // convert C to bf16 in gwvw==1
buffer_store_short v66, v130, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v67, v[vgprValuC+63], v[vgprValuC+63] // convert C to bf16 in gwvw==1
buffer_store_short v67, v131, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v68, v[vgprValuC+64], v[vgprValuC+64] // convert C to bf16 in gwvw==1
buffer_store_short v68, v132, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v69, v[vgprValuC+65], v[vgprValuC+65] // convert C to bf16 in gwvw==1
buffer_store_short v69, v133, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v70, v[vgprValuC+66], v[vgprValuC+66] // convert C to bf16 in gwvw==1
buffer_store_short v70, v134, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v71, v[vgprValuC+67], v[vgprValuC+67] // convert C to bf16 in gwvw==1
buffer_store_short v71, v135, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v72, v[vgprValuC+68], v[vgprValuC+68] // convert C to bf16 in gwvw==1
buffer_store_short v72, v136, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v73, v[vgprValuC+69], v[vgprValuC+69] // convert C to bf16 in gwvw==1
buffer_store_short v73, v137, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v74, v[vgprValuC+70], v[vgprValuC+70] // convert C to bf16 in gwvw==1
buffer_store_short v74, v138, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v75, v[vgprValuC+71], v[vgprValuC+71] // convert C to bf16 in gwvw==1
buffer_store_short v75, v139, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v76, v[vgprValuC+72], v[vgprValuC+72] // convert C to bf16 in gwvw==1
buffer_store_short v76, v140, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v77, v[vgprValuC+73], v[vgprValuC+73] // convert C to bf16 in gwvw==1
buffer_store_short v77, v141, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v78, v[vgprValuC+74], v[vgprValuC+74] // convert C to bf16 in gwvw==1
buffer_store_short v78, v142, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v79, v[vgprValuC+75], v[vgprValuC+75] // convert C to bf16 in gwvw==1
buffer_store_short v79, v143, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #3 (d1,d0,vc1,vc0) = */
/*    (6,0,0,0:vw1); (6,0,0,1:vw1); (6,0,0,2:vw1); (6,0,0,3:vw1); (6,1,0,0:vw1); (6,1,0,1:vw1); (6,1,0,2:vw1); (6,1,0,3:vw1); (6,2,0,0:vw1); (6,2,0,1:vw1); (6,2,0,2:vw1); (6,2,0,3:vw1); (6,3,0,0:vw1); (6,3,0,1:vw1); (6,3,0,2:vw1); (6,3,0,3:vw1); (6,4,0,0:vw1); (6,4,0,1:vw1); (6,4,0,2:vw1); (6,4,0,3:vw1); (6,5,0,0:vw1); (6,5,0,1:vw1); (6,5,0,2:vw1); (6,5,0,3:vw1); (6,6,0,0:vw1); (6,6,0,1:vw1); (6,6,0,2:vw1); (6,6,0,3:vw1); (6,7,0,0:vw1); (6,7,0,1:vw1); (6,7,0,2:vw1); (6,7,0,3:vw1); (7,0,0,0:vw1); (7,0,0,1:vw1); (7,0,0,2:vw1); (7,0,0,3:vw1); (7,1,0,0:vw1); (7,1,0,1:vw1); (7,1,0,2:vw1); (7,1,0,3:vw1); (7,2,0,0:vw1); (7,2,0,1:vw1); (7,2,0,2:vw1); (7,2,0,3:vw1); (7,3,0,0:vw1); (7,3,0,1:vw1); (7,3,0,2:vw1); (7,3,0,3:vw1); (7,4,0,0:vw1); (7,4,0,1:vw1); (7,4,0,2:vw1); (7,4,0,3:vw1); (7,5,0,0:vw1); (7,5,0,1:vw1); (7,5,0,2:vw1); (7,5,0,3:vw1); (7,6,0,0:vw1); (7,6,0,1:vw1); (7,6,0,2:vw1); (7,6,0,3:vw1); (7,7,0,0:vw1); (7,7,0,1:vw1); (7,7,0,2:vw1); (7,7,0,3:vw1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(6,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s64, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s64                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s64, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s64                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[64:65], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v80, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v80, v8, v80, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v81, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v81, v8, v81, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v82, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v82, v8, v82, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v83, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v83, v8, v83, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v84, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v84, v8, v84, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,1,1) */
v_add_co_u32 v6, vcc, v1, 17                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v85, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v85, v8, v85, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,1,2) */
v_add_co_u32 v6, vcc, v1, 18                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v86, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v86, v8, v86, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,1,3) */
v_add_co_u32 v6, vcc, v1, 19                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v87, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v87, v8, v87, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v88, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v88, v8, v88, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,2,1) */
v_add_co_u32 v6, vcc, v1, 33                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v89, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v89, v8, v89, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,2,2) */
v_add_co_u32 v6, vcc, v1, 34                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v90, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v90, v8, v90, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,2,3) */
v_add_co_u32 v6, vcc, v1, 35                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v91, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v91, v8, v91, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v92, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v92, v8, v92, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,3,1) */
v_add_co_u32 v6, vcc, v1, 49                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v93, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v93, v8, v93, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,3,2) */
v_add_co_u32 v6, vcc, v1, 50                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v94, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v94, v8, v94, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,3,3) */
v_add_co_u32 v6, vcc, v1, 51                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v95, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v95, v8, v95, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v96, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v96, v8, v96, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,4,1) */
s_mov_b32 s64, 65                                  // coordOffset0 d0=4 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v97, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v97, v8, v97, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,4,2) */
s_mov_b32 s64, 66                                  // coordOffset0 d0=4 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v98, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v98, v8, v98, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,4,3) */
s_mov_b32 s64, 67                                  // coordOffset0 d0=4 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v99, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v99, v8, v99, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,5,0) */
s_mov_b32 s64, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v100, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v100, v8, v100, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,5,1) */
s_mov_b32 s64, 81                                  // coordOffset0 d0=5 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v101, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v101, v8, v101, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,5,2) */
s_mov_b32 s64, 82                                  // coordOffset0 d0=5 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v102, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v102, v8, v102, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,5,3) */
s_mov_b32 s64, 83                                  // coordOffset0 d0=5 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v103, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v103, v8, v103, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,6,0) */
s_mov_b32 s64, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v104, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v104, v8, v104, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,6,1) */
s_mov_b32 s64, 97                                  // coordOffset0 d0=6 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v105, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v105, v8, v105, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,6,2) */
s_mov_b32 s64, 98                                  // coordOffset0 d0=6 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v106, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v106, v8, v106, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,6,3) */
s_mov_b32 s64, 99                                  // coordOffset0 d0=6 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v107, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v107, v8, v107, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,7,0) */
s_mov_b32 s64, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v108, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v108, v8, v108, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,7,1) */
s_mov_b32 s64, 113                                 // coordOffset0 d0=7 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v109, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v109, v8, v109, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,7,2) */
s_mov_b32 s64, 114                                 // coordOffset0 d0=7 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v110, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v110, v8, v110, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,7,3) */
s_mov_b32 s64, 115                                 // coordOffset0 d0=7 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v111, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v111, v8, v111, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s64, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s64                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s64, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s64                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[64:65], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v112, v5, v1, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v112, v8, v112, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v113, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v113, v8, v113, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v114, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v114, v8, v114, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v115, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v115, v8, v115, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v116, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v116, v8, v116, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,1,1) */
v_add_co_u32 v6, vcc, v1, 17                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v117, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v117, v8, v117, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,1,2) */
v_add_co_u32 v6, vcc, v1, 18                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v118, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v118, v8, v118, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,1,3) */
v_add_co_u32 v6, vcc, v1, 19                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v119, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v119, v8, v119, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v120, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v120, v8, v120, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,2,1) */
v_add_co_u32 v6, vcc, v1, 33                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v121, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v121, v8, v121, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,2,2) */
v_add_co_u32 v6, vcc, v1, 34                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v122, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v122, v8, v122, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,2,3) */
v_add_co_u32 v6, vcc, v1, 35                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v123, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v123, v8, v123, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v124, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v124, v8, v124, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,3,1) */
v_add_co_u32 v6, vcc, v1, 49                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v125, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v125, v8, v125, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,3,2) */
v_add_co_u32 v6, vcc, v1, 50                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v126, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v126, v8, v126, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,3,3) */
v_add_co_u32 v6, vcc, v1, 51                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v127, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v127, v8, v127, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v128, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v128, v8, v128, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,4,1) */
s_mov_b32 s64, 65                                  // coordOffset0 d0=4 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v129, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v129, v8, v129, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,4,2) */
s_mov_b32 s64, 66                                  // coordOffset0 d0=4 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v130, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v130, v8, v130, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,4,3) */
s_mov_b32 s64, 67                                  // coordOffset0 d0=4 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v131, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v131, v8, v131, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,5,0) */
s_mov_b32 s64, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v132, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v132, v8, v132, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,5,1) */
s_mov_b32 s64, 81                                  // coordOffset0 d0=5 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v133, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v133, v8, v133, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,5,2) */
s_mov_b32 s64, 82                                  // coordOffset0 d0=5 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v134, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v134, v8, v134, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,5,3) */
s_mov_b32 s64, 83                                  // coordOffset0 d0=5 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v135, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v135, v8, v135, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,6,0) */
s_mov_b32 s64, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v136, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v136, v8, v136, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,6,1) */
s_mov_b32 s64, 97                                  // coordOffset0 d0=6 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v137, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v137, v8, v137, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,6,2) */
s_mov_b32 s64, 98                                  // coordOffset0 d0=6 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v138, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v138, v8, v138, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,6,3) */
s_mov_b32 s64, 99                                  // coordOffset0 d0=6 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v139, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v139, v8, v139, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,7,0) */
s_mov_b32 s64, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v140, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v140, v8, v140, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,7,1) */
s_mov_b32 s64, 113                                 // coordOffset0 d0=7 vc0=1
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v141, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v141, v8, v141, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,7,2) */
s_mov_b32 s64, 114                                 // coordOffset0 d0=7 vc0=2
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v142, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v142, v8, v142, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,7,3) */
s_mov_b32 s64, 115                                 // coordOffset0 d0=7 vc0=3
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v143, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v143, v8, v143, s[68:69]             // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc192          // copy acc to vreg[192]
v_accvgpr_read_b32 v[vgprValuC+13], acc193         // copy acc to vreg[193]
v_accvgpr_read_b32 v[vgprValuC+14], acc194         // copy acc to vreg[194]
v_accvgpr_read_b32 v[vgprValuC+15], acc195         // copy acc to vreg[195]
v_accvgpr_read_b32 v[vgprValuC+16], acc196         // copy acc to vreg[196]
v_accvgpr_read_b32 v[vgprValuC+17], acc197         // copy acc to vreg[197]
v_accvgpr_read_b32 v[vgprValuC+18], acc198         // copy acc to vreg[198]
v_accvgpr_read_b32 v[vgprValuC+19], acc199         // copy acc to vreg[199]
v_accvgpr_read_b32 v[vgprValuC+20], acc200         // copy acc to vreg[200]
v_accvgpr_read_b32 v[vgprValuC+21], acc201         // copy acc to vreg[201]
v_accvgpr_read_b32 v[vgprValuC+22], acc202         // copy acc to vreg[202]
v_accvgpr_read_b32 v[vgprValuC+23], acc203         // copy acc to vreg[203]
v_accvgpr_read_b32 v[vgprValuC+24], acc204         // copy acc to vreg[204]
v_accvgpr_read_b32 v[vgprValuC+25], acc205         // copy acc to vreg[205]
v_accvgpr_read_b32 v[vgprValuC+26], acc206         // copy acc to vreg[206]
v_accvgpr_read_b32 v[vgprValuC+27], acc207         // copy acc to vreg[207]
v_accvgpr_read_b32 v[vgprValuC+28], acc208         // copy acc to vreg[208]
v_accvgpr_read_b32 v[vgprValuC+29], acc209         // copy acc to vreg[209]
v_accvgpr_read_b32 v[vgprValuC+30], acc210         // copy acc to vreg[210]
v_accvgpr_read_b32 v[vgprValuC+31], acc211         // copy acc to vreg[211]
v_accvgpr_read_b32 v[vgprValuC+32], acc212         // copy acc to vreg[212]
v_accvgpr_read_b32 v[vgprValuC+33], acc213         // copy acc to vreg[213]
v_accvgpr_read_b32 v[vgprValuC+34], acc214         // copy acc to vreg[214]
v_accvgpr_read_b32 v[vgprValuC+35], acc215         // copy acc to vreg[215]
v_accvgpr_read_b32 v[vgprValuC+36], acc216         // copy acc to vreg[216]
v_accvgpr_read_b32 v[vgprValuC+37], acc217         // copy acc to vreg[217]
v_accvgpr_read_b32 v[vgprValuC+38], acc218         // copy acc to vreg[218]
v_accvgpr_read_b32 v[vgprValuC+39], acc219         // copy acc to vreg[219]
v_accvgpr_read_b32 v[vgprValuC+40], acc220         // copy acc to vreg[220]
v_accvgpr_read_b32 v[vgprValuC+41], acc221         // copy acc to vreg[221]
v_accvgpr_read_b32 v[vgprValuC+42], acc222         // copy acc to vreg[222]
v_accvgpr_read_b32 v[vgprValuC+43], acc223         // copy acc to vreg[223]
v_accvgpr_read_b32 v[vgprValuC+44], acc224         // copy acc to vreg[224]
v_accvgpr_read_b32 v[vgprValuC+45], acc225         // copy acc to vreg[225]
v_accvgpr_read_b32 v[vgprValuC+46], acc226         // copy acc to vreg[226]
v_accvgpr_read_b32 v[vgprValuC+47], acc227         // copy acc to vreg[227]
v_accvgpr_read_b32 v[vgprValuC+48], acc228         // copy acc to vreg[228]
v_accvgpr_read_b32 v[vgprValuC+49], acc229         // copy acc to vreg[229]
v_accvgpr_read_b32 v[vgprValuC+50], acc230         // copy acc to vreg[230]
v_accvgpr_read_b32 v[vgprValuC+51], acc231         // copy acc to vreg[231]
v_accvgpr_read_b32 v[vgprValuC+52], acc232         // copy acc to vreg[232]
v_accvgpr_read_b32 v[vgprValuC+53], acc233         // copy acc to vreg[233]
v_accvgpr_read_b32 v[vgprValuC+54], acc234         // copy acc to vreg[234]
v_accvgpr_read_b32 v[vgprValuC+55], acc235         // copy acc to vreg[235]
v_accvgpr_read_b32 v[vgprValuC+56], acc236         // copy acc to vreg[236]
v_accvgpr_read_b32 v[vgprValuC+57], acc237         // copy acc to vreg[237]
v_accvgpr_read_b32 v[vgprValuC+58], acc238         // copy acc to vreg[238]
v_accvgpr_read_b32 v[vgprValuC+59], acc239         // copy acc to vreg[239]
v_accvgpr_read_b32 v[vgprValuC+60], acc240         // copy acc to vreg[240]
v_accvgpr_read_b32 v[vgprValuC+61], acc241         // copy acc to vreg[241]
v_accvgpr_read_b32 v[vgprValuC+62], acc242         // copy acc to vreg[242]
v_accvgpr_read_b32 v[vgprValuC+63], acc243         // copy acc to vreg[243]
v_accvgpr_read_b32 v[vgprValuC+64], acc244         // copy acc to vreg[244]
v_accvgpr_read_b32 v[vgprValuC+65], acc245         // copy acc to vreg[245]
v_accvgpr_read_b32 v[vgprValuC+66], acc246         // copy acc to vreg[246]
v_accvgpr_read_b32 v[vgprValuC+67], acc247         // copy acc to vreg[247]
v_accvgpr_read_b32 v[vgprValuC+68], acc248         // copy acc to vreg[248]
v_accvgpr_read_b32 v[vgprValuC+69], acc249         // copy acc to vreg[249]
v_accvgpr_read_b32 v[vgprValuC+70], acc250         // copy acc to vreg[250]
v_accvgpr_read_b32 v[vgprValuC+71], acc251         // copy acc to vreg[251]
v_accvgpr_read_b32 v[vgprValuC+72], acc252         // copy acc to vreg[252]
v_accvgpr_read_b32 v[vgprValuC+73], acc253         // copy acc to vreg[253]
v_accvgpr_read_b32 v[vgprValuC+74], acc254         // copy acc to vreg[254]
v_accvgpr_read_b32 v[vgprValuC+75], acc255         // copy acc to vreg[255]

/* rC *= alpha batchElements=[(6, 0, 0, 0), (6, 0, 0, 1), (6, 0, 0, 2), (6, 0, 0, 3), (6, 1, 0, 0), (6, 1, 0, 1), (6, 1, 0, 2), (6, 1, 0, 3), (6, 2, 0, 0), (6, 2, 0, 1), (6, 2, 0, 2), (6, 2, 0, 3), (6, 3, 0, 0), (6, 3, 0, 1), (6, 3, 0, 2), (6, 3, 0, 3), (6, 4, 0, 0), (6, 4, 0, 1), (6, 4, 0, 2), (6, 4, 0, 3), (6, 5, 0, 0), (6, 5, 0, 1), (6, 5, 0, 2), (6, 5, 0, 3), (6, 6, 0, 0), (6, 6, 0, 1), (6, 6, 0, 2), (6, 6, 0, 3), (6, 7, 0, 0), (6, 7, 0, 1), (6, 7, 0, 2), (6, 7, 0, 3), (7, 0, 0, 0), (7, 0, 0, 1), (7, 0, 0, 2), (7, 0, 0, 3), (7, 1, 0, 0), (7, 1, 0, 1), (7, 1, 0, 2), (7, 1, 0, 3), (7, 2, 0, 0), (7, 2, 0, 1), (7, 2, 0, 2), (7, 2, 0, 3), (7, 3, 0, 0), (7, 3, 0, 1), (7, 3, 0, 2), (7, 3, 0, 3), (7, 4, 0, 0), (7, 4, 0, 1), (7, 4, 0, 2), (7, 4, 0, 3), (7, 5, 0, 0), (7, 5, 0, 1), (7, 5, 0, 2), (7, 5, 0, 3), (7, 6, 0, 0), (7, 6, 0, 1), (7, 6, 0, 2), (7, 6, 0, 3), (7, 7, 0, 0), (7, 7, 0, 1), (7, 7, 0, 2), (7, 7, 0, 3)] */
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

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_cvt_pk_bf16_f32 v9, v[vgprValuC+5], v[vgprValuC+5] // convert C to bf16 in gwvw==1
buffer_store_short v9, v80, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v17, v[vgprValuC+13], v[vgprValuC+13] // convert C to bf16 in gwvw==1
buffer_store_short v17, v81, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v18, v[vgprValuC+14], v[vgprValuC+14] // convert C to bf16 in gwvw==1
buffer_store_short v18, v82, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v19, v[vgprValuC+15], v[vgprValuC+15] // convert C to bf16 in gwvw==1
buffer_store_short v19, v83, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v20, v[vgprValuC+16], v[vgprValuC+16] // convert C to bf16 in gwvw==1
buffer_store_short v20, v84, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v21, v[vgprValuC+17], v[vgprValuC+17] // convert C to bf16 in gwvw==1
buffer_store_short v21, v85, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v22, v[vgprValuC+18], v[vgprValuC+18] // convert C to bf16 in gwvw==1
buffer_store_short v22, v86, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v23, v[vgprValuC+19], v[vgprValuC+19] // convert C to bf16 in gwvw==1
buffer_store_short v23, v87, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v24, v[vgprValuC+20], v[vgprValuC+20] // convert C to bf16 in gwvw==1
buffer_store_short v24, v88, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v25, v[vgprValuC+21], v[vgprValuC+21] // convert C to bf16 in gwvw==1
buffer_store_short v25, v89, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v26, v[vgprValuC+22], v[vgprValuC+22] // convert C to bf16 in gwvw==1
buffer_store_short v26, v90, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v27, v[vgprValuC+23], v[vgprValuC+23] // convert C to bf16 in gwvw==1
buffer_store_short v27, v91, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v28, v[vgprValuC+24], v[vgprValuC+24] // convert C to bf16 in gwvw==1
buffer_store_short v28, v92, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v29, v[vgprValuC+25], v[vgprValuC+25] // convert C to bf16 in gwvw==1
buffer_store_short v29, v93, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v30, v[vgprValuC+26], v[vgprValuC+26] // convert C to bf16 in gwvw==1
buffer_store_short v30, v94, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v31, v[vgprValuC+27], v[vgprValuC+27] // convert C to bf16 in gwvw==1
buffer_store_short v31, v95, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+28] // convert C to bf16 in gwvw==1
buffer_store_short v32, v96, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v33, v[vgprValuC+29], v[vgprValuC+29] // convert C to bf16 in gwvw==1
buffer_store_short v33, v97, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v34, v[vgprValuC+30], v[vgprValuC+30] // convert C to bf16 in gwvw==1
buffer_store_short v34, v98, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v35, v[vgprValuC+31], v[vgprValuC+31] // convert C to bf16 in gwvw==1
buffer_store_short v35, v99, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+32] // convert C to bf16 in gwvw==1
buffer_store_short v36, v100, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v37, v[vgprValuC+33], v[vgprValuC+33] // convert C to bf16 in gwvw==1
buffer_store_short v37, v101, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v38, v[vgprValuC+34], v[vgprValuC+34] // convert C to bf16 in gwvw==1
buffer_store_short v38, v102, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v39, v[vgprValuC+35], v[vgprValuC+35] // convert C to bf16 in gwvw==1
buffer_store_short v39, v103, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v40, v[vgprValuC+36], v[vgprValuC+36] // convert C to bf16 in gwvw==1
buffer_store_short v40, v104, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v41, v[vgprValuC+37], v[vgprValuC+37] // convert C to bf16 in gwvw==1
buffer_store_short v41, v105, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v42, v[vgprValuC+38], v[vgprValuC+38] // convert C to bf16 in gwvw==1
buffer_store_short v42, v106, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v43, v[vgprValuC+39], v[vgprValuC+39] // convert C to bf16 in gwvw==1
buffer_store_short v43, v107, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v44, v[vgprValuC+40], v[vgprValuC+40] // convert C to bf16 in gwvw==1
buffer_store_short v44, v108, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v45, v[vgprValuC+41], v[vgprValuC+41] // convert C to bf16 in gwvw==1
buffer_store_short v45, v109, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v46, v[vgprValuC+42], v[vgprValuC+42] // convert C to bf16 in gwvw==1
buffer_store_short v46, v110, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v47, v[vgprValuC+43], v[vgprValuC+43] // convert C to bf16 in gwvw==1
buffer_store_short v47, v111, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v48, v[vgprValuC+44], v[vgprValuC+44] // convert C to bf16 in gwvw==1
buffer_store_short v48, v112, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v49, v[vgprValuC+45], v[vgprValuC+45] // convert C to bf16 in gwvw==1
buffer_store_short v49, v113, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v50, v[vgprValuC+46], v[vgprValuC+46] // convert C to bf16 in gwvw==1
buffer_store_short v50, v114, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v51, v[vgprValuC+47], v[vgprValuC+47] // convert C to bf16 in gwvw==1
buffer_store_short v51, v115, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v52, v[vgprValuC+48], v[vgprValuC+48] // convert C to bf16 in gwvw==1
buffer_store_short v52, v116, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v53, v[vgprValuC+49], v[vgprValuC+49] // convert C to bf16 in gwvw==1
buffer_store_short v53, v117, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v54, v[vgprValuC+50], v[vgprValuC+50] // convert C to bf16 in gwvw==1
buffer_store_short v54, v118, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v55, v[vgprValuC+51], v[vgprValuC+51] // convert C to bf16 in gwvw==1
buffer_store_short v55, v119, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v56, v[vgprValuC+52], v[vgprValuC+52] // convert C to bf16 in gwvw==1
buffer_store_short v56, v120, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v57, v[vgprValuC+53], v[vgprValuC+53] // convert C to bf16 in gwvw==1
buffer_store_short v57, v121, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v58, v[vgprValuC+54], v[vgprValuC+54] // convert C to bf16 in gwvw==1
buffer_store_short v58, v122, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v59, v[vgprValuC+55], v[vgprValuC+55] // convert C to bf16 in gwvw==1
buffer_store_short v59, v123, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v60, v[vgprValuC+56], v[vgprValuC+56] // convert C to bf16 in gwvw==1
buffer_store_short v60, v124, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v61, v[vgprValuC+57], v[vgprValuC+57] // convert C to bf16 in gwvw==1
buffer_store_short v61, v125, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v62, v[vgprValuC+58], v[vgprValuC+58] // convert C to bf16 in gwvw==1
buffer_store_short v62, v126, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v63, v[vgprValuC+59], v[vgprValuC+59] // convert C to bf16 in gwvw==1
buffer_store_short v63, v127, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v64, v[vgprValuC+60], v[vgprValuC+60] // convert C to bf16 in gwvw==1
buffer_store_short v64, v128, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v65, v[vgprValuC+61], v[vgprValuC+61] // convert C to bf16 in gwvw==1
buffer_store_short v65, v129, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v66, v[vgprValuC+62], v[vgprValuC+62] // convert C to bf16 in gwvw==1
buffer_store_short v66, v130, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v67, v[vgprValuC+63], v[vgprValuC+63] // convert C to bf16 in gwvw==1
buffer_store_short v67, v131, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v68, v[vgprValuC+64], v[vgprValuC+64] // convert C to bf16 in gwvw==1
buffer_store_short v68, v132, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v69, v[vgprValuC+65], v[vgprValuC+65] // convert C to bf16 in gwvw==1
buffer_store_short v69, v133, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v70, v[vgprValuC+66], v[vgprValuC+66] // convert C to bf16 in gwvw==1
buffer_store_short v70, v134, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v71, v[vgprValuC+67], v[vgprValuC+67] // convert C to bf16 in gwvw==1
buffer_store_short v71, v135, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v72, v[vgprValuC+68], v[vgprValuC+68] // convert C to bf16 in gwvw==1
buffer_store_short v72, v136, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v73, v[vgprValuC+69], v[vgprValuC+69] // convert C to bf16 in gwvw==1
buffer_store_short v73, v137, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v74, v[vgprValuC+70], v[vgprValuC+70] // convert C to bf16 in gwvw==1
buffer_store_short v74, v138, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v75, v[vgprValuC+71], v[vgprValuC+71] // convert C to bf16 in gwvw==1
buffer_store_short v75, v139, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v76, v[vgprValuC+72], v[vgprValuC+72] // convert C to bf16 in gwvw==1
buffer_store_short v76, v140, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v77, v[vgprValuC+73], v[vgprValuC+73] // convert C to bf16 in gwvw==1
buffer_store_short v77, v141, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v78, v[vgprValuC+74], v[vgprValuC+74] // convert C to bf16 in gwvw==1
buffer_store_short v78, v142, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v79, v[vgprValuC+75], v[vgprValuC+75] // convert C to bf16 in gwvw==1
buffer_store_short v79, v143, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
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

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=40 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (0,1,0,0:vw4); (0,2,0,0:vw4); (0,3,0,0:vw4); (0,4,0,0:vw4); (0,5,0,0:vw4); (0,6,0,0:vw4); (0,7,0,0:vw4); (1,0,0,0:vw4); (1,1,0,0:vw4); (1,2,0,0:vw4); (1,3,0,0:vw4); (1,4,0,0:vw4); (1,5,0,0:vw4); (1,6,0,0:vw4); (1,7,0,0:vw4); (2,0,0,0:vw4); (2,1,0,0:vw4); (2,2,0,0:vw4); (2,3,0,0:vw4); (2,4,0,0:vw4); (2,5,0,0:vw4); (2,6,0,0:vw4); (2,7,0,0:vw4); (3,0,0,0:vw4); (3,1,0,0:vw4); (3,2,0,0:vw4); (3,3,0,0:vw4); (3,4,0,0:vw4); (3,5,0,0:vw4); (3,6,0,0:vw4); (3,7,0,0:vw4); (4,0,0,0:vw4); (4,1,0,0:vw4); (4,2,0,0:vw4); (4,3,0,0:vw4); (4,4,0,0:vw4); (4,5,0,0:vw4); (4,6,0,0:vw4); (4,7,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[64:65], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v9, v5, v1, 1                       // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v9, v8, v9, s[68:69]                 // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v17, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v17, v8, v17, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v18, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v18, v8, v18, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v19, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v19, v8, v19, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v180, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v180, v8, v180, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,5,0) */
s_mov_b32 s64, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v181, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v181, v8, v181, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,6,0) */
s_mov_b32 s64, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v182, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v182, v8, v182, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,7,0) */
s_mov_b32 s64, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v183, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v183, v8, v183, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s64, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s64                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s64, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s64                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[64:65], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v184, v5, v1, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v184, v8, v184, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v185, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v185, v8, v185, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v186, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v186, v8, v186, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v187, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v187, v8, v187, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v188, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v188, v8, v188, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,5,0) */
s_mov_b32 s64, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v189, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v189, v8, v189, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,6,0) */
s_mov_b32 s64, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v190, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v190, v8, v190, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,7,0) */
s_mov_b32 s64, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v191, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v191, v8, v191, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s64, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s64                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s64, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s64                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[64:65], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v192, v5, v1, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v192, v8, v192, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v193, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v193, v8, v193, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v194, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v194, v8, v194, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v195, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v195, v8, v195, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v196, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v196, v8, v196, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,5,0) */
s_mov_b32 s64, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v197, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v197, v8, v197, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,6,0) */
s_mov_b32 s64, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v198, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v198, v8, v198, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,7,0) */
s_mov_b32 s64, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v199, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v199, v8, v199, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s64, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s64                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s64, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s64                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[64:65], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v200, v5, v1, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v200, v8, v200, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v201, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v201, v8, v201, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v202, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v202, v8, v202, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v203, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v203, v8, v203, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v204, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v204, v8, v204, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,5,0) */
s_mov_b32 s64, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v205, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v205, v8, v205, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,6,0) */
s_mov_b32 s64, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v206, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v206, v8, v206, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(3,0,7,0) */
s_mov_b32 s64, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v207, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v207, v8, v207, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s64, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s64                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s64, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s64                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[64:65], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v208, v5, v1, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v208, v8, v208, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v209, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v209, v8, v209, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v210, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v210, v8, v210, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v211, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v211, v8, v211, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v212, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v212, v8, v212, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,5,0) */
s_mov_b32 s64, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v213, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v213, v8, v213, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,6,0) */
s_mov_b32 s64, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v214, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v214, v8, v214, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(4,0,7,0) */
s_mov_b32 s64, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v215, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v215, v8, v215, s[68:69]             // LDD clip if OOB. offset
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
v_accvgpr_read_b32 v[vgprValuC+112], acc96         // copy acc to vreg[96]
v_accvgpr_read_b32 v[vgprValuC+113], acc97         // copy acc to vreg[97]
v_accvgpr_read_b32 v[vgprValuC+114], acc98         // copy acc to vreg[98]
v_accvgpr_read_b32 v[vgprValuC+115], acc99         // copy acc to vreg[99]
v_accvgpr_read_b32 v[vgprValuC+116], acc100        // copy acc to vreg[100]
v_accvgpr_read_b32 v[vgprValuC+117], acc101        // copy acc to vreg[101]
v_accvgpr_read_b32 v[vgprValuC+118], acc102        // copy acc to vreg[102]
v_accvgpr_read_b32 v[vgprValuC+119], acc103        // copy acc to vreg[103]
v_accvgpr_read_b32 v[vgprValuC+120], acc104        // copy acc to vreg[104]
v_accvgpr_read_b32 v[vgprValuC+121], acc105        // copy acc to vreg[105]
v_accvgpr_read_b32 v[vgprValuC+122], acc106        // copy acc to vreg[106]
v_accvgpr_read_b32 v[vgprValuC+123], acc107        // copy acc to vreg[107]
v_accvgpr_read_b32 v[vgprValuC+124], acc108        // copy acc to vreg[108]
v_accvgpr_read_b32 v[vgprValuC+125], acc109        // copy acc to vreg[109]
v_accvgpr_read_b32 v[vgprValuC+126], acc110        // copy acc to vreg[110]
v_accvgpr_read_b32 v[vgprValuC+127], acc111        // copy acc to vreg[111]
v_accvgpr_read_b32 v[vgprValuC+128], acc112        // copy acc to vreg[112]
v_accvgpr_read_b32 v[vgprValuC+129], acc113        // copy acc to vreg[113]
v_accvgpr_read_b32 v[vgprValuC+130], acc114        // copy acc to vreg[114]
v_accvgpr_read_b32 v[vgprValuC+131], acc115        // copy acc to vreg[115]
v_accvgpr_read_b32 v[vgprValuC+132], acc116        // copy acc to vreg[116]
v_accvgpr_read_b32 v[vgprValuC+133], acc117        // copy acc to vreg[117]
v_accvgpr_read_b32 v[vgprValuC+134], acc118        // copy acc to vreg[118]
v_accvgpr_read_b32 v[vgprValuC+135], acc119        // copy acc to vreg[119]
v_accvgpr_read_b32 v[vgprValuC+136], acc120        // copy acc to vreg[120]
v_accvgpr_read_b32 v[vgprValuC+137], acc121        // copy acc to vreg[121]
v_accvgpr_read_b32 v[vgprValuC+138], acc122        // copy acc to vreg[122]
v_accvgpr_read_b32 v[vgprValuC+139], acc123        // copy acc to vreg[123]
v_accvgpr_read_b32 v[vgprValuC+140], acc124        // copy acc to vreg[124]
v_accvgpr_read_b32 v[vgprValuC+141], acc125        // copy acc to vreg[125]
v_accvgpr_read_b32 v[vgprValuC+142], acc126        // copy acc to vreg[126]
v_accvgpr_read_b32 v[vgprValuC+143], acc127        // copy acc to vreg[127]
v_accvgpr_read_b32 v[vgprValuC+144], acc128        // copy acc to vreg[128]
v_accvgpr_read_b32 v[vgprValuC+145], acc129        // copy acc to vreg[129]
v_accvgpr_read_b32 v[vgprValuC+146], acc130        // copy acc to vreg[130]
v_accvgpr_read_b32 v[vgprValuC+147], acc131        // copy acc to vreg[131]
v_accvgpr_read_b32 v[vgprValuC+148], acc132        // copy acc to vreg[132]
v_accvgpr_read_b32 v[vgprValuC+149], acc133        // copy acc to vreg[133]
v_accvgpr_read_b32 v[vgprValuC+150], acc134        // copy acc to vreg[134]
v_accvgpr_read_b32 v[vgprValuC+151], acc135        // copy acc to vreg[135]
v_accvgpr_read_b32 v[vgprValuC+152], acc136        // copy acc to vreg[136]
v_accvgpr_read_b32 v[vgprValuC+153], acc137        // copy acc to vreg[137]
v_accvgpr_read_b32 v[vgprValuC+154], acc138        // copy acc to vreg[138]
v_accvgpr_read_b32 v[vgprValuC+155], acc139        // copy acc to vreg[139]
v_accvgpr_read_b32 v[vgprValuC+156], acc140        // copy acc to vreg[140]
v_accvgpr_read_b32 v[vgprValuC+157], acc141        // copy acc to vreg[141]
v_accvgpr_read_b32 v[vgprValuC+158], acc142        // copy acc to vreg[142]
v_accvgpr_read_b32 v[vgprValuC+159], acc143        // copy acc to vreg[143]
v_accvgpr_read_b32 v[vgprValuC+160], acc144        // copy acc to vreg[144]
v_accvgpr_read_b32 v[vgprValuC+161], acc145        // copy acc to vreg[145]
v_accvgpr_read_b32 v[vgprValuC+162], acc146        // copy acc to vreg[146]
v_accvgpr_read_b32 v[vgprValuC+163], acc147        // copy acc to vreg[147]
v_accvgpr_read_b32 v[vgprValuC+164], acc148        // copy acc to vreg[148]
v_accvgpr_read_b32 v[vgprValuC+165], acc149        // copy acc to vreg[149]
v_accvgpr_read_b32 v[vgprValuC+166], acc150        // copy acc to vreg[150]
v_accvgpr_read_b32 v[vgprValuC+167], acc151        // copy acc to vreg[151]
v_accvgpr_read_b32 v[vgprValuC+168], acc152        // copy acc to vreg[152]
v_accvgpr_read_b32 v[vgprValuC+169], acc153        // copy acc to vreg[153]
v_accvgpr_read_b32 v[vgprValuC+170], acc154        // copy acc to vreg[154]
v_accvgpr_read_b32 v[vgprValuC+171], acc155        // copy acc to vreg[155]
v_accvgpr_read_b32 v[vgprValuC+172], acc156        // copy acc to vreg[156]
v_accvgpr_read_b32 v[vgprValuC+173], acc157        // copy acc to vreg[157]
v_accvgpr_read_b32 v[vgprValuC+174], acc158        // copy acc to vreg[158]
v_accvgpr_read_b32 v[vgprValuC+175], acc159        // copy acc to vreg[159]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 1, 0, 0), (0, 2, 0, 0), (0, 3, 0, 0), (0, 4, 0, 0), (0, 5, 0, 0), (0, 6, 0, 0), (0, 7, 0, 0), (1, 0, 0, 0), (1, 1, 0, 0), (1, 2, 0, 0), (1, 3, 0, 0), (1, 4, 0, 0), (1, 5, 0, 0), (1, 6, 0, 0), (1, 7, 0, 0), (2, 0, 0, 0), (2, 1, 0, 0), (2, 2, 0, 0), (2, 3, 0, 0), (2, 4, 0, 0), (2, 5, 0, 0), (2, 6, 0, 0), (2, 7, 0, 0), (3, 0, 0, 0), (3, 1, 0, 0), (3, 2, 0, 0), (3, 3, 0, 0), (3, 4, 0, 0), (3, 5, 0, 0), (3, 6, 0, 0), (3, 7, 0, 0), (4, 0, 0, 0), (4, 1, 0, 0), (4, 2, 0, 0), (4, 3, 0, 0), (4, 4, 0, 0), (4, 5, 0, 0), (4, 6, 0, 0), (4, 7, 0, 0)] */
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
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+112:vgprValuC+112+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+112:vgprValuC+112+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+114:vgprValuC+114+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+114:vgprValuC+114+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+116:vgprValuC+116+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+116:vgprValuC+116+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+118:vgprValuC+118+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+118:vgprValuC+118+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+120:vgprValuC+120+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+120:vgprValuC+120+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+122:vgprValuC+122+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+122:vgprValuC+122+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+124:vgprValuC+124+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+124:vgprValuC+124+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+126:vgprValuC+126+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+126:vgprValuC+126+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+128:vgprValuC+128+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+128:vgprValuC+128+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+130:vgprValuC+130+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+130:vgprValuC+130+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+132:vgprValuC+132+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+132:vgprValuC+132+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+134:vgprValuC+134+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+134:vgprValuC+134+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+136:vgprValuC+136+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+136:vgprValuC+136+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+138:vgprValuC+138+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+138:vgprValuC+138+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+140:vgprValuC+140+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+140:vgprValuC+140+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+142:vgprValuC+142+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+142:vgprValuC+142+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+144:vgprValuC+144+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+144:vgprValuC+144+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+146:vgprValuC+146+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+146:vgprValuC+146+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+148:vgprValuC+148+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+148:vgprValuC+148+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+150:vgprValuC+150+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+150:vgprValuC+150+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+152:vgprValuC+152+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+152:vgprValuC+152+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+154:vgprValuC+154+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+154:vgprValuC+154+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+156:vgprValuC+156+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+156:vgprValuC+156+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+158:vgprValuC+158+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+158:vgprValuC+158+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+160:vgprValuC+160+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+160:vgprValuC+160+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+162:vgprValuC+162+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+162:vgprValuC+162+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+164:vgprValuC+164+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+164:vgprValuC+164+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+166:vgprValuC+166+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+166:vgprValuC+166+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+168:vgprValuC+168+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+168:vgprValuC+168+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+170:vgprValuC+170+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+170:vgprValuC+170+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+172:vgprValuC+172+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+172:vgprValuC+172+1] op_sel_hi:[0,1,1] // *= alpha (pk)
// casefix alpha=1 specialization: v_pk_mul_f32 v[vgprValuC+174:vgprValuC+174+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+174:vgprValuC+174+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_cvt_pk_bf16_f32 v20, v[vgprValuC+16], v[vgprValuC+17] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v21, v[vgprValuC+18], v[vgprValuC+19] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[20:21], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v24, v[vgprValuC+20], v[vgprValuC+21] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v25, v[vgprValuC+22], v[vgprValuC+23] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[24:25], v17, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v28, v[vgprValuC+24], v[vgprValuC+25] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v29, v[vgprValuC+26], v[vgprValuC+27] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[28:29], v18, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+29] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v33, v[vgprValuC+30], v[vgprValuC+31] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[32:33], v19, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+33] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v37, v[vgprValuC+34], v[vgprValuC+35] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[36:37], v180, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v40, v[vgprValuC+36], v[vgprValuC+37] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v41, v[vgprValuC+38], v[vgprValuC+39] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[40:41], v181, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v44, v[vgprValuC+40], v[vgprValuC+41] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v45, v[vgprValuC+42], v[vgprValuC+43] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[44:45], v182, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v48, v[vgprValuC+44], v[vgprValuC+45] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v49, v[vgprValuC+46], v[vgprValuC+47] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[48:49], v183, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v52, v[vgprValuC+48], v[vgprValuC+49] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v53, v[vgprValuC+50], v[vgprValuC+51] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[52:53], v184, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v56, v[vgprValuC+52], v[vgprValuC+53] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v57, v[vgprValuC+54], v[vgprValuC+55] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[56:57], v185, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v60, v[vgprValuC+56], v[vgprValuC+57] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v61, v[vgprValuC+58], v[vgprValuC+59] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[60:61], v186, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v64, v[vgprValuC+60], v[vgprValuC+61] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v65, v[vgprValuC+62], v[vgprValuC+63] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[64:65], v187, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v68, v[vgprValuC+64], v[vgprValuC+65] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v69, v[vgprValuC+66], v[vgprValuC+67] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[68:69], v188, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v72, v[vgprValuC+68], v[vgprValuC+69] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v73, v[vgprValuC+70], v[vgprValuC+71] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[72:73], v189, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v76, v[vgprValuC+72], v[vgprValuC+73] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v77, v[vgprValuC+74], v[vgprValuC+75] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[76:77], v190, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v80, v[vgprValuC+76], v[vgprValuC+77] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v81, v[vgprValuC+78], v[vgprValuC+79] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[80:81], v191, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v84, v[vgprValuC+80], v[vgprValuC+81] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v85, v[vgprValuC+82], v[vgprValuC+83] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[84:85], v192, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v88, v[vgprValuC+84], v[vgprValuC+85] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v89, v[vgprValuC+86], v[vgprValuC+87] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[88:89], v193, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v92, v[vgprValuC+88], v[vgprValuC+89] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v93, v[vgprValuC+90], v[vgprValuC+91] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[92:93], v194, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v96, v[vgprValuC+92], v[vgprValuC+93] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v97, v[vgprValuC+94], v[vgprValuC+95] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[96:97], v195, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v100, v[vgprValuC+96], v[vgprValuC+97] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v101, v[vgprValuC+98], v[vgprValuC+99] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[100:101], v196, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v104, v[vgprValuC+100], v[vgprValuC+101] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v105, v[vgprValuC+102], v[vgprValuC+103] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[104:105], v197, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v108, v[vgprValuC+104], v[vgprValuC+105] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v109, v[vgprValuC+106], v[vgprValuC+107] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[108:109], v198, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v112, v[vgprValuC+108], v[vgprValuC+109] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v113, v[vgprValuC+110], v[vgprValuC+111] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[112:113], v199, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v116, v[vgprValuC+112], v[vgprValuC+113] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v117, v[vgprValuC+114], v[vgprValuC+115] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[116:117], v200, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v120, v[vgprValuC+116], v[vgprValuC+117] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v121, v[vgprValuC+118], v[vgprValuC+119] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[120:121], v201, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v124, v[vgprValuC+120], v[vgprValuC+121] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v125, v[vgprValuC+122], v[vgprValuC+123] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[124:125], v202, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v128, v[vgprValuC+124], v[vgprValuC+125] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v129, v[vgprValuC+126], v[vgprValuC+127] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[128:129], v203, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v132, v[vgprValuC+128], v[vgprValuC+129] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v133, v[vgprValuC+130], v[vgprValuC+131] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[132:133], v204, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v136, v[vgprValuC+132], v[vgprValuC+133] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v137, v[vgprValuC+134], v[vgprValuC+135] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[136:137], v205, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v140, v[vgprValuC+136], v[vgprValuC+137] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v141, v[vgprValuC+138], v[vgprValuC+139] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[140:141], v206, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v144, v[vgprValuC+140], v[vgprValuC+141] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v145, v[vgprValuC+142], v[vgprValuC+143] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[144:145], v207, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v148, v[vgprValuC+144], v[vgprValuC+145] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v149, v[vgprValuC+146], v[vgprValuC+147] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[148:149], v208, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v152, v[vgprValuC+148], v[vgprValuC+149] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v153, v[vgprValuC+150], v[vgprValuC+151] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[152:153], v209, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v156, v[vgprValuC+152], v[vgprValuC+153] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v157, v[vgprValuC+154], v[vgprValuC+155] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[156:157], v210, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v160, v[vgprValuC+156], v[vgprValuC+157] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v161, v[vgprValuC+158], v[vgprValuC+159] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[160:161], v211, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v164, v[vgprValuC+160], v[vgprValuC+161] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v165, v[vgprValuC+162], v[vgprValuC+163] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[164:165], v212, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v168, v[vgprValuC+164], v[vgprValuC+165] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v169, v[vgprValuC+166], v[vgprValuC+167] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[168:169], v213, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v172, v[vgprValuC+168], v[vgprValuC+169] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v173, v[vgprValuC+170], v[vgprValuC+171] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[172:173], v214, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v176, v[vgprValuC+172], v[vgprValuC+173] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v177, v[vgprValuC+174], v[vgprValuC+175] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[176:177], v215, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (5,0,0,0:vw4); (5,1,0,0:vw4); (5,2,0,0:vw4); (5,3,0,0:vw4); (5,4,0,0:vw4); (5,5,0,0:vw4); (5,6,0,0:vw4); (5,7,0,0:vw4); (6,0,0,0:vw4); (6,1,0,0:vw4); (6,2,0,0:vw4); (6,3,0,0:vw4); (6,4,0,0:vw4); (6,5,0,0:vw4); (6,6,0,0:vw4); (6,7,0,0:vw4); (7,0,0,0:vw4); (7,1,0,0:vw4); (7,2,0,0:vw4); (7,3,0,0:vw4); (7,4,0,0:vw4); (7,5,0,0:vw4); (7,6,0,0:vw4); (7,7,0,0:vw4) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(5,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s64, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s64                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s64, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s64                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[64:65], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v9, v5, v1, 1                       // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v9, v8, v9, s[68:69]                 // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v17, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v17, v8, v17, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v18, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v18, v8, v18, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v19, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v19, v8, v19, s[68:69]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v116, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v116, v8, v116, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,5,0) */
s_mov_b32 s64, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v117, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v117, v8, v117, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,6,0) */
s_mov_b32 s64, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v118, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v118, v8, v118, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(5,0,7,0) */
s_mov_b32 s64, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v119, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v119, v8, v119, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s64, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s64                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s64, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s64                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[64:65], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v120, v5, v1, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v120, v8, v120, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v121, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v121, v8, v121, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v122, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v122, v8, v122, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v123, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v123, v8, v123, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v124, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v124, v8, v124, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,5,0) */
s_mov_b32 s64, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v125, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v125, v8, v125, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,6,0) */
s_mov_b32 s64, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v126, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v126, v8, v126, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(6,0,7,0) */
s_mov_b32 s64, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v127, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v127, v8, v127, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s64, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s64                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s64, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s64                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[64:65], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v128, v5, v1, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v128, v8, v128, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,1,0) */
v_add_co_u32 v6, vcc, v1, 16                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v129, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v129, v8, v129, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,2,0) */
v_add_co_u32 v6, vcc, v1, 32                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v130, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v130, v8, v130, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,3,0) */
v_add_co_u32 v6, vcc, v1, 48                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v131, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v131, v8, v131, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,4,0) */
v_add_co_u32 v6, vcc, v1, 64                       // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v132, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v132, v8, v132, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,5,0) */
s_mov_b32 s64, 80                                  // coordOffset0 d0=5 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v133, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v133, v8, v133, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,6,0) */
s_mov_b32 s64, 96                                  // coordOffset0 d0=6 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v134, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v134, v8, v134, s[68:69]             // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(7,0,7,0) */
s_mov_b32 s64, 112                                 // coordOffset0 d0=7 vc0=0
v_add_co_u32 v6, vcc, v1, s64                      // coord0.2: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[64:65], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[68:69], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[68:69], s[64:65], s[68:69]             // in0 && in1
v_add_lshl_u32 v135, v5, v6, 1                     // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v135, v8, v135, s[68:69]             // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+16], acc160         // copy acc to vreg[160]
v_accvgpr_read_b32 v[vgprValuC+17], acc161         // copy acc to vreg[161]
v_accvgpr_read_b32 v[vgprValuC+18], acc162         // copy acc to vreg[162]
v_accvgpr_read_b32 v[vgprValuC+19], acc163         // copy acc to vreg[163]
v_accvgpr_read_b32 v[vgprValuC+20], acc164         // copy acc to vreg[164]
v_accvgpr_read_b32 v[vgprValuC+21], acc165         // copy acc to vreg[165]
v_accvgpr_read_b32 v[vgprValuC+22], acc166         // copy acc to vreg[166]
v_accvgpr_read_b32 v[vgprValuC+23], acc167         // copy acc to vreg[167]
v_accvgpr_read_b32 v[vgprValuC+24], acc168         // copy acc to vreg[168]
v_accvgpr_read_b32 v[vgprValuC+25], acc169         // copy acc to vreg[169]
v_accvgpr_read_b32 v[vgprValuC+26], acc170         // copy acc to vreg[170]
v_accvgpr_read_b32 v[vgprValuC+27], acc171         // copy acc to vreg[171]
v_accvgpr_read_b32 v[vgprValuC+28], acc172         // copy acc to vreg[172]
v_accvgpr_read_b32 v[vgprValuC+29], acc173         // copy acc to vreg[173]
v_accvgpr_read_b32 v[vgprValuC+30], acc174         // copy acc to vreg[174]
v_accvgpr_read_b32 v[vgprValuC+31], acc175         // copy acc to vreg[175]
v_accvgpr_read_b32 v[vgprValuC+32], acc176         // copy acc to vreg[176]
v_accvgpr_read_b32 v[vgprValuC+33], acc177         // copy acc to vreg[177]
v_accvgpr_read_b32 v[vgprValuC+34], acc178         // copy acc to vreg[178]
v_accvgpr_read_b32 v[vgprValuC+35], acc179         // copy acc to vreg[179]
v_accvgpr_read_b32 v[vgprValuC+36], acc180         // copy acc to vreg[180]
v_accvgpr_read_b32 v[vgprValuC+37], acc181         // copy acc to vreg[181]
v_accvgpr_read_b32 v[vgprValuC+38], acc182         // copy acc to vreg[182]
v_accvgpr_read_b32 v[vgprValuC+39], acc183         // copy acc to vreg[183]
v_accvgpr_read_b32 v[vgprValuC+40], acc184         // copy acc to vreg[184]
v_accvgpr_read_b32 v[vgprValuC+41], acc185         // copy acc to vreg[185]
v_accvgpr_read_b32 v[vgprValuC+42], acc186         // copy acc to vreg[186]
v_accvgpr_read_b32 v[vgprValuC+43], acc187         // copy acc to vreg[187]
v_accvgpr_read_b32 v[vgprValuC+44], acc188         // copy acc to vreg[188]
v_accvgpr_read_b32 v[vgprValuC+45], acc189         // copy acc to vreg[189]
v_accvgpr_read_b32 v[vgprValuC+46], acc190         // copy acc to vreg[190]
v_accvgpr_read_b32 v[vgprValuC+47], acc191         // copy acc to vreg[191]
v_accvgpr_read_b32 v[vgprValuC+48], acc192         // copy acc to vreg[192]
v_accvgpr_read_b32 v[vgprValuC+49], acc193         // copy acc to vreg[193]
v_accvgpr_read_b32 v[vgprValuC+50], acc194         // copy acc to vreg[194]
v_accvgpr_read_b32 v[vgprValuC+51], acc195         // copy acc to vreg[195]
v_accvgpr_read_b32 v[vgprValuC+52], acc196         // copy acc to vreg[196]
v_accvgpr_read_b32 v[vgprValuC+53], acc197         // copy acc to vreg[197]
v_accvgpr_read_b32 v[vgprValuC+54], acc198         // copy acc to vreg[198]
v_accvgpr_read_b32 v[vgprValuC+55], acc199         // copy acc to vreg[199]
v_accvgpr_read_b32 v[vgprValuC+56], acc200         // copy acc to vreg[200]
v_accvgpr_read_b32 v[vgprValuC+57], acc201         // copy acc to vreg[201]
v_accvgpr_read_b32 v[vgprValuC+58], acc202         // copy acc to vreg[202]
v_accvgpr_read_b32 v[vgprValuC+59], acc203         // copy acc to vreg[203]
v_accvgpr_read_b32 v[vgprValuC+60], acc204         // copy acc to vreg[204]
v_accvgpr_read_b32 v[vgprValuC+61], acc205         // copy acc to vreg[205]
v_accvgpr_read_b32 v[vgprValuC+62], acc206         // copy acc to vreg[206]
v_accvgpr_read_b32 v[vgprValuC+63], acc207         // copy acc to vreg[207]
v_accvgpr_read_b32 v[vgprValuC+64], acc208         // copy acc to vreg[208]
v_accvgpr_read_b32 v[vgprValuC+65], acc209         // copy acc to vreg[209]
v_accvgpr_read_b32 v[vgprValuC+66], acc210         // copy acc to vreg[210]
v_accvgpr_read_b32 v[vgprValuC+67], acc211         // copy acc to vreg[211]
v_accvgpr_read_b32 v[vgprValuC+68], acc212         // copy acc to vreg[212]
v_accvgpr_read_b32 v[vgprValuC+69], acc213         // copy acc to vreg[213]
v_accvgpr_read_b32 v[vgprValuC+70], acc214         // copy acc to vreg[214]
v_accvgpr_read_b32 v[vgprValuC+71], acc215         // copy acc to vreg[215]
v_accvgpr_read_b32 v[vgprValuC+72], acc216         // copy acc to vreg[216]
v_accvgpr_read_b32 v[vgprValuC+73], acc217         // copy acc to vreg[217]
v_accvgpr_read_b32 v[vgprValuC+74], acc218         // copy acc to vreg[218]
v_accvgpr_read_b32 v[vgprValuC+75], acc219         // copy acc to vreg[219]
v_accvgpr_read_b32 v[vgprValuC+76], acc220         // copy acc to vreg[220]
v_accvgpr_read_b32 v[vgprValuC+77], acc221         // copy acc to vreg[221]
v_accvgpr_read_b32 v[vgprValuC+78], acc222         // copy acc to vreg[222]
v_accvgpr_read_b32 v[vgprValuC+79], acc223         // copy acc to vreg[223]
v_accvgpr_read_b32 v[vgprValuC+80], acc224         // copy acc to vreg[224]
v_accvgpr_read_b32 v[vgprValuC+81], acc225         // copy acc to vreg[225]
v_accvgpr_read_b32 v[vgprValuC+82], acc226         // copy acc to vreg[226]
v_accvgpr_read_b32 v[vgprValuC+83], acc227         // copy acc to vreg[227]
v_accvgpr_read_b32 v[vgprValuC+84], acc228         // copy acc to vreg[228]
v_accvgpr_read_b32 v[vgprValuC+85], acc229         // copy acc to vreg[229]
v_accvgpr_read_b32 v[vgprValuC+86], acc230         // copy acc to vreg[230]
v_accvgpr_read_b32 v[vgprValuC+87], acc231         // copy acc to vreg[231]
v_accvgpr_read_b32 v[vgprValuC+88], acc232         // copy acc to vreg[232]
v_accvgpr_read_b32 v[vgprValuC+89], acc233         // copy acc to vreg[233]
v_accvgpr_read_b32 v[vgprValuC+90], acc234         // copy acc to vreg[234]
v_accvgpr_read_b32 v[vgprValuC+91], acc235         // copy acc to vreg[235]
v_accvgpr_read_b32 v[vgprValuC+92], acc236         // copy acc to vreg[236]
v_accvgpr_read_b32 v[vgprValuC+93], acc237         // copy acc to vreg[237]
v_accvgpr_read_b32 v[vgprValuC+94], acc238         // copy acc to vreg[238]
v_accvgpr_read_b32 v[vgprValuC+95], acc239         // copy acc to vreg[239]
v_accvgpr_read_b32 v[vgprValuC+96], acc240         // copy acc to vreg[240]
v_accvgpr_read_b32 v[vgprValuC+97], acc241         // copy acc to vreg[241]
v_accvgpr_read_b32 v[vgprValuC+98], acc242         // copy acc to vreg[242]
v_accvgpr_read_b32 v[vgprValuC+99], acc243         // copy acc to vreg[243]
v_accvgpr_read_b32 v[vgprValuC+100], acc244        // copy acc to vreg[244]
v_accvgpr_read_b32 v[vgprValuC+101], acc245        // copy acc to vreg[245]
v_accvgpr_read_b32 v[vgprValuC+102], acc246        // copy acc to vreg[246]
v_accvgpr_read_b32 v[vgprValuC+103], acc247        // copy acc to vreg[247]
v_accvgpr_read_b32 v[vgprValuC+104], acc248        // copy acc to vreg[248]
v_accvgpr_read_b32 v[vgprValuC+105], acc249        // copy acc to vreg[249]
v_accvgpr_read_b32 v[vgprValuC+106], acc250        // copy acc to vreg[250]
v_accvgpr_read_b32 v[vgprValuC+107], acc251        // copy acc to vreg[251]
v_accvgpr_read_b32 v[vgprValuC+108], acc252        // copy acc to vreg[252]
v_accvgpr_read_b32 v[vgprValuC+109], acc253        // copy acc to vreg[253]
v_accvgpr_read_b32 v[vgprValuC+110], acc254        // copy acc to vreg[254]
v_accvgpr_read_b32 v[vgprValuC+111], acc255        // copy acc to vreg[255]

/* rC *= alpha batchElements=[(5, 0, 0, 0), (5, 1, 0, 0), (5, 2, 0, 0), (5, 3, 0, 0), (5, 4, 0, 0), (5, 5, 0, 0), (5, 6, 0, 0), (5, 7, 0, 0), (6, 0, 0, 0), (6, 1, 0, 0), (6, 2, 0, 0), (6, 3, 0, 0), (6, 4, 0, 0), (6, 5, 0, 0), (6, 6, 0, 0), (6, 7, 0, 0), (7, 0, 0, 0), (7, 1, 0, 0), (7, 2, 0, 0), (7, 3, 0, 0), (7, 4, 0, 0), (7, 5, 0, 0), (7, 6, 0, 0), (7, 7, 0, 0)] */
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
v_cvt_pk_bf16_f32 v20, v[vgprValuC+16], v[vgprValuC+17] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v21, v[vgprValuC+18], v[vgprValuC+19] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[20:21], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v24, v[vgprValuC+20], v[vgprValuC+21] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v25, v[vgprValuC+22], v[vgprValuC+23] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[24:25], v17, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v28, v[vgprValuC+24], v[vgprValuC+25] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v29, v[vgprValuC+26], v[vgprValuC+27] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[28:29], v18, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v32, v[vgprValuC+28], v[vgprValuC+29] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v33, v[vgprValuC+30], v[vgprValuC+31] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[32:33], v19, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v36, v[vgprValuC+32], v[vgprValuC+33] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v37, v[vgprValuC+34], v[vgprValuC+35] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[36:37], v116, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v40, v[vgprValuC+36], v[vgprValuC+37] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v41, v[vgprValuC+38], v[vgprValuC+39] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[40:41], v117, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v44, v[vgprValuC+40], v[vgprValuC+41] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v45, v[vgprValuC+42], v[vgprValuC+43] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[44:45], v118, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v48, v[vgprValuC+44], v[vgprValuC+45] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v49, v[vgprValuC+46], v[vgprValuC+47] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[48:49], v119, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v52, v[vgprValuC+48], v[vgprValuC+49] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v53, v[vgprValuC+50], v[vgprValuC+51] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[52:53], v120, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v56, v[vgprValuC+52], v[vgprValuC+53] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v57, v[vgprValuC+54], v[vgprValuC+55] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[56:57], v121, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v60, v[vgprValuC+56], v[vgprValuC+57] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v61, v[vgprValuC+58], v[vgprValuC+59] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[60:61], v122, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v64, v[vgprValuC+60], v[vgprValuC+61] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v65, v[vgprValuC+62], v[vgprValuC+63] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[64:65], v123, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v68, v[vgprValuC+64], v[vgprValuC+65] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v69, v[vgprValuC+66], v[vgprValuC+67] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[68:69], v124, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v72, v[vgprValuC+68], v[vgprValuC+69] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v73, v[vgprValuC+70], v[vgprValuC+71] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[72:73], v125, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v76, v[vgprValuC+72], v[vgprValuC+73] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v77, v[vgprValuC+74], v[vgprValuC+75] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[76:77], v126, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v80, v[vgprValuC+76], v[vgprValuC+77] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v81, v[vgprValuC+78], v[vgprValuC+79] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[80:81], v127, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v84, v[vgprValuC+80], v[vgprValuC+81] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v85, v[vgprValuC+82], v[vgprValuC+83] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[84:85], v128, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v88, v[vgprValuC+84], v[vgprValuC+85] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v89, v[vgprValuC+86], v[vgprValuC+87] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[88:89], v129, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v92, v[vgprValuC+88], v[vgprValuC+89] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v93, v[vgprValuC+90], v[vgprValuC+91] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[92:93], v130, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v96, v[vgprValuC+92], v[vgprValuC+93] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v97, v[vgprValuC+94], v[vgprValuC+95] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[96:97], v131, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v100, v[vgprValuC+96], v[vgprValuC+97] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v101, v[vgprValuC+98], v[vgprValuC+99] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[100:101], v132, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v104, v[vgprValuC+100], v[vgprValuC+101] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v105, v[vgprValuC+102], v[vgprValuC+103] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[104:105], v133, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v108, v[vgprValuC+104], v[vgprValuC+105] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v109, v[vgprValuC+106], v[vgprValuC+107] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[108:109], v134, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
v_cvt_pk_bf16_f32 v112, v[vgprValuC+108], v[vgprValuC+109] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v113, v[vgprValuC+110], v[vgprValuC+111] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[112:113], v135, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // store D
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
label_KernelEnd:
s_endpgm                                           // Kernel End
label_ASM_End:  /// The end of the kernel
