#!/usr/bin/env python3
"""lean-epilogue for the s25600 DTV fast path (asm prototype): BF16 straight from the accumulators
right after the last MFMA, skipping the generic post-loop/StreamK/bias/activation epilogue.

Usage: lean.py IN.s OUT.s [neg]     IN: dtv.py output
- The last DTV iteration (no refills left) loads the epilogue kernel arguments (scaleA, scaleB,
  scaleAlphaVec, bias pointers at kernarg 160, activation type at 208) into s[88:95], s98.
- Guards: those pointers null, activation none, Beta == 0, ArgType 0, batch 1, SizeI % 128 == 0,
  SizeJ % 32 == 0, this WG covers one whole tile (StreamK local start 0, end = ItersPerTile) and
  skGrid == skTiles (no further persistent work). Any mismatch falls back to label_SkipToEnd
  (generic epilogue; the loads only touch s88-s98, which it reloads/recomputes).
- Value = bf16_rne(alpha * acc + 0.0) as the stock beta=0 path (scaleAlphaVec 1.0, bias 0.0);
  each lane holds 4 consecutive M values of one N column per 16x16 block: 4 x buffer_store_dwordx2 nt.
neg: negative control, blocks (0,0) and (1,0) swapped.
"""
import re, sys

src, dst = sys.argv[1], sys.argv[2]
NEG = 'neg' in sys.argv[3:]
WIDE = 'wide' in sys.argv[3:] or 'widet' in sys.argv[3:]   # wide-output-store: tile staged in LDS, 16-byte chunks of whole 128-byte lines
SPP = 'spp' in sys.argv[3:]
HOIST = 'hoist' in sys.argv[3:]   # wide+spp: store addresses computed at the start of the last K iteration (v48-v50, s89, s92-s95)   # specialized: straight to the store (launch-specific, no argument guards)
WNT = '' if 'widet' in sys.argv[3:] else ' nt'
L = open(src).read().split('\n')
idx = lambda pred, s=0: next(i for i in range(s, len(L)) if pred(L[i]))
h = idx(lambda l: l.startswith('/* ===== s25600 DTV fast path:'))
NT = int(re.search(r'NTILES=(\d+)', L[h]).group(1))
last = idx(lambda l: l == f'/* DTV iteration {NT - 1} */' or l.startswith(f'/* DTV iteration {NT - 1} ('), h)
L[last + 1:last + 1] = [] if SPP else ['s_load_dwordx8 s[88:95], s[sgprKernArgAddress:sgprKernArgAddress+1], 160 // lean: scaleA/B, scaleAlphaVec, bias',
                        's_load_dword s98, s[sgprKernArgAddress:sgprKernArgAddress+1], 208 // lean: activation type']
end = idx(lambda l: l.startswith('s_branch label_SkipToEnd'), last)
assert L[end + 1] == 'label_DTV_Fallback:'
blk = [(0, '0', 0), (4, '0', 32), (8, 's89', 0), (12, 's89', 32)]
if NEG:
    blk = [(4, '0', 0), (0, '0', 32), (8, 's89', 0), (12, 's89', 32)]
