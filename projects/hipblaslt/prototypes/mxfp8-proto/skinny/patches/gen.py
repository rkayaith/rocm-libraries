"""Generate the row-slice MFMA skinny kernel (hand-written assembly, gfx950).

usage: gen.py OUT.s [key=value ...]

One wave computes R weight rows (hipBLASLt A rows, M) x up to 4 tokens (hipBLASLt N) over the whole K, so no split-K
reduction is needed and the grid is M / R single-wave workgroups (288 at M=1152, R=4).

Row-slice packing: the 16 rows of the 16x16x128 scaled MFMA's A operand are (weight row r, K slice q), i = 4r + q, and
the 16 columns of B are (token t, K slice q'), j = 4t + q'. MX block b of K goes to slice b % 4, so at MFMA step s
lane (g = lane / 16, i) holds block b = 16 s + 4 g + q of its row (one whole MX block per lane, so the per-lane MFMA
scale is that block's scale). The wanted dot products are the diagonal q = q'; lane l holds acc[v] for i = 4(l/16)+v,
j = l%16, so it keeps acc[l%4] and four lanes are summed with DPP. Each MFMA consumes 2 KB of weights.

Keys: R (rows per wave, 4 or 8), K (compile-time K, multiple of 512), order (load issue order), name.
"""
import sys

out = sys.argv[1]
cfg = dict(R='4', K='5120', name='skinny_rs', order='i', preload='0', nt='0', acc='1')
for a in sys.argv[2:]:
    k, v = a.split('=', 1)
    cfg[k] = v
R, K = int(cfg['R']), int(cfg['K'])
NAME = cfg['name']
assert K % 512 == 0 and R in (4, 8)
NS = K // 512            # MFMA steps per row group
NG = R // 4              # row groups of 4 per wave
C8 = K // 256
L = []
e = L.append

PRE = cfg['preload'] == '1'
if PRE:
    # Relaid-out kernarg (new custom.config arg order): A 0, B 8, SA 16, SB 24, m 32, n 36, k 40, ldD 44, D 48, C 56,
    # ws 64, ldA 72, ldB 76, ldC 80, alpha 84, beta 88, numWG 92. The first 11 dwords are preloaded into s[2:12].
    S = dict(A=2, B=4, SA=6, SB=8, m=10, n=11, k=12, wg=13, ldD=18, D=20, alpha=22)
    e('s_load_dword s18, s[0:1], 44')
    e('s_load_dwordx2 s[20:21], s[0:1], 48')
    e('s_load_dword s22, s[0:1], 84')
else:
    S = dict(D=4, A=6, B=8, SA=10, SB=12, ldD=18, m=21, n=22, k=23, alpha=25, wg=2)
    # s[0:1] kernarg, s2 workgroup id
    e('s_load_dwordx8 s[4:11], s[0:1], 0')     # D 4:5, A 6:7, B 8:9, SA 10:11
    e('s_load_dwordx8 s[12:19], s[0:1], 32')   # SB 12:13, ws 14:15, C 16:17, ldD 18, ldA 19
    e('s_load_dwordx8 s[20:27], s[0:1], 64')   # ldB 20, m 21, n 22, k 23, ldC 24, alpha 25, beta 26, numWG 27
