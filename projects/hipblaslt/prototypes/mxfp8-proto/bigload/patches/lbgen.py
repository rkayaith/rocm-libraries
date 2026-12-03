#!/usr/bin/env python3
"""lbgen.py OUT.s KEY=VAL...: per-CU load-issue microbenchmark (hand-written gfx950 assembly), one workgroup per CU (160 KB LDS).
Every wave issues a stream of loads keeping Q in flight (s_waitcnt vmcnt(Q) after each issue), U loads per loop trip.
 I   = vx4 | vx2 | vx1 (buffer_load_dword* to VGPRs) | gx4 (global_load_dwordx4 saddr) | lx4 | lx1 (buffer_load_dword* ... lds, LDS-DMA)
 PAT = lin (lanes cover contiguous bytes: 1 KB per dwordx4) | rows (8 rows x 128 B per dwordx4, row stride RS, our token pattern)
       | q64 (a quad of lanes covers 64 B of one row; 16 rows x 64 B) | scat (every lane its own 128 B line)
 FOOT = l2 (all CUs of an XCD stream through the same 2 MB, phase shifted) | hbm (every workgroup its own 4 MB) | l1 (every wave its own 4 KB)
 W waves per workgroup, Q loads in flight per wave, SALU extra SALU per load (address-math overhead model), VALU extra VALU per load,
 NOP s_nop per load, PRIO s_setprio before loads.
Output per wave (lane 0): memtime delta, memrealtime delta -> out[(wg * 16 + w) * 4 ...].
"""
import sys
out = sys.argv[1]
o = dict(a.split('=', 1) for a in sys.argv[2:])
I = o.get('I', 'vx4'); PAT = o.get('PAT', 'lin'); FOOT = o.get('FOOT', 'l2')
W = int(o.get('W', 4)); Q = int(o.get('Q', 16)); U = int(o.get('U', 32)); RS = int(o.get('RS', 1280))
SALU = int(o.get('SALU', 0)); VALU = int(o.get('VALU', 0)); NOP = int(o.get('NOP', -1))
size = {'vx4': 16, 'vx2': 8, 'vx1': 4, 'gx4': 16, 'lx4': 16, 'lx1': 4, 'gx2': 8}[I]
per = 64 * size   # bytes per instruction
lds = I.startswith('l')
# lane byte offset within one instruction's footprint and the per-instruction step
if PAT == 'lin':
    lane = f'v_lshlrev_b32 v2, {size.bit_length() - 1}, v1'; step = per
elif PAT == 'rows':   # 64 lanes = 8 rows x 8 lanes x 16 B (needs size 16): our token copies
    assert size == 16
    lane = ['v_lshrrev_b32 v3, 3, v1', f'v_mul_u32_u24 v3, {RS}, v3', 'v_and_b32 v4, 7, v1', 'v_lshl_add_u32 v2, v4, 4, v3']; step = 8 * RS
elif PAT == 'q64':    # 16 rows x 64 B (4 lanes per row)
    assert size == 16
    lane = ['v_lshrrev_b32 v3, 2, v1', f'v_mul_u32_u24 v3, {RS}, v3', 'v_and_b32 v4, 3, v1', 'v_lshl_add_u32 v2, v4, 4, v3']; step = 16 * RS
elif PAT == 'scat':   # every lane its own 128-byte line
    lane = ['v_lshlrev_b32 v2, 7, v1']; step = 64 * 128
else:
    raise SystemExit(PAT)
