
/******************************************/
/* Begin Kernel                           */
/******************************************/
.amdgcn_target "amdgcn-amd-amdhsa--gfx950"
.text
.protected Cijk_Alik_Bljk_F8BS_MXAE8B32x32_MXBE8B32_BH_Bias_SAB_SAV_UserArgs_MT64x48x256_MI16x16x1_SN_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM32_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSUASB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT1_3_MXLIBL_MXSFHPS_MO40_MGRIPM3_MGAL1_MGCS1_MGLR1_MGPE1_MGP1_MGRW1_MGSP1_MGSG1_MGWW1_NTn1_NTA0_NTB0_NTC0_NTD4_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PLSIN1_PAP0_PGL0_PGR2_PLR1_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSN_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB1_WS64_WG64_4_1_WGMXCC1
.globl Cijk_Alik_Bljk_F8BS_MXAE8B32x32_MXBE8B32_BH_Bias_SAB_SAV_UserArgs_MT64x48x256_MI16x16x1_SN_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM32_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSUASB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT1_3_MXLIBL_MXSFHPS_MO40_MGRIPM3_MGAL1_MGCS1_MGLR1_MGPE1_MGP1_MGRW1_MGSP1_MGSG1_MGWW1_NTn1_NTA0_NTB0_NTC0_NTD4_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PLSIN1_PAP0_PGL0_PGR2_PLR1_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSN_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB1_WS64_WG64_4_1_WGMXCC1
.p2align 8
.type Cijk_Alik_Bljk_F8BS_MXAE8B32x32_MXBE8B32_BH_Bias_SAB_SAV_UserArgs_MT64x48x256_MI16x16x1_SN_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM32_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSUASB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT1_3_MXLIBL_MXSFHPS_MO40_MGRIPM3_MGAL1_MGCS1_MGLR1_MGPE1_MGP1_MGRW1_MGSP1_MGSG1_MGWW1_NTn1_NTA0_NTB0_NTC0_NTD4_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PLSIN1_PAP0_PGL0_PGR2_PLR1_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSN_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB1_WS64_WG64_4_1_WGMXCC1,@function
.section .rodata,#alloc
.p2align 6
.amdhsa_kernel Cijk_Alik_Bljk_F8BS_MXAE8B32x32_MXBE8B32_BH_Bias_SAB_SAV_UserArgs_MT64x48x256_MI16x16x1_SN_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM32_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSUASB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT1_3_MXLIBL_MXSFHPS_MO40_MGRIPM3_MGAL1_MGCS1_MGLR1_MGPE1_MGP1_MGRW1_MGSP1_MGSG1_MGWW1_NTn1_NTA0_NTB0_NTC0_NTD4_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PLSIN1_PAP0_PGL0_PGR2_PLR1_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSN_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB1_WS64_WG64_4_1_WGMXCC1
  .amdhsa_user_sgpr_kernarg_segment_ptr 1
  .amdhsa_accum_offset 240 // accvgpr offset
  .amdhsa_next_free_vgpr 252 // vgprs
  .amdhsa_next_free_sgpr 90 // sgprs
  .amdhsa_group_segment_fixed_size 159744 // lds bytes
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
/* Num VGPR   =235 */
/* Num AccVGPR=12 */
/* Num SGPR   =90 */

/******************************************/
/* Optimizations and Config:              */
/******************************************/
/* ThreadTile= 4 x 3 */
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
  - .name: Cijk_Alik_Bljk_F8BS_MXAE8B32x32_MXBE8B32_BH_Bias_SAB_SAV_UserArgs_MT64x48x256_MI16x16x1_SN_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM32_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSUASB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT1_3_MXLIBL_MXSFHPS_MO40_MGRIPM3_MGAL1_MGCS1_MGLR1_MGPE1_MGP1_MGRW1_MGSP1_MGSG1_MGWW1_NTn1_NTA0_NTB0_NTC0_NTD4_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PLSIN1_PAP0_PGL0_PGR2_PLR1_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSN_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB1_WS64_WG64_4_1_WGMXCC1
    .symbol: 'Cijk_Alik_Bljk_F8BS_MXAE8B32x32_MXBE8B32_BH_Bias_SAB_SAV_UserArgs_MT64x48x256_MI16x16x1_SN_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM32_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSUASB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT1_3_MXLIBL_MXSFHPS_MO40_MGRIPM3_MGAL1_MGCS1_MGLR1_MGPE1_MGP1_MGRW1_MGSP1_MGSG1_MGWW1_NTn1_NTA0_NTB0_NTC0_NTD4_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PLSIN1_PAP0_PGL0_PGR2_PLR1_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSN_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB1_WS64_WG64_4_1_WGMXCC1.kd'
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
      - .name:            alpha
        .size:            4
        .offset:          96
        .value_kind:      by_value
        .value_type:      f32
      - .name:            beta
        .size:            4
        .offset:          100
        .value_kind:      by_value
        .value_type:      f32
      - .name:            D
        .size:            8
        .offset:          104
        .value_kind:      global_buffer
        .value_type:      bf16
        .address_space:   generic
      - .name:            C
        .size:            8
        .offset:          112
        .value_kind:      global_buffer
        .value_type:      bf16
        .address_space:   generic
      - .name:            strideD0
        .size:            4
        .offset:          120
        .value_kind:      by_value
        .value_type:      u32
      - .name:            strideD1
        .size:            4
        .offset:          124
        .value_kind:      by_value
        .value_type:      u32
      - .name:            strideC0
        .size:            4
        .offset:          128
        .value_kind:      by_value
        .value_type:      u32
      - .name:            strideC1
        .size:            4
        .offset:          132
        .value_kind:      by_value
        .value_type:      u32
      - .name:            AddressScaleA
        .size:            8
        .offset:          136
        .value_kind:      global_buffer
        .value_type:      f32
        .address_space:   generic
      - .name:            AddressScaleB
        .size:            8
        .offset:          144
        .value_kind:      global_buffer
        .value_type:      f32
        .address_space:   generic
      - .name:            AddressScaleAlphaVec
        .size:            8
        .offset:          152
        .value_kind:      global_buffer
        .value_type:      f32
        .address_space:   generic
      - .name:            bias
        .size:            8
        .offset:          160
        .value_kind:      global_buffer
        .value_type:      void
        .address_space:   generic
      - .name:            biasType
        .size:            4
        .offset:          168
        .value_kind:      by_value
        .value_type:      u32
      - .name:            StrideBias
        .size:            4
        .offset:          172
        .value_kind:      by_value
        .value_type:      u32
      - .name:            batchOffsetD
        .size:            8
        .offset:          176
        .value_kind:      by_value
        .value_type:      u64
      - .name:            batchOffsetC
        .size:            8
        .offset:          184
        .value_kind:      by_value
        .value_type:      u64
      - .name:            batchOffsetA
        .size:            8
        .offset:          192
        .value_kind:      by_value
        .value_type:      u64
      - .name:            batchOffsetB
        .size:            8
        .offset:          200
        .value_kind:      by_value
        .value_type:      u64
    .group_segment_fixed_size:   159744
    .kernarg_segment_align:      8
    .kernarg_segment_size:       208
    .max_flat_workgroup_size:    256
    .private_segment_fixed_size: 0
    .sgpr_count:                 90
    .sgpr_spill_count:           0
    .vgpr_count:                 235
    .vgpr_spill_count:           0
    .wavefront_size:             64
...
.end_amdgpu_metadata
Cijk_Alik_Bljk_F8BS_MXAE8B32x32_MXBE8B32_BH_Bias_SAB_SAV_UserArgs_MT64x48x256_MI16x16x1_SN_LDSB0_AFC0_AG0_AGGSUA0_AGNTAB0_AFEM32_AFEM1_ASEM32_BL1_BS1_CD1_1_CLR1_CLS0_CADS0_DTLA1_DTLB1_DTLM0_DTVA0_DTVB0_DTVMXSA0_DTVMXSB0_DTVSM0_DPLB0_EPS0_ELFLR0_EMLLn1_FDSI0_GRPM1_GRVWA16_GRVWB16_GSUASB_GLS0_HPLR0_ISA950_ICIW0_IU1_IA0_K1_LDSSI0_LDSTI0_LBSPPA0_LBSPPB0_LBSPPMXSA0_LBSPPMXSB0_LBSPPM0_LPA0_LPB0_LPMXSA0_LPMXSB0_LPM0_LRVWn1_LWPMn1_MIAV0_MIWT1_3_MXLIBL_MXSFHPS_MO40_MGRIPM3_MGAL1_MGCS1_MGLR1_MGPE1_MGP1_MGRW1_MGSP1_MGSG1_MGWW1_NTn1_NTA0_NTB0_NTC0_NTD4_NTE0_NTG0_NTMXSA0_NTMXSB0_NTM0_NTWS0_NVn1_NVA0_NVB0_NVC0_NVD0_NVE0_NVG0_NVMXSA0_NVMXSB0_NVM0_NVWS0_NEPBS0_NLCA1_NLCB1_ONLL0_PLSIN1_PAP0_PGL0_PGR2_PLR1_PKA1_RAP0_SGROB0_SIA3_SS0_SPO0_SRVW0_SSO0_SVW4_SNLL0_SIP1_SGRO0_TDMI0_TDMIM0_TDMLWS0_TDMPLB0_TDMS0_TIN0_THn1_THA0_THB0_THC0_THD0_THE0_THG0_THMXSA0_THMXSB0_THM0_THWS0_TPSN_TLDS1_TLDSMn1_ULSGRO0_USL0_USLMX0_UDFMAC0_UIOFGRO0_UPLRP0_USFGROn1_USI1_VSn1_VWA1_VWB1_WSGRA0_WSGRB1_WS64_WG64_4_1_WGMXCC1:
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
.set sgprGSUSumIdx, 6
.set sgprGSULog2BpeC, 8
.set sgprGSULog2BpeD, 9
.set sgprStaggerU, 10
.set sgprWGM, 11
.set sgprLoopCounterL, 12
.set sgprOrigLoopCounter, 13
.set sgprPostLoopFusedStore, 14
.set sgprNumWorkGroups0, 15
.set sgprNumWorkGroups1, 16
.set sgprSizesFree, 20
.set sgprSizesSum, 23
.set sgprAddressA, 24
.set sgprAddressMXSA, 26
.set sgprAddressB, 28
.set sgprAddressMXSB, 30
.set sgprStridesA, 32
.set sgprStridesMXSA, 34
.set sgprStridesB, 36
.set sgprStridesMXSB, 38
.set sgprAlpha, 40
.set sgprBeta, 41
.set sgprAddressD, 42
.set sgprAddressC, 44
.set sgprStridesD, 46
.set sgprStridesC, 48
.set sgprGSU, 50
.set sgprScaleStartParityMXSB, 51
.set sgprSwapMXSB, 52
.set sgprSwapMXSA, 53
.set sgprSwapB, 54
.set sgprSwapA, 55
.set sgprLocalWriteBaseAddrMXSB, 56
.set sgprLocalWriteBaseAddrMXSA, 57
.set sgprLocalWriteBaseAddrB, 58
.set sgprLocalWriteBaseAddrA, 59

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

.set MT0, 64
.set MT1, 48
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
.set LdsOneBlockSize, 29248
.set LdsBlockEndSize, 58496

/******************************************/
/* Allocate Resources                     */
/******************************************/
.set sgprMxoptN512Early, 17

/* Load num of Gemms */
s_load_dword s18, s[sgprKernArgAddress:sgprKernArgAddress+1], 0

/* Load packed kernel args (StaggerU/GSU) */
s_load_dword s60, s[sgprKernArgAddress:sgprKernArgAddress+1], 4

/* Load WGM data */
s_load_dword s[sgprWGM], s[sgprKernArgAddress:sgprKernArgAddress+1], 8

/* Load num of WGs */
s_load_dword s61, s[sgprKernArgAddress:sgprKernArgAddress+1], 12
s_waitcnt lgkmcnt(0)                               // load args
s_lshr_b32 s19, s18, 0x1e                          // Get arg type
s_and_b32 s18, 0x3fffffff, s18                     // Get nums of gemm
s_cmp_eq_u32 s19, 3                                // Is kernel argType == 3
s_cbranch_scc1 label_Bypass_ArgType3_to_ArgType0_Instance1
s_cmp_eq_u32 s19, 0                                // Is kernel args
s_cbranch_scc0 label_HBMArgs
label_Bypass_ArgType3_to_ArgType0_Instance1:
s_add_u32 s[sgprKernArgAddress], s[sgprKernArgAddress], 0x10 // Shift common args
s_addc_u32 s[sgprKernArgAddress+1], s[sgprKernArgAddress+1], 0

/* Load Kernel Args */
s_load_dwordx16 s[20:35], s[sgprKernArgAddress:sgprKernArgAddress+1], 0 // 0
s_load_dwordx8 s[36:43], s[sgprKernArgAddress:sgprKernArgAddress+1], 64 // 64
s_load_dwordx4 s[44:47], s[sgprKernArgAddress:sgprKernArgAddress+1], 96 // 96
s_load_dwordx2 s[48:49], s[sgprKernArgAddress:sgprKernArgAddress+1], 112 // 112
s_waitcnt lgkmcnt(0)                               // preload
s_branch label_LoadArgsEnd
label_HBMArgs:

/* Load address of kernel arguments */
s_load_dwordx2 s[sgprKernArgAddress:sgprKernArgAddress+1], s[sgprKernArgAddress:sgprKernArgAddress+1], 16
s_waitcnt lgkmcnt(0)                               // wait for args to load
label_LoadArgsEnd:
s_branch label_common_kernel_entry

/* pad 33 snops to satisfy 0x100 code size for Preload Backward Compatibility Prologue */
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
s_and_b32 s18, 0x3fffffff, s2                      // Get nums of gemm
s_lshr_b32 s19, s2, 0x1e                           // Get arg type
s_mov_b32 s60, s3                                  // Preload internal args
s_cmp_eq_u32 s19, 3                                // Is kernel argType == 3
s_cbranch_scc1 label_Bypass_ArgType3_to_ArgType0_Instance2
s_cmp_eq_u32 s19, 0                                // Is kernel args
s_cbranch_scc0 label_Preload_HBMArgs
label_Bypass_ArgType3_to_ArgType0_Instance2:
s_add_u32 s[sgprKernArgAddress], s[sgprKernArgAddress], 0x10 // Shift common args
s_addc_u32 s[sgprKernArgAddress+1], s[sgprKernArgAddress+1], 0

/* Load Kernel Args */
s_load_dword s27, s[sgprKernArgAddress:sgprKernArgAddress+1], 28 // 28
s_load_dwordx16 s[28:43], s[sgprKernArgAddress:sgprKernArgAddress+1], 32 // 32
s_load_dwordx4 s[44:47], s[sgprKernArgAddress:sgprKernArgAddress+1], 96 // 96
s_load_dwordx2 s[48:49], s[sgprKernArgAddress:sgprKernArgAddress+1], 112 // 112
s_mov_b64 s[20:21], s[6:7]                         // move preload data to correct sgpr
s_mov_b64 s[22:23], s[8:9]                         // move preload data to correct sgpr
s_mov_b64 s[24:25], s[10:11]                       // move preload data to correct sgpr
s_mov_b32 s26, s12                                 // move preload data to correct sgpr
s_branch label_Preload_LoadArgsEnd
label_Preload_HBMArgs:
s_mov_b64 s[sgprKernArgAddress:sgprKernArgAddress+1], s[6:7] // Load address of kernel arguments
label_Preload_LoadArgsEnd:
s_mov_b32 s[sgprWGM], s4                           // Preload internal args2
s_mov_b32 s61, s5                                  // Load num of WGs
label_common_kernel_entry:  /// for both preload/non-preload common code
s_mov_b32 s[sgprWorkGroup0+0], s13                 // restore workgroup id
s_mov_b32 s[sgprWorkGroup0+1], s14                 // restore workgroup id
s_mov_b32 s[sgprWorkGroup0+2], s15                 // restore workgroup id
s_and_b32 s[sgprStaggerU], s60, 0xffff0000         // Restore StaggerU related vars
s_lshr_b32 s[sgprStaggerU], s[sgprStaggerU], 0x10
s_and_b32 s[sgprGSU], s60, 0xffff                  // Restore GSUConfig and GSU
s_mov_b32 s[sgprArgType], s19
s_mov_b32 m0, 0x27000                              // LDS clamp at 159744 bytes
s_nop 0                                            // gfx950 pilot M0 issue spacing
v_mov_b32 v[vgprSerial], v0                        // thread serial id
s_mov_b32 s[sgprMxoptN512Early], 0
s_waitcnt lgkmcnt(0)
s_cmp_eq_u32 s[sgprSizeI], 1152
s_cbranch_scc0 label_MxoptN512EarlyReject
s_cmp_eq_u32 s[sgprSizeJ], 512
s_cbranch_scc0 label_MxoptN512EarlyReject
s_cmp_eq_u32 s[sgprSizeL], 5120
s_cbranch_scc0 label_MxoptN512EarlyReject
s_cmp_eq_u32 s[sgprStrideA0I], 5120
s_cbranch_scc0 label_MxoptN512EarlyReject
s_cmp_eq_u32 s[sgprWGM], 1073807366
s_cbranch_scc0 label_MxoptN512EarlyReject
s_and_b32 s70, s[sgprWorkGroup0], 7
s_lshr_b32 s71, s[sgprWorkGroup0], 3
s_mov_b32 s72, 0x78a0000
s_cmp_eq_u32 s70, 1
s_cselect_b32 s72, 0x78a0500, s72
s_cmp_eq_u32 s70, 2
s_cselect_b32 s72, 0x6080a00, s72
s_cmp_eq_u32 s70, 3
s_cselect_b32 s72, 0x6080e00, s72
s_cmp_eq_u32 s70, 4
s_cselect_b32 s72, 0x64ac000, s72
s_cmp_eq_u32 s70, 5
s_cselect_b32 s72, 0x64ac500, s72
s_cmp_eq_u32 s70, 6
s_cselect_b32 s72, 0x508ca00, s72
s_cmp_eq_u32 s70, 7
s_cselect_b32 s72, 0x508ce00, s72
s_bfe_u32 s73, s72, 0x60016
s_cmp_ge_u32 s71, s73
s_cbranch_scc0 label_MxoptN512XcdValid
s_endpgm
label_MxoptN512XcdValid:
s_and_b32 s70, s70, 2
s_cmp_eq_u32 s70, 0
s_cselect_b32 s73, 0xcccccccd, 0
s_mul_hi_u32 s74, s71, s73
s_lshr_b32 s74, s74, 2
s_lshr_b32 s75, s71, 2
s_cmp_eq_u32 s70, 0
s_cselect_b32 s74, s74, s75
s_bfe_u32 s73, s72, 0x50011
s_mul_i32 s75, s74, s73
s_sub_u32 s75, s71, s75
s_bfe_u32 s73, s72, 0x50008
s_add_u32 s69, s73, s75
s_bfe_u32 s73, s72, 0x4000d
s_add_u32 s66, s73, s74
s_mul_i32 s68, s69, 327680
s_add_u32 s64, s[sgprAddressA], s68
s_addc_u32 s65, s[sgprAddressA+1], 0
s_mov_b32 s66, 327680
s_mov_b32 s67, Srd127_96
v_and_b32 v1, 15, v[vgprSerial]
v_lshlrev_b32 v1, 4, v1
v_and_b32 v2, 63, v[vgprSerial]
v_lshrrev_b32 v2, 4, v2
v_lshlrev_b32 v2, 8, v2
v_add_u32 v1, v1, v2
v_lshrrev_b32 v2, 6, v[vgprSerial]
v_mul_u32_u24 v2, 81920, v2
v_add_u32 v1, v1, v2
buffer_load_dwordx4 v[4:7], v1, s[64:67], 0 offen offset:0
buffer_load_dwordx4 v[8:11], v1, s[64:67], 0 offen offset:1024
buffer_load_dwordx4 v[12:15], v1, s[64:67], 0 offen offset:2048
buffer_load_dwordx4 v[16:19], v1, s[64:67], 0 offen offset:3072
s_add_u32 s64, s64, 4096
s_addc_u32 s65, s65, 0
buffer_load_dwordx4 v[20:23], v1, s[64:67], 0 offen offset:0
buffer_load_dwordx4 v[24:27], v1, s[64:67], 0 offen offset:1024
buffer_load_dwordx4 v[28:31], v1, s[64:67], 0 offen offset:2048
buffer_load_dwordx4 v[32:35], v1, s[64:67], 0 offen offset:3072
s_add_u32 s64, s64, 4096
s_addc_u32 s65, s65, 0
s_mov_b32 s[sgprMxoptN512Early], 1
label_MxoptN512EarlyReject:
.set sgprSrdA, 60
.set sgprSrdB, 64
.set sgprSrdMXSA, 68
.set sgprSrdMXSB, 72
s_cmp_eq_u32 s[sgprMxoptN512Early], 1
s_cbranch_scc0 label_MxoptN512SetupReject
s_waitcnt lgkmcnt(0)
s_and_b32 s84, s[sgprWorkGroup0], 7
s_lshr_b32 s85, s[sgprWorkGroup0], 3
s_mov_b32 s86, 0x78a0000
s_cmp_eq_u32 s84, 1
s_cselect_b32 s86, 0x78a0500, s86
s_cmp_eq_u32 s84, 2
s_cselect_b32 s86, 0x6080a00, s86
s_cmp_eq_u32 s84, 3
s_cselect_b32 s86, 0x6080e00, s86
s_cmp_eq_u32 s84, 4
s_cselect_b32 s86, 0x64ac000, s86
s_cmp_eq_u32 s84, 5
s_cselect_b32 s86, 0x64ac500, s86
s_cmp_eq_u32 s84, 6
s_cselect_b32 s86, 0x508ca00, s86
s_cmp_eq_u32 s84, 7
s_cselect_b32 s86, 0x508ce00, s86
s_bfe_u32 s87, s86, 0x60016
s_cmp_ge_u32 s85, s87
s_cbranch_scc0 label_MxoptN512XcdValid_1
s_endpgm
label_MxoptN512XcdValid_1:
s_and_b32 s84, s84, 2
s_cmp_eq_u32 s84, 0
s_cselect_b32 s87, 0xcccccccd, 0
s_mul_hi_u32 s88, s85, s87
s_lshr_b32 s88, s88, 2
s_lshr_b32 s89, s85, 2
s_cmp_eq_u32 s84, 0
s_cselect_b32 s88, s88, s89
s_bfe_u32 s87, s86, 0x50011
s_mul_i32 s89, s88, s87
s_sub_u32 s89, s85, s89
s_bfe_u32 s87, s86, 0x50008
s_add_u32 s[sgprWorkGroup0], s87, s89
s_bfe_u32 s87, s86, 0x4000d
s_add_u32 s[sgprWorkGroup1], s87, s88
s_mov_b32 s[sgprWorkGroup2], 0
s_and_b32 s[sgprScaleStartParityMXSB], s[sgprWorkGroup1], 1
s_mov_b32 s[sgprStridesMXSA], 160
s_mov_b32 s[sgprScaleGroupSpanMXSA], 160
s_mov_b32 s[sgprStridesMXSB], 5120
s_mov_b32 s[sgprScaleGroupSpanMXSB], 5120
s_mul_i32 s81, s[sgprWorkGroup0], 327680
s_add_u32 s[sgprSrdA], s[sgprAddressA], s81
s_addc_u32 s[sgprSrdA+1], s[sgprAddressA+1], 0
s_mov_b32 s[sgprSrdA+2], 327680
s_mov_b32 s[sgprSrdA+3], Srd127_96
s_mul_i32 s81, s[sgprWorkGroup1], 245760
s_add_u32 s[sgprSrdB], s[sgprAddressB], s81
s_addc_u32 s[sgprSrdB+1], s[sgprAddressB+1], 0
s_mov_b32 s[sgprSrdB+2], 240896
s_cmp_eq_u32 s[sgprWorkGroup1], 10
s_cselect_b32 s[sgprSrdB+2], 158976, s[sgprSrdB+2]
s_mov_b32 s[sgprSrdB+3], Srd127_96
s_mul_i32 s81, s[sgprWorkGroup0], 10240
s_add_u32 s[sgprSrdMXSA], s[sgprAddressMXSA], s81
s_addc_u32 s[sgprSrdMXSA+1], s[sgprAddressMXSA+1], 0
s_mov_b32 s[sgprSrdMXSA+2], 5376
s_mov_b32 s[sgprSrdMXSA+3], Srd127_96
s_mul_i32 s81, s[sgprWorkGroup1], 48
s_lshr_b32 s81, s81, 5
s_mul_i32 s81, s81, 5120
s_add_u32 s[sgprSrdMXSB], s[sgprAddressMXSB], s81
s_addc_u32 s[sgprSrdMXSB+1], s[sgprAddressMXSB+1], 0
s_mov_b32 s[sgprSrdMXSB+2], 5376
s_cmp_eq_u32 s[sgprWorkGroup1], 10
s_cselect_b32 s[sgprSrdMXSB+2], 256, s[sgprSrdMXSB+2]
s_mov_b32 s[sgprSrdMXSB+3], Srd127_96
s_mov_b32 s[sgprGSUSumIdx], 0
/* Compute shared offsets used by m0 in DTL loads */
v_lshrrev_b32 v1, 0x6, v[vgprSerial]               // Wave Id
s_mov_b32 s78, 16                                  // A: row offset
v_mov_b32 v68, 0                                   // A: one wave per partition
v_mov_b32 v69, v1                                  // A: partition = waveId
v_lshlrev_b32 v68, 0x3, v68                        // A: local row offset
v_mul_lo_u32 v69, s78, v69                         // A: wave row offset
v_add_u32 v2, v68, v69                             // A: row offset
s_mov_b32 s78, 48                                  // B: row offset
v_and_b32 v68, 0x3, v1                             // B: waveId % 4
v_lshrrev_b32 v69, 0x2, v1                         // B: waveId / 4
v_lshlrev_b32 v68, 0x3, v68                        // B: local row offset
v_mul_lo_u32 v69, s78, v69                         // B: wave row offset
v_add_u32 v3, v68, v69                             // B: row offset
v_lshlrev_b32 v2, 0x7, v2                          // Apply wave-specific offset for A
v_lshlrev_b32 v3, 0x7, v3                          // Apply wave-specific offset for B
s_nop 0                                            // Wait for VGPR to be ready
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrA], v2 // Store base LDS offset, will be modified
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrB], v3 // Store base LDS offset, will be modified
s_add_u32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], 0x4000
s_add_u32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], 36864
s_xor_b32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSwapB], s[sgprLocalWriteBaseAddrB], 36864
s_xor_b32 s[sgprSwapB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Compute shared offsets used by m0 in DTL loads */
v_lshrrev_b32 v1, 0x6, v[vgprSerial]               // Wave Id
v_lshlrev_b32 v1, 0xa, v1                          // Apply wave-specific common offset (1024) for A/B
s_nop 0                                            // Wait for VGPR to be ready
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrMXSA], v1 // Store base LDS offset, will be modified
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrMXSB], v1 // Store base LDS offset, will be modified
s_add_u32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], 0x7000
s_add_u32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], 0x8000
s_add_u32 s[sgprSwapMXSA], s[sgprLocalWriteBaseAddrMXSA], 36864
s_xor_b32 s[sgprSwapMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
s_add_u32 s[sgprSwapMXSB], s[sgprLocalWriteBaseAddrMXSB], 36864
s_xor_b32 s[sgprSwapMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
/* GR Offset Calculation for Subtile Based Tiling */
v_lshrrev_b32 v89, 0x6, v[vgprSerial]              // Wave Id
v_and_b32 v90, v[vgprSerial], 63
v_and_b32 v84, v[vgprSerial], 7                    // get col_id in wave for 16B load
v_lshrrev_b32 v86, 0x3, v90                        // row id within wave
/* Swizzling */
v_lshrrev_b32 v91, 0x3, v90                        // row id within wave
v_lshrrev_b32 v91, 0x1, v91                        // lds row id
v_and_b32 v92, v91, 0x1                            // swap_bit = ldsRowId & 1
v_lshlrev_b32 v92, 0x2, v92                        // swap_bit * 4
v_xor_b32 v84, v84, v92                            // FP8 step1: block-swap colIdA
v_mov_b32 v85, v84                                 // colIdB = colIdA
v_and_b32 v92, v89, 0x1                            // wave_half = waveId & 1
v_lshlrev_b32 v92, 0x1, v92                        // rotation = wave_half * 2
v_and_b32 v93, v85, 0x4                            // FP8 step2: block_bit = colId & 4
v_and_b32 v85, v85, 0x3                            // K_group = colId & 3
v_add_u32 v85, v85, v92                            // K_group + rotation
v_and_b32 v85, v85, 0x3                            // (K_group+rotation) % 4
v_add_u32 v85, v85, v93                            // K_group_rot + block_bit
s_mov_b32 s79, 16                                  // A: row offset
v_mov_b32 v91, 0                                   // A: one wave per partition
v_mov_b32 v92, v89                                 // A: partition = waveId
v_lshlrev_b32 v91, 0x3, v91                        // A: local row offset
v_mul_lo_u32 v92, s79, v92                         // A: wave row offset
v_add_u32 v87, v91, v92                            // A: row offset
s_mov_b32 s79, 48                                  // B: row offset
v_and_b32 v91, 0x3, v89                            // B: waveId % 4
v_lshrrev_b32 v92, 0x2, v89                        // B: waveId / 4
v_lshlrev_b32 v91, 0x3, v91                        // B: local row offset
v_mul_lo_u32 v92, s79, v92                         // B: wave row offset
v_add_u32 v88, v91, v92                            // B: row offset
v_add_u32 v87, v86, v87                            // A: row offset
v_lshlrev_b32 v92, 0x4, v84                        // scale col_id by load_width
v_and_b32 v91, 15, v87
v_lshlrev_b32 v91, 4, v91
v_lshrrev_b32 v93, 4, v87
v_mul_lo_u32 v93, s[sgprStrideA0I], v93
v_lshlrev_b32 v93, 4, v93
v_add_u32 v91, v91, v93
v_lshlrev_b32 v92, 8, v84
v_add_u32 v1, v92, v91                             // A: GR row_offset
v_add_u32 v87, 8, v87                              // A: advance row for GR offset 1
v_and_b32 v92, v84, 0x4                            // A: block_bit = colId & 4
v_and_b32 v91, v84, 0x3                            // A: K_group = colId & 3
v_add_u32 v91, v91, 0x2                            // A: K_group + 2
v_and_b32 v91, v91, 0x3                            // A: (K_group+2) % 4
v_add_u32 v91, v91, v92                            // A: K_group_rot + block_bit
v_lshlrev_b32 v93, 0x4, v91                        // scale col_id by load_width
v_and_b32 v92, 15, v87
v_lshlrev_b32 v92, 4, v92
v_lshrrev_b32 v94, 4, v87
v_mul_lo_u32 v94, s[sgprStrideA0I], v94
v_lshlrev_b32 v94, 4, v94
v_add_u32 v92, v92, v94
v_lshlrev_b32 v93, 8, v91
v_add_u32 v2, v93, v92                             // A: GR row_offset
v_add_u32 v88, v86, v88                            // B: row offset
v_lshlrev_b32 v92, 0x4, v85                        // scale col_id by load_width
v_mul_lo_u32 v91, s[sgprStrideB1J], v88            // B: rowId * stride
v_lshlrev_b32 v91, 0x3, v91                        // B: rowId*stride*bpe
v_lshrrev_b32 v91, 0x3, v91                        // to bytes
v_add_u32 v71, v92, v91                            // B: GR row_offset
s_mul_i32 s78, 0x10, s[sgprStrideB1J]              // B: 32 rows offset, stride 32, 1
// Computing GR Offset for MXSA
v_and_b32 v76, 0x1, v[vgprSerial]                  // MXSA compact: group = serial % 2
s_mov_b32 s79, s[sgprScaleGroupSpanMXSA]           // compact group row bytes
v_mul_lo_u32 v76, s79, v76                         // MXSA compact: group * row bytes
// Computing GR Offset for MXSB
v_lshrrev_b32 v84, 0x4, v[vgprSerial]              // MXSB: groupId = serial / 16, threadId = serial % 16
v_and_b32 v80, 0xf, v[vgprSerial]                  // MXSB: groupId = serial / 16, threadId = serial % 16
s_lshl_b32 s79, s[sgprScaleGroupSpanMXSB], 0       // *= bpe (1)
v_mul_lo_u32 v84, s79, v84                         // Apply scaleMXSB stride to each group
v_lshlrev_b32 v80, 0x4, v80                        // Scale by load width for each thread in group
v_add_u32 v80, v80, v84                            // Final offset calc
/* LR Offset Calculation for Subtile Based Tiling */
v_and_b32 v84, v[vgprSerial], 15                   // lane16 = laneId % 16
v_and_b32 v85, v[vgprSerial], 63                   // laneId
v_lshrrev_b32 v85, 0x4, v85                        // lane16Group = laneId // 16
v_lshrrev_b32 v86, 0x3, v84                        // lane16 >> 3 (1 if M-row >= 8)
v_lshlrev_b32 v86, 0x1, v86                        // rotation = 2 * (lane16 >> 3)
v_add_u32 v88, v85, v86                            // lane16Group + rotation
v_and_b32 v88, v88, 0x3                            // finalColId = (lane16Group + rotation) % 4
v_lshrrev_b32 v86, 0x1, v84                        // lane16 >> 1
v_and_b32 v86, v86, 0x1                            // swap_bit
v_lshlrev_b32 v86, 0x2, v86                        // swap_val = swap_bit * 4
v_add_u32 v88, v88, v86                            // colOffset_0 = finalColId + swap_val
v_xor_b32 v89, v88, 0x4                            // colOffset_1 = colOffset_0 ^ 4
v_lshlrev_b32 v87, 0x7, v84                        // rowOffset = lane16 * 128
v_lshlrev_b32 v3, 0x4, v88                         // A: col0 * 16
v_add_u32 v3, v3, v87                              // A: offset[0]
v_lshlrev_b32 v69, 0x4, v89                        // A: col1 * 16
v_add_u32 v69, v69, v87                            // A: offset[1]
v_lshlrev_b32 v72, 0x4, v88                        // B: col0 * 16
v_add_u32 v72, v72, v87                            // B: offset[0]
v_lshlrev_b32 v74, 0x4, v89                        // B: col1 * 16
v_add_u32 v74, v74, v87                            // B: offset[1]
v_lshrrev_b32 v84, 0x6, v[vgprSerial]              // waveId
s_mov_b32 s79, 0x800                               // A: interleave stride
v_mul_lo_u32 v84, s79, v84
v_add_u32 v3, v3, v84                              // A: wave partition LR offset
v_add_u32 v69, v69, v84                            // A: wave partition LR offset
s_mov_b32 s79, 16384                               // ldsStartOffsetB
v_add_u32 v72, s79, v72                            // B matrix offset in LDS
v_add_u32 v74, s79, v74                            // B matrix offset in LDS
s_mov_b32 s79, 36864                               // Store Total Lds Size for one buffer
v_add_u32 v68, v3, s79
v_xor_b32 v68, v3, v68
v_add_u32 v70, v69, s79
v_xor_b32 v70, v69, v70
v_add_u32 v73, v72, s79
v_xor_b32 v73, v72, v73
v_add_u32 v75, v74, s79
v_xor_b32 v75, v74, v75
/* LR Offset Calculation for Scale Tensors */
v_lshrrev_b32 v84, 0x6, v[vgprSerial]              // scale: waveId
v_and_b32 v85, 3, v84                              // scaleMXSA: waveId % 2
s_mov_b32 s79, 1                                   // scaleMXSA: MMA tiles per wave
v_mul_lo_u32 v85, s79, v85                         // scaleMXSA: wave's first tile in the macrotile
v_and_b32 v77, 1, v85                              // scaleMXSA: wave starts in the 2nd half of a swizzle group?
v_lshrrev_b32 v85, 0x1, v85                        // scaleMXSA: wave's first swizzle group
s_mov_b32 s79, 256                                 // scaleMXSA: LDS bytes per swizzle group
v_mul_lo_u32 v78, s79, v85                         // scaleMXSA: partition offset
v_lshrrev_b32 v85, 2, v84                          // scaleMXSB: waveId / numWavesM
s_mov_b32 s79, 512                                 // scaleMXSB: scale region
v_mul_lo_u32 v82, s79, v85                         // scaleMXSB: partition offset
v_and_b32 v84, v[vgprSerial], 63                   // scale: laneId
v_lshrrev_b32 v85, 0x4, v84                        // scaleA compact: k_lo = laneId / 16
v_add_u32 v78, v85, v78                            // scaleA compact: lrOffset += k_lo
v_lshlrev_b32 v84, 0x2, v84                        // scale: laneId * 4
v_add_u32 v82, v84, v82                            // scaleB: lrOffset = laneId * 4
s_mov_b32 s79, 0x7000                              // scale: LDS offset for A scale
v_add_u32 v78, v78, s79                            // scaleA: +=LDS offset
s_mov_b32 s79, 0x8000                              // scale: LDS offset for B scale
v_add_u32 v82, v82, s79                            // scaleB: +=LDS offset
s_mov_b32 s79, 36864                               // scale: total LDS size for swap
v_mov_b32 v79, 0x3010301                           // scaleMXSA: selector delta for a start mid-group
v_mul_lo_u32 v77, v79, v77                         // scaleMXSA: p * delta
v_mov_b32 v79, 0x3020100                           // scaleMXSA: identity byte selector
v_add_u32 v77, v77, v79                            // scaleMXSA: v_perm selector
v_mov_b32 v79, 0x9000                              // scaleMXSA: total LDS size for swap
v_add_u32 v79, v78, v79                            // scaleMXSA: LR swap
v_xor_b32 v79, v78, v79                            // scaleMXSA: LR swap
v_mov_b32 v81, s[sgprScaleStartParityMXSB]         // scaleMXSB: p (workgroup starts mid-group)
v_mov_b32 v83, 0x3010301                           // scaleMXSB: selector delta for a start mid-group
v_mul_lo_u32 v81, v83, v81                         // scaleMXSB: p * delta
v_mov_b32 v83, 0x3020100                           // scaleMXSB: identity byte selector
v_add_u32 v81, v81, v83                            // scaleMXSB: v_perm selector
v_mov_b32 v83, 0x9000                              // scaleMXSB: total LDS size for swap
v_add_u32 v83, v82, v83                            // scaleMXSB: LR swap
v_xor_b32 v83, v82, v83                            // scaleMXSB: LR swap
s_branch label_MxoptN512SetupReady
label_MxoptN512SetupReject:

/* remap workgroup to XCCs */
s_lshr_b32 s66, s[sgprWGM], 0x10                   // Get WGMXCC
s_ff1_i32_b32 s66, s66                             // Get log(WGMXCC)
s_lshr_b32 s67, s[sgprWGM], 0x16                   // Get CU_Count
/* remap WGs if WGMXCC > 1 ( log(WGMXCC) > 0 ) */
s_cmp_gt_i32 s66, 0
s_cbranch_scc0 label_skip_WGMXCC
/* only remap WGs in the range */
s_lshr_b32 s63, s61, s66
s_lshl_b32 s63, s63, s66
s_cmp_ge_u32 s[sgprWorkGroup0], s63
s_cbranch_scc1 label_skip_WGMXCC
s_cmp_eq_u32 s67, 0                                // CU_Count == 0 ?
s_cbranch_scc0 label_XCCG_nonzero
s_lshr_b32 s63, s[sgprWorkGroup0], s66
s_bfm_b32 s64, s66, 0
s_and_b32 s64, s[sgprWorkGroup0], s64
s_lshr_b32 s65, s61, s66
s_mul_i32 s64, s64, s65
s_add_u32 s[sgprWorkGroup0], s63, s64
s_branch label_skip_WGMXCC
label_XCCG_nonzero:
/* temp0 = (wg//CU_Count)*CU_Count */
v_cvt_f64_u32 v[68:69], s67                        // s63 = s[sgprWorkGroup0] / s67
v_rcp_f64 v[68:69], v[68:69]                       // s63 = s[sgprWorkGroup0] / s67
v_cvt_f64_u32 v[70:71], s[sgprWorkGroup0]          // s63 = s[sgprWorkGroup0] / s67
v_mul_f64 v[68:69], v[68:69], v[70:71]             // s63 = s[sgprWorkGroup0] / s67
v_cvt_u32_f64 v68, v[68:69]                        // s63 = s[sgprWorkGroup0] / s67
v_mul_lo_u32 v69, v68, s67                         // s63 = s[sgprWorkGroup0] / s67
v_sub_u32 v70, s[sgprWorkGroup0], v69              // s63 = s[sgprWorkGroup0] / s67
v_cmpx_ge_u32 exec, v70, s67                       // s63 = s[sgprWorkGroup0] / s67
v_add_u32 v68, v68, 1                              // s63 = s[sgprWorkGroup0] / s67
s_mov_b64 exec, -1                                 // Reset exec
v_mul_lo_u32 v69, v68, s67                         // s63 = s[sgprWorkGroup0] / s67
v_sub_u32 v70, s[sgprWorkGroup0], v69              // s63 = s[sgprWorkGroup0] / s67
v_readfirstlane_b32 s63, v68                       // quotient
v_readfirstlane_b32 s64, v70                       // remainder
s_mul_i32 s63, s63, s67
/* temp1 = (wg%CU_Count)//WGMXCC */
s_lshr_b32 s64, s64, s66
/* temp0 = temp0 + temp1 */
s_add_u32 s63, s63, s64
/* temp1 = (wg%WGMXCC) * ((WGs - (WGs//CU_Count) * CU_Count) if (wg > (WGs//CU_Count) * CU_Count) else CU_Count)//WGMXCC */
v_cvt_f64_u32 v[68:69], s67                        // s64 = s61 / s67
v_rcp_f64 v[68:69], v[68:69]                       // s64 = s61 / s67
v_cvt_f64_u32 v[70:71], s61                        // s64 = s61 / s67
v_mul_f64 v[68:69], v[68:69], v[70:71]             // s64 = s61 / s67
v_cvt_u32_f64 v68, v[68:69]                        // s64 = s61 / s67
v_mul_lo_u32 v69, v68, s67                         // s64 = s61 / s67
v_sub_u32 v70, s61, v69                            // s64 = s61 / s67
v_cmpx_ge_u32 exec, v70, s67                       // s64 = s61 / s67
v_add_u32 v68, v68, 1                              // s64 = s61 / s67
s_mov_b64 exec, -1                                 // Reset exec
s_nop 1                                            // gfx950 pilot dependency issue spacing
v_readfirstlane_b32 s64, v68                       // quotient
s_mul_i32 s64, s64, s67
s_sub_u32 s65, s61, s64
s_cmp_gt_u32 s[sgprWorkGroup0], s64
s_cselect_b32 s64, s65, s67
s_lshr_b32 s64, s64, s66
s_bfm_b32 s65, s66, 0
s_and_b32 s65, s[sgprWorkGroup0], s65
s_mul_i32 s64, s64, s65
/* WorkGroup0 = temp0 + temp1 */
s_add_u32 s[sgprWorkGroup0], s63, s64
label_skip_WGMXCC:  /// skip WGMXCC if no enough WGs to remap
s_cmp_eq_u32 s19, 3
s_cbranch_scc1 label_ArgType3_Routed_To_ArgType0
s_cmp_eq_u32 s19, 0
s_cbranch_scc0 label_MultiGemm
label_ArgType3_Routed_To_ArgType0:
s_lshr_b32 s[sgprNumWorkGroups0], s[sgprSizesFree+0], 6 // s[sgprNumWorkGroups0] = s[sgprSizesFree+0] / 64
s_and_b32 s60, 63, s[sgprSizesFree+0]              // s60 = s[sgprSizesFree+0] % 64
s_cmp_gt_u32 s60, 0                                // Check if remainder > 0
s_addc_u32 s[sgprNumWorkGroups0], s[sgprNumWorkGroups0], 0 // Increment if remainder > 0
s_mul_hi_u32 s63, s[sgprSizesFree+1], 178956971    // STATIC_DIV: divisor=48
s_mul_i32 s62, s[sgprSizesFree+1], 178956971       // tmp = dividend * magic
s_lshr_b64 s[62:63], s[62:63], 33                  // tmp = (dividend * magic) >> shift
s_mov_b32 s[sgprNumWorkGroups1], s62               // quotient
s_mul_i32 s62, s[sgprNumWorkGroups1], 48           // quotient*divisor
s_sub_u32 s60, s[sgprSizesFree+1], s62             // rReg = dividend - quotient*divisor
s_cmp_gt_u32 s60, 0                                // Check if remainder > 0
s_addc_u32 s[sgprNumWorkGroups1], s[sgprNumWorkGroups1], 0 // Increment if remainder > 0
s_waitcnt lgkmcnt(0)                               // wait for 92/0 bytes of kern args over preload

/* remap wg from 1D(idxWG012) to 3D(wg2,wg1,wg0) */
/* wg2 = idxWG012 * smallMagicNumber(1/(numWG0*numWG1)) */
s_mul_i32 s60, s[sgprNumWorkGroups0], s[sgprNumWorkGroups1]
s_and_b32 s61, s[sgprGSU], 0xfff                   // Restore GSU
s_mul_i32 s60, s60, s61
v_cvt_f32_u32 v1, s60                              // s60 = s[sgprWorkGroup0] / s60
v_rcp_iflag_f32 v1, v1                             // s60 = s[sgprWorkGroup0] / s60
v_mov_b32 v2, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v1, v2, v1                               // 2^32 / divisor
v_cvt_u32_f32 v1, v1                               // s60 = s[sgprWorkGroup0] / s60
v_mul_lo_u32 v2, v1, s60                           // refine 2^32 / divisor
v_sub_u32 v2, 0, v2                                // refine 2^32 / divisor
v_mul_hi_u32 v2, v1, v2                            // refine 2^32 / divisor
v_add_u32 v1, v1, v2                               // refine 2^32 / divisor
v_mul_hi_u32 v1, s[sgprWorkGroup0], v1             // s60 = s[sgprWorkGroup0] / s60
v_mul_lo_u32 v2, v1, s60                           // s60 = s[sgprWorkGroup0] / s60
v_sub_u32 v2, s[sgprWorkGroup0], v2                // s60 = s[sgprWorkGroup0] / s60
v_cmpx_ge_u32 exec, v2, s60                        // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s60                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v2, s60                        // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s60                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_readfirstlane_b32 s60, v1                        // quotient
s_mov_b32 s[sgprWorkGroup2], s60
/* idxWG01 = idxWG012 - wg2 * numWG0 * numWG1 */
s_mul_i32 s60, s[sgprNumWorkGroups1], s[sgprNumWorkGroups0]
s_mul_i32 s60, s60, s[sgprWorkGroup2]
s_mul_i32 s60, s60, s61
s_sub_u32 s[sgprWorkGroup0], s[sgprWorkGroup0], s60
/* wg1 = idxWG01 * smallMagicNumber(1/numWG0) */
v_cvt_f32_u32 v1, s[sgprNumWorkGroups0]            // s60 = s[sgprWorkGroup0] / s[sgprNumWorkGroups0]
v_rcp_iflag_f32 v1, v1                             // s60 = s[sgprWorkGroup0] / s[sgprNumWorkGroups0]
v_mov_b32 v2, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v1, v2, v1                               // 2^32 / divisor
v_cvt_u32_f32 v1, v1                               // s60 = s[sgprWorkGroup0] / s[sgprNumWorkGroups0]
v_mul_lo_u32 v2, v1, s[sgprNumWorkGroups0]         // refine 2^32 / divisor
v_sub_u32 v2, 0, v2                                // refine 2^32 / divisor
v_mul_hi_u32 v2, v1, v2                            // refine 2^32 / divisor
v_add_u32 v1, v1, v2                               // refine 2^32 / divisor
v_mul_hi_u32 v1, s[sgprWorkGroup0], v1             // s60 = s[sgprWorkGroup0] / s[sgprNumWorkGroups0]
v_mul_lo_u32 v2, v1, s[sgprNumWorkGroups0]         // s60 = s[sgprWorkGroup0] / s[sgprNumWorkGroups0]
v_sub_u32 v2, s[sgprWorkGroup0], v2                // s60 = s[sgprWorkGroup0] / s[sgprNumWorkGroups0]
v_cmpx_ge_u32 exec, v2, s[sgprNumWorkGroups0]      // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprNumWorkGroups0]            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v2, s[sgprNumWorkGroups0]      // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprNumWorkGroups0]            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_readfirstlane_b32 s60, v1                        // quotient
s_mov_b32 s[sgprWorkGroup1], s60
/* wg0 = idxWG01 - wg1 * numWG0 */
s_mul_i32 s60, s[sgprWorkGroup1], s[sgprNumWorkGroups0]
s_sub_u32 s[sgprWorkGroup0], s[sgprWorkGroup0], s60
s_branch label_MultiGemmEnd
label_MultiGemm:

/* Check if custom structure pointer is null */
s_and_b32 s19, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s19, 2                                // ArgType == 2 ?
s_cbranch_scc1 label_IsExternalValid               // branch if ArgType == 2
s_mov_b32 s16, 160                                 // KernArgAddressOffset
s_mul_i32 s66, s18, 4
s_mov_b64 s[60:61], s[sgprKernArgAddress:sgprKernArgAddress+1]
s_branch label_IsExternalValidEnd
label_IsExternalValid:
s_mov_b32 s16, 260
s_mov_b32 s66, 0
s_mov_b64 s[60:61], s[sgprKernArgAddress:sgprKernArgAddress+1]
label_IsExternalValidEnd:

/* Grouped Gemm:: prefetch 1 arg load */
s_mov_b32 s15, 1
s_mov_b32 s67, 0
s_load_dwordx4 s[20:23], s[60:61], s66
s_cmpk_eq_u32 s18, 1                               // if gemm_count is 1?
s_cbranch_scc1 label_wgTable_noLoadLoop

/* Grouped Gemm:: accumulate numTiles for each gemm */
/* Grouped Gemm:: loop start */
label_Loop_GemmCount:
s_waitcnt lgkmcnt(0)
s_lshr_b32 s64, s20, 6                             // s64 = s20 / 64
s_and_b32 s62, 63, s20                             // s62 = s20 % 64
s_addc_u32 s64, s64, 0
s_mul_hi_u32 s63, s21, 178956971                   // STATIC_DIV: divisor=48
s_mul_i32 s62, s21, 178956971                      // tmp = dividend * magic
s_lshr_b64 s[62:63], s[62:63], 33                  // tmp0 = quotient
s_mul_i32 s63, s62, 48                             // tmp1 = quotient * divisor
s_cmp_lg_u32 s63, s21                              // if (quotient * divisor != dividend), result+=1
s_addc_u32 s65, s62, 0                             // if (quotient * divisor != dividend), result+=1
s_mul_i32 s64, s64, s65
s_mul_i32 s64, s64, s22
s_and_b32 s65, s[sgprGSU], 0xfff                   // Restore GSU
s_mul_i32 s64, s64, s65
s_add_u32 s67, s67, s64
s_cmp_lt_u32 s[sgprWorkGroup0], s67
s_cbranch_scc1 label_FOUND
s_add_u32 s66, s66, s16
s_load_dwordx4 s[20:23], s[60:61], s66
s_add_u32 s15, s15, 1
s_cmp_lt_u32 s15, s18
s_cbranch_scc1 label_Loop_GemmCount

/* Grouped Gemm:: noLoadLoop */
label_wgTable_noLoadLoop:
s_waitcnt lgkmcnt(0)
s_lshr_b32 s64, s20, 6                             // s64 = s20 / 64
s_and_b32 s62, 63, s20                             // s62 = s20 % 64
s_addc_u32 s64, s64, 0
s_mul_hi_u32 s63, s21, 178956971                   // STATIC_DIV: divisor=48
s_mul_i32 s62, s21, 178956971                      // tmp = dividend * magic
s_lshr_b64 s[62:63], s[62:63], 33                  // tmp0 = quotient
s_mul_i32 s63, s62, 48                             // tmp1 = quotient * divisor
s_cmp_lg_u32 s63, s21                              // if (quotient * divisor != dividend), result+=1
s_addc_u32 s65, s62, 0                             // if (quotient * divisor != dividend), result+=1
s_mul_i32 s64, s64, s65
s_mul_i32 s64, s64, s22
s_and_b32 s60, s[sgprGSU], 0xfff                   // Restore GSU
s_mul_i32 s64, s64, s60
s_add_u32 s67, s67, s64
s_cmp_lt_u32 s[sgprWorkGroup0], s67                // wg < tiles of every gemm?
s_cbranch_scc1 label_GG_HasTile
s_endpgm                                           // past the last tile of every gemm: no work
label_GG_HasTile:

/* Grouped Gemm:: gemmIndex found */
label_FOUND:
s_sub_u32 s61, s15, 1
s_sub_u32 s60, s67, s64
s_sub_u32 s[sgprWorkGroup0], s[sgprWorkGroup0], s60
/* Check if custom structure pointer is null */
s_and_b32 s19, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s19, 2                                // ArgType == 2 ?
s_cbranch_scc1 label_LoadExternalStruct            // branch if ArgType == 2

/* Grouped Gemm: offset argument address to gemm */
/* Grouped Gemm: offset address from wg_table_start to args_start */
s_lshl2_add_u32 s[sgprKernArgAddress], s18, s[sgprKernArgAddress]
s_addc_u32 s[sgprKernArgAddress+1], s[sgprKernArgAddress+1], 0
/* Grouped Gemm: offset address from args_start to gemm_start */
s_mul_i32 s61, s61, 160                            // KernArgAddressOffset
s_add_u32 s[sgprKernArgAddress], s[sgprKernArgAddress], s61
s_addc_u32 s[sgprKernArgAddress+1], s[sgprKernArgAddress+1], 0

/* Load Kernel Args */
s_load_dwordx16 s[24:39], s[sgprKernArgAddress:sgprKernArgAddress+1], 16 // 16
s_load_dwordx8 s[40:47], s[sgprKernArgAddress:sgprKernArgAddress+1], 80 // 80
s_load_dwordx2 s[48:49], s[sgprKernArgAddress:sgprKernArgAddress+1], 112 // 112
s_branch label_LoadExternalStructEnd
label_LoadExternalStruct:
/* Grouped Gemm: offset address from args_start to gemm_start */
s_mul_i32 s61, s61, 260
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
// Read Beta
s_load_dword s41, s[sgprKernArgAddress:sgprKernArgAddress+1], 128 // 128
label_LoadExternalStructEnd:
s_lshr_b32 s[sgprNumWorkGroups0], s[sgprSizesFree+0], 6 // s[sgprNumWorkGroups0] = s[sgprSizesFree+0] / 64
s_and_b32 s60, 63, s[sgprSizesFree+0]              // s60 = s[sgprSizesFree+0] % 64
s_cmp_gt_u32 s60, 0                                // Check if remainder > 0
s_addc_u32 s[sgprNumWorkGroups0], s[sgprNumWorkGroups0], 0 // Increment if remainder > 0
s_mul_hi_u32 s63, s[sgprSizesFree+1], 178956971    // STATIC_DIV: divisor=48
s_mul_i32 s62, s[sgprSizesFree+1], 178956971       // tmp = dividend * magic
s_lshr_b64 s[62:63], s[62:63], 33                  // tmp = (dividend * magic) >> shift
s_mov_b32 s[sgprNumWorkGroups1], s62               // quotient
s_mul_i32 s62, s[sgprNumWorkGroups1], 48           // quotient*divisor
s_sub_u32 s60, s[sgprSizesFree+1], s62             // rReg = dividend - quotient*divisor
s_cmp_gt_u32 s60, 0                                // Check if remainder > 0
s_addc_u32 s[sgprNumWorkGroups1], s[sgprNumWorkGroups1], 0 // Increment if remainder > 0
s_waitcnt lgkmcnt(0)                               // wait for 92/0 bytes of kern args over preload

/* Early stop if N(SizeFreeJ) == 0 */
s_cmp_eq_u32 s[sgprSizeJ], 0
s_cbranch_scc0 label_NoEarlyStop_N0
label_EarlyStop_if_N_is_0:
s_endpgm
label_NoEarlyStop_N0:

/* remap wg from 1D(idxWG012) to 3D(wg2,wg1,wg0) */
/* wg2 = idxWG012 * smallMagicNumber(1/(numWG0*numWG1)) */
s_mul_i32 s60, s[sgprNumWorkGroups0], s[sgprNumWorkGroups1]
s_and_b32 s61, s[sgprGSU], 0xfff                   // Restore GSU
s_mul_i32 s60, s60, s61
v_cvt_f32_u32 v1, s60                              // s60 = s[sgprWorkGroup0] / s60
v_rcp_iflag_f32 v1, v1                             // s60 = s[sgprWorkGroup0] / s60
v_mov_b32 v2, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v1, v2, v1                               // 2^32 / divisor
v_cvt_u32_f32 v1, v1                               // s60 = s[sgprWorkGroup0] / s60
v_mul_lo_u32 v2, v1, s60                           // refine 2^32 / divisor
v_sub_u32 v2, 0, v2                                // refine 2^32 / divisor
v_mul_hi_u32 v2, v1, v2                            // refine 2^32 / divisor
v_add_u32 v1, v1, v2                               // refine 2^32 / divisor
v_mul_hi_u32 v1, s[sgprWorkGroup0], v1             // s60 = s[sgprWorkGroup0] / s60
v_mul_lo_u32 v2, v1, s60                           // s60 = s[sgprWorkGroup0] / s60
v_sub_u32 v2, s[sgprWorkGroup0], v2                // s60 = s[sgprWorkGroup0] / s60
v_cmpx_ge_u32 exec, v2, s60                        // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s60                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v2, s60                        // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s60                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_readfirstlane_b32 s60, v1                        // quotient
s_mov_b32 s[sgprWorkGroup2], s60
/* idxWG01 = idxWG012 - wg2 * numWG0 * numWG1 */
s_mul_i32 s60, s[sgprNumWorkGroups1], s[sgprNumWorkGroups0]
s_mul_i32 s60, s60, s[sgprWorkGroup2]
s_mul_i32 s60, s60, s61
s_sub_u32 s[sgprWorkGroup0], s[sgprWorkGroup0], s60
/* wg1 = idxWG01 * smallMagicNumber(1/numWG0) */
v_cvt_f32_u32 v1, s[sgprNumWorkGroups0]            // s60 = s[sgprWorkGroup0] / s[sgprNumWorkGroups0]
v_rcp_iflag_f32 v1, v1                             // s60 = s[sgprWorkGroup0] / s[sgprNumWorkGroups0]
v_mov_b32 v2, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v1, v2, v1                               // 2^32 / divisor
v_cvt_u32_f32 v1, v1                               // s60 = s[sgprWorkGroup0] / s[sgprNumWorkGroups0]
v_mul_lo_u32 v2, v1, s[sgprNumWorkGroups0]         // refine 2^32 / divisor
v_sub_u32 v2, 0, v2                                // refine 2^32 / divisor
v_mul_hi_u32 v2, v1, v2                            // refine 2^32 / divisor
v_add_u32 v1, v1, v2                               // refine 2^32 / divisor
v_mul_hi_u32 v1, s[sgprWorkGroup0], v1             // s60 = s[sgprWorkGroup0] / s[sgprNumWorkGroups0]
v_mul_lo_u32 v2, v1, s[sgprNumWorkGroups0]         // s60 = s[sgprWorkGroup0] / s[sgprNumWorkGroups0]
v_sub_u32 v2, s[sgprWorkGroup0], v2                // s60 = s[sgprWorkGroup0] / s[sgprNumWorkGroups0]
v_cmpx_ge_u32 exec, v2, s[sgprNumWorkGroups0]      // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprNumWorkGroups0]            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v2, s[sgprNumWorkGroups0]      // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprNumWorkGroups0]            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_readfirstlane_b32 s60, v1                        // quotient
s_mov_b32 s[sgprWorkGroup1], s60
/* wg0 = idxWG01 - wg1 * numWG0 */
s_mul_i32 s60, s[sgprWorkGroup1], s[sgprNumWorkGroups0]
s_sub_u32 s[sgprWorkGroup0], s[sgprWorkGroup0], s60

/* Early stop if wg exceed */
s_cmp_ge_u32 s[sgprWorkGroup2], s[sgprSizesFree+2]
s_cbranch_scc0 label_NoEarlyStop_wgExceed
label_EarlyStop_if_wg_exceed:
s_endpgm
label_NoEarlyStop_wgExceed:

label_MultiGemmEnd:
.set sgprSrdA, 60
.set sgprSrdB, 64
.set sgprSrdMXSA, 68
.set sgprSrdMXSB, 72
.set sgprGlobalReadIncsA, 18
.set sgprGlobalReadIncsMXSA, 19
.set sgprGlobalReadIncsB, 76
.set sgprGlobalReadIncsMXSB, 77

/* Short circuit condition if Alpha == 0, then sumDims=0 */
v_cmp_eq_f32 vcc, s[sgprAlpha], 0.0                // s[Alpha] == 0.0f ?
s_cbranch_vccz label_AlphaNonZero                  // branch if s[Alpha] != 0
s_mov_b32 s[sgprSizesSum+0], 0                     // Set summation dim=0 if Alpha == 0
label_AlphaNonZero:
// MXSA group span = roundUp(ceil(K/32), 8) * 32
s_add_u32 s[sgprStridesMXSA], s[sgprSizesSum], 31  // K + 32 - 1
s_lshr_b32 s[sgprStridesMXSA], s[sgprStridesMXSA], 5 // ceil(K/32) = K blocks
s_add_u32 s[sgprStridesMXSA], s[sgprStridesMXSA], 7 // + 8 - 1
s_lshr_b32 s[sgprStridesMXSA], s[sgprStridesMXSA], 3 // roundUp(K blocks, 8) / 8
s_lshl_b32 s[sgprStridesMXSA], s[sgprStridesMXSA], 3 // * 8 blocks * 1 bytes
// MXSB group span = roundUp(ceil(K/32), 8) * 32
s_add_u32 s[sgprStridesMXSB], s[sgprSizesSum], 31  // K + 32 - 1
s_lshr_b32 s[sgprStridesMXSB], s[sgprStridesMXSB], 5 // ceil(K/32) = K blocks
s_add_u32 s[sgprStridesMXSB], s[sgprStridesMXSB], 7 // + 8 - 1
s_lshr_b32 s[sgprStridesMXSB], s[sgprStridesMXSB], 3 // roundUp(K blocks, 8) / 8
s_lshl_b32 s[sgprStridesMXSB], s[sgprStridesMXSB], 8 // * 8 blocks * 32 bytes
/* Number of subtiles for A: 0 */
/* Number of subtiles for B: 0 */

/******************************************/
/* Begin setupNewTile                     */
/******************************************/

/* global read addresses: work-group */
/* graWorkGroup mapping */
s_and_b32 s60, s[sgprGSU], 0xfff                   // Restore GSU
s_cmp_eq_u32 s60, 1                                // GSU == 1 ?
s_cbranch_scc1 label_GSU                           // branch if GSU == 1
// GSU-not-WGMapRR :nwg1 = (size1J + MT1J - 1) / MT1J;
s_and_b32 s60, s[sgprGSU], 0x4000                  // SCC = (GSUWGMRR == 1) ?
s_cbranch_scc1 label_GSUWGMRR                      // branch if GSUWGMRR == 1
s_and_b32 s60, s[sgprGSU], 0xfff                   // Restore GSU
v_cvt_f32_u32 v1, s60                              // s[sgprWorkGroup1] = s[sgprWorkGroup1] / s60
v_rcp_iflag_f32 v1, v1                             // s[sgprWorkGroup1] = s[sgprWorkGroup1] / s60
v_mov_b32 v2, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v1, v2, v1                               // 2^32 / divisor
v_cvt_u32_f32 v1, v1                               // s[sgprWorkGroup1] = s[sgprWorkGroup1] / s60
v_mul_lo_u32 v2, v1, s60                           // refine 2^32 / divisor
v_sub_u32 v2, 0, v2                                // refine 2^32 / divisor
v_mul_hi_u32 v2, v1, v2                            // refine 2^32 / divisor
v_add_u32 v1, v1, v2                               // refine 2^32 / divisor
v_mul_hi_u32 v1, s[sgprWorkGroup1], v1             // s[sgprWorkGroup1] = s[sgprWorkGroup1] / s60
v_mul_lo_u32 v2, v1, s60                           // s[sgprWorkGroup1] = s[sgprWorkGroup1] / s60
v_sub_u32 v2, s[sgprWorkGroup1], v2                // s[sgprGSUSumIdx] = s[sgprWorkGroup1] % s60
v_cmpx_ge_u32 exec, v2, s60                        // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s60                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v2, s60                        // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s60                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_readfirstlane_b32 s[sgprWorkGroup1], v1          // quotient
v_readfirstlane_b32 s[sgprGSUSumIdx], v2           // remainder
s_branch label_GSUWGMRR_End
label_GSUWGMRR:
v_cvt_f32_u32 v1, s[sgprNumWorkGroups1]            // s[sgprGSUSumIdx] = s[sgprWorkGroup1] / s[sgprNumWorkGroups1]
v_rcp_iflag_f32 v1, v1                             // s[sgprGSUSumIdx] = s[sgprWorkGroup1] / s[sgprNumWorkGroups1]
v_mov_b32 v2, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v1, v2, v1                               // 2^32 / divisor
v_cvt_u32_f32 v1, v1                               // s[sgprGSUSumIdx] = s[sgprWorkGroup1] / s[sgprNumWorkGroups1]
v_mul_lo_u32 v2, v1, s[sgprNumWorkGroups1]         // refine 2^32 / divisor
v_sub_u32 v2, 0, v2                                // refine 2^32 / divisor
v_mul_hi_u32 v2, v1, v2                            // refine 2^32 / divisor
v_add_u32 v1, v1, v2                               // refine 2^32 / divisor
v_mul_hi_u32 v1, s[sgprWorkGroup1], v1             // s[sgprGSUSumIdx] = s[sgprWorkGroup1] / s[sgprNumWorkGroups1]
v_mul_lo_u32 v2, v1, s[sgprNumWorkGroups1]         // s[sgprGSUSumIdx] = s[sgprWorkGroup1] / s[sgprNumWorkGroups1]
v_sub_u32 v2, s[sgprWorkGroup1], v2                // s[sgprWorkGroup1] = s[sgprWorkGroup1] % s[sgprNumWorkGroups1]
v_cmpx_ge_u32 exec, v2, s[sgprNumWorkGroups1]      // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprNumWorkGroups1]            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v2, s[sgprNumWorkGroups1]      // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprNumWorkGroups1]            // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_readfirstlane_b32 s[sgprGSUSumIdx], v1           // quotient
v_readfirstlane_b32 s[sgprWorkGroup1], v2          // remainder
label_GSUWGMRR_End:
s_mov_b32 s[sgprGSULog2BpeC], 1
s_mov_b32 s[sgprGSULog2BpeD], 2
s_branch label_GSU_End
label_GSU:
s_mov_b64 s[sgprGSUSumIdx:sgprGSUSumIdx+1], 0      // Set GSUSumIdx to 0
s_mov_b32 s[sgprGSULog2BpeC], 1
s_mov_b32 s[sgprGSULog2BpeD], 1
label_GSU_End:
/* WGM Calculation */
s_mov_b32 s60, s[sgprWGM]                          // Restore WGM
s_sext_i32_i16 s60, s60                            // Restore WGM
s_cmp_gt_i32 s60, 1                                // WGM > 1 ?
s_cbranch_scc1 label_WGMPositive                   // branch if WGM > 1
s_cmp_ge_i32 s60, 0                                // WGM >= 0 ?
s_cbranch_scc1 label_WGM                           // branch if WGM >= 0
s_abs_i32 s60, s60                                 // abs(WGM)
v_cvt_f64_u32 v[68:69], s60                        // s61 = s[sgprWorkGroup0] / s60
v_rcp_f64 v[68:69], v[68:69]                       // s61 = s[sgprWorkGroup0] / s60
v_cvt_f64_u32 v[70:71], s[sgprWorkGroup0]          // s61 = s[sgprWorkGroup0] / s60
v_mul_f64 v[68:69], v[68:69], v[70:71]             // s61 = s[sgprWorkGroup0] / s60
v_cvt_u32_f64 v68, v[68:69]                        // s61 = s[sgprWorkGroup0] / s60
v_mul_lo_u32 v69, v68, s60                         // s61 = s[sgprWorkGroup0] / s60
v_sub_u32 v70, s[sgprWorkGroup0], v69              // s61 = s[sgprWorkGroup0] / s60
v_cmpx_ge_u32 exec, v70, s60                       // s61 = s[sgprWorkGroup0] / s60
v_add_u32 v68, v68, 1                              // s61 = s[sgprWorkGroup0] / s60
s_mov_b64 exec, -1                                 // Reset exec
s_nop 1                                            // gfx950 pilot dependency issue spacing
v_readfirstlane_b32 s61, v68                       // quotient
s_mul_i32 s64, s61, s60                            // quotient * non-magic divisor
s_sub_u32 s64, s[sgprWorkGroup0], s64              // WorkGroup0=remainder
s_mul_i32 s64, s64, s[sgprNumWorkGroups1]          // (wg1 % WGM)*NumWorkGroups1
s_add_u32 s64, s64, s[sgprWorkGroup1]              // wgSerial = wg0 + (wg1 % WGM)*NumWorkGroups1
v_cvt_f64_u32 v[68:69], s60                        // s62 = s[sgprNumWorkGroups0] / s60
v_rcp_f64 v[68:69], v[68:69]                       // s62 = s[sgprNumWorkGroups0] / s60
v_cvt_f64_u32 v[70:71], s[sgprNumWorkGroups0]      // s62 = s[sgprNumWorkGroups0] / s60
v_mul_f64 v[68:69], v[68:69], v[70:71]             // s62 = s[sgprNumWorkGroups0] / s60
v_cvt_u32_f64 v68, v[68:69]                        // s62 = s[sgprNumWorkGroups0] / s60
v_mul_lo_u32 v69, v68, s60                         // s62 = s[sgprNumWorkGroups0] / s60
v_sub_u32 v70, s[sgprNumWorkGroups0], v69          // s62 = s[sgprNumWorkGroups0] / s60
v_cmpx_ge_u32 exec, v70, s60                       // s62 = s[sgprNumWorkGroups0] / s60
v_add_u32 v68, v68, 1                              // s62 = s[sgprNumWorkGroups0] / s60
s_mov_b64 exec, -1                                 // Reset exec
s_nop 1                                            // gfx950 pilot dependency issue spacing
v_readfirstlane_b32 s62, v68                       // quotient
s_mul_i32 s63, s60, s62                            // quotient * non-magic divisor
s_sub_u32 s63, s[sgprNumWorkGroups0], s63          // NumWorkGroups0=remainder
s_cmp_eq_u32 s63, 0                                // remainder == 0 ?
s_cmov_b32 s63, s60                                // remainder = WGM if remainder == 0
s_cmp_ge_u32 s61, s62                              // blockId >= numFullBlocks ?
s_cselect_b32 s62, s63, s60
v_cvt_f64_u32 v[68:69], s62                        // s[sgprWorkGroup1] = s64 / s62
v_rcp_f64 v[68:69], v[68:69]                       // s[sgprWorkGroup1] = s64 / s62
v_cvt_f64_u32 v[70:71], s64                        // s[sgprWorkGroup1] = s64 / s62
v_mul_f64 v[68:69], v[68:69], v[70:71]             // s[sgprWorkGroup1] = s64 / s62
v_cvt_u32_f64 v68, v[68:69]                        // s[sgprWorkGroup1] = s64 / s62
v_mul_lo_u32 v69, v68, s62                         // s[sgprWorkGroup1] = s64 / s62
v_sub_u32 v70, s64, v69                            // s[sgprWorkGroup1] = s64 / s62
v_cmpx_ge_u32 exec, v70, s62                       // s[sgprWorkGroup1] = s64 / s62
v_add_u32 v68, v68, 1                              // s[sgprWorkGroup1] = s64 / s62
s_mov_b64 exec, -1                                 // Reset exec
v_mul_lo_u32 v69, v68, s62                         // s[sgprWorkGroup1] = s64 / s62
v_sub_u32 v70, s64, v69                            // s[sgprWorkGroup1] = s64 / s62
v_readfirstlane_b32 s[sgprWorkGroup1], v68         // quotient
v_readfirstlane_b32 s[sgprWorkGroup0], v70         // remainder
s_mul_i32 s[sgprWorkGroup0], s[sgprWorkGroup1], s62 // quotient * non-magic divisor
s_sub_u32 s[sgprWorkGroup0], s64, s[sgprWorkGroup0] // WorkGroup0=remainder
s_mul_i32 s61, s61, s60                            // blockId * WGM
s_add_u32 s[sgprWorkGroup0], s[sgprWorkGroup0], s61 // wg1 += blockId * WGM
s_branch label_WGM
label_WGMPositive:
s_mov_b32 s60, s60                                 // WGM
v_cvt_f64_u32 v[68:69], s60                        // s61 = s[sgprWorkGroup1] / s60
v_rcp_f64 v[68:69], v[68:69]                       // s61 = s[sgprWorkGroup1] / s60
v_cvt_f64_u32 v[70:71], s[sgprWorkGroup1]          // s61 = s[sgprWorkGroup1] / s60
v_mul_f64 v[68:69], v[68:69], v[70:71]             // s61 = s[sgprWorkGroup1] / s60
v_cvt_u32_f64 v68, v[68:69]                        // s61 = s[sgprWorkGroup1] / s60
v_mul_lo_u32 v69, v68, s60                         // s61 = s[sgprWorkGroup1] / s60
v_sub_u32 v70, s[sgprWorkGroup1], v69              // s61 = s[sgprWorkGroup1] / s60
v_cmpx_ge_u32 exec, v70, s60                       // s61 = s[sgprWorkGroup1] / s60
v_add_u32 v68, v68, 1                              // s61 = s[sgprWorkGroup1] / s60
s_mov_b64 exec, -1                                 // Reset exec
s_nop 1                                            // gfx950 pilot dependency issue spacing
v_readfirstlane_b32 s61, v68                       // quotient
s_mul_i32 s64, s61, s60                            // quotient * non-magic divisor
s_sub_u32 s64, s[sgprWorkGroup1], s64              // WorkGroup1=remainder
s_mul_i32 s64, s64, s[sgprNumWorkGroups0]          // (wg1 % WGM)*NumWorkGroups0
s_add_u32 s64, s64, s[sgprWorkGroup0]              // wgSerial = wg0 + (wg1 % WGM)*NumWorkGroups0
v_cvt_f64_u32 v[68:69], s60                        // s62 = s[sgprNumWorkGroups1] / s60
v_rcp_f64 v[68:69], v[68:69]                       // s62 = s[sgprNumWorkGroups1] / s60
v_cvt_f64_u32 v[70:71], s[sgprNumWorkGroups1]      // s62 = s[sgprNumWorkGroups1] / s60
v_mul_f64 v[68:69], v[68:69], v[70:71]             // s62 = s[sgprNumWorkGroups1] / s60
v_cvt_u32_f64 v68, v[68:69]                        // s62 = s[sgprNumWorkGroups1] / s60
v_mul_lo_u32 v69, v68, s60                         // s62 = s[sgprNumWorkGroups1] / s60
v_sub_u32 v70, s[sgprNumWorkGroups1], v69          // s62 = s[sgprNumWorkGroups1] / s60
v_cmpx_ge_u32 exec, v70, s60                       // s62 = s[sgprNumWorkGroups1] / s60
v_add_u32 v68, v68, 1                              // s62 = s[sgprNumWorkGroups1] / s60
s_mov_b64 exec, -1                                 // Reset exec
s_nop 1                                            // gfx950 pilot dependency issue spacing
v_readfirstlane_b32 s62, v68                       // quotient
s_mul_i32 s63, s60, s62                            // quotient * non-magic divisor
s_sub_u32 s63, s[sgprNumWorkGroups1], s63          // NumWorkGroups1=remainder
s_cmp_eq_u32 s63, 0                                // remainder == 0 ?
s_cmov_b32 s63, s60                                // remainder = WGM if remainder == 0
s_cmp_ge_u32 s61, s62                              // blockId >= numFullBlocks ?
s_cselect_b32 s62, s63, s60
v_cvt_f64_u32 v[68:69], s62                        // s[sgprWorkGroup0] = s64 / s62
v_rcp_f64 v[68:69], v[68:69]                       // s[sgprWorkGroup0] = s64 / s62
v_cvt_f64_u32 v[70:71], s64                        // s[sgprWorkGroup0] = s64 / s62
v_mul_f64 v[68:69], v[68:69], v[70:71]             // s[sgprWorkGroup0] = s64 / s62
v_cvt_u32_f64 v68, v[68:69]                        // s[sgprWorkGroup0] = s64 / s62
v_mul_lo_u32 v69, v68, s62                         // s[sgprWorkGroup0] = s64 / s62
v_sub_u32 v70, s64, v69                            // s[sgprWorkGroup0] = s64 / s62
v_cmpx_ge_u32 exec, v70, s62                       // s[sgprWorkGroup0] = s64 / s62
v_add_u32 v68, v68, 1                              // s[sgprWorkGroup0] = s64 / s62
s_mov_b64 exec, -1                                 // Reset exec
v_mul_lo_u32 v69, v68, s62                         // s[sgprWorkGroup0] = s64 / s62
v_sub_u32 v70, s64, v69                            // s[sgprWorkGroup0] = s64 / s62
v_readfirstlane_b32 s[sgprWorkGroup0], v68         // quotient
v_readfirstlane_b32 s[sgprWorkGroup1], v70         // remainder
s_mul_i32 s[sgprWorkGroup1], s[sgprWorkGroup0], s62 // quotient * non-magic divisor
s_sub_u32 s[sgprWorkGroup1], s64, s[sgprWorkGroup1] // WorkGroup1=remainder
s_mul_i32 s61, s61, s60                            // blockId * WGM
s_add_u32 s[sgprWorkGroup1], s[sgprWorkGroup1], s61 // wg1 += blockId * WGM
label_WGM:

/******************************************/
/* End setupNewTile                       */
/******************************************/
/* Compute shared offsets used by m0 in DTL loads */
v_lshrrev_b32 v1, 0x6, v[vgprSerial]               // Wave Id
s_mov_b32 s78, 16                                  // A: row offset
v_mov_b32 v68, 0                                   // A: one wave per partition
v_mov_b32 v69, v1                                  // A: partition = waveId
v_lshlrev_b32 v68, 0x3, v68                        // A: local row offset
v_mul_lo_u32 v69, s78, v69                         // A: wave row offset
v_add_u32 v2, v68, v69                             // A: row offset
s_mov_b32 s78, 48                                  // B: row offset
v_and_b32 v68, 0x3, v1                             // B: waveId % 4
v_lshrrev_b32 v69, 0x2, v1                         // B: waveId / 4
v_lshlrev_b32 v68, 0x3, v68                        // B: local row offset
v_mul_lo_u32 v69, s78, v69                         // B: wave row offset
v_add_u32 v3, v68, v69                             // B: row offset
v_lshlrev_b32 v2, 0x7, v2                          // Apply wave-specific offset for A
v_lshlrev_b32 v3, 0x7, v3                          // Apply wave-specific offset for B
s_nop 0                                            // Wait for VGPR to be ready
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrA], v2 // Store base LDS offset, will be modified
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrB], v3 // Store base LDS offset, will be modified
s_add_u32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], 0x4000
s_add_u32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], 36864
s_xor_b32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSwapB], s[sgprLocalWriteBaseAddrB], 36864
s_xor_b32 s[sgprSwapB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Compute shared offsets used by m0 in DTL loads */
v_lshrrev_b32 v1, 0x6, v[vgprSerial]               // Wave Id
v_lshlrev_b32 v1, 0xa, v1                          // Apply wave-specific common offset (1024) for A/B
s_nop 0                                            // Wait for VGPR to be ready
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrMXSA], v1 // Store base LDS offset, will be modified
v_readfirstlane_b32 s[sgprLocalWriteBaseAddrMXSB], v1 // Store base LDS offset, will be modified
s_add_u32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], 0x7000
s_add_u32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], 0x8000
s_add_u32 s[sgprSwapMXSA], s[sgprLocalWriteBaseAddrMXSA], 36864
s_xor_b32 s[sgprSwapMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
s_add_u32 s[sgprSwapMXSB], s[sgprLocalWriteBaseAddrMXSB], 36864
s_xor_b32 s[sgprSwapMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]

/* global read addresses: addresses a */
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s81, s[sgprWorkGroup0], 64            // WorkGroup[01] * roundup(MT/1)
s_mul_i32 s80, s[sgprWorkGroup0], 64               // WorkGroup[01] * roundup(MT/1)
s_sub_u32 s78, s[sgprSizeI], s80                   // numToEnd = size - WG*MT
s_min_u32 s78, s78, 64                             // min (numBlkToEnd, roundup(MT/1))
s_sub_u32 s78, s78, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s79, s78, s[sgprStrideA0I]            // numLine * stride
s_mul_i32 s78, s78, s[sgprStrideA0I]               // numLine * stride
s_add_u32 s78, s78, 256                            // + DepthU (one K step)
s_lshl_b32 s[sgprSrdA+2], s78, 0                   // buffer_load limit for A (tile-boundary, avoids 32-bit overflow) (multiple bpe)
s_mul_hi_u32 s81, s80, s[sgprStrideA0I]            // tlu=0, scaled tile-offset by stride
s_mul_i32 s80, s80, s[sgprStrideA0I]               // tlu=0, scaled tile-offset by stride
s_and_b32 s78, s[sgprGSU], 0x8000                  // SCC = (GSUC == 1) ?
s_cbranch_scc1 label_GSUC_A                        // branch if GSUC == 1
s_mul_hi_u32 s79, 256, s[sgprGSUSumIdx]            // gsuOffset = DepthU*GSUSumIdx
s_mul_i32 s78, 256, s[sgprGSUSumIdx]               // gsuOffset = DepthU*GSUSumIdx
s_branch label_GSUC_A_End
label_GSUC_A:
s_lshr_b32 s[sgprLoopCounterL], s[sgprSizesSum], 8 // s[LoopCounterL] = s[sgprSizesSum] / 256
s_and_b32 s[sgprGSUSumIdx+1], s[sgprGSU], 0xfff    // Restore GSU
v_cvt_f32_u32 v1, s[sgprGSUSumIdx+1]               // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_rcp_iflag_f32 v1, v1                             // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_mov_b32 v2, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v1, v2, v1                               // 2^32 / divisor
v_cvt_u32_f32 v1, v1                               // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_mul_lo_u32 v2, v1, s[sgprGSUSumIdx+1]            // refine 2^32 / divisor
v_sub_u32 v2, 0, v2                                // refine 2^32 / divisor
v_mul_hi_u32 v2, v1, v2                            // refine 2^32 / divisor
v_add_u32 v1, v1, v2                               // refine 2^32 / divisor
v_mul_hi_u32 v1, s[sgprLoopCounterL], v1           // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_mul_lo_u32 v2, v1, s[sgprGSUSumIdx+1]            // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_sub_u32 v2, s[sgprLoopCounterL], v2              // s[sgprGSUSumIdx+1] = s[sgprLoopCounterL] % s[sgprGSUSumIdx+1]
v_cmpx_ge_u32 exec, v2, s[sgprGSUSumIdx+1]         // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprGSUSumIdx+1]               // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v2, s[sgprGSUSumIdx+1]         // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprGSUSumIdx+1]               // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_readfirstlane_b32 s[sgprLoopCounterL], v1        // quotient
v_readfirstlane_b32 s[sgprGSUSumIdx+1], v2         // remainder
s_mul_i32 s79, s[sgprLoopCounterL], s[sgprGSUSumIdx] // quotient*GSUSumIdx
s_add_u32 s78, 1, s[sgprLoopCounterL]              // quotient+1
s_add_u32 s79, s79, s[sgprGSUSumIdx+1]             // quotient*GSUSumIdx+remainder
s_mul_i32 s78, s78, s[sgprGSUSumIdx]               // (quotient+1)*GSUSumIdx
s_cmp_lt_u32 s[sgprGSUSumIdx], s[sgprGSUSumIdx+1]  // gsuSumIdx < numIterPerWgRemainder
s_cselect_b32 s78, s78, s79                        // (quotient+1)*GSUSumIdx if needed
s_mul_hi_u32 s79, s78, 256                         // gsuOffset = DepthU*accumulatedNumOfLoopCounterL
s_mul_i32 s78, s78, 256                            // gsuOffset = DepthU*accumulatedNumOfLoopCounterL
label_GSUC_A_End:
s_add_u32 s80, s80, s78                            // accum GsuOffset term to tilestart
s_addc_u32 s81, s81, s79                           // accum GsuOffset term to tilestart
s_and_b32 s84, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s84, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadA
s_mul_i32 s78, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadA_End
s_add_u32 s78, s78, s[sgprAddressA+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s79, s[sgprAddressA+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdA:sgprSrdA+1], s[78:79], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[78:79], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xb0 // Load batchOffsetA from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdA+0], s[sgprSrdA+0], s78        // Add batch offset to A address (low)
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], s79       // Add batch offset to A address (high)
s_sub_u32 s[sgprSrdA+0], s[sgprSrdA+0], 0          // pre-pad to make room for possible pointer shift
s_subb_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // pre-pad to make room for possible pointer shift
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdA+0], s80, s[sgprSrdA+0]        // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdA+1], s81, s[sgprSrdA+1]       // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadA_End
label_StridedBatchedGemmLoadA:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s79, s[sgprStrideAK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s78, s[sgprStrideAK], s[sgprWorkGroup2]  // Stride*WG
s_add_u32 s80, s80, s78                            // accum wg term to tilestart
s_addc_u32 s81, s81, s79                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdA+0], s[sgprAddressA+0], s80    // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdA+1], s[sgprAddressA+1], s81   // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadA_End:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdA+3], Srd127_96                 // Set bits 127_96 in SRD

/* global read addresses: addresses mxsa */
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s81, s[sgprWorkGroup0], 2             // WorkGroup[01] * roundup(MT/32)
s_mul_i32 s80, s[sgprWorkGroup0], 2                // WorkGroup[01] * roundup(MT/32)
s_add_u32 s78, s[sgprSizeI], 31                    // size + 32 - 1
s_lshr_b32 s78, s78, 5                             // roundup(size/32)
s_sub_u32 s78, s78, s80                            // numBlkToEnd = roundUp(size/32) - tileStart_blk
s_min_u32 s78, s78, 2                              // min (numBlkToEnd, roundup(MT/32))
s_sub_u32 s78, s78, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s79, s78, s[sgprStrideMXSA0I]         // numLine * stride
s_mul_i32 s78, s78, s[sgprStrideMXSA0I]            // numLine * stride
s_add_u32 s[sgprSrdMXSA+2], s78, s[sgprStrideMXSA0I] // compact full-panel buffer_load limit
s_mul_hi_u32 s81, s80, s[sgprStrideMXSA0I]         // tlu=0, scaled tile-offset by stride
s_mul_i32 s80, s80, s[sgprStrideMXSA0I]            // tlu=0, scaled tile-offset by stride
s_and_b32 s78, s[sgprGSU], 0x8000                  // SCC = (GSUC == 1) ?
s_cbranch_scc1 label_GSUC_MXSA                     // branch if GSUC == 1
s_mul_hi_u32 s79, 8, s[sgprGSUSumIdx]              // gsuOffset = DepthU*GSUSumIdx
s_mul_i32 s78, 8, s[sgprGSUSumIdx]                 // gsuOffset = DepthU*GSUSumIdx
s_branch label_GSUC_MXSA_End
label_GSUC_MXSA:
s_lshr_b32 s[sgprLoopCounterL], s[sgprSizesSum], 8 // s[LoopCounterL] = s[sgprSizesSum] / 256
s_and_b32 s[sgprGSUSumIdx+1], s[sgprGSU], 0xfff    // Restore GSU
v_cvt_f32_u32 v1, s[sgprGSUSumIdx+1]               // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_rcp_iflag_f32 v1, v1                             // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_mov_b32 v2, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v1, v2, v1                               // 2^32 / divisor
v_cvt_u32_f32 v1, v1                               // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_mul_lo_u32 v2, v1, s[sgprGSUSumIdx+1]            // refine 2^32 / divisor
v_sub_u32 v2, 0, v2                                // refine 2^32 / divisor
v_mul_hi_u32 v2, v1, v2                            // refine 2^32 / divisor
v_add_u32 v1, v1, v2                               // refine 2^32 / divisor
v_mul_hi_u32 v1, s[sgprLoopCounterL], v1           // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_mul_lo_u32 v2, v1, s[sgprGSUSumIdx+1]            // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_sub_u32 v2, s[sgprLoopCounterL], v2              // s[sgprGSUSumIdx+1] = s[sgprLoopCounterL] % s[sgprGSUSumIdx+1]
v_cmpx_ge_u32 exec, v2, s[sgprGSUSumIdx+1]         // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprGSUSumIdx+1]               // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v2, s[sgprGSUSumIdx+1]         // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprGSUSumIdx+1]               // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_readfirstlane_b32 s[sgprLoopCounterL], v1        // quotient
v_readfirstlane_b32 s[sgprGSUSumIdx+1], v2         // remainder
s_mul_i32 s79, s[sgprLoopCounterL], s[sgprGSUSumIdx] // quotient*GSUSumIdx
s_add_u32 s78, 1, s[sgprLoopCounterL]              // quotient+1
s_add_u32 s79, s79, s[sgprGSUSumIdx+1]             // quotient*GSUSumIdx+remainder
s_mul_i32 s78, s78, s[sgprGSUSumIdx]               // (quotient+1)*GSUSumIdx
s_cmp_lt_u32 s[sgprGSUSumIdx], s[sgprGSUSumIdx+1]  // gsuSumIdx < numIterPerWgRemainder
s_cselect_b32 s78, s78, s79                        // (quotient+1)*GSUSumIdx if needed
s_mul_hi_u32 s79, s78, 8                           // gsuOffset = DepthU*accumulatedNumOfLoopCounterL
s_mul_i32 s78, s78, 8                              // gsuOffset = DepthU*accumulatedNumOfLoopCounterL
label_GSUC_MXSA_End:
s_add_u32 s80, s80, s78                            // accum GsuOffset term to tilestart
s_addc_u32 s81, s81, s79                           // accum GsuOffset term to tilestart
s_and_b32 s84, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s84, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadMXSA
s_mul_i32 s78, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadMXSA_End
s_add_u32 s78, s78, s[sgprAddressMXSA+0]           // Offsetting to the location [Lower half of address]
s_addc_u32 s79, s[sgprAddressMXSA+1], 0            // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdMXSA:sgprSrdMXSA+1], s[78:79], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[78:79], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xb8 // Load batchOffsetMXSA from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdMXSA+0], s[sgprSrdMXSA+0], s78  // Add batch offset to MXSA address (low)
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], s79 // Add batch offset to MXSA address (high)
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSA+0], s80, s[sgprSrdMXSA+0]  // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSA+1], s81, s[sgprSrdMXSA+1] // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadMXSA_End
label_StridedBatchedGemmLoadMXSA:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s79, s[sgprStrideMXSAK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s78, s[sgprStrideMXSAK], s[sgprWorkGroup2] // Stride*WG
s_add_u32 s80, s80, s78                            // accum wg term to tilestart
s_addc_u32 s81, s81, s79                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSA+0], s[sgprAddressMXSA+0], s80 // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSA+1], s[sgprAddressMXSA+1], s81 // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadMXSA_End:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdMXSA+3], Srd127_96              // Set bits 127_96 in SRD

/* global read addresses: addresses b */
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s81, s[sgprWorkGroup1], 48            // WorkGroup[01] * roundup(MT/1)
s_mul_i32 s80, s[sgprWorkGroup1], 48               // WorkGroup[01] * roundup(MT/1)
s_sub_u32 s78, s[sgprSizeJ], s80                   // numToEnd = size - WG*MT
s_min_u32 s78, s78, 48                             // min (numBlkToEnd, roundup(MT/1))
s_sub_u32 s78, s78, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s79, s78, s[sgprStrideB1J]            // numLine * stride
s_mul_i32 s78, s78, s[sgprStrideB1J]               // numLine * stride
s_add_u32 s78, s78, 256                            // + DepthU (one K step)
s_lshl_b32 s[sgprSrdB+2], s78, 0                   // buffer_load limit for B (tile-boundary, avoids 32-bit overflow) (multiple bpe)
s_mul_hi_u32 s81, s80, s[sgprStrideB1J]            // tlu=0, scaled tile-offset by stride
s_mul_i32 s80, s80, s[sgprStrideB1J]               // tlu=0, scaled tile-offset by stride
s_and_b32 s78, s[sgprGSU], 0x8000                  // SCC = (GSUC == 1) ?
s_cbranch_scc1 label_GSUC_B                        // branch if GSUC == 1
s_mul_hi_u32 s79, 256, s[sgprGSUSumIdx]            // gsuOffset = DepthU*GSUSumIdx
s_mul_i32 s78, 256, s[sgprGSUSumIdx]               // gsuOffset = DepthU*GSUSumIdx
s_branch label_GSUC_B_End
label_GSUC_B:
s_lshr_b32 s[sgprLoopCounterL], s[sgprSizesSum], 8 // s[LoopCounterL] = s[sgprSizesSum] / 256
s_and_b32 s[sgprGSUSumIdx+1], s[sgprGSU], 0xfff    // Restore GSU
v_cvt_f32_u32 v1, s[sgprGSUSumIdx+1]               // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_rcp_iflag_f32 v1, v1                             // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_mov_b32 v2, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v1, v2, v1                               // 2^32 / divisor
v_cvt_u32_f32 v1, v1                               // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_mul_lo_u32 v2, v1, s[sgprGSUSumIdx+1]            // refine 2^32 / divisor
v_sub_u32 v2, 0, v2                                // refine 2^32 / divisor
v_mul_hi_u32 v2, v1, v2                            // refine 2^32 / divisor
v_add_u32 v1, v1, v2                               // refine 2^32 / divisor
v_mul_hi_u32 v1, s[sgprLoopCounterL], v1           // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_mul_lo_u32 v2, v1, s[sgprGSUSumIdx+1]            // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_sub_u32 v2, s[sgprLoopCounterL], v2              // s[sgprGSUSumIdx+1] = s[sgprLoopCounterL] % s[sgprGSUSumIdx+1]
v_cmpx_ge_u32 exec, v2, s[sgprGSUSumIdx+1]         // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprGSUSumIdx+1]               // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v2, s[sgprGSUSumIdx+1]         // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprGSUSumIdx+1]               // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_readfirstlane_b32 s[sgprLoopCounterL], v1        // quotient
v_readfirstlane_b32 s[sgprGSUSumIdx+1], v2         // remainder
s_mul_i32 s79, s[sgprLoopCounterL], s[sgprGSUSumIdx] // quotient*GSUSumIdx
s_add_u32 s78, 1, s[sgprLoopCounterL]              // quotient+1
s_add_u32 s79, s79, s[sgprGSUSumIdx+1]             // quotient*GSUSumIdx+remainder
s_mul_i32 s78, s78, s[sgprGSUSumIdx]               // (quotient+1)*GSUSumIdx
s_cmp_lt_u32 s[sgprGSUSumIdx], s[sgprGSUSumIdx+1]  // gsuSumIdx < numIterPerWgRemainder
s_cselect_b32 s78, s78, s79                        // (quotient+1)*GSUSumIdx if needed
s_mul_hi_u32 s79, s78, 256                         // gsuOffset = DepthU*accumulatedNumOfLoopCounterL
s_mul_i32 s78, s78, 256                            // gsuOffset = DepthU*accumulatedNumOfLoopCounterL
label_GSUC_B_End:
s_add_u32 s80, s80, s78                            // accum GsuOffset term to tilestart
s_addc_u32 s81, s81, s79                           // accum GsuOffset term to tilestart
s_and_b32 s84, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s84, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadB
s_mul_i32 s78, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadB_End
s_add_u32 s78, s78, s[sgprAddressB+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s79, s[sgprAddressB+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdB:sgprSrdB+1], s[78:79], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[78:79], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xb8 // Load batchOffsetB from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdB+0], s[sgprSrdB+0], s78        // Add batch offset to B address (low)
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], s79       // Add batch offset to B address (high)
s_sub_u32 s[sgprSrdB+0], s[sgprSrdB+0], 0          // pre-pad to make room for possible pointer shift
s_subb_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // pre-pad to make room for possible pointer shift
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdB+0], s80, s[sgprSrdB+0]        // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdB+1], s81, s[sgprSrdB+1]       // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadB_End
label_StridedBatchedGemmLoadB:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s79, s[sgprStrideBK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s78, s[sgprStrideBK], s[sgprWorkGroup2]  // Stride*WG
s_add_u32 s80, s80, s78                            // accum wg term to tilestart
s_addc_u32 s81, s81, s79                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdB+0], s[sgprAddressB+0], s80    // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdB+1], s[sgprAddressB+1], s81   // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadB_End:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdB+3], Srd127_96                 // Set bits 127_96 in SRD

/* global read addresses: addresses mxsb */
/* max read offset = size[n] * stride[n-1] */
s_mul_hi_u32 s81, s[sgprWorkGroup1], 48            // WorkGroup[01] * MT
s_mul_i32 s80, s[sgprWorkGroup1], 48               // WorkGroup[01] * MT
s_lshr_b32 s80, s80, 5                             // floor(WG*MT / 32) -> swizzle-group units
s_add_u32 s78, s[sgprSizeJ], 31                    // size + 32 - 1
s_lshr_b32 s78, s78, 5                             // roundup(size/32)
s_sub_u32 s78, s78, s80                            // numBlkToEnd = roundUp(size/32) - tileStart_blk
s_min_u32 s78, s78, 2                              // min (numBlkToEnd, roundup(MT/32))
s_sub_u32 s78, s78, 1                              // numLine = min - 1 (0-based index)
s_mul_hi_u32 s79, s78, s[sgprStrideMXSB1J]         // numLine * stride
s_mul_i32 s78, s78, s[sgprStrideMXSB1J]            // numLine * stride
s_add_u32 s[sgprSrdMXSB+2], s78, 256               // buffer_load limit for MXSB
s_mul_hi_u32 s81, s80, s[sgprStrideMXSB1J]         // tlu=0, scaled tile-offset by stride
s_mul_i32 s80, s80, s[sgprStrideMXSB1J]            // tlu=0, scaled tile-offset by stride
s_and_b32 s[sgprScaleStartParityMXSB], s[sgprWorkGroup1], 1 // MXSB: workgroup starts in the 2nd half of a swizzle group? (LR parity)
s_and_b32 s78, s[sgprGSU], 0x8000                  // SCC = (GSUC == 1) ?
s_cbranch_scc1 label_GSUC_MXSB                     // branch if GSUC == 1
s_mul_hi_u32 s79, 8, s[sgprGSUSumIdx]              // gsuOffset = DepthU*GSUSumIdx
s_mul_i32 s78, 8, s[sgprGSUSumIdx]                 // gsuOffset = DepthU*GSUSumIdx
s_branch label_GSUC_MXSB_End
label_GSUC_MXSB:
s_lshr_b32 s[sgprLoopCounterL], s[sgprSizesSum], 8 // s[LoopCounterL] = s[sgprSizesSum] / 256
s_and_b32 s[sgprGSUSumIdx+1], s[sgprGSU], 0xfff    // Restore GSU
v_cvt_f32_u32 v1, s[sgprGSUSumIdx+1]               // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_rcp_iflag_f32 v1, v1                             // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_mov_b32 v2, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v1, v2, v1                               // 2^32 / divisor
v_cvt_u32_f32 v1, v1                               // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_mul_lo_u32 v2, v1, s[sgprGSUSumIdx+1]            // refine 2^32 / divisor
v_sub_u32 v2, 0, v2                                // refine 2^32 / divisor
v_mul_hi_u32 v2, v1, v2                            // refine 2^32 / divisor
v_add_u32 v1, v1, v2                               // refine 2^32 / divisor
v_mul_hi_u32 v1, s[sgprLoopCounterL], v1           // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_mul_lo_u32 v2, v1, s[sgprGSUSumIdx+1]            // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_sub_u32 v2, s[sgprLoopCounterL], v2              // s[sgprGSUSumIdx+1] = s[sgprLoopCounterL] % s[sgprGSUSumIdx+1]
v_cmpx_ge_u32 exec, v2, s[sgprGSUSumIdx+1]         // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprGSUSumIdx+1]               // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v2, s[sgprGSUSumIdx+1]         // remainder >= divisor?
v_add_u32 v1, 1, v1                                // quotient + 1
v_sub_u32 v2, v2, s[sgprGSUSumIdx+1]               // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_readfirstlane_b32 s[sgprLoopCounterL], v1        // quotient
v_readfirstlane_b32 s[sgprGSUSumIdx+1], v2         // remainder
s_mul_i32 s79, s[sgprLoopCounterL], s[sgprGSUSumIdx] // quotient*GSUSumIdx
s_add_u32 s78, 1, s[sgprLoopCounterL]              // quotient+1
s_add_u32 s79, s79, s[sgprGSUSumIdx+1]             // quotient*GSUSumIdx+remainder
s_mul_i32 s78, s78, s[sgprGSUSumIdx]               // (quotient+1)*GSUSumIdx
s_cmp_lt_u32 s[sgprGSUSumIdx], s[sgprGSUSumIdx+1]  // gsuSumIdx < numIterPerWgRemainder
s_cselect_b32 s78, s78, s79                        // (quotient+1)*GSUSumIdx if needed
s_mul_hi_u32 s79, s78, 8                           // gsuOffset = DepthU*accumulatedNumOfLoopCounterL
s_mul_i32 s78, s78, 8                              // gsuOffset = DepthU*accumulatedNumOfLoopCounterL
label_GSUC_MXSB_End:
s_add_u32 s80, s80, s78                            // accum GsuOffset term to tilestart
s_addc_u32 s81, s81, s79                           // accum GsuOffset term to tilestart
s_and_b32 s84, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s84, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_StridedBatchedGemmLoadMXSB
s_mul_i32 s78, 8, s[sgprWorkGroup2]                // Compute Offset into Pointer Array
s_cmp_eq_u32 s[sgprSizesSum], 0x0                  // Don't dereference Pointer array if SizesSum == 0
s_cbranch_scc1 label_StridedBatchedGemmLoadMXSB_End
s_add_u32 s78, s78, s[sgprAddressMXSB+0]           // Offsetting to the location [Lower half of address]
s_addc_u32 s79, s[sgprAddressMXSB+1], 0            // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[sgprSrdMXSB:sgprSrdMXSB+1], s[78:79], 0 // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for pointer-array SRD load before reusing base SGPR
s_load_dwordx2 s[78:79], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xb8 // Load batchOffsetMXSB from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdMXSB+0], s[sgprSrdMXSB+0], s78  // Add batch offset to MXSB address (low)
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], s79 // Add batch offset to MXSB address (high)
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSB+0], s80, s[sgprSrdMXSB+0]  // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSB+1], s81, s[sgprSrdMXSB+1] // SRD base = Address+ tileStart1
s_branch label_StridedBatchedGemmLoadMXSB_End
label_StridedBatchedGemmLoadMXSB:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s79, s[sgprStrideMXSBK], s[sgprWorkGroup2] // Stride*WG
s_mul_i32 s78, s[sgprStrideMXSBK], s[sgprWorkGroup2] // Stride*WG
s_add_u32 s80, s80, s78                            // accum wg term to tilestart
s_addc_u32 s81, s81, s79                           // accum wg term to tilestart
                                                   // tileStart (bpe is 1, do nothing)
s_add_u32 s[sgprSrdMXSB+0], s[sgprAddressMXSB+0], s80 // SRD base = Address+ tileStart0
s_addc_u32 s[sgprSrdMXSB+1], s[sgprAddressMXSB+1], s81 // SRD base = Address+ tileStart1
label_StridedBatchedGemmLoadMXSB_End:  /// End Computing the Batch Matrix's base address for Strided Batched
s_mov_b32 s[sgprSrdMXSB+3], Srd127_96              // Set bits 127_96 in SRD
/* TileInfo(tc=A, geometry=ABTilePair, mmaTileShape=[16, 128], localMMATileGrid=[1, 2], localSubtileGrid=[1, 2]) */
/* TileInfo(tc=B, geometry=ABTilePair, mmaTileShape=[16, 128], localMMATileGrid=[3, 2], localSubtileGrid=[3, 2]) */
/* TileInfo(tc=MXSA, geometry=MXScaleTilePair, mmaTileShape=[16, 4], localMMATileGrid=[1, 2], localSubtileGrid=[1, 1]) */
/* TileInfo(tc=MXSB, geometry=MXScaleTilePair, mmaTileShape=[16, 4], localMMATileGrid=[3, 2], localSubtileGrid=[1, 1]) */
/* TileInfo(tc=D, geometry=CDTile_1x1, mmaTileShape=[16, 16], localMMATileGrid=[1, 3], localSubtileGrid=[1.0, 3.0]) */
// Allocating v[1, 2] for A GR
// Allocating v[3, 69] for A LR
// Allocating v[68, 70] for A LR Swap
// Allocating v[71] for B GR
// Allocating v[72, 74] for B LR
// Allocating v[73, 75] for B LR Swap
// Allocating v[76] for MXSA GR
// Allocating v[78] for MXSA LR
// Allocating v[79] for MXSA LR Swap
// Allocating v[80] for MXSB GR
// Allocating v[82] for MXSB LR
// Allocating v[83] for MXSB LR Swap
/* GR Offset Calculation for Subtile Based Tiling */
v_lshrrev_b32 v89, 0x6, v[vgprSerial]              // Wave Id
v_and_b32 v90, v[vgprSerial], 63
v_and_b32 v84, v[vgprSerial], 7                    // get col_id in wave for 16B load
v_lshrrev_b32 v86, 0x3, v90                        // row id within wave
/* Swizzling */
v_lshrrev_b32 v91, 0x3, v90                        // row id within wave
v_lshrrev_b32 v91, 0x1, v91                        // lds row id
v_and_b32 v92, v91, 0x1                            // swap_bit = ldsRowId & 1
v_lshlrev_b32 v92, 0x2, v92                        // swap_bit * 4
v_xor_b32 v84, v84, v92                            // FP8 step1: block-swap colIdA
v_mov_b32 v85, v84                                 // colIdB = colIdA
v_and_b32 v92, v89, 0x1                            // wave_half = waveId & 1
v_lshlrev_b32 v92, 0x1, v92                        // rotation = wave_half * 2
v_and_b32 v93, v85, 0x4                            // FP8 step2: block_bit = colId & 4
v_and_b32 v85, v85, 0x3                            // K_group = colId & 3
v_add_u32 v85, v85, v92                            // K_group + rotation
v_and_b32 v85, v85, 0x3                            // (K_group+rotation) % 4
v_add_u32 v85, v85, v93                            // K_group_rot + block_bit
s_mov_b32 s79, 16                                  // A: row offset
v_mov_b32 v91, 0                                   // A: one wave per partition
v_mov_b32 v92, v89                                 // A: partition = waveId
v_lshlrev_b32 v91, 0x3, v91                        // A: local row offset
v_mul_lo_u32 v92, s79, v92                         // A: wave row offset
v_add_u32 v87, v91, v92                            // A: row offset
s_mov_b32 s79, 48                                  // B: row offset
v_and_b32 v91, 0x3, v89                            // B: waveId % 4
v_lshrrev_b32 v92, 0x2, v89                        // B: waveId / 4
v_lshlrev_b32 v91, 0x3, v91                        // B: local row offset
v_mul_lo_u32 v92, s79, v92                         // B: wave row offset
v_add_u32 v88, v91, v92                            // B: row offset
v_add_u32 v87, v86, v87                            // A: row offset
v_lshlrev_b32 v92, 0x4, v84                        // scale col_id by load_width
v_and_b32 v91, 15, v87
v_lshlrev_b32 v91, 4, v91
v_lshrrev_b32 v93, 4, v87
v_mul_lo_u32 v93, s[sgprStrideA0I], v93
v_lshlrev_b32 v93, 4, v93
v_add_u32 v91, v91, v93
v_lshlrev_b32 v92, 8, v84
v_add_u32 v1, v92, v91                             // A: GR row_offset
v_add_u32 v87, 8, v87                              // A: advance row for GR offset 1
v_and_b32 v92, v84, 0x4                            // A: block_bit = colId & 4
v_and_b32 v91, v84, 0x3                            // A: K_group = colId & 3
v_add_u32 v91, v91, 0x2                            // A: K_group + 2
v_and_b32 v91, v91, 0x3                            // A: (K_group+2) % 4
v_add_u32 v91, v91, v92                            // A: K_group_rot + block_bit
v_lshlrev_b32 v93, 0x4, v91                        // scale col_id by load_width
v_and_b32 v92, 15, v87
v_lshlrev_b32 v92, 4, v92
v_lshrrev_b32 v94, 4, v87
v_mul_lo_u32 v94, s[sgprStrideA0I], v94
v_lshlrev_b32 v94, 4, v94
v_add_u32 v92, v92, v94
v_lshlrev_b32 v93, 8, v91
v_add_u32 v2, v93, v92                             // A: GR row_offset
v_add_u32 v88, v86, v88                            // B: row offset
v_lshlrev_b32 v92, 0x4, v85                        // scale col_id by load_width
v_mul_lo_u32 v91, s[sgprStrideB1J], v88            // B: rowId * stride
v_lshlrev_b32 v91, 0x3, v91                        // B: rowId*stride*bpe
v_lshrrev_b32 v91, 0x3, v91                        // to bytes
v_add_u32 v71, v92, v91                            // B: GR row_offset
s_mul_i32 s78, 0x10, s[sgprStrideB1J]              // B: 32 rows offset, stride 32, 1
/* LR Offset Calculation for Subtile Based Tiling */
v_and_b32 v84, v[vgprSerial], 15                   // lane16 = laneId % 16
v_and_b32 v85, v[vgprSerial], 63                   // laneId
v_lshrrev_b32 v85, 0x4, v85                        // lane16Group = laneId // 16
v_lshrrev_b32 v86, 0x3, v84                        // lane16 >> 3 (1 if M-row >= 8)
v_lshlrev_b32 v86, 0x1, v86                        // rotation = 2 * (lane16 >> 3)
v_add_u32 v88, v85, v86                            // lane16Group + rotation
v_and_b32 v88, v88, 0x3                            // finalColId = (lane16Group + rotation) % 4
v_lshrrev_b32 v86, 0x1, v84                        // lane16 >> 1
v_and_b32 v86, v86, 0x1                            // swap_bit
v_lshlrev_b32 v86, 0x2, v86                        // swap_val = swap_bit * 4
v_add_u32 v88, v88, v86                            // colOffset_0 = finalColId + swap_val
v_xor_b32 v89, v88, 0x4                            // colOffset_1 = colOffset_0 ^ 4
v_lshlrev_b32 v87, 0x7, v84                        // rowOffset = lane16 * 128
v_lshlrev_b32 v3, 0x4, v88                         // A: col0 * 16
v_add_u32 v3, v3, v87                              // A: offset[0]
v_lshlrev_b32 v69, 0x4, v89                        // A: col1 * 16
v_add_u32 v69, v69, v87                            // A: offset[1]
v_lshlrev_b32 v72, 0x4, v88                        // B: col0 * 16
v_add_u32 v72, v72, v87                            // B: offset[0]
v_lshlrev_b32 v74, 0x4, v89                        // B: col1 * 16
v_add_u32 v74, v74, v87                            // B: offset[1]
v_lshrrev_b32 v84, 0x6, v[vgprSerial]              // waveId
s_mov_b32 s79, 0x800                               // A: interleave stride
v_mul_lo_u32 v84, s79, v84
v_add_u32 v3, v3, v84                              // A: wave partition LR offset
v_add_u32 v69, v69, v84                            // A: wave partition LR offset
s_mov_b32 s79, 16384                               // ldsStartOffsetB
v_add_u32 v72, s79, v72                            // B matrix offset in LDS
v_add_u32 v74, s79, v74                            // B matrix offset in LDS
s_mov_b32 s79, 36864                               // Store Total Lds Size for one buffer
v_add_u32 v68, v3, s79
v_xor_b32 v68, v3, v68
v_add_u32 v70, v69, s79
v_xor_b32 v70, v69, v70
v_add_u32 v73, v72, s79
v_xor_b32 v73, v72, v73
v_add_u32 v75, v74, s79
v_xor_b32 v75, v74, v75
// Computing GR Offset for MXSA
v_and_b32 v76, 0x1, v[vgprSerial]                  // MXSA compact: group = serial % 2
s_mov_b32 s79, s[sgprScaleGroupSpanMXSA]           // compact group row bytes
v_mul_lo_u32 v76, s79, v76                         // MXSA compact: group * row bytes
// Computing GR Offset for MXSB
v_lshrrev_b32 v84, 0x4, v[vgprSerial]              // MXSB: groupId = serial / 16, threadId = serial % 16
v_and_b32 v80, 0xf, v[vgprSerial]                  // MXSB: groupId = serial / 16, threadId = serial % 16
s_lshl_b32 s79, s[sgprScaleGroupSpanMXSB], 0       // *= bpe (1)
v_mul_lo_u32 v84, s79, v84                         // Apply scaleMXSB stride to each group
v_lshlrev_b32 v80, 0x4, v80                        // Scale by load width for each thread in group
v_add_u32 v80, v80, v84                            // Final offset calc
/* LR Offset Calculation for Scale Tensors */
v_lshrrev_b32 v84, 0x6, v[vgprSerial]              // scale: waveId
v_and_b32 v85, 3, v84                              // scaleMXSA: waveId % 2
s_mov_b32 s79, 1                                   // scaleMXSA: MMA tiles per wave
v_mul_lo_u32 v85, s79, v85                         // scaleMXSA: wave's first tile in the macrotile
v_and_b32 v77, 1, v85                              // scaleMXSA: wave starts in the 2nd half of a swizzle group?
v_lshrrev_b32 v85, 0x1, v85                        // scaleMXSA: wave's first swizzle group
s_mov_b32 s79, 256                                 // scaleMXSA: LDS bytes per swizzle group
v_mul_lo_u32 v78, s79, v85                         // scaleMXSA: partition offset
v_lshrrev_b32 v85, 2, v84                          // scaleMXSB: waveId / numWavesM
s_mov_b32 s79, 512                                 // scaleMXSB: scale region
v_mul_lo_u32 v82, s79, v85                         // scaleMXSB: partition offset
v_and_b32 v84, v[vgprSerial], 63                   // scale: laneId
v_lshrrev_b32 v85, 0x4, v84                        // scaleA compact: k_lo = laneId / 16
v_add_u32 v78, v85, v78                            // scaleA compact: lrOffset += k_lo
v_lshlrev_b32 v84, 0x2, v84                        // scale: laneId * 4
v_add_u32 v82, v84, v82                            // scaleB: lrOffset = laneId * 4
s_mov_b32 s79, 0x7000                              // scale: LDS offset for A scale
v_add_u32 v78, v78, s79                            // scaleA: +=LDS offset
s_mov_b32 s79, 0x8000                              // scale: LDS offset for B scale
v_add_u32 v82, v82, s79                            // scaleB: +=LDS offset
s_mov_b32 s79, 36864                               // scale: total LDS size for swap
v_mov_b32 v79, 0x3010301                           // scaleMXSA: selector delta for a start mid-group
v_mul_lo_u32 v77, v79, v77                         // scaleMXSA: p * delta
v_mov_b32 v79, 0x3020100                           // scaleMXSA: identity byte selector
v_add_u32 v77, v77, v79                            // scaleMXSA: v_perm selector
v_mov_b32 v79, 0x9000                              // scaleMXSA: total LDS size for swap
v_add_u32 v79, v78, v79                            // scaleMXSA: LR swap
v_xor_b32 v79, v78, v79                            // scaleMXSA: LR swap
v_mov_b32 v81, s[sgprScaleStartParityMXSB]         // scaleMXSB: p (workgroup starts mid-group)
v_mov_b32 v83, 0x3010301                           // scaleMXSB: selector delta for a start mid-group
v_mul_lo_u32 v81, v83, v81                         // scaleMXSB: p * delta
v_mov_b32 v83, 0x3020100                           // scaleMXSB: identity byte selector
v_add_u32 v81, v81, v83                            // scaleMXSB: v_perm selector
v_mov_b32 v83, 0x9000                              // scaleMXSB: total LDS size for swap
v_add_u32 v83, v82, v83                            // scaleMXSB: LR swap
v_xor_b32 v83, v82, v83                            // scaleMXSB: LR swap
label_MxoptN512SetupReady:
s_lshr_b32 s[sgprLoopCounterL], s[sgprSizesSum+0], 8 // s[sgprLoopCounterL] = s[sgprSizesSum+0] / 256
s_and_b32 s80, s[sgprGSU], 0xfff                   // Restore GSU
s_cmp_eq_u32 s80, 1                                // GSU == 1 ?
s_cbranch_scc1 label_GSU_1                         // branch if GSU == 1
s_and_b32 s[sgprGSUSumIdx+1], s[sgprGSU], 0xfff    // Restore GSU
v_cvt_f32_u32 v84, s[sgprGSUSumIdx+1]              // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_rcp_iflag_f32 v84, v84                           // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_mov_b32 v85, 0x4f7ffffe                          // 2^32 - 512
v_mul_f32 v84, v85, v84                            // 2^32 / divisor
v_cvt_u32_f32 v84, v84                             // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_mul_lo_u32 v85, v84, s[sgprGSUSumIdx+1]          // refine 2^32 / divisor
v_sub_u32 v85, 0, v85                              // refine 2^32 / divisor
v_mul_hi_u32 v85, v84, v85                         // refine 2^32 / divisor
v_add_u32 v84, v84, v85                            // refine 2^32 / divisor
v_mul_hi_u32 v84, s[sgprLoopCounterL], v84         // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_mul_lo_u32 v85, v84, s[sgprGSUSumIdx+1]          // s[sgprLoopCounterL] = s[sgprLoopCounterL] / s[sgprGSUSumIdx+1]
v_sub_u32 v85, s[sgprLoopCounterL], v85            // s[sgprGSUSumIdx+1] = s[sgprLoopCounterL] % s[sgprGSUSumIdx+1]
v_cmpx_ge_u32 exec, v85, s[sgprGSUSumIdx+1]        // remainder >= divisor?
v_add_u32 v84, 1, v84                              // quotient + 1
v_sub_u32 v85, v85, s[sgprGSUSumIdx+1]             // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v85, s[sgprGSUSumIdx+1]        // remainder >= divisor?
v_add_u32 v84, 1, v84                              // quotient + 1
v_sub_u32 v85, v85, s[sgprGSUSumIdx+1]             // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_readfirstlane_b32 s[sgprLoopCounterL], v84       // quotient
v_readfirstlane_b32 s[sgprGSUSumIdx+1], v85        // remainder
s_add_u32 s80, 1, s[sgprLoopCounterL]              // tmp<-numIterMyWg+1
s_cmp_lt_u32 s[sgprGSUSumIdx], s[sgprGSUSumIdx+1]  // gsuSumIdx < numIterPerWgRemainder
s_cmov_b32 s[sgprLoopCounterL], s80                // numIterMyWg++ if needed
label_GSU_1:
s_mov_b32 s[sgprOrigLoopCounter], s[sgprLoopCounterL] // copy loop counter
// Agprs used for D mma tile 0: [0, 1, 2, 3]
// Agprs used for D mma tile 1: [4, 5, 6, 7]
// Agprs used for D mma tile 2: [8, 9, 10, 11]
s_cmp_eq_u32 s[sgprSizeI], 1152
s_cbranch_scc0 label_MxoptN512Native
s_cmp_eq_u32 s[sgprSizeJ], 512
s_cbranch_scc0 label_MxoptN512Native
s_cmp_eq_u32 s[sgprSizeL], 5120
s_cbranch_scc0 label_MxoptN512Native
s_cmp_eq_u32 s[sgprLoopCounterL], 20
s_cbranch_scc0 label_MxoptN512Native
s_cmp_eq_u32 s[sgprMxoptN512Early], 1
s_cbranch_scc0 label_MxoptN512Native
v_and_b32 v160, 15, v[vgprSerial]
v_lshlrev_b32 v160, 4, v160
v_and_b32 v161, 63, v[vgprSerial]
v_lshrrev_b32 v161, 4, v161
v_lshlrev_b32 v161, 8, v161
v_add_u32 v160, v160, v161
v_lshrrev_b32 v161, 6, v[vgprSerial]
v_mul_u32_u24 v161, 81920, v161
v_add_u32 v160, v160, v161
v_lshrrev_b32 v220, 7, v[vgprSerial]
v_mul_u32_u24 v220, 160, v220
v_add_u32 v220, 135168, v220
v_and_b32 v221, 63, v[vgprSerial]
v_lshrrev_b32 v221, 4, v221
v_lshlrev_b32 v221, 3, v221
v_readfirstlane_b32 s82, v[vgprSerial]
s_lshl_b32 s82, s82, 4
v_and_b32 v231, 15, v[vgprSerial]
v_and_b32 v232, 63, v[vgprSerial]
v_lshrrev_b32 v232, 4, v232
v_add_u32 v227, 0, v232
v_xor_b32 v227, v227, v231
v_lshlrev_b32 v227, 4, v227
v_lshl_add_u32 v227, v231, 8, v227
v_add_u32 v228, 4, v232
v_xor_b32 v228, v228, v231
v_lshlrev_b32 v228, 4, v228
v_lshl_add_u32 v228, v231, 8, v228
v_add_u32 v229, 8, v232
v_xor_b32 v229, v229, v231
v_lshlrev_b32 v229, 4, v229
v_lshl_add_u32 v229, v231, 8, v229
v_add_u32 v230, 12, v232
v_xor_b32 v230, v230, v231
v_lshlrev_b32 v230, 4, v230
v_lshl_add_u32 v230, v231, 8, v230
v_lshrrev_b32 v226, 6, v[vgprSerial]
v_lshl_add_u32 v232, v226, 2, v232
v_xor_b32 v226, v231, v232
v_lshlrev_b32 v226, 4, v226
v_mul_lo_u32 v232, s[sgprStrideB1J], v232
v_add_u32 v226, v232, v226
v_mul_lo_u32 v232, 16, s[sgprStrideB1J]
v_add_u32 v233, v232, v226
v_add_u32 v234, v232, v233
/* Init D vgprTiles to zero */
v_accvgpr_write acc0, 0                            // initD zero-src v0
v_accvgpr_write acc1, 0                            // initD zero-src v1
v_accvgpr_write acc2, 0                            // initD zero-src v2
v_accvgpr_write acc3, 0                            // initD zero-src v3
v_accvgpr_write acc4, 0                            // initD zero-src v4
v_accvgpr_write acc5, 0                            // initD zero-src v5
v_accvgpr_write acc6, 0                            // initD zero-src v6
v_accvgpr_write acc7, 0                            // initD zero-src v7
v_accvgpr_write acc8, 0                            // initD zero-src v8
v_accvgpr_write acc9, 0                            // initD zero-src v9
v_accvgpr_write acc10, 0                           // initD zero-src v10
v_accvgpr_write acc11, 0                           // initD zero-src v11
v_accvgpr_write acc0, 0                            // initD
v_accvgpr_write acc1, 0                            // initD
v_accvgpr_write acc2, 0                            // initD
v_accvgpr_write acc3, 0                            // initD
v_accvgpr_write acc4, 0                            // initD
v_accvgpr_write acc5, 0                            // initD
v_accvgpr_write acc6, 0                            // initD
v_accvgpr_write acc7, 0                            // initD
v_accvgpr_write acc8, 0                            // initD
v_accvgpr_write acc9, 0                            // initD
v_accvgpr_write acc10, 0                           // initD
v_accvgpr_write acc11, 0                           // initD
s_mov_b32 s[sgprSrdA+2], 327680
v_lshlrev_b32 v162, 4, v[vgprSerial]
s_mov_b32 s84, s[sgprSrdMXSA]
s_mov_b32 s85, s[sgprSrdMXSA+1]
s_mov_b32 s89, 10240
s_mov_b32 s89, 320
s_mul_i32 s88, s[sgprWorkGroup0], 320
s_add_u32 s84, s[sgprAddressMXSA], s88
s_addc_u32 s85, s[sgprAddressMXSA+1], 0
s_mov_b32 s86, s89
s_mov_b32 s87, Srd127_96
v_readfirstlane_b32 s89, v[vgprSerial]
s_lshl_b32 s89, s89, 4
s_add_u32 m0, s89, 135168
s_nop 0                                            // gfx950 pilot M0 issue spacing
s_mov_b32 s88, 0
s_nop 0                                            // gfx950 pilot dependency issue spacing
buffer_load_dwordx4 v162, s[84:87], s88 offen offset:0 lds
s_mov_b32 s84, s[sgprSrdMXSB]
s_mov_b32 s85, s[sgprSrdMXSB+1]
s_mov_b32 s89, 10240
s_cmp_eq_u32 s[sgprWorkGroup1], 10
s_cselect_b32 s89, 5120, s89
s_mov_b32 s86, s89
s_mov_b32 s87, Srd127_96
v_readfirstlane_b32 s89, v[vgprSerial]
s_lshl_b32 s89, s89, 4
s_add_u32 m0, s89, 147456
s_nop 0                                            // gfx950 pilot M0 issue spacing
s_mov_b32 s88, 0
s_nop 0                                            // gfx950 pilot dependency issue spacing
buffer_load_dwordx4 v162, s[84:87], s88 offen offset:0 lds
s_add_u32 m0, s89, 151552
s_nop 0                                            // gfx950 pilot M0 issue spacing
s_mov_b32 s88, 4096
buffer_load_dwordx4 v162, s[84:87], s88 offen offset:0 lds
s_add_u32 m0, s89, 155648
s_nop 0                                            // gfx950 pilot M0 issue spacing
s_mov_b32 s88, 8192
buffer_load_dwordx4 v162, s[84:87], s88 offen offset:0 lds
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], 4096
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], 4096
buffer_load_dwordx4 v[36:39], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0
buffer_load_dwordx4 v[40:43], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:1024
buffer_load_dwordx4 v[44:47], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:2048
buffer_load_dwordx4 v[48:51], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:3072
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], 4096
s_add_u32 m0, s82, 0
s_nop 0
buffer_load_dwordx4 v226, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 4096
s_nop 0
buffer_load_dwordx4 v233, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 8192
s_nop 0
buffer_load_dwordx4 v234, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
s_add_u32 m0, s82, 12288
s_nop 0
buffer_load_dwordx4 v226, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 16384
s_nop 0
buffer_load_dwordx4 v233, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 20480
s_nop 0
buffer_load_dwordx4 v234, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
s_add_u32 m0, s82, 24576
s_nop 0
buffer_load_dwordx4 v226, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 28672
s_nop 0
buffer_load_dwordx4 v233, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 32768
s_nop 0
buffer_load_dwordx4 v234, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
s_add_u32 m0, s82, 36864
s_nop 0
buffer_load_dwordx4 v226, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 40960
s_nop 0
buffer_load_dwordx4 v233, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 45056
s_nop 0
buffer_load_dwordx4 v234, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
s_add_u32 m0, s82, 49152
s_nop 0
buffer_load_dwordx4 v226, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 53248
s_nop 0
buffer_load_dwordx4 v233, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 57344
s_nop 0
buffer_load_dwordx4 v234, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
s_add_u32 m0, s82, 61440
s_nop 0
buffer_load_dwordx4 v226, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 65536
s_nop 0
buffer_load_dwordx4 v233, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 69632
s_nop 0
buffer_load_dwordx4 v234, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
s_add_u32 m0, s82, 73728
s_nop 0
buffer_load_dwordx4 v226, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 77824
s_nop 0
buffer_load_dwordx4 v233, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 81920
s_nop 0
buffer_load_dwordx4 v234, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
s_add_u32 m0, s82, 86016
s_nop 0
buffer_load_dwordx4 v226, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 90112
s_nop 0
buffer_load_dwordx4 v233, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 94208
s_nop 0
buffer_load_dwordx4 v234, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
s_add_u32 m0, s82, 98304
s_nop 0
buffer_load_dwordx4 v226, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 102400
s_nop 0
buffer_load_dwordx4 v233, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 106496
s_nop 0
buffer_load_dwordx4 v234, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
s_add_u32 m0, s82, 110592
s_nop 0
buffer_load_dwordx4 v226, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 114688
s_nop 0
buffer_load_dwordx4 v233, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 118784
s_nop 0
buffer_load_dwordx4 v234, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
s_add_u32 m0, s82, 122880
s_nop 0
buffer_load_dwordx4 v226, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 126976
s_nop 0
buffer_load_dwordx4 v233, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 131072
s_nop 0
buffer_load_dwordx4 v234, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
s_waitcnt vmcnt(30)
s_barrier                                          // n512 current ring stage published
ds_read_b32 v222, v220 offset:0
ds_read_b32 v223, v220 offset:4
v_add_u32 v159, 114688, v82
ds_read_b32 v152, v159 offset:0
ds_read_b32 v153, v159 offset:5120
v_add_u32 v231, 0, v227
ds_read_b128 v[100:103], v231 offset:0
ds_read_b128 v[108:111], v231 offset:4096
ds_read_b128 v[116:119], v231 offset:8192
v_add_u32 v231, 0, v228
ds_read_b128 v[104:107], v231 offset:0
ds_read_b128 v[112:115], v231 offset:4096
ds_read_b128 v[120:123], v231 offset:8192
v_add_u32 v231, 0, v229
ds_read_b128 v[124:127], v231 offset:0
ds_read_b128 v[132:135], v231 offset:4096
ds_read_b128 v[140:143], v231 offset:8192
v_add_u32 v231, 0, v230
ds_read_b128 v[128:131], v231 offset:0
ds_read_b128 v[136:139], v231 offset:4096
ds_read_b128 v[144:147], v231 offset:8192
s_waitcnt lgkmcnt(0), vmcnt(27)
s_barrier                                          // n512 current ring stage published
v_perm_b32 v152, v153, v152, v81
v_perm_b32 v153, v153, v153, v81
s_nop 2                                            // n512 native scale selection to MFMA
v_lshrrev_b32 v222, v221, v222
v_lshrrev_b32 v223, v221, v223
s_nop 2
buffer_load_dwordx4 v[52:55], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0
buffer_load_dwordx4 v[56:59], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:1024
buffer_load_dwordx4 v[60:63], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:2048
buffer_load_dwordx4 v[64:67], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:3072
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], 4096
ds_read_b32 v224, v220 offset:8
ds_read_b32 v225, v220 offset:12
v_add_u32 v159, 114944, v82
ds_read_b32 v216, v159 offset:0
ds_read_b32 v217, v159 offset:5120
v_add_u32 v231, 12288, v227
ds_read_b128 v[164:167], v231 offset:0
ds_read_b128 v[172:175], v231 offset:4096
ds_read_b128 v[180:183], v231 offset:8192
v_add_u32 v231, 12288, v228
ds_read_b128 v[168:171], v231 offset:0
ds_read_b128 v[176:179], v231 offset:4096
ds_read_b128 v[184:187], v231 offset:8192
v_add_u32 v231, 12288, v229
ds_read_b128 v[188:191], v231 offset:0
ds_read_b128 v[196:199], v231 offset:4096
ds_read_b128 v[204:207], v231 offset:8192
v_add_u32 v231, 12288, v230
ds_read_b128 v[192:195], v231 offset:0
ds_read_b128 v[200:203], v231 offset:4096
ds_read_b128 v[208:211], v231 offset:8192
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[4:11], v[100:107], acc[0:3], v222, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[4:11], v[108:115], acc[4:7], v222, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[4:11], v[116:123], acc[8:11], v222, v153 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[12:19], v[124:131], acc[0:3], v223, v152 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[12:19], v[132:139], acc[4:7], v223, v152 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[12:19], v[140:147], acc[8:11], v223, v153 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_waitcnt lgkmcnt(0), vmcnt(28)
s_barrier                                          // n512 current ring stage published
v_perm_b32 v216, v217, v216, v81
v_perm_b32 v217, v217, v217, v81
s_nop 2                                            // n512 native scale selection to MFMA
v_lshrrev_b32 v224, v221, v224
v_lshrrev_b32 v225, v221, v225
s_nop 2
buffer_load_dwordx4 v[4:7], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0
buffer_load_dwordx4 v[8:11], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:1024
buffer_load_dwordx4 v[12:15], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:2048
buffer_load_dwordx4 v[16:19], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:3072
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], 4096
ds_read_b32 v222, v220 offset:16
ds_read_b32 v223, v220 offset:20
v_add_u32 v159, 115200, v82
ds_read_b32 v152, v159 offset:0
ds_read_b32 v153, v159 offset:5120
v_add_u32 v231, 24576, v227
ds_read_b128 v[100:103], v231 offset:0
ds_read_b128 v[108:111], v231 offset:4096
ds_read_b128 v[116:119], v231 offset:8192
v_add_u32 v231, 24576, v228
ds_read_b128 v[104:107], v231 offset:0
ds_read_b128 v[112:115], v231 offset:4096
ds_read_b128 v[120:123], v231 offset:8192
v_add_u32 v231, 24576, v229
ds_read_b128 v[124:127], v231 offset:0
ds_read_b128 v[132:135], v231 offset:4096
ds_read_b128 v[140:143], v231 offset:8192
v_add_u32 v231, 24576, v230
ds_read_b128 v[128:131], v231 offset:0
ds_read_b128 v[136:139], v231 offset:4096
ds_read_b128 v[144:147], v231 offset:8192
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[164:171], acc[0:3], v224, v216 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[20:27], v[172:179], acc[4:7], v224, v216 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[20:27], v[180:187], acc[8:11], v224, v217 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[28:35], v[188:195], acc[0:3], v225, v216 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[196:203], acc[4:7], v225, v216 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[28:35], v[204:211], acc[8:11], v225, v217 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_waitcnt lgkmcnt(0), vmcnt(29)
s_barrier                                          // n512 current ring stage published
v_perm_b32 v152, v153, v152, v81
v_perm_b32 v153, v153, v153, v81
s_nop 2                                            // n512 native scale selection to MFMA
v_lshrrev_b32 v222, v221, v222
v_lshrrev_b32 v223, v221, v223
s_nop 2
buffer_load_dwordx4 v[20:23], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0
buffer_load_dwordx4 v[24:27], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:1024
buffer_load_dwordx4 v[28:31], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:2048
buffer_load_dwordx4 v[32:35], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:3072
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], 4096
ds_read_b32 v224, v220 offset:24
ds_read_b32 v225, v220 offset:28
v_add_u32 v159, 115456, v82
ds_read_b32 v216, v159 offset:0
ds_read_b32 v217, v159 offset:5120
v_add_u32 v231, 36864, v227
ds_read_b128 v[164:167], v231 offset:0
ds_read_b128 v[172:175], v231 offset:4096
ds_read_b128 v[180:183], v231 offset:8192
v_add_u32 v231, 36864, v228
ds_read_b128 v[168:171], v231 offset:0
ds_read_b128 v[176:179], v231 offset:4096
ds_read_b128 v[184:187], v231 offset:8192
v_add_u32 v231, 36864, v229
ds_read_b128 v[188:191], v231 offset:0
ds_read_b128 v[196:199], v231 offset:4096
ds_read_b128 v[204:207], v231 offset:8192
v_add_u32 v231, 36864, v230
ds_read_b128 v[192:195], v231 offset:0
ds_read_b128 v[200:203], v231 offset:4096
ds_read_b128 v[208:211], v231 offset:8192
s_waitcnt vmcnt(45)
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[36:43], v[100:107], acc[0:3], v222, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[36:43], v[108:115], acc[4:7], v222, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[116:123], acc[8:11], v222, v153 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[44:51], v[124:131], acc[0:3], v223, v152 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[44:51], v[132:139], acc[4:7], v223, v152 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[44:51], v[140:147], acc[8:11], v223, v153 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_waitcnt lgkmcnt(0), vmcnt(30)
s_barrier                                          // n512 current ring stage published
v_perm_b32 v216, v217, v216, v81
v_perm_b32 v217, v217, v217, v81
s_nop 2                                            // n512 native scale selection to MFMA
v_lshrrev_b32 v224, v221, v224
v_lshrrev_b32 v225, v221, v225
s_nop 2
buffer_load_dwordx4 v[36:39], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0
buffer_load_dwordx4 v[40:43], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:1024
buffer_load_dwordx4 v[44:47], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:2048
buffer_load_dwordx4 v[48:51], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:3072
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], 4096
ds_read_b32 v222, v220 offset:32
ds_read_b32 v223, v220 offset:36
v_add_u32 v159, 115712, v82
ds_read_b32 v152, v159 offset:0
ds_read_b32 v153, v159 offset:5120
v_add_u32 v231, 49152, v227
ds_read_b128 v[100:103], v231 offset:0
ds_read_b128 v[108:111], v231 offset:4096
ds_read_b128 v[116:119], v231 offset:8192
v_add_u32 v231, 49152, v228
ds_read_b128 v[104:107], v231 offset:0
ds_read_b128 v[112:115], v231 offset:4096
ds_read_b128 v[120:123], v231 offset:8192
v_add_u32 v231, 49152, v229
ds_read_b128 v[124:127], v231 offset:0
ds_read_b128 v[132:135], v231 offset:4096
ds_read_b128 v[140:143], v231 offset:8192
v_add_u32 v231, 49152, v230
ds_read_b128 v[128:131], v231 offset:0
ds_read_b128 v[136:139], v231 offset:4096
ds_read_b128 v[144:147], v231 offset:8192
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[52:59], v[164:171], acc[0:3], v224, v216 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[52:59], v[172:179], acc[4:7], v224, v216 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[52:59], v[180:187], acc[8:11], v224, v217 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[60:67], v[188:195], acc[0:3], v225, v216 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[60:67], v[196:203], acc[4:7], v225, v216 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[60:67], v[204:211], acc[8:11], v225, v217 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_waitcnt lgkmcnt(0), vmcnt(31)
s_barrier                                          // n512 current ring stage published
v_perm_b32 v152, v153, v152, v81
v_perm_b32 v153, v153, v153, v81
s_nop 2                                            // n512 native scale selection to MFMA
v_lshrrev_b32 v222, v221, v222
v_lshrrev_b32 v223, v221, v223
s_nop 2
buffer_load_dwordx4 v[52:55], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0
buffer_load_dwordx4 v[56:59], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:1024
buffer_load_dwordx4 v[60:63], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:2048
buffer_load_dwordx4 v[64:67], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:3072
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], 4096
ds_read_b32 v224, v220 offset:40
ds_read_b32 v225, v220 offset:44
v_add_u32 v159, 115968, v82
ds_read_b32 v216, v159 offset:0
ds_read_b32 v217, v159 offset:5120
v_add_u32 v231, 61440, v227
ds_read_b128 v[164:167], v231 offset:0
ds_read_b128 v[172:175], v231 offset:4096
ds_read_b128 v[180:183], v231 offset:8192
v_add_u32 v231, 61440, v228
ds_read_b128 v[168:171], v231 offset:0
ds_read_b128 v[176:179], v231 offset:4096
ds_read_b128 v[184:187], v231 offset:8192
v_add_u32 v231, 61440, v229
ds_read_b128 v[188:191], v231 offset:0
ds_read_b128 v[196:199], v231 offset:4096
ds_read_b128 v[204:207], v231 offset:8192
v_add_u32 v231, 61440, v230
ds_read_b128 v[192:195], v231 offset:0
ds_read_b128 v[200:203], v231 offset:4096
ds_read_b128 v[208:211], v231 offset:8192
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[4:11], v[100:107], acc[0:3], v222, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[4:11], v[108:115], acc[4:7], v222, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[4:11], v[116:123], acc[8:11], v222, v153 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
s_add_u32 m0, s82, 0
s_nop 0
buffer_load_dwordx4 v226, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 4096
s_nop 0
buffer_load_dwordx4 v233, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 8192
s_nop 0
buffer_load_dwordx4 v234, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
s_add_u32 m0, s82, 12288
s_nop 0
buffer_load_dwordx4 v226, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[12:19], v[124:131], acc[0:3], v223, v152 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_add_u32 m0, s82, 16384
s_nop 0
buffer_load_dwordx4 v233, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 20480
s_nop 0
buffer_load_dwordx4 v234, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
s_add_u32 m0, s82, 24576
s_nop 0
buffer_load_dwordx4 v226, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 28672
s_nop 0
buffer_load_dwordx4 v233, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[12:19], v[132:139], acc[4:7], v223, v152 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
s_add_u32 m0, s82, 32768
s_nop 0
buffer_load_dwordx4 v234, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
s_add_u32 m0, s82, 36864
s_nop 0
buffer_load_dwordx4 v226, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 40960
s_nop 0
buffer_load_dwordx4 v233, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 45056
s_nop 0
buffer_load_dwordx4 v234, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[12:19], v[140:147], acc[8:11], v223, v153 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_waitcnt lgkmcnt(0), vmcnt(44)
s_barrier                                          // n512 current ring stage published
v_perm_b32 v216, v217, v216, v81
v_perm_b32 v217, v217, v217, v81
s_nop 2                                            // n512 native scale selection to MFMA
v_lshrrev_b32 v224, v221, v224
v_lshrrev_b32 v225, v221, v225
s_nop 2
buffer_load_dwordx4 v[4:7], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0
buffer_load_dwordx4 v[8:11], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:1024
buffer_load_dwordx4 v[12:15], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:2048
buffer_load_dwordx4 v[16:19], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:3072
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], 4096
ds_read_b32 v222, v220 offset:48
ds_read_b32 v223, v220 offset:52
v_add_u32 v159, 116224, v82
ds_read_b32 v152, v159 offset:0
ds_read_b32 v153, v159 offset:5120
v_add_u32 v231, 73728, v227
ds_read_b128 v[100:103], v231 offset:0
ds_read_b128 v[108:111], v231 offset:4096
ds_read_b128 v[116:119], v231 offset:8192
v_add_u32 v231, 73728, v228
ds_read_b128 v[104:107], v231 offset:0
ds_read_b128 v[112:115], v231 offset:4096
ds_read_b128 v[120:123], v231 offset:8192
v_add_u32 v231, 73728, v229
ds_read_b128 v[124:127], v231 offset:0
ds_read_b128 v[132:135], v231 offset:4096
ds_read_b128 v[140:143], v231 offset:8192
v_add_u32 v231, 73728, v230
ds_read_b128 v[128:131], v231 offset:0
ds_read_b128 v[136:139], v231 offset:4096
ds_read_b128 v[144:147], v231 offset:8192
s_waitcnt vmcnt(24)
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[164:171], acc[0:3], v224, v216 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[20:27], v[172:179], acc[4:7], v224, v216 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[20:27], v[180:187], acc[8:11], v224, v217 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[28:35], v[188:195], acc[0:3], v225, v216 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[196:203], acc[4:7], v225, v216 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[28:35], v[204:211], acc[8:11], v225, v217 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_waitcnt lgkmcnt(0), vmcnt(45)
s_barrier                                          // n512 current ring stage published
v_perm_b32 v152, v153, v152, v81
v_perm_b32 v153, v153, v153, v81
s_nop 2                                            // n512 native scale selection to MFMA
v_lshrrev_b32 v222, v221, v222
v_lshrrev_b32 v223, v221, v223
s_nop 2
buffer_load_dwordx4 v[20:23], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0
buffer_load_dwordx4 v[24:27], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:1024
buffer_load_dwordx4 v[28:31], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:2048
buffer_load_dwordx4 v[32:35], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:3072
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], 4096
ds_read_b32 v224, v220 offset:56
ds_read_b32 v225, v220 offset:60
v_add_u32 v159, 116480, v82
ds_read_b32 v216, v159 offset:0
ds_read_b32 v217, v159 offset:5120
v_add_u32 v231, 86016, v227
ds_read_b128 v[164:167], v231 offset:0
ds_read_b128 v[172:175], v231 offset:4096
ds_read_b128 v[180:183], v231 offset:8192
v_add_u32 v231, 86016, v228
ds_read_b128 v[168:171], v231 offset:0
ds_read_b128 v[176:179], v231 offset:4096
ds_read_b128 v[184:187], v231 offset:8192
v_add_u32 v231, 86016, v229
ds_read_b128 v[188:191], v231 offset:0
ds_read_b128 v[196:199], v231 offset:4096
ds_read_b128 v[204:207], v231 offset:8192
v_add_u32 v231, 86016, v230
ds_read_b128 v[192:195], v231 offset:0
ds_read_b128 v[200:203], v231 offset:4096
ds_read_b128 v[208:211], v231 offset:8192
s_waitcnt vmcnt(24)
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[36:43], v[100:107], acc[0:3], v222, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[36:43], v[108:115], acc[4:7], v222, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[116:123], acc[8:11], v222, v153 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[44:51], v[124:131], acc[0:3], v223, v152 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[44:51], v[132:139], acc[4:7], v223, v152 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[44:51], v[140:147], acc[8:11], v223, v153 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_waitcnt lgkmcnt(0), vmcnt(46)
s_barrier                                          // n512 current ring stage published
v_perm_b32 v216, v217, v216, v81
v_perm_b32 v217, v217, v217, v81
s_nop 2                                            // n512 native scale selection to MFMA
v_lshrrev_b32 v224, v221, v224
v_lshrrev_b32 v225, v221, v225
s_nop 2
buffer_load_dwordx4 v[36:39], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0
buffer_load_dwordx4 v[40:43], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:1024
buffer_load_dwordx4 v[44:47], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:2048
buffer_load_dwordx4 v[48:51], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:3072
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], 4096
ds_read_b32 v222, v220 offset:64
ds_read_b32 v223, v220 offset:68
v_add_u32 v159, 116736, v82
ds_read_b32 v152, v159 offset:0
ds_read_b32 v153, v159 offset:5120
v_add_u32 v231, 98304, v227
ds_read_b128 v[100:103], v231 offset:0
ds_read_b128 v[108:111], v231 offset:4096
ds_read_b128 v[116:119], v231 offset:8192
v_add_u32 v231, 98304, v228
ds_read_b128 v[104:107], v231 offset:0
ds_read_b128 v[112:115], v231 offset:4096
ds_read_b128 v[120:123], v231 offset:8192
v_add_u32 v231, 98304, v229
ds_read_b128 v[124:127], v231 offset:0
ds_read_b128 v[132:135], v231 offset:4096
ds_read_b128 v[140:143], v231 offset:8192
v_add_u32 v231, 98304, v230
ds_read_b128 v[128:131], v231 offset:0
ds_read_b128 v[136:139], v231 offset:4096
ds_read_b128 v[144:147], v231 offset:8192
s_waitcnt vmcnt(24)
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[52:59], v[164:171], acc[0:3], v224, v216 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[52:59], v[172:179], acc[4:7], v224, v216 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[52:59], v[180:187], acc[8:11], v224, v217 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[60:67], v[188:195], acc[0:3], v225, v216 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[60:67], v[196:203], acc[4:7], v225, v216 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[60:67], v[204:211], acc[8:11], v225, v217 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_waitcnt lgkmcnt(0), vmcnt(47)
s_barrier                                          // n512 current ring stage published
v_perm_b32 v152, v153, v152, v81
v_perm_b32 v153, v153, v153, v81
s_nop 2                                            // n512 native scale selection to MFMA
v_lshrrev_b32 v222, v221, v222
v_lshrrev_b32 v223, v221, v223
s_nop 2
buffer_load_dwordx4 v[52:55], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0
buffer_load_dwordx4 v[56:59], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:1024
buffer_load_dwordx4 v[60:63], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:2048
buffer_load_dwordx4 v[64:67], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:3072
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], 4096
ds_read_b32 v224, v220 offset:72
ds_read_b32 v225, v220 offset:76
v_add_u32 v159, 116992, v82
ds_read_b32 v216, v159 offset:0
ds_read_b32 v217, v159 offset:5120
v_add_u32 v231, 110592, v227
ds_read_b128 v[164:167], v231 offset:0
ds_read_b128 v[172:175], v231 offset:4096
ds_read_b128 v[180:183], v231 offset:8192
v_add_u32 v231, 110592, v228
ds_read_b128 v[168:171], v231 offset:0
ds_read_b128 v[176:179], v231 offset:4096
ds_read_b128 v[184:187], v231 offset:8192
v_add_u32 v231, 110592, v229
ds_read_b128 v[188:191], v231 offset:0
ds_read_b128 v[196:199], v231 offset:4096
ds_read_b128 v[204:207], v231 offset:8192
v_add_u32 v231, 110592, v230
ds_read_b128 v[192:195], v231 offset:0
ds_read_b128 v[200:203], v231 offset:4096
ds_read_b128 v[208:211], v231 offset:8192
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[4:11], v[100:107], acc[0:3], v222, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[4:11], v[108:115], acc[4:7], v222, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[4:11], v[116:123], acc[8:11], v222, v153 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
s_add_u32 m0, s82, 49152
s_nop 0
buffer_load_dwordx4 v226, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 53248
s_nop 0
buffer_load_dwordx4 v233, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 57344
s_nop 0
buffer_load_dwordx4 v234, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
s_add_u32 m0, s82, 61440
s_nop 0
buffer_load_dwordx4 v226, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[12:19], v[124:131], acc[0:3], v223, v152 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_add_u32 m0, s82, 65536
s_nop 0
buffer_load_dwordx4 v233, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 69632
s_nop 0
buffer_load_dwordx4 v234, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
s_add_u32 m0, s82, 73728
s_nop 0
buffer_load_dwordx4 v226, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 77824
s_nop 0
buffer_load_dwordx4 v233, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[12:19], v[132:139], acc[4:7], v223, v152 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
s_add_u32 m0, s82, 81920
s_nop 0
buffer_load_dwordx4 v234, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
s_add_u32 m0, s82, 86016
s_nop 0
buffer_load_dwordx4 v226, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 90112
s_nop 0
buffer_load_dwordx4 v233, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 m0, s82, 94208
s_nop 0
buffer_load_dwordx4 v234, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[12:19], v[140:147], acc[8:11], v223, v153 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_waitcnt lgkmcnt(0), vmcnt(60)
s_barrier                                          // n512 current ring stage published
v_perm_b32 v216, v217, v216, v81
v_perm_b32 v217, v217, v217, v81
s_nop 2                                            // n512 native scale selection to MFMA
v_lshrrev_b32 v224, v221, v224
v_lshrrev_b32 v225, v221, v225
s_nop 2
buffer_load_dwordx4 v[4:7], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0
buffer_load_dwordx4 v[8:11], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:1024
buffer_load_dwordx4 v[12:15], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:2048
buffer_load_dwordx4 v[16:19], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:3072
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], 4096
ds_read_b32 v222, v220 offset:80
ds_read_b32 v223, v220 offset:84
v_add_u32 v159, 117248, v82
ds_read_b32 v152, v159 offset:0
ds_read_b32 v153, v159 offset:5120
v_add_u32 v231, 122880, v227
ds_read_b128 v[100:103], v231 offset:0
ds_read_b128 v[108:111], v231 offset:4096
ds_read_b128 v[116:119], v231 offset:8192
v_add_u32 v231, 122880, v228
ds_read_b128 v[104:107], v231 offset:0
ds_read_b128 v[112:115], v231 offset:4096
ds_read_b128 v[120:123], v231 offset:8192
v_add_u32 v231, 122880, v229
ds_read_b128 v[124:127], v231 offset:0
ds_read_b128 v[132:135], v231 offset:4096
ds_read_b128 v[140:143], v231 offset:8192
v_add_u32 v231, 122880, v230
ds_read_b128 v[128:131], v231 offset:0
ds_read_b128 v[136:139], v231 offset:4096
ds_read_b128 v[144:147], v231 offset:8192
s_waitcnt vmcnt(24)
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[164:171], acc[0:3], v224, v216 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[20:27], v[172:179], acc[4:7], v224, v216 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[20:27], v[180:187], acc[8:11], v224, v217 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[28:35], v[188:195], acc[0:3], v225, v216 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[196:203], acc[4:7], v225, v216 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[28:35], v[204:211], acc[8:11], v225, v217 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_waitcnt lgkmcnt(0), vmcnt(41)
s_barrier                                          // n512 current ring stage published
v_perm_b32 v152, v153, v152, v81
v_perm_b32 v153, v153, v153, v81
s_nop 2                                            // n512 native scale selection to MFMA
v_lshrrev_b32 v222, v221, v222
v_lshrrev_b32 v223, v221, v223
s_nop 2
buffer_load_dwordx4 v[20:23], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0
buffer_load_dwordx4 v[24:27], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:1024
buffer_load_dwordx4 v[28:31], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:2048
buffer_load_dwordx4 v[32:35], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:3072
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], 4096
ds_read_b32 v224, v220 offset:88
ds_read_b32 v225, v220 offset:92
v_add_u32 v159, 117504, v82
ds_read_b32 v216, v159 offset:0
ds_read_b32 v217, v159 offset:5120
v_add_u32 v231, 0, v227
ds_read_b128 v[164:167], v231 offset:0
ds_read_b128 v[172:175], v231 offset:4096
ds_read_b128 v[180:183], v231 offset:8192
v_add_u32 v231, 0, v228
ds_read_b128 v[168:171], v231 offset:0
ds_read_b128 v[176:179], v231 offset:4096
ds_read_b128 v[184:187], v231 offset:8192
v_add_u32 v231, 0, v229
ds_read_b128 v[188:191], v231 offset:0
ds_read_b128 v[196:199], v231 offset:4096
ds_read_b128 v[204:207], v231 offset:8192
v_add_u32 v231, 0, v230
ds_read_b128 v[192:195], v231 offset:0
ds_read_b128 v[200:203], v231 offset:4096
ds_read_b128 v[208:211], v231 offset:8192
s_waitcnt vmcnt(24)
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[36:43], v[100:107], acc[0:3], v222, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[36:43], v[108:115], acc[4:7], v222, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[116:123], acc[8:11], v222, v153 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[44:51], v[124:131], acc[0:3], v223, v152 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[44:51], v[132:139], acc[4:7], v223, v152 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[44:51], v[140:147], acc[8:11], v223, v153 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_waitcnt lgkmcnt(0), vmcnt(42)
s_barrier                                          // n512 current ring stage published
v_perm_b32 v216, v217, v216, v81
v_perm_b32 v217, v217, v217, v81
s_nop 2                                            // n512 native scale selection to MFMA
v_lshrrev_b32 v224, v221, v224
v_lshrrev_b32 v225, v221, v225
s_nop 2
buffer_load_dwordx4 v[36:39], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0
buffer_load_dwordx4 v[40:43], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:1024
buffer_load_dwordx4 v[44:47], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:2048
buffer_load_dwordx4 v[48:51], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:3072
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], 4096
ds_read_b32 v222, v220 offset:96
ds_read_b32 v223, v220 offset:100
v_add_u32 v159, 117760, v82
ds_read_b32 v152, v159 offset:0
ds_read_b32 v153, v159 offset:5120
v_add_u32 v231, 12288, v227
ds_read_b128 v[100:103], v231 offset:0
ds_read_b128 v[108:111], v231 offset:4096
ds_read_b128 v[116:119], v231 offset:8192
v_add_u32 v231, 12288, v228
ds_read_b128 v[104:107], v231 offset:0
ds_read_b128 v[112:115], v231 offset:4096
ds_read_b128 v[120:123], v231 offset:8192
v_add_u32 v231, 12288, v229
ds_read_b128 v[124:127], v231 offset:0
ds_read_b128 v[132:135], v231 offset:4096
ds_read_b128 v[140:143], v231 offset:8192
v_add_u32 v231, 12288, v230
ds_read_b128 v[128:131], v231 offset:0
ds_read_b128 v[136:139], v231 offset:4096
ds_read_b128 v[144:147], v231 offset:8192
s_waitcnt vmcnt(24)
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[52:59], v[164:171], acc[0:3], v224, v216 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[52:59], v[172:179], acc[4:7], v224, v216 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[52:59], v[180:187], acc[8:11], v224, v217 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[60:67], v[188:195], acc[0:3], v225, v216 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[60:67], v[196:203], acc[4:7], v225, v216 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[60:67], v[204:211], acc[8:11], v225, v217 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_waitcnt lgkmcnt(0), vmcnt(43)
s_barrier                                          // n512 current ring stage published
v_perm_b32 v152, v153, v152, v81
v_perm_b32 v153, v153, v153, v81
s_nop 2                                            // n512 native scale selection to MFMA
v_lshrrev_b32 v222, v221, v222
v_lshrrev_b32 v223, v221, v223
s_nop 2
buffer_load_dwordx4 v[52:55], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0
buffer_load_dwordx4 v[56:59], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:1024
buffer_load_dwordx4 v[60:63], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:2048
buffer_load_dwordx4 v[64:67], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:3072
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], 4096
ds_read_b32 v224, v220 offset:104
ds_read_b32 v225, v220 offset:108
v_add_u32 v159, 118016, v82
ds_read_b32 v216, v159 offset:0
ds_read_b32 v217, v159 offset:5120
v_add_u32 v231, 24576, v227
ds_read_b128 v[164:167], v231 offset:0
ds_read_b128 v[172:175], v231 offset:4096
ds_read_b128 v[180:183], v231 offset:8192
v_add_u32 v231, 24576, v228
ds_read_b128 v[168:171], v231 offset:0
ds_read_b128 v[176:179], v231 offset:4096
ds_read_b128 v[184:187], v231 offset:8192
v_add_u32 v231, 24576, v229
ds_read_b128 v[188:191], v231 offset:0
ds_read_b128 v[196:199], v231 offset:4096
ds_read_b128 v[204:207], v231 offset:8192
v_add_u32 v231, 24576, v230
ds_read_b128 v[192:195], v231 offset:0
ds_read_b128 v[200:203], v231 offset:4096
ds_read_b128 v[208:211], v231 offset:8192
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[4:11], v[100:107], acc[0:3], v222, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[4:11], v[108:115], acc[4:7], v222, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[4:11], v[116:123], acc[8:11], v222, v153 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
s_add_u32 m0, s82, 98304
s_nop 0
buffer_load_dwordx4 v226, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[12:19], v[124:131], acc[0:3], v223, v152 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_add_u32 m0, s82, 102400
s_nop 0
buffer_load_dwordx4 v233, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[12:19], v[132:139], acc[4:7], v223, v152 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
s_add_u32 m0, s82, 106496
s_nop 0
buffer_load_dwordx4 v234, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[12:19], v[140:147], acc[8:11], v223, v153 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_waitcnt lgkmcnt(0), vmcnt(47)
s_barrier                                          // n512 current ring stage published
v_perm_b32 v216, v217, v216, v81
v_perm_b32 v217, v217, v217, v81
s_nop 2                                            // n512 native scale selection to MFMA
v_lshrrev_b32 v224, v221, v224
v_lshrrev_b32 v225, v221, v225
s_nop 2
buffer_load_dwordx4 v[4:7], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0
buffer_load_dwordx4 v[8:11], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:1024
buffer_load_dwordx4 v[12:15], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:2048
buffer_load_dwordx4 v[16:19], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:3072
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], 4096
ds_read_b32 v222, v220 offset:112
ds_read_b32 v223, v220 offset:116
v_add_u32 v159, 118272, v82
ds_read_b32 v152, v159 offset:0
ds_read_b32 v153, v159 offset:5120
v_add_u32 v231, 36864, v227
ds_read_b128 v[100:103], v231 offset:0
ds_read_b128 v[108:111], v231 offset:4096
ds_read_b128 v[116:119], v231 offset:8192
v_add_u32 v231, 36864, v228
ds_read_b128 v[104:107], v231 offset:0
ds_read_b128 v[112:115], v231 offset:4096
ds_read_b128 v[120:123], v231 offset:8192
v_add_u32 v231, 36864, v229
ds_read_b128 v[124:127], v231 offset:0
ds_read_b128 v[132:135], v231 offset:4096
ds_read_b128 v[140:143], v231 offset:8192
v_add_u32 v231, 36864, v230
ds_read_b128 v[128:131], v231 offset:0
ds_read_b128 v[136:139], v231 offset:4096
ds_read_b128 v[144:147], v231 offset:8192
s_waitcnt vmcnt(15)
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[164:171], acc[0:3], v224, v216 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[20:27], v[172:179], acc[4:7], v224, v216 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[20:27], v[180:187], acc[8:11], v224, v217 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[28:35], v[188:195], acc[0:3], v225, v216 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[196:203], acc[4:7], v225, v216 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[28:35], v[204:211], acc[8:11], v225, v217 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_waitcnt lgkmcnt(0), vmcnt(32)
s_barrier                                          // n512 current ring stage published
v_perm_b32 v152, v153, v152, v81
v_perm_b32 v153, v153, v153, v81
s_nop 2                                            // n512 native scale selection to MFMA
v_lshrrev_b32 v222, v221, v222
v_lshrrev_b32 v223, v221, v223
s_nop 2
buffer_load_dwordx4 v[20:23], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0
buffer_load_dwordx4 v[24:27], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:1024
buffer_load_dwordx4 v[28:31], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:2048
buffer_load_dwordx4 v[32:35], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:3072
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], 4096
ds_read_b32 v224, v220 offset:120
ds_read_b32 v225, v220 offset:124
v_add_u32 v159, 118528, v82
ds_read_b32 v216, v159 offset:0
ds_read_b32 v217, v159 offset:5120
v_add_u32 v231, 49152, v227
ds_read_b128 v[164:167], v231 offset:0
ds_read_b128 v[172:175], v231 offset:4096
ds_read_b128 v[180:183], v231 offset:8192
v_add_u32 v231, 49152, v228
ds_read_b128 v[168:171], v231 offset:0
ds_read_b128 v[176:179], v231 offset:4096
ds_read_b128 v[184:187], v231 offset:8192
v_add_u32 v231, 49152, v229
ds_read_b128 v[188:191], v231 offset:0
ds_read_b128 v[196:199], v231 offset:4096
ds_read_b128 v[204:207], v231 offset:8192
v_add_u32 v231, 49152, v230
ds_read_b128 v[192:195], v231 offset:0
ds_read_b128 v[200:203], v231 offset:4096
ds_read_b128 v[208:211], v231 offset:8192
s_waitcnt vmcnt(15)
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[36:43], v[100:107], acc[0:3], v222, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[36:43], v[108:115], acc[4:7], v222, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[116:123], acc[8:11], v222, v153 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[44:51], v[124:131], acc[0:3], v223, v152 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[44:51], v[132:139], acc[4:7], v223, v152 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[44:51], v[140:147], acc[8:11], v223, v153 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_waitcnt lgkmcnt(0), vmcnt(33)
s_barrier                                          // n512 current ring stage published
v_perm_b32 v216, v217, v216, v81
v_perm_b32 v217, v217, v217, v81
s_nop 2                                            // n512 native scale selection to MFMA
v_lshrrev_b32 v224, v221, v224
v_lshrrev_b32 v225, v221, v225
s_nop 2
buffer_load_dwordx4 v[36:39], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0
buffer_load_dwordx4 v[40:43], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:1024
buffer_load_dwordx4 v[44:47], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:2048
buffer_load_dwordx4 v[48:51], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:3072
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], 4096
ds_read_b32 v222, v220 offset:128
ds_read_b32 v223, v220 offset:132
v_add_u32 v159, 118784, v82
ds_read_b32 v152, v159 offset:0
ds_read_b32 v153, v159 offset:5120
v_add_u32 v231, 61440, v227
ds_read_b128 v[100:103], v231 offset:0
ds_read_b128 v[108:111], v231 offset:4096
ds_read_b128 v[116:119], v231 offset:8192
v_add_u32 v231, 61440, v228
ds_read_b128 v[104:107], v231 offset:0
ds_read_b128 v[112:115], v231 offset:4096
ds_read_b128 v[120:123], v231 offset:8192
v_add_u32 v231, 61440, v229
ds_read_b128 v[124:127], v231 offset:0
ds_read_b128 v[132:135], v231 offset:4096
ds_read_b128 v[140:143], v231 offset:8192
v_add_u32 v231, 61440, v230
ds_read_b128 v[128:131], v231 offset:0
ds_read_b128 v[136:139], v231 offset:4096
ds_read_b128 v[144:147], v231 offset:8192
s_waitcnt vmcnt(15)
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[52:59], v[164:171], acc[0:3], v224, v216 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[52:59], v[172:179], acc[4:7], v224, v216 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[52:59], v[180:187], acc[8:11], v224, v217 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[60:67], v[188:195], acc[0:3], v225, v216 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[60:67], v[196:203], acc[4:7], v225, v216 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[60:67], v[204:211], acc[8:11], v225, v217 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_waitcnt lgkmcnt(0), vmcnt(34)
s_barrier                                          // n512 current ring stage published
v_perm_b32 v152, v153, v152, v81
v_perm_b32 v153, v153, v153, v81
s_nop 2                                            // n512 native scale selection to MFMA
v_lshrrev_b32 v222, v221, v222
v_lshrrev_b32 v223, v221, v223
s_nop 2
buffer_load_dwordx4 v[52:55], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0
buffer_load_dwordx4 v[56:59], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:1024
buffer_load_dwordx4 v[60:63], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:2048
buffer_load_dwordx4 v[64:67], v160, s[sgprSrdA:sgprSrdA+3], 0 offen offset:3072
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], 4096
ds_read_b32 v224, v220 offset:136
ds_read_b32 v225, v220 offset:140
v_add_u32 v159, 119040, v82
ds_read_b32 v216, v159 offset:0
ds_read_b32 v217, v159 offset:5120
v_add_u32 v231, 73728, v227
ds_read_b128 v[164:167], v231 offset:0
ds_read_b128 v[172:175], v231 offset:4096
ds_read_b128 v[180:183], v231 offset:8192
v_add_u32 v231, 73728, v228
ds_read_b128 v[168:171], v231 offset:0
ds_read_b128 v[176:179], v231 offset:4096
ds_read_b128 v[184:187], v231 offset:8192
v_add_u32 v231, 73728, v229
ds_read_b128 v[188:191], v231 offset:0
ds_read_b128 v[196:199], v231 offset:4096
ds_read_b128 v[204:207], v231 offset:8192
v_add_u32 v231, 73728, v230
ds_read_b128 v[192:195], v231 offset:0
ds_read_b128 v[200:203], v231 offset:4096
ds_read_b128 v[208:211], v231 offset:8192
s_waitcnt vmcnt(12)
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[4:11], v[100:107], acc[0:3], v222, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[4:11], v[108:115], acc[4:7], v222, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[4:11], v[116:123], acc[8:11], v222, v153 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[12:19], v[124:131], acc[0:3], v223, v152 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[12:19], v[132:139], acc[4:7], v223, v152 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[12:19], v[140:147], acc[8:11], v223, v153 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_waitcnt lgkmcnt(0), vmcnt(35)
s_barrier                                          // n512 current ring stage published
v_perm_b32 v216, v217, v216, v81
v_perm_b32 v217, v217, v217, v81
s_nop 2                                            // n512 native scale selection to MFMA
v_lshrrev_b32 v224, v221, v224
v_lshrrev_b32 v225, v221, v225
s_nop 2
ds_read_b32 v222, v220 offset:144
ds_read_b32 v223, v220 offset:148
v_add_u32 v159, 119296, v82
ds_read_b32 v152, v159 offset:0
ds_read_b32 v153, v159 offset:5120
v_add_u32 v231, 86016, v227
ds_read_b128 v[100:103], v231 offset:0
ds_read_b128 v[108:111], v231 offset:4096
ds_read_b128 v[116:119], v231 offset:8192
v_add_u32 v231, 86016, v228
ds_read_b128 v[104:107], v231 offset:0
ds_read_b128 v[112:115], v231 offset:4096
ds_read_b128 v[120:123], v231 offset:8192
v_add_u32 v231, 86016, v229
ds_read_b128 v[124:127], v231 offset:0
ds_read_b128 v[132:135], v231 offset:4096
ds_read_b128 v[140:143], v231 offset:8192
v_add_u32 v231, 86016, v230
ds_read_b128 v[128:131], v231 offset:0
ds_read_b128 v[136:139], v231 offset:4096
ds_read_b128 v[144:147], v231 offset:8192
s_waitcnt vmcnt(8)
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[164:171], acc[0:3], v224, v216 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[20:27], v[172:179], acc[4:7], v224, v216 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[20:27], v[180:187], acc[8:11], v224, v217 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[28:35], v[188:195], acc[0:3], v225, v216 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[28:35], v[196:203], acc[4:7], v225, v216 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[28:35], v[204:211], acc[8:11], v225, v217 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_waitcnt lgkmcnt(0), vmcnt(16)
s_barrier                                          // n512 current ring stage published
v_perm_b32 v152, v153, v152, v81
v_perm_b32 v153, v153, v153, v81
s_nop 2                                            // n512 native scale selection to MFMA
v_lshrrev_b32 v222, v221, v222
v_lshrrev_b32 v223, v221, v223
s_nop 2
ds_read_b32 v224, v220 offset:152
ds_read_b32 v225, v220 offset:156
v_add_u32 v159, 119552, v82
ds_read_b32 v216, v159 offset:0
ds_read_b32 v217, v159 offset:5120
v_add_u32 v231, 98304, v227
ds_read_b128 v[164:167], v231 offset:0
ds_read_b128 v[172:175], v231 offset:4096
ds_read_b128 v[180:183], v231 offset:8192
v_add_u32 v231, 98304, v228
ds_read_b128 v[168:171], v231 offset:0
ds_read_b128 v[176:179], v231 offset:4096
ds_read_b128 v[184:187], v231 offset:8192
v_add_u32 v231, 98304, v229
ds_read_b128 v[188:191], v231 offset:0
ds_read_b128 v[196:199], v231 offset:4096
ds_read_b128 v[204:207], v231 offset:8192
v_add_u32 v231, 98304, v230
ds_read_b128 v[192:195], v231 offset:0
ds_read_b128 v[200:203], v231 offset:4096
ds_read_b128 v[208:211], v231 offset:8192
s_waitcnt vmcnt(4)
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[36:43], v[100:107], acc[0:3], v222, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[36:43], v[108:115], acc[4:7], v222, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[36:43], v[116:123], acc[8:11], v222, v153 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[44:51], v[124:131], acc[0:3], v223, v152 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[44:51], v[132:139], acc[4:7], v223, v152 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[44:51], v[140:147], acc[8:11], v223, v153 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_waitcnt lgkmcnt(0), vmcnt(16)
s_barrier                                          // n512 current ring stage published
v_perm_b32 v216, v217, v216, v81
v_perm_b32 v217, v217, v217, v81
s_nop 2                                            // n512 native scale selection to MFMA
v_lshrrev_b32 v224, v221, v224
v_lshrrev_b32 v225, v221, v225
s_nop 2
s_waitcnt vmcnt(0)
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[52:59], v[164:171], acc[0:3], v224, v216 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[52:59], v[172:179], acc[4:7], v224, v216 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[52:59], v[180:187], acc[8:11], v224, v217 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[60:67], v[188:195], acc[0:3], v225, v216 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[60:67], v[196:203], acc[4:7], v225, v216 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[60:67], v[204:211], acc[8:11], v225, v217 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_waitcnt 0                                        // n512 retire ring before generic store scratch
s_mov_b32 s[sgprLoopCounterL], 0
s_mov_b32 s[sgprGSUSumIdx], 0
s_mov_b32 s[sgprGSULog2BpeC], 1
s_mov_b32 s[sgprGSULog2BpeD], 1
s_cmp_eq_u32 s[sgprPostLoopFusedStore], 1
s_cbranch_scc0 label_SkipToEnd
.set sgprSrdD, 64
s_nop 1                                            // alpha >= numSgprPreload, wait for kern args before
s_and_b32 s58, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s58, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_RegularSrdInitializationDFused1
s_branch label_GeneralBatchedGemmSrdInitiationDFused1 // General Batched GEMM, Srd initialized to 0
label_RegularSrdInitializationDFused1:  /// Regular SRD initialization for non-General Batched GEMM for D
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], s[sgprAddressD+0:sgprAddressD+0+1] // init SRD base address
s_branch label_GeneralBatchedGemmSrdInitiationDFused1_End
label_GeneralBatchedGemmSrdInitiationDFused1:  /// Handling General Batched GEMM SRD initialization
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], 0            // init SRD to 0
label_GeneralBatchedGemmSrdInitiationDFused1_End:  /// End of handling General Batched GEMM SRD initialization
s_mov_b32 s[sgprSrdD+2], BufferOOB
s_mov_b32 s[sgprSrdD+3], Srd127_96                 // Set bits 127_96 in post-loop SRD


s_mul_i32 s70, MT1, s[sgprWorkGroup1]              // <- wg1*MT1
s_and_b32 s69, s[sgprGSU], 0xfff                   // Restore GSU
s_mul_hi_u32 s69, s70, s[sgprStrideD1J]            // ScaleD s70 by Stride
s_mul_i32 s68, s70, s[sgprStrideD1J]               // ScaleD s70 by Stride
s_lshl_b64 s[68:69], s[68:69], s[sgprGSULog2BpeD]  // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s69       // add hi to SRD

s_and_b32 s69, s[sgprGSU], 0xfff                   // Restore GSU
/* PostLoopStoreInNll 4d-3a: beta0/NonEdge D store inside FUSED NLL */
.set vgprValuC, 4
.set sgprAddressScaleA, 52
.set sgprAddressScaleB, 54
.set sgprAddressScaleAlphaVec, 56
.set sgprAddressBias, 60
.set sgprBiasType, 62
.set sgprBiasStride, 63
/* Check if custom structure pointer is null */
s_and_b32 s58, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s58, 2                                // ArgType == 2 ?
s_cbranch_scc1 label_LoadExternalEpilogueStruct    // branch if ArgType == 2
s_load_dwordx4 s[52:55], s[sgprKernArgAddress:sgprKernArgAddress+1], 120 // 120
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 136 // 136
s_load_dwordx4 s[60:63], s[sgprKernArgAddress:sgprKernArgAddress+1], 144 // 144
s_branch label_LoadExternalEpilogueStructEnd
label_LoadExternalEpilogueStruct:
s_load_dwordx4 s[52:55], s[sgprKernArgAddress:sgprKernArgAddress+1], 144 // 144
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 176 // 176
s_load_dwordx4 s[60:63], s[sgprKernArgAddress:sgprKernArgAddress+1], 184 // 184
label_LoadExternalEpilogueStructEnd:
s_cmp_eq_u32 s69, 1                                // GSU == 1 ?
s_cbranch_scc0 label_StridedBatchedGemmLoadDFused1
s_and_b32 s58, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s58, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc1 label_GeneralBatchedGemmLoadDFused1
label_StridedBatchedGemmLoadDFused1:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s69, s[sgprWorkGroup2], s[sgprStrideDK] // ScaleD s[sgprWorkGroup2] by Stride
s_mul_i32 s68, s[sgprWorkGroup2], s[sgprStrideDK]  // ScaleD s[sgprWorkGroup2] by Stride
s_lshl_b64 s[68:69], s[68:69], s[sgprGSULog2BpeD]  // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s69       // add hi to SRD
s_branch label_GeneralBatchedGemmLoadDFused1_End
label_GeneralBatchedGemmLoadDFused1:  /// Computing the Batch Matrix's base address for General Batched GEMM
s_mul_i32 s68, 8, s[sgprWorkGroup2]                // Compute stride in bytes into Pointer Array
s_add_u32 s68, s68, s[sgprAddressD+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s69, s[sgprAddressD+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[68:69], s[68:69], 0               // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for the Matrix Address Load from the Pointer Array
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // Offsetting within the Batch Matrix [Lower half of address]
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s69       // Offsetting within the Batch Matrix [Higher half of address]
s_load_dwordx2 s[68:69], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xa0 // Load batchOffsetD from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // Add matrix address to SRD (low)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s69       // Add matrix address to SRD (high)
label_GeneralBatchedGemmLoadDFused1_End:  /// End of label GeneralBatchedGemmLoadDFused1

s_waitcnt 0                                        // PostLoopStoreInNll: drain NLL DS/global traffic before fused store
/* computeStoreVgprs */
v_lshrrev_b32 v9, 6, v[vgprSerial]                 // 9 = Serial / 64
v_lshrrev_b32 v10, 2, v9                           // 10 = 9 / 4
v_mul_lo_u32 v6, 48, v10                           // wave coordination offset 1
v_and_b32 v10, 15, v[vgprSerial]                   // v10 = v[vgprSerial] % 16
v_add_lshl_u32 v6, v10, v6, 0                      // coordination 1 = vwB *(wave_id1 + tid1)
v_mul_lo_u32 v7, v6, s[sgprStrideC1J]              //  offset 1
v_mul_lo_u32 v8, v6, s[sgprStrideD1J]              //  offset 1
v_and_b32 v10, 3, v9                               // v10 = v9 % 4
v_lshlrev_b32 v10, 4, v10                          // wave coordination offset 0
v_and_b32 v5, 63, v[vgprSerial]                    // v5 = v[vgprSerial] % 64
v_lshrrev_b32 v5, 4, v5                            // 5 = 5 / 16
v_lshlrev_b32 v5, 2, v5                            // thread0 * continuous_output
v_add_lshl_u32 v5, v10, v5, 0                      // coordination 0 = vwA *(wave_id0 + tid0)
s_mul_i32 s58, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v5, s58, v5                              // coord 0 = (tid0/MI_m)*4 + waveG0*MIB_m + MT0*SG0
s_mul_i32 s58, 48, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v6, s58, v6                              // coord 1 = (tid0%MI_m) + waveG1*MIB_n + MT1*SG1

/******************************************/
/* Global Write Elements                  */
/******************************************/
s_waitcnt lgkmcnt(0)                               // wait for 40 bytes of kern args.

/* hoisted 16bit dwordx4 store lane math (wave-invariant, once per store) */
v_and_b32 v19, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v19, 4, v19                          // lane_group = lane_id >> 4
v_lshlrev_b32 v19, 3, v19                          // vgprLaneGroupDelta = lane_group * 8
v_lshrrev_b32 v18, 3, v19                          // lane_group = vgprLaneGroupDelta >> 3
v_and_b32 v18, 1, v18                              // lane_group & 1
v_mul_lo_u32 v18, v18, 24                          // (lane_group&1)*12 rows = permlane16 row-byte delta
label_GW_B0_OptNLL_SB:
label_GW_B0_FD0_OptNLL_SB:
label_GW_B0_FD0_VW4_OptNLL_SB_Then:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=2 */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_lshl_u32 v9, v8, v5, 1                       // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=5, coord0Vgpr=5 (multiple bpe)

/* apply mask, calc new C and issue writes */

/* permlane16 row-byte delta already hoisted out of the batch preamble */

/* 16bit dwordx4: lane_group*8 already hoisted out of the batch preamble */
v_accvgpr_read_b32 v[vgprValuC+20], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+21], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+22], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+23], acc3           // copy acc to vreg[3]

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v16, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v17, v16, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v16, 1, v17                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v16, v16, v19                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s68, s[sgprWorkGroup0], 128              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v16, v16, s68                            // vaddr += wg0_M_off
v_lshrrev_b32 v17, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v17, 3, v17                              // waveId0 = waveId & 3
s_mov_b32 s68, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v17, v17, s68                         // wave_M_off = waveId0 * 32
v_add_u32 v16, v16, v17                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v14, v[vgprValuC+20], v[vgprValuC+21] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v15, v[vgprValuC+22], v[vgprValuC+23] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[14:15], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N0_end:  /// end of N group blockIdxN=0 (M cbranch target)
v_accvgpr_read_b32 v[vgprValuC+24], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+25], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+26], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+27], acc7           // copy acc to vreg[7]
s_mul_i32 s68, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v16, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v17, v16, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v16, 1, v17                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v16, v16, v19                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s68, s[sgprWorkGroup0], 128              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v16, v16, s68                            // vaddr += wg0_M_off
v_lshrrev_b32 v17, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v17, 3, v17                              // waveId0 = waveId & 3
s_mov_b32 s68, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v17, v17, s68                         // wave_M_off = waveId0 * 32
v_add_u32 v16, v16, v17                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v14, v[vgprValuC+24], v[vgprValuC+25] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v15, v[vgprValuC+26], v[vgprValuC+27] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[14:15], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N1_end:  /// end of N group blockIdxN=1 (M cbranch target)
label_subtile_all_stores_end:  /// end of all subtile NonEdge D stores
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #1 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw4)                       */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(2,0,0,0) */

/* apply mask, calc new C and issue writes */

/* permlane16 row-byte delta already hoisted out of the batch preamble */

/* 16bit dwordx4: lane_group*8 already hoisted out of the batch preamble */
v_accvgpr_read_b32 v[vgprValuC+20], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+21], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+22], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+23], acc11          // copy acc to vreg[11]
s_mul_i32 s68, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v16, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v17, v16, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v16, 1, v17                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v16, v16, v19                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s68, s[sgprWorkGroup0], 128              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v16, v16, s68                            // vaddr += wg0_M_off
v_lshrrev_b32 v17, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v17, 3, v17                              // waveId0 = waveId & 3
s_mov_b32 s68, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v17, v17, s68                         // wave_M_off = waveId0 * 32
v_add_u32 v16, v16, v17                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v14, v[vgprValuC+20], v[vgprValuC+21] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v15, v[vgprValuC+22], v[vgprValuC+23] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[14:15], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N2_end:  /// end of N group blockIdxN=2 (M cbranch target)
label_subtile_all_stores_end_1:  /// end of all subtile NonEdge D stores
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End                              // jump to end
label_GW_End:
.set sgprSrdD, UNDEF
.set sgprBiasStride, UNDEF
.set sgprBiasType, UNDEF
.set sgprAddressBias, UNDEF
.set sgprAddressScaleAlphaVec, UNDEF
.set sgprAddressScaleB, UNDEF
.set sgprAddressScaleA, UNDEF
s_endpgm
label_MxoptN512Native:
s_cmp_eq_u32 s[sgprLoopCounterL], 0                // K < DepthU? skip prefetch GR to initC
s_cbranch_scc1 label_SkipPreloopGR                 // K < DepthU: skip prefetch GR, still run initC
/* PRELOOP start */
/* partition=0 subIterK=0 */
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v71, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6016
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v71, s[sgprSrdB:sgprSrdB+3], 0 offen offset:128 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v71, s[sgprSrdB:sgprSrdB+3], s78 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8064
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v71, s[sgprSrdB:sgprSrdB+3], s78 offen offset:128 lds // grBaseId = 3, i= 0
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v76, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v80, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096           // A: advance SRD by 4096 bytes
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
/* Emit code to swap A GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Scale SRD update: MXSA += 8 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 8        // MXSA: advance SRD by 8 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
s_sub_u32 s[sgprSrdMXSA+2], s[sgprSrdMXSA+2], 8    // shrink num_records in lock-step with base advance
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
/* Scale SRD update: MXSB += 256 */
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
/* Emit code to swap MXSB GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
label_SkipPreloopGR:
/* Init D vgprTiles to zero */
v_accvgpr_write acc0, 0                            // initD zero-src v0
v_accvgpr_write acc1, 0                            // initD zero-src v1
v_accvgpr_write acc2, 0                            // initD zero-src v2
v_accvgpr_write acc3, 0                            // initD zero-src v3
v_accvgpr_write acc4, 0                            // initD zero-src v4
v_accvgpr_write acc5, 0                            // initD zero-src v5
v_accvgpr_write acc6, 0                            // initD zero-src v6
v_accvgpr_write acc7, 0                            // initD zero-src v7
v_accvgpr_write acc8, 0                            // initD zero-src v8
v_accvgpr_write acc9, 0                            // initD zero-src v9
v_accvgpr_write acc10, 0                           // initD zero-src v10
v_accvgpr_write acc11, 0                           // initD zero-src v11
v_accvgpr_write acc0, 0                            // initD
v_accvgpr_write acc1, 0                            // initD
v_accvgpr_write acc2, 0                            // initD
v_accvgpr_write acc3, 0                            // initD
v_accvgpr_write acc4, 0                            // initD
v_accvgpr_write acc5, 0                            // initD
v_accvgpr_write acc6, 0                            // initD
v_accvgpr_write acc7, 0                            // initD
v_accvgpr_write acc8, 0                            // initD
v_accvgpr_write acc9, 0                            // initD
v_accvgpr_write acc10, 0                           // initD
v_accvgpr_write acc11, 0                           // initD
s_cmp_eq_u32 s[sgprLoopCounterL], 0                // K < DepthU? initC done, run tail only
s_cbranch_scc0 label_NoBranch_4                    // Only branch on scc1
// K < DepthU: jump to tail loop (long)
s_getpc_b64 s[80:81]                               // addr of next instr
s_add_i32 s82, label_SkipToEnd, 4                  // target branch offset
s_add_u32 s80, s80, s82                            // add target branch offset
s_addc_u32 s81, s81, 0                             // add high and carry
s_setpc_b64 s[80:81]                               // branch to label_SkipToEnd
label_NoBranch_4:
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v71, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v71, s[sgprSrdB:sgprSrdB+3], s78 offen offset:0 lds // grBaseId = 1, i= 0
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v76, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v80, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6016
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v71, s[sgprSrdB:sgprSrdB+3], 0 offen offset:128 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8064
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v71, s[sgprSrdB:sgprSrdB+3], s78 offen offset:128 lds // grBaseId = 3, i= 0

/* PLSIN: precompute fused full-tile eligibility -> PostLoopFusedStore */

/* PLSIN guard-hoist: fold no-tail into PostLoopFusedStore (pre-loop shadow) */
s_and_b32 s80, s[sgprSizesSum+0], 255              // bad = SizesSum %% DepthU (0 => NLL terminal, no tail)

/* PLSIN guard-hoist: fold beta==0 into PostLoopFusedStore (pre-loop shadow) */
s_or_b32 s80, s[sgprBeta+0], s80                   // bad |= Beta[0] (beta != 0 -> not fused)
s_and_b32 s79, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s79, 2                                // native external epilogue pointers
s_cbranch_scc1 label_Mxfp8ExternalOptionalPointers
s_load_dwordx2 s[82:83], s[sgprKernArgAddress:sgprKernArgAddress+1], 0x88
s_load_dwordx2 s[84:85], s[sgprKernArgAddress:sgprKernArgAddress+1], 0x90
s_load_dwordx2 s[86:87], s[sgprKernArgAddress:sgprKernArgAddress+1], 0x78
s_load_dwordx2 s[88:89], s[sgprKernArgAddress:sgprKernArgAddress+1], 0x80
s_branch label_Mxfp8OptionalPointersLoaded
label_Mxfp8ExternalOptionalPointers:
s_load_dwordx2 s[82:83], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xb0
s_load_dwordx2 s[84:85], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xb8
s_load_dwordx2 s[86:87], s[sgprKernArgAddress:sgprKernArgAddress+1], 0x90
s_load_dwordx2 s[88:89], s[sgprKernArgAddress:sgprKernArgAddress+1], 0x98
label_Mxfp8OptionalPointersLoaded:
s_waitcnt lgkmcnt(0)                               // native optional-pointer eligibility group
s_or_b32 s80, s82, s80
s_or_b32 s80, s83, s80
s_or_b32 s80, s84, s80
s_or_b32 s80, s85, s80
s_or_b32 s80, s86, s80
s_or_b32 s80, s87, s80
s_or_b32 s80, s88, s80
s_or_b32 s80, s89, s80
s_cmp_eq_u32 s80, 0                                // every folded sub-guard passed ?
s_cselect_b32 s[sgprPostLoopFusedStore], 1, 0      // tentatively fuse-eligible

/* PLSIN guard-hoist: fold alpha==1 into PostLoopFusedStore */
s_cmp_eq_u32 s[sgprAlpha], 1.0                     // Alpha == 1.0 ?
s_cselect_b32 s[sgprPostLoopFusedStore], s[sgprPostLoopFusedStore], 0 // alpha != 1 -> not fused

/* PLSIN guard-hoist: fold full-tile M (WorkGroup0 < SizeX / 64) into PostLoopFusedStore */
s_lshr_b32 s81, s[sgprSizeI], 6                    // s81 = s[sgprSizeI] / 64
s_cmp_lt_u32 s[sgprWorkGroup0], s81                // full-tile in M ?
s_cselect_b32 s[sgprPostLoopFusedStore], s[sgprPostLoopFusedStore], 0 // partial M tile -> not fused

/* PLSIN guard-hoist: fold full-tile N (WorkGroup1 < SizeX / 48) into PostLoopFusedStore */
s_mul_hi_u32 s83, s[sgprSizeJ], 178956971          // STATIC_DIV: divisor=48
s_mul_i32 s82, s[sgprSizeJ], 178956971             // tmp = dividend * magic
s_lshr_b64 s[82:83], s[82:83], 33                  // tmp = (dividend * magic) >> shift
s_mov_b32 s81, s82                                 // quotient
s_cmp_lt_u32 s[sgprWorkGroup1], s81                // full-tile in N ?
s_cselect_b32 s[sgprPostLoopFusedStore], s[sgprPostLoopFusedStore], 0 // partial N tile -> not fused
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
s_sub_u32 s85, s[sgprOrigLoopCounter], s[sgprLoopCounterL]
s_add_u32 s85, s85, 0
s_lshl_b32 s85, s85, 12
s_mul_i32 s84, s[sgprWorkGroup0], 327680
s_add_u32 s84, s84, s85
s_add_u32 s80, s[sgprAddressA], s84
s_addc_u32 s81, s[sgprAddressA+1], 0
s_sub_u32 s82, 327680, s85
s_mov_b32 s83, Srd127_96
v_and_b32 v156, 63, v[vgprSerial]
v_lshrrev_b32 v157, 4, v156
v_and_b32 v156, 15, v156
v_lshlrev_b32 v156, 4, v156
v_lshlrev_b32 v157, 8, v157
v_add_u32 v156, v156, v157
v_lshrrev_b32 v157, 6, v[vgprSerial]
v_mul_u32_u24 v157, 81920, v157
v_add_u32 v156, v156, v157
buffer_load_dwordx4 v[84:87], v156, s[80:83], 0 offen offset:0
buffer_load_dwordx4 v[88:91], v156, s[80:83], 0 offen offset:1024
s_waitcnt vmcnt(0)                                 // n512 register operands ready
ds_read_b128 v[100:103], v72 offset:0              // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[104:107], v74 offset:0              // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[108:111], v72 offset:2048           // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[112:115], v74 offset:2048           // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[116:119], v72 offset:4096           // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[120:123], v74 offset:4096           // SubtileB[2, 0] subIterK=0 read=1
v_and_b32 v77, 0xfffffffc, v78
ds_read_b32 v148, v77 offset:0                     // aligned compact K-half scale group
ds_read_b32 v149, v77 offset:4                     // aligned compact K-half scale group
ds_read_b32 v152, v82 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
ds_read_b32 v153, v82 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
s_cmp_le_u32 s[sgprLoopCounterL], 1                // LoopCounter LE 1?
s_cbranch_scc0 label_NoBranch_0                    // Only branch on scc1
// skip to NLL (long)
s_getpc_b64 s[80:81]                               // addr of next instr
s_add_i32 s82, label_SkipToNLL, 4                  // target branch offset
s_add_u32 s80, s80, s82                            // add target branch offset
s_addc_u32 s81, s81, 0                             // add high and carry
s_setpc_b64 s[80:81]                               // branch to label_SkipToNLL
label_NoBranch_0:
s_cmp_le_u32 s[sgprLoopCounterL], 2                // LoopCounter LE 2?
s_cbranch_scc0 label_NoBranch_2                    // Only branch on scc1
// skip to NGLL (long)
s_getpc_b64 s[80:81]                               // addr of next instr
s_add_i32 s82, label_SkipToNGLL, 4                 // target branch offset
s_add_u32 s80, s80, s82                            // add target branch offset
s_addc_u32 s81, s81, 0                             // add high and carry
s_setpc_b64 s[80:81]                               // branch to label_SkipToNGLL
label_NoBranch_2:
/* PRELOOP end */
/* MAINLOOP */
.align 16
label_LoopBeginL:
/* MAINLOOP_C0 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_and_b32 v77, 3, v78
v_lshlrev_b32 v77, 3, v77
v_lshrrev_b32 v148, v77, v148                      // compact scale lane-byte selector
v_lshrrev_b32 v149, v77, v149                      // compact scale lane-byte selector
v_perm_b32 v152, v153, v152, v81                   // scaleMXSB[group0]: start-parity byte fix-up
v_perm_b32 v153, v153, v153, v81                   // scaleMXSB[group1]: start-parity byte fix-up
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[84:91], v[100:107], acc[0:3], v148, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
s_sub_u32 s85, s[sgprOrigLoopCounter], s[sgprLoopCounterL]
s_add_u32 s85, s85, 0
s_lshl_b32 s85, s85, 12
s_mul_i32 s84, s[sgprWorkGroup0], 327680
s_add_u32 s84, s84, s85
s_add_u32 s80, s[sgprAddressA], s84
s_addc_u32 s81, s[sgprAddressA+1], 0
s_sub_u32 s82, 327680, s85
s_mov_b32 s83, Srd127_96
v_and_b32 v156, 63, v[vgprSerial]
v_lshrrev_b32 v157, 4, v156
v_and_b32 v156, 15, v156
v_lshlrev_b32 v156, 4, v156
v_lshlrev_b32 v157, 8, v157
v_add_u32 v156, v156, v157
v_lshrrev_b32 v157, 6, v[vgprSerial]
v_mul_u32_u24 v157, 81920, v157
v_add_u32 v156, v156, v157
buffer_load_dwordx4 v[92:95], v156, s[80:83], 0 offen offset:2048
buffer_load_dwordx4 v[96:99], v156, s[80:83], 0 offen offset:3072
s_waitcnt vmcnt(0)                                 // n512 register operands ready
ds_read_b128 v[124:127], v72 offset:6144           // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[128:131], v74 offset:6144           // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[132:135], v72 offset:8192           // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[136:139], v74 offset:8192           // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[84:91], v[108:115], acc[4:7], v148, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
ds_read_b128 v[140:143], v72 offset:10240          // SubtileB[2, 1] subIterK=0 read=0
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096           // A: advance SRD by 4096 bytes
ds_read_b128 v[144:147], v74 offset:10240          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
/* Emit code to swap A GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v71, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v71, s[sgprSrdB:sgprSrdB+3], s78 offen offset:0 lds // grBaseId = 1, i= 0
/* Scale SRD update: MXSA += 8 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 8        // MXSA: advance SRD by 8 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
s_sub_u32 s[sgprSrdMXSA+2], s[sgprSrdMXSA+2], 8    // shrink num_records in lock-step with base advance
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v76, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[84:91], v[116:123], acc[8:11], v148, v153 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[92:99], v[124:131], acc[0:3], v149, v152 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v3, v3, v68
v_xor_b32 v69, v69, v70
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v72, v72, v73
v_xor_b32 v74, v74, v75
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v78, v78, v79
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v82, v82, v83
s_sub_u32 s85, s[sgprOrigLoopCounter], s[sgprLoopCounterL]
s_add_u32 s85, s85, 1
s_lshl_b32 s85, s85, 12
s_mul_i32 s84, s[sgprWorkGroup0], 327680
s_add_u32 s84, s84, s85
s_add_u32 s80, s[sgprAddressA], s84
s_addc_u32 s81, s[sgprAddressA+1], 0
s_sub_u32 s82, 327680, s85
s_mov_b32 s83, Srd127_96
v_and_b32 v156, 63, v[vgprSerial]
v_lshrrev_b32 v157, 4, v156
v_and_b32 v156, 15, v156
v_lshlrev_b32 v156, 4, v156
v_lshlrev_b32 v157, 8, v157
v_add_u32 v156, v156, v157
v_lshrrev_b32 v157, 6, v[vgprSerial]
v_mul_u32_u24 v157, 81920, v157
v_add_u32 v156, v156, v157
buffer_load_dwordx4 v[84:87], v156, s[80:83], 0 offen offset:0
buffer_load_dwordx4 v[88:91], v156, s[80:83], 0 offen offset:1024
s_waitcnt vmcnt(0)                                 // n512 register operands ready
ds_read_b128 v[100:103], v72 offset:0              // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[104:107], v74 offset:0              // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[108:111], v72 offset:2048           // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[112:115], v74 offset:2048           // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[116:119], v72 offset:4096           // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[120:123], v74 offset:4096           // SubtileB[2, 0] subIterK=0 read=1
v_and_b32 v77, 0xfffffffc, v78
ds_read_b32 v150, v77 offset:0                     // aligned compact K-half scale group
ds_read_b32 v151, v77 offset:4                     // aligned compact K-half scale group
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[92:99], v[132:139], acc[4:7], v149, v152 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
ds_read_b32 v154, v82 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b32 v155, v82 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
/* Emit code to swap MXSB GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v80, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
s_barrier                                          // Barrier
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6016
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v71, s[sgprSrdB:sgprSrdB+3], 0 offen offset:128 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8064
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v71, s[sgprSrdB:sgprSrdB+3], s78 offen offset:128 lds // grBaseId = 3, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[92:99], v[140:147], acc[8:11], v149, v153 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
/* MAINLOOP_C0 end */
s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], 1 // dec counterL (copy 0)
s_cmp_eq_u32 s[sgprLoopCounterL], 2                // counterL == 2? (copy 0 exit)
s_cbranch_scc0 label_NoBranch_6                    // Only branch on scc1
// copy 0 exit → NGLL_C0 (long)
s_getpc_b64 s[80:81]                               // addr of next instr
s_add_i32 s82, label_ExitC0, 4                     // target branch offset
s_add_u32 s80, s80, s82                            // add target branch offset
s_addc_u32 s81, s81, 0                             // add high and carry
s_setpc_b64 s[80:81]                               // branch to label_ExitC0
label_NoBranch_6:
/* MAINLOOP_C1 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_and_b32 v77, 3, v78
v_lshlrev_b32 v77, 3, v77
v_lshrrev_b32 v150, v77, v150                      // compact scale lane-byte selector
v_lshrrev_b32 v151, v77, v151                      // compact scale lane-byte selector
v_perm_b32 v154, v155, v154, v81                   // scaleMXSB[group0]: start-parity byte fix-up
v_perm_b32 v155, v155, v155, v81                   // scaleMXSB[group1]: start-parity byte fix-up
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[84:91], v[100:107], acc[0:3], v150, v154 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
s_sub_u32 s85, s[sgprOrigLoopCounter], s[sgprLoopCounterL]
s_add_u32 s85, s85, 0
s_lshl_b32 s85, s85, 12
s_mul_i32 s84, s[sgprWorkGroup0], 327680
s_add_u32 s84, s84, s85
s_add_u32 s80, s[sgprAddressA], s84
s_addc_u32 s81, s[sgprAddressA+1], 0
s_sub_u32 s82, 327680, s85
s_mov_b32 s83, Srd127_96
v_and_b32 v156, 63, v[vgprSerial]
v_lshrrev_b32 v157, 4, v156
v_and_b32 v156, 15, v156
v_lshlrev_b32 v156, 4, v156
v_lshlrev_b32 v157, 8, v157
v_add_u32 v156, v156, v157
v_lshrrev_b32 v157, 6, v[vgprSerial]
v_mul_u32_u24 v157, 81920, v157
v_add_u32 v156, v156, v157
buffer_load_dwordx4 v[92:95], v156, s[80:83], 0 offen offset:2048
buffer_load_dwordx4 v[96:99], v156, s[80:83], 0 offen offset:3072
s_waitcnt vmcnt(0)                                 // n512 register operands ready
ds_read_b128 v[124:127], v72 offset:6144           // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[128:131], v74 offset:6144           // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[132:135], v72 offset:8192           // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[136:139], v74 offset:8192           // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[84:91], v[108:115], acc[4:7], v150, v154 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
ds_read_b128 v[140:143], v72 offset:10240          // SubtileB[2, 1] subIterK=0 read=0
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096           // A: advance SRD by 4096 bytes
ds_read_b128 v[144:147], v74 offset:10240          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
/* Emit code to swap A GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v71, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v71, s[sgprSrdB:sgprSrdB+3], s78 offen offset:0 lds // grBaseId = 1, i= 0
/* Scale SRD update: MXSA += 8 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 8        // MXSA: advance SRD by 8 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
s_sub_u32 s[sgprSrdMXSA+2], s[sgprSrdMXSA+2], 8    // shrink num_records in lock-step with base advance
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v76, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[84:91], v[116:123], acc[8:11], v150, v155 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[92:99], v[124:131], acc[0:3], v151, v154 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v3, v3, v68
v_xor_b32 v69, v69, v70
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v72, v72, v73
v_xor_b32 v74, v74, v75
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v78, v78, v79
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v82, v82, v83
s_sub_u32 s85, s[sgprOrigLoopCounter], s[sgprLoopCounterL]
s_add_u32 s85, s85, 1
s_lshl_b32 s85, s85, 12
s_mul_i32 s84, s[sgprWorkGroup0], 327680
s_add_u32 s84, s84, s85
s_add_u32 s80, s[sgprAddressA], s84
s_addc_u32 s81, s[sgprAddressA+1], 0
s_sub_u32 s82, 327680, s85
s_mov_b32 s83, Srd127_96
v_and_b32 v156, 63, v[vgprSerial]
v_lshrrev_b32 v157, 4, v156
v_and_b32 v156, 15, v156
v_lshlrev_b32 v156, 4, v156
v_lshlrev_b32 v157, 8, v157
v_add_u32 v156, v156, v157
v_lshrrev_b32 v157, 6, v[vgprSerial]
v_mul_u32_u24 v157, 81920, v157
v_add_u32 v156, v156, v157
buffer_load_dwordx4 v[84:87], v156, s[80:83], 0 offen offset:0
buffer_load_dwordx4 v[88:91], v156, s[80:83], 0 offen offset:1024
s_waitcnt vmcnt(0)                                 // n512 register operands ready
ds_read_b128 v[100:103], v72 offset:0              // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[104:107], v74 offset:0              // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[108:111], v72 offset:2048           // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[112:115], v74 offset:2048           // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[116:119], v72 offset:4096           // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[120:123], v74 offset:4096           // SubtileB[2, 0] subIterK=0 read=1
v_and_b32 v77, 0xfffffffc, v78
ds_read_b32 v148, v77 offset:0                     // aligned compact K-half scale group
ds_read_b32 v149, v77 offset:4                     // aligned compact K-half scale group
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[92:99], v[132:139], acc[4:7], v151, v154 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
ds_read_b32 v152, v82 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b32 v153, v82 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
/* Emit code to swap MXSB GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v80, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
s_barrier                                          // Barrier
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6016
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v71, s[sgprSrdB:sgprSrdB+3], 0 offen offset:128 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8064
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v71, s[sgprSrdB:sgprSrdB+3], s78 offen offset:128 lds // grBaseId = 3, i= 0
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[92:99], v[140:147], acc[8:11], v151, v155 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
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
s_cbranch_scc1 label_NoBranch_8                    // Only branch on scc0
// not eligible -> not fused (long)
s_getpc_b64 s[80:81]                               // addr of next instr
s_add_i32 s82, label_NGLL_C1_PlainNGLL, 4          // target branch offset
s_add_u32 s80, s80, s82                            // add target branch offset
s_addc_u32 s81, s81, 0                             // add high and carry
s_setpc_b64 s[80:81]                               // branch to label_NGLL_C1_PlainNGLL
label_NoBranch_8:
/* NGLL_C1_PostLoopInitInNGLL */
/* NGLL_C1_INIT start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_and_b32 v77, 3, v78
v_lshlrev_b32 v77, 3, v77
v_lshrrev_b32 v148, v77, v148                      // compact scale lane-byte selector
v_lshrrev_b32 v149, v77, v149                      // compact scale lane-byte selector
v_perm_b32 v152, v153, v152, v81                   // scaleMXSB[group0]: start-parity byte fix-up
v_perm_b32 v153, v153, v153, v81                   // scaleMXSB[group1]: start-parity byte fix-up
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[84:91], v[100:107], acc[0:3], v148, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
/* computeStoreVgprs */
v_lshrrev_b32 v8, 6, v[vgprSerial]                 // 8 = Serial / 64
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
s_sub_u32 s85, s[sgprOrigLoopCounter], s[sgprLoopCounterL]
s_add_u32 s85, s85, 0
s_lshl_b32 s85, s85, 12
s_mul_i32 s84, s[sgprWorkGroup0], 327680
s_add_u32 s84, s84, s85
s_add_u32 s80, s[sgprAddressA], s84
s_addc_u32 s81, s[sgprAddressA+1], 0
s_sub_u32 s82, 327680, s85
s_mov_b32 s83, Srd127_96
v_and_b32 v156, 63, v[vgprSerial]
v_lshrrev_b32 v157, 4, v156
v_and_b32 v156, 15, v156
v_lshlrev_b32 v156, 4, v156
v_lshlrev_b32 v157, 8, v157
v_add_u32 v156, v156, v157
v_lshrrev_b32 v157, 6, v[vgprSerial]
v_mul_u32_u24 v157, 81920, v157
v_add_u32 v156, v156, v157
buffer_load_dwordx4 v[92:95], v156, s[80:83], 0 offen offset:2048
buffer_load_dwordx4 v[96:99], v156, s[80:83], 0 offen offset:3072
s_waitcnt vmcnt(0)                                 // n512 register operands ready
ds_read_b128 v[124:127], v72 offset:6144           // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[128:131], v74 offset:6144           // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[132:135], v72 offset:8192           // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[136:139], v74 offset:8192           // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[84:91], v[108:115], acc[4:7], v148, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_lshrrev_b32 v9, 2, v8                            // 9 = 8 / 4
v_mul_lo_u32 v5, 48, v9                            // wave coordination offset 1
ds_read_b128 v[140:143], v72 offset:10240          // SubtileB[2, 1] subIterK=0 read=0
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096           // A: advance SRD by 4096 bytes
ds_read_b128 v[144:147], v74 offset:10240          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
/* Emit code to swap A GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Scale SRD update: MXSA += 8 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 8        // MXSA: advance SRD by 8 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
s_sub_u32 s[sgprSrdMXSA+2], s[sgprSrdMXSA+2], 8    // shrink num_records in lock-step with base advance
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[84:91], v[116:123], acc[8:11], v148, v153 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_and_b32 v9, 15, v[vgprSerial]                    // v9 = v[vgprSerial] % 16
v_add_lshl_u32 v5, v9, v5, 0                       // coordination 1 = vwB *(wave_id1 + tid1)
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[92:99], v[124:131], acc[0:3], v149, v152 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mul_lo_u32 v6, v5, s[sgprStrideC1J]              //  offset 1
v_mul_lo_u32 v7, v5, s[sgprStrideD1J]              //  offset 1
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v3, v3, v68
v_xor_b32 v69, v69, v70
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v72, v72, v73
v_xor_b32 v74, v74, v75
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v78, v78, v79
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v82, v82, v83
s_sub_u32 s85, s[sgprOrigLoopCounter], s[sgprLoopCounterL]
s_add_u32 s85, s85, 1
s_lshl_b32 s85, s85, 12
s_mul_i32 s84, s[sgprWorkGroup0], 327680
s_add_u32 s84, s84, s85
s_add_u32 s80, s[sgprAddressA], s84
s_addc_u32 s81, s[sgprAddressA+1], 0
s_sub_u32 s82, 327680, s85
s_mov_b32 s83, Srd127_96
v_and_b32 v156, 63, v[vgprSerial]
v_lshrrev_b32 v157, 4, v156
v_and_b32 v156, 15, v156
v_lshlrev_b32 v156, 4, v156
v_lshlrev_b32 v157, 8, v157
v_add_u32 v156, v156, v157
v_lshrrev_b32 v157, 6, v[vgprSerial]
v_mul_u32_u24 v157, 81920, v157
v_add_u32 v156, v156, v157
buffer_load_dwordx4 v[84:87], v156, s[80:83], 0 offen offset:0
buffer_load_dwordx4 v[88:91], v156, s[80:83], 0 offen offset:1024
s_waitcnt vmcnt(0)                                 // n512 register operands ready
ds_read_b128 v[100:103], v72 offset:0              // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[104:107], v74 offset:0              // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[108:111], v72 offset:2048           // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[112:115], v74 offset:2048           // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[116:119], v72 offset:4096           // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[120:123], v74 offset:4096           // SubtileB[2, 0] subIterK=0 read=1
v_and_b32 v77, 0xfffffffc, v78
ds_read_b32 v150, v77 offset:0                     // aligned compact K-half scale group
ds_read_b32 v151, v77 offset:4                     // aligned compact K-half scale group
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[92:99], v[132:139], acc[4:7], v149, v152 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_and_b32 v9, 3, v8                                // v9 = v8 % 4
v_lshlrev_b32 v9, 4, v9                            // wave coordination offset 0
ds_read_b32 v154, v82 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b32 v155, v82 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
/* Emit code to swap MXSB GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[92:99], v[140:147], acc[8:11], v149, v153 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
v_and_b32 v4, 63, v[vgprSerial]                    // v4 = v[vgprSerial] % 64
v_lshrrev_b32 v4, 4, v4                            // 4 = 4 / 16
/* NGLL_C1_INIT end */
v_lshlrev_b32 v4, 2, v4                            // thread0 * continuous_output
v_add_lshl_u32 v4, v9, v4, 0                       // coordination 0 = vwA *(wave_id0 + tid0)
s_mul_i32 s79, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v4, s79, v4                              // coord 0 = (tid0/MI_m)*4 + waveG0*MIB_m + MT0*SG0
s_mul_i32 s79, 48, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v5, s79, v5                              // coord 1 = (tid0%MI_m) + waveG1*MIB_n + MT1*SG1
s_branch label_NGLL_C1_PostInitNGLL                // PostLoopStoreInNll: PostLoopInitInNGLL done, skip plainNGLL
label_NGLL_C1_PlainNGLL:
/* NGLL_C1 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_and_b32 v77, 3, v78
v_lshlrev_b32 v77, 3, v77
v_lshrrev_b32 v148, v77, v148                      // compact scale lane-byte selector
v_lshrrev_b32 v149, v77, v149                      // compact scale lane-byte selector
v_perm_b32 v152, v153, v152, v81                   // scaleMXSB[group0]: start-parity byte fix-up
v_perm_b32 v153, v153, v153, v81                   // scaleMXSB[group1]: start-parity byte fix-up
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[84:91], v[100:107], acc[0:3], v148, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
s_sub_u32 s85, s[sgprOrigLoopCounter], s[sgprLoopCounterL]
s_add_u32 s85, s85, 0
s_lshl_b32 s85, s85, 12
s_mul_i32 s84, s[sgprWorkGroup0], 327680
s_add_u32 s84, s84, s85
s_add_u32 s80, s[sgprAddressA], s84
s_addc_u32 s81, s[sgprAddressA+1], 0
s_sub_u32 s82, 327680, s85
s_mov_b32 s83, Srd127_96
v_and_b32 v156, 63, v[vgprSerial]
v_lshrrev_b32 v157, 4, v156
v_and_b32 v156, 15, v156
v_lshlrev_b32 v156, 4, v156
v_lshlrev_b32 v157, 8, v157
v_add_u32 v156, v156, v157
v_lshrrev_b32 v157, 6, v[vgprSerial]
v_mul_u32_u24 v157, 81920, v157
v_add_u32 v156, v156, v157
buffer_load_dwordx4 v[92:95], v156, s[80:83], 0 offen offset:2048
buffer_load_dwordx4 v[96:99], v156, s[80:83], 0 offen offset:3072
s_waitcnt vmcnt(0)                                 // n512 register operands ready
ds_read_b128 v[124:127], v72 offset:6144           // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[128:131], v74 offset:6144           // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[132:135], v72 offset:8192           // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[136:139], v74 offset:8192           // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[84:91], v[108:115], acc[4:7], v148, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
ds_read_b128 v[140:143], v72 offset:10240          // SubtileB[2, 1] subIterK=0 read=0
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096           // A: advance SRD by 4096 bytes
ds_read_b128 v[144:147], v74 offset:10240          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
/* Emit code to swap A GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Scale SRD update: MXSA += 8 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 8        // MXSA: advance SRD by 8 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
s_sub_u32 s[sgprSrdMXSA+2], s[sgprSrdMXSA+2], 8    // shrink num_records in lock-step with base advance
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[84:91], v[116:123], acc[8:11], v148, v153 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[92:99], v[124:131], acc[0:3], v149, v152 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v3, v3, v68
v_xor_b32 v69, v69, v70
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v72, v72, v73
v_xor_b32 v74, v74, v75
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v78, v78, v79
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v82, v82, v83
s_sub_u32 s85, s[sgprOrigLoopCounter], s[sgprLoopCounterL]
s_add_u32 s85, s85, 1
s_lshl_b32 s85, s85, 12
s_mul_i32 s84, s[sgprWorkGroup0], 327680
s_add_u32 s84, s84, s85
s_add_u32 s80, s[sgprAddressA], s84
s_addc_u32 s81, s[sgprAddressA+1], 0
s_sub_u32 s82, 327680, s85
s_mov_b32 s83, Srd127_96
v_and_b32 v156, 63, v[vgprSerial]
v_lshrrev_b32 v157, 4, v156
v_and_b32 v156, 15, v156
v_lshlrev_b32 v156, 4, v156
v_lshlrev_b32 v157, 8, v157
v_add_u32 v156, v156, v157
v_lshrrev_b32 v157, 6, v[vgprSerial]
v_mul_u32_u24 v157, 81920, v157
v_add_u32 v156, v156, v157
buffer_load_dwordx4 v[84:87], v156, s[80:83], 0 offen offset:0
buffer_load_dwordx4 v[88:91], v156, s[80:83], 0 offen offset:1024
s_waitcnt vmcnt(0)                                 // n512 register operands ready
ds_read_b128 v[100:103], v72 offset:0              // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[104:107], v74 offset:0              // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[108:111], v72 offset:2048           // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[112:115], v74 offset:2048           // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[116:119], v72 offset:4096           // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[120:123], v74 offset:4096           // SubtileB[2, 0] subIterK=0 read=1
v_and_b32 v77, 0xfffffffc, v78
ds_read_b32 v150, v77 offset:0                     // aligned compact K-half scale group
ds_read_b32 v151, v77 offset:4                     // aligned compact K-half scale group
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[92:99], v[132:139], acc[4:7], v149, v152 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
ds_read_b32 v154, v82 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b32 v155, v82 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
/* Emit code to swap MXSB GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[92:99], v[140:147], acc[8:11], v149, v153 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
/* NGLL_C1 end */
label_NGLL_C1_PostInitNGLL:
/* NLL_C1 */

/* PostLoopStoreInNll front guard: FUSED iff (no tail) && beta==0 && full-tile, else PLAIN */

/* Fused-store guard: FULL eligibility hoisted (no-tail && beta==0 && full-tile(M,N) && SK-owner && alpha==1 && SAV==null) -> PostLoopFusedStore, else -> label_NLL_C1_PlainNLL */
s_cmp_eq_u32 s[sgprPostLoopFusedStore], 1          // fused guard: hoisted full eligibility == 1?
s_cbranch_scc1 label_NoBranch_10                   // Only branch on scc0
// not eligible -> not fused (long)
s_getpc_b64 s[80:81]                               // addr of next instr
s_add_i32 s82, label_NLL_C1_PlainNLL, 4            // target branch offset
s_add_u32 s80, s80, s82                            // add target branch offset
s_addc_u32 s81, s81, 0                             // add high and carry
s_setpc_b64 s[80:81]                               // branch to label_NLL_C1_PlainNLL
label_NoBranch_10:
/* NLL_C1_FUSED start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_and_b32 v77, 3, v78
v_lshlrev_b32 v77, 3, v77
v_lshrrev_b32 v150, v77, v150                      // compact scale lane-byte selector
v_lshrrev_b32 v151, v77, v151                      // compact scale lane-byte selector
v_perm_b32 v154, v155, v154, v81                   // scaleMXSB[group0]: start-parity byte fix-up
v_perm_b32 v155, v155, v155, v81                   // scaleMXSB[group1]: start-parity byte fix-up
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[84:91], v[100:107], acc[0:3], v150, v154 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
.set sgprSrdD, 64
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
s_sub_u32 s85, s[sgprOrigLoopCounter], s[sgprLoopCounterL]
s_add_u32 s85, s85, 1
s_lshl_b32 s85, s85, 12
s_mul_i32 s84, s[sgprWorkGroup0], 327680
s_add_u32 s84, s84, s85
s_add_u32 s80, s[sgprAddressA], s84
s_addc_u32 s81, s[sgprAddressA+1], 0
s_sub_u32 s82, 327680, s85
s_mov_b32 s83, Srd127_96
v_and_b32 v156, 63, v[vgprSerial]
v_lshrrev_b32 v157, 4, v156
v_and_b32 v156, 15, v156
v_lshlrev_b32 v156, 4, v156
v_lshlrev_b32 v157, 8, v157
v_add_u32 v156, v156, v157
v_lshrrev_b32 v157, 6, v[vgprSerial]
v_mul_u32_u24 v157, 81920, v157
v_add_u32 v156, v156, v157
buffer_load_dwordx4 v[92:95], v156, s[80:83], 0 offen offset:2048
buffer_load_dwordx4 v[96:99], v156, s[80:83], 0 offen offset:3072
s_waitcnt vmcnt(0)                                 // n512 register operands ready
ds_read_b128 v[124:127], v72 offset:6144           // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[128:131], v74 offset:6144           // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[132:135], v72 offset:8192           // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[136:139], v74 offset:8192           // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[84:91], v[108:115], acc[4:7], v150, v154 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
s_nop 1                                            // alpha >= numSgprPreload, wait for kern args before
ds_read_b128 v[140:143], v72 offset:10240          // SubtileB[2, 1] subIterK=0 read=0
ds_read_b128 v[144:147], v74 offset:10240          // SubtileB[2, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[84:91], v[116:123], acc[8:11], v150, v155 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
s_and_b32 s58, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[92:99], v[124:131], acc[0:3], v151, v154 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_cmp_eq_u32 s58, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_RegularSrdInitializationDFused2
s_branch label_GeneralBatchedGemmSrdInitiationDFused2 // General Batched GEMM, Srd initialized to 0
label_RegularSrdInitializationDFused2:  /// Regular SRD initialization for non-General Batched GEMM for D
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], s[sgprAddressD+0:sgprAddressD+0+1] // init SRD base address
s_branch label_GeneralBatchedGemmSrdInitiationDFused2_End
label_GeneralBatchedGemmSrdInitiationDFused2:  /// Handling General Batched GEMM SRD initialization
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], 0            // init SRD to 0
label_GeneralBatchedGemmSrdInitiationDFused2_End:  /// End of handling General Batched GEMM SRD initialization
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v3, v3, v68
v_xor_b32 v69, v69, v70
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v72, v72, v73
v_xor_b32 v74, v74, v75
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v78, v78, v79
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[92:99], v[132:139], acc[4:7], v151, v154 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
s_mov_b32 s[sgprSrdD+2], BufferOOB
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v82, v82, v83
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[92:99], v[140:147], acc[8:11], v151, v155 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_mov_b32 s[sgprSrdD+3], Srd127_96                 // Set bits 127_96 in post-loop SRD
/* NLL_C1_FUSED end */


s_mul_i32 s70, MT1, s[sgprWorkGroup1]              // <- wg1*MT1
s_and_b32 s69, s[sgprGSU], 0xfff                   // Restore GSU
s_mul_hi_u32 s69, s70, s[sgprStrideD1J]            // ScaleD s70 by Stride
s_mul_i32 s68, s70, s[sgprStrideD1J]               // ScaleD s70 by Stride
s_lshl_b64 s[68:69], s[68:69], s[sgprGSULog2BpeD]  // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s69       // add hi to SRD

s_and_b32 s69, s[sgprGSU], 0xfff                   // Restore GSU
/* PostLoopStoreInNll 4d-3a: beta0/NonEdge D store inside FUSED NLL */
.set vgprValuC, 8
.set sgprAddressScaleA, 52
.set sgprAddressScaleB, 54
.set sgprAddressScaleAlphaVec, 56
.set sgprAddressBias, 60
.set sgprBiasType, 62
.set sgprBiasStride, 63
/* Check if custom structure pointer is null */
s_and_b32 s58, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s58, 2                                // ArgType == 2 ?
s_cbranch_scc1 label_LoadExternalEpilogueStruct_1  // branch if ArgType == 2
s_load_dwordx4 s[52:55], s[sgprKernArgAddress:sgprKernArgAddress+1], 120 // 120
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 136 // 136
s_load_dwordx4 s[60:63], s[sgprKernArgAddress:sgprKernArgAddress+1], 144 // 144
s_branch label_LoadExternalEpilogueStructEnd_1
label_LoadExternalEpilogueStruct_1:
s_load_dwordx4 s[52:55], s[sgprKernArgAddress:sgprKernArgAddress+1], 144 // 144
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 176 // 176
s_load_dwordx4 s[60:63], s[sgprKernArgAddress:sgprKernArgAddress+1], 184 // 184
label_LoadExternalEpilogueStructEnd_1:
s_cmp_eq_u32 s69, 1                                // GSU == 1 ?
s_cbranch_scc0 label_StridedBatchedGemmLoadDFused2
s_and_b32 s58, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s58, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc1 label_GeneralBatchedGemmLoadDFused2
label_StridedBatchedGemmLoadDFused2:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s69, s[sgprWorkGroup2], s[sgprStrideDK] // ScaleD s[sgprWorkGroup2] by Stride
s_mul_i32 s68, s[sgprWorkGroup2], s[sgprStrideDK]  // ScaleD s[sgprWorkGroup2] by Stride
s_lshl_b64 s[68:69], s[68:69], s[sgprGSULog2BpeD]  // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s69       // add hi to SRD
s_branch label_GeneralBatchedGemmLoadDFused2_End
label_GeneralBatchedGemmLoadDFused2:  /// Computing the Batch Matrix's base address for General Batched GEMM
s_mul_i32 s68, 8, s[sgprWorkGroup2]                // Compute stride in bytes into Pointer Array
s_add_u32 s68, s68, s[sgprAddressD+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s69, s[sgprAddressD+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[68:69], s[68:69], 0               // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for the Matrix Address Load from the Pointer Array
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // Offsetting within the Batch Matrix [Lower half of address]
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s69       // Offsetting within the Batch Matrix [Higher half of address]
s_load_dwordx2 s[68:69], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xa0 // Load batchOffsetD from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // Add matrix address to SRD (low)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s69       // Add matrix address to SRD (high)
label_GeneralBatchedGemmLoadDFused2_End:  /// End of label GeneralBatchedGemmLoadDFused2

s_waitcnt 0                                        // PostLoopStoreInNll: drain NLL DS/global traffic before fused store
/* PostLoopStoreInNll init-hoist: reuse coord0/1/coutRowPtrD from PostLoopInitInNGLL */

/* PLSIN numIter<PGR: refill hoisted store coords when NGLL was skipped */
s_lshr_b32 s58, s[sgprSizesSum+0], 0x8             // numIter = SizesSum / DepthU
s_cmp_ge_u32 s58, 2                                // numIter >= PGR? (NGLL ran -> hoisted coords valid)
s_cbranch_scc1 label_PLSIN_coordsValid             // coords already computed by NGLL init-hoist -> skip recompute
/* computeStoreVgprs */
v_lshrrev_b32 v9, 6, v[vgprSerial]                 // 9 = Serial / 64
v_lshrrev_b32 v10, 2, v9                           // 10 = 9 / 4
v_mul_lo_u32 v5, 48, v10                           // wave coordination offset 1
v_and_b32 v10, 15, v[vgprSerial]                   // v10 = v[vgprSerial] % 16
v_add_lshl_u32 v5, v10, v5, 0                      // coordination 1 = vwB *(wave_id1 + tid1)
v_mul_lo_u32 v6, v5, s[sgprStrideC1J]              //  offset 1
v_mul_lo_u32 v7, v5, s[sgprStrideD1J]              //  offset 1
v_and_b32 v10, 3, v9                               // v10 = v9 % 4
v_lshlrev_b32 v10, 4, v10                          // wave coordination offset 0
v_and_b32 v4, 63, v[vgprSerial]                    // v4 = v[vgprSerial] % 64
v_lshrrev_b32 v4, 4, v4                            // 4 = 4 / 16
v_lshlrev_b32 v4, 2, v4                            // thread0 * continuous_output
v_add_lshl_u32 v4, v10, v4, 0                      // coordination 0 = vwA *(wave_id0 + tid0)
s_mul_i32 s58, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v4, s58, v4                              // coord 0 = (tid0/MI_m)*4 + waveG0*MIB_m + MT0*SG0
s_mul_i32 s58, 48, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v5, s58, v5                              // coord 1 = (tid0%MI_m) + waveG1*MIB_n + MT1*SG1
label_PLSIN_coordsValid:

/******************************************/
/* Global Write Elements                  */
/******************************************/
s_waitcnt lgkmcnt(0)                               // wait for 40 bytes of kern args.

/* hoisted 16bit dwordx4 store lane math (wave-invariant, once per store) */
v_and_b32 v19, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v19, 4, v19                          // lane_group = lane_id >> 4
v_lshlrev_b32 v19, 3, v19                          // vgprLaneGroupDelta = lane_group * 8
v_lshrrev_b32 v18, 3, v19                          // lane_group = vgprLaneGroupDelta >> 3
v_and_b32 v18, 1, v18                              // lane_group & 1
v_mul_lo_u32 v18, v18, 24                          // (lane_group&1)*12 rows = permlane16 row-byte delta
label_GW_B0_OptNLL_SB_1:
label_GW_B0_FD0_OptNLL_SB_1:
label_GW_B0_FD0_VW4_OptNLL_SB_Then_1:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=2 */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_lshl_u32 v9, v7, v4, 1                       // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=4, coord0Vgpr=4 (multiple bpe)

/* apply mask, calc new C and issue writes */

/* permlane16 row-byte delta already hoisted out of the batch preamble */

/* 16bit dwordx4: lane_group*8 already hoisted out of the batch preamble */
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v16, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v17, v16, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v16, 1, v17                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v16, v16, v19                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s68, s[sgprWorkGroup0], 128              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v16, v16, s68                            // vaddr += wg0_M_off
v_lshrrev_b32 v17, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v17, 3, v17                              // waveId0 = waveId & 3
s_mov_b32 s68, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v17, v17, s68                         // wave_M_off = waveId0 * 32
v_add_u32 v16, v16, v17                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v14, v[vgprValuC+16], v[vgprValuC+17] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v15, v[vgprValuC+18], v[vgprValuC+19] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[14:15], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N0_end_1:  /// end of N group blockIdxN=0 (M cbranch target)
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]
s_mul_i32 s68, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v16, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v17, v16, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v16, 1, v17                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v16, v16, v19                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s68, s[sgprWorkGroup0], 128              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v16, v16, s68                            // vaddr += wg0_M_off
v_lshrrev_b32 v17, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v17, 3, v17                              // waveId0 = waveId & 3
s_mov_b32 s68, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v17, v17, s68                         // wave_M_off = waveId0 * 32
v_add_u32 v16, v16, v17                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v14, v[vgprValuC+20], v[vgprValuC+21] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v15, v[vgprValuC+22], v[vgprValuC+23] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[14:15], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N1_end_1:  /// end of N group blockIdxN=1 (M cbranch target)
label_subtile_all_stores_end_2:  /// end of all subtile NonEdge D stores
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #1 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw4)                       */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(2,0,0,0) */

/* apply mask, calc new C and issue writes */

/* permlane16 row-byte delta already hoisted out of the batch preamble */

/* 16bit dwordx4: lane_group*8 already hoisted out of the batch preamble */
v_accvgpr_read_b32 v[vgprValuC+16], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+17], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+18], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+19], acc11          // copy acc to vreg[11]
s_mul_i32 s68, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v16, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v17, v16, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v16, 1, v17                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v16, v16, v19                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s68, s[sgprWorkGroup0], 128              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v16, v16, s68                            // vaddr += wg0_M_off
v_lshrrev_b32 v17, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v17, 3, v17                              // waveId0 = waveId & 3
s_mov_b32 s68, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v17, v17, s68                         // wave_M_off = waveId0 * 32
v_add_u32 v16, v16, v17                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v14, v[vgprValuC+16], v[vgprValuC+17] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v15, v[vgprValuC+18], v[vgprValuC+19] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[14:15], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N2_end_1:  /// end of N group blockIdxN=2 (M cbranch target)
label_subtile_all_stores_end_3:  /// end of all subtile NonEdge D stores
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End_1                            // jump to end
label_GW_End_1:
.set sgprSrdD, UNDEF
.set sgprBiasStride, UNDEF
.set sgprBiasType, UNDEF
.set sgprAddressBias, UNDEF
.set sgprAddressScaleAlphaVec, UNDEF
.set sgprAddressScaleB, UNDEF
.set sgprAddressScaleA, UNDEF
// PostLoopStoreInNll: FUSED done, skip PLAIN NLL + exit paths -> label_SkipPostLoopStore (long)
s_getpc_b64 s[80:81]                               // addr of next instr
s_add_i32 s82, label_SkipPostLoopStore, 4          // target branch offset
s_add_u32 s80, s80, s82                            // add target branch offset
s_addc_u32 s81, s81, 0                             // add high and carry
s_setpc_b64 s[80:81]                               // branch to label_SkipPostLoopStore
label_NLL_C1_PlainNLL:
/* NLL_C1 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_and_b32 v77, 3, v78
v_lshlrev_b32 v77, 3, v77
v_lshrrev_b32 v150, v77, v150                      // compact scale lane-byte selector
v_lshrrev_b32 v151, v77, v151                      // compact scale lane-byte selector
v_perm_b32 v154, v155, v154, v81                   // scaleMXSB[group0]: start-parity byte fix-up
v_perm_b32 v155, v155, v155, v81                   // scaleMXSB[group1]: start-parity byte fix-up
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[84:91], v[100:107], acc[0:3], v150, v154 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
s_sub_u32 s85, s[sgprOrigLoopCounter], s[sgprLoopCounterL]
s_add_u32 s85, s85, 1
s_lshl_b32 s85, s85, 12
s_mul_i32 s84, s[sgprWorkGroup0], 327680
s_add_u32 s84, s84, s85
s_add_u32 s80, s[sgprAddressA], s84
s_addc_u32 s81, s[sgprAddressA+1], 0
s_sub_u32 s82, 327680, s85
s_mov_b32 s83, Srd127_96
v_and_b32 v156, 63, v[vgprSerial]
v_lshrrev_b32 v157, 4, v156
v_and_b32 v156, 15, v156
v_lshlrev_b32 v156, 4, v156
v_lshlrev_b32 v157, 8, v157
v_add_u32 v156, v156, v157
v_lshrrev_b32 v157, 6, v[vgprSerial]
v_mul_u32_u24 v157, 81920, v157
v_add_u32 v156, v156, v157
buffer_load_dwordx4 v[92:95], v156, s[80:83], 0 offen offset:2048
buffer_load_dwordx4 v[96:99], v156, s[80:83], 0 offen offset:3072
s_waitcnt vmcnt(0)                                 // n512 register operands ready
ds_read_b128 v[124:127], v72 offset:6144           // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[128:131], v74 offset:6144           // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[132:135], v72 offset:8192           // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[136:139], v74 offset:8192           // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[84:91], v[108:115], acc[4:7], v150, v154 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
ds_read_b128 v[140:143], v72 offset:10240          // SubtileB[2, 1] subIterK=0 read=0
ds_read_b128 v[144:147], v74 offset:10240          // SubtileB[2, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[84:91], v[116:123], acc[8:11], v150, v155 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[92:99], v[124:131], acc[0:3], v151, v154 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v3, v3, v68
v_xor_b32 v69, v69, v70
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v72, v72, v73
v_xor_b32 v74, v74, v75
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v78, v78, v79
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[92:99], v[132:139], acc[4:7], v151, v154 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v82, v82, v83
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[92:99], v[140:147], acc[8:11], v151, v155 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
/* NLL_C1 end */
label_NLL_C1_PostFusedNLL:
// skip other exit paths (long)
s_getpc_b64 s[80:81]                               // addr of next instr
s_add_i32 s82, label_SkipToEnd, 4                  // target branch offset
s_add_u32 s80, s80, s82                            // add target branch offset
s_addc_u32 s81, s81, 0                             // add high and carry
s_setpc_b64 s[80:81]                               // branch to label_SkipToEnd
label_ExitC0:
/* NGLL_C0 */

/* PostLoopStoreInNll front guard: FUSED iff (no tail) && beta==0 && full-tile, else PLAIN */

/* Fused-store guard: FULL eligibility hoisted (no-tail && beta==0 && full-tile(M,N) && SK-owner && alpha==1 && SAV==null) -> PostLoopFusedStore, else -> label_NGLL_C0_PlainNGLL */
s_cmp_eq_u32 s[sgprPostLoopFusedStore], 1          // fused guard: hoisted full eligibility == 1?
s_cbranch_scc1 label_NoBranch_12                   // Only branch on scc0
// not eligible -> not fused (long)
s_getpc_b64 s[80:81]                               // addr of next instr
s_add_i32 s82, label_NGLL_C0_PlainNGLL, 4          // target branch offset
s_add_u32 s80, s80, s82                            // add target branch offset
s_addc_u32 s81, s81, 0                             // add high and carry
s_setpc_b64 s[80:81]                               // branch to label_NGLL_C0_PlainNGLL
label_NoBranch_12:
/* NGLL_C0_PostLoopInitInNGLL */
/* NGLL_C0_INIT start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_and_b32 v77, 3, v78
v_lshlrev_b32 v77, 3, v77
v_lshrrev_b32 v150, v77, v150                      // compact scale lane-byte selector
v_lshrrev_b32 v151, v77, v151                      // compact scale lane-byte selector
v_perm_b32 v154, v155, v154, v81                   // scaleMXSB[group0]: start-parity byte fix-up
v_perm_b32 v155, v155, v155, v81                   // scaleMXSB[group1]: start-parity byte fix-up
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[84:91], v[100:107], acc[0:3], v150, v154 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
/* computeStoreVgprs */
v_lshrrev_b32 v8, 6, v[vgprSerial]                 // 8 = Serial / 64
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
s_sub_u32 s85, s[sgprOrigLoopCounter], s[sgprLoopCounterL]
s_add_u32 s85, s85, 0
s_lshl_b32 s85, s85, 12
s_mul_i32 s84, s[sgprWorkGroup0], 327680
s_add_u32 s84, s84, s85
s_add_u32 s80, s[sgprAddressA], s84
s_addc_u32 s81, s[sgprAddressA+1], 0
s_sub_u32 s82, 327680, s85
s_mov_b32 s83, Srd127_96
v_and_b32 v156, 63, v[vgprSerial]
v_lshrrev_b32 v157, 4, v156
v_and_b32 v156, 15, v156
v_lshlrev_b32 v156, 4, v156
v_lshlrev_b32 v157, 8, v157
v_add_u32 v156, v156, v157
v_lshrrev_b32 v157, 6, v[vgprSerial]
v_mul_u32_u24 v157, 81920, v157
v_add_u32 v156, v156, v157
buffer_load_dwordx4 v[92:95], v156, s[80:83], 0 offen offset:2048
buffer_load_dwordx4 v[96:99], v156, s[80:83], 0 offen offset:3072
s_waitcnt vmcnt(0)                                 // n512 register operands ready
ds_read_b128 v[124:127], v72 offset:6144           // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[128:131], v74 offset:6144           // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[132:135], v72 offset:8192           // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[136:139], v74 offset:8192           // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[84:91], v[108:115], acc[4:7], v150, v154 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_lshrrev_b32 v9, 2, v8                            // 9 = 8 / 4
v_mul_lo_u32 v5, 48, v9                            // wave coordination offset 1
ds_read_b128 v[140:143], v72 offset:10240          // SubtileB[2, 1] subIterK=0 read=0
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096           // A: advance SRD by 4096 bytes
ds_read_b128 v[144:147], v74 offset:10240          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
/* Emit code to swap A GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Scale SRD update: MXSA += 8 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 8        // MXSA: advance SRD by 8 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
s_sub_u32 s[sgprSrdMXSA+2], s[sgprSrdMXSA+2], 8    // shrink num_records in lock-step with base advance
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[84:91], v[116:123], acc[8:11], v150, v155 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
v_and_b32 v9, 15, v[vgprSerial]                    // v9 = v[vgprSerial] % 16
v_add_lshl_u32 v5, v9, v5, 0                       // coordination 1 = vwB *(wave_id1 + tid1)
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[92:99], v[124:131], acc[0:3], v151, v154 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mul_lo_u32 v6, v5, s[sgprStrideC1J]              //  offset 1
v_mul_lo_u32 v7, v5, s[sgprStrideD1J]              //  offset 1
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v3, v3, v68
v_xor_b32 v69, v69, v70
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v72, v72, v73
v_xor_b32 v74, v74, v75
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v78, v78, v79
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v82, v82, v83
s_sub_u32 s85, s[sgprOrigLoopCounter], s[sgprLoopCounterL]
s_add_u32 s85, s85, 1
s_lshl_b32 s85, s85, 12
s_mul_i32 s84, s[sgprWorkGroup0], 327680
s_add_u32 s84, s84, s85
s_add_u32 s80, s[sgprAddressA], s84
s_addc_u32 s81, s[sgprAddressA+1], 0
s_sub_u32 s82, 327680, s85
s_mov_b32 s83, Srd127_96
v_and_b32 v156, 63, v[vgprSerial]
v_lshrrev_b32 v157, 4, v156
v_and_b32 v156, 15, v156
v_lshlrev_b32 v156, 4, v156
v_lshlrev_b32 v157, 8, v157
v_add_u32 v156, v156, v157
v_lshrrev_b32 v157, 6, v[vgprSerial]
v_mul_u32_u24 v157, 81920, v157
v_add_u32 v156, v156, v157
buffer_load_dwordx4 v[84:87], v156, s[80:83], 0 offen offset:0
buffer_load_dwordx4 v[88:91], v156, s[80:83], 0 offen offset:1024
s_waitcnt vmcnt(0)                                 // n512 register operands ready
ds_read_b128 v[100:103], v72 offset:0              // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[104:107], v74 offset:0              // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[108:111], v72 offset:2048           // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[112:115], v74 offset:2048           // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[116:119], v72 offset:4096           // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[120:123], v74 offset:4096           // SubtileB[2, 0] subIterK=0 read=1
v_and_b32 v77, 0xfffffffc, v78
ds_read_b32 v148, v77 offset:0                     // aligned compact K-half scale group
ds_read_b32 v149, v77 offset:4                     // aligned compact K-half scale group
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[92:99], v[132:139], acc[4:7], v151, v154 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_and_b32 v9, 3, v8                                // v9 = v8 % 4
v_lshlrev_b32 v9, 4, v9                            // wave coordination offset 0
ds_read_b32 v152, v82 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b32 v153, v82 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
/* Emit code to swap MXSB GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[92:99], v[140:147], acc[8:11], v151, v155 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
v_and_b32 v4, 63, v[vgprSerial]                    // v4 = v[vgprSerial] % 64
v_lshrrev_b32 v4, 4, v4                            // 4 = 4 / 16
/* NGLL_C0_INIT end */
v_lshlrev_b32 v4, 2, v4                            // thread0 * continuous_output
v_add_lshl_u32 v4, v9, v4, 0                       // coordination 0 = vwA *(wave_id0 + tid0)
s_mul_i32 s79, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v4, s79, v4                              // coord 0 = (tid0/MI_m)*4 + waveG0*MIB_m + MT0*SG0
s_mul_i32 s79, 48, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v5, s79, v5                              // coord 1 = (tid0%MI_m) + waveG1*MIB_n + MT1*SG1
s_branch label_NGLL_C0_PostInitNGLL                // PostLoopStoreInNll: PostLoopInitInNGLL done, skip plainNGLL
label_NGLL_C0_PlainNGLL:
/* NGLL_C0 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_and_b32 v77, 3, v78
v_lshlrev_b32 v77, 3, v77
v_lshrrev_b32 v150, v77, v150                      // compact scale lane-byte selector
v_lshrrev_b32 v151, v77, v151                      // compact scale lane-byte selector
v_perm_b32 v154, v155, v154, v81                   // scaleMXSB[group0]: start-parity byte fix-up
v_perm_b32 v155, v155, v155, v81                   // scaleMXSB[group1]: start-parity byte fix-up
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[84:91], v[100:107], acc[0:3], v150, v154 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
s_sub_u32 s85, s[sgprOrigLoopCounter], s[sgprLoopCounterL]
s_add_u32 s85, s85, 0
s_lshl_b32 s85, s85, 12
s_mul_i32 s84, s[sgprWorkGroup0], 327680
s_add_u32 s84, s84, s85
s_add_u32 s80, s[sgprAddressA], s84
s_addc_u32 s81, s[sgprAddressA+1], 0
s_sub_u32 s82, 327680, s85
s_mov_b32 s83, Srd127_96
v_and_b32 v156, 63, v[vgprSerial]
v_lshrrev_b32 v157, 4, v156
v_and_b32 v156, 15, v156
v_lshlrev_b32 v156, 4, v156
v_lshlrev_b32 v157, 8, v157
v_add_u32 v156, v156, v157
v_lshrrev_b32 v157, 6, v[vgprSerial]
v_mul_u32_u24 v157, 81920, v157
v_add_u32 v156, v156, v157
buffer_load_dwordx4 v[92:95], v156, s[80:83], 0 offen offset:2048
buffer_load_dwordx4 v[96:99], v156, s[80:83], 0 offen offset:3072
s_waitcnt vmcnt(0)                                 // n512 register operands ready
ds_read_b128 v[124:127], v72 offset:6144           // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[128:131], v74 offset:6144           // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[132:135], v72 offset:8192           // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[136:139], v74 offset:8192           // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[84:91], v[108:115], acc[4:7], v150, v154 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
ds_read_b128 v[140:143], v72 offset:10240          // SubtileB[2, 1] subIterK=0 read=0
s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096           // A: advance SRD by 4096 bytes
ds_read_b128 v[144:147], v74 offset:10240          // SubtileB[2, 1] subIterK=0 read=1
s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0         // A: carry
/* Emit code to swap A GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]
s_add_u32 s[sgprSrdB], s[sgprSrdB], 256            // B: advance SRD by 256 bytes
s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0         // B: carry
/* Emit code to swap B GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrB], s[sgprLocalWriteBaseAddrB], s[sgprSwapB]
/* Scale SRD update: MXSA += 8 */
s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 8        // MXSA: advance SRD by 8 bytes
s_addc_u32 s[sgprSrdMXSA+1], s[sgprSrdMXSA+1], 0   // MXSA: carry
s_sub_u32 s[sgprSrdMXSA+2], s[sgprSrdMXSA+2], 8    // shrink num_records in lock-step with base advance
/* Emit code to swap MXSA GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], s[sgprSwapMXSA]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[84:91], v[116:123], acc[8:11], v150, v155 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[92:99], v[124:131], acc[0:3], v151, v154 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v3, v3, v68
v_xor_b32 v69, v69, v70
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v72, v72, v73
v_xor_b32 v74, v74, v75
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v78, v78, v79
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v82, v82, v83
s_sub_u32 s85, s[sgprOrigLoopCounter], s[sgprLoopCounterL]
s_add_u32 s85, s85, 1
s_lshl_b32 s85, s85, 12
s_mul_i32 s84, s[sgprWorkGroup0], 327680
s_add_u32 s84, s84, s85
s_add_u32 s80, s[sgprAddressA], s84
s_addc_u32 s81, s[sgprAddressA+1], 0
s_sub_u32 s82, 327680, s85
s_mov_b32 s83, Srd127_96
v_and_b32 v156, 63, v[vgprSerial]
v_lshrrev_b32 v157, 4, v156
v_and_b32 v156, 15, v156
v_lshlrev_b32 v156, 4, v156
v_lshlrev_b32 v157, 8, v157
v_add_u32 v156, v156, v157
v_lshrrev_b32 v157, 6, v[vgprSerial]
v_mul_u32_u24 v157, 81920, v157
v_add_u32 v156, v156, v157
buffer_load_dwordx4 v[84:87], v156, s[80:83], 0 offen offset:0
buffer_load_dwordx4 v[88:91], v156, s[80:83], 0 offen offset:1024
s_waitcnt vmcnt(0)                                 // n512 register operands ready
ds_read_b128 v[100:103], v72 offset:0              // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[104:107], v74 offset:0              // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[108:111], v72 offset:2048           // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[112:115], v74 offset:2048           // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[116:119], v72 offset:4096           // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[120:123], v74 offset:4096           // SubtileB[2, 0] subIterK=0 read=1
v_and_b32 v77, 0xfffffffc, v78
ds_read_b32 v148, v77 offset:0                     // aligned compact K-half scale group
ds_read_b32 v149, v77 offset:4                     // aligned compact K-half scale group
/* Scale SRD update: MXSB += 256 */
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[92:99], v[132:139], acc[4:7], v151, v154 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
ds_read_b32 v152, v82 offset:0                     // scaleMXSB[group0,K=0]: load 4B from LDS
s_add_u32 s[sgprSrdMXSB], s[sgprSrdMXSB], 256      // MXSB: advance SRD by 256 bytes
ds_read_b32 v153, v82 offset:256                   // scaleMXSB[group1,K=0]: load 4B from LDS
s_addc_u32 s[sgprSrdMXSB+1], s[sgprSrdMXSB+1], 0   // MXSB: carry
/* Emit code to swap MXSB GR m0 offsets */
s_xor_b32 s[sgprLocalWriteBaseAddrMXSB], s[sgprLocalWriteBaseAddrMXSB], s[sgprSwapMXSB]
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[92:99], v[140:147], acc[8:11], v151, v155 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
/* NGLL_C0 end */
label_NGLL_C0_PostInitNGLL:
label_SkipToNLL:
/* NLL_C0 */

/* PostLoopStoreInNll front guard: FUSED iff (no tail) && beta==0 && full-tile, else PLAIN */

/* Fused-store guard: FULL eligibility hoisted (no-tail && beta==0 && full-tile(M,N) && SK-owner && alpha==1 && SAV==null) -> PostLoopFusedStore, else -> label_NLL_C0_PlainNLL */
s_cmp_eq_u32 s[sgprPostLoopFusedStore], 1          // fused guard: hoisted full eligibility == 1?
s_cbranch_scc1 label_NoBranch_14                   // Only branch on scc0
// not eligible -> not fused (long)
s_getpc_b64 s[80:81]                               // addr of next instr
s_add_i32 s82, label_NLL_C0_PlainNLL, 4            // target branch offset
s_add_u32 s80, s80, s82                            // add target branch offset
s_addc_u32 s81, s81, 0                             // add high and carry
s_setpc_b64 s[80:81]                               // branch to label_NLL_C0_PlainNLL
label_NoBranch_14:
/* NLL_C0_FUSED start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_and_b32 v77, 3, v78
v_lshlrev_b32 v77, 3, v77
v_lshrrev_b32 v148, v77, v148                      // compact scale lane-byte selector
v_lshrrev_b32 v149, v77, v149                      // compact scale lane-byte selector
v_perm_b32 v152, v153, v152, v81                   // scaleMXSB[group0]: start-parity byte fix-up
v_perm_b32 v153, v153, v153, v81                   // scaleMXSB[group1]: start-parity byte fix-up
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[84:91], v[100:107], acc[0:3], v148, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
.set sgprSrdD, 64
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
s_sub_u32 s85, s[sgprOrigLoopCounter], s[sgprLoopCounterL]
s_add_u32 s85, s85, 1
s_lshl_b32 s85, s85, 12
s_mul_i32 s84, s[sgprWorkGroup0], 327680
s_add_u32 s84, s84, s85
s_add_u32 s80, s[sgprAddressA], s84
s_addc_u32 s81, s[sgprAddressA+1], 0
s_sub_u32 s82, 327680, s85
s_mov_b32 s83, Srd127_96
v_and_b32 v156, 63, v[vgprSerial]
v_lshrrev_b32 v157, 4, v156
v_and_b32 v156, 15, v156
v_lshlrev_b32 v156, 4, v156
v_lshlrev_b32 v157, 8, v157
v_add_u32 v156, v156, v157
v_lshrrev_b32 v157, 6, v[vgprSerial]
v_mul_u32_u24 v157, 81920, v157
v_add_u32 v156, v156, v157
buffer_load_dwordx4 v[92:95], v156, s[80:83], 0 offen offset:2048
buffer_load_dwordx4 v[96:99], v156, s[80:83], 0 offen offset:3072
s_waitcnt vmcnt(0)                                 // n512 register operands ready
ds_read_b128 v[124:127], v72 offset:6144           // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[128:131], v74 offset:6144           // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[132:135], v72 offset:8192           // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[136:139], v74 offset:8192           // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[84:91], v[108:115], acc[4:7], v148, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
s_nop 1                                            // alpha >= numSgprPreload, wait for kern args before
ds_read_b128 v[140:143], v72 offset:10240          // SubtileB[2, 1] subIterK=0 read=0
ds_read_b128 v[144:147], v74 offset:10240          // SubtileB[2, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[84:91], v[116:123], acc[8:11], v148, v153 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
s_and_b32 s58, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[92:99], v[124:131], acc[0:3], v149, v152 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_cmp_eq_u32 s58, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_RegularSrdInitializationDFused3
s_branch label_GeneralBatchedGemmSrdInitiationDFused3 // General Batched GEMM, Srd initialized to 0
label_RegularSrdInitializationDFused3:  /// Regular SRD initialization for non-General Batched GEMM for D
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], s[sgprAddressD+0:sgprAddressD+0+1] // init SRD base address
s_branch label_GeneralBatchedGemmSrdInitiationDFused3_End
label_GeneralBatchedGemmSrdInitiationDFused3:  /// Handling General Batched GEMM SRD initialization
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], 0            // init SRD to 0
label_GeneralBatchedGemmSrdInitiationDFused3_End:  /// End of handling General Batched GEMM SRD initialization
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v3, v3, v68
v_xor_b32 v69, v69, v70
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v72, v72, v73
v_xor_b32 v74, v74, v75
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v78, v78, v79
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[92:99], v[132:139], acc[4:7], v149, v152 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
s_mov_b32 s[sgprSrdD+2], BufferOOB
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v82, v82, v83
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[92:99], v[140:147], acc[8:11], v149, v153 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
s_mov_b32 s[sgprSrdD+3], Srd127_96                 // Set bits 127_96 in post-loop SRD
/* NLL_C0_FUSED end */


s_mul_i32 s70, MT1, s[sgprWorkGroup1]              // <- wg1*MT1
s_and_b32 s69, s[sgprGSU], 0xfff                   // Restore GSU
s_mul_hi_u32 s69, s70, s[sgprStrideD1J]            // ScaleD s70 by Stride
s_mul_i32 s68, s70, s[sgprStrideD1J]               // ScaleD s70 by Stride
s_lshl_b64 s[68:69], s[68:69], s[sgprGSULog2BpeD]  // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s69       // add hi to SRD

s_and_b32 s69, s[sgprGSU], 0xfff                   // Restore GSU
/* PostLoopStoreInNll 4d-3a: beta0/NonEdge D store inside FUSED NLL */
.set vgprValuC, 8
.set sgprAddressScaleA, 52
.set sgprAddressScaleB, 54
.set sgprAddressScaleAlphaVec, 56
.set sgprAddressBias, 60
.set sgprBiasType, 62
.set sgprBiasStride, 63
/* Check if custom structure pointer is null */
s_and_b32 s58, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s58, 2                                // ArgType == 2 ?
s_cbranch_scc1 label_LoadExternalEpilogueStruct_2  // branch if ArgType == 2
s_load_dwordx4 s[52:55], s[sgprKernArgAddress:sgprKernArgAddress+1], 120 // 120
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 136 // 136
s_load_dwordx4 s[60:63], s[sgprKernArgAddress:sgprKernArgAddress+1], 144 // 144
s_branch label_LoadExternalEpilogueStructEnd_2
label_LoadExternalEpilogueStruct_2:
s_load_dwordx4 s[52:55], s[sgprKernArgAddress:sgprKernArgAddress+1], 144 // 144
s_load_dwordx2 s[56:57], s[sgprKernArgAddress:sgprKernArgAddress+1], 176 // 176
s_load_dwordx4 s[60:63], s[sgprKernArgAddress:sgprKernArgAddress+1], 184 // 184
label_LoadExternalEpilogueStructEnd_2:
s_cmp_eq_u32 s69, 1                                // GSU == 1 ?
s_cbranch_scc0 label_StridedBatchedGemmLoadDFused3
s_and_b32 s58, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s58, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc1 label_GeneralBatchedGemmLoadDFused3
label_StridedBatchedGemmLoadDFused3:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s69, s[sgprWorkGroup2], s[sgprStrideDK] // ScaleD s[sgprWorkGroup2] by Stride
s_mul_i32 s68, s[sgprWorkGroup2], s[sgprStrideDK]  // ScaleD s[sgprWorkGroup2] by Stride
s_lshl_b64 s[68:69], s[68:69], s[sgprGSULog2BpeD]  // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s69       // add hi to SRD
s_branch label_GeneralBatchedGemmLoadDFused3_End
label_GeneralBatchedGemmLoadDFused3:  /// Computing the Batch Matrix's base address for General Batched GEMM
s_mul_i32 s68, 8, s[sgprWorkGroup2]                // Compute stride in bytes into Pointer Array
s_add_u32 s68, s68, s[sgprAddressD+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s69, s[sgprAddressD+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[68:69], s[68:69], 0               // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for the Matrix Address Load from the Pointer Array
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // Offsetting within the Batch Matrix [Lower half of address]
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s69       // Offsetting within the Batch Matrix [Higher half of address]
s_load_dwordx2 s[68:69], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xa0 // Load batchOffsetD from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // Add matrix address to SRD (low)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s69       // Add matrix address to SRD (high)
label_GeneralBatchedGemmLoadDFused3_End:  /// End of label GeneralBatchedGemmLoadDFused3

s_waitcnt 0                                        // PostLoopStoreInNll: drain NLL DS/global traffic before fused store
/* PostLoopStoreInNll init-hoist: reuse coord0/1/coutRowPtrD from PostLoopInitInNGLL */

/* PLSIN numIter<PGR: refill hoisted store coords when NGLL was skipped */
s_lshr_b32 s58, s[sgprSizesSum+0], 0x8             // numIter = SizesSum / DepthU
s_cmp_ge_u32 s58, 2                                // numIter >= PGR? (NGLL ran -> hoisted coords valid)
s_cbranch_scc1 label_PLSIN_coordsValid_1           // coords already computed by NGLL init-hoist -> skip recompute
/* computeStoreVgprs */
v_lshrrev_b32 v9, 6, v[vgprSerial]                 // 9 = Serial / 64
v_lshrrev_b32 v10, 2, v9                           // 10 = 9 / 4
v_mul_lo_u32 v5, 48, v10                           // wave coordination offset 1
v_and_b32 v10, 15, v[vgprSerial]                   // v10 = v[vgprSerial] % 16
v_add_lshl_u32 v5, v10, v5, 0                      // coordination 1 = vwB *(wave_id1 + tid1)
v_mul_lo_u32 v6, v5, s[sgprStrideC1J]              //  offset 1
v_mul_lo_u32 v7, v5, s[sgprStrideD1J]              //  offset 1
v_and_b32 v10, 3, v9                               // v10 = v9 % 4
v_lshlrev_b32 v10, 4, v10                          // wave coordination offset 0
v_and_b32 v4, 63, v[vgprSerial]                    // v4 = v[vgprSerial] % 64
v_lshrrev_b32 v4, 4, v4                            // 4 = 4 / 16
v_lshlrev_b32 v4, 2, v4                            // thread0 * continuous_output
v_add_lshl_u32 v4, v10, v4, 0                      // coordination 0 = vwA *(wave_id0 + tid0)
s_mul_i32 s58, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v4, s58, v4                              // coord 0 = (tid0/MI_m)*4 + waveG0*MIB_m + MT0*SG0
s_mul_i32 s58, 48, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v5, s58, v5                              // coord 1 = (tid0%MI_m) + waveG1*MIB_n + MT1*SG1
label_PLSIN_coordsValid_1:

/******************************************/
/* Global Write Elements                  */
/******************************************/
s_waitcnt lgkmcnt(0)                               // wait for 40 bytes of kern args.

/* hoisted 16bit dwordx4 store lane math (wave-invariant, once per store) */
v_and_b32 v19, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v19, 4, v19                          // lane_group = lane_id >> 4
v_lshlrev_b32 v19, 3, v19                          // vgprLaneGroupDelta = lane_group * 8
v_lshrrev_b32 v18, 3, v19                          // lane_group = vgprLaneGroupDelta >> 3
v_and_b32 v18, 1, v18                              // lane_group & 1
v_mul_lo_u32 v18, v18, 24                          // (lane_group&1)*12 rows = permlane16 row-byte delta
label_GW_B0_OptNLL_SB_2:
label_GW_B0_FD0_OptNLL_SB_2:
label_GW_B0_FD0_VW4_OptNLL_SB_Then_2:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=2 */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_lshl_u32 v9, v7, v4, 1                       // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=4, coord0Vgpr=4 (multiple bpe)

/* apply mask, calc new C and issue writes */

/* permlane16 row-byte delta already hoisted out of the batch preamble */

/* 16bit dwordx4: lane_group*8 already hoisted out of the batch preamble */
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v16, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v17, v16, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v16, 1, v17                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v16, v16, v19                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s68, s[sgprWorkGroup0], 128              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v16, v16, s68                            // vaddr += wg0_M_off
v_lshrrev_b32 v17, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v17, 3, v17                              // waveId0 = waveId & 3
s_mov_b32 s68, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v17, v17, s68                         // wave_M_off = waveId0 * 32
v_add_u32 v16, v16, v17                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v14, v[vgprValuC+16], v[vgprValuC+17] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v15, v[vgprValuC+18], v[vgprValuC+19] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[14:15], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N0_end_2:  /// end of N group blockIdxN=0 (M cbranch target)
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]
s_mul_i32 s68, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v16, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v17, v16, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v16, 1, v17                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v16, v16, v19                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s68, s[sgprWorkGroup0], 128              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v16, v16, s68                            // vaddr += wg0_M_off
v_lshrrev_b32 v17, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v17, 3, v17                              // waveId0 = waveId & 3
s_mov_b32 s68, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v17, v17, s68                         // wave_M_off = waveId0 * 32
v_add_u32 v16, v16, v17                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v14, v[vgprValuC+20], v[vgprValuC+21] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v15, v[vgprValuC+22], v[vgprValuC+23] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[14:15], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N1_end_2:  /// end of N group blockIdxN=1 (M cbranch target)
label_subtile_all_stores_end_4:  /// end of all subtile NonEdge D stores
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #1 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw4)                       */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(2,0,0,0) */

/* apply mask, calc new C and issue writes */

/* permlane16 row-byte delta already hoisted out of the batch preamble */

/* 16bit dwordx4: lane_group*8 already hoisted out of the batch preamble */
v_accvgpr_read_b32 v[vgprValuC+16], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+17], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+18], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+19], acc11          // copy acc to vreg[11]
s_mul_i32 s68, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v16, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v17, v16, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v16, 1, v17                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v16, v16, v19                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s68, s[sgprWorkGroup0], 128              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v16, v16, s68                            // vaddr += wg0_M_off
v_lshrrev_b32 v17, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v17, 3, v17                              // waveId0 = waveId & 3
s_mov_b32 s68, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v17, v17, s68                         // wave_M_off = waveId0 * 32
v_add_u32 v16, v16, v17                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v14, v[vgprValuC+16], v[vgprValuC+17] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v15, v[vgprValuC+18], v[vgprValuC+19] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[14:15], v16, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
label_subtile_skip_orphan_N2_end_2:  /// end of N group blockIdxN=2 (M cbranch target)
label_subtile_all_stores_end_5:  /// end of all subtile NonEdge D stores
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End_2                            // jump to end
label_GW_End_2:
.set sgprSrdD, UNDEF
.set sgprBiasStride, UNDEF
.set sgprBiasType, UNDEF
.set sgprAddressBias, UNDEF
.set sgprAddressScaleAlphaVec, UNDEF
.set sgprAddressScaleB, UNDEF
.set sgprAddressScaleA, UNDEF
// PostLoopStoreInNll: FUSED done, skip PLAIN NLL + exit paths -> label_SkipPostLoopStore (long)
s_getpc_b64 s[80:81]                               // addr of next instr
s_add_i32 s82, label_SkipPostLoopStore, 4          // target branch offset
s_add_u32 s80, s80, s82                            // add target branch offset
s_addc_u32 s81, s81, 0                             // add high and carry
s_setpc_b64 s[80:81]                               // branch to label_SkipPostLoopStore
label_NLL_C0_PlainNLL:
/* NLL_C0 start */
/* partition=0 subIterK=0 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_and_b32 v77, 3, v78
v_lshlrev_b32 v77, 3, v77
v_lshrrev_b32 v148, v77, v148                      // compact scale lane-byte selector
v_lshrrev_b32 v149, v77, v149                      // compact scale lane-byte selector
v_perm_b32 v152, v153, v152, v81                   // scaleMXSB[group0]: start-parity byte fix-up
v_perm_b32 v153, v153, v153, v81                   // scaleMXSB[group1]: start-parity byte fix-up
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[84:91], v[100:107], acc[0:3], v148, v152 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
s_sub_u32 s85, s[sgprOrigLoopCounter], s[sgprLoopCounterL]
s_add_u32 s85, s85, 1
s_lshl_b32 s85, s85, 12
s_mul_i32 s84, s[sgprWorkGroup0], 327680
s_add_u32 s84, s84, s85
s_add_u32 s80, s[sgprAddressA], s84
s_addc_u32 s81, s[sgprAddressA+1], 0
s_sub_u32 s82, 327680, s85
s_mov_b32 s83, Srd127_96
v_and_b32 v156, 63, v[vgprSerial]
v_lshrrev_b32 v157, 4, v156
v_and_b32 v156, 15, v156
v_lshlrev_b32 v156, 4, v156
v_lshlrev_b32 v157, 8, v157
v_add_u32 v156, v156, v157
v_lshrrev_b32 v157, 6, v[vgprSerial]
v_mul_u32_u24 v157, 81920, v157
v_add_u32 v156, v156, v157
buffer_load_dwordx4 v[92:95], v156, s[80:83], 0 offen offset:2048
buffer_load_dwordx4 v[96:99], v156, s[80:83], 0 offen offset:3072
s_waitcnt vmcnt(0)                                 // n512 register operands ready
ds_read_b128 v[124:127], v72 offset:6144           // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[128:131], v74 offset:6144           // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[132:135], v72 offset:8192           // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[136:139], v74 offset:8192           // SubtileB[1, 1] subIterK=0 read=1
s_barrier                                          // Barrier
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[84:91], v[108:115], acc[4:7], v148, v152 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
ds_read_b128 v[140:143], v72 offset:10240          // SubtileB[2, 1] subIterK=0 read=0
ds_read_b128 v[144:147], v74 offset:10240          // SubtileB[2, 1] subIterK=0 read=1
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[84:91], v[116:123], acc[8:11], v148, v153 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
/* partition=0 subIterK=1 */
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[92:99], v[124:131], acc[0:3], v149, v152 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
/* Emit code to swap A LR vgpr offsets */
v_xor_b32 v3, v3, v68
v_xor_b32 v69, v69, v70
/* Emit code to swap B LR vgpr offsets */
v_xor_b32 v72, v72, v73
v_xor_b32 v74, v74, v75
/* Emit code to swap MXSA LR vgpr offsets */
v_xor_b32 v78, v78, v79
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[92:99], v[132:139], acc[4:7], v149, v152 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
/* Emit code to swap MXSB LR vgpr offsets */
v_xor_b32 v82, v82, v83
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[92:99], v[140:147], acc[8:11], v149, v153 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
/* NLL_C0 end */
label_NLL_C0_PostFusedNLL:
label_SkipToEnd:

// numIterL = LOCAL_SPLITU * min(sizeL % LOCAL_DEPTHU, DEPTHU / LOCAL_SPLITU)
s_and_b32 s[sgprLoopCounterL], 255, s[sgprSizesSum+0] // s[sgprLoopCounterL] = s[sgprSizesSum+0] % 256
s_and_b32 s80, s[sgprGSU], 0x8000                  // SCC = (GSUC == 1) ?
s_cbranch_scc1 label_GSUC_TL                       // branch if GSUC == 1
s_cmp_lg_u32 s[sgprGSUSumIdx], s[sgprGSUSumIdx+1]  // gsuSumIdx == numIterPerWgRemainder
s_cmov_b32 s[sgprLoopCounterL], 0                  // numIter=0 if gsuSimIdx != numIterPerWgRemainder
s_branch label_GSUC_TL_End
label_GSUC_TL:
s_lshr_b32 s81, s[sgprSizesSum], 8                 // s81 = s[sgprSizesSum] / 256
s_and_b32 s82, s[sgprGSU], 0xfff                   // Restore GSU
v_cvt_f32_u32 v4, s82                              // s80 = s81 / s82
v_rcp_iflag_f32 v4, v4                             // s80 = s81 / s82
v_mov_b32 v5, 0x4f7ffffe                           // 2^32 - 512
v_mul_f32 v4, v5, v4                               // 2^32 / divisor
v_cvt_u32_f32 v4, v4                               // s80 = s81 / s82
v_mul_lo_u32 v5, v4, s82                           // refine 2^32 / divisor
v_sub_u32 v5, 0, v5                                // refine 2^32 / divisor
v_mul_hi_u32 v5, v4, v5                            // refine 2^32 / divisor
v_add_u32 v4, v4, v5                               // refine 2^32 / divisor
v_mul_hi_u32 v4, s81, v4                           // s80 = s81 / s82
v_mul_lo_u32 v5, v4, s82                           // s80 = s81 / s82
v_sub_u32 v5, s81, v5                              // s[sgprGSUSumIdx+1] = s81 % s82
v_cmpx_ge_u32 exec, v5, s82                        // remainder >= divisor?
v_add_u32 v4, 1, v4                                // quotient + 1
v_sub_u32 v5, v5, s82                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
v_cmpx_ge_u32 exec, v5, s82                        // remainder >= divisor?
v_add_u32 v4, 1, v4                                // quotient + 1
v_sub_u32 v5, v5, s82                              // remainder - divisor
s_mov_b64 exec, -1                                 // Reset exec
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_readfirstlane_b32 s80, v4                        // quotient
v_readfirstlane_b32 s[sgprGSUSumIdx+1], v5         // remainder
s_sub_u32 s81, s82, 1                              // GSU-1
s_cmp_eq_u32 s80, 0                                // quotient == 0
s_cselect_b32 s80, s[sgprGSUSumIdx+1], s81         // lastWg = (quotient==0) ? numIterPerWgRemainder : GSU-1
s_cmp_lg_u32 s[sgprGSUSumIdx], s80                 // gsuSumIdx == lastWg
s_cmov_b32 s[sgprLoopCounterL], 0                  // numIter=0 if gsuSumIdx != lastWg
label_GSUC_TL_End:
s_cmp_eq_u32 s[sgprLoopCounterL], 0                // numIterL == 0
s_mov_b32 s[sgprOrigLoopCounter], 0                // repurpose to count each localRead increment
s_cbranch_scc1 label_SkipTailLoopL                 // skip to end of tail loop b/c numIter==0

/* Tighten Srd{A,B}+2 for tail loop: -= (DepthU - roundUp(K_rem,1)) * bpe (* K-row stride when TLU=1) */
s_sub_u32 s80, 256, s[sgprLoopCounterL]            // delta_K = DepthU - K_rem
s_lshl_b32 s81, s80, 0                             // delta_bytes (multiple bpe)
s_sub_u32 s[sgprSrdA+2], s[sgprSrdA+2], s81        // SrdA+2 -= delta_bytes (tail-loop tight)
s_lshl_b32 s81, s80, 0                             // delta_bytes (multiple bpe)
s_sub_u32 s[sgprSrdB+2], s[sgprSrdB+2], s81        // SrdB+2 -= delta_bytes (tail-loop tight)
/* TAILLOOP */
v_and_b32 v40, 63, v[vgprSerial]                   // tail_kReg = Serial & 63 (Serial % 64)
v_lshrrev_b32 v40, 4, v40                          // tail_kReg >>= 4 (tail_kReg / 16)
v_lshlrev_b32 v41, 5, v40                          // laneK_0 = tail_kReg << 5 (tail_kReg * 32)
v_sub_i32 v42, s[sgprLoopCounterL], v41            // diff = rem - laneK_0 (shared across all subIterK)
/* TAILLOOP start */
/* partition=0 subIterK=0 */
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 0
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v71, s[sgprSrdB:sgprSrdB+3], 0 offen offset:0 lds // grBaseId = 0, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 6016
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v71, s[sgprSrdB:sgprSrdB+3], 0 offen offset:128 lds // grBaseId = 2, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 2048
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v71, s[sgprSrdB:sgprSrdB+3], s78 offen offset:0 lds // grBaseId = 1, i= 0
s_add_u32 m0, s[sgprLocalWriteBaseAddrB], 8064
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v71, s[sgprSrdB:sgprSrdB+3], s78 offen offset:128 lds // grBaseId = 3, i= 0
/* Scale GR: MXSA (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSA]        // scaleMXSA: M0 = scaleLdsBase
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v76, s[sgprSrdMXSA:sgprSrdMXSA+3], 0 offen offset:0 lds // scaleMXSA: DTL b128 load
/* Scale GR: MXSB (DTL: BufferLoadB128 -> LDS) */
s_mov_b32 m0, s[sgprLocalWriteBaseAddrMXSB]        // scaleMXSB: M0 = scaleLdsBase
s_nop 0                                            // gfx950 pilot M0 issue spacing
buffer_load_dwordx4 v80, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 lds // scaleMXSB: DTL b128 load
s_waitcnt vmcnt(0)                                 // n512 native activation publication
s_barrier                                          // Barrier
/* partition=0 subIterK=1 */
s_sub_u32 s85, s[sgprOrigLoopCounter], s[sgprLoopCounterL]
s_add_u32 s85, s85, 0
s_lshl_b32 s85, s85, 12
s_mul_i32 s84, s[sgprWorkGroup0], 327680
s_add_u32 s84, s84, s85
s_add_u32 s80, s[sgprAddressA], s84
s_addc_u32 s81, s[sgprAddressA+1], 0
s_sub_u32 s82, 327680, s85
s_mov_b32 s83, Srd127_96
v_and_b32 v40, 63, v[vgprSerial]
v_lshrrev_b32 v41, 4, v40
v_and_b32 v40, 15, v40
v_lshlrev_b32 v40, 4, v40
v_lshlrev_b32 v41, 8, v41
v_add_u32 v40, v40, v41
v_lshrrev_b32 v41, 6, v[vgprSerial]
v_mul_u32_u24 v41, 81920, v41
v_add_u32 v40, v40, v41
buffer_load_dwordx4 v[4:7], v40, s[80:83], 0 offen offset:0
buffer_load_dwordx4 v[8:11], v40, s[80:83], 0 offen offset:1024
s_waitcnt vmcnt(0)                                 // n512 register operands ready
ds_read_b128 v[12:15], v72 offset:0                // SubtileB[0, 0] subIterK=0 read=0
ds_read_b128 v[16:19], v74 offset:0                // SubtileB[0, 0] subIterK=0 read=1
ds_read_b128 v[20:23], v72 offset:2048             // SubtileB[1, 0] subIterK=0 read=0
ds_read_b128 v[24:27], v74 offset:2048             // SubtileB[1, 0] subIterK=0 read=1
ds_read_b128 v[28:31], v72 offset:4096             // SubtileB[2, 0] subIterK=0 read=0
ds_read_b128 v[32:35], v74 offset:4096             // SubtileB[2, 0] subIterK=0 read=1
v_and_b32 v77, 0xfffffffc, v78
ds_read_b32 v36, v77 offset:0                      // aligned compact K-half scale group
ds_read_b32 v37, v77 offset:4                      // aligned compact K-half scale group
ds_read_b32 v38, v82 offset:0                      // scaleMXSB[group0,K=0]: load 4B from LDS
ds_read_b32 v39, v82 offset:256                    // scaleMXSB[group1,K=0]: load 4B from LDS
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_and_b32 v77, 3, v78
v_lshlrev_b32 v77, 3, v77
v_lshrrev_b32 v36, v77, v36                        // compact scale lane-byte selector
v_lshrrev_b32 v37, v77, v37                        // compact scale lane-byte selector
v_perm_b32 v38, v39, v38, v81                      // scaleMXSB[group0]: start-parity byte fix-up
v_perm_b32 v39, v39, v39, v81                      // scaleMXSB[group1]: start-parity byte fix-up
v_cmp_lt_i32 s[80:81], v42, 1                      // mask: diff < 1 (laneK_0 >= rem)
s_nop 1                                            // gfx950 pilot dependency issue spacing
v_cndmask_b32 v40, -1, 0, s[80:81]                 // mask = (diff < 1) ? 0 : -1
v_and_b32 v36, v36, v40                            // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v37, v37, v40                            // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v38, v38, v40                            // mask scale vgpr (reuse A/B mask, subIterK=0)
v_and_b32 v39, v39, v40                            // mask scale vgpr (reuse A/B mask, subIterK=0)
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[4:11], v[12:19], acc[0:3], v36, v38 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[4:11], v[20:27], acc[4:7], v36, v38 op_sel:[0,1] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=0] * B[1,K=0]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[4:11], v[28:35], acc[8:11], v36, v39 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=0] * B[2,K=0]
s_mov_b32 s79, 0x80                                // stage literal 128 (non-inline) for cmp src1
s_cmp_le_u32 s[sgprLoopCounterL], s79              // LoopCounter LE 128?
s_cbranch_scc0 label_NoBranch_16                   // Only branch on scc1
// early-exit tail after subIterK=0 (no valid K left) (long)
s_getpc_b64 s[80:81]                               // addr of next instr
s_add_i32 s82, label_SkipTailLoopL, 4              // target branch offset
s_add_u32 s80, s80, s82                            // add target branch offset
s_addc_u32 s81, s81, 0                             // add high and carry
s_setpc_b64 s[80:81]                               // branch to label_SkipTailLoopL
label_NoBranch_16:
/* partition=0 subIterK=2 */
s_sub_u32 s85, s[sgprOrigLoopCounter], s[sgprLoopCounterL]
s_add_u32 s85, s85, 0
s_lshl_b32 s85, s85, 12
s_mul_i32 s84, s[sgprWorkGroup0], 327680
s_add_u32 s84, s84, s85
s_add_u32 s80, s[sgprAddressA], s84
s_addc_u32 s81, s[sgprAddressA+1], 0
s_sub_u32 s82, 327680, s85
s_mov_b32 s83, Srd127_96
v_and_b32 v40, 63, v[vgprSerial]
v_lshrrev_b32 v41, 4, v40
v_and_b32 v40, 15, v40
v_lshlrev_b32 v40, 4, v40
v_lshlrev_b32 v41, 8, v41
v_add_u32 v40, v40, v41
v_lshrrev_b32 v41, 6, v[vgprSerial]
v_mul_u32_u24 v41, 81920, v41
v_add_u32 v40, v40, v41
buffer_load_dwordx4 v[4:7], v40, s[80:83], 0 offen offset:2048
buffer_load_dwordx4 v[8:11], v40, s[80:83], 0 offen offset:3072
s_waitcnt vmcnt(0)                                 // n512 register operands ready
ds_read_b128 v[12:15], v72 offset:6144             // SubtileB[0, 1] subIterK=0 read=0
ds_read_b128 v[16:19], v74 offset:6144             // SubtileB[0, 1] subIterK=0 read=1
ds_read_b128 v[20:23], v72 offset:8192             // SubtileB[1, 1] subIterK=0 read=0
ds_read_b128 v[24:27], v74 offset:8192             // SubtileB[1, 1] subIterK=0 read=1
ds_read_b128 v[28:31], v72 offset:10240            // SubtileB[2, 1] subIterK=0 read=0
ds_read_b128 v[32:35], v74 offset:10240            // SubtileB[2, 1] subIterK=0 read=1
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
s_mov_b32 s79, 0x81                                // stage literal 129 (non-inline)
v_cmp_lt_i32 s[80:81], v42, s79                    // mask: diff < 129 (laneK_1 >= rem)
s_nop 1                                            // gfx950 pilot dependency issue spacing
v_cndmask_b32 v40, -1, 0, s[80:81]                 // mask = (diff < 129) ? 0 : -1
v_and_b32 v36, v36, v40                            // mask scale vgpr (reuse A/B mask, subIterK=1)
v_and_b32 v37, v37, v40                            // mask scale vgpr (reuse A/B mask, subIterK=1)
v_and_b32 v38, v38, v40                            // mask scale vgpr (reuse A/B mask, subIterK=1)
v_and_b32 v39, v39, v40                            // mask scale vgpr (reuse A/B mask, subIterK=1)
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[4:11], v[12:19], acc[0:3], v37, v38 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=1] * B[0,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[4:7], v[4:11], v[20:27], acc[4:7], v37, v38 op_sel:[0,1] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,1] += A[0,K=1] * B[1,K=1]
v_mfma_scale_f32_16x16x128_f8f6f4 acc[8:11], v[4:11], v[28:35], acc[8:11], v37, v39 op_sel:[0,0] op_sel_hi:[0,1] cbsz:0 blgp:0 // MFMA C[0,2] += A[0,K=1] * B[2,K=1]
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
.set sgprScaleStartParityMXSB, UNDEF
.set sgprSubtileMGuard, 51
.set sgprSubtileNGuard, 52
/*  ===============================================================  */
/*  =================== Start of post-loop code ===================  */
/*  ===============================================================  */
/* ValuC range: [4-16),  */
.set vgprValuC, 4
label_Summation_End_18:
.set sgprWGM, UNDEF
.set sgprLoopCounterL, UNDEF
.set sgprOrigLoopCounter, UNDEF
.set sgprMxoptN512Early, UNDEF
.set sgprGlobalReadIncsA, UNDEF
.set sgprGlobalReadIncsMXSA, UNDEF
.set sgprAddressA, UNDEF
.set sgprAddressMXSA, UNDEF
.set sgprAddressB, UNDEF
.set sgprAddressMXSB, UNDEF
.set sgprStridesA, UNDEF
.set sgprStridesMXSA, UNDEF
.set sgprStridesB, UNDEF
.set sgprStridesMXSB, UNDEF
.set sgprSrdA, UNDEF
.set sgprSrdB, UNDEF
.set sgprSrdMXSA, UNDEF
.set sgprSrdMXSB, UNDEF
.set sgprGlobalReadIncsB, UNDEF
.set sgprGlobalReadIncsMXSB, UNDEF
/* load store sgprs */
.set sgprAddressScaleA, 24
.set sgprAddressScaleB, 26
.set sgprAddressScaleAlphaVec, 28
.set sgprAddressBias, 30
.set sgprBiasType, 32
.set sgprBiasStride, 33
s_and_b32 s11, s[sgprGSU], 0xfff                   // Restore GSU
s_cmp_eq_u32 s11, 1                                // GSU == 1 ?
s_cbranch_scc0 label_SkipStoreSgprLoad             // branch if GSU != 1
s_cmp_eq_u32 s[sgprPostLoopFusedStore], 1          // PostLoopStoreInNll: fused owner already loaded store kernargs?
s_cbranch_scc1 label_SkipStoreSgprLoad             // PostLoopStoreInNll: skip redundant store-kernarg reload for fused owner
/* Check if custom structure pointer is null */
s_and_b32 s11, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s11, 2                                // ArgType == 2 ?
s_cbranch_scc1 label_LoadExternalEpilogueStruct_3  // branch if ArgType == 2
s_load_dwordx8 s[24:31], s[sgprKernArgAddress:sgprKernArgAddress+1], 120 // 120
s_load_dwordx2 s[32:33], s[sgprKernArgAddress:sgprKernArgAddress+1], 152 // 152
s_branch label_LoadExternalEpilogueStructEnd_3
label_LoadExternalEpilogueStruct_3:
s_load_dwordx4 s[24:27], s[sgprKernArgAddress:sgprKernArgAddress+1], 144 // 144
s_load_dwordx4 s[28:31], s[sgprKernArgAddress:sgprKernArgAddress+1], 176 // 176
s_load_dwordx2 s[32:33], s[sgprKernArgAddress:sgprKernArgAddress+1], 192 // 192
label_LoadExternalEpilogueStructEnd_3:
label_SkipStoreSgprLoad:
.set sgprSrdC, 56
.set sgprSrdD, 36
.set sgprSrdScaleAlphaVec, 60
.set sgprSrdBias, 64

/* Mapping of Acc register -> C Vgpr register */

/* Fused-store guard: FULL eligibility hoisted (no-tail && beta==0 && full-tile(M,N) && SK-owner && alpha==1 && SAV==null) -> PostLoopFusedStore, else -> label_DoPostLoopStore */
s_cmp_eq_u32 s[sgprPostLoopFusedStore], 1          // fused guard: hoisted full eligibility == 1?
s_cbranch_scc0 label_DoPostLoopStore               // not eligible -> not fused

/* FUSED NLL already stored D -> skip redundant post-loop store-init + store */
s_branch label_SkipPostLoopStore
label_DoPostLoopStore:
s_nop 1                                            // alpha >= numSgprPreload, wait for kern args before
s_and_b32 s11, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s11, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_RegularSrdInitializationD
s_branch label_GeneralBatchedGemmSrdInitiationD    // General Batched GEMM, Srd initialized to 0
label_RegularSrdInitializationD:  /// Regular SRD initialization for non-General Batched GEMM for D
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], s[sgprAddressD+0:sgprAddressD+0+1] // init SRD base address
s_branch label_GeneralBatchedGemmSrdInitiationD_End
label_GeneralBatchedGemmSrdInitiationD:  /// Handling General Batched GEMM SRD initialization
s_mov_b64 s[sgprSrdD+0:sgprSrdD+0+1], 0            // init SRD to 0
label_GeneralBatchedGemmSrdInitiationD_End:  /// End of handling General Batched GEMM SRD initialization
s_mov_b32 s[sgprSrdD+2], BufferOOB
s_mov_b32 s[sgprSrdD+3], Srd127_96                 // Set bits 127_96 in post-loop SRD

s_and_b32 s11, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s11, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc0 label_RegularSrdInitializationC
s_branch label_GeneralBatchedGemmSrdInitiationC    // General Batched GEMM, Srd initialized to 0
label_RegularSrdInitializationC:  /// Regular SRD initialization for non-General Batched GEMM for C
s_mov_b64 s[sgprSrdC+0:sgprSrdC+0+1], s[sgprAddressC+0:sgprAddressC+0+1] // init SRD base address
s_branch label_GeneralBatchedGemmSrdInitiationC_End
label_GeneralBatchedGemmSrdInitiationC:  /// Handling General Batched GEMM SRD initialization
s_mov_b64 s[sgprSrdC+0:sgprSrdC+0+1], 0            // init SRD to 0
label_GeneralBatchedGemmSrdInitiationC_End:  /// End of handling General Batched GEMM SRD initialization
s_mov_b32 s[sgprSrdC+2], BufferOOB
s_mov_b32 s[sgprSrdC+3], Srd127_96                 // Set bits 127_96 in post-loop SRD


s_mul_i32 s70, MT1, s[sgprWorkGroup1]              // <- wg1*MT1
s_and_b32 s69, s[sgprGSU], 0xfff                   // Restore GSU
s_mul_hi_u32 s69, s70, s[sgprStrideC1J]            // ScaleC s70 by Stride
s_mul_i32 s68, s70, s[sgprStrideC1J]               // ScaleC s70 by Stride
s_lshl_b64 s[68:69], s[68:69], s[sgprGSULog2BpeC]  // scale by bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s68        // add lo to SRD
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], s69       // add hi to SRD
s_and_b32 s69, s[sgprGSU], 0xfff                   // Restore GSU
s_mul_hi_u32 s69, s70, s[sgprStrideD1J]            // ScaleD s70 by Stride
s_mul_i32 s68, s70, s[sgprStrideD1J]               // ScaleD s70 by Stride
s_lshl_b64 s[68:69], s[68:69], s[sgprGSULog2BpeD]  // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s69       // add hi to SRD

s_and_b32 s69, s[sgprGSU], 0xfff                   // Restore GSU
s_cmp_eq_u32 s69, 1                                // GSU == 1 ?
s_cbranch_scc0 label_StridedBatchedGemmLoadC
s_and_b32 s11, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s11, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc1 label_GeneralBatchedGemmLoadC
label_StridedBatchedGemmLoadC:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s69, s[sgprWorkGroup2], s[sgprStrideCK] // ScaleC s[sgprWorkGroup2] by Stride
s_mul_i32 s68, s[sgprWorkGroup2], s[sgprStrideCK]  // ScaleC s[sgprWorkGroup2] by Stride
s_lshl_b64 s[68:69], s[68:69], s[sgprGSULog2BpeC]  // scale by bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s68        // add lo to SRD
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], s69       // add hi to SRD
s_branch label_GeneralBatchedGemmLoadC_End
label_GeneralBatchedGemmLoadC:  /// Computing the Batch Matrix's base address for General Batched GEMM
s_mul_i32 s68, 8, s[sgprWorkGroup2]                // Compute stride in bytes into Pointer Array
s_add_u32 s68, s68, s[sgprAddressC+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s69, s[sgprAddressC+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[68:69], s[68:69], 0               // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for the Matrix Address Load from the Pointer Array
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s68        // Offsetting within the Batch Matrix [Lower half of address]
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], s69       // Offsetting within the Batch Matrix [Higher half of address]
s_load_dwordx2 s[68:69], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xa8 // Load batchOffsetC from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s68        // Add matrix address to SRD (low)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], s69       // Add matrix address to SRD (high)
label_GeneralBatchedGemmLoadC_End:  /// End of label GeneralBatchedGemmLoadC
s_and_b32 s69, s[sgprGSU], 0xfff                   // Restore GSU
s_cmp_eq_u32 s69, 1                                // GSU == 1 ?
s_cbranch_scc0 label_StridedBatchedGemmLoadD
s_and_b32 s11, s[sgprArgType], 0xff                // mask ArgType domain (bits 8+ are internal flags)
s_cmp_eq_u32 s11, 3                                // ArgType == 3 for General Batched GEMM
s_cbranch_scc1 label_GeneralBatchedGemmLoadD
label_StridedBatchedGemmLoadD:  /// Computing the Batch Matrix's base address for Strided Batched GEMM
s_mul_hi_u32 s69, s[sgprWorkGroup2], s[sgprStrideDK] // ScaleD s[sgprWorkGroup2] by Stride
s_mul_i32 s68, s[sgprWorkGroup2], s[sgprStrideDK]  // ScaleD s[sgprWorkGroup2] by Stride
s_lshl_b64 s[68:69], s[68:69], s[sgprGSULog2BpeD]  // scale by bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // add lo to SRD
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s69       // add hi to SRD
s_branch label_GeneralBatchedGemmLoadD_End
label_GeneralBatchedGemmLoadD:  /// Computing the Batch Matrix's base address for General Batched GEMM
s_mul_i32 s68, 8, s[sgprWorkGroup2]                // Compute stride in bytes into Pointer Array
s_add_u32 s68, s68, s[sgprAddressD+0]              // Offsetting to the location [Lower half of address]
s_addc_u32 s69, s[sgprAddressD+1], 0               // Offsetting to the location [Higher half of address]
s_load_dwordx2 s[68:69], s[68:69], 0               // Load the Matrix Address in the Pointer Array
s_waitcnt lgkmcnt(0)                               // Wait for the Matrix Address Load from the Pointer Array
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // Offsetting within the Batch Matrix [Lower half of address]
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s69       // Offsetting within the Batch Matrix [Higher half of address]
s_load_dwordx2 s[68:69], s[sgprKernArgAddress:sgprKernArgAddress+1], 0xa0 // Load batchOffsetD from kernel args
s_waitcnt lgkmcnt(0)                               // Wait for Matrix Address and Batch Offset Loads
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s68        // Add matrix address to SRD (low)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], s69       // Add matrix address to SRD (high)
label_GeneralBatchedGemmLoadD_End:  /// End of label GeneralBatchedGemmLoadD

.set sgprGSULog2BpeC, UNDEF
.set sgprAddressC, UNDEF

/* not-LocalSplitU: global write indices */
/* computeStoreVgprs */
v_lshrrev_b32 v6, 6, v[vgprSerial]                 // 6 = Serial / 64
v_lshrrev_b32 v7, 2, v6                            // 7 = 6 / 4
v_mul_lo_u32 v2, 48, v7                            // wave coordination offset 1
v_and_b32 v7, 15, v[vgprSerial]                    // v7 = v[vgprSerial] % 16
v_add_lshl_u32 v2, v7, v2, 0                       // coordination 1 = vwB *(wave_id1 + tid1)
v_mul_lo_u32 v3, v2, s[sgprStrideC1J]              //  offset 1
v_mul_lo_u32 v5, v2, s[sgprStrideD1J]              //  offset 1
v_and_b32 v7, 3, v6                                // v7 = v6 % 4
v_lshlrev_b32 v7, 4, v7                            // wave coordination offset 0
v_and_b32 v1, 63, v[vgprSerial]                    // v1 = v[vgprSerial] % 64
v_lshrrev_b32 v1, 4, v1                            // 1 = 1 / 16
v_lshlrev_b32 v1, 2, v1                            // thread0 * continuous_output
v_add_lshl_u32 v1, v7, v1, 0                       // coordination 0 = vwA *(wave_id0 + tid0)
s_mul_i32 s8, 64, s[sgprWorkGroup0]                // wgp0 * MT0
v_add_u32 v1, s8, v1                               // coord 0 = (tid0/MI_m)*4 + waveG0*MIB_m + MT0*SG0
s_mul_i32 s8, 48, s[sgprWorkGroup1]                // wgp1 * MT1
v_add_u32 v2, s8, v2                               // coord 1 = (tid0%MI_m) + waveG1*MIB_n + MT1*SG1

/******************************************/
/* Global Write Elements                  */
/******************************************/
s_waitcnt lgkmcnt(0)                               // wait for 40 bytes of kern args.
s_and_b32 s8, s[sgprGSU], 0xfff                    // Restore GSU
s_cmp_eq_u32 s8, 1                                 // GSU == 1 ?
s_cbranch_scc1 label_GSU_2                         // branch if GSU == 1
.set sgprAddressScaleA, UNDEF
.set sgprAddressScaleB, UNDEF
.set sgprAddressScaleAlphaVec, UNDEF
.set sgprSrdScaleAlphaVec, UNDEF

/* hoisted 16bit dwordx4 store lane math (wave-invariant, once per store) */
v_and_b32 v15, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v15, 4, v15                          // lane_group = lane_id >> 4
v_lshlrev_b32 v15, 3, v15                          // vgprLaneGroupDelta = lane_group * 8
v_lshrrev_b32 v14, 3, v15                          // lane_group = vgprLaneGroupDelta >> 3
v_and_b32 v14, 1, v14                              // lane_group & 1
v_mul_lo_u32 v14, v14, 24                          // (lane_group&1)*12 rows = permlane16 row-byte delta
label_GW_B0_SB:
label_GW_B0_FD0_SB:

/* Edge/NonEdge store path check (M): subtile-aligned remainder -> NonEdge paired store; unaligned -> Edge scalar store */
s_and_b32 s24, 63, s[sgprSizeI]                    // s24 = s[sgprSizeI] % 64
s_add_u32 s25, -0x1, s[sgprNumWorkGroups0]
s_cmp_ge_u32 s[sgprWorkGroup0], s25                // wg0 >= nwg0-1 ?
s_cselect_b32 s24, s24, 0                          // myRem = last WG ? rem : 0
s_and_b32 s24, s24, 7                              // myRem % 8 (subtile alignment check)
s_cmpk_gt_u32 s24, 0                               // not subtile-aligned → edge
s_cbranch_scc1 label_GW_B0_FD0_VW1_SB_Else         // jump to edge if not subtile-aligned

/* Edge/NonEdge store path check (N (isSize1)): subtile-aligned remainder -> NonEdge paired store; unaligned -> Edge scalar store */
s_mul_hi_u32 s27, s[sgprSizeJ], 178956971          // STATIC_DIV: divisor=48
s_mul_i32 s26, s[sgprSizeJ], 178956971             // tmp = dividend * magic
s_lshr_b64 s[26:27], s[26:27], 33                  // tmp = (dividend * magic) >> shift
s_mov_b32 s25, s26                                 // quotient
s_mul_i32 s26, s25, 48                             // quotient*divisor
s_sub_u32 s24, s[sgprSizeJ], s26                   // rReg = dividend - quotient*divisor
s_add_u32 s25, -0x1, s[sgprNumWorkGroups1]
s_cmp_ge_u32 s[sgprWorkGroup1], s25                // wg1 >= nwg1-1 ?
s_cselect_b32 s24, s24, 0                          // myRem = last WG ? rem : 0
s_and_b32 s24, s24, 0                              // myRem % 1 (subtile alignment check)
s_cmpk_gt_u32 s24, 0                               // not subtile-aligned → edge
s_cbranch_scc1 label_GW_B0_FD0_VW1_SB_Then         // jump to edge if not subtile-aligned
label_GW_B0_FD0_VW1_SB_NonEdge:

/* edge=0, allocate 8 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=2 elementsPerBatch=2 */

/* UseSubtileImpl NonEdge guards: numValidD1Steps (MatrixInstM=16) and numValid16NBlocks */
v_readfirstlane_b32 s8, v[vgprSerial]              // lane 0 serial of this wave
s_lshr_b32 s8, s8, 6                               // waveId = serial >> 6
s_and_b32 s8, s8, 3                                // waveIdM = waveId & (numWavesM-1=3)
/* M-guard: numValidD1Steps = min(ceil(max(validM-waveBase,0)/16), MIWaveTile[0]=1) */
s_mul_i32 s[sgprSubtileMGuard], s[sgprWorkGroup0], 64 // WG0 * MT0
s_mul_i32 s8, s8, 16                               // waveBase = waveIdM * waveGroupM(16)
s_add_u32 s8, s8, s[sgprSubtileMGuard]             // totalMOffset = waveBase + WG0*MT0
s_sub_u32 s[sgprSubtileMGuard], s[sgprSizeI], s8   // validM_wave = SizeI - totalMOffset; SCC=1 if OOB
s_cselect_b32 s[sgprSubtileMGuard], 0, s[sgprSubtileMGuard] // remainder = 0 if OOB
s_min_u32 s8, s[sgprSubtileMGuard], 16             // validM_wave = min(remainder, waveGroupM=16) (precomputed for exec mask)
s_add_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 15 // ceil: remainder + (16-1)
s_lshr_b32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 4 // numValidD1Steps = ceil(remainder / 16)
s_min_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 1 // clamp to MIWaveTile[0]=1
/* N-guard: numValid16NBlocks = min(max(validN-waveBaseN,0), waveSpanN=48) >> 4 */
s_mul_i32 s[sgprSubtileNGuard], s[sgprWorkGroup1], 48 // WG1 * MT1
s_sub_u32 s[sgprSubtileNGuard], s[sgprSizeJ], s[sgprSubtileNGuard] // validN = SizeJ - WG1*MT1
s_sub_u32 s11, s[sgprSubtileNGuard], 48            // validN_wave - waveSpanN; SCC=1 if validN_wave < waveSpanN
s_cselect_b32 s[sgprSubtileNGuard], s[sgprSubtileNGuard], 48 // min(validN_wave, waveSpanN)
/* SubtileStoreAlign8: SubtileNGuard stores clamped (not >>4) for arbitrary N mask */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=None optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw1:vaw:1); (0,0,0,1:vw1:vaw:1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_add_lshl_u32 v20, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(0,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v21, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+5], acc0            // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+13], acc1           // copy acc to vreg[1]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 0, 0, 1)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha

/* issue first atomic writes */
buffer_atomic_add_f32 v[vgprValuC+5], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
buffer_atomic_add_f32 v[vgprValuC+13], v21, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=None optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Batch #1 (d1,d0,vc1,vc0) = */
/*    (0,0,0,2:vw1:vaw:1); (0,0,0,3:vw1:vaw:1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v20, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(0,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v21, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+5], acc2            // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+13], acc3           // copy acc to vreg[3]

/* rC *= alpha batchElements=[(0, 0, 0, 2), (0, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha

/* issue first atomic writes */
buffer_atomic_add_f32 v[vgprValuC+5], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
buffer_atomic_add_f32 v[vgprValuC+13], v21, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=None optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Batch #2 (d1,d0,vc1,vc0) = */
/*    (1,0,0,0:vw1:vaw:1); (1,0,0,1:vw1:vaw:1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(1,0,0,0) */

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s68, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s68                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s68, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s68                              // Move coutRowPtrD to next row
v_add_lshl_u32 v20, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(1,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v21, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+5], acc4            // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+13], acc5           // copy acc to vreg[5]

/* rC *= alpha batchElements=[(1, 0, 0, 0), (1, 0, 0, 1)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha

/* issue first atomic writes */
buffer_atomic_add_f32 v[vgprValuC+5], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
buffer_atomic_add_f32 v[vgprValuC+13], v21, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=None optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Batch #3 (d1,d0,vc1,vc0) = */
/*    (1,0,0,2:vw1:vaw:1); (1,0,0,3:vw1:vaw:1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(1,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v20, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(1,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v21, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+5], acc6            // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+13], acc7           // copy acc to vreg[7]

/* rC *= alpha batchElements=[(1, 0, 0, 2), (1, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha

/* issue first atomic writes */
buffer_atomic_add_f32 v[vgprValuC+5], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
buffer_atomic_add_f32 v[vgprValuC+13], v21, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=None optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Batch #4 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw1:vaw:1); (2,0,0,1:vw1:vaw:1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(2,0,0,0) */

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s68, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s68                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s68, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s68                              // Move coutRowPtrD to next row
v_add_lshl_u32 v20, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(2,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v21, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+5], acc8            // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+13], acc9           // copy acc to vreg[9]

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 0, 0, 1)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha

/* issue first atomic writes */
buffer_atomic_add_f32 v[vgprValuC+5], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
buffer_atomic_add_f32 v[vgprValuC+13], v21, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=None optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Batch #5 (d1,d0,vc1,vc0) = */
/*    (2,0,0,2:vw1:vaw:1); (2,0,0,3:vw1:vaw:1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(2,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v20, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
/* (d1,vc1,d0,vc0)=(2,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_add_lshl_u32 v21, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+5], acc10           // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+13], acc11          // copy acc to vreg[11]

/* rC *= alpha batchElements=[(2, 0, 0, 2), (2, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha

/* issue first atomic writes */
buffer_atomic_add_f32 v[vgprValuC+5], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
buffer_atomic_add_f32 v[vgprValuC+13], v21, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End_3                            // jump to end
label_GW_B0_FD0_VW1_SB_NonEdgeEnd:
label_GW_B0_FD0_VW1_SB_Else:
label_GW_B0_FD0_VW1_SB_Then:
// edge store (deferred)
s_getpc_b64 s[24:25]                               // addr of next instr
s_add_i32 s26, label_GW_B0_FD0_VW1_Then_Deferred, 4 // target branch offset
s_cmp_ge_i32 s26, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir               // jump when positive
s_abs_i32 s26, s26                                 // abs offset
s_sub_u32 s24, s24, s26                            // sub target branch offset
s_subb_u32 s25, s25, 0                             // sub high and carry
s_setpc_b64 s[24:25]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred
label_ThenDeferredDir:
s_add_u32 s24, s24, s26                            // add target branch offset
s_addc_u32 s25, s25, 0                             // add high and carry
s_setpc_b64 s[24:25]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred
/* ============================================================ */
/*  Edge store B0 FD0 VW1 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_FD0_VW1_Then_Deferred_Return:
// jump to end
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s8, label_GW_End_3, 4                    // target branch offset
s_cmp_ge_i32 s8, 0                                 // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir         // jump when positive
s_abs_i32 s8, s8                                   // abs offset
s_sub_u32 s12, s12, s8                             // sub target branch offset
s_subb_u32 s13, s13, 0                             // sub high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_End_3
label_ThenDeferredReturnDir:
s_add_u32 s12, s12, s8                             // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_End_3
label_GW_End_3:
s_getpc_b64 s[24:25]                               // addr of next instr
s_add_i32 s26, label_KernelEnd, 4                  // target branch offset
s_add_u32 s24, s24, s26                            // add target branch offset
s_addc_u32 s25, s25, 0                             // add high and carry
s_setpc_b64 s[24:25]                               // branch to label_KernelEnd
label_GSU_2:
.set sgprAddressScaleA, 24
.set sgprAddressScaleB, 26
.set sgprAddressScaleAlphaVec, 28
.set sgprSrdScaleAlphaVec, 60
s_mov_b32 s8, 1.0                                  // init as 1
s_cmp_eq_u64 s[sgprAddressScaleA:sgprAddressScaleA+1], 0 // s[AddressScaleA] == 0 ?
s_cbranch_scc1 label_ScaleAValid                   // branch if s[AddressScaleA] == 0
s_load_dword s8, s[sgprAddressScaleA:sgprAddressScaleA+1], 0 // load scaleA
label_ScaleAValid:
s_mov_b32 s11, 1.0                                 // init as 1
s_cmp_eq_u64 s[sgprAddressScaleB:sgprAddressScaleB+1], 0 // s[AddressScaleB] == 0 ?
s_cbranch_scc1 label_ScaleBValid                   // branch if s[AddressScaleB] == 0
s_load_dword s11, s[sgprAddressScaleB:sgprAddressScaleB+1], 0 // load scaleB
label_ScaleBValid:
s_mov_b64 s[sgprSrdScaleAlphaVec+0:sgprSrdScaleAlphaVec+0+1], s[sgprAddressScaleAlphaVec+0:sgprAddressScaleAlphaVec+0+1] // init SRD base address
s_mov_b32 s[sgprSrdScaleAlphaVec+3], Srd127_96     // Set bits 127_96 in post-loop SRD
s_cmp_eq_u64 s[sgprAddressScaleAlphaVec+0:sgprAddressScaleAlphaVec+0+1], 0 // AddressScaleAlphaVec == 0 (null) ?
s_cselect_b32 s[sgprSrdScaleAlphaVec+2], 0, s[sgprSizeI] // num_records = (Address == 0) ? 0 : len

s_mul_i32 s[sgprSrdScaleAlphaVec+2], 0x4, s[sgprSrdScaleAlphaVec+2] // ScaleAlphaVec scaled by BPE
s_add_u32 s12, s[sgprWorkGroup2], 0x1
s_mul_i32 s12, s[sgprBiasStride], s12              // stride * (wg+1)
s_cmp_eq_u32 s12, 0                                // bias stride = 0?
s_cselect_b32 s12, s[sgprSizeI], s12
s_mov_b64 s[sgprSrdBias+0:sgprSrdBias+0+1], s[sgprAddressBias+0:sgprAddressBias+0+1] // init SRD base address
s_mov_b32 s[sgprSrdBias+3], Srd127_96              // Set bits 127_96 in post-loop SRD
s_cmp_eq_u64 s[sgprAddressBias+0:sgprAddressBias+0+1], 0 // AddressBias == 0 (null) ?
s_cselect_b32 s[sgprSrdBias+2], 0, s12             // num_records = (Address == 0) ? 0 : len

label_Load_Biasf32_0:
s_cmpk_lg_u32 s[sgprBiasType], 0                   // BiasType != 0
s_cbranch_scc1 label_Load_Biasbf16_0               // Branch if true

/******************************************/
/* Read vector to LDS                     */
/******************************************/
s_mul_i32 s12, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v10, s12, v[vgprSerial]                  // coord 0 = wgp0 * MT0 + thread offset
s_mul_i32 s[sgprSrdBias+2], 0x4, s[sgprSrdBias+2]  // scaled by BPE
s_mul_i32 s12, s[sgprBiasStride], s[sgprWorkGroup2] // Stride * WG
v_add_u32 v8, s12, v10                             // coord 0 = wgp0 * MT0 + thread offset + Stride * WG
v_lshlrev_b32 v8, 0x2, v8                          // Global bias address scaled by BPE
v_lshlrev_b32 v9, 0x2, v10                         // Global scaleAlpha address scaled by BPE
s_mul_i32 s12, 48, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v10, s12, v[vgprSerial]                  // coord 1 = wgp1 * MT1 + thread offset
buffer_load_dword v6, v8, s[sgprSrdBias:sgprSrdBias+3], 0 offen offset:0 // Load Bias
buffer_load_dword v7, v9, s[sgprSrdScaleAlphaVec:sgprSrdScaleAlphaVec+3], 0 offen offset:0 // Load ScaleAlphaVec
v_lshlrev_b32 v10, 0x2, v[vgprSerial]              // Local address scaled by BPE
s_barrier                                          // wait for all global loads.
s_waitcnt vmcnt(1)                                 // wait for global load
ds_write_b32 v10, v6 offset:0                      // store bias
v_cmp_gt_u32 s[sgprAddressScaleAlphaVec:sgprAddressScaleAlphaVec+1], s[sgprSrdScaleAlphaVec+2], 0 //  == 0 ?
s_waitcnt vmcnt(0)                                 // wait for global load
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_cndmask_b32 v7, 1.0, v7, s[sgprAddressScaleAlphaVec:sgprAddressScaleAlphaVec+1] // 1. mul 1 if 0
ds_write_b32 v10, v7 offset:1024                   // store scaleAlpha
s_branch label_Load_Bias_End                       // Branch to load bias end
label_Load_Biasbf16_0:
s_cmpk_lg_u32 s[sgprBiasType], 7                   // BiasType != 7
s_cbranch_scc1 label_Load_Bias_End                 // Branch if true

/******************************************/
/* Read vector to LDS                     */
/******************************************/
s_mul_i32 s12, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_add_u32 v10, s12, v[vgprSerial]                  // coord 0 = wgp0 * MT0 + thread offset
s_mul_i32 s[sgprSrdBias+2], 0x2, s[sgprSrdBias+2]  // scaled by BPE
s_mul_i32 s12, s[sgprBiasStride], s[sgprWorkGroup2] // Stride * WG
v_add_u32 v8, s12, v10                             // coord 0 = wgp0 * MT0 + thread offset + Stride * WG
v_lshlrev_b32 v8, 0x1, v8                          // Global bias address scaled by BPE
v_lshlrev_b32 v9, 0x2, v10                         // Global scaleAlpha address scaled by BPE
s_mul_i32 s12, 48, s[sgprWorkGroup1]               // wgp1 * MT1
v_add_u32 v10, s12, v[vgprSerial]                  // coord 1 = wgp1 * MT1 + thread offset
buffer_load_short_d16 v6, v8, s[sgprSrdBias:sgprSrdBias+3], 0 offen offset:0 // Load Bias
buffer_load_dword v7, v9, s[sgprSrdScaleAlphaVec:sgprSrdScaleAlphaVec+3], 0 offen offset:0 // Load ScaleAlphaVec
v_lshlrev_b32 v10, 0x2, v[vgprSerial]              // Local address scaled by BPE
s_barrier                                          // wait for all global loads.
s_waitcnt vmcnt(1)                                 // wait for global load
v_cvt_f32_bf16 v6, v6 src0_sel:WORD_0              // cvt bf16 to fp32. 
ds_write_b32 v10, v6 offset:0                      // store bias
v_cmp_gt_u32 s[sgprAddressScaleAlphaVec:sgprAddressScaleAlphaVec+1], s[sgprSrdScaleAlphaVec+2], 0 //  == 0 ?
s_waitcnt vmcnt(0)                                 // wait for global load
s_nop 0                                            // gfx950 pilot dependency issue spacing
v_cndmask_b32 v7, 1.0, v7, s[sgprAddressScaleAlphaVec:sgprAddressScaleAlphaVec+1] // 1. mul 1 if 0
ds_write_b32 v10, v7 offset:1024                   // store scaleAlpha
s_branch label_Load_Bias_End                       // Branch to load bias end
label_Load_Bias_End:
.set sgprAddressScaleA, UNDEF
.set sgprAddressScaleB, UNDEF
.set sgprAddressScaleAlphaVec, UNDEF
.set sgprSrdScaleAlphaVec, UNDEF
v_mov_b32 v6, s[sgprAlpha]
s_waitcnt lgkmcnt(0)                               // wait for scaleAB load
v_mul_f32 v6, v6, s8
v_mul_f32 v6, v6, s11
s_nop 0                                            // 1 wait states
v_readfirstlane_b32 s[sgprAlpha], v6               // Update Alpha

/* hoisted 16bit dwordx4 store lane math (wave-invariant, once per store) */
v_and_b32 v15, 63, v[vgprSerial]                   // lane_id = Serial & (WS-1)
v_lshrrev_b32 v15, 4, v15                          // lane_group = lane_id >> 4
v_lshlrev_b32 v15, 3, v15                          // vgprLaneGroupDelta = lane_group * 8
v_lshrrev_b32 v14, 3, v15                          // lane_group = vgprLaneGroupDelta >> 3
v_and_b32 v14, 1, v14                              // lane_group & 1
v_mul_lo_u32 v14, v14, 24                          // (lane_group&1)*12 rows = permlane16 row-byte delta
s_cmpk_eq_u32 s[sgprBeta], 0                       // Beta == 0
s_cbranch_scc0 label_GW_B1_GSU1                    // Branch if Beta is not zero

label_GW_B0_GSU1:
label_GW_B0_FD0_GSU1:

/* Edge/NonEdge store path check (M): subtile-aligned remainder -> NonEdge paired store; unaligned -> Edge scalar store */
s_and_b32 s24, 63, s[sgprSizeI]                    // s24 = s[sgprSizeI] % 64
s_add_u32 s25, -0x1, s[sgprNumWorkGroups0]
s_cmp_ge_u32 s[sgprWorkGroup0], s25                // wg0 >= nwg0-1 ?
s_cselect_b32 s24, s24, 0                          // myRem = last WG ? rem : 0
s_and_b32 s24, s24, 7                              // myRem % 8 (subtile alignment check)
s_cmpk_gt_u32 s24, 0                               // not subtile-aligned → edge
s_cbranch_scc1 label_GW_B0_FD0_VW4_GSU1_Else       // jump to edge if not subtile-aligned

/* Edge/NonEdge store path check (N (isSize1)): subtile-aligned remainder -> NonEdge paired store; unaligned -> Edge scalar store */
s_mul_hi_u32 s27, s[sgprSizeJ], 178956971          // STATIC_DIV: divisor=48
s_mul_i32 s26, s[sgprSizeJ], 178956971             // tmp = dividend * magic
s_lshr_b64 s[26:27], s[26:27], 33                  // tmp = (dividend * magic) >> shift
s_mov_b32 s25, s26                                 // quotient
s_mul_i32 s26, s25, 48                             // quotient*divisor
s_sub_u32 s24, s[sgprSizeJ], s26                   // rReg = dividend - quotient*divisor
s_add_u32 s25, -0x1, s[sgprNumWorkGroups1]
s_cmp_ge_u32 s[sgprWorkGroup1], s25                // wg1 >= nwg1-1 ?
s_cselect_b32 s24, s24, 0                          // myRem = last WG ? rem : 0
s_and_b32 s24, s24, 0                              // myRem % 1 (subtile alignment check)
s_cmpk_gt_u32 s24, 0                               // not subtile-aligned → edge
s_cbranch_scc1 label_GW_B0_FD0_VW4_GSU1_Then       // jump to edge if not subtile-aligned
label_GW_B0_FD0_VW4_GSU1_NonEdge:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=2 */

/* UseSubtileImpl NonEdge guards: numValidD1Steps (MatrixInstM=16) and numValid16NBlocks */
v_readfirstlane_b32 s8, v[vgprSerial]              // lane 0 serial of this wave
s_lshr_b32 s8, s8, 6                               // waveId = serial >> 6
s_and_b32 s8, s8, 3                                // waveIdM = waveId & (numWavesM-1=3)
/* M-guard: numValidD1Steps = min(ceil(max(validM-waveBase,0)/16), MIWaveTile[0]=1) */
s_mul_i32 s[sgprSubtileMGuard], s[sgprWorkGroup0], 64 // WG0 * MT0
s_mul_i32 s8, s8, 16                               // waveBase = waveIdM * waveGroupM(16)
s_add_u32 s8, s8, s[sgprSubtileMGuard]             // totalMOffset = waveBase + WG0*MT0
s_sub_u32 s[sgprSubtileMGuard], s[sgprSizeI], s8   // validM_wave = SizeI - totalMOffset; SCC=1 if OOB
s_cselect_b32 s[sgprSubtileMGuard], 0, s[sgprSubtileMGuard] // remainder = 0 if OOB
s_min_u32 s8, s[sgprSubtileMGuard], 16             // validM_wave = min(remainder, waveGroupM=16) (precomputed for exec mask)
s_add_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 15 // ceil: remainder + (16-1)
s_lshr_b32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 4 // numValidD1Steps = ceil(remainder / 16)
s_min_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 1 // clamp to MIWaveTile[0]=1
/* N-guard: numValid16NBlocks = min(max(validN-waveBaseN,0), waveSpanN=48) >> 4 */
s_mul_i32 s[sgprSubtileNGuard], s[sgprWorkGroup1], 48 // WG1 * MT1
s_sub_u32 s[sgprSubtileNGuard], s[sgprSizeJ], s[sgprSubtileNGuard] // validN = SizeJ - WG1*MT1
s_sub_u32 s11, s[sgprSubtileNGuard], 48            // validN_wave - waveSpanN; SCC=1 if validN_wave < waveSpanN
s_cselect_b32 s[sgprSubtileNGuard], s[sgprSubtileNGuard], 48 // min(validN_wave, waveSpanN)
/* SubtileStoreAlign8: SubtileNGuard stores clamped (not >>4) for arbitrary N mask */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v18, v1, s24
v_lshlrev_b32 v18, 0x2, v18                        // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b128 v[28:31], v18 offset:0                // load Bias
ds_read_b128 v[32:35], v18 offset:1024             // load scaleAlpha
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_lshl_u32 v9, v5, v1, 1                       // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=1, coord0Vgpr=1 (multiple bpe)
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (1, 0, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+16:vgprValuC+16+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+18:vgprValuC+18+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+20:vgprValuC+20+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+22:vgprValuC+22+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16

/* permlane16 row-byte delta already hoisted out of the batch preamble */

/* 16bit dwordx4: lane_group*8 already hoisted out of the batch preamble */

s_waitcnt lgkmcnt(0)                               // dscnt(0) = 2 - 1 (bias) - 1 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], v[32:33], v[vgprValuC+16:vgprValuC+16+1] // *= ScaleAlphaVecVMulPK(32)(0)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], v[34:35], v[vgprValuC+18:vgprValuC+18+1] // *= ScaleAlphaVecVMulPK(32)(2)
v_pk_add_f32 v[vgprValuC+16:vgprValuC+16+1], v[28:29], v[vgprValuC+16:vgprValuC+16+1] // C += bias
v_pk_add_f32 v[vgprValuC+18:vgprValuC+18+1], v[30:31], v[vgprValuC+18:vgprValuC+18+1] // C += bias
s_cmpk_gt_u32 s[sgprSubtileNGuard], 0              // quick-exit: clamped > 0? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_8      // quick-exit: N OOB at blockIdxN=0, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N0_end_4  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s24, s[sgprWorkGroup0], 128              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s24                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 3, v13                              // waveId0 = waveId & 3
s_mov_b32 s24, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v13, v13, s24                         // wave_M_off = waveId0 * 32
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+16], v[vgprValuC+17] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+18], v[vgprValuC+19] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[24:25], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_3               // interior M block -> mask stays -1
s_lshl_b32 s26, s8, 2                              // validM_wave * 4
s_sub_u32 s26, 64, s26                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[24:25], -1, s26                       // M mask = -1 >> shiftAmt
label_align8_m_done_3:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_3               // interior N block -> mask unchanged
s_and_b32 s26, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_3               // partialN==0 -> full 16-col block
s_lshl_b32 s26, 1, s26                             // 1 << partialN
s_sub_u32 s26, s26, 1                              // (1 << partialN) - 1
s_lshl_b32 s27, s26, 16                            // replicate to hi16
s_or_b32 s26, s26, s27                             // N mask word = lo16 | hi16
s_and_b32 s24, s24, s26                            // mask_lo &= N mask
s_and_b32 s25, s25, s26                            // mask_hi &= N mask
label_align8_n_full_3:
label_align8_n_done_3:
s_mov_b64 exec, s[24:25]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N0_end_4:  /// end of N group blockIdxN=0 (M cbranch target)
v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], v[32:33], v[vgprValuC+20:vgprValuC+20+1] // *= ScaleAlphaVecVMulPK(32)(0)
v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], v[34:35], v[vgprValuC+22:vgprValuC+22+1] // *= ScaleAlphaVecVMulPK(32)(2)
v_pk_add_f32 v[vgprValuC+20:vgprValuC+20+1], v[28:29], v[vgprValuC+20:vgprValuC+20+1] // C += bias
v_pk_add_f32 v[vgprValuC+22:vgprValuC+22+1], v[30:31], v[vgprValuC+22:vgprValuC+22+1] // C += bias
s_mul_i32 s24, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s24        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // quick-exit: clamped > 16? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_8      // quick-exit: N OOB at blockIdxN=1, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N1_end_4  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s24, s[sgprWorkGroup0], 128              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s24                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 3, v13                              // waveId0 = waveId & 3
s_mov_b32 s24, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v13, v13, s24                         // wave_M_off = waveId0 * 32
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+20], v[vgprValuC+21] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+22], v[vgprValuC+23] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[24:25], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_4               // interior M block -> mask stays -1
s_lshl_b32 s26, s8, 2                              // validM_wave * 4
s_sub_u32 s26, 64, s26                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[24:25], -1, s26                       // M mask = -1 >> shiftAmt
label_align8_m_done_4:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_4               // interior N block -> mask unchanged
s_and_b32 s26, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_4               // partialN==0 -> full 16-col block
s_lshl_b32 s26, 1, s26                             // 1 << partialN
s_sub_u32 s26, s26, 1                              // (1 << partialN) - 1
s_lshl_b32 s27, s26, 16                            // replicate to hi16
s_or_b32 s26, s26, s27                             // N mask word = lo16 | hi16
s_and_b32 s24, s24, s26                            // mask_lo &= N mask
s_and_b32 s25, s25, s26                            // mask_hi &= N mask
label_align8_n_full_4:
label_align8_n_done_4:
s_mov_b64 exec, s[24:25]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N1_end_4:  /// end of N group blockIdxN=1 (M cbranch target)
label_subtile_all_stores_end_8:  /// end of all subtile NonEdge D stores
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Batch #1 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw4)                       */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
ds_read_b128 v[24:27], v18 offset:0                // load Bias
ds_read_b128 v[28:31], v18 offset:1024             // load scaleAlpha
v_accvgpr_read_b32 v[vgprValuC+16], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+17], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+18], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+19], acc11          // copy acc to vreg[11]

/* rC *= alpha batchElements=[(2, 0, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+16:vgprValuC+16+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+18:vgprValuC+18+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16

/* permlane16 row-byte delta already hoisted out of the batch preamble */

/* 16bit dwordx4: lane_group*8 already hoisted out of the batch preamble */

s_waitcnt lgkmcnt(0)                               // dscnt(0) = 2 - 1 (bias) - 1 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], v[28:29], v[vgprValuC+16:vgprValuC+16+1] // *= ScaleAlphaVecVMulPK(28)(0)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], v[30:31], v[vgprValuC+18:vgprValuC+18+1] // *= ScaleAlphaVecVMulPK(28)(2)
v_pk_add_f32 v[vgprValuC+16:vgprValuC+16+1], v[24:25], v[vgprValuC+16:vgprValuC+16+1] // C += bias
v_pk_add_f32 v[vgprValuC+18:vgprValuC+18+1], v[26:27], v[vgprValuC+18:vgprValuC+18+1] // C += bias
s_mul_i32 s24, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s24        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // quick-exit: clamped > 32? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_9      // quick-exit: N OOB at blockIdxN=2, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N2_end_4  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s24, s[sgprWorkGroup0], 128              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s24                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 3, v13                              // waveId0 = waveId & 3
s_mov_b32 s24, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v13, v13, s24                         // wave_M_off = waveId0 * 32
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+16], v[vgprValuC+17] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+18], v[vgprValuC+19] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[24:25], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_5               // interior M block -> mask stays -1
s_lshl_b32 s26, s8, 2                              // validM_wave * 4
s_sub_u32 s26, 64, s26                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[24:25], -1, s26                       // M mask = -1 >> shiftAmt
label_align8_m_done_5:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_5               // interior N block -> mask unchanged
s_and_b32 s26, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_5               // partialN==0 -> full 16-col block
s_lshl_b32 s26, 1, s26                             // 1 << partialN
s_sub_u32 s26, s26, 1                              // (1 << partialN) - 1
s_lshl_b32 s27, s26, 16                            // replicate to hi16
s_or_b32 s26, s26, s27                             // N mask word = lo16 | hi16
s_and_b32 s24, s24, s26                            // mask_lo &= N mask
s_and_b32 s25, s25, s26                            // mask_hi &= N mask
label_align8_n_full_5:
label_align8_n_done_5:
s_mov_b64 exec, s[24:25]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N2_end_4:  /// end of N group blockIdxN=2 (M cbranch target)
label_subtile_all_stores_end_9:  /// end of all subtile NonEdge D stores
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End_4                            // jump to end
label_GW_B0_FD0_VW4_GSU1_NonEdgeEnd:
label_GW_B0_FD0_VW4_GSU1_Then:
// edge store (deferred)
s_getpc_b64 s[24:25]                               // addr of next instr
s_add_i32 s26, label_GW_B0_FD0_VW4_Then_Deferred_3, 4 // target branch offset
s_cmp_ge_i32 s26, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_4             // jump when positive
s_abs_i32 s26, s26                                 // abs offset
s_sub_u32 s24, s24, s26                            // sub target branch offset
s_subb_u32 s25, s25, 0                             // sub high and carry
s_setpc_b64 s[24:25]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_3
label_ThenDeferredDir_4:
s_add_u32 s24, s24, s26                            // add target branch offset
s_addc_u32 s25, s25, 0                             // add high and carry
s_setpc_b64 s[24:25]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_3
/* ============================================================ */
/*  Edge store B0 FD0 VW4 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_FD0_VW4_Then_Deferred_Return_3:
// jump to end
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s8, label_GW_End_4, 4                    // target branch offset
s_cmp_ge_i32 s8, 0                                 // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_4       // jump when positive
s_abs_i32 s8, s8                                   // abs offset
s_sub_u32 s12, s12, s8                             // sub target branch offset
s_subb_u32 s13, s13, 0                             // sub high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_End_4
label_ThenDeferredReturnDir_4:
s_add_u32 s12, s12, s8                             // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_End_4
label_GW_B0_FD0_VW4_GSU1_Else:
label_GW_B0_FD0_VW1_GSU1_Else:
label_GW_B0_FD0_VW1_GSU1_Then:
// edge store (deferred)
s_getpc_b64 s[24:25]                               // addr of next instr
s_add_i32 s26, label_GW_B0_FD0_VW1_Then_Deferred_1, 4 // target branch offset
s_cmp_ge_i32 s26, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_3             // jump when positive
s_abs_i32 s26, s26                                 // abs offset
s_sub_u32 s24, s24, s26                            // sub target branch offset
s_subb_u32 s25, s25, 0                             // sub high and carry
s_setpc_b64 s[24:25]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_1
label_ThenDeferredDir_3:
s_add_u32 s24, s24, s26                            // add target branch offset
s_addc_u32 s25, s25, 0                             // add high and carry
s_setpc_b64 s[24:25]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_1
/* ============================================================ */
/*  Edge store B0 FD0 VW1 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B0_FD0_VW1_Then_Deferred_Return_1:
// jump to end
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s8, label_GW_End_4, 4                    // target branch offset
s_cmp_ge_i32 s8, 0                                 // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_3       // jump when positive
s_abs_i32 s8, s8                                   // abs offset
s_sub_u32 s12, s12, s8                             // sub target branch offset
s_subb_u32 s13, s13, 0                             // sub high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_End_4
label_ThenDeferredReturnDir_3:
s_add_u32 s12, s12, s8                             // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_End_4
label_GW_B1_GSU1:
label_GW_B1_FD0_GSU1:

/* Edge/NonEdge store path check (M): subtile-aligned remainder -> NonEdge paired store; unaligned -> Edge scalar store */
s_and_b32 s24, 63, s[sgprSizeI]                    // s24 = s[sgprSizeI] % 64
s_add_u32 s25, -0x1, s[sgprNumWorkGroups0]
s_cmp_ge_u32 s[sgprWorkGroup0], s25                // wg0 >= nwg0-1 ?
s_cselect_b32 s24, s24, 0                          // myRem = last WG ? rem : 0
s_and_b32 s24, s24, 7                              // myRem % 8 (subtile alignment check)
s_cmpk_gt_u32 s24, 0                               // not subtile-aligned → edge
s_cbranch_scc1 label_GW_B1_FD0_VW4_GSU1_Else       // jump to edge if not subtile-aligned

/* Edge/NonEdge store path check (N (isSize1)): subtile-aligned remainder -> NonEdge paired store; unaligned -> Edge scalar store */
s_mul_hi_u32 s27, s[sgprSizeJ], 178956971          // STATIC_DIV: divisor=48
s_mul_i32 s26, s[sgprSizeJ], 178956971             // tmp = dividend * magic
s_lshr_b64 s[26:27], s[26:27], 33                  // tmp = (dividend * magic) >> shift
s_mov_b32 s25, s26                                 // quotient
s_mul_i32 s26, s25, 48                             // quotient*divisor
s_sub_u32 s24, s[sgprSizeJ], s26                   // rReg = dividend - quotient*divisor
s_add_u32 s25, -0x1, s[sgprNumWorkGroups1]
s_cmp_ge_u32 s[sgprWorkGroup1], s25                // wg1 >= nwg1-1 ?
s_cselect_b32 s24, s24, 0                          // myRem = last WG ? rem : 0
s_and_b32 s24, s24, 0                              // myRem % 1 (subtile alignment check)
s_cmpk_gt_u32 s24, 0                               // not subtile-aligned → edge
s_cbranch_scc1 label_GW_B1_FD0_VW4_GSU1_Then       // jump to edge if not subtile-aligned
label_GW_B1_FD0_VW4_GSU1_NonEdge:

/* edge=0, allocate 4 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=0 elementsPerBatch=2 */

/* UseSubtileImpl NonEdge guards: numValidD1Steps (MatrixInstM=16) and numValid16NBlocks */
v_readfirstlane_b32 s8, v[vgprSerial]              // lane 0 serial of this wave
s_lshr_b32 s8, s8, 6                               // waveId = serial >> 6
s_and_b32 s8, s8, 3                                // waveIdM = waveId & (numWavesM-1=3)
/* M-guard: numValidD1Steps = min(ceil(max(validM-waveBase,0)/16), MIWaveTile[0]=1) */
s_mul_i32 s[sgprSubtileMGuard], s[sgprWorkGroup0], 64 // WG0 * MT0
s_mul_i32 s8, s8, 16                               // waveBase = waveIdM * waveGroupM(16)
s_add_u32 s8, s8, s[sgprSubtileMGuard]             // totalMOffset = waveBase + WG0*MT0
s_sub_u32 s[sgprSubtileMGuard], s[sgprSizeI], s8   // validM_wave = SizeI - totalMOffset; SCC=1 if OOB
s_cselect_b32 s[sgprSubtileMGuard], 0, s[sgprSubtileMGuard] // remainder = 0 if OOB
s_min_u32 s8, s[sgprSubtileMGuard], 16             // validM_wave = min(remainder, waveGroupM=16) (precomputed for exec mask)
s_add_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 15 // ceil: remainder + (16-1)
s_lshr_b32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 4 // numValidD1Steps = ceil(remainder / 16)
s_min_u32 s[sgprSubtileMGuard], s[sgprSubtileMGuard], 1 // clamp to MIWaveTile[0]=1
/* N-guard: numValid16NBlocks = min(max(validN-waveBaseN,0), waveSpanN=48) >> 4 */
s_mul_i32 s[sgprSubtileNGuard], s[sgprWorkGroup1], 48 // WG1 * MT1
s_sub_u32 s[sgprSubtileNGuard], s[sgprSizeJ], s[sgprSubtileNGuard] // validN = SizeJ - WG1*MT1
s_sub_u32 s11, s[sgprSubtileNGuard], 48            // validN_wave - waveSpanN; SCC=1 if validN_wave < waveSpanN
s_cselect_b32 s[sgprSubtileNGuard], s[sgprSubtileNGuard], 48 // min(validN_wave, waveSpanN)
/* SubtileStoreAlign8: SubtileNGuard stores clamped (not >>4) for arbitrary N mask */
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_add_lshl_u32 v17, v3, v1, 1                      // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=1, coord0Vgpr=1 (multiple bpe)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 0              // subtile C load: clamped > 0?
s_cselect_b32 s[sgprSrdC+2], BufferOOB, 0          // SrdC+2 = BufferOOB if N valid, else 0
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // subtile C load: numMBlocks > d0=0?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
buffer_load_dwordx2 v[28:29], v17, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v18, v1, s24
v_lshlrev_b32 v18, 0x2, v18                        // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b128 v[32:35], v18 offset:0                // load Bias
ds_read_b128 v[36:39], v18 offset:1024             // load scaleAlpha
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // subtile C load: clamped > 16?
s_cselect_b32 s[sgprSrdC+2], BufferOOB, 0          // SrdC+2 = BufferOOB if N valid, else 0
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // subtile C load: numMBlocks > d0=0?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
s_mul_i32 s24, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s24        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_dwordx2 v[30:31], v17, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
v_add_lshl_u32 v9, v5, v1, 1                       // optSingleColVgpr scaleToBpe: sharedAddrVgpr <- cinRowPtr + coord0, scaled by BPE. BSHERE:coord0=1, coord0Vgpr=1 (multiple bpe)
s_mov_b32 s[sgprSrdC+2], BufferOOB                 // restore SrdC+2 after subtile NonEdge C-load OOB gating
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (1, 0, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+16:vgprValuC+16+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+18:vgprValuC+18+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+20:vgprValuC+20+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+22:vgprValuC+22+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16

/* permlane16 row-byte delta already hoisted out of the batch preamble */

/* 16bit dwordx4: lane_group*8 already hoisted out of the batch preamble */

s_waitcnt lgkmcnt(0), vmcnt(1)                     // vlcnt(1) = 2 - 1 (beta) vscnt(0) dscnt(0) = 2 - 1 (bias) - 1 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], v[36:37], v[vgprValuC+16:vgprValuC+16+1] // *= ScaleAlphaVecVMulPK(36)(0)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], v[38:39], v[vgprValuC+18:vgprValuC+18+1] // *= ScaleAlphaVecVMulPK(36)(2)
v_cvt_f32_bf16 v6, v28 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+16], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v6, v28 src0_sel:WORD_1             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+17], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v6, v29 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+18], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v6, v29 src0_sel:WORD_1             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+19], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+16:vgprValuC+16+1], v[32:33], v[vgprValuC+16:vgprValuC+16+1] // C += bias
v_pk_add_f32 v[vgprValuC+18:vgprValuC+18+1], v[34:35], v[vgprValuC+18:vgprValuC+18+1] // C += bias
s_cmpk_gt_u32 s[sgprSubtileNGuard], 0              // quick-exit: clamped > 0? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_6      // quick-exit: N OOB at blockIdxN=0, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N0_end_3  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s24, s[sgprWorkGroup0], 128              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s24                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 3, v13                              // waveId0 = waveId & 3
s_mov_b32 s24, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v13, v13, s24                         // wave_M_off = waveId0 * 32
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+16], v[vgprValuC+17] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+18], v[vgprValuC+19] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[24:25], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done                 // interior M block -> mask stays -1
s_lshl_b32 s26, s8, 2                              // validM_wave * 4
s_sub_u32 s26, 64, s26                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[24:25], -1, s26                       // M mask = -1 >> shiftAmt
label_align8_m_done:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // clamped > 16? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done                 // interior N block -> mask unchanged
s_and_b32 s26, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full                 // partialN==0 -> full 16-col block
s_lshl_b32 s26, 1, s26                             // 1 << partialN
s_sub_u32 s26, s26, 1                              // (1 << partialN) - 1
s_lshl_b32 s27, s26, 16                            // replicate to hi16
s_or_b32 s26, s26, s27                             // N mask word = lo16 | hi16
s_and_b32 s24, s24, s26                            // mask_lo &= N mask
s_and_b32 s25, s25, s26                            // mask_hi &= N mask
label_align8_n_full:
label_align8_n_done:
s_mov_b64 exec, s[24:25]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N0_end_3:  /// end of N group blockIdxN=0 (M cbranch target)

s_waitcnt vmcnt(0)                                 // vlcnt(0) = 2 - 2 (beta) vscnt(0) (interleaved)
v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], v[36:37], v[vgprValuC+20:vgprValuC+20+1] // *= ScaleAlphaVecVMulPK(36)(0)
v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], v[38:39], v[vgprValuC+22:vgprValuC+22+1] // *= ScaleAlphaVecVMulPK(36)(2)
v_cvt_f32_bf16 v6, v30 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+20], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v6, v30 src0_sel:WORD_1             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+21], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v6, v31 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+22], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v6, v31 src0_sel:WORD_1             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+23], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+20:vgprValuC+20+1], v[32:33], v[vgprValuC+20:vgprValuC+20+1] // C += bias
v_pk_add_f32 v[vgprValuC+22:vgprValuC+22+1], v[34:35], v[vgprValuC+22:vgprValuC+22+1] // C += bias
s_mul_i32 s24, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s24        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 16             // quick-exit: clamped > 16? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_6      // quick-exit: N OOB at blockIdxN=1, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N1_end_3  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s24, s[sgprWorkGroup0], 128              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s24                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 3, v13                              // waveId0 = waveId & 3
s_mov_b32 s24, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v13, v13, s24                         // wave_M_off = waveId0 * 32
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+20], v[vgprValuC+21] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+22], v[vgprValuC+23] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[24:25], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_1               // interior M block -> mask stays -1
s_lshl_b32 s26, s8, 2                              // validM_wave * 4
s_sub_u32 s26, 64, s26                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[24:25], -1, s26                       // M mask = -1 >> shiftAmt
label_align8_m_done_1:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // clamped > 32? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_1               // interior N block -> mask unchanged
s_and_b32 s26, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_1               // partialN==0 -> full 16-col block
s_lshl_b32 s26, 1, s26                             // 1 << partialN
s_sub_u32 s26, s26, 1                              // (1 << partialN) - 1
s_lshl_b32 s27, s26, 16                            // replicate to hi16
s_or_b32 s26, s26, s27                             // N mask word = lo16 | hi16
s_and_b32 s24, s24, s26                            // mask_lo &= N mask
s_and_b32 s25, s25, s26                            // mask_hi &= N mask
label_align8_n_full_1:
label_align8_n_done_1:
s_mov_b64 exec, s[24:25]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N1_end_3:  /// end of N group blockIdxN=1 (M cbranch target)
label_subtile_all_stores_end_6:  /// end of all subtile NonEdge D stores
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=1 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Mask optSrdIncForRow=1 factorDim=0 */

/******************************************/
/* Global Write Beta Batch #1 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw4)                       */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // subtile C load: clamped > 32?
s_cselect_b32 s[sgprSrdC+2], BufferOOB, 0          // SrdC+2 = BufferOOB if N valid, else 0
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // subtile C load: numMBlocks > d0=0?
s_cselect_b32 s[sgprSrdC+2], s[sgprSrdC+2], 0      // SrdC+2 = SrdC+2 if M valid, else 0 (AND with N result)
s_mul_i32 s24, s[sgprStrideC1J], 32                // scale StrideC *= numRows(16) * bpe
s_add_u32 s[sgprSrdC+0], s[sgprSrdC+0], s24        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdC+1], s[sgprSrdC+1], 0         // incToNextRow(16): gra SRD += inc(upper)
buffer_load_dwordx2 v[24:25], v17, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
ds_read_b128 v[28:31], v18 offset:0                // load Bias
ds_read_b128 v[32:35], v18 offset:1024             // load scaleAlpha
s_mov_b32 s[sgprSrdC+2], BufferOOB                 // restore SrdC+2 after subtile NonEdge C-load OOB gating
v_accvgpr_read_b32 v[vgprValuC+16], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+17], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+18], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+19], acc11          // copy acc to vreg[11]

/* rC *= alpha batchElements=[(2, 0, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+16:vgprValuC+16+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+18:vgprValuC+18+1] op_sel_hi:[0,1,1] // *= alpha (pk)

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16

/* permlane16 row-byte delta already hoisted out of the batch preamble */

/* 16bit dwordx4: lane_group*8 already hoisted out of the batch preamble */

s_waitcnt 0                                        // vlcnt(0) = 1 - 1 (beta) vscnt(0) dscnt(0) = 2 - 1 (bias) - 1 (scaleAlphaVec) (interleaved)
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], v[32:33], v[vgprValuC+16:vgprValuC+16+1] // *= ScaleAlphaVecVMulPK(32)(0)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], v[34:35], v[vgprValuC+18:vgprValuC+18+1] // *= ScaleAlphaVecVMulPK(32)(2)
v_cvt_f32_bf16 v6, v24 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+16], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v6, v24 src0_sel:WORD_1             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+17], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v6, v25 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+18], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v6, v25 src0_sel:WORD_1             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+19], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+16:vgprValuC+16+1], v[28:29], v[vgprValuC+16:vgprValuC+16+1] // C += bias
v_pk_add_f32 v[vgprValuC+18:vgprValuC+18+1], v[30:31], v[vgprValuC+18:vgprValuC+18+1] // C += bias
s_mul_i32 s24, s[sgprStrideD1J], 32                // scale StrideD *= numRows(16) * bpe
s_add_u32 s[sgprSrdD+0], s[sgprSrdD+0], s24        // incToNextRow(16): gra SRD += inc(lower)
s_addc_u32 s[sgprSrdD+1], s[sgprSrdD+1], 0         // incToNextRow(16): gra SRD += inc(upper)
s_cmpk_gt_u32 s[sgprSubtileNGuard], 32             // quick-exit: clamped > 32? (OOB -> skip all stores)
s_cbranch_scc0 label_subtile_all_stores_end_7      // quick-exit: N OOB at blockIdxN=2, skip all remaining stores
s_cmpk_gt_u32 s[sgprSubtileMGuard], 0              // quick-exit: numValidMBlocks > 0? (OOB -> skip N group)
s_cbranch_scc0 label_subtile_skip_orphan_N2_end_3  // quick-exit: M OOB at blockIdxM=0, skip rest of N group

/* bf16 orphan subtile tt0=0: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2 */

/* compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets] */
v_and_b32 v12, 15, v[vgprSerial]                   // col_in_wave = lane_id & 15  (N-column index)
v_mul_lo_u32 v13, v12, s[sgprStrideD1J]            // col_in_wave * StrideD1J
v_lshlrev_b32 v12, 1, v13                          // N_col_off = col_in_wave * StrideD1J * 2
v_add_u32 v12, v12, v15                            // vaddr += LG_M_off (= vLGDelta = LG*4*bpe)
s_mul_i32 s24, s[sgprWorkGroup0], 128              // wg0_M_off = WorkGroup0 * MT0 * bpe
v_add_u32 v12, v12, s24                            // vaddr += wg0_M_off
v_lshrrev_b32 v13, 6, v[vgprSerial]                // waveId = Serial >> 6
v_and_b32 v13, 3, v13                              // waveId0 = waveId & 3
s_mov_b32 s24, 32                                  // waveM_stride_bpe=32
v_mul_lo_u32 v13, v13, s24                         // wave_M_off = waveId0 * 32
v_add_u32 v12, v12, v13                            // vaddr += wave_M_off
v_cvt_pk_bf16_f32 v10, v[vgprValuC+16], v[vgprValuC+17] // M-row+0/+1 -> bf16
v_cvt_pk_bf16_f32 v11, v[vgprValuC+18], v[vgprValuC+19] // M-row+2/+3 -> bf16
s_nop 0                                            // delay after pk_bf16
s_mov_b64 s[24:25], -1                             // mask = full
s_cmpk_gt_u32 s[sgprSubtileMGuard], 1              // SubtileMGuard > 1? (block fully interior)
s_cbranch_scc1 label_align8_m_done_2               // interior M block -> mask stays -1
s_lshl_b32 s26, s8, 2                              // validM_wave * 4
s_sub_u32 s26, 64, s26                             // shiftAmt = 64 - validRows * scale
s_lshr_b64 s[24:25], -1, s26                       // M mask = -1 >> shiftAmt
label_align8_m_done_2:
s_cmpk_gt_u32 s[sgprSubtileNGuard], 48             // clamped > 48? (interior: all 16 cols valid)
s_cbranch_scc1 label_align8_n_done_2               // interior N block -> mask unchanged
s_and_b32 s26, s[sgprSubtileNGuard], 15            // partialN = clamped %% 16, SCC=1 if non-zero
s_cbranch_scc0 label_align8_n_full_2               // partialN==0 -> full 16-col block
s_lshl_b32 s26, 1, s26                             // 1 << partialN
s_sub_u32 s26, s26, 1                              // (1 << partialN) - 1
s_lshl_b32 s27, s26, 16                            // replicate to hi16
s_or_b32 s26, s26, s27                             // N mask word = lo16 | hi16
s_and_b32 s24, s24, s26                            // mask_lo &= N mask
s_and_b32 s25, s25, s26                            // mask_hi &= N mask
label_align8_n_full_2:
label_align8_n_done_2:
s_mov_b64 exec, s[24:25]                           // apply exec mask

/* buffer_store_b64: write 4 bf16 M-rows at fixed N-col (orphan subtile) */
buffer_store_dwordx2 v[10:11], v12, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // orphan tt0=0 vc=0..3: 4 consecutive M-rows at fixed N-col
s_mov_b64 exec, -1                                 // restore exec
label_subtile_skip_orphan_N2_end_3:  /// end of N group blockIdxN=2 (M cbranch target)
label_subtile_all_stores_end_7:  /// end of all subtile NonEdge D stores
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
s_branch label_GW_End_4                            // jump to end
label_GW_B1_FD0_VW4_GSU1_NonEdgeEnd:
label_GW_B1_FD0_VW4_GSU1_Then:
// edge store (deferred)
s_getpc_b64 s[24:25]                               // addr of next instr
s_add_i32 s26, label_GW_B1_FD0_VW4_Then_Deferred, 4 // target branch offset
s_cmp_ge_i32 s26, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_2             // jump when positive
s_abs_i32 s26, s26                                 // abs offset
s_sub_u32 s24, s24, s26                            // sub target branch offset
s_subb_u32 s25, s25, 0                             // sub high and carry
s_setpc_b64 s[24:25]                               // branch to label_GW_B1_FD0_VW4_Then_Deferred
label_ThenDeferredDir_2:
s_add_u32 s24, s24, s26                            // add target branch offset
s_addc_u32 s25, s25, 0                             // add high and carry
s_setpc_b64 s[24:25]                               // branch to label_GW_B1_FD0_VW4_Then_Deferred
/* ============================================================ */
/*  Edge store B1 FD0 VW4 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B1_FD0_VW4_Then_Deferred_Return:
// jump to end
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s8, label_GW_End_4, 4                    // target branch offset
s_cmp_ge_i32 s8, 0                                 // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_2       // jump when positive
s_abs_i32 s8, s8                                   // abs offset
s_sub_u32 s12, s12, s8                             // sub target branch offset
s_subb_u32 s13, s13, 0                             // sub high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_End_4
label_ThenDeferredReturnDir_2:
s_add_u32 s12, s12, s8                             // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_End_4
label_GW_B1_FD0_VW4_GSU1_Else:
label_GW_B1_FD0_VW1_GSU1_Else:
label_GW_B1_FD0_VW1_GSU1_Then:
// edge store (deferred)
s_getpc_b64 s[24:25]                               // addr of next instr
s_add_i32 s26, label_GW_B1_FD0_VW1_Then_Deferred_1, 4 // target branch offset
s_cmp_ge_i32 s26, 0                                // check positive or negative
s_cbranch_scc1 label_ThenDeferredDir_1             // jump when positive
s_abs_i32 s26, s26                                 // abs offset
s_sub_u32 s24, s24, s26                            // sub target branch offset
s_subb_u32 s25, s25, 0                             // sub high and carry
s_setpc_b64 s[24:25]                               // branch to label_GW_B1_FD0_VW1_Then_Deferred_1
label_ThenDeferredDir_1:
s_add_u32 s24, s24, s26                            // add target branch offset
s_addc_u32 s25, s25, 0                             // add high and carry
s_setpc_b64 s[24:25]                               // branch to label_GW_B1_FD0_VW1_Then_Deferred_1
/* ============================================================ */
/*  Edge store B1 FD0 VW1 deferred to after persistent loop */
/*  (would have been inline here in non-deferred version) */
/* ============================================================ */
label_GW_B1_FD0_VW1_Then_Deferred_Return_1:
// jump to end
s_getpc_b64 s[12:13]                               // addr of next instr
s_add_i32 s8, label_GW_End_4, 4                    // target branch offset
s_cmp_ge_i32 s8, 0                                 // check positive or negative
s_cbranch_scc1 label_ThenDeferredReturnDir_1       // jump when positive
s_abs_i32 s8, s8                                   // abs offset
s_sub_u32 s12, s12, s8                             // sub target branch offset
s_subb_u32 s13, s13, 0                             // sub high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_End_4
label_ThenDeferredReturnDir_1:
s_add_u32 s12, s12, s8                             // add target branch offset
s_addc_u32 s13, s13, 0                             // add high and carry
s_setpc_b64 s[12:13]                               // branch to label_GW_End_4
label_GW_End_4:
label_SkipPostLoopStore:
// persistent loop done, skip deferred blocks
s_getpc_b64 s[24:25]                               // addr of next instr
s_add_i32 s26, label_KernelEnd, 4                  // target branch offset
s_add_u32 s24, s24, s26                            // add target branch offset
s_addc_u32 s25, s25, 0                             // add high and carry
s_setpc_b64 s[24:25]                               // branch to label_KernelEnd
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

/* edge=1, allocate 8 sgpr. perBatchTmpS=4 perBatchMaskS=0 perElementMaskS=2 elementsPerBatch=2 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=None optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw1:vaw:1); (0,0,0,1:vw1:vaw:1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[68:69], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[72:73], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[72:73], s[68:69], s[72:73]             // in0 && in1
v_add_lshl_u32 v20, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v20, v8, v20, s[72:73]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[68:69], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[74:75], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[74:75], s[68:69], s[74:75]             // in0 && in1
v_add_lshl_u32 v21, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v21, v8, v21, s[74:75]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc0            // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+13], acc1           // copy acc to vreg[1]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 0, 0, 1)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha

/* issue first atomic writes */
s_mov_b64 exec, s[72:73]                           // sgprs -> exec (before atomic)
buffer_atomic_add_f32 v[vgprValuC+5], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
s_mov_b64 exec, s[74:75]                           // sgprs -> exec (before atomic)
buffer_atomic_add_f32 v[vgprValuC+13], v21, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
s_mov_b64 exec, -1                                 // full mask -> exec
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=None optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (0,0,0,2:vw1:vaw:1); (0,0,0,3:vw1:vaw:1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[68:69], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[72:73], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[72:73], s[68:69], s[72:73]             // in0 && in1
v_add_lshl_u32 v20, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v20, v8, v20, s[72:73]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[68:69], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[74:75], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[74:75], s[68:69], s[74:75]             // in0 && in1
v_add_lshl_u32 v21, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v21, v8, v21, s[74:75]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc2            // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+13], acc3           // copy acc to vreg[3]

/* rC *= alpha batchElements=[(0, 0, 0, 2), (0, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha

/* issue first atomic writes */
s_mov_b64 exec, s[72:73]                           // sgprs -> exec (before atomic)
buffer_atomic_add_f32 v[vgprValuC+5], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
s_mov_b64 exec, s[74:75]                           // sgprs -> exec (before atomic)
buffer_atomic_add_f32 v[vgprValuC+13], v21, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
s_mov_b64 exec, -1                                 // full mask -> exec
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=None optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #2 (d1,d0,vc1,vc0) = */
/*    (1,0,0,0:vw1:vaw:1); (1,0,0,1:vw1:vaw:1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s68, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s68                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s68, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s68                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[68:69], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[72:73], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[72:73], s[68:69], s[72:73]             // in0 && in1
v_add_lshl_u32 v20, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v20, v8, v20, s[72:73]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[68:69], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[74:75], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[74:75], s[68:69], s[74:75]             // in0 && in1
v_add_lshl_u32 v21, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v21, v8, v21, s[74:75]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc4            // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+13], acc5           // copy acc to vreg[5]

/* rC *= alpha batchElements=[(1, 0, 0, 0), (1, 0, 0, 1)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha

/* issue first atomic writes */
s_mov_b64 exec, s[72:73]                           // sgprs -> exec (before atomic)
buffer_atomic_add_f32 v[vgprValuC+5], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
s_mov_b64 exec, s[74:75]                           // sgprs -> exec (before atomic)
buffer_atomic_add_f32 v[vgprValuC+13], v21, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
s_mov_b64 exec, -1                                 // full mask -> exec
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=None optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #3 (d1,d0,vc1,vc0) = */
/*    (1,0,0,2:vw1:vaw:1); (1,0,0,3:vw1:vaw:1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(1,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[68:69], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[72:73], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[72:73], s[68:69], s[72:73]             // in0 && in1
v_add_lshl_u32 v20, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v20, v8, v20, s[72:73]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[68:69], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[74:75], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[74:75], s[68:69], s[74:75]             // in0 && in1
v_add_lshl_u32 v21, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v21, v8, v21, s[74:75]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc6            // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+13], acc7           // copy acc to vreg[7]

/* rC *= alpha batchElements=[(1, 0, 0, 2), (1, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha

/* issue first atomic writes */
s_mov_b64 exec, s[72:73]                           // sgprs -> exec (before atomic)
buffer_atomic_add_f32 v[vgprValuC+5], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
s_mov_b64 exec, s[74:75]                           // sgprs -> exec (before atomic)
buffer_atomic_add_f32 v[vgprValuC+13], v21, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
s_mov_b64 exec, -1                                 // full mask -> exec
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=None optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #4 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw1:vaw:1); (2,0,0,1:vw1:vaw:1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s68, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s68                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s68, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s68                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[68:69], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[72:73], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[72:73], s[68:69], s[72:73]             // in0 && in1
v_add_lshl_u32 v20, v5, v1, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v20, v8, v20, s[72:73]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[68:69], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[74:75], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[74:75], s[68:69], s[74:75]             // in0 && in1
v_add_lshl_u32 v21, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v21, v8, v21, s[74:75]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc8            // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+13], acc9           // copy acc to vreg[9]

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 0, 0, 1)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha

/* issue first atomic writes */
s_mov_b64 exec, s[72:73]                           // sgprs -> exec (before atomic)
buffer_atomic_add_f32 v[vgprValuC+5], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
s_mov_b64 exec, s[74:75]                           // sgprs -> exec (before atomic)
buffer_atomic_add_f32 v[vgprValuC+13], v21, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
s_mov_b64 exec, -1                                 // full mask -> exec
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=None optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #5 (d1,d0,vc1,vc0) = */
/*    (2,0,0,2:vw1:vaw:1); (2,0,0,3:vw1:vaw:1) */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[68:69], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[72:73], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[72:73], s[68:69], s[72:73]             // in0 && in1
v_add_lshl_u32 v20, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v20, v8, v20, s[72:73]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[68:69], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[74:75], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[74:75], s[68:69], s[74:75]             // in0 && in1
v_add_lshl_u32 v21, v5, v6, 2                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v21, v8, v21, s[74:75]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc10           // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+13], acc11          // copy acc to vreg[11]

/* rC *= alpha batchElements=[(2, 0, 0, 2), (2, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha

/* issue first atomic writes */
s_mov_b64 exec, s[72:73]                           // sgprs -> exec (before atomic)
buffer_atomic_add_f32 v[vgprValuC+5], v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
s_mov_b64 exec, s[74:75]                           // sgprs -> exec (before atomic)
buffer_atomic_add_f32 v[vgprValuC+13], v21, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 // attempt write avi=0
s_mov_b64 exec, -1                                 // full mask -> exec
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[24:25]                               // addr of next instr
s_add_i32 s26, label_GW_B0_FD0_VW1_Then_Deferred_Return, 4 // target branch offset
s_cmp_ge_i32 s26, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir             // jump when positive
s_abs_i32 s26, s26                                 // abs offset
s_sub_u32 s24, s24, s26                            // sub target branch offset
s_subb_u32 s25, s25, 0                             // sub high and carry
s_setpc_b64 s[24:25]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_Return
label_DeferredReturnDir:
s_add_u32 s24, s24, s26                            // add target branch offset
s_addc_u32 s25, s25, 0                             // add high and carry
s_setpc_b64 s[24:25]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_Return
label_GW_B1_FD0_VW1_Then_Deferred_1:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=2 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw1); (0,0,0,1:vw1)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[24:25], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
v_add_lshl_u32 v21, v3, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v21, v8, v21, s[28:29]               // LDC clip if OOB. offset
s_nop 1                                            // gfx950 pilot dependency issue spacing
buffer_load_short_d16 v18, v21, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v22, v1, s24
v_lshlrev_b32 v22, 0x2, v22                        // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b32 v19, v22 offset:0                      // load Bias
ds_read_b32 v20, v22 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v21, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v21, v8, v21, s[28:29]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[24:25], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
v_add_lshl_u32 v26, v3, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v8, v26, s[28:29]               // LDC clip if OOB. offset
s_nop 1                                            // gfx950 pilot dependency issue spacing
buffer_load_short_d16 v23, v26, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v27, v6, s24
v_lshlrev_b32 v27, 0x2, v27                        // Bias address scaled by BPE
ds_read_b32 v24, v27 offset:0                      // load Bias
ds_read_b32 v25, v27 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v26, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v8, v26, s[28:29]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc0            // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+13], acc1           // copy acc to vreg[1]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 0, 0, 1)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+5], v20, v[vgprValuC+5]      // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v6, v18 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+5], v6, s[sgprBeta]         // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+5], v19, v[vgprValuC+5]      // C += bias
v_cvt_pk_bf16_f32 v9, v[vgprValuC+5], v[vgprValuC+5] // convert C to bf16 in gwvw==1
buffer_store_short v9, v21, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+13], v25, v[vgprValuC+13]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v6, v23 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+13], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+13], v24, v[vgprValuC+13]    // C += bias
v_cvt_pk_bf16_f32 v17, v[vgprValuC+13], v[vgprValuC+13] // convert C to bf16 in gwvw==1
buffer_store_short v17, v26, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (0,0,0,2:vw1); (0,0,0,3:vw1)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[24:25], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
v_add_lshl_u32 v21, v3, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v21, v8, v21, s[28:29]               // LDC clip if OOB. offset
s_nop 1                                            // gfx950 pilot dependency issue spacing
buffer_load_short_d16 v18, v21, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v22, v6, s24
v_lshlrev_b32 v22, 0x2, v22                        // Bias address scaled by BPE
ds_read_b32 v19, v22 offset:0                      // load Bias
ds_read_b32 v20, v22 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v21, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v21, v8, v21, s[28:29]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[24:25], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
v_add_lshl_u32 v26, v3, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v8, v26, s[28:29]               // LDC clip if OOB. offset
s_nop 1                                            // gfx950 pilot dependency issue spacing
buffer_load_short_d16 v23, v26, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v27, v6, s24
v_lshlrev_b32 v27, 0x2, v27                        // Bias address scaled by BPE
ds_read_b32 v24, v27 offset:0                      // load Bias
ds_read_b32 v25, v27 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v26, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v8, v26, s[28:29]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc2            // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+13], acc3           // copy acc to vreg[3]

/* rC *= alpha batchElements=[(0, 0, 0, 2), (0, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+5], v20, v[vgprValuC+5]      // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v6, v18 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+5], v6, s[sgprBeta]         // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+5], v19, v[vgprValuC+5]      // C += bias
v_cvt_pk_bf16_f32 v9, v[vgprValuC+5], v[vgprValuC+5] // convert C to bf16 in gwvw==1
buffer_store_short v9, v21, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+13], v25, v[vgprValuC+13]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v6, v23 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+13], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+13], v24, v[vgprValuC+13]    // C += bias
v_cvt_pk_bf16_f32 v17, v[vgprValuC+13], v[vgprValuC+13] // convert C to bf16 in gwvw==1
buffer_store_short v17, v26, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #2 (d1,d0,vc1,vc0) = */
/*    (1,0,0,0:vw1); (1,0,0,1:vw1)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s24, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s24                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s24, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s24                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[24:25], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
v_add_lshl_u32 v21, v3, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v21, v8, v21, s[28:29]               // LDC clip if OOB. offset
s_nop 1                                            // gfx950 pilot dependency issue spacing
buffer_load_short_d16 v18, v21, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v22, v1, s24
v_lshlrev_b32 v22, 0x2, v22                        // Bias address scaled by BPE
ds_read_b32 v19, v22 offset:0                      // load Bias
ds_read_b32 v20, v22 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v21, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v21, v8, v21, s[28:29]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[24:25], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
v_add_lshl_u32 v26, v3, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v8, v26, s[28:29]               // LDC clip if OOB. offset
s_nop 1                                            // gfx950 pilot dependency issue spacing
buffer_load_short_d16 v23, v26, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v27, v6, s24
v_lshlrev_b32 v27, 0x2, v27                        // Bias address scaled by BPE
ds_read_b32 v24, v27 offset:0                      // load Bias
ds_read_b32 v25, v27 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v26, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v8, v26, s[28:29]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc4            // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+13], acc5           // copy acc to vreg[5]

/* rC *= alpha batchElements=[(1, 0, 0, 0), (1, 0, 0, 1)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+5], v20, v[vgprValuC+5]      // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v6, v18 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+5], v6, s[sgprBeta]         // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+5], v19, v[vgprValuC+5]      // C += bias
v_cvt_pk_bf16_f32 v9, v[vgprValuC+5], v[vgprValuC+5] // convert C to bf16 in gwvw==1
buffer_store_short v9, v21, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+13], v25, v[vgprValuC+13]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v6, v23 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+13], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+13], v24, v[vgprValuC+13]    // C += bias
v_cvt_pk_bf16_f32 v17, v[vgprValuC+13], v[vgprValuC+13] // convert C to bf16 in gwvw==1
buffer_store_short v17, v26, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #3 (d1,d0,vc1,vc0) = */
/*    (1,0,0,2:vw1); (1,0,0,3:vw1)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(1,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[24:25], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
v_add_lshl_u32 v21, v3, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v21, v8, v21, s[28:29]               // LDC clip if OOB. offset
s_nop 1                                            // gfx950 pilot dependency issue spacing
buffer_load_short_d16 v18, v21, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v22, v6, s24
v_lshlrev_b32 v22, 0x2, v22                        // Bias address scaled by BPE
ds_read_b32 v19, v22 offset:0                      // load Bias
ds_read_b32 v20, v22 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v21, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v21, v8, v21, s[28:29]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[24:25], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
v_add_lshl_u32 v26, v3, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v8, v26, s[28:29]               // LDC clip if OOB. offset
s_nop 1                                            // gfx950 pilot dependency issue spacing
buffer_load_short_d16 v23, v26, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v27, v6, s24
v_lshlrev_b32 v27, 0x2, v27                        // Bias address scaled by BPE
ds_read_b32 v24, v27 offset:0                      // load Bias
ds_read_b32 v25, v27 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v26, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v8, v26, s[28:29]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc6            // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+13], acc7           // copy acc to vreg[7]

/* rC *= alpha batchElements=[(1, 0, 0, 2), (1, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+5], v20, v[vgprValuC+5]      // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v6, v18 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+5], v6, s[sgprBeta]         // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+5], v19, v[vgprValuC+5]      // C += bias
v_cvt_pk_bf16_f32 v9, v[vgprValuC+5], v[vgprValuC+5] // convert C to bf16 in gwvw==1
buffer_store_short v9, v21, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+13], v25, v[vgprValuC+13]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v6, v23 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+13], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+13], v24, v[vgprValuC+13]    // C += bias
v_cvt_pk_bf16_f32 v17, v[vgprValuC+13], v[vgprValuC+13] // convert C to bf16 in gwvw==1
buffer_store_short v17, v26, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #4 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw1); (2,0,0,1:vw1)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s24, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s24                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s24, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s24                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[24:25], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
v_add_lshl_u32 v21, v3, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v21, v8, v21, s[28:29]               // LDC clip if OOB. offset
s_nop 1                                            // gfx950 pilot dependency issue spacing
buffer_load_short_d16 v18, v21, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v22, v1, s24
v_lshlrev_b32 v22, 0x2, v22                        // Bias address scaled by BPE
ds_read_b32 v19, v22 offset:0                      // load Bias
ds_read_b32 v20, v22 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v21, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v21, v8, v21, s[28:29]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[24:25], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
v_add_lshl_u32 v26, v3, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v8, v26, s[28:29]               // LDC clip if OOB. offset
s_nop 1                                            // gfx950 pilot dependency issue spacing
buffer_load_short_d16 v23, v26, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v27, v6, s24
v_lshlrev_b32 v27, 0x2, v27                        // Bias address scaled by BPE
ds_read_b32 v24, v27 offset:0                      // load Bias
ds_read_b32 v25, v27 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v26, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v8, v26, s[28:29]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc8            // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+13], acc9           // copy acc to vreg[9]

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 0, 0, 1)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+5], v20, v[vgprValuC+5]      // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v6, v18 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+5], v6, s[sgprBeta]         // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+5], v19, v[vgprValuC+5]      // C += bias
v_cvt_pk_bf16_f32 v9, v[vgprValuC+5], v[vgprValuC+5] // convert C to bf16 in gwvw==1
buffer_store_short v9, v21, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+13], v25, v[vgprValuC+13]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v6, v23 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+13], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+13], v24, v[vgprValuC+13]    // C += bias
v_cvt_pk_bf16_f32 v17, v[vgprValuC+13], v[vgprValuC+13] // convert C to bf16 in gwvw==1
buffer_store_short v17, v26, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #5 (d1,d0,vc1,vc0) = */
/*    (2,0,0,2:vw1); (2,0,0,3:vw1)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[24:25], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
v_add_lshl_u32 v21, v3, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v21, v8, v21, s[28:29]               // LDC clip if OOB. offset
s_nop 1                                            // gfx950 pilot dependency issue spacing
buffer_load_short_d16 v18, v21, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v22, v6, s24
v_lshlrev_b32 v22, 0x2, v22                        // Bias address scaled by BPE
ds_read_b32 v19, v22 offset:0                      // load Bias
ds_read_b32 v20, v22 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v21, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v21, v8, v21, s[28:29]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[24:25], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
v_add_lshl_u32 v26, v3, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v8, v26, s[28:29]               // LDC clip if OOB. offset
s_nop 1                                            // gfx950 pilot dependency issue spacing
buffer_load_short_d16 v23, v26, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v27, v6, s24
v_lshlrev_b32 v27, 0x2, v27                        // Bias address scaled by BPE
ds_read_b32 v24, v27 offset:0                      // load Bias
ds_read_b32 v25, v27 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v26, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v26, v8, v26, s[28:29]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc10           // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+13], acc11          // copy acc to vreg[11]

/* rC *= alpha batchElements=[(2, 0, 0, 2), (2, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+5], v20, v[vgprValuC+5]      // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v6, v18 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+5], v6, s[sgprBeta]         // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+5], v19, v[vgprValuC+5]      // C += bias
v_cvt_pk_bf16_f32 v9, v[vgprValuC+5], v[vgprValuC+5] // convert C to bf16 in gwvw==1
buffer_store_short v9, v21, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+13], v25, v[vgprValuC+13]    // *= ScaleAlphaVecVMul
v_cvt_f32_bf16 v6, v23 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+13], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_add_f32 v[vgprValuC+13], v24, v[vgprValuC+13]    // C += bias
v_cvt_pk_bf16_f32 v17, v[vgprValuC+13], v[vgprValuC+13] // convert C to bf16 in gwvw==1
buffer_store_short v17, v26, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[24:25]                               // addr of next instr
s_add_i32 s26, label_GW_B1_FD0_VW1_Then_Deferred_Return_1, 4 // target branch offset
s_cmp_ge_i32 s26, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_1           // jump when positive
s_abs_i32 s26, s26                                 // abs offset
s_sub_u32 s24, s24, s26                            // sub target branch offset
s_subb_u32 s25, s25, 0                             // sub high and carry
s_setpc_b64 s[24:25]                               // branch to label_GW_B1_FD0_VW1_Then_Deferred_Return_1
label_DeferredReturnDir_1:
s_add_u32 s24, s24, s26                            // add target branch offset
s_addc_u32 s25, s25, 0                             // add high and carry
s_setpc_b64 s[24:25]                               // branch to label_GW_B1_FD0_VW1_Then_Deferred_Return_1
label_GW_B1_FD0_VW4_Then_Deferred:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=2 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[24:25], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
v_add_lshl_u32 v9, v3, v1, 1                       // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v9, v8, v9, s[28:29]                 // LDC clip if OOB. offset
s_nop 1                                            // gfx950 pilot dependency issue spacing
buffer_load_dwordx2 v[18:19], v9, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v17, v1, s24
v_lshlrev_b32 v17, 0x2, v17                        // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b128 v[28:31], v17 offset:0                // load Bias
ds_read_b128 v[32:35], v17 offset:1024             // load scaleAlpha
v_add_lshl_u32 v9, v5, v1, 1                       // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v9, v8, v9, s[28:29]                 // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s24, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s24                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s24, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s24                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[24:25], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
v_add_lshl_u32 v38, v3, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v38, v8, v38, s[28:29]               // LDC clip if OOB. offset
s_nop 1                                            // gfx950 pilot dependency issue spacing
buffer_load_dwordx2 v[36:37], v38, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v39, v1, s24
v_lshlrev_b32 v39, 0x2, v39                        // Bias address scaled by BPE
v_add_lshl_u32 v38, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v38, v8, v38, s[28:29]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (1, 0, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+16:vgprValuC+16+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+18:vgprValuC+18+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+20:vgprValuC+20+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+22:vgprValuC+22+1] op_sel_hi:[0,1,1] // *= alpha (pk)
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], v[32:33], v[vgprValuC+16:vgprValuC+16+1] // *= ScaleAlphaVecVMulPK(32)(0)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], v[34:35], v[vgprValuC+18:vgprValuC+18+1] // *= ScaleAlphaVecVMulPK(32)(2)
v_cvt_f32_bf16 v6, v18 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+16], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v6, v18 src0_sel:WORD_1             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+17], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v6, v19 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+18], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v6, v19 src0_sel:WORD_1             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+19], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+16:vgprValuC+16+1], v[28:29], v[vgprValuC+16:vgprValuC+16+1] // C += bias
v_pk_add_f32 v[vgprValuC+18:vgprValuC+18+1], v[30:31], v[vgprValuC+18:vgprValuC+18+1] // C += bias
v_cvt_pk_bf16_f32 v20, v[vgprValuC+16], v[vgprValuC+17] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v21, v[vgprValuC+18], v[vgprValuC+19] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[20:21], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], v[32:33], v[vgprValuC+20:vgprValuC+20+1] // *= ScaleAlphaVecVMulPK(32)(0)
v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], v[34:35], v[vgprValuC+22:vgprValuC+22+1] // *= ScaleAlphaVecVMulPK(32)(2)
v_cvt_f32_bf16 v6, v36 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+20], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v6, v36 src0_sel:WORD_1             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+21], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v6, v37 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+22], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v6, v37 src0_sel:WORD_1             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+23], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+20:vgprValuC+20+1], v[28:29], v[vgprValuC+20:vgprValuC+20+1] // C += bias
v_pk_add_f32 v[vgprValuC+22:vgprValuC+22+1], v[30:31], v[vgprValuC+22:vgprValuC+22+1] // C += bias
v_cvt_pk_bf16_f32 v24, v[vgprValuC+20], v[vgprValuC+21] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v25, v[vgprValuC+22], v[vgprValuC+23] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[24:25], v38, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Beta Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw4)                       */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s24, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s24                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s24, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s24                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[24:25], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
v_add_lshl_u32 v9, v3, v1, 1                       // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v9, v8, v9, s[28:29]                 // LDC clip if OOB. offset
s_nop 1                                            // gfx950 pilot dependency issue spacing
buffer_load_dwordx2 v[18:19], v9, s[sgprSrdC:sgprSrdC+3], 0 offen offset:0 // load C
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v17, v1, s24
v_lshlrev_b32 v17, 0x2, v17                        // Bias address scaled by BPE
ds_read_b128 v[24:27], v17 offset:0                // load Bias
ds_read_b128 v[28:31], v17 offset:1024             // load scaleAlpha
v_add_lshl_u32 v9, v5, v1, 1                       // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v9, v8, v9, s[28:29]                 // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+16], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+17], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+18], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+19], acc11          // copy acc to vreg[11]

/* rC *= alpha batchElements=[(2, 0, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+16:vgprValuC+16+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+18:vgprValuC+18+1] op_sel_hi:[0,1,1] // *= alpha (pk)
s_waitcnt 0                                        // wait for Beta, Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], v[28:29], v[vgprValuC+16:vgprValuC+16+1] // *= ScaleAlphaVecVMulPK(28)(0)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], v[30:31], v[vgprValuC+18:vgprValuC+18+1] // *= ScaleAlphaVecVMulPK(28)(2)
v_cvt_f32_bf16 v6, v18 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+16], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v6, v18 src0_sel:WORD_1             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+17], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v6, v19 src0_sel:WORD_0             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+18], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_cvt_f32_bf16 v6, v19 src0_sel:WORD_1             // cvt bf16 to fp32. 
v_fmac_f32 v[vgprValuC+19], v6, s[sgprBeta]        // finalSum = sum*alpha + C*beta
v_pk_add_f32 v[vgprValuC+16:vgprValuC+16+1], v[24:25], v[vgprValuC+16:vgprValuC+16+1] // C += bias
v_pk_add_f32 v[vgprValuC+18:vgprValuC+18+1], v[26:27], v[vgprValuC+18:vgprValuC+18+1] // C += bias
v_cvt_pk_bf16_f32 v20, v[vgprValuC+16], v[vgprValuC+17] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v21, v[vgprValuC+18], v[vgprValuC+19] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[20:21], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[24:25]                               // addr of next instr
s_add_i32 s26, label_GW_B1_FD0_VW4_Then_Deferred_Return, 4 // target branch offset
s_cmp_ge_i32 s26, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_2           // jump when positive
s_abs_i32 s26, s26                                 // abs offset
s_sub_u32 s24, s24, s26                            // sub target branch offset
s_subb_u32 s25, s25, 0                             // sub high and carry
s_setpc_b64 s[24:25]                               // branch to label_GW_B1_FD0_VW4_Then_Deferred_Return
label_DeferredReturnDir_2:
s_add_u32 s24, s24, s26                            // add target branch offset
s_addc_u32 s25, s25, 0                             // add high and carry
s_setpc_b64 s[24:25]                               // branch to label_GW_B1_FD0_VW4_Then_Deferred_Return
label_GW_B0_FD0_VW1_Then_Deferred_1:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=2 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw1); (0,0,0,1:vw1)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[24:25], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v21, v1, s24
v_lshlrev_b32 v21, 0x2, v21                        // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b32 v18, v21 offset:0                      // load Bias
ds_read_b32 v19, v21 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v20, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v20, v8, v20, s[28:29]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[24:25], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v25, v6, s24
v_lshlrev_b32 v25, 0x2, v25                        // Bias address scaled by BPE
ds_read_b32 v22, v25 offset:0                      // load Bias
ds_read_b32 v23, v25 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v24, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v24, v8, v24, s[28:29]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc0            // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+13], acc1           // copy acc to vreg[1]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (0, 0, 0, 1)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+5], v19, v[vgprValuC+5]      // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+5], v18, v[vgprValuC+5]      // C += bias
v_cvt_pk_bf16_f32 v9, v[vgprValuC+5], v[vgprValuC+5] // convert C to bf16 in gwvw==1
buffer_store_short v9, v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+13], v23, v[vgprValuC+13]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+13], v22, v[vgprValuC+13]    // C += bias
v_cvt_pk_bf16_f32 v17, v[vgprValuC+13], v[vgprValuC+13] // convert C to bf16 in gwvw==1
buffer_store_short v17, v24, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (0,0,0,2:vw1); (0,0,0,3:vw1)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[24:25], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v21, v6, s24
v_lshlrev_b32 v21, 0x2, v21                        // Bias address scaled by BPE
ds_read_b32 v18, v21 offset:0                      // load Bias
ds_read_b32 v19, v21 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v20, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v20, v8, v20, s[28:29]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(0,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[24:25], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v25, v6, s24
v_lshlrev_b32 v25, 0x2, v25                        // Bias address scaled by BPE
ds_read_b32 v22, v25 offset:0                      // load Bias
ds_read_b32 v23, v25 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v24, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v24, v8, v24, s[28:29]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc2            // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+13], acc3           // copy acc to vreg[3]

/* rC *= alpha batchElements=[(0, 0, 0, 2), (0, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+5], v19, v[vgprValuC+5]      // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+5], v18, v[vgprValuC+5]      // C += bias
v_cvt_pk_bf16_f32 v9, v[vgprValuC+5], v[vgprValuC+5] // convert C to bf16 in gwvw==1
buffer_store_short v9, v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+13], v23, v[vgprValuC+13]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+13], v22, v[vgprValuC+13]    // C += bias
v_cvt_pk_bf16_f32 v17, v[vgprValuC+13], v[vgprValuC+13] // convert C to bf16 in gwvw==1
buffer_store_short v17, v24, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #2 (d1,d0,vc1,vc0) = */
/*    (1,0,0,0:vw1); (1,0,0,1:vw1)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s24, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s24                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s24, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s24                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[24:25], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v21, v1, s24
v_lshlrev_b32 v21, 0x2, v21                        // Bias address scaled by BPE
ds_read_b32 v18, v21 offset:0                      // load Bias
ds_read_b32 v19, v21 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v20, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v20, v8, v20, s[28:29]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[24:25], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v25, v6, s24
v_lshlrev_b32 v25, 0x2, v25                        // Bias address scaled by BPE
ds_read_b32 v22, v25 offset:0                      // load Bias
ds_read_b32 v23, v25 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v24, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v24, v8, v24, s[28:29]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc4            // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+13], acc5           // copy acc to vreg[5]

/* rC *= alpha batchElements=[(1, 0, 0, 0), (1, 0, 0, 1)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+5], v19, v[vgprValuC+5]      // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+5], v18, v[vgprValuC+5]      // C += bias
v_cvt_pk_bf16_f32 v9, v[vgprValuC+5], v[vgprValuC+5] // convert C to bf16 in gwvw==1
buffer_store_short v9, v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+13], v23, v[vgprValuC+13]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+13], v22, v[vgprValuC+13]    // C += bias
v_cvt_pk_bf16_f32 v17, v[vgprValuC+13], v[vgprValuC+13] // convert C to bf16 in gwvw==1
buffer_store_short v17, v24, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #3 (d1,d0,vc1,vc0) = */
/*    (1,0,0,2:vw1); (1,0,0,3:vw1)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(1,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[24:25], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v21, v6, s24
v_lshlrev_b32 v21, 0x2, v21                        // Bias address scaled by BPE
ds_read_b32 v18, v21 offset:0                      // load Bias
ds_read_b32 v19, v21 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v20, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v20, v8, v20, s[28:29]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[24:25], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v25, v6, s24
v_lshlrev_b32 v25, 0x2, v25                        // Bias address scaled by BPE
ds_read_b32 v22, v25 offset:0                      // load Bias
ds_read_b32 v23, v25 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v24, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v24, v8, v24, s[28:29]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc6            // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+13], acc7           // copy acc to vreg[7]

/* rC *= alpha batchElements=[(1, 0, 0, 2), (1, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+5], v19, v[vgprValuC+5]      // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+5], v18, v[vgprValuC+5]      // C += bias
v_cvt_pk_bf16_f32 v9, v[vgprValuC+5], v[vgprValuC+5] // convert C to bf16 in gwvw==1
buffer_store_short v9, v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+13], v23, v[vgprValuC+13]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+13], v22, v[vgprValuC+13]    // C += bias
v_cvt_pk_bf16_f32 v17, v[vgprValuC+13], v[vgprValuC+13] // convert C to bf16 in gwvw==1
buffer_store_short v17, v24, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #4 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw1); (2,0,0,1:vw1)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s24, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s24                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s24, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s24                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[24:25], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v21, v1, s24
v_lshlrev_b32 v21, 0x2, v21                        // Bias address scaled by BPE
ds_read_b32 v18, v21 offset:0                      // load Bias
ds_read_b32 v19, v21 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v20, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v20, v8, v20, s[28:29]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,1) */
v_add_co_u32 v6, vcc, v1, 1                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[24:25], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v25, v6, s24
v_lshlrev_b32 v25, 0x2, v25                        // Bias address scaled by BPE
ds_read_b32 v22, v25 offset:0                      // load Bias
ds_read_b32 v23, v25 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v24, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v24, v8, v24, s[28:29]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc8            // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+13], acc9           // copy acc to vreg[9]

/* rC *= alpha batchElements=[(2, 0, 0, 0), (2, 0, 0, 1)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+5], v19, v[vgprValuC+5]      // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+5], v18, v[vgprValuC+5]      // C += bias
v_cvt_pk_bf16_f32 v9, v[vgprValuC+5], v[vgprValuC+5] // convert C to bf16 in gwvw==1
buffer_store_short v9, v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+13], v23, v[vgprValuC+13]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+13], v22, v[vgprValuC+13]    // C += bias
v_cvt_pk_bf16_f32 v17, v[vgprValuC+13], v[vgprValuC+13] // convert C to bf16 in gwvw==1
buffer_store_short v17, v24, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #5 (d1,d0,vc1,vc0) = */
/*    (2,0,0,2:vw1); (2,0,0,3:vw1)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,2) */
v_add_co_u32 v6, vcc, v1, 2                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[24:25], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v21, v6, s24
v_lshlrev_b32 v21, 0x2, v21                        // Bias address scaled by BPE
ds_read_b32 v18, v21 offset:0                      // load Bias
ds_read_b32 v19, v21 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v20, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v20, v8, v20, s[28:29]               // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(2,0,0,3) */
v_add_co_u32 v6, vcc, v1, 3                        // coord0.1: coord0 += d0*sg0*VW + vc0
v_cmp_lt_u32 s[24:25], v6, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v25, v6, s24
v_lshlrev_b32 v25, 0x2, v25                        // Bias address scaled by BPE
ds_read_b32 v22, v25 offset:0                      // load Bias
ds_read_b32 v23, v25 offset:1024                   // load scaleAlpha
v_add_lshl_u32 v24, v5, v6, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v24, v8, v24, s[28:29]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+5], acc10           // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+13], acc11          // copy acc to vreg[11]

/* rC *= alpha batchElements=[(2, 0, 0, 2), (2, 0, 0, 3)] */
v_mul_f32 v[vgprValuC+5], s[sgprAlpha], v[vgprValuC+5] // *= alpha
v_mul_f32 v[vgprValuC+13], s[sgprAlpha], v[vgprValuC+13] // *= alpha
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_mul_f32 v[vgprValuC+5], v19, v[vgprValuC+5]      // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+5], v18, v[vgprValuC+5]      // C += bias
v_cvt_pk_bf16_f32 v9, v[vgprValuC+5], v[vgprValuC+5] // convert C to bf16 in gwvw==1
buffer_store_short v9, v20, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_mul_f32 v[vgprValuC+13], v23, v[vgprValuC+13]    // *= ScaleAlphaVecVMul
v_add_f32 v[vgprValuC+13], v22, v[vgprValuC+13]    // C += bias
v_cvt_pk_bf16_f32 v17, v[vgprValuC+13], v[vgprValuC+13] // convert C to bf16 in gwvw==1
buffer_store_short v17, v24, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[24:25]                               // addr of next instr
s_add_i32 s26, label_GW_B0_FD0_VW1_Then_Deferred_Return_1, 4 // target branch offset
s_cmp_ge_i32 s26, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_3           // jump when positive
s_abs_i32 s26, s26                                 // abs offset
s_sub_u32 s24, s24, s26                            // sub target branch offset
s_subb_u32 s25, s25, 0                             // sub high and carry
s_setpc_b64 s[24:25]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_Return_1
label_DeferredReturnDir_3:
s_add_u32 s24, s24, s26                            // add target branch offset
s_addc_u32 s25, s25, 0                             // add high and carry
s_setpc_b64 s[24:25]                               // branch to label_GW_B0_FD0_VW1_Then_Deferred_Return_1
label_GW_B0_FD0_VW4_Then_Deferred_3:

/* edge=1, allocate 6 sgpr. perBatchTmpS=4 perBatchMaskS=2 perElementMaskS=0 elementsPerBatch=2 */
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #0 (d1,d0,vc1,vc0) = */
/*    (0,0,0,0:vw4); (1,0,0,0:vw4)        */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(0,0,0,0) */
v_cmp_lt_u32 s[24:25], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v17, v1, s24
v_lshlrev_b32 v17, 0x2, v17                        // Bias address scaled by BPE
s_waitcnt lgkmcnt(0)                               // Wait for LDS write
s_barrier                                          // LDS write barrier
ds_read_b128 v[28:31], v17 offset:0                // load Bias
ds_read_b128 v[32:35], v17 offset:1024             // load scaleAlpha
v_add_lshl_u32 v9, v5, v1, 1                       // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v9, v8, v9, s[28:29]                 // LDD clip if OOB. offset
/* (d1,vc1,d0,vc0)=(1,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s24, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s24                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s24, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s24                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[24:25], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v19, v1, s24
v_lshlrev_b32 v19, 0x2, v19                        // Bias address scaled by BPE
v_add_lshl_u32 v18, v5, v1, 1                      // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v18, v8, v18, s[28:29]               // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+16], acc0           // copy acc to vreg[0]
v_accvgpr_read_b32 v[vgprValuC+17], acc1           // copy acc to vreg[1]
v_accvgpr_read_b32 v[vgprValuC+18], acc2           // copy acc to vreg[2]
v_accvgpr_read_b32 v[vgprValuC+19], acc3           // copy acc to vreg[3]
v_accvgpr_read_b32 v[vgprValuC+20], acc4           // copy acc to vreg[4]
v_accvgpr_read_b32 v[vgprValuC+21], acc5           // copy acc to vreg[5]
v_accvgpr_read_b32 v[vgprValuC+22], acc6           // copy acc to vreg[6]
v_accvgpr_read_b32 v[vgprValuC+23], acc7           // copy acc to vreg[7]

/* rC *= alpha batchElements=[(0, 0, 0, 0), (1, 0, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+16:vgprValuC+16+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+18:vgprValuC+18+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+20:vgprValuC+20+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+22:vgprValuC+22+1] op_sel_hi:[0,1,1] // *= alpha (pk)
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], v[32:33], v[vgprValuC+16:vgprValuC+16+1] // *= ScaleAlphaVecVMulPK(32)(0)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], v[34:35], v[vgprValuC+18:vgprValuC+18+1] // *= ScaleAlphaVecVMulPK(32)(2)
v_pk_add_f32 v[vgprValuC+16:vgprValuC+16+1], v[28:29], v[vgprValuC+16:vgprValuC+16+1] // C += bias
v_pk_add_f32 v[vgprValuC+18:vgprValuC+18+1], v[30:31], v[vgprValuC+18:vgprValuC+18+1] // C += bias
v_cvt_pk_bf16_f32 v20, v[vgprValuC+16], v[vgprValuC+17] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v21, v[vgprValuC+18], v[vgprValuC+19] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[20:21], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
v_pk_mul_f32 v[vgprValuC+20:vgprValuC+20+1], v[32:33], v[vgprValuC+20:vgprValuC+20+1] // *= ScaleAlphaVecVMulPK(32)(0)
v_pk_mul_f32 v[vgprValuC+22:vgprValuC+22+1], v[34:35], v[vgprValuC+22:vgprValuC+22+1] // *= ScaleAlphaVecVMulPK(32)(2)
v_pk_add_f32 v[vgprValuC+20:vgprValuC+20+1], v[28:29], v[vgprValuC+20:vgprValuC+20+1] // C += bias
v_pk_add_f32 v[vgprValuC+22:vgprValuC+22+1], v[30:31], v[vgprValuC+22:vgprValuC+22+1] // C += bias
v_cvt_pk_bf16_f32 v24, v[vgprValuC+20], v[vgprValuC+21] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v25, v[vgprValuC+22], v[vgprValuC+23] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[24:25], v18, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
/* optSingleColVgpr=0 optSharedColVgpr=0 optSGPRUsage=BufferLoad_Edge_Mask optSrdIncForRow=0 factorDim=0 */

/******************************************/
/* Global Write Edge Batch #1 (d1,d0,vc1,vc0) = */
/*    (2,0,0,0:vw4)                       */
/******************************************/

/* calc coords, apply mask, and issue loads (if necessary) */
v_mov_b32 v8, BufferOOB
/* (d1,vc1,d0,vc0)=(2,0,0,0) */
v_add_co_u32 v2, vcc, v2, 16                       // coord1.1: coord1Vgpr += d1*sg1*VW + vc1

/* Fix for UseInitialStridesCD, emitAddressSetupCode */
s_mul_i32 s24, s[sgprStrideC1J], 16                // scale stride
v_add_i32 v3, v3, s24                              // ROWINC- Move cinRowPtr to next row
s_mul_i32 s24, s[sgprStrideD1J], 16                // scale stride
v_add_i32 v5, v5, s24                              // Move coutRowPtrD to next row
v_cmp_lt_u32 s[24:25], v1, s[sgprSizeI]            // coord0 < size0
v_cmp_lt_u32 s[28:29], v2, s[sgprSizeJ]            // coord1 < size1
s_and_b64 s[28:29], s[24:25], s[28:29]             // in0 && in1
s_mul_i32 s24, 64, s[sgprWorkGroup0]               // wgp0 * MT0
v_sub_u32 v17, v1, s24
v_lshlrev_b32 v17, 0x2, v17                        // Bias address scaled by BPE
ds_read_b128 v[24:27], v17 offset:0                // load Bias
ds_read_b128 v[28:31], v17 offset:1024             // load scaleAlpha
v_add_lshl_u32 v9, v5, v1, 1                       // scaleToBpe: accumulate d0 lower and *= bpe into Cin addr (multiple bpe)
v_cndmask_b32 v9, v8, v9, s[28:29]                 // LDD clip if OOB. offset
v_accvgpr_read_b32 v[vgprValuC+16], acc8           // copy acc to vreg[8]
v_accvgpr_read_b32 v[vgprValuC+17], acc9           // copy acc to vreg[9]
v_accvgpr_read_b32 v[vgprValuC+18], acc10          // copy acc to vreg[10]
v_accvgpr_read_b32 v[vgprValuC+19], acc11          // copy acc to vreg[11]

/* rC *= alpha batchElements=[(2, 0, 0, 0)] */
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+16:vgprValuC+16+1] op_sel_hi:[0,1,1] // *= alpha (pk)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], s[sgprAlpha:sgprAlpha+1], v[vgprValuC+18:vgprValuC+18+1] op_sel_hi:[0,1,1] // *= alpha (pk)
s_waitcnt lgkmcnt(0)                               // wait for Bias LDS, ScaleAlphaVec

/* apply mask, calc new C and issue writes */
v_mov_b32 v11, 0xffff0000                          // mask for pack two bfloat16 element to 32bit
v_mov_b32 v12, 0x7fff0000                          // fp32 Nan
v_mov_b32 v13, 0x7fff                              // rounding bias for bfloat16
v_pk_mul_f32 v[vgprValuC+16:vgprValuC+16+1], v[28:29], v[vgprValuC+16:vgprValuC+16+1] // *= ScaleAlphaVecVMulPK(28)(0)
v_pk_mul_f32 v[vgprValuC+18:vgprValuC+18+1], v[30:31], v[vgprValuC+18:vgprValuC+18+1] // *= ScaleAlphaVecVMulPK(28)(2)
v_pk_add_f32 v[vgprValuC+16:vgprValuC+16+1], v[24:25], v[vgprValuC+16:vgprValuC+16+1] // C += bias
v_pk_add_f32 v[vgprValuC+18:vgprValuC+18+1], v[26:27], v[vgprValuC+18:vgprValuC+18+1] // C += bias
v_cvt_pk_bf16_f32 v20, v[vgprValuC+16], v[vgprValuC+17] // convert C to bf16 and Pack with neighbor
v_cvt_pk_bf16_f32 v21, v[vgprValuC+18], v[vgprValuC+19] // convert C to bf16 and Pack with neighbor
buffer_store_dwordx2 v[20:21], v9, s[sgprSrdD:sgprSrdD+3], 0 offen offset:0 nt // store D
s_waitcnt lgkmcnt(0)                               // drain bias/SAV LDS reads
s_barrier                                          // sync waves before subtile paired stores
s_nop 0                                            // 1 wait state required when next inst writes vgprs held by previous dwordx4 store inst
// jump to end
s_getpc_b64 s[24:25]                               // addr of next instr
s_add_i32 s26, label_GW_B0_FD0_VW4_Then_Deferred_Return_3, 4 // target branch offset
s_cmp_ge_i32 s26, 0                                // check positive or negative
s_cbranch_scc1 label_DeferredReturnDir_4           // jump when positive
s_abs_i32 s26, s26                                 // abs offset
s_sub_u32 s24, s24, s26                            // sub target branch offset
s_subb_u32 s25, s25, 0                             // sub high and carry
s_setpc_b64 s[24:25]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_Return_3
label_DeferredReturnDir_4:
s_add_u32 s24, s24, s26                            // add target branch offset
s_addc_u32 s25, s25, 0                             // add high and carry
s_setpc_b64 s[24:25]                               // branch to label_GW_B0_FD0_VW4_Then_Deferred_Return_3
label_KernelEnd:
s_endpgm                                           // Kernel End
label_ASM_End:  /// The end of the kernel
