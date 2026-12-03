	.amdgcn_target "amdgcn-amd-amdhsa--gfx950"
	.amdhsa_code_object_version 6
	.text
	.globl	m0_smov_ldsdma                  ; -- Begin function m0_smov_ldsdma
	.p2align	2
	.type	m0_smov_ldsdma,@function
m0_smov_ldsdma:                         ; @m0_smov_ldsdma
; %bb.0:
	s_mov_b32 m0, 0
	s_nop 0
	buffer_load_dwordx4 v16, s[8:11], 0 offen lds
	s_endpgm
.Lfunc_end0:
	.size	m0_smov_ldsdma, .Lfunc_end0-m0_smov_ldsdma
                                        ; -- End function
	.set m0_smov_ldsdma.num_vgpr, 17
	.set m0_smov_ldsdma.num_agpr, 0
	.set m0_smov_ldsdma.numbered_sgpr, 12
	.set m0_smov_ldsdma.num_named_barrier, 0
	.set m0_smov_ldsdma.private_seg_size, 0
	.set m0_smov_ldsdma.uses_vcc, 0
	.set m0_smov_ldsdma.uses_flat_scratch, 0
	.set m0_smov_ldsdma.has_dyn_sized_stack, 0
	.set m0_smov_ldsdma.has_recursion, 0
	.set m0_smov_ldsdma.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 20
; TotalNumSgprs: 18
; NumVgprs: 17
; NumAgprs: 0
; TotalNumVgprs: 17
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	m0_sadd_ldsdma                  ; -- Begin function m0_sadd_ldsdma
	.p2align	2
	.type	m0_sadd_ldsdma,@function
m0_sadd_ldsdma:                         ; @m0_sadd_ldsdma
; %bb.0:
	s_add_u32 m0, m0, 0x400
	s_nop 0
	buffer_load_dword v16, s[8:11], 0 offen lds
	s_endpgm
.Lfunc_end1:
	.size	m0_sadd_ldsdma, .Lfunc_end1-m0_sadd_ldsdma
                                        ; -- End function
	.set m0_sadd_ldsdma.num_vgpr, 17
	.set m0_sadd_ldsdma.num_agpr, 0
	.set m0_sadd_ldsdma.numbered_sgpr, 12
	.set m0_sadd_ldsdma.num_named_barrier, 0
	.set m0_sadd_ldsdma.private_seg_size, 0
	.set m0_sadd_ldsdma.uses_vcc, 0
	.set m0_sadd_ldsdma.uses_flat_scratch, 0
	.set m0_sadd_ldsdma.has_dyn_sized_stack, 0
	.set m0_sadd_ldsdma.has_recursion, 0
	.set m0_sadd_ldsdma.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 24
; TotalNumSgprs: 18
; NumVgprs: 17
; NumAgprs: 0
; TotalNumVgprs: 17
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	m0_smov_salu_ldsdma             ; -- Begin function m0_smov_salu_ldsdma
	.p2align	2
	.type	m0_smov_salu_ldsdma,@function
m0_smov_salu_ldsdma:                    ; @m0_smov_salu_ldsdma
; %bb.0:
	s_mov_b32 m0, 0
	s_mov_b32 s30, 1
	buffer_load_dwordx4 v16, s[8:11], 0 offen lds
	s_endpgm
.Lfunc_end2:
	.size	m0_smov_salu_ldsdma, .Lfunc_end2-m0_smov_salu_ldsdma
                                        ; -- End function
	.set m0_smov_salu_ldsdma.num_vgpr, 17
	.set m0_smov_salu_ldsdma.num_agpr, 0
	.set m0_smov_salu_ldsdma.numbered_sgpr, 31
	.set m0_smov_salu_ldsdma.num_named_barrier, 0
	.set m0_smov_salu_ldsdma.private_seg_size, 0
	.set m0_smov_salu_ldsdma.uses_vcc, 0
	.set m0_smov_salu_ldsdma.uses_flat_scratch, 0
	.set m0_smov_salu_ldsdma.has_dyn_sized_stack, 0
	.set m0_smov_salu_ldsdma.has_recursion, 0
	.set m0_smov_salu_ldsdma.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 20
; TotalNumSgprs: 37
; NumVgprs: 17
; NumAgprs: 0
; TotalNumVgprs: 17
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	m0_smov_valu_ldsdma             ; -- Begin function m0_smov_valu_ldsdma
	.p2align	2
	.type	m0_smov_valu_ldsdma,@function
m0_smov_valu_ldsdma:                    ; @m0_smov_valu_ldsdma
; %bb.0:
	s_mov_b32 m0, 0
	v_mov_b32_e32 v30, 1
	buffer_load_dwordx4 v16, s[8:11], 0 offen lds
	s_endpgm
.Lfunc_end3:
	.size	m0_smov_valu_ldsdma, .Lfunc_end3-m0_smov_valu_ldsdma
                                        ; -- End function
	.set m0_smov_valu_ldsdma.num_vgpr, 31
	.set m0_smov_valu_ldsdma.num_agpr, 0
	.set m0_smov_valu_ldsdma.numbered_sgpr, 12
	.set m0_smov_valu_ldsdma.num_named_barrier, 0
	.set m0_smov_valu_ldsdma.private_seg_size, 0
	.set m0_smov_valu_ldsdma.uses_vcc, 0
	.set m0_smov_valu_ldsdma.uses_flat_scratch, 0
	.set m0_smov_valu_ldsdma.has_dyn_sized_stack, 0
	.set m0_smov_valu_ldsdma.has_recursion, 0
	.set m0_smov_valu_ldsdma.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 20
; TotalNumSgprs: 18
; NumVgprs: 31
; NumAgprs: 0
; TotalNumVgprs: 31
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	readfirstlane_sgpr_vmem_soffset ; -- Begin function readfirstlane_sgpr_vmem_soffset
	.p2align	2
	.type	readfirstlane_sgpr_vmem_soffset,@function
readfirstlane_sgpr_vmem_soffset:        ; @readfirstlane_sgpr_vmem_soffset
; %bb.0:
	v_readfirstlane_b32 s20, v1
	s_nop 4
	buffer_load_dword v50, v16, s[8:11], s20 offen
	s_endpgm
.Lfunc_end4:
	.size	readfirstlane_sgpr_vmem_soffset, .Lfunc_end4-readfirstlane_sgpr_vmem_soffset
                                        ; -- End function
	.set readfirstlane_sgpr_vmem_soffset.num_vgpr, 51
	.set readfirstlane_sgpr_vmem_soffset.num_agpr, 0
	.set readfirstlane_sgpr_vmem_soffset.numbered_sgpr, 21
	.set readfirstlane_sgpr_vmem_soffset.num_named_barrier, 0
	.set readfirstlane_sgpr_vmem_soffset.private_seg_size, 0
	.set readfirstlane_sgpr_vmem_soffset.uses_vcc, 0
	.set readfirstlane_sgpr_vmem_soffset.uses_flat_scratch, 0
	.set readfirstlane_sgpr_vmem_soffset.has_dyn_sized_stack, 0
	.set readfirstlane_sgpr_vmem_soffset.has_recursion, 0
	.set readfirstlane_sgpr_vmem_soffset.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 20