# lane decomposition (VALU while the kernargs load)
e('v_lshrrev_b32 v1, 4, v0')               # g
e('v_and_b32 v2, 15, v0')                  # i
e('v_lshrrev_b32 v3, 2, v2')               # r (= t for B)
e('v_and_b32 v4, 3, v2')                   # q
# Hardware operand layout (measured): lane g holds K bytes [16g, +16) in v[0:3] and [64+16g, +16) in v[4:7] of the
# 128-K step, and lane g's scale covers 32-K block g. So MX block b(s, i, j) = 16s + 4j + q is split over lanes
# g = 2(j%2) + {0,1}, half h = j/2: lane g, half h reads block 16s + 4(2h + g/2) + q, bytes (g%2)*16.
e('v_lshrrev_b32 v11, 1, v1')              # g >> 1
e('v_lshlrev_b32 v11, 7, v11')             # (g>>1)*128
e('v_and_b32 v16, 1, v1')
e('v_lshl_add_u32 v11, v16, 4, v11')       # + (g&1)*16
e('v_lshl_add_u32 v11, v4, 5, v11')        # + q*32
e(f's_mul_i32 s52, s{S["wg"]}, {R}')               # row0
e('v_add_u32 v12, s52, v3')                # row of group 0
e('v_and_b32 v13, 1, v1')                  # g & 1
e('v_lshlrev_b32 v10, 4, v13')             # shB = 16*(g&1)
e('v_lshrrev_b32 v14, 1, v1')              # g >> 1
e('v_lshlrev_b32 v15, 6, v4')              # q*64
e('v_lshl_add_u32 v8, v14, 8, v15')        # (g>>1)*256 + q*64
e('v_lshl_add_u32 v8, v3, 2, v8')          # SB lane offset: + t*4
e(f's_mov_b32 s66, {K}')
e('v_mad_u32_u24 v6, v3, s66, v11')       # B lane offset: t*K + (4g+q)*32
# per group lane offsets: A offset, SA offset, scale shift
GA = [('v5', 'v7', 'v9')] + [(f'v{200+3*j}', f'v{201+3*j}', f'v{202+3*j}') for j in range(NG - 1)]
for grp in range(NG):
    va, vsa, vsh = GA[grp]
    if grp == 0:
        row = 'v12'
    else:
        e(f'v_add_u32 v16, {4*grp}, v12'); row = 'v16'
    e(f'v_mad_u32_u24 {va}, {row}, s66, v11')      # A lane offset: row*K + (4g+q)*32
    e(f'v_lshrrev_b32 v17, 5, {row}')               # d0
    e(f'v_mul_u32_u24 v17, {C8 * 256}, v17')        # d0*C8*256
    e(f'v_lshl_add_u32 v17, v14, 8, v17')           # + (g>>1)*256
    e(f'v_add_u32 v17, v17, v15')                   # + q*64
    e(f'v_and_b32 v18, 15, {row}')                  # d2
    e(f'v_lshl_add_u32 {vsa}, v18, 2, v17')         # SA lane offset
    e(f'v_bfe_u32 v18, {row}, 4, 1')                # d1
    e(f'v_lshl_add_u32 v18, v13, 1, v18')           # 2(g&1) + d1
    e(f'v_lshlrev_b32 {vsh}, 3, v18')               # shA
if not PRE:
    e('s_waitcnt lgkmcnt(0)')
# SRDs: A s[28:31], B s[32:35], SA s[36:39], SB s[40:43], D s[44:47]
def srd(base, dst, rec):
    e(f's_mov_b32 s{dst}, s{base}')
    e(f's_and_b32 s{dst+1}, s{base+1}, 0xffff')
    e(f's_mov_b32 s{dst+2}, {rec}')
    e(f's_mov_b32 s{dst+3}, 0x20000')
m_, n_ = S['m'], S['n']
e(f's_mul_i32 s48, s{m_}, {K}')              # m*K
srd(S['A'], 28, 's48')
e(f's_mul_i32 s49, s{n_}, {K}')              # n*K
srd(S['B'], 32, 's49')
e(f's_add_u32 s50, s{m_}, 31'); e('s_lshr_b32 s50, s50, 5'); e(f's_mul_i32 s50, s50, {K}')
srd(S['SA'], 36, 's50')
e(f's_add_u32 s51, s{n_}, 31'); e('s_lshr_b32 s51, s51, 5'); e(f's_mul_i32 s51, s51, {K}')
srd(S['SB'], 40, 's51')
e('s_mov_b32 s55, 4096')
e(f'v_cmp_lt_u32 s[56:57], v3, s{n_}')        # token lanes t < n
e('s_mov_b64 s[58:59], exec')

# ---- loads: per step s, group grp: A (2 x dwordx4), SA (dword); per step: B (2 x dwordx4), SB (dword)
def areg(grp, s): return 24 + (grp * NS + s) * 8
BREG0 = 24 + NG * NS * 8
def breg(s): return BREG0 + s * 8
SAREG0 = BREG0 + NS * 8
def sareg(grp, s): return SAREG0 + grp * NS + s
SBREG0 = SAREG0 + NG * NS
def sbreg(s): return SBREG0 + s
ACC0 = SBREG0 + NS
ACC0 = (ACC0 + 3) // 4 * 4
TMP = ACC0 + 4 * NG
NT = ' nt' if cfg['nt'] == '1' else ''

def off(o):
    so = 's55' if o >= 4096 else '0'
    return so, o % 4096

