#!/usr/bin/env python3
"""route512: specialized prologue for the measured launch (replaces the ~490-instruction generic prologue).

usage: patch_spro.py SRC.s DST.s     SRC: a kernel with patch_early.py applied (early DTV block at entry)

Launch assumed (as patch_early): hipBLASLt M=1152 (weights) x N=512 (tokens) x K=5120, MT64x48x256, 198 WGs,
kernarg WGM word 0x80006 (WGMXCC 8, WGM 6), GSU 1, preload entry, ArgType 0, batch 1. Everything between the
early DTV block and PRELOOP start is replaced by straight-line code that sets every register the PRELOOP,
loop and epilogues read before writing (scan: patches/live.py) to the values the generic prologue leaves there.
The values come from register dumps of the generic prologue at PRELOOP start for all 792 waves
(patches/patch_dump.py) and are closed forms of (WG0, WG1, wave, lane):
  s2/s3 tile, s4-s7 0, s8/s9 1, s12 K/256, s14/s15 18/11, s46 GSU, s51/s52/s53 LW bases 0x9000/0x8000/0x4000 +
  wave KB, s56-59 SrdA, s60-63 SrdB, s64-67 SrdMXSA, s68-71 SrdMXSB, s75 32 K, s82/s83 v_perm selectors
  (odd WG1: 0x06030401/0x03030101), v4/v6 40960, v7/v90 B GR offsets, v8/v10 B LR offsets, v12/v15 scale
  GR offsets, v13/v16 scale LR offsets (v184 from the early block). Dead A LR offsets v3/v5 and tail-loop A GR
  offsets v1/v2 are not set. Kernarg SGPRs (s16-s27, s36-s45) are the preload copies and s_loads issued at
  entry. `.set` directives in the removed range are kept.
"""
import sys
src, dst = sys.argv[1], sys.argv[2]
L = open(src).read().split('\n')
i_e = L.index('/* route512 early DTV: weight tile from the workgroup id (launch: 198 WGs, WGMXCC 8, WGM 6, 18 x 11 tiles) */')
i_d1 = L.index('/* DTV A -> v[136:151] */', i_e)
i_s = i_d1 + 7
assert L[i_s - 1].startswith('s_addc_u32 s85, s85, 0'), L[i_s - 1]
i_p = L.index('/* PRELOOP start */')
keep = [l for l in L[i_s:i_p] if l.startswith('.')]
P = ['/* route512 specialized prologue (launch-specific, see patch_spro.py) */',
     's_and_b32 s46, s57, 0xffff                         // GSU (kernel info0 low half)',
     's_mov_b32 s88, s13', 's_cmp_lt_u32 s88, 192', 's_cbranch_scc0 label_Spro_NoXcc',
     's_lshr_b32 s89, s88, 3', 's_and_b32 s90, s88, 7', 's_mul_i32 s90, s90, 24', 's_add_u32 s88, s89, s90',
     'label_Spro_NoXcc:',
     's_mul_hi_u32 s89, s88, 0xe38e38f', 's_mul_i32 s90, s89, 18', 's_sub_u32 s90, s88, s90',
     's_mul_hi_u32 s91, s89, 0x2aaaaaab', 's_mul_i32 s88, s91, 6', 's_sub_u32 s88, s89, s88',
     's_mul_i32 s88, s88, 18', 's_add_u32 s88, s88, s90                // wgSerial',
     's_cmp_ge_u32 s91, 1', 's_cselect_b32 s90, 5, 6', 's_mov_b32 s89, 0x2aaaaaab', 's_cmov_b32 s89, 0x33333334',
     's_mul_hi_u32 s2, s88, s89                          // WorkGroup0', 's_mul_i32 s89, s2, s90', 's_sub_u32 s3, s88, s89',
     's_mul_i32 s91, s91, 6', 's_add_u32 s3, s3, s91                  // WorkGroup1',
     's_mov_b32 s4, 0', 's_mov_b32 s5, 0', 's_mov_b64 s[6:7], 0', 's_mov_b32 s8, 1', 's_mov_b32 s9, 1',
     's_lshr_b32 s12, s19, 8                             // loop counter K/256',
     's_mov_b32 s14, 18', 's_mov_b32 s15, 11',
     # SrdA (s56-59), after s57 was consumed for GSU
     's_mul_i32 s56, s2, s19', 's_lshl_b32 s56, s56, 6', 's_add_u32 s56, s20, s56', 's_addc_u32 s57, s21, 0',
     's_mul_i32 s58, s19, 63', 's_add_u32 s58, s58, 256', 's_mov_b32 s59, Srd127_96',
     's_waitcnt lgkmcnt(0)                               // kernarg s_loads issued at entry (B, MXSB, MXSA hi, alpha..)',
     's_mul_i32 s88, s3, 48', 's_mul_i32 s60, s88, s19', 's_add_u32 s60, s24, s60', 's_addc_u32 s61, s25, 0',
     's_sub_u32 s88, s17, s88', 's_min_u32 s88, s88, 48', 's_sub_u32 s88, s88, 1', 's_mul_i32 s88, s88, s19',
     's_add_u32 s62, s88, 256', 's_mov_b32 s63, Srd127_96',
     's_mul_i32 s88, s2, s19', 's_lshl_b32 s88, s88, 1', 's_add_u32 s64, s22, s88', 's_addc_u32 s65, s23, 0',
     's_add_u32 s66, s19, 256', 's_mov_b32 s67, Srd127_96',
     's_mul_i32 s88, s3, 3', 's_lshr_b32 s88, s88, 1', 's_mul_i32 s88, s88, s19', 's_add_u32 s68, s26, s88', 's_addc_u32 s69, s27, 0',
     's_add_u32 s70, s19, 256', 's_cmp_eq_u32 s3, 10', 's_cmov_b32 s70, 256', 's_mov_b32 s71, Srd127_96',
     's_lshl_b32 s75, s19, 5',
     'v_readfirstlane_b32 s88, v0', 's_lshr_b32 s88, s88, 6', 's_lshl_b32 s88, s88, 10',
     's_add_u32 s53, s88, 0x4000', 's_add_u32 s52, s88, 0x8000', 's_add_u32 s51, s88, 0x9000',
     's_bitcmp1_b32 s3, 0', 's_mov_b32 s82, 0x3020100', 's_mov_b32 s83, 0x3020100', 's_cmov_b32 s82, 0x6030401', 's_cmov_b32 s83, 0x3030101',
     'v_mov_b32 v4, 0xa000', 'v_mov_b32 v6, 0xa000',
     # v7, v90: B GR offsets
     'v_lshrrev_b32 v185, 3, v0', 'v_bfe_u32 v186, v185, 1, 1', 'v_lshlrev_b32 v186, 2, v186', 'v_bfe_u32 v187, v185, 3, 1',
     'v_lshl_add_u32 v186, v187, 1, v186', 'v_and_b32 v187, 7, v0', 'v_xor_b32 v186, v187, v186', 'v_lshlrev_b32 v186, 4, v186',
     'v_mul_lo_u32 v7, s19, v185', 'v_add_u32 v7, v7, v186',
     's_brev_b32 s88, 1', 'v_mov_b32 v186, s88', 'v_cmp_le_u32 vcc, 128, v0', 'v_cndmask_b32 v186, 0, v186, vcc', 'v_add_u32 v90, v7, v186',
     # v12, v15: scale GR offsets (group span K)
     'v_lshrrev_b32 v185, 4, v0', 'v_mul_lo_u32 v185, s19, v185', 'v_and_b32 v186, 15, v0', 'v_lshl_add_u32 v12, v186, 4, v185', 'v_mov_b32 v15, v12',
     # v13, v16: scale LR offsets
     'v_and_b32 v185, 63, v0', 'v_lshlrev_b32 v185, 2, v185', 'v_add_u32 v16, 0x9000, v185',
     'v_bfe_u32 v186, v0, 6, 1', 'v_lshrrev_b32 v187, 7, v0', 'v_lshlrev_b32 v187, 8, v187', 'v_add3_u32 v13, v185, v186, v187', 'v_add_u32 v13, 0x8000, v13',
     # v8, v10: B LR offsets
     'v_and_b32 v185, 15, v0', 'v_bfe_u32 v186, v185, 1, 1', 'v_lshlrev_b32 v186, 2, v186', 'v_bfe_u32 v187, v185, 3, 1',
     'v_lshl_add_u32 v186, v187, 1, v186', 'v_bfe_u32 v187, v0, 4, 2', 'v_xor_b32 v186, v187, v186', 'v_lshlrev_b32 v185, 7, v185',
     'v_lshl_add_u32 v8, v186, 4, v185', 'v_xor_b32 v187, 4, v186', 'v_lshl_add_u32 v10, v187, 4, v185',
     'v_add_u32 v8, 0x4000, v8', 'v_add_u32 v10, 0x4000, v10',
     's_mov_b32 m0, 0x14000']
out = L[:i_s] + P + keep + L[i_p:]
open(dst, 'w').write('\n'.join(out))
print(dst, 'specialized prologue:', i_p - i_s, 'lines ->', len(P), '+', len(keep), '.set')
