"""kd.py: code-object wrapper (kernel descriptor + metadata) for the relaid-out 96-byte skinny argument set (v2)."""


def write(out, name, L, NV, NA, LDS, W, comment, nsgpr=96):
    pre = [f's_load_dwordx2 s[{2+2*i}:{3+2*i}], s[0:1], {8*i}' for i in range(5)] + [
        's_load_dword s12, s[0:1], 40', 's_waitcnt lgkmcnt(0)', 's_branch .Lmain', '.p2align 8', '.Lmain:']
    body = '\n'.join(pre + L)
    NTOT = NV + NA
    src = f'''// relayout: v2 ; {comment}
.amdgcn_target "amdgcn-amd-amdhsa--gfx950"
.amdhsa_code_object_version 4
.text
.protected {name}
.globl {name}
.p2align 8
.type {name},@function
{name}:
{body}
.L{name}_end:
.size {name}, .L{name}_end - {name}
.rodata
.p2align 6
.amdhsa_kernel {name}
  .amdhsa_user_sgpr_kernarg_segment_ptr 1
  .amdhsa_kernarg_size 96
  .amdhsa_accum_offset {NV}
  .amdhsa_next_free_vgpr {NTOT}
  .amdhsa_next_free_sgpr {nsgpr}
  .amdhsa_group_segment_fixed_size {LDS}
  .amdhsa_private_segment_fixed_size 0
  .amdhsa_system_sgpr_workgroup_id_x 1
  .amdhsa_system_vgpr_workitem_id 0
  .amdhsa_float_denorm_mode_32 3
  .amdhsa_float_denorm_mode_16_64 3
  .amdhsa_user_sgpr_count 13
  .amdhsa_user_sgpr_kernarg_preload_length 11
  .amdhsa_user_sgpr_kernarg_preload_offset 0
.end_amdhsa_kernel
.amdgpu_metadata
---
amdhsa.version: [1, 1]
amdhsa.target: amdgcn-amd-amdhsa--gfx950
amdhsa.kernels:
  - .name: {name}
    .symbol: {name}.kd
    .kernarg_segment_size: 96
    .kernarg_segment_align: 8
    .group_segment_fixed_size: {LDS}
    .private_segment_fixed_size: 0
    .max_flat_workgroup_size: {64 * W}
    .wavefront_size: 64
    .sgpr_count: {nsgpr}
    .vgpr_count: {NTOT}
    .agpr_count: {NA}
    .sgpr_spill_count: 0
    .vgpr_spill_count: 0
    .args:
'''
    args = [('A', 8, 0, 'global_buffer'), ('B', 8, 8, 'global_buffer'), ('scalesA', 8, 16, 'global_buffer'),
            ('scalesB', 8, 24, 'global_buffer'), ('m_size', 4, 32, 'by_value'), ('n_size', 4, 36, 'by_value'),
            ('numWorkGroupsX', 4, 40, 'by_value'), ('k_size', 4, 44, 'by_value'), ('D', 8, 48, 'global_buffer'),
            ('C', 8, 56, 'global_buffer'), ('ws', 8, 64, 'global_buffer'), ('ldD', 4, 72, 'by_value'),
            ('ldA', 4, 76, 'by_value'), ('ldB', 4, 80, 'by_value'), ('ldC', 4, 84, 'by_value'),
            ('alpha', 4, 88, 'by_value'), ('beta', 4, 92, 'by_value')]
    for n_, sz, o, kind in args:
        src += f'      - .name: {n_}\n        .size: {sz}\n        .offset: {o}\n        .value_kind: {kind}\n'
        if kind == 'global_buffer':
            src += '        .address_space: global\n'
    src += '...\n.end_amdgpu_metadata\n'
    open(out, 'w').write(src)