loads_per_step = []
for s in range(NS):
    seq = []
    for grp in range(NG):
        va, vsa, _ = GA[grp]
        for h in range(2):
            so, im = off(s * 512 + 256 * h)
            seq.append(f'buffer_load_dwordx4 v[{areg(grp,s)+4*h}:{areg(grp,s)+4*h+3}], {va}, s[28:31], {so} offen offset:{im}{NT}')
    seq.append('s_mov_b64 exec, s[56:57]')
    for h in range(2):
        so, im = off(s * 512 + 256 * h)
        seq.append(f'buffer_load_dwordx4 v[{breg(s)+4*h}:{breg(s)+4*h+3}], v6, s[32:35], {so} offen offset:{im}')
    so, im = off(s * 512)
    seq.append(f'buffer_load_dword v{sbreg(s)}, v8, s[40:43], {so} offen offset:{im}')
    seq.append('s_mov_b64 exec, s[58:59]')
    for grp in range(NG):
        va, vsa, _ = GA[grp]
        seq.append(f'buffer_load_dword v{sareg(grp,s)}, {vsa}, s[36:39], {so} offen offset:{im}')
    loads_per_step.append(seq)
if cfg['order'] == 'w':  # all weight loads first, then per step activation + scales
    wl = [[x for x in seq if 's[28:31]' in x] for seq in loads_per_step]
    rest = [[x for x in seq if 's[28:31]' not in x] for seq in loads_per_step]
    loads_per_step = [wl[s] + (rest[0] if s == 0 else []) for s in range(NS)]
    # wait counts: step s needs A_0..A_s plus rest_0..rest_s; emit A all, then rests in order
    for seq in wl: L.extend(seq)
    for seq in rest: L.extend(seq)
    nr = sum(1 for x in rest[0] if x.startswith('buffer_load'))
    remaining = [nr * (NS - 1 - s) for s in range(NS)]
else:
    nload = [sum(1 for x in seq if x.startswith('buffer_load')) for seq in loads_per_step]
    for seq in loads_per_step:
        L.extend(seq)
    remaining = [sum(nload[s+1:]) for s in range(NS)]

# ---- MFMAs
for grp in range(NG):
    for j in range(4):
        e(f'v_mov_b32 v{ACC0 + 4*grp + j}, 0')
for s in range(NS):
    e(f's_waitcnt vmcnt({min(remaining[s], 63)})')
    e(f'v_lshrrev_b32 v{sbreg(s)}, v10, v{sbreg(s)}')
    for grp in range(NG):
        e(f'v_lshrrev_b32 v{sareg(grp,s)}, {GA[grp][2]}, v{sareg(grp,s)}')
    e('s_nop 4')
    for grp in range(NG):
        a = ACC0 + 4 * grp
        e(f'v_mfma_scale_f32_16x16x128_f8f6f4 v[{a}:{a+3}], v[{areg(grp,s)}:{areg(grp,s)+7}], v[{breg(s)}:{breg(s)+7}], v[{a}:{a+3}], v{sareg(grp,s)}, v{sbreg(s)} op_sel:[0,0,0] op_sel_hi:[0,0,0] cbsz:0 blgp:0')
e('s_nop 15')
if PRE:
    e('s_waitcnt lgkmcnt(0)')
e(f's_add_u32 s53, s{n_}, -1'); e(f's_mul_i32 s53, s53, s{S["ldD"]}'); e(f's_lshl_b32 s54, s{m_}, 1'); e('s_add_u32 s53, s53, s54')
srd(S['D'], 44, 's53')
# ---- epilogue: keep acc[l%4], sum 4 lanes, alpha, bf16, store (lanes l%4 == 0, t < n)
e('s_mov_b32 s60, 0xaaaaaaaa'); e('s_mov_b32 s61, 0xaaaaaaaa')   # l & 1
e('s_mov_b32 s62, 0xcccccccc'); e('s_mov_b32 s63, 0xcccccccc')   # l & 2
e(f'v_mul_lo_u32 v19, v3, s{S["ldD"]}')                                     # t*ldD
RES = [TMP + 4 + grp for grp in range(NG)]
for grp in range(NG):
    a = ACC0 + 4 * grp
    t0, t1, t2 = TMP, TMP + 1, RES[grp]
    e(f'v_cndmask_b32 v{t0}, v{a}, v{a+1}, s[60:61]')
    e(f'v_cndmask_b32 v{t1}, v{a+2}, v{a+3}, s[60:61]')
    e(f'v_cndmask_b32 v{t2}, v{t0}, v{t1}, s[62:63]')
    e('s_nop 1')
    e(f'v_add_f32_dpp v{t2}, v{t2}, v{t2} quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf')
    e('s_nop 1')
    e(f'v_add_f32_dpp v{t2}, v{t2}, v{t2} quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf')
    e(f'v_mul_f32 v{t2}, s{S["alpha"]}, v{t2}')
    e(f'v_cvt_pk_bf16_f32 v{t2}, v{t2}, v{t2}')
