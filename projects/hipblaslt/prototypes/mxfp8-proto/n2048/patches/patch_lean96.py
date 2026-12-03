#!/usr/bin/env python3
"""Lean full-tile store for develop's MT96x128x128 / MT128x96x256 StreamK kernels (n2048 asm prototype, lean-epilogue).

usage: patch_lean96.py SRC.s DST.s [il] [t128]
t128: MT128x96 (MIWaveTile [2,6], WaveGroup [4,1]): acc[8j+4i+r] = C[32w + 16i + 4*(l/16) + r][16j + l%16], i<2, j<6.
Inserted at label_GSU (the StreamK store path). When this WG owns the whole tile (StreamKLocalStart == 0 and
StreamKLocalEnd == ItersPerTile), the tile is fully in bounds, ArgType != 2, beta == 0 and there is no scaleA/scaleB,
scale-alpha vector, bias or activation, each wave reads its 48 accumulators, applies alpha (+0.0 as the stock path),
converts to BF16 and stores 12 dwordx2 per lane, then continues at label_PersistentLoopClose. Otherwise the stock
epilogue runs.
Accumulator layout (MIWaveTile [6,2], WaveGroup [1,4]): acc[4*(6j+i)+r] = C[16i + 4*(l/16) + r][Noff(w,j) + l%16],
SrdD already points at column WG1*128; Noff = 32w + 16j (default) or 16w + 64j ("il").
"""
import sys
src, dst = sys.argv[1], sys.argv[2]
il = 'il' in sys.argv[3:]
t128 = 't128' in sys.argv[3:]
x4 = 'x4' in sys.argv[3:]   # t128 only: wide-output-store, v_permlane16_swap pairs the two 16-row subtiles -> 6 dwordx4 per lane
MT0, MT1 = (128, 96) if t128 else (96, 128)
t = open(src).read()
key = '\nlabel_GSU:\n'
pos = t.index(key) + len(key)
S = 'label_LS96_Stock'
c = ['/* ===== lean full-tile store (n2048 asm prototype) ===== */',
     's_waitcnt lgkmcnt(0)',
     's_and_b32 s8, s[sgprArgType], 0xff', 's_cmp_eq_u32 s8, 2', f's_cbranch_scc1 {S}',
     's_cmp_eq_u32 s[sgprStreamKLocalStart], 0', f's_cbranch_scc0 {S}',
     's_cmp_eq_u32 s[sgprStreamKLocalEnd], s[sgprItersPerTile]', f's_cbranch_scc0 {S}',
     's_cmp_eq_u32 s[sgprBeta], 0', f's_cbranch_scc0 {S}',
     's_or_b32 s8, s76, s77'] + [f's_or_b32 s8, s8, s{r}' for r in (78, 79, 80, 81, 82, 83, 88)] + [
     's_cmp_eq_u32 s8, 0', f's_cbranch_scc0 {S}',
     f's_mul_i32 s8, s[sgprWorkGroup0], {MT0}', 's_sub_u32 s8, s[sgprSizesFree+0], s8', f's_cmp_ge_u32 s8, {MT0}', f's_cbranch_scc0 {S}',
     (f's_mul_i32 s8, s[sgprWorkGroup1], {MT1}' if t128 else 's_lshl_b32 s8, s[sgprWorkGroup1], 7'), 's_sub_u32 s8, s[sgprSizesFree+1], s8', f's_cmp_ge_u32 s8, {MT1}', f's_cbranch_scc0 {S}']
c += [f'v_accvgpr_read_b32 v{120 + k}, acc{k}' for k in range(48)]
wsh = 4 if il else 5   # wave N offset 16w or 32w (t128: wave M offset 32w)
c += ['v_and_b32 v192, 63, v[vgprSerial]',
      'v_lshrrev_b32 v193, 4, v192', 'v_lshlrev_b32 v193, 2, v193          // m in tile: 4*(l/16)',
      ] + (['v_lshrrev_b32 v193, 4, v192', 'v_and_b32 v196, 1, v193', 'v_lshrrev_b32 v193, 1, v193',
            'v_lshlrev_b32 v193, 3, v193', 'v_lshl_add_u32 v193, v196, 4, v193   // x4: m = 8*(g>>1) + 16*(g&1)'] if x4 else []) + [
      f's_mul_i32 s8, s[sgprWorkGroup0], {MT0}', 'v_add_u32 v193, s8, v193            // m',
      'v_and_b32 v194, 15, v192',
      'v_lshrrev_b32 v195, 6, v[vgprSerial]', f'v_lshlrev_b32 v195, {wsh}, v195     // wave ' + ('offset' if t128 else 'N offset')]
