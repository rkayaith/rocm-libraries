#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Compact 32x32 weight scales Sw[H2/32, K/32] for develop MT128x64x128 DTL kernels (asm prototype).

usage: patch_compact_dev.py SRC.s DST.s   (apply after ring/prologue/last-arrival; commutes with preshuffle)
Stock: host-pre-swizzled per-row scales (32-row groups, 256 B per 8-K-block epoch); wave 0's
64 lanes DTL-copy the tile's 4 groups (1 KB/epoch), each lane later reads one dword holding
(rows r, r+16) x (K blocks b, b+4) for its MFMA A subtile pair.
Compact: one byte per 32 rows x 32 K. Within a 32-row group the r/r+16 bytes are equal, so:
- GR: wave-0 lanes 0..3 copy 16 B of compact row (tile group 0..3) into LDS slot 16*g; other
  lanes point out of bounds. Group stride K/32 (StridesMXSA << 3 instead of << 8), 8 B per epoch,
  K start 4 B per iteration; num_records shrink in lock-step.
- LR: lane reads bytes S[g][8e+b] and S[g][8e+4+b] (g = 2*waveM + pair, b = lane/16) with two
  ds_read_u8 and rebuilds the stock dword [s0, s0, s1, s1] with v_perm_b32 after the existing
  lgkmcnt(0) wait, so MFMA op_sel selectors stay unchanged.
"""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
L = open(src).read().split('\n')
out, cnt, pend = [], {}, []
in_mxsa_addr = False
i = 0
def bump(k): cnt[k] = cnt.get(k, 0) + 1
while i < len(L):
    l = L[i]; s = l.split('//')[0].strip()
    if l.startswith('/* global read addresses: addresses mxsa */'): in_mxsa_addr = True
    if l.startswith('/* global read addresses: addresses b */'): in_mxsa_addr = False
    if s == 's_lshl_b32 s[sgprStridesMXSA], s[sgprStridesMXSA], 8':
        out.append('s_lshl_b32 s[sgprStridesMXSA], s[sgprStridesMXSA], 3   // compact: group stride = K/32 bytes'); bump('span'); i += 1; continue
    if in_mxsa_addr and s == 's_mul_i32 s88, s[sgprStreamKLocalStart], 128':
        out.append('s_mul_i32 s88, s[sgprStreamKLocalStart], 4            // compact: 4 K blocks per iteration'); bump('kstart'); i += 1; continue
    if s in ('s_add_u32 s[sgprSrdMXSA], s[sgprSrdMXSA], 256', 's_sub_u32 s[sgprSrdMXSA+2], s[sgprSrdMXSA+2], 256'):
        out.append(l.replace(', 256', ', 8', 1) + ' (compact)'); bump('adv'); i += 1; continue
    if l.startswith('// Computing GR Offset for MXSA'):
        j = i + 1
        while not L[j].startswith('// Computing GR Offset for MXSB'): j += 1
        g = re.search(r'buffer_load_dwordx4 (v\d+), s\[sgprSrdMXSA', '\n'.join(L)).group(1)
        out += ['// Computing GR Offset for MXSA (compact: wave-0 lanes 0..3 -> 16 B of row group)',
                f'v_mul_u32_u24 {g}, s[sgprScaleGroupSpanMXSA], v[vgprSerial]',
                'v_cmp_gt_u32 vcc, 4, v[vgprSerial]', 'v_mov_b32 v100, 0x7ffffff0',
                f'v_cndmask_b32 {g}, v100, {g}, vcc', 's_mov_b32 s99, 0x04040000                          // compact: v_perm selector (s99 free until the epilogue)']
        bump('gr'); i = j; continue
    if s == 's_mov_b32 s73, 512' and 'scaleMXSA: scale region' in l:
        out.append('s_mov_b32 s73, 32                                  // compact: 2 groups * 16 B per wave half'); bump('lrregion'); i += 1; continue
    if s == 'v_add_u32 v12, v17, v12' and 'scaleA: lrOffset' in l:
        out += ['v_lshrrev_b32 v100, 6, v17                         // compact: (laneId*4) >> 6 = K block b',
                'v_add_u32 v12, v100, v12']; bump('lroff'); i += 1; continue
    m = re.match(r'ds_read_b32 (v1[78]), v12 offset:(0|256)$', s)
    if m:
        reg, off = m.group(1), int(m.group(2)) // 16
        t0, t1 = ('v100', 'v101') if reg == 'v17' else ('v102', 'v103')
        out += [f'ds_read_u8 {t0}, v12 offset:{off}          // compact S[g][8e+b]',
                f'ds_read_u8 {t1}, v12 offset:{off + 4}      // compact S[g][8e+4+b]']
        pend.append((reg, t0, t1)); bump('lr'); i += 1; continue
    out.append(l)
    if pend and s.startswith('s_waitcnt') and 'lgkmcnt(0)' in s:
        for reg, t0, t1 in pend:
            out.append(f'v_perm_b32 {reg}, {t1}, {t0}, s99         // compact: [s0, s0, s1, s1] (s99 = 0x04040000)')
        pend = []
    i += 1
assert not pend
assert cnt.get('span') == 1 and cnt.get('kstart') == 1 and cnt.get('gr') == 1 and cnt.get('lr', 0) >= 2, cnt
open(dst, 'w').write('\n'.join(out))
print(dst, cnt)