; TotalNumSgprs: 27
; NumVgprs: 51
; NumAgprs: 0
; TotalNumVgprs: 51
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	readfirstlane_sgpr_vmem_rsrc    ; -- Begin function readfirstlane_sgpr_vmem_rsrc
	.p2align	2
	.type	readfirstlane_sgpr_vmem_rsrc,@function
readfirstlane_sgpr_vmem_rsrc:           ; @readfirstlane_sgpr_vmem_rsrc
; %bb.0:
	v_readfirstlane_b32 s8, v1
	s_nop 4
	buffer_load_dword v50, v16, s[8:11], 0 offen
	s_endpgm
.Lfunc_end5:
	.size	readfirstlane_sgpr_vmem_rsrc, .Lfunc_end5-readfirstlane_sgpr_vmem_rsrc
                                        ; -- End function
	.set readfirstlane_sgpr_vmem_rsrc.num_vgpr, 51
	.set readfirstlane_sgpr_vmem_rsrc.num_agpr, 0
	.set readfirstlane_sgpr_vmem_rsrc.numbered_sgpr, 12
	.set readfirstlane_sgpr_vmem_rsrc.num_named_barrier, 0
	.set readfirstlane_sgpr_vmem_rsrc.private_seg_size, 0
	.set readfirstlane_sgpr_vmem_rsrc.uses_vcc, 0
	.set readfirstlane_sgpr_vmem_rsrc.uses_flat_scratch, 0
	.set readfirstlane_sgpr_vmem_rsrc.has_dyn_sized_stack, 0
	.set readfirstlane_sgpr_vmem_rsrc.has_recursion, 0
	.set readfirstlane_sgpr_vmem_rsrc.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 20
; TotalNumSgprs: 18
; NumVgprs: 51
; NumAgprs: 0
; TotalNumVgprs: 51
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	readfirstlane_sgpr_ldsdma_soffset ; -- Begin function readfirstlane_sgpr_ldsdma_soffset
	.p2align	2
	.type	readfirstlane_sgpr_ldsdma_soffset,@function
readfirstlane_sgpr_ldsdma_soffset:      ; @readfirstlane_sgpr_ldsdma_soffset
; %bb.0:
	v_readfirstlane_b32 s20, v1
	s_nop 4
	buffer_load_dwordx4 v16, s[8:11], s20 offen lds
	s_endpgm
.Lfunc_end6:
	.size	readfirstlane_sgpr_ldsdma_soffset, .Lfunc_end6-readfirstlane_sgpr_ldsdma_soffset
                                        ; -- End function
	.set readfirstlane_sgpr_ldsdma_soffset.num_vgpr, 17
	.set readfirstlane_sgpr_ldsdma_soffset.num_agpr, 0
	.set readfirstlane_sgpr_ldsdma_soffset.numbered_sgpr, 21
	.set readfirstlane_sgpr_ldsdma_soffset.num_named_barrier, 0
	.set readfirstlane_sgpr_ldsdma_soffset.private_seg_size, 0
	.set readfirstlane_sgpr_ldsdma_soffset.uses_vcc, 0
	.set readfirstlane_sgpr_ldsdma_soffset.uses_flat_scratch, 0
	.set readfirstlane_sgpr_ldsdma_soffset.has_dyn_sized_stack, 0
	.set readfirstlane_sgpr_ldsdma_soffset.has_recursion, 0
	.set readfirstlane_sgpr_ldsdma_soffset.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 20
; TotalNumSgprs: 27
; NumVgprs: 17
; NumAgprs: 0
; TotalNumVgprs: 17
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	valu_vgpr_readfirstlane         ; -- Begin function valu_vgpr_readfirstlane
	.p2align	2
	.type	valu_vgpr_readfirstlane,@function
valu_vgpr_readfirstlane:                ; @valu_vgpr_readfirstlane
; %bb.0:
	v_add_u32_e32 v1, 1, v2
	s_nop 0
	v_readfirstlane_b32 s20, v1
	s_endpgm
.Lfunc_end7:
	.size	valu_vgpr_readfirstlane, .Lfunc_end7-valu_vgpr_readfirstlane
                                        ; -- End function
	.set valu_vgpr_readfirstlane.num_vgpr, 3
	.set valu_vgpr_readfirstlane.num_agpr, 0
	.set valu_vgpr_readfirstlane.numbered_sgpr, 21
	.set valu_vgpr_readfirstlane.num_named_barrier, 0
	.set valu_vgpr_readfirstlane.private_seg_size, 0
	.set valu_vgpr_readfirstlane.uses_vcc, 0
	.set valu_vgpr_readfirstlane.uses_flat_scratch, 0
	.set valu_vgpr_readfirstlane.has_dyn_sized_stack, 0
	.set valu_vgpr_readfirstlane.has_recursion, 0
	.set valu_vgpr_readfirstlane.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 16
; TotalNumSgprs: 27
; NumVgprs: 3
; NumAgprs: 0
; TotalNumVgprs: 3
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	readfirstlane_sgpr_valu_read    ; -- Begin function readfirstlane_sgpr_valu_read
	.p2align	2
	.type	readfirstlane_sgpr_valu_read,@function
readfirstlane_sgpr_valu_read:           ; @readfirstlane_sgpr_valu_read
; %bb.0:
	v_readfirstlane_b32 s20, v1
	s_nop 1
	v_add_u32_e64 v3, s20, v2
	s_endpgm
.Lfunc_end8:
	.size	readfirstlane_sgpr_valu_read, .Lfunc_end8-readfirstlane_sgpr_valu_read
                                        ; -- End function
	.set readfirstlane_sgpr_valu_read.num_vgpr, 4
	.set readfirstlane_sgpr_valu_read.num_agpr, 0
	.set readfirstlane_sgpr_valu_read.numbered_sgpr, 21
	.set readfirstlane_sgpr_valu_read.num_named_barrier, 0
	.set readfirstlane_sgpr_valu_read.private_seg_size, 0
	.set readfirstlane_sgpr_valu_read.uses_vcc, 0
	.set readfirstlane_sgpr_valu_read.uses_flat_scratch, 0
	.set readfirstlane_sgpr_valu_read.has_dyn_sized_stack, 0
	.set readfirstlane_sgpr_valu_read.has_recursion, 0
	.set readfirstlane_sgpr_valu_read.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 20
; TotalNumSgprs: 27
; NumVgprs: 4
; NumAgprs: 0
; TotalNumVgprs: 4
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	readfirstlane_sgpr_salu_read    ; -- Begin function readfirstlane_sgpr_salu_read
	.p2align	2
	.type	readfirstlane_sgpr_salu_read,@function
readfirstlane_sgpr_salu_read:           ; @readfirstlane_sgpr_salu_read
; %bb.0:
	v_readfirstlane_b32 s20, v1
	s_add_u32 s21, s20, 1
	s_endpgm