lane = lane if isinstance(lane, list) else [lane]
MASK = {'hbmr': (1 << 27) - 1, 'l2': (1 << 21) - 1, 'l2g': (1 << 21) - 1, 'hbm': (1 << 22) - 1, 'l1': 4095}[FOOT]
NDST = Q + 2
VD = 8
DS = int(o.get('DS', 0)); DSQ = int(o.get('DSQ', 4)); NOVM = 'NOVM' in o
nv = VD + (0 if lds else NDST * (size // 4)) + 4
VDS = nv; nv += 4 * (DSQ + 2) if DS else 0
nv = max(16, (nv + 7) // 8 * 8)
c = []
e = c.append
e('s_load_dwordx2 s[4:5], s[0:1], 0'); e('s_load_dwordx2 s[6:7], s[0:1], 8'); e('s_load_dword s16, s[0:1], 16')
e('v_readfirstlane_b32 s3, v0'); e('s_lshr_b32 s3, s3, 6                // wave'); e('v_and_b32 v1, 63, v0')
for x in lane:
    e(x)
e('s_waitcnt lgkmcnt(0)')
# region base (into s[8:9]) and start offset s20
if FOOT == 'l2':
    e('s_and_b32 s17, s2, 7'); e('s_lshl_b32 s17, s17, 22                // xcd * 4 MB')
    e('s_lshr_b32 s20, s2, 3'); e('s_lshl_b32 s20, s20, 16'); e(f's_lshl_b32 s18, s3, {21 - (W - 1).bit_length()}'); e('s_add_u32 s20, s20, s18   // cu * 64 KB + wave * 2 MB / W (no L1 reuse between waves)')
elif FOOT == 'l2g':   # groups of G CUs of an XCD read the same addresses at the same time (the weight-sharing map)
    G = int(o.get('G', 8))
    e('s_and_b32 s17, s2, 7'); e('s_lshl_b32 s17, s17, 22                // xcd * 4 MB')
    e(f's_lshr_b32 s20, s2, {3 + G.bit_length() - 1}'); e('s_lshl_b32 s20, s20, 16'); e(f's_lshl_b32 s18, s3, {21 - (W - 1).bit_length()}'); e('s_add_u32 s20, s20, s18')
elif FOOT == 'hbmr':   # every workgroup its own 128 MB, start offset randomised per launch (s_memrealtime): HBM latency with few CUs
    e('s_lshl_b32 s17, s2, 27'); e('s_memrealtime s[26:27]'); e('s_waitcnt lgkmcnt(0)'); e('s_lshl_b32 s20, s26, 14'); e('s_lshl_b32 s18, s3, 20'); e('s_add_u32 s20, s20, s18')
elif FOOT == 'hbm':
    e('s_lshl_b32 s17, s2, 22                // wg * 4 MB'); e('s_lshl_b32 s20, s3, 18')
else:
    e('s_lshl_b32 s17, s2, 16'); e('s_lshl_b32 s18, s3, 12'); e('s_add_u32 s17, s17, s18   // wave-private 4 KB'); e('s_mov_b32 s20, 0')
e(f's_and_b32 s20, s20, {MASK}')
e('s_add_u32 s8, s4, s17'); e('s_addc_u32 s9, s5, 0'); e('s_mov_b32 s10, -1'); e('s_mov_b32 s11, 0x20000')
e('s_mov_b64 s[12:13], s[8:9]   // global base (gx4)')
e(f's_mul_i32 s60, s3, {64 * per if lds else 0}')
e('v_lshlrev_b32 v5, 4, v1'); e('s_lshl_b32 s61, s3, 10'); e('v_add_u32 v5, s61, v5'); e('v_add_u32 v5, 0x10000, v5   // ds_read: wave-private 1 KB at 64 KB + 1 KB w')
e('s_mov_b32 m0, s60')
if 'PRIO' in o:
    e(f"s_setprio {o['PRIO']}")
e('s_waitcnt vmcnt(0)'); e('s_barrier')
e('s_memtime s[22:23]'); e('s_memrealtime s[24:25]')
e('label_loop:')
for i in range(U):
    d = VD + (i % NDST) * (size // 4)
    if lds:
        e(f's_add_u32 m0, s60, {(i % 64) * per}')
        e('s_nop 0')
        e(f"buffer_load_{'dwordx4' if size == 16 else 'dword'} v2, s[8:11], s20 offen offset:0 lds")
    elif I == 'gx4' or I == 'gx2':
        e(f"global_load_{'dwordx4' if size == 16 else 'dwordx2'} v[{d}:{d + size // 4 - 1}], v2, s[14:15] offset:0")
    else:
        dst = f'v{d}' if size == 4 else f'v[{d}:{d + size // 4 - 1}]'
        e(f"buffer_load_{ {16: 'dwordx4', 8: 'dwordx2', 4: 'dword'}[size]} {dst}, v2, s[8:11], s20 offen offset:0")
    if NOVM:
        c.pop()
        if lds: c.pop(); c.pop()
    for k in range(DS):
        dd = VDS + 4 * ((i * DS + k) % (DSQ + 2))
        e(f'ds_read_b128 v[{dd}:{dd + 3}], v5 offset:{(k % 8) * 4096}'); e(f's_waitcnt lgkmcnt({DSQ})')
    e(f's_add_u32 s20, s20, {step}'); e(f's_and_b32 s20, s20, {MASK}')
    if I.startswith('g'):
        e('s_add_u32 s14, s12, s20'); e('s_addc_u32 s15, s13, 0')
    for k in range(SALU):
        e(f's_add_u32 s{30 + k % 8}, s{30 + k % 8}, s20')
    for k in range(VALU):
        e(f'v_add_u32 v{nv - 2}, v{nv - 2}, v2')
    if NOP >= 0:
        e(f's_nop {NOP}')
    e(f's_waitcnt vmcnt({Q})')
if I.startswith('g'):
    c.insert(c.index('label_loop:'), 's_add_u32 s14, s12, s20'); c.insert(c.index('label_loop:'), 's_addc_u32 s15, s13, 0')
e('s_sub_u32 s16, s16, 1'); e('s_cmp_lg_u32 s16, 0'); e('s_cbranch_scc1 label_loop')
e('s_waitcnt vmcnt(0)')
e('s_memtime s[26:27]'); e('s_memrealtime s[28:29]'); e('s_waitcnt lgkmcnt(0)')
e('s_sub_u32 s26, s26, s22'); e('s_subb_u32 s27, s27, s23'); e('s_sub_u32 s28, s28, s24'); e('s_subb_u32 s29, s29, s25')
e('s_lshl_b32 s18, s2, 4'); e('s_add_u32 s18, s18, s3'); e('s_lshl_b32 s18, s18, 4')
e('v_cmp_eq_u32 vcc, 0, v1'); e('s_and_saveexec_b64 s[30:31], vcc')
e('v_mov_b32 v4, s26'); e('v_mov_b32 v5, s27'); e('v_mov_b32 v6, s28'); e('v_mov_b32 v7, s29'); e('v_mov_b32 v3, s18')
e('global_store_dwordx4 v3, v[4:7], s[6:7]')
e('s_endpgm')
name = 'lb'
body = '\n'.join('  ' + x if not x.endswith(':') else x for x in c)
txt = f'''.amdgcn_target "amdgcn-amd-amdhsa--gfx950"
.text
.globl {name}
.p2align 8
.type {name},@function
{name}:
{body}
.Lend:
.size {name}, .Lend-{name}
.rodata
.p2align 6
.amdhsa_kernel {name}
  .amdhsa_user_sgpr_kernarg_segment_ptr 1
  .amdhsa_system_sgpr_workgroup_id_x 1
  .amdhsa_system_vgpr_workitem_id 0
  .amdhsa_next_free_vgpr {nv}
  .amdhsa_next_free_sgpr 96
  .amdhsa_accum_offset {nv}
  .amdhsa_group_segment_fixed_size 163840
  .amdhsa_kernarg_size 24
.end_amdhsa_kernel
.amdgpu_metadata
---
amdhsa.version: [1, 2]
amdhsa.kernels:
  - .name: {name}
    .symbol: {name}.kd
    .kernarg_segment_size: 24
    .group_segment_fixed_size: 163840
    .private_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .wavefront_size: 64
    .sgpr_count: 96
    .vgpr_count: {nv}
    .max_flat_workgroup_size: 1024
    .args:
      - {{.size: 8, .offset: 0, .value_kind: global_buffer, .address_space: global}}
      - {{.size: 8, .offset: 8, .value_kind: global_buffer, .address_space: global}}
      - {{.size: 4, .offset: 16, .value_kind: by_value}}
...
.end_amdgpu_metadata
'''
open(out, 'w').write(txt)
print(out, dict(I=I, PAT=PAT, FOOT=FOOT, W=W, Q=Q, U=U, bytes_per_instr=per, step=step, vgpr=nv))
