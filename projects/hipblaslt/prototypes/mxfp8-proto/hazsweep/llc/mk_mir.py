#!/usr/bin/env python3
"""mk_mir.py > tests.mir: one MIR function per producer -> consumer pair (adjacent, no wait states in between).
llc -mtriple=amdgcn-amd-amdhsa -mcpu=gfx950 -run-pass=post-RA-hazard-rec tests.mir shows the S_NOPs llc inserts."""
A8 = '$vgpr0_vgpr1_vgpr2_vgpr3_vgpr4_vgpr5_vgpr6_vgpr7'
B8 = '$vgpr8_vgpr9_vgpr10_vgpr11_vgpr12_vgpr13_vgpr14_vgpr15'
ACC4 = '$agpr0_agpr1_agpr2_agpr3'
ACC16 = '_'.join(f'$agpr{i}' if i == 0 else f'agpr{i}' for i in range(16))
V4 = '$vgpr40_vgpr41_vgpr42_vgpr43'
RSRC = '$sgpr8_sgpr9_sgpr10_sgpr11'
M16 = lambda d, a=A8, b=B8, c=None, sa='$vgpr17', sb='$vgpr18': f'{d} = V_MFMA_SCALE_F32_16X16X128_F8F6F4_f8_f8_e64 {a}, {b}, {c or d}, 0, 0, {sa}, {sb}, 0, 0, implicit $mode, implicit $exec'
M16V = lambda d, a=A8, b=B8, c=None: f'{d} = V_MFMA_SCALE_F32_16X16X128_F8F6F4_f8_f8_vgprcd_e64 {a}, {b}, {c or d}, 0, 0, $vgpr17, $vgpr18, 0, 0, implicit $mode, implicit $exec'
M32 = lambda d, c=None: f'{d} = V_MFMA_SCALE_F32_32X32X64_F8F6F4_f8_f8_e64 {A8}, {B8}, {c or d}, 0, 0, $vgpr17, $vgpr18, 0, 0, implicit $mode, implicit $exec'
LDSDMA = f'BUFFER_LOAD_DWORDX4_LDS_OFFEN $vgpr16, {RSRC}, 0, 0, 0, 0, implicit $exec, implicit $m0'
LDSDMA1 = f'BUFFER_LOAD_DWORD_LDS_OFFEN $vgpr16, {RSRC}, 0, 0, 0, 0, implicit $exec, implicit $m0'
T = {
  'm0_smov_ldsdma': ['$m0 = S_MOV_B32 0', LDSDMA],
  'm0_sadd_ldsdma': ['$m0 = S_ADD_U32 $m0, 1024, implicit-def $scc', LDSDMA1],
  'm0_smov_salu_ldsdma': ['$m0 = S_MOV_B32 0', '$sgpr30 = S_MOV_B32 1', LDSDMA],
  'm0_smov_valu_ldsdma': ['$m0 = S_MOV_B32 0', '$vgpr30 = V_MOV_B32_e32 1, implicit $exec', LDSDMA],
  'readfirstlane_sgpr_vmem_soffset': ['$sgpr20 = V_READFIRSTLANE_B32 $vgpr1, implicit $exec', f'$vgpr50 = BUFFER_LOAD_DWORD_OFFEN $vgpr16, {RSRC}, $sgpr20, 0, 0, 0, implicit $exec'],
  'readfirstlane_sgpr_vmem_rsrc': ['$sgpr8 = V_READFIRSTLANE_B32 $vgpr1, implicit $exec', f'$vgpr50 = BUFFER_LOAD_DWORD_OFFEN $vgpr16, {RSRC}, 0, 0, 0, 0, implicit $exec'],
  'readfirstlane_sgpr_ldsdma_soffset': ['$sgpr20 = V_READFIRSTLANE_B32 $vgpr1, implicit $exec', f'BUFFER_LOAD_DWORDX4_LDS_OFFEN $vgpr16, {RSRC}, $sgpr20, 0, 0, 0, implicit $exec, implicit $m0'],
  'valu_vgpr_readfirstlane': ['$vgpr1 = V_ADD_U32_e32 1, $vgpr2, implicit $exec', '$sgpr20 = V_READFIRSTLANE_B32 $vgpr1, implicit $exec'],
  'readfirstlane_sgpr_valu_read': ['$sgpr20 = V_READFIRSTLANE_B32 $vgpr1, implicit $exec', '$vgpr3 = V_ADD_U32_e64 $sgpr20, $vgpr2, 0, implicit $exec'],
  'readfirstlane_sgpr_salu_read': ['$sgpr20 = V_READFIRSTLANE_B32 $vgpr1, implicit $exec', '$sgpr21 = S_ADD_U32 $sgpr20, 1, implicit-def $scc'],
  'readfirstlane_sgpr_readlane_sel': ['$sgpr20 = V_READFIRSTLANE_B32 $vgpr1, implicit $exec', '$sgpr21 = V_READLANE_B32 $vgpr2, $sgpr20'],
  'mfma16_acc_accvgpr_read': [M16(ACC4), '$vgpr60 = V_ACCVGPR_READ_B32_e64 $agpr0, implicit $exec'],
  'mfma32_acc_accvgpr_read': [M32(ACC16), '$vgpr60 = V_ACCVGPR_READ_B32_e64 $agpr0, implicit $exec'],
  'mfma16_vgpr_valu_read': [M16V(V4), '$vgpr60 = V_MOV_B32_e32 $vgpr40, implicit $exec'],
  'mfma16_vgpr_store_data': [M16V(V4), f'BUFFER_STORE_DWORDX4_OFFEN {V4}, $vgpr16, {RSRC}, 0, 0, 0, 0, implicit $exec'],
  'mfma16_vgpr_ds_write': [M16V(V4), 'DS_WRITE_B32_gfx9 $vgpr16, $vgpr40, 0, 0, implicit $exec'],
  'mfma16_vgpr_valu_waw': [M16V(V4), '$vgpr40 = V_MOV_B32_e32 0, implicit $exec'],
  'mfma16_srcc_valu_war': [M16V('$vgpr44_vgpr45_vgpr46_vgpr47', c=V4), '$vgpr40 = V_MOV_B32_e32 0, implicit $exec'],
  'mfma16_same_acc_chain': [M16(ACC4), M16(ACC4)],
  'mfma16_acc_to_other_mfma_srcc_overlap': [M16(ACC4), M16('$agpr4_agpr5_agpr6_agpr7', c=ACC4)],
  'mfma16_dst_to_mfma_srcA': [M16V('$vgpr0_vgpr1_vgpr2_vgpr3'), M16V(V4)],
  'valu_vgpr_mfma_srcA': ['$vgpr0 = V_MOV_B32_e32 0, implicit $exec', M16(ACC4)],
  'valu_vgpr_mfma_scale': ['$vgpr17 = V_LSHRREV_B32_e32 8, $vgpr19, implicit $exec', M16(ACC4)],
  'accvgpr_write_mfma_srcc': ['$agpr0 = V_ACCVGPR_WRITE_B32_e64 0, implicit $exec', M16(ACC4)],
  'store_x4_sgpr_soffset_valu_overwrite': [f'BUFFER_STORE_DWORDX4_OFFEN {V4}, $vgpr16, {RSRC}, $sgpr20, 0, 0, 0, implicit $exec', '$vgpr40 = V_MOV_B32_e32 0, implicit $exec'],
  'store_x4_imm_soffset_valu_overwrite': [f'BUFFER_STORE_DWORDX4_OFFEN {V4}, $vgpr16, {RSRC}, 0, 0, 0, 0, implicit $exec', '$vgpr40 = V_MOV_B32_e32 0, implicit $exec'],
  'store_x2_valu_overwrite': [f'BUFFER_STORE_DWORDX2_OFFEN $vgpr40_vgpr41, $vgpr16, {RSRC}, 0, 0, 0, 0, implicit $exec', '$vgpr40 = V_MOV_B32_e32 0, implicit $exec'],
  'global_store_x4_valu_overwrite': [f'GLOBAL_STORE_DWORDX4 $vgpr16_vgpr17, {V4}, 0, 0, implicit $exec', '$vgpr40 = V_MOV_B32_e32 0, implicit $exec'],
  'valu_vgpr_permlane16_swap': ['$vgpr1 = V_ADD_U32_e32 1, $vgpr2, implicit $exec', '$vgpr1, $vgpr3 = V_PERMLANE16_SWAP_B32_e32 $vgpr1, $vgpr3, implicit $exec'],
  'valu_vgpr_permlane32_swap': ['$vgpr1 = V_ADD_U32_e32 1, $vgpr2, implicit $exec', '$vgpr1, $vgpr3 = V_PERMLANE32_SWAP_B32_e32 $vgpr1, $vgpr3, implicit $exec'],
  'vcmp_vcc_valu_read': ['$vcc = V_CMP_EQ_U32_e64 $vgpr1, $vgpr2, implicit $exec', '$vgpr3 = V_CNDMASK_B32_e32 $vgpr4, $vgpr5, implicit $vcc, implicit $exec'],
  'vcmp_sgpr_vmem': ['$sgpr20_sgpr21 = V_CMP_EQ_U32_e64 $vgpr1, $vgpr2, implicit $exec', f'$vgpr50 = BUFFER_LOAD_DWORD_OFFEN $vgpr16, {RSRC}, $sgpr20, 0, 0, 0, implicit $exec'],
  'cvt_pk_bf16_valu_read': ['$vgpr3 = V_CVT_PK_BF16_F32_e64 0, $vgpr1, 0, $vgpr2, 0, 0, implicit $mode, implicit $exec', '$vgpr4 = V_MOV_B32_e32 $vgpr3, implicit $exec'],
  'sdwa_word1_valu_read': ['$vgpr3 = V_MOV_B32_sdwa 0, $vgpr1, 0, 5, 2, 4, implicit $exec, implicit $vgpr3(tied-def 0)', '$vgpr4 = V_MOV_B32_e32 $vgpr3, implicit $exec'],
  'valu_exec_readfirstlane': ['$exec = V_CMP_EQ_U32_e64 $vgpr1, $vgpr2, implicit $exec', '$sgpr20 = V_READFIRSTLANE_B32 $vgpr1, implicit $exec'],
  'salu_sgpr_vmem_soffset': ['$sgpr20 = S_MOV_B32 0', f'$vgpr50 = BUFFER_LOAD_DWORD_OFFEN $vgpr16, {RSRC}, $sgpr20, 0, 0, 0, implicit $exec'],
  'ds_read_mfma': ['$vgpr0_vgpr1 = DS_READ_B64_gfx9 $vgpr16, 0, 0, implicit $exec', M16(ACC4)],
}
print('---')
for name, body in T.items():
    print(f'name: {name}\ntracksRegLiveness: false\nbody: |\n  bb.0:')
    for b in body: print('    ' + b)
    print('    S_ENDPGM 0\n---')