.Lfunc_end9:
	.size	readfirstlane_sgpr_salu_read, .Lfunc_end9-readfirstlane_sgpr_salu_read
                                        ; -- End function
	.set readfirstlane_sgpr_salu_read.num_vgpr, 2
	.set readfirstlane_sgpr_salu_read.num_agpr, 0
	.set readfirstlane_sgpr_salu_read.numbered_sgpr, 22
	.set readfirstlane_sgpr_salu_read.num_named_barrier, 0
	.set readfirstlane_sgpr_salu_read.private_seg_size, 0
	.set readfirstlane_sgpr_salu_read.uses_vcc, 0
	.set readfirstlane_sgpr_salu_read.uses_flat_scratch, 0
	.set readfirstlane_sgpr_salu_read.has_dyn_sized_stack, 0
	.set readfirstlane_sgpr_salu_read.has_recursion, 0
	.set readfirstlane_sgpr_salu_read.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 12
; TotalNumSgprs: 28
; NumVgprs: 2
; NumAgprs: 0
; TotalNumVgprs: 2
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	readfirstlane_sgpr_readlane_sel ; -- Begin function readfirstlane_sgpr_readlane_sel
	.p2align	2
	.type	readfirstlane_sgpr_readlane_sel,@function
readfirstlane_sgpr_readlane_sel:        ; @readfirstlane_sgpr_readlane_sel
; %bb.0:
	v_readfirstlane_b32 s20, v1
	s_nop 3
	v_readlane_b32 s21, v2, s20
	s_endpgm
.Lfunc_end10:
	.size	readfirstlane_sgpr_readlane_sel, .Lfunc_end10-readfirstlane_sgpr_readlane_sel
                                        ; -- End function
	.set readfirstlane_sgpr_readlane_sel.num_vgpr, 3
	.set readfirstlane_sgpr_readlane_sel.num_agpr, 0
	.set readfirstlane_sgpr_readlane_sel.numbered_sgpr, 22
	.set readfirstlane_sgpr_readlane_sel.num_named_barrier, 0
	.set readfirstlane_sgpr_readlane_sel.private_seg_size, 0
	.set readfirstlane_sgpr_readlane_sel.uses_vcc, 0
	.set readfirstlane_sgpr_readlane_sel.uses_flat_scratch, 0
	.set readfirstlane_sgpr_readlane_sel.has_dyn_sized_stack, 0
	.set readfirstlane_sgpr_readlane_sel.has_recursion, 0
	.set readfirstlane_sgpr_readlane_sel.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 20
; TotalNumSgprs: 28
; NumVgprs: 3
; NumAgprs: 0
; TotalNumVgprs: 3
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	mfma16_acc_accvgpr_read         ; -- Begin function mfma16_acc_accvgpr_read
	.p2align	2
	.type	mfma16_acc_accvgpr_read,@function
mfma16_acc_accvgpr_read:                ; @mfma16_acc_accvgpr_read
; %bb.0:
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[0:7], v[8:15], a[0:3], v17, v18 op_sel_hi:[0,0,0]
	s_nop 11
	v_accvgpr_read_b32 v60, a0
	s_endpgm
.Lfunc_end11:
	.size	mfma16_acc_accvgpr_read, .Lfunc_end11-mfma16_acc_accvgpr_read
                                        ; -- End function
	.set mfma16_acc_accvgpr_read.num_vgpr, 61
	.set mfma16_acc_accvgpr_read.num_agpr, 4
	.set mfma16_acc_accvgpr_read.numbered_sgpr, 0
	.set mfma16_acc_accvgpr_read.num_named_barrier, 0
	.set mfma16_acc_accvgpr_read.private_seg_size, 0
	.set mfma16_acc_accvgpr_read.uses_vcc, 0
	.set mfma16_acc_accvgpr_read.uses_flat_scratch, 0
	.set mfma16_acc_accvgpr_read.has_dyn_sized_stack, 0
	.set mfma16_acc_accvgpr_read.has_recursion, 0
	.set mfma16_acc_accvgpr_read.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 32
; TotalNumSgprs: 6
; NumVgprs: 61
; NumAgprs: 4
; TotalNumVgprs: 68
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	mfma32_acc_accvgpr_read         ; -- Begin function mfma32_acc_accvgpr_read
	.p2align	2
	.type	mfma32_acc_accvgpr_read,@function
mfma32_acc_accvgpr_read:                ; @mfma32_acc_accvgpr_read
; %bb.0:
	v_mfma_scale_f32_32x32x64_f8f6f4 a[0:15], v[0:7], v[8:15], a[0:15], v17, v18 op_sel_hi:[0,0,0]
	s_nop 15
	s_nop 3
	v_accvgpr_read_b32 v60, a0
	s_endpgm
.Lfunc_end12:
	.size	mfma32_acc_accvgpr_read, .Lfunc_end12-mfma32_acc_accvgpr_read
                                        ; -- End function
	.set mfma32_acc_accvgpr_read.num_vgpr, 61
	.set mfma32_acc_accvgpr_read.num_agpr, 16
	.set mfma32_acc_accvgpr_read.numbered_sgpr, 0
	.set mfma32_acc_accvgpr_read.num_named_barrier, 0
	.set mfma32_acc_accvgpr_read.private_seg_size, 0
	.set mfma32_acc_accvgpr_read.uses_vcc, 0
	.set mfma32_acc_accvgpr_read.uses_flat_scratch, 0
	.set mfma32_acc_accvgpr_read.has_dyn_sized_stack, 0
	.set mfma32_acc_accvgpr_read.has_recursion, 0
	.set mfma32_acc_accvgpr_read.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 36
; TotalNumSgprs: 6
; NumVgprs: 61
; NumAgprs: 16
; TotalNumVgprs: 80
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	mfma16_vgpr_valu_read           ; -- Begin function mfma16_vgpr_valu_read
	.p2align	2
	.type	mfma16_vgpr_valu_read,@function
mfma16_vgpr_valu_read:                  ; @mfma16_vgpr_valu_read
; %bb.0:
	v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[0:7], v[8:15], v[40:43], v17, v18 op_sel_hi:[0,0,0]
	s_nop 11
	v_mov_b32_e32 v60, v40
	s_endpgm
.Lfunc_end13:
	.size	mfma16_vgpr_valu_read, .Lfunc_end13-mfma16_vgpr_valu_read
                                        ; -- End function
	.set mfma16_vgpr_valu_read.num_vgpr, 61
	.set mfma16_vgpr_valu_read.num_agpr, 0
	.set mfma16_vgpr_valu_read.numbered_sgpr, 0
	.set mfma16_vgpr_valu_read.num_named_barrier, 0
	.set mfma16_vgpr_valu_read.private_seg_size, 0
	.set mfma16_vgpr_valu_read.uses_vcc, 0
	.set mfma16_vgpr_valu_read.uses_flat_scratch, 0
	.set mfma16_vgpr_valu_read.has_dyn_sized_stack, 0
	.set mfma16_vgpr_valu_read.has_recursion, 0
	.set mfma16_vgpr_valu_read.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 28
