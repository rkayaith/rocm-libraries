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
L = open(src).read().split('\n')
idx = lambda pred, s=0: next(i for i in range(s, len(L)) if pred(L[i]))
h = idx(lambda l: l.startswith('/* ===== s25600 DTV fast path:'))
NT = int(re.search(r'NTILES=(\d+)', L[h]).group(1))
last = idx(lambda l: l == f'/* DTV iteration {NT - 1} */' or l.startswith(f'/* DTV iteration {NT - 1} ('), h)
L[last + 1:last + 1] = ['s_load_dwordx8 s[88:95], s[sgprKernArgAddress:sgprKernArgAddress+1], 160 // lean: scaleA/B, scaleAlphaVec, bias',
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
     '/* D SRD: AddressD + (WG1*32*StrideD1J + WG0*128) * 2 */',
     's_mul_i32 s89, s[sgprWorkGroup1], 32', 's_mul_i32 s89, s89, s[sgprStrideD1J]', 's_mul_i32 s90, s[sgprWorkGroup0], 128',
     's_add_u32 s89, s89, s90', 's_lshl_b32 s89, s89, 1', 's_add_u32 s92, s[sgprAddressD], s89', 's_addc_u32 s93, s[sgprAddressD+1], 0',
     's_mov_b32 s94, BufferOOB', 's_mov_b32 s95, Srd127_96',
     '/* lane offset: ((wave%4)*32 + (lane/16)*4 + (lane%16)*StrideD1J) * 2 */',
     'v_lshrrev_b32 v86, 6, v[vgprSerial]', 'v_and_b32 v86, 3, v86', 'v_lshlrev_b32 v86, 5, v86',
     'v_and_b32 v87, 63, v[vgprSerial]', 'v_lshrrev_b32 v87, 4, v87', 'v_lshl_add_u32 v86, v87, 2, v86',
     'v_and_b32 v87, 15, v[vgprSerial]', 'v_mul_lo_u32 v87, v87, s[sgprStrideD1J]', 'v_add_u32 v86, v86, v87',
     'v_lshlrev_b32 v86, 1, v86', 's_lshl_b32 s89, s[sgprStrideD1J], 5 // 16 N columns in bytes']
S += [f'v_accvgpr_read_b32 v{20 + r}, acc{r}' for r in range(16)]
S += [f'v_pk_mul_f32 v[{20 + r}:{21 + r}], s[sgprAlpha:sgprAlpha+1], v[{20 + r}:{21 + r}] op_sel_hi:[0,1,1]' for r in range(0, 16, 2)]
S += [f'v_pk_add_f32 v[{20 + r}:{21 + r}], 0, v[{20 + r}:{21 + r}] // + bias (0.0)' for r in range(0, 16, 2)]
S += [f'v_cvt_pk_bf16_f32 v{40 + k}, v{20 + 2 * k}, v{21 + 2 * k}' for k in range(8)]
for a, so, off in blk:
    d = 40 + a // 2
    S.append(f'buffer_store_dwordx2 v[{d}:{d + 1}], v86, s[92:95], {so} offen offset:{off} nt')
S += ['s_endpgm']
L[end:end + 1] = S
open(dst, 'w').write('\n'.join(L))
print(f'{dst}: lean{" NEG" if NEG else ""}')
