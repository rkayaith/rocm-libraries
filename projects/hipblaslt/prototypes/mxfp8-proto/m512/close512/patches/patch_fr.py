#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Per-wave last-arrival StreamK reduction (close512 asm prototype).

usage: patch_pw.py SRC.s DST.s [x4]
SRC: a t512 final-chain kernel (d128-pt-r4d3nobar-lal[-p].s). Inserts a block before the t512
'early last-arrival' block. When its guards hold (F == 3 per-tile StreamK, split tile, no
bias / scale vectors / activation, beta == 0, tile-aligned sizes) every WAVE independently:
stores its 64x32 FP32 partial (its 8 KB share of the generator slot layout), waits for the
stores, adds 1 << 8w to a per-tile byte-packed counter (flags + 4096 + 4*base slot). A wave that
sees byte w == 2 is the last arrival for its sub-tile: it subtracts 3 << 8w (re-arm), reloads
the two other slots' sub-tile partials, sums in slot order ((p0 + p1) + p2, own registers for
its own slot: bitwise equal to the t512 kernel) and stores D. Other waves exit. No barriers,
no LDS. Guards failing -> the t512 WG-level path runs unchanged.
x4: D store as 4 dwordx4 per lane (v_permlane16_swap pairs 16x16 tiles so each lane holds 8
consecutive m), instead of 8 dwordx2.
"""
import sys
src, dst = sys.argv[1], sys.argv[2]
opts = sys.argv[3:]
x4 = 'x4' in opts
t = open(src).read()
key = '/* ===== early last-arrival StreamK reduction (t512 asm prototype) ===== */'
assert t.count(key) == 1

def srd_slot(sreg):
    return ['s_mov_b64 s[sgprSrdWS:sgprSrdWS+1], s[sgprAddressWS:sgprAddressWS+1]',
            's_mov_b32 s[sgprSrdWS+2], BufferOOB', 's_mov_b32 s[sgprSrdWS+3], Srd127_96',
            f's_mul_i32 s78, 0x8000, {sreg}', f's_mul_hi_u32 s79, 0x8000, {sreg}',
            's_add_u32 s[sgprSrdWS+0], s[sgprSrdWS+0], s78', 's_addc_u32 s[sgprSrdWS+1], s[sgprSrdWS+1], s79']

F = 'label_PW_Fallback'
c = ['/* ===== per-wave last-arrival StreamK reduction (close512 asm prototype) ===== */',
     's_mul_i32 s76, s[sgprskTiles], 3', 's_cmp_eq_u32 s76, s[sgprskGrid]', f's_cbranch_scc0 {F}',
     's_bitcmp1_b32 s[sgprMagicShiftItersPerTile], 29', f's_cbranch_scc0 {F}',
     's_cmp_eq_u32 s[sgprStreamKLocalStart], 0', 's_cselect_b32 s76, 1, 0',
     's_cmp_eq_u32 s[sgprStreamKLocalEnd], s[sgprItersPerTile]', 's_cselect_b32 s77, 1, 0',
     's_and_b32 s76, s76, s77', 's_cmp_eq_u32 s76, 1', f's_cbranch_scc1 {F}',
     's_and_b32 s76, s[sgprArgType], 0xff', 's_cmp_eq_u32 s76, 2', f's_cbranch_scc1 {F}',
     's_and_b32 s76, s[sgprSizesFree+0], 127', 's_cmp_eq_u32 s76, 0', f's_cbranch_scc0 {F}',
     's_and_b32 s76, s[sgprSizesFree+1], 63', 's_cmp_eq_u32 s76, 0', f's_cbranch_scc0 {F}',
     's_load_dwordx8 s[76:83], s[sgprKernArgAddress:sgprKernArgAddress+1], 160 // scaleA/B, scaleAlphaVec, bias',
     's_load_dword s88, s[sgprKernArgAddress:sgprKernArgAddress+1], 208 // activation type',
     's_load_dword s89, s[sgprKernArgAddress:sgprKernArgAddress+1], 116 // beta (s45 holds the SK partial idx)',
     's_nop 15', 's_nop 15                                           // MFMA -> acc read']
c += [f'v_accvgpr_read_b32 v{120 + i}, acc{i}' for i in range(32)]
c += ['s_waitcnt lgkmcnt(0)', 's_or_b32 s74, s76, s77'] + [f's_or_b32 s74, s74, s{r}' for r in (78, 79, 80, 81, 82, 83, 88, 89)]
c += ['s_cmp_eq_u32 s74, 0', f's_cbranch_scc0 {F}',
      's_mov_b32 s62, s[sgprAlpha]                        // label_GW_End_1 restores alpha from s62',
      'v_lshlrev_b32 v119, 4, v[vgprSerial]']
c += ['s_mul_hi_u32 s76, s[sgprPersistentWorkGroupIndex], 0xaaaaaaab', 's_lshr_b32 s76, s76, 1',
      's_mul_i32 s76, s76, 3                              // tile base slot',
      's_lshl_b32 s77, s76, 2', 's_add_u32 s77, s77, 4096              // per-tile counter word',
      'v_readfirstlane_b32 s83, v[vgprSerial]', 's_lshr_b32 s83, s83, 6       // wave id',
      's_lshl_b32 s79, s83, 3', 's_lshl_b32 s80, 1, s79                   // 1 << 8w',
      's_mov_b64 s[92:93], s[sgprAddressFlags:sgprAddressFlags+1]', 's_mov_b32 s94, BufferOOB', 's_mov_b32 s95, Srd127_96',
      'v_mov_b32 v117, 0',
      's_sub_u32 s74, s[sgprPersistentWorkGroupIndex], s76   // own slot 0..2',
      's_cmp_eq_u32 s74, 2', 's_cbranch_scc1 label_FR_Reducer',
      '/* peer slot (fewer K iterations): store sub-tile partial, release, count, exit */']
c += ['s_mov_b32 s81, s77']
c += srd_slot('s[sgprPersistentWorkGroupIndex]') + ['s_mov_b32 s77, 0']
for j in range(8):
    c += [f'buffer_store_dwordx4 v[{120 + 4 * j}:{123 + 4 * j}], v119, s[sgprSrdWS:sgprSrdWS+3], s77 offen offset:0 sc0 sc1',
          's_add_u32 s77, s77, 4096']
c += ['v_mov_b32 v118, s80', 's_waitcnt vmcnt(0)                                 // release partial',
      's_mov_b64 exec, 1',
      'buffer_atomic_add v118, v117, s[92:95], s81 offen offset:0     // +1 << 8w (no return)',
      's_mov_b64 exec, -1', 's_branch label_GW_End_1',
      'label_FR_Reducer:',
      '/* reducer slot 2 (most K iterations): wait for both peers of this sub-tile */',
      'label_FR_Poll:',
      *(['v_mov_b32 v118, 0', 's_mov_b64 exec, 1', 'buffer_atomic_add v118, v117, s[92:95], s77 offen offset:0 sc0   // coherent read', 's_mov_b64 exec, -1']
        if 'pollatomic' in opts else ['buffer_load_dword v118, v117, s[92:95], s77 offen offset:0 sc0 sc1']),
      's_waitcnt vmcnt(0)', 'v_readfirstlane_b32 s81, v118', 's_lshr_b32 s81, s81, s79', 's_and_b32 s81, s81, 0xff',
      's_cmp_ge_u32 s81, 2', 's_cbranch_scc1 label_FR_Ready', 's_sleep 1', 's_branch label_FR_Poll',
      'label_FR_Ready:',
      's_lshl_b32 s82, s80, 1', 'v_mov_b32 v118, s82', 's_mov_b64 exec, 1',
      'buffer_atomic_sub v118, v117, s[92:95], s77 offen offset:0      // re-arm byte w',
      's_mov_b64 exec, -1',
      's_mov_b32 s80, 0', 's_mov_b32 s81, 1']
for bank, reg in ((152, 's80'), (184, 's81')):
    c += [f's_add_u32 s75, s76, {reg}'] + srd_slot('s75') + ['s_mov_b32 s77, 0']
    for j in range(8):
        b = bank + 4 * j
        c += [f'buffer_load_dwordx4 v[{b}:{b + 3}], v119, s[sgprSrdWS:sgprSrdWS+3], s77 offen offset:0 sc0 sc1',
              's_add_u32 s77, s77, 4096']
# D address prep while the reloads are in flight
c += ['v_and_b32 v117, 63, v[vgprSerial]', 'v_lshrrev_b32 v118, 6, v[vgprSerial]',
      'v_and_b32 v115, 1, v118', 'v_lshrrev_b32 v118, 1, v118', 'v_lshrrev_b32 v114, 4, v117']
if x4:   # m in pair = 16*(g&1) + 8*(g>>1)
    c += ['v_and_b32 v218, 1, v114', 'v_lshlrev_b32 v218, 4, v218', 'v_lshrrev_b32 v114, 1, v114',
          'v_lshlrev_b32 v114, 3, v114', 'v_add_u32 v114, v114, v218']
else:    # m = 4g
    c += ['v_lshlrev_b32 v114, 2, v114']
c += ['v_lshlrev_b32 v115, 6, v115', 'v_add_u32 v114, v114, v115',
      's_mul_i32 s76, s[sgprWorkGroup0], 128', 'v_add_u32 v114, s76, v114                  // m',
      'v_and_b32 v117, 15, v117', 'v_lshlrev_b32 v118, 5, v118', 'v_add_u32 v117, v117, v118',
      's_mul_i32 s76, s[sgprWorkGroup1], 64', 'v_add_u32 v117, s76, v117                  // n',
      'v_mul_lo_u32 v117, v117, s[sgprStridesD]', 'v_add_u32 v117, v117, v114', 'v_lshlrev_b32 v117, 1, v117',
      's_mov_b64 s[92:93], s[sgprAddressD:sgprAddressD+1]', 's_mov_b32 s94, BufferOOB', 's_mov_b32 s95, Srd127_96',
      's_lshl_b32 s77, s[sgprStridesD], 5                  // 16 columns * 2 bytes',
      's_waitcnt vmcnt(0)', 's_cmp_eq_u32 s74, 2', 's_cbranch_scc1 label_PW_Own2']
c += [f'v_add_f32 v{120 + i}, v{120 + i}, v{152 + i}' for i in range(32)]
c += [f'v_add_f32 v{120 + i}, v{120 + i}, v{184 + i}' for i in range(32)]
c += ['s_branch label_PW_Sum', 'label_PW_Own2:']
c += [f'v_add_f32 v{152 + i}, v{152 + i}, v{184 + i}' for i in range(32)]
c += [f'v_add_f32 v{120 + i}, v{152 + i}, v{120 + i}' for i in range(32)]
c += ['label_PW_Sum:']
for k in range(120, 152, 2):
    c += [f'v_pk_mul_f32 v[{k}:{k + 1}], s[sgprAlpha:sgprAlpha+1], v[{k}:{k + 1}] op_sel_hi:[0,1,1]']
c += [f'v_add_f32 v{k}, 0, v{k}' for k in range(120, 152)]   # + 0.0 as the stock path
if not x4:
    for jj in range(2):
        for i in range(4):
            k = 120 + 4 * i + 16 * jj
            c += [f'v_cvt_pk_bf16_f32 v{216 + 2 * (i + 4 * jj)}, v{k}, v{k + 1}',
                  f'v_cvt_pk_bf16_f32 v{217 + 2 * (i + 4 * jj)}, v{k + 2}, v{k + 3}']
    for jj in range(2):
        for i in range(4):
            r = 216 + 2 * (i + 4 * jj)
            c += [f'buffer_store_dwordx2 v[{r}:{r + 1}], v117, s[92:95], {"s77" if jj else "0"} offen offset:{32 * i}']
else:
    for jj in range(2):
        for i in range(4):
            k = 120 + 4 * i + 16 * jj
            r = 184 + 2 * (i + 4 * jj)
            c += [f'v_cvt_pk_bf16_f32 v{r}, v{k}, v{k + 1}', f'v_cvt_pk_bf16_f32 v{r + 1}, v{k + 2}, v{k + 3}']
    for jj in range(2):
        for p in range(2):
            a = 184 + 2 * (2 * p + 4 * jj)
            c += [f'v_permlane16_swap_b32 v{a}, v{a + 2}', f'v_permlane16_swap_b32 v{a + 1}, v{a + 3}']
    c += ['s_nop 1']
    for jj in range(2):
        for p in range(2):
            a = 184 + 2 * (2 * p + 4 * jj)
            c += [f'buffer_store_dwordx4 v[{a}:{a + 3}], v117, s[92:95], {"s77" if jj else "0"} offen offset:{64 * p}']
c += ['s_branch label_GW_End_1', f'{F}:']
if 'splitonly' not in opts:
    t = t.replace(key, '\n'.join(c) + '\n' + key)
# Uneven per-tile split: all leftover epochs go to the last slot (slot F-1, the reducer)
# instead of the first ones: T=512 F=3 -> 12/12/16 K iterations instead of 14/14/12.
old = ['s_min_u32 s12, s14, s13                            // min(s, remI)',
       's_lshl_b32 s12, s12, 1                             // extra epochs -> iterations',
       's_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], s12 // start = q*I + s*W + min(s, remI)',
       's_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIteration], s[sgprSKItersPerWG] // start + SKItersPerWG',
       's_cmp_lt_u32 s14, s13                              // s < remI?',
       's_cselect_b32 s12, 2, 0                            // extra iter within tile']
new = ['s_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIteration], s[sgprSKItersPerWG] // start = q*I + s*W (close512)',
       's_add_u32 s12, s14, 1', 's_mul_i32 s12, s12, s[sgprskTiles]',
       's_lshl_b32 s15, s13, 1                             // all leftover epochs -> iterations',
       's_cmp_eq_u32 s12, s[sgprskGrid]                    // last slot of the tile?',
       's_cselect_b32 s12, s15, 0']
o, n = '\n'.join(old), '\n'.join(new)
if 'nosplit' in opts: n = o
print('split blocks', t.count(o)); assert t.count(o) >= 1
t = t.replace(o, n)
open(dst, 'w').write(t)
print(dst, 'fixed reducer, uneven split', 'x4' if x4 else 'x2')