; TotalNumSgprs: 6
; NumVgprs: 61
; NumAgprs: 0
; TotalNumVgprs: 61
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	mfma16_vgpr_store_data          ; -- Begin function mfma16_vgpr_store_data
	.p2align	2
	.type	mfma16_vgpr_store_data,@function
mfma16_vgpr_store_data:                 ; @mfma16_vgpr_store_data
; %bb.0:
	v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[0:7], v[8:15], v[40:43], v17, v18 op_sel_hi:[0,0,0]
	s_nop 11
	buffer_store_dwordx4 v[40:43], v16, s[8:11], 0 offen
	s_endpgm
.Lfunc_end14:
	.size	mfma16_vgpr_store_data, .Lfunc_end14-mfma16_vgpr_store_data
                                        ; -- End function
	.set mfma16_vgpr_store_data.num_vgpr, 44
	.set mfma16_vgpr_store_data.num_agpr, 0
	.set mfma16_vgpr_store_data.numbered_sgpr, 12
	.set mfma16_vgpr_store_data.num_named_barrier, 0
	.set mfma16_vgpr_store_data.private_seg_size, 0
	.set mfma16_vgpr_store_data.uses_vcc, 0
	.set mfma16_vgpr_store_data.uses_flat_scratch, 0
	.set mfma16_vgpr_store_data.has_dyn_sized_stack, 0
	.set mfma16_vgpr_store_data.has_recursion, 0
	.set mfma16_vgpr_store_data.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 32
; TotalNumSgprs: 18
; NumVgprs: 44
; NumAgprs: 0
; TotalNumVgprs: 44
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	mfma16_vgpr_ds_write            ; -- Begin function mfma16_vgpr_ds_write
	.p2align	2
	.type	mfma16_vgpr_ds_write,@function
mfma16_vgpr_ds_write:                   ; @mfma16_vgpr_ds_write
; %bb.0:
	v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[0:7], v[8:15], v[40:43], v17, v18 op_sel_hi:[0,0,0]
	s_nop 11
	ds_write_b32 v16, v40
	s_endpgm
.Lfunc_end15:
	.size	mfma16_vgpr_ds_write, .Lfunc_end15-mfma16_vgpr_ds_write
                                        ; -- End function
	.set mfma16_vgpr_ds_write.num_vgpr, 44
	.set mfma16_vgpr_ds_write.num_agpr, 0
	.set mfma16_vgpr_ds_write.numbered_sgpr, 0
	.set mfma16_vgpr_ds_write.num_named_barrier, 0
	.set mfma16_vgpr_ds_write.private_seg_size, 0
	.set mfma16_vgpr_ds_write.uses_vcc, 0
	.set mfma16_vgpr_ds_write.uses_flat_scratch, 0
	.set mfma16_vgpr_ds_write.has_dyn_sized_stack, 0
	.set mfma16_vgpr_ds_write.has_recursion, 0
	.set mfma16_vgpr_ds_write.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 32
; TotalNumSgprs: 6
; NumVgprs: 44
; NumAgprs: 0
; TotalNumVgprs: 44
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	mfma16_vgpr_valu_waw            ; -- Begin function mfma16_vgpr_valu_waw
	.p2align	2
	.type	mfma16_vgpr_valu_waw,@function
mfma16_vgpr_valu_waw:                   ; @mfma16_vgpr_valu_waw
; %bb.0:
	v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[0:7], v[8:15], v[40:43], v17, v18 op_sel_hi:[0,0,0]
	s_nop 11
	v_mov_b32_e32 v40, 0
	s_endpgm
.Lfunc_end16:
	.size	mfma16_vgpr_valu_waw, .Lfunc_end16-mfma16_vgpr_valu_waw
                                        ; -- End function
	.set mfma16_vgpr_valu_waw.num_vgpr, 44
	.set mfma16_vgpr_valu_waw.num_agpr, 0
	.set mfma16_vgpr_valu_waw.numbered_sgpr, 0
	.set mfma16_vgpr_valu_waw.num_named_barrier, 0
	.set mfma16_vgpr_valu_waw.private_seg_size, 0
	.set mfma16_vgpr_valu_waw.uses_vcc, 0
	.set mfma16_vgpr_valu_waw.uses_flat_scratch, 0
	.set mfma16_vgpr_valu_waw.has_dyn_sized_stack, 0
	.set mfma16_vgpr_valu_waw.has_recursion, 0
	.set mfma16_vgpr_valu_waw.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 28
; TotalNumSgprs: 6
; NumVgprs: 44
; NumAgprs: 0
; TotalNumVgprs: 44
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	mfma16_srcc_valu_war            ; -- Begin function mfma16_srcc_valu_war
	.p2align	2
	.type	mfma16_srcc_valu_war,@function
mfma16_srcc_valu_war:                   ; @mfma16_srcc_valu_war
; %bb.0:
	v_mfma_scale_f32_16x16x128_f8f6f4 v[44:47], v[0:7], v[8:15], v[40:43], v17, v18 op_sel_hi:[0,0,0]
	s_nop 6
	v_mov_b32_e32 v40, 0
	s_endpgm
.Lfunc_end17:
	.size	mfma16_srcc_valu_war, .Lfunc_end17-mfma16_srcc_valu_war
                                        ; -- End function
	.set mfma16_srcc_valu_war.num_vgpr, 48
	.set mfma16_srcc_valu_war.num_agpr, 0
	.set mfma16_srcc_valu_war.numbered_sgpr, 0
	.set mfma16_srcc_valu_war.num_named_barrier, 0
	.set mfma16_srcc_valu_war.private_seg_size, 0
	.set mfma16_srcc_valu_war.uses_vcc, 0
	.set mfma16_srcc_valu_war.uses_flat_scratch, 0
	.set mfma16_srcc_valu_war.has_dyn_sized_stack, 0
	.set mfma16_srcc_valu_war.has_recursion, 0
	.set mfma16_srcc_valu_war.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 28
; TotalNumSgprs: 6
; NumVgprs: 48
; NumAgprs: 0
; TotalNumVgprs: 48
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	mfma16_same_acc_chain           ; -- Begin function mfma16_same_acc_chain
	.p2align	2
	.type	mfma16_same_acc_chain,@function
mfma16_same_acc_chain:                  ; @mfma16_same_acc_chain
; %bb.0:
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[0:7], v[8:15], a[0:3], v17, v18 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[0:7], v[8:15], a[0:3], v17, v18 op_sel_hi:[0,0,0]
	s_endpgm
.Lfunc_end18:
	.size	mfma16_same_acc_chain, .Lfunc_end18-mfma16_same_acc_chain
                                        ; -- End function
	.set mfma16_same_acc_chain.num_vgpr, 19
	.set mfma16_same_acc_chain.num_agpr, 4
	.set mfma16_same_acc_chain.numbered_sgpr, 0
	.set mfma16_same_acc_chain.num_named_barrier, 0
	.set mfma16_same_acc_chain.private_seg_size, 0
	.set mfma16_same_acc_chain.uses_vcc, 0
	.set mfma16_same_acc_chain.uses_flat_scratch, 0
	.set mfma16_same_acc_chain.has_dyn_sized_stack, 0
	.set mfma16_same_acc_chain.has_recursion, 0
	.set mfma16_same_acc_chain.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 36