e(f'v_add_u32 v{TMP+3}, s52, v1')                                   # output row = row0 + l/16
e('v_lshl_add_u32 v{0}, v{1}, 1, v19'.format(TMP + 2, TMP + 3))   # t*ldD + 2*row
e('s_mov_b32 s64, 0x11111111'); e('s_mov_b32 s65, 0x11111111')
e('s_and_b64 exec, s[56:57], s[64:65]')
for grp in range(NG):
    e(f'buffer_store_short v{RES[grp]}, v{TMP+2}, s[44:47], 0 offen offset:{8*grp}')
e('s_endpgm')

NV = (TMP + 8 + 7) // 8 * 8
body = '\n'.join(L)
if PRE:
    body = '\n'.join([f's_load_dwordx2 s[{2+2*i}:{3+2*i}], s[0:1], {8*i}' for i in range(5)] + [
                      's_load_dword s12, s[0:1], 40', 's_waitcnt lgkmcnt(0)', 's_branch .Lmain',
                      '.p2align 8', '.Lmain:', body])
src = f'''.amdgcn_target "amdgcn-amd-amdhsa--gfx950"
.amdhsa_code_object_version 4
.text
.protected {NAME}
.globl {NAME}
.p2align 8
.type {NAME},@function
{NAME}:
{body}
.L{NAME}_end:
.size {NAME}, .L{NAME}_end - {NAME}
.rodata
.p2align 6
.amdhsa_kernel {NAME}
  .amdhsa_user_sgpr_kernarg_segment_ptr 1
  .amdhsa_kernarg_size 96
  .amdhsa_accum_offset {NV}
  .amdhsa_next_free_vgpr {NV}
  .amdhsa_next_free_sgpr 72
  .amdhsa_group_segment_fixed_size 0
  .amdhsa_private_segment_fixed_size 0
  .amdhsa_system_sgpr_workgroup_id_x 1
  .amdhsa_system_vgpr_workitem_id 0
  .amdhsa_float_denorm_mode_32 3
  .amdhsa_float_denorm_mode_16_64 3
{{PRELOAD}}.end_amdhsa_kernel
.amdgpu_metadata
---
amdhsa.version: [1, 1]
amdhsa.target: amdgcn-amd-amdhsa--gfx950
amdhsa.kernels:
  - .name: {NAME}
    .symbol: {NAME}.kd
    .kernarg_segment_size: 96
    .kernarg_segment_align: 8
    .group_segment_fixed_size: 0
    .private_segment_fixed_size: 0
    .max_flat_workgroup_size: 64
    .wavefront_size: 64
    .sgpr_count: 72
    .vgpr_count: {NV}
    .agpr_count: 0
    .sgpr_spill_count: 0
    .vgpr_spill_count: 0
    .args:
'''
args = [('D', 8, 0, 'global_buffer'), ('A', 8, 8, 'global_buffer'), ('B', 8, 16, 'global_buffer'),
        ('scalesA', 8, 24, 'global_buffer'), ('scalesB', 8, 32, 'global_buffer'), ('ws', 8, 40, 'global_buffer'),
        ('C', 8, 48, 'global_buffer'), ('ldD', 4, 56, 'by_value'), ('ldA', 4, 60, 'by_value'),
        ('ldB', 4, 64, 'by_value'), ('m_size', 4, 68, 'by_value'), ('n_size', 4, 72, 'by_value'),
        ('k_size', 4, 76, 'by_value'), ('ldC', 4, 80, 'by_value'), ('alpha', 4, 84, 'by_value'),
        ('beta', 4, 88, 'by_value'), ('numWorkGroupsX', 4, 92, 'by_value')]
if PRE:
    order = ['A', 'B', 'scalesA', 'scalesB', 'm_size', 'n_size', 'k_size', 'ldD', 'D', 'C', 'ws', 'ldA', 'ldB', 'ldC',
             'alpha', 'beta', 'numWorkGroupsX']
    byname = {a[0]: a for a in args}
    args, o = [], 0
    for nm in order:
        a = byname[nm]; o = (o + a[1] - 1) // a[1] * a[1]
        args.append((nm, a[1], o, a[3])); o += a[1]
    assert o == 96, o
for n_, sz, o, kind in args:
    src += f'      - .name: {n_}\n        .size: {sz}\n        .offset: {o}\n        .value_kind: {kind}\n'
    if kind == 'global_buffer':
        src += '        .address_space: global\n'
src += '...\n.end_amdgpu_metadata\n'
src = src.replace('{PRELOAD}', '  .amdhsa_user_sgpr_count 13\n  .amdhsa_user_sgpr_kernarg_preload_length 11\n  .amdhsa_user_sgpr_kernarg_preload_offset 0\n' if PRE else '')
open(out, 'w').write(src)
print(out, 'vgprs', NV)