S = ['/* lean epilogue */', 's_waitcnt lgkmcnt(0)',
     's_or_b32 s88, s88, s89', 's_or_b32 s88, s88, s90', 's_or_b32 s88, s88, s91', 's_or_b32 s88, s88, s92',
     's_or_b32 s88, s88, s93', 's_or_b32 s88, s88, s94', 's_or_b32 s88, s88, s95', 's_or_b32 s88, s88, s98',
     's_or_b32 s88, s88, s[sgprBeta]', 's_and_b32 s89, s[sgprArgType], 0xff', 's_or_b32 s88, s88, s89',
     's_and_b32 s89, s[sgprSizeI], 127', 's_or_b32 s88, s88, s89', 's_and_b32 s89, s[sgprSizeJ], 31', 's_or_b32 s88, s88, s89',
     's_or_b32 s88, s88, s[sgprStreamKLocalStart]', 's_cmp_eq_u32 s88, 0', 's_cbranch_scc0 label_SkipToEnd',
     's_cmp_eq_u32 s[sgprSizesFree+2], 1', 's_cbranch_scc0 label_SkipToEnd',
     's_cmp_eq_u32 s[sgprStreamKLocalEnd], s[sgprItersPerTile]', 's_cbranch_scc0 label_SkipToEnd',
     's_cmp_eq_u32 s[sgprskGrid], s[sgprskTiles]', 's_cbranch_scc0 label_SkipToEnd',
     '/* GUARDS END */',
     '/* D SRD: AddressD + (WG1*32*StrideD1J + WG0*128) * 2 */',
     's_mul_i32 s89, s[sgprWorkGroup1], 32', 's_mul_i32 s89, s89, s[sgprStrideD1J]', 's_mul_i32 s90, s[sgprWorkGroup0], 128',
     's_add_u32 s89, s89, s90', 's_lshl_b32 s89, s89, 1', 's_add_u32 s92, s[sgprAddressD], s89', 's_addc_u32 s93, s[sgprAddressD+1], 0',
     's_mov_b32 s94, BufferOOB', 's_mov_b32 s95, Srd127_96',
     '/* lane offset: ((wave%4)*32 + (lane/16)*4 + (lane%16)*StrideD1J) * 2 */',
     'v_lshrrev_b32 v86, 6, v[vgprSerial]', 'v_and_b32 v86, 3, v86', 'v_lshlrev_b32 v86, 5, v86',
     'v_and_b32 v87, 63, v[vgprSerial]', 'v_lshrrev_b32 v87, 4, v87', 'v_lshl_add_u32 v86, v87, 2, v86',
     'v_and_b32 v87, 15, v[vgprSerial]', 'v_mul_lo_u32 v87, v87, s[sgprStrideD1J]', 'v_add_u32 v86, v86, v87',
     'v_lshlrev_b32 v86, 1, v86', 's_lshl_b32 s89, s[sgprStrideD1J], 5 // 16 N columns in bytes']
if SPP:
    S = ['/* lean epilogue, straight to the store (spp: launch-specific) */'] + S[S.index('/* GUARDS END */') + 1:]
if HOIST:
    assert SPP and WIDE
    S = ['/* lean epilogue, straight to the store; addresses hoisted into the last K iteration */']