; TotalNumSgprs: 6
; NumVgprs: 19
; NumAgprs: 4
; TotalNumVgprs: 24
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	mfma16_acc_to_other_mfma_srcc_overlap ; -- Begin function mfma16_acc_to_other_mfma_srcc_overlap
	.p2align	2
	.type	mfma16_acc_to_other_mfma_srcc_overlap,@function
mfma16_acc_to_other_mfma_srcc_overlap:  ; @mfma16_acc_to_other_mfma_srcc_overlap
; %bb.0:
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[0:7], v[8:15], a[0:3], v17, v18 op_sel_hi:[0,0,0]
	v_mfma_scale_f32_16x16x128_f8f6f4 a[4:7], v[0:7], v[8:15], a[0:3], v17, v18 op_sel_hi:[0,0,0]
	s_endpgm
.Lfunc_end19:
	.size	mfma16_acc_to_other_mfma_srcc_overlap, .Lfunc_end19-mfma16_acc_to_other_mfma_srcc_overlap
                                        ; -- End function
	.set mfma16_acc_to_other_mfma_srcc_overlap.num_vgpr, 19
	.set mfma16_acc_to_other_mfma_srcc_overlap.num_agpr, 8
	.set mfma16_acc_to_other_mfma_srcc_overlap.numbered_sgpr, 0
	.set mfma16_acc_to_other_mfma_srcc_overlap.num_named_barrier, 0
	.set mfma16_acc_to_other_mfma_srcc_overlap.private_seg_size, 0
	.set mfma16_acc_to_other_mfma_srcc_overlap.uses_vcc, 0
	.set mfma16_acc_to_other_mfma_srcc_overlap.uses_flat_scratch, 0
	.set mfma16_acc_to_other_mfma_srcc_overlap.has_dyn_sized_stack, 0
	.set mfma16_acc_to_other_mfma_srcc_overlap.has_recursion, 0
	.set mfma16_acc_to_other_mfma_srcc_overlap.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 36
; TotalNumSgprs: 6
; NumVgprs: 19
; NumAgprs: 8
; TotalNumVgprs: 28
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	mfma16_dst_to_mfma_srcA         ; -- Begin function mfma16_dst_to_mfma_srcA
	.p2align	2
	.type	mfma16_dst_to_mfma_srcA,@function
mfma16_dst_to_mfma_srcA:                ; @mfma16_dst_to_mfma_srcA
; %bb.0:
	v_mfma_scale_f32_16x16x128_f8f6f4 v[0:3], v[0:7], v[8:15], v[0:3], v17, v18 op_sel_hi:[0,0,0]
	s_nop 11
	v_mfma_scale_f32_16x16x128_f8f6f4 v[40:43], v[0:7], v[8:15], v[40:43], v17, v18 op_sel_hi:[0,0,0]
	s_endpgm
.Lfunc_end20:
	.size	mfma16_dst_to_mfma_srcA, .Lfunc_end20-mfma16_dst_to_mfma_srcA
                                        ; -- End function
	.set mfma16_dst_to_mfma_srcA.num_vgpr, 44
	.set mfma16_dst_to_mfma_srcA.num_agpr, 0
	.set mfma16_dst_to_mfma_srcA.numbered_sgpr, 0
	.set mfma16_dst_to_mfma_srcA.num_named_barrier, 0
	.set mfma16_dst_to_mfma_srcA.private_seg_size, 0
	.set mfma16_dst_to_mfma_srcA.uses_vcc, 0
	.set mfma16_dst_to_mfma_srcA.uses_flat_scratch, 0
	.set mfma16_dst_to_mfma_srcA.has_dyn_sized_stack, 0
	.set mfma16_dst_to_mfma_srcA.has_recursion, 0
	.set mfma16_dst_to_mfma_srcA.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 40
; TotalNumSgprs: 6
; NumVgprs: 44
; NumAgprs: 0
; TotalNumVgprs: 44
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	valu_vgpr_mfma_srcA             ; -- Begin function valu_vgpr_mfma_srcA
	.p2align	2
	.type	valu_vgpr_mfma_srcA,@function
valu_vgpr_mfma_srcA:                    ; @valu_vgpr_mfma_srcA
; %bb.0:
	v_mov_b32_e32 v0, 0
	s_nop 1
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[0:7], v[8:15], a[0:3], v17, v18 op_sel_hi:[0,0,0]
	s_endpgm
.Lfunc_end21:
	.size	valu_vgpr_mfma_srcA, .Lfunc_end21-valu_vgpr_mfma_srcA
                                        ; -- End function
	.set valu_vgpr_mfma_srcA.num_vgpr, 19
	.set valu_vgpr_mfma_srcA.num_agpr, 4
	.set valu_vgpr_mfma_srcA.numbered_sgpr, 0
	.set valu_vgpr_mfma_srcA.num_named_barrier, 0
	.set valu_vgpr_mfma_srcA.private_seg_size, 0
	.set valu_vgpr_mfma_srcA.uses_vcc, 0
	.set valu_vgpr_mfma_srcA.uses_flat_scratch, 0
	.set valu_vgpr_mfma_srcA.has_dyn_sized_stack, 0
	.set valu_vgpr_mfma_srcA.has_recursion, 0
	.set valu_vgpr_mfma_srcA.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 28
; TotalNumSgprs: 6
; NumVgprs: 19
; NumAgprs: 4
; TotalNumVgprs: 24
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	valu_vgpr_mfma_scale            ; -- Begin function valu_vgpr_mfma_scale
	.p2align	2
	.type	valu_vgpr_mfma_scale,@function
valu_vgpr_mfma_scale:                   ; @valu_vgpr_mfma_scale
; %bb.0:
	v_lshrrev_b32_e32 v17, 8, v19
	s_nop 1
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[0:7], v[8:15], a[0:3], v17, v18 op_sel_hi:[0,0,0]
	s_endpgm
.Lfunc_end22:
	.size	valu_vgpr_mfma_scale, .Lfunc_end22-valu_vgpr_mfma_scale
                                        ; -- End function
	.set valu_vgpr_mfma_scale.num_vgpr, 20
	.set valu_vgpr_mfma_scale.num_agpr, 4
	.set valu_vgpr_mfma_scale.numbered_sgpr, 0
	.set valu_vgpr_mfma_scale.num_named_barrier, 0
	.set valu_vgpr_mfma_scale.private_seg_size, 0
	.set valu_vgpr_mfma_scale.uses_vcc, 0
	.set valu_vgpr_mfma_scale.uses_flat_scratch, 0
	.set valu_vgpr_mfma_scale.has_dyn_sized_stack, 0
	.set valu_vgpr_mfma_scale.has_recursion, 0
	.set valu_vgpr_mfma_scale.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 28
