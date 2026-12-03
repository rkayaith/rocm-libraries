#!/usr/bin/env python3
"""route512: full-line D stores through LDS (FlyDSL's LDS-staged epilogue) on the tile48 lean store.

usage: patch_wide48.py SRC.s DST.s     SRC: a kernel with tile48 patch_lean48 applied

The lean store writes each wave's 16(W) x 48(T) sub-tile as 3 dwordx2 per lane: every 128-byte line of D
(64 weight rows of one token) gets four 32-byte pieces from four waves, and the wave end (s_endpgm) waits
~850 cycles for the store acknowledgements (FlyDSL ~260). Here the 4 waves stage the BF16 tile in LDS
(row = token, 64 BF16 = 128 B, pitch 144 B) and then store whole 16-byte chunks of whole lines: chunk c = tid
(and tid + 256 for tid < 128), token c / 8, part c % 8: 384 chunks = 48 tokens x 128 B, 1.5 dwordx4 per lane.
Rows >= N (last tile) are dropped by the D SRD range check as before. LDS bytes 0..6911 are reused after a
barrier (all waves are past their last LDS read and every global->LDS load has landed: NLL waits vmcnt(0)).
"""
import sys
src, dst = sys.argv[1], sys.argv[2]
L = open(src).read().split('\n')
i0 = L.index('/* ===== lean no-split store (close512 asm prototype) ===== */')
s = next(i for i in range(i0, i0 + 200) if L[i].startswith('buffer_store_dwordx2 v[142:143], v141'))
e = next(i for i in range(s, s + 20) if L[i] == 's_endpgm')
assert L[e + 1] == 'label_LS_Stock:', L[e + 1]
P = 144
c = ['/* route512: LDS-staged full-line store */',
     's_barrier                                   // every wave is past its last LDS read',
     'v_and_b32 v150, 15, v136                     // token within MFMA tile (l % 16)',
     f'v_mul_u32_u24 v150, {P}, v150',
     'v_lshlrev_b32 v151, 1, v137                  // 2 * (16*w)',
     'v_lshlrev_b32 v152, 1, v138                  // 2 * (4*g)',
     'v_add3_u32 v150, v150, v151, v152            // LDS byte address of (token l%16, row 16w+4g)']
for jj in range(3):
    c += [f'ds_write_b64 v150, v[{142 + 2 * jj}:{143 + 2 * jj}] offset:{16 * P * jj}']
c += ['v_lshrrev_b32 v153, 3, v[vgprSerial]          // token j = c / 8',
      'v_and_b32 v154, 7, v[vgprSerial]             // part = c % 8',
      f'v_mul_u32_u24 v155, {P}, v153', 'v_lshlrev_b32 v156, 4, v154', 'v_add_u32 v155, v155, v156   // LDS chunk address',
      's_mul_i32 s76, s[sgprWorkGroup1], 48', 'v_add_u32 v157, s76, v153              // token n',
      'v_mul_lo_u32 v157, v157, s[sgprStridesD]', 's_lshl_b32 s76, s[sgprWorkGroup0], 6', 'v_add_u32 v157, s76, v157',
      'v_lshlrev_b32 v157, 1, v157', 'v_add_u32 v157, v157, v156                 // D byte offset of the chunk',
      's_lshl_b32 s77, s[sgprStridesD], 6           // 32 tokens * 2 B * strideD (chunk c + 256)',
      'v_add_u32 v158, s77, v157',
      's_waitcnt lgkmcnt(0)', 's_barrier',
      'ds_read_b128 v[160:163], v155',
      f'ds_read_b128 v[164:167], v155 offset:{32 * P}    // chunk c + 256 (token + 32)',
      's_waitcnt lgkmcnt(1)',
      'buffer_store_dwordx4 v[160:163], v157, s[72:75], 0 offen offset:0',
      's_waitcnt lgkmcnt(0)',
      'v_cmp_gt_u32 vcc, 128, v[vgprSerial]', 's_and_saveexec_b64 s[76:77], vcc',
      'buffer_store_dwordx4 v[164:167], v158, s[72:75], 0 offen offset:0',
      's_mov_b64 exec, -1']
out = L[:s] + c + L[e:]
t = '\n'.join(out)
import re
m = re.search(r'\.amdhsa_next_free_vgpr (\d+) ', t)
open(dst, 'w').write(t)
print(dst, 'wide store; next_free_vgpr', m.group(1))
