#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Per-wave reduce-scatter StreamK reduction (close512 asm prototype).

usage: patch_rs.py SRC.s DST.s
SRC: a t512 final-chain kernel (d128-pt-r4d3nobar-lal[-p].s). Same guards and insertion point
as patch_pw.py. Each 64x32 wave sub-tile has 8 chunks (16x16 MFMA tiles, chunk j = acc[4j..+3]);
the tile's slot s (0..2) owns chunks j % 3 == s. Every wave stores only the chunks it does not
own, releases them, and increments a per-(tile, wave) counter with buffer_atomic_inc wrapping at
6 (flags + 4096 + 16*tile + 4*w): arrivals of one launch see 0,1,2 (wait for 3) or 3,4,5 (wait
for 0), so no re-arm is needed. A wave that is not the third arrival polls the counter. Then
each wave reloads its owned chunks from the two other slots, sums in slot order ((p0 + p1) + p2,
own registers for its own slot; bitwise equal to the t512 kernel) and stores those chunks of D.
All three WGs of a tile finish together with a third of the reload, sum and D store each.
"""
import sys
src, dst = sys.argv[1], sys.argv[2]
opts = sys.argv[3:]
POLL = 'atomic' if 'pollatomic' in opts else (' sc1' if 'pollsc1' in opts else ' sc0 sc1')
t = open(src).read()
key = '/* ===== early last-arrival StreamK reduction (t512 asm prototype) ===== */'
assert t.count(key) == 1

def srd_slot(sreg, base='sgprSrdWS'):
    return [f's_mov_b64 s[{base}:{base}+1], s[sgprAddressWS:sgprAddressWS+1]',
            f's_mov_b32 s[{base}+2], BufferOOB', f's_mov_b32 s[{base}+3], Srd127_96',
            f's_mul_i32 s78, 0x8000, {sreg}', f's_mul_hi_u32 s79, 0x8000, {sreg}',
            f's_add_u32 s[{base}+0], s[{base}+0], s78', f's_addc_u32 s[{base}+1], s[{base}+1], s79']

F = 'label_RS_Fallback'
c = ['/* ===== per-wave reduce-scatter StreamK reduction (close512 asm prototype) ===== */',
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
      'v_lshlrev_b32 v119, 4, v[vgprSerial]', 'v_mov_b32 v117, 0',
      's_mul_hi_u32 s85, s[sgprPersistentWorkGroupIndex], 0xaaaaaaab', 's_lshr_b32 s85, s85, 1   // tile',
      's_mul_i32 s76, s85, 3                              // tile base slot',
      's_sub_u32 s74, s[sgprPersistentWorkGroupIndex], s76   // own slot 0..2',
      'v_readfirstlane_b32 s83, v[vgprSerial]', 's_lshr_b32 s83, s83, 6       // wave id',
      's_lshl_b32 s77, s85, 4', 's_lshl_b32 s83, s83, 2', 's_add_u32 s77, s77, s83',
      's_add_u32 s77, s77, 4096                           // counter: flags + 4096 + 16*tile + 4*w',
      's_mov_b64 s[92:93], s[sgprAddressFlags:sgprAddressFlags+1]', 's_mov_b32 s94, BufferOOB', 's_mov_b32 s95, Srd127_96']
c += srd_slot('s[sgprPersistentWorkGroupIndex]')
c += ['s_cmp_eq_u32 s74, 1', 's_cbranch_scc1 label_RS_S1', 's_cmp_eq_u32 s74, 2', 's_cbranch_scc1 label_RS_S2']

def slot_code(s):
    own = [j for j in range(8) if j % 3 == s]
    others = [o for o in range(3) if o != s]
    o = [f'label_RS_S{s}:'] if s else []
    for j in range(8):
        if j in own: continue
        o += [f's_mov_b32 s84, {4096 * j}',
              f'buffer_store_dwordx4 v[{120 + 4 * j}:{123 + 4 * j}], v119, s[sgprSrdWS:sgprSrdWS+3], s84 offen offset:0 sc0 sc1']
    o += ['v_mov_b32 v118, 5', 's_waitcnt vmcnt(0)                                 // release partial chunks',
          's_mov_b64 exec, 1', 'buffer_atomic_inc v118, v117, s[92:95], s77 offen offset:0 sc0   // old; wraps 5 -> 0',
          's_waitcnt vmcnt(0)', 's_mov_b64 exec, -1', 'v_readfirstlane_b32 s81, v118',
          's_cmp_lt_u32 s81, 3', 's_cselect_b32 s82, 3, 0                  // target',
          's_cmp_eq_u32 s81, 2', f's_cbranch_scc1 label_RS_Go{s}', 's_cmp_eq_u32 s81, 5', f's_cbranch_scc1 label_RS_Go{s}',
          f'label_RS_Poll{s}:',
          *(['v_mov_b32 v118, 0', 's_mov_b64 exec, 1', 'buffer_atomic_add v118, v117, s[92:95], s77 offen offset:0 sc0   // coherent read (atomic + 0)', 's_mov_b64 exec, -1']
            if POLL == 'atomic' else [f'buffer_load_dword v118, v117, s[92:95], s77 offen offset:0{POLL}']),
          's_waitcnt vmcnt(0)', 'v_readfirstlane_b32 s81, v118', 's_cmp_eq_u32 s81, s82',
          f's_cbranch_scc1 label_RS_Go{s}', 's_sleep 1', f's_branch label_RS_Poll{s}', f'label_RS_Go{s}:']
    o += [f's_add_u32 s75, s76, {others[0]}'] + srd_slot('s75') + [f's_add_u32 s75, s76, {others[1]}'] + srd_slot('s75', '96')
    for j in own:
        o += [f's_mov_b32 s84, {4096 * j}',
              f'buffer_load_dwordx4 v[{152 + 4 * j}:{155 + 4 * j}], v119, s[sgprSrdWS:sgprSrdWS+3], s84 offen offset:0 sc0 sc1',
              f'buffer_load_dwordx4 v[{184 + 4 * j}:{187 + 4 * j}], v119, s[96:99], s84 offen offset:0 sc0 sc1']
    o += addr_prep() + ['s_waitcnt vmcnt(0)']
    for j in own:
        for r in range(4):
            a, p, q = 120 + 4 * j + r, 152 + 4 * j + r, 184 + 4 * j + r
            if s == 2:
                o += [f'v_add_f32 v{p}, v{p}, v{q}', f'v_add_f32 v{a}, v{p}, v{a}']   # (p0 + p1) + a2
            else:
                o += [f'v_add_f32 v{a}, v{a}, v{p}', f'v_add_f32 v{a}, v{a}, v{q}']   # (a0 + p1) + p2 | (p0 + a1) + p2
    for j in own:
        k = 120 + 4 * j
        o += [f'v_pk_mul_f32 v[{k}:{k + 1}], s[sgprAlpha:sgprAlpha+1], v[{k}:{k + 1}] op_sel_hi:[0,1,1]',
              f'v_pk_mul_f32 v[{k + 2}:{k + 3}], s[sgprAlpha:sgprAlpha+1], v[{k + 2}:{k + 3}] op_sel_hi:[0,1,1]']
        o += [f'v_add_f32 v{k + r}, 0, v{k + r}' for r in range(4)]
        o += [f'v_cvt_pk_bf16_f32 v{216 + 2 * j}, v{k}, v{k + 1}', f'v_cvt_pk_bf16_f32 v{217 + 2 * j}, v{k + 2}, v{k + 3}']
    for j in own:
        i, jj = j % 4, j // 4
        o += [f'buffer_store_dwordx2 v[{216 + 2 * j}:{217 + 2 * j}], v117, s[92:95], {"s86" if jj else "0"} offen offset:{32 * i}']
    o += ['s_branch label_GW_End_1']
    return o

def addr_prep():   # v117 = D byte offset of (m = 4g + 64*(w%2) + 128*WG0, n = c + 32*(w/2) + 64*WG1); s92..95 = D SRD
    return ['v_and_b32 v117, 63, v[vgprSerial]', 'v_lshrrev_b32 v118, 6, v[vgprSerial]',
            'v_and_b32 v115, 1, v118', 'v_lshrrev_b32 v118, 1, v118', 'v_lshrrev_b32 v114, 4, v117',
            'v_lshlrev_b32 v114, 2, v114', 'v_lshlrev_b32 v115, 6, v115', 'v_add_u32 v114, v114, v115',
            's_mul_i32 s78, s[sgprWorkGroup0], 128', 'v_add_u32 v114, s78, v114                  // m',
            'v_and_b32 v117, 15, v117', 'v_lshlrev_b32 v118, 5, v118', 'v_add_u32 v117, v117, v118',
            's_mul_i32 s78, s[sgprWorkGroup1], 64', 'v_add_u32 v117, s78, v117                  // n',
            'v_mul_lo_u32 v117, v117, s[sgprStridesD]', 'v_add_u32 v117, v117, v114', 'v_lshlrev_b32 v117, 1, v117',
            's_mov_b64 s[92:93], s[sgprAddressD:sgprAddressD+1]', 's_mov_b32 s94, BufferOOB', 's_mov_b32 s95, Srd127_96',
            's_lshl_b32 s86, s[sgprStridesD], 5                  // 16 columns * 2 bytes']

for s in range(3):
    c += slot_code(s)
c += [f'{F}:']
t = t.replace(key, '\n'.join(c) + '\n' + key)
open(dst, 'w').write(t)
print(dst, 'per-wave reduce-scatter')