; TotalNumSgprs: 6
; NumVgprs: 20
; NumAgprs: 4
; TotalNumVgprs: 24
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	accvgpr_write_mfma_srcc         ; -- Begin function accvgpr_write_mfma_srcc
	.p2align	2
	.type	accvgpr_write_mfma_srcc,@function
accvgpr_write_mfma_srcc:                ; @accvgpr_write_mfma_srcc
; %bb.0:
	v_accvgpr_write_b32 a0, 0
	s_nop 1
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[0:7], v[8:15], a[0:3], v17, v18 op_sel_hi:[0,0,0]
	s_endpgm
.Lfunc_end23:
	.size	accvgpr_write_mfma_srcc, .Lfunc_end23-accvgpr_write_mfma_srcc
                                        ; -- End function
	.set accvgpr_write_mfma_srcc.num_vgpr, 19
	.set accvgpr_write_mfma_srcc.num_agpr, 4
	.set accvgpr_write_mfma_srcc.numbered_sgpr, 0
	.set accvgpr_write_mfma_srcc.num_named_barrier, 0
	.set accvgpr_write_mfma_srcc.private_seg_size, 0
	.set accvgpr_write_mfma_srcc.uses_vcc, 0
	.set accvgpr_write_mfma_srcc.uses_flat_scratch, 0
	.set accvgpr_write_mfma_srcc.has_dyn_sized_stack, 0
	.set accvgpr_write_mfma_srcc.has_recursion, 0
	.set accvgpr_write_mfma_srcc.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 32
; TotalNumSgprs: 6
; NumVgprs: 19
; NumAgprs: 4
; TotalNumVgprs: 24
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	store_x4_sgpr_soffset_valu_overwrite ; -- Begin function store_x4_sgpr_soffset_valu_overwrite
	.p2align	2
	.type	store_x4_sgpr_soffset_valu_overwrite,@function
store_x4_sgpr_soffset_valu_overwrite:   ; @store_x4_sgpr_soffset_valu_overwrite
; %bb.0:
	buffer_store_dwordx4 v[40:43], v16, s[8:11], s20 offen
	v_mov_b32_e32 v40, 0
	s_endpgm
.Lfunc_end24:
	.size	store_x4_sgpr_soffset_valu_overwrite, .Lfunc_end24-store_x4_sgpr_soffset_valu_overwrite
                                        ; -- End function
	.set store_x4_sgpr_soffset_valu_overwrite.num_vgpr, 44
	.set store_x4_sgpr_soffset_valu_overwrite.num_agpr, 0
	.set store_x4_sgpr_soffset_valu_overwrite.numbered_sgpr, 21
	.set store_x4_sgpr_soffset_valu_overwrite.num_named_barrier, 0
	.set store_x4_sgpr_soffset_valu_overwrite.private_seg_size, 0
	.set store_x4_sgpr_soffset_valu_overwrite.uses_vcc, 0
	.set store_x4_sgpr_soffset_valu_overwrite.uses_flat_scratch, 0
	.set store_x4_sgpr_soffset_valu_overwrite.has_dyn_sized_stack, 0
	.set store_x4_sgpr_soffset_valu_overwrite.has_recursion, 0
	.set store_x4_sgpr_soffset_valu_overwrite.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 16
; TotalNumSgprs: 27
; NumVgprs: 44
; NumAgprs: 0
; TotalNumVgprs: 44
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	store_x4_imm_soffset_valu_overwrite ; -- Begin function store_x4_imm_soffset_valu_overwrite
	.p2align	2
	.type	store_x4_imm_soffset_valu_overwrite,@function
store_x4_imm_soffset_valu_overwrite:    ; @store_x4_imm_soffset_valu_overwrite
; %bb.0:
	buffer_store_dwordx4 v[40:43], v16, s[8:11], 0 offen
	s_nop 1
	v_mov_b32_e32 v40, 0
	s_endpgm
.Lfunc_end25:
	.size	store_x4_imm_soffset_valu_overwrite, .Lfunc_end25-store_x4_imm_soffset_valu_overwrite
                                        ; -- End function
	.set store_x4_imm_soffset_valu_overwrite.num_vgpr, 44
	.set store_x4_imm_soffset_valu_overwrite.num_agpr, 0
	.set store_x4_imm_soffset_valu_overwrite.numbered_sgpr, 12
	.set store_x4_imm_soffset_valu_overwrite.num_named_barrier, 0
	.set store_x4_imm_soffset_valu_overwrite.private_seg_size, 0
	.set store_x4_imm_soffset_valu_overwrite.uses_vcc, 0
	.set store_x4_imm_soffset_valu_overwrite.uses_flat_scratch, 0
	.set store_x4_imm_soffset_valu_overwrite.has_dyn_sized_stack, 0
	.set store_x4_imm_soffset_valu_overwrite.has_recursion, 0
	.set store_x4_imm_soffset_valu_overwrite.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 20
; TotalNumSgprs: 18
; NumVgprs: 44
; NumAgprs: 0
; TotalNumVgprs: 44
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	store_x2_valu_overwrite         ; -- Begin function store_x2_valu_overwrite
	.p2align	2
	.type	store_x2_valu_overwrite,@function
store_x2_valu_overwrite:                ; @store_x2_valu_overwrite
; %bb.0:
	buffer_store_dwordx2 v[40:41], v16, s[8:11], 0 offen
	v_mov_b32_e32 v40, 0
	s_endpgm
.Lfunc_end26:
	.size	store_x2_valu_overwrite, .Lfunc_end26-store_x2_valu_overwrite
                                        ; -- End function
	.set store_x2_valu_overwrite.num_vgpr, 42
	.set store_x2_valu_overwrite.num_agpr, 0
	.set store_x2_valu_overwrite.numbered_sgpr, 12
	.set store_x2_valu_overwrite.num_named_barrier, 0
	.set store_x2_valu_overwrite.private_seg_size, 0
	.set store_x2_valu_overwrite.uses_vcc, 0
	.set store_x2_valu_overwrite.uses_flat_scratch, 0
	.set store_x2_valu_overwrite.has_dyn_sized_stack, 0
	.set store_x2_valu_overwrite.has_recursion, 0
	.set store_x2_valu_overwrite.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 16
; TotalNumSgprs: 18
; NumVgprs: 42
; NumAgprs: 0
; TotalNumVgprs: 42
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	global_store_x4_valu_overwrite  ; -- Begin function global_store_x4_valu_overwrite
	.p2align	2
	.type	global_store_x4_valu_overwrite,@function
global_store_x4_valu_overwrite:         ; @global_store_x4_valu_overwrite
; %bb.0:
	global_store_dwordx4 v[16:17], v[40:43], off
	s_nop 1
	v_mov_b32_e32 v40, 0
	s_endpgm
