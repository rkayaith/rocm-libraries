#!/usr/bin/env python3
"""route512: issue K tile 0's activation (B) and scale (MXSA, MXSB) global->LDS loads at kernel entry too.

usage: patch_earlyb.py SRC.s DST.s     SRC: output of patch_early.py (DTV(0), DTV(1) already at entry)

After the early DTV block: wait for the kernarg s_loads already in flight (B, MXSB, MXSA hi), recompute the
tile (WG0, WG1) with the launch map of patch_early, and issue the six PRELOOP group-0 loads in the same order
with the same LDS destinations and lane offsets as the generic prologue produces (taken from a register dump of
the generic prologue at PRELOOP start, results/dump: SrdB = X + WG1*48*K with (rows-1)*K+256 records,
SrdMXSA = SA + WG0*2*K with K+256, SrdMXSB = SB + ((3*WG1)>>1)*K with K+256 (256 for the 32-row last tile
WG1 = 10), LW bases 0x4000/0x8000/0x9000 + wave*1 KB, B lane offset row*K + 16*((l%8) ^ xor(row)) with
row = tid/8, xor = 4*bit1(row) + 2*bit3(row), the second B load +32 rows and out of range for waves 2-3,
scale lane offset 5120*(tid/16) + 16*(tid%16) (K = 5120 hard-coded), i.e. one 256-byte group row per 16 lanes, a scale group span K apart).
The group-0 loads (and their m0 setup) are removed from the PRELOOP;
SRD, LW and ring-counter updates stay. Order of all VMEM ops is unchanged, so every vmcnt is unchanged.
Temps: s88-s99 (free until PRELOOP, after the DTV SRD s84-s87), s76-s78 (prologue temps, written before
read there), v185-v187.
"""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
L = open(src).read().split('\n')
i_e = L.index('/* route512 early DTV: weight tile from the workgroup id (launch: 198 WGs, WGMXCC 8, WGM 6, 18 x 11 tiles) */')
i_d1 = L.index('/* DTV A -> v[136:151] */', i_e)
i_ins = i_d1 + 7
assert L[i_ins - 1].startswith('s_addc_u32 s85, s85, 0'), L[i_ins - 1]
i_pre = L.index('/* PRELOOP start */')
reg = re.compile(r'\bv18[5-7]\b|v\[18[5-7]|\bs(8[8-9]|9[0-9])\b|s\[(8[8-9]|9[0-9])')
bad = [l for l in L[i_ins:i_pre] if reg.search(l.split('//')[0])]
assert not bad, bad[:5]
m = L.index('/* route512: DTV setup and DTV(0), DTV(1) issued at kernel entry */')
grp = L[m + 1:m + 15]
loads = [l for l in grp if l.startswith('buffer_load')]
assert len(loads) == 6 and grp[-1].startswith('buffer_load_dwordx4 v15, s[sgprSrdMXSB'), grp
early = ['/* route512 early GR of K tile 0: B k0/k1, MXSA, MXSB (same order and LDS targets as the PRELOOP) */',
         's_waitcnt lgkmcnt(0)                       // kernargs: B s[24:25], MXSB s[26:27], MXSA s[22:23]',
         's_mov_b32 s88, s13', 's_cmp_lt_u32 s88, 192', 's_cbranch_scc0 label_EarlyB_NoXcc',
         's_lshr_b32 s89, s88, 3', 's_and_b32 s90, s88, 7', 's_mul_i32 s90, s90, 24', 's_add_u32 s88, s89, s90',
         'label_EarlyB_NoXcc:',
         's_mul_hi_u32 s89, s88, 0xe38e38f            // wg1 = w / 18', 's_mul_i32 s90, s89, 18', 's_sub_u32 s90, s88, s90   // wg0',
         's_mul_hi_u32 s91, s89, 0x2aaaaaab           // blockId', 's_mul_i32 s88, s91, 6', 's_sub_u32 s88, s89, s88',
         's_mul_i32 s88, s88, 18', 's_add_u32 s88, s88, s90   // wgSerial',
         's_cmp_ge_u32 s91, 1', 's_cselect_b32 s90, 5, 6', 's_mov_b32 s89, 0x2aaaaaab', 's_cmov_b32 s89, 0x33333334',
         's_mul_hi_u32 s92, s88, s89                  // WG0', 's_mul_i32 s89, s92, s90', 's_sub_u32 s93, s88, s89',
         's_mul_i32 s91, s91, 6', 's_add_u32 s93, s93, s91   // WG1',
         # B SRD s[96:99]
         's_mul_i32 s88, s93, 48', 's_mul_i32 s96, s88, s19', 's_add_u32 s96, s24, s96', 's_addc_u32 s97, s25, 0',
         's_sub_u32 s88, s17, s88', 's_min_u32 s88, s88, 48', 's_sub_u32 s88, s88, 1', 's_mul_i32 s88, s88, s19',
         's_add_u32 s98, s88, 256', 's_mov_b32 s99, Srd127_96',
         # MXSB SRD s[88:91]
         's_mul_i32 s88, s93, 3', 's_lshr_b32 s88, s88, 1', 's_mul_i32 s88, s88, s19', 's_add_u32 s88, s26, s88', 's_addc_u32 s89, s27, 0',
         's_add_u32 s90, s19, 256', 's_cmp_eq_u32 s93, 10                       // 32-row last token tile: one scale group',
         's_cmov_b32 s90, 256', 's_mov_b32 s91, Srd127_96',
         # MXSA SRD s[92:95]
         's_mul_i32 s94, s92, s19', 's_lshl_b32 s94, s94, 1', 's_add_u32 s92, s22, s94', 's_addc_u32 s93, s23, 0',
         's_add_u32 s94, s19, 256', 's_mov_b32 s95, Srd127_96',
         # lane offsets
         'v_lshrrev_b32 v185, 3, v0                    // row = tid / 8', 'v_bfe_u32 v186, v185, 1, 1', 'v_lshlrev_b32 v186, 2, v186',
         'v_bfe_u32 v187, v185, 3, 1', 'v_lshl_add_u32 v186, v187, 1, v186     // xor(row)', 'v_and_b32 v187, 7, v0',
         'v_xor_b32 v186, v187, v186', 'v_lshlrev_b32 v186, 4, v186', 'v_mul_lo_u32 v185, s19, v185', 'v_add_u32 v185, v185, v186   // B lane offset',
         's_brev_b32 s77, 1', 'v_cmp_le_u32 vcc, 128, v0', 'v_mov_b32 v186, s77', 'v_cndmask_b32 v186, 0, v186, vcc',
         'v_add_u32 v186, v185, v186   // + out of range for waves 2-3',
         'v_lshrrev_b32 v187, 4, v0', 'v_mul_u32_u24 v187, 4864, v187', 'v_lshl_add_u32 v187, v0, 4, v187   // scale lane offset 5120*(tid/16) + 16*(tid%16)',
         'v_readfirstlane_b32 s76, v0', 's_lshr_b32 s76, s76, 6', 's_lshl_b32 s76, s76, 10   // wave * 1 KB', 's_lshl_b32 s78, s19, 5   // 32 rows',
         's_add_u32 m0, s76, 0x4000', 's_nop 0', 'buffer_load_dwordx4 v185, s[96:99], 0 offen offset:0 lds',
         's_add_u32 m0, s76, 0x5f80', 's_nop 0', 'buffer_load_dwordx4 v185, s[96:99], 0 offen offset:128 lds',
         's_add_u32 m0, s76, 0x5000', 's_nop 0', 'buffer_load_dwordx4 v186, s[96:99], s78 offen offset:0 lds',
         's_add_u32 m0, s76, 0x6f80', 's_nop 0', 'buffer_load_dwordx4 v186, s[96:99], s78 offen offset:128 lds',
         's_add_u32 m0, s76, 0x8000', 's_nop 0', 'buffer_load_dwordx4 v187, s[92:95], 0 offen offset:0 lds',
         's_add_u32 m0, s76, 0x9000', 's_nop 0', 'buffer_load_dwordx4 v187, s[88:91], 0 offen offset:0 lds',
         's_mov_b32 m0, 0x14000']
# PRELOOP group 0: loads and their m0 setup removed (8064 = 0x1f80, 12160 = 0x2f80 above 0x4000 + w KB)
keep = [l for l in grp if not (l.startswith('buffer_load') or l.startswith(('s_add_u32 m0, s[sgprLocalWriteBaseAddrB]', 's_mov_b32 m0, s[sgprLocalWriteBaseAddrMXS')))]
out = L[:i_ins] + early + L[i_ins:m + 1] + ['// route512: K tile 0 B/MXSA/MXSB loads issued at kernel entry'] + keep + L[m + 15:]
open(dst, 'w').write('\n'.join(out))
print(dst, 'early group 0;', len(early), 'lines')