if t128:
    c += ['v_add_u32 v193, v193, v195                // t128: wave owns rows 32w..32w+31', 'v_mov_b32 v195, 0']
c += [
      'v_add_u32 v194, v194, v195                // n within tile (SrdD base already includes WG1*MT1*strideD)',
      'v_mul_lo_u32 v195, v194, s[sgprStridesD]', 'v_add_u32 v195, v195, v193', 'v_lshlrev_b32 v195, 1, v195   // byte offset',
      f's_mul_i32 s9, s[sgprStridesD], {128 if il else 32}            // j=1 column block offset (bytes)']
NI, NJ = (2, 6) if t128 else (6, 2)
acc = (lambda i, j: 8 * j + 4 * i) if t128 else (lambda i, j: 4 * (6 * j + i))
for j in range(NJ):
    for i in range(NI):
        k = 120 + acc(i, j)
        c += [f'v_pk_mul_f32 v[{k}:{k + 1}], s[sgprAlpha:sgprAlpha+1], v[{k}:{k + 1}] op_sel_hi:[0,1,1]',
              f'v_pk_mul_f32 v[{k + 2}:{k + 3}], s[sgprAlpha:sgprAlpha+1], v[{k + 2}:{k + 3}] op_sel_hi:[0,1,1]']
        c += [f'v_add_f32 v{k + r}, 0, v{k + r}' for r in range(4)]
        p = 168 + (acc(i, j) >> 1)
        c += [f'v_cvt_pk_bf16_f32 v{p}, v{k}, v{k + 1}', f'v_cvt_pk_bf16_f32 v{p + 1}, v{k + 2}, v{k + 3}']
if t128:
    c += ['s_lshl_b32 s9, s[sgprStridesD], 5            // 16 columns (bytes)']
if x4:
    assert t128
    for j in range(NJ):
        a = 168 + (acc(0, j) >> 1)
        assert (acc(1, j) >> 1) == (acc(0, j) >> 1) + 2
        c += [f'v_permlane16_swap_b32 v{a}, v{a + 2}', f'v_permlane16_swap_b32 v{a + 1}, v{a + 3}']
    c += ['s_nop 1']
    for j in range(NJ):
        a = 168 + (acc(0, j) >> 1)
        if j > 0:
            c += [f's_mul_i32 s8, s9, {j}']
        c += [f'buffer_store_dwordx4 v[{a}:{a + 3}], v195, s[sgprSrdD:sgprSrdD+3], {"s8" if j else "0"} offen offset:0']
for j in range(NJ if not x4 else 0):
    for i in range(NI):
        p = 168 + (acc(i, j) >> 1)
        if t128:  # j: 16-column block (soffset multiples of 16*ldd*2), i: 16-row block (imm 32*i)
            if j > 0:
                c += [f's_mul_i32 s8, s9, {j}']
            so = '0' if j == 0 else 's8'
            c += [f'buffer_store_dwordx2 v[{p}:{p + 1}], v195, s[sgprSrdD:sgprSrdD+3], {so} offen offset:{32 * i}']
        else:
            so = '0' if j == 0 else 's9'
            c += [f'buffer_store_dwordx2 v[{p}:{p + 1}], v195, s[sgprSrdD:sgprSrdD+3], {so} offen offset:{32 * i}']
c += ['s_branch label_PersistentLoopClose', f'{S}:']
t = t[:pos] + "\n".join(c) + "\n" + t[pos:]
open(dst, 'w').write(t)
print(dst, 'lean full-tile store', 'il' if il else 'contiguous')