.Lfunc_end27:
	.size	global_store_x4_valu_overwrite, .Lfunc_end27-global_store_x4_valu_overwrite
                                        ; -- End function
	.set global_store_x4_valu_overwrite.num_vgpr, 44
	.set global_store_x4_valu_overwrite.num_agpr, 0
	.set global_store_x4_valu_overwrite.numbered_sgpr, 0
	.set global_store_x4_valu_overwrite.num_named_barrier, 0
	.set global_store_x4_valu_overwrite.private_seg_size, 0
	.set global_store_x4_valu_overwrite.uses_vcc, 0
	.set global_store_x4_valu_overwrite.uses_flat_scratch, 0
	.set global_store_x4_valu_overwrite.has_dyn_sized_stack, 0
	.set global_store_x4_valu_overwrite.has_recursion, 0
	.set global_store_x4_valu_overwrite.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 20
; TotalNumSgprs: 6
; NumVgprs: 44
; NumAgprs: 0
; TotalNumVgprs: 44
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	valu_vgpr_permlane16_swap       ; -- Begin function valu_vgpr_permlane16_swap
	.p2align	2
	.type	valu_vgpr_permlane16_swap,@function
valu_vgpr_permlane16_swap:              ; @valu_vgpr_permlane16_swap
; %bb.0:
	v_add_u32_e32 v1, 1, v2
	s_nop 1
	v_permlane16_swap_b32_e32 v1, v3
	s_endpgm
.Lfunc_end28:
	.size	valu_vgpr_permlane16_swap, .Lfunc_end28-valu_vgpr_permlane16_swap
                                        ; -- End function
	.set valu_vgpr_permlane16_swap.num_vgpr, 4
	.set valu_vgpr_permlane16_swap.num_agpr, 0
	.set valu_vgpr_permlane16_swap.numbered_sgpr, 0
	.set valu_vgpr_permlane16_swap.num_named_barrier, 0
	.set valu_vgpr_permlane16_swap.private_seg_size, 0
	.set valu_vgpr_permlane16_swap.uses_vcc, 0
	.set valu_vgpr_permlane16_swap.uses_flat_scratch, 0
	.set valu_vgpr_permlane16_swap.has_dyn_sized_stack, 0
	.set valu_vgpr_permlane16_swap.has_recursion, 0
	.set valu_vgpr_permlane16_swap.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 16
; TotalNumSgprs: 6
; NumVgprs: 4
; NumAgprs: 0
; TotalNumVgprs: 4
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	valu_vgpr_permlane32_swap       ; -- Begin function valu_vgpr_permlane32_swap
	.p2align	2
	.type	valu_vgpr_permlane32_swap,@function
valu_vgpr_permlane32_swap:              ; @valu_vgpr_permlane32_swap
; %bb.0:
	v_add_u32_e32 v1, 1, v2
	s_nop 1
	v_permlane32_swap_b32_e32 v1, v3
	s_endpgm
.Lfunc_end29:
	.size	valu_vgpr_permlane32_swap, .Lfunc_end29-valu_vgpr_permlane32_swap
                                        ; -- End function
	.set valu_vgpr_permlane32_swap.num_vgpr, 4
	.set valu_vgpr_permlane32_swap.num_agpr, 0
	.set valu_vgpr_permlane32_swap.numbered_sgpr, 0
	.set valu_vgpr_permlane32_swap.num_named_barrier, 0
	.set valu_vgpr_permlane32_swap.private_seg_size, 0
	.set valu_vgpr_permlane32_swap.uses_vcc, 0
	.set valu_vgpr_permlane32_swap.uses_flat_scratch, 0
	.set valu_vgpr_permlane32_swap.has_dyn_sized_stack, 0
	.set valu_vgpr_permlane32_swap.has_recursion, 0
	.set valu_vgpr_permlane32_swap.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 16
; TotalNumSgprs: 6
; NumVgprs: 4
; NumAgprs: 0
; TotalNumVgprs: 4
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	vcmp_vcc_valu_read              ; -- Begin function vcmp_vcc_valu_read
	.p2align	2
	.type	vcmp_vcc_valu_read,@function
vcmp_vcc_valu_read:                     ; @vcmp_vcc_valu_read
; %bb.0:
	v_cmp_eq_u32_e64 vcc, v1, v2
	s_nop 1
	v_cndmask_b32_e32 v3, v4, v5, vcc
	s_endpgm
.Lfunc_end30:
	.size	vcmp_vcc_valu_read, .Lfunc_end30-vcmp_vcc_valu_read
                                        ; -- End function
	.set vcmp_vcc_valu_read.num_vgpr, 6
	.set vcmp_vcc_valu_read.num_agpr, 0
	.set vcmp_vcc_valu_read.numbered_sgpr, 0
	.set vcmp_vcc_valu_read.num_named_barrier, 0
	.set vcmp_vcc_valu_read.private_seg_size, 0
	.set vcmp_vcc_valu_read.uses_vcc, 1
	.set vcmp_vcc_valu_read.uses_flat_scratch, 0
	.set vcmp_vcc_valu_read.has_dyn_sized_stack, 0
	.set vcmp_vcc_valu_read.has_recursion, 0
	.set vcmp_vcc_valu_read.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 20
; TotalNumSgprs: 6
; NumVgprs: 6
; NumAgprs: 0
; TotalNumVgprs: 6
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	vcmp_sgpr_vmem                  ; -- Begin function vcmp_sgpr_vmem
	.p2align	2
	.type	vcmp_sgpr_vmem,@function
vcmp_sgpr_vmem:                         ; @vcmp_sgpr_vmem
; %bb.0:
	v_cmp_eq_u32_e64 s[20:21], v1, v2
	s_nop 4
	buffer_load_dword v50, v16, s[8:11], s20 offen
	s_endpgm
.Lfunc_end31:
	.size	vcmp_sgpr_vmem, .Lfunc_end31-vcmp_sgpr_vmem
                                        ; -- End function
	.set vcmp_sgpr_vmem.num_vgpr, 51
	.set vcmp_sgpr_vmem.num_agpr, 0
	.set vcmp_sgpr_vmem.numbered_sgpr, 22
	.set vcmp_sgpr_vmem.num_named_barrier, 0
	.set vcmp_sgpr_vmem.private_seg_size, 0
	.set vcmp_sgpr_vmem.uses_vcc, 0
	.set vcmp_sgpr_vmem.uses_flat_scratch, 0
	.set vcmp_sgpr_vmem.has_dyn_sized_stack, 0
	.set vcmp_sgpr_vmem.has_recursion, 0
	.set vcmp_sgpr_vmem.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 24
; TotalNumSgprs: 28
; NumVgprs: 51
; NumAgprs: 0
; TotalNumVgprs: 51
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	cvt_pk_bf16_valu_read           ; -- Begin function cvt_pk_bf16_valu_read
	.p2align	2
	.type	cvt_pk_bf16_valu_read,@function
cvt_pk_bf16_valu_read:                  ; @cvt_pk_bf16_valu_read
; %bb.0:
	v_cvt_pk_bf16_f32 v3, v1, v2
	v_mov_b32_e32 v4, v3
	s_endpgm