S += [f'v_accvgpr_read_b32 v{20 + r}, acc{r}' for r in range(16)]
S += [f'v_pk_mul_f32 v[{20 + r}:{21 + r}], s[sgprAlpha:sgprAlpha+1], v[{20 + r}:{21 + r}] op_sel_hi:[0,1,1]' for r in range(0, 16, 2)]
S += [f'v_pk_add_f32 v[{20 + r}:{21 + r}], 0, v[{20 + r}:{21 + r}] // + bias (0.0)' for r in range(0, 16, 2)]
S += [f'v_cvt_pk_bf16_f32 v{40 + k}, v{20 + 2 * k}, v{21 + 2 * k}' for k in range(8)]
if WIDE:
    CB, PT = 73728, 272   # LDS C tile (after the panels), 32 token rows x 128 M, row pitch 256 + 16 B
    H = ['/* hoisted wide-store addresses */', 's_mul_i32 s89, s[sgprWorkGroup1], 32', 's_mul_i32 s89, s89, s[sgprStrideD1J]', 's_mul_i32 s90, s[sgprWorkGroup0], 128',
         's_add_u32 s89, s89, s90', 's_lshl_b32 s89, s89, 1', 's_add_u32 s92, s[sgprAddressD], s89', 's_addc_u32 s93, s[sgprAddressD+1], 0',
         's_mov_b32 s94, BufferOOB', 's_mov_b32 s95, Srd127_96', 's_lshl_b32 s89, s[sgprStrideD1J], 5',
         'v_and_b32 v36, 15, v[vgprSerial]', 'v_bfe_u32 v37, v[vgprSerial], 4, 2', 'v_lshrrev_b32 v38, 6, v[vgprSerial]',
         f'v_mul_u32_u24 v48, {PT}, v36', 'v_lshl_add_u32 v48, v38, 6, v48', 'v_lshl_add_u32 v48, v37, 3, v48', f'v_add_u32 v48, {CB}, v48 // LDS write',
         'v_lshrrev_b32 v36, 4, v[vgprSerial]', 'v_and_b32 v37, 15, v[vgprSerial]', f'v_mul_u32_u24 v49, {PT}, v36', 'v_lshl_add_u32 v49, v37, 4, v49',
         f'v_add_u32 v49, {CB}, v49 // LDS read', 'v_mul_lo_u32 v50, v36, s[sgprStrideD1J]', 'v_lshlrev_b32 v50, 1, v50', 'v_lshl_add_u32 v50, v37, 4, v50 // global']
    if HOIST:
        L[last + 1:last + 1] = H
        end += len(H)
        S += [f'ds_write_b64 v48, v[{40 + a // 2}:{41 + a // 2}] offset:{off + (16 * PT if so != "0" else 0)}' for a, so, off in blk]
        S += ['s_waitcnt lgkmcnt(0)', 's_barrier // whole C tile in LDS', 'ds_read_b128 v[24:27], v49 offset:0', f'ds_read_b128 v[28:31], v49 offset:{16 * PT}',
              's_waitcnt lgkmcnt(0)', f'buffer_store_dwordx4 v[24:27], v50, s[92:95], 0 offen{WNT}', f'buffer_store_dwordx4 v[28:31], v50, s[92:95], s89 offen{WNT}',
              's_endpgm']
        open(dst, 'w').write('\n'.join(L[:end] + S + L[end + 1:]))
        print(f'{dst}: lean WIDE SPP HOIST')
        sys.exit(0)
    S += ['/* wide-output-store: write the wave\'s 4 16x16 blocks into the LDS tile, then 16-B chunks of whole lines */',
          'v_and_b32 v90, 15, v[vgprSerial] // n', 'v_bfe_u32 v91, v[vgprSerial], 4, 2 // lane/16', 'v_lshrrev_b32 v92, 6, v[vgprSerial] // wave',
          f'v_mul_u32_u24 v93, {PT}, v90', 'v_lshl_add_u32 v93, v92, 6, v93 // + wave*32 cols', 'v_lshl_add_u32 v93, v91, 3, v93 // + (lane/16)*4 cols',
          f'v_add_u32 v93, {CB}, v93']
    for a, so, off in blk:
        d = 40 + a // 2
        S.append(f'ds_write_b64 v93, v[{d}:{d + 1}] offset:{off + (16 * PT if so != "0" else 0)}')
    S += ['s_waitcnt lgkmcnt(0)', 's_barrier // whole C tile in LDS',
          'v_lshrrev_b32 v94, 4, v[vgprSerial] // row r (0..15)', 'v_and_b32 v95, 15, v[vgprSerial] // 16-B chunk',
          f'v_mul_u32_u24 v20, {PT}, v94', 'v_lshl_add_u32 v20, v95, 4, v20', f'v_add_u32 v20, {CB}, v20',
          'ds_read_b128 v[24:27], v20 offset:0', f'ds_read_b128 v[28:31], v20 offset:{16 * PT}',
          'v_mul_lo_u32 v21, v94, s[sgprStrideD1J]', 'v_lshlrev_b32 v21, 1, v21', 'v_lshl_add_u32 v21, v95, 4, v21',
          's_waitcnt lgkmcnt(0)',
          f'buffer_store_dwordx4 v[24:27], v21, s[92:95], 0 offen{WNT}', f'buffer_store_dwordx4 v[28:31], v21, s[92:95], s89 offen{WNT}']
else:
    for a, so, off in blk:
        d = 40 + a // 2
        S.append(f'buffer_store_dwordx2 v[{d}:{d + 1}], v86, s[92:95], {so} offen offset:{off} nt')
S += ['s_endpgm']
L[end:end + 1] = S
open(dst, 'w').write('\n'.join(L))
print(f'{dst}: lean{" NEG" if NEG else ""}{" WIDE" if WIDE else ""}{" SPP" if SPP else ""}')
