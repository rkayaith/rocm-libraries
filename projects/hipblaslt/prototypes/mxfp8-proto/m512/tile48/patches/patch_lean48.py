#!/usr/bin/env python3
"""tile48 port of close512 patch_lean44.py (lean no-split epilogue).

tile48 changes: 3 MFMA N tiles (acc0-11), N tile start WG1*48, no N%64 guard; the D SRD
num_records is N*strideD*2 bytes so the last tile's rows >= N (tile 10: rows 512-527) are dropped
by the buffer range check (batch 1, as the guard on ArgType/beta/vectors already assumes).

Original docstring (close512, f44):

usage: patch_lean44.py SRC.s DST.s
Inserted on the GSU == 1 post-loop path. When beta == 0, no bias / scale vectors / activation,
ArgType != 2 and tile-aligned sizes, each wave reads its 16 accumulators, applies alpha (+0.0 as
the stock path), converts to BF16 and stores its 16(W) x 64(T) sub-tile as 4 dwordx2 per lane
(MFMA 16x16 layout: lane l holds W rows 4*(l/16)..+3 of T column l%16 of tile jj), then ends.
Otherwise the stock epilogue runs.
"""
import sys
src, dst = sys.argv[1], sys.argv[2]
t = open(src).read()
key = 's_cbranch_scc0 label_GSU_2'
i = t.index(key); j = t.index('\n', i) + 1
S = 'label_LS_Stock'
c = ['/* ===== lean no-split store (close512 asm prototype) ===== */',
     's_and_b32 s76, s[sgprArgType], 0xff', 's_cmp_eq_u32 s76, 2', f's_cbranch_scc1 {S}',
     's_and_b32 s76, s[sgprSizesFree+0], 63', 's_cmp_eq_u32 s76, 0', f's_cbranch_scc0 {S}',
     's_cmp_eq_u32 s[sgprBeta], 0', f's_cbranch_scc0 {S}',
     's_load_dwordx8 s[20:27], s[sgprKernArgAddress:sgprKernArgAddress+1], 120 // scaleA/B, scaleAlphaVec, bias',
     's_load_dword s32, s[sgprKernArgAddress:sgprKernArgAddress+1], 168 // activation type',
     's_nop 15', 's_nop 15']
c += [f'v_accvgpr_read_b32 v{120 + k}, acc{k}' for k in range(12)]
c += ['s_waitcnt lgkmcnt(0)', 's_or_b32 s76, s20, s21'] + [f's_or_b32 s76, s76, s{r}' for r in (22, 23, 24, 25, 26, 27, 32)]
c += ['s_cmp_eq_u32 s76, 0', f's_cbranch_scc0 {S}',
      'v_and_b32 v136, 63, v[vgprSerial]', 'v_lshrrev_b32 v137, 6, v[vgprSerial]', 'v_lshlrev_b32 v137, 4, v137   // 16*w',
      'v_lshrrev_b32 v138, 4, v136', 'v_lshlrev_b32 v138, 2, v138   // 4*g', 'v_add_u32 v139, v137, v138',
      's_lshl_b32 s76, s[sgprWorkGroup0], 6', 'v_add_u32 v139, s76, v139              // m',
      'v_and_b32 v140, 15, v136', 's_mul_i32 s76, s[sgprWorkGroup1], 48', 'v_add_u32 v140, s76, v140   // n (tile48)',
      'v_mul_lo_u32 v141, v140, s[sgprStridesD]', 'v_add_u32 v141, v141, v139', 'v_lshlrev_b32 v141, 1, v141',
      's_mov_b64 s[72:73], s[sgprAddressD:sgprAddressD+1]', 's_mul_i32 s74, s[sgprSizesFree+1], s[sgprStridesD]', 's_lshl_b32 s74, s74, 1   // tile48: D bytes, rows >= N dropped', 's_mov_b32 s75, Srd127_96',
      's_lshl_b32 s77, s[sgprStridesD], 5', 's_lshl_b32 s78, s[sgprStridesD], 6']
for jj in range(3):
    k = 120 + 4 * jj
    c += [f'v_pk_mul_f32 v[{k}:{k + 1}], s[sgprAlpha:sgprAlpha+1], v[{k}:{k + 1}] op_sel_hi:[0,1,1]',
          f'v_pk_mul_f32 v[{k + 2}:{k + 3}], s[sgprAlpha:sgprAlpha+1], v[{k + 2}:{k + 3}] op_sel_hi:[0,1,1]']
    c += [f'v_add_f32 v{k + r}, 0, v{k + r}' for r in range(4)]
    c += [f'v_cvt_pk_bf16_f32 v{142 + 2 * jj}, v{k}, v{k + 1}', f'v_cvt_pk_bf16_f32 v{143 + 2 * jj}, v{k + 2}, v{k + 3}']
for jj in range(3):
    # tile48: the tile offset goes into the VGPR (not soffset) so the range check sees it
    vo = 'v141' if jj == 0 else f'v{147 + jj}'
    if jj: c += [f'v_add_u32 {vo}, {["", "s77", "s78"][jj]}, v141']
    c += [f'buffer_store_dwordx2 v[{142 + 2 * jj}:{143 + 2 * jj}], {vo}, s[72:75], 0 offen offset:0']
c += ['s_endpgm', f'{S}:']
t = t[:j] + '\n'.join(c) + '\n' + t[j:]
open(dst, 'w').write(t)
print(dst, 'lean store')