.Lfunc_end32:
	.size	cvt_pk_bf16_valu_read, .Lfunc_end32-cvt_pk_bf16_valu_read
                                        ; -- End function
	.set cvt_pk_bf16_valu_read.num_vgpr, 5
	.set cvt_pk_bf16_valu_read.num_agpr, 0
	.set cvt_pk_bf16_valu_read.numbered_sgpr, 0
	.set cvt_pk_bf16_valu_read.num_named_barrier, 0
	.set cvt_pk_bf16_valu_read.private_seg_size, 0
	.set cvt_pk_bf16_valu_read.uses_vcc, 0
	.set cvt_pk_bf16_valu_read.uses_flat_scratch, 0
	.set cvt_pk_bf16_valu_read.has_dyn_sized_stack, 0
	.set cvt_pk_bf16_valu_read.has_recursion, 0
	.set cvt_pk_bf16_valu_read.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 16
; TotalNumSgprs: 6
; NumVgprs: 5
; NumAgprs: 0
; TotalNumVgprs: 5
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	sdwa_word1_valu_read            ; -- Begin function sdwa_word1_valu_read
	.p2align	2
	.type	sdwa_word1_valu_read,@function
sdwa_word1_valu_read:                   ; @sdwa_word1_valu_read
; %bb.0:
	v_mov_b32_sdwa v3, v1 dst_sel:WORD_1 dst_unused:UNUSED_PRESERVE src0_sel:WORD_0
	s_nop 0
	v_mov_b32_e32 v4, v3
	s_endpgm
.Lfunc_end33:
	.size	sdwa_word1_valu_read, .Lfunc_end33-sdwa_word1_valu_read
                                        ; -- End function
	.set sdwa_word1_valu_read.num_vgpr, 5
	.set sdwa_word1_valu_read.num_agpr, 0
	.set sdwa_word1_valu_read.numbered_sgpr, 0
	.set sdwa_word1_valu_read.num_named_barrier, 0
	.set sdwa_word1_valu_read.private_seg_size, 0
	.set sdwa_word1_valu_read.uses_vcc, 0
	.set sdwa_word1_valu_read.uses_flat_scratch, 0
	.set sdwa_word1_valu_read.has_dyn_sized_stack, 0
	.set sdwa_word1_valu_read.has_recursion, 0
	.set sdwa_word1_valu_read.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 20
; TotalNumSgprs: 6
; NumVgprs: 5
; NumAgprs: 0
; TotalNumVgprs: 5
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	valu_exec_readfirstlane         ; -- Begin function valu_exec_readfirstlane
	.p2align	2
	.type	valu_exec_readfirstlane,@function
valu_exec_readfirstlane:                ; @valu_exec_readfirstlane
; %bb.0:
	v_cmp_eq_u32_e64 exec, v1, v2
	s_nop 3
	v_readfirstlane_b32 s20, v1
	s_endpgm
.Lfunc_end34:
	.size	valu_exec_readfirstlane, .Lfunc_end34-valu_exec_readfirstlane
                                        ; -- End function
	.set valu_exec_readfirstlane.num_vgpr, 3
	.set valu_exec_readfirstlane.num_agpr, 0
	.set valu_exec_readfirstlane.numbered_sgpr, 21
	.set valu_exec_readfirstlane.num_named_barrier, 0
	.set valu_exec_readfirstlane.private_seg_size, 0
	.set valu_exec_readfirstlane.uses_vcc, 0
	.set valu_exec_readfirstlane.uses_flat_scratch, 0
	.set valu_exec_readfirstlane.has_dyn_sized_stack, 0
	.set valu_exec_readfirstlane.has_recursion, 0
	.set valu_exec_readfirstlane.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 20
; TotalNumSgprs: 27
; NumVgprs: 3
; NumAgprs: 0
; TotalNumVgprs: 3
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	salu_sgpr_vmem_soffset          ; -- Begin function salu_sgpr_vmem_soffset
	.p2align	2
	.type	salu_sgpr_vmem_soffset,@function
salu_sgpr_vmem_soffset:                 ; @salu_sgpr_vmem_soffset
; %bb.0:
	s_mov_b32 s20, 0
	buffer_load_dword v50, v16, s[8:11], s20 offen
	s_endpgm
.Lfunc_end35:
	.size	salu_sgpr_vmem_soffset, .Lfunc_end35-salu_sgpr_vmem_soffset
                                        ; -- End function
	.set salu_sgpr_vmem_soffset.num_vgpr, 51
	.set salu_sgpr_vmem_soffset.num_agpr, 0
	.set salu_sgpr_vmem_soffset.numbered_sgpr, 21
	.set salu_sgpr_vmem_soffset.num_named_barrier, 0
	.set salu_sgpr_vmem_soffset.private_seg_size, 0
	.set salu_sgpr_vmem_soffset.uses_vcc, 0
	.set salu_sgpr_vmem_soffset.uses_flat_scratch, 0
	.set salu_sgpr_vmem_soffset.has_dyn_sized_stack, 0
	.set salu_sgpr_vmem_soffset.has_recursion, 0
	.set salu_sgpr_vmem_soffset.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 16
; TotalNumSgprs: 27
; NumVgprs: 51
; NumAgprs: 0
; TotalNumVgprs: 51
; ScratchSize: 0
; MemoryBound: 0
	.text
	.globl	ds_read_mfma                    ; -- Begin function ds_read_mfma
	.p2align	2
	.type	ds_read_mfma,@function
ds_read_mfma:                           ; @ds_read_mfma
; %bb.0:
	ds_read_b64 v[0:1], v16
	v_mfma_scale_f32_16x16x128_f8f6f4 a[0:3], v[0:7], v[8:15], a[0:3], v17, v18 op_sel_hi:[0,0,0]
	s_endpgm
.Lfunc_end36:
	.size	ds_read_mfma, .Lfunc_end36-ds_read_mfma
                                        ; -- End function
	.set ds_read_mfma.num_vgpr, 19
	.set ds_read_mfma.num_agpr, 4
	.set ds_read_mfma.numbered_sgpr, 0
	.set ds_read_mfma.num_named_barrier, 0
	.set ds_read_mfma.private_seg_size, 0
	.set ds_read_mfma.uses_vcc, 0
	.set ds_read_mfma.uses_flat_scratch, 0
	.set ds_read_mfma.has_dyn_sized_stack, 0
	.set ds_read_mfma.has_recursion, 0
	.set ds_read_mfma.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Function info:
; codeLenInByte = 28
; TotalNumSgprs: 6
; NumVgprs: 19
; NumAgprs: 4
; TotalNumVgprs: 24
; ScratchSize: 0
; MemoryBound: 0
	.text
	.p2alignl 6, 3212836864
	.fill 256, 4, 3212836864
	.section	.AMDGPU.gpr_maximums,"",@progbits
	.set amdgpu.max_num_vgpr, 61
	.set amdgpu.max_num_agpr, 16
	.set amdgpu.max_num_sgpr, 31
	.text
	.section	".note.GNU-stack","",@progbits
	.amdgpu_metadata
---
amdhsa.kernels:  []
amdhsa.target:   amdgcn-amd-amdhsa--gfx950
amdhsa.version:
  - 1
  - 2
...

	.end_amdgpu_metadata
