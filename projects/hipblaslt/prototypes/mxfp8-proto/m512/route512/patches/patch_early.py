#!/usr/bin/env python3
"""route512 H5: issue the first two DTV weight K tiles at kernel entry instead of after the generic prologue.

usage: patch_early.py SRC.s DST.s     SRC: tile48 t48-d2r3l.s (or any patch_dtv48d kernel)

The generic TensileLite prologue runs ~3200 cycles (≈490 instructions) before the PRELOOP issues the first
global load (ATT, MI350X). FlyDSL issues its first weight loads after ~1000 cycles. This patch computes the
weight tile at `label_common_kernel_entry` from the workgroup id with the exact mapping of the measured
launch (WGMXCC 8 remap of the first 192 WGs, 1D -> 18 x 11 tiles, WGM 6 grouping; kernarg word 8 = 0x80006,
198 WGs; any other launch computes a wrong weight tile and fails the check), builds the DTV SRD
(A + WG0*64*K, 64*K records) and lane offset, and issues DTV(0) -> v[120:135] and DTV(1) -> v[136:151].
The PRELOOP DTV setup and both DTV blocks are removed; everything else is unchanged. The DTV loads stay the
oldest VMEM ops (the prologue issues none), so every vmcnt count is unchanged. Registers s84-s91, v120-v151,
v184-v186 are not touched by the prologue (checked by this script). K and A come from the preloaded kernargs
(s19 = SizesSum0, s[20:21] = A after the preload copy; this kernel always takes the preload entry).
"""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
L = open(src).read().split('\n')
i_entry = L.index('label_common_kernel_entry:  /// for both preload/non-preload common code')
i_ser = next(i for i in range(i_entry, i_entry + 20) if L[i].startswith('v_mov_b32 v[vgprSerial], v0'))
i_pre = L.index('/* PRELOOP start */')
reg = re.compile(r'\bv(1[2-4][0-9]|15[01]|18[4-6])\b|v\[(1[2-5][0-9]|18[4-6])|\bs(8[4-9]|9[01])\b|s\[(8[4-9]|9[01])')
bad = [l for l in L[i_entry:i_pre] if reg.search(l.split('//')[0])]
assert not bad, bad[:5]
i_set = next(i for i in range(i_pre, len(L)) if L[i].startswith('/* DTV setup'))
i_d1 = L.index('/* DTV A -> v[136:151] */', i_set)
assert L[i_set + 13] == '/* DTV A -> v[120:135] */', L[i_set + 13]
assert L[i_d1 + 5].startswith('s_add_u32 s84, s84, 4096') and L[i_d1 + 6].startswith('s_addc_u32 s85, s85, 0')
removed = L[i_set:i_d1 + 7]
early = [
    '/* route512 early DTV: weight tile from the workgroup id (launch: 198 WGs, WGMXCC 8, WGM 6, 18 x 11 tiles) */',
    's_mov_b32 s88, s13                                 // wg',
    's_cmp_lt_u32 s88, 192                              // WGMXCC remap covers the first 192 WGs',
    's_cbranch_scc0 label_EarlyDTV_NoXcc',
    's_lshr_b32 s89, s88, 3', 's_and_b32 s90, s88, 7', 's_mul_i32 s90, s90, 24', 's_add_u32 s88, s89, s90',
    'label_EarlyDTV_NoXcc:',
    's_mul_hi_u32 s89, s88, 0xe38e38f                   // wg1 = w / 18',
    's_mul_i32 s90, s89, 18', 's_sub_u32 s90, s88, s90  // wg0 = w % 18',
    's_mul_hi_u32 s91, s89, 0x2aaaaaab                  // blockId = wg1 / 6',
    's_mul_i32 s88, s91, 6', 's_sub_u32 s88, s89, s88   // wg1 % 6',
    's_mul_i32 s88, s88, 18', 's_add_u32 s88, s88, s90  // wgSerial = wg0 + (wg1 % 6) * 18',
    's_cmp_ge_u32 s91, 1                                // blockId >= numFullBlocks (11 / 6 = 1)?',
    's_mov_b32 s89, 0x2aaaaaab                          // / 6',
    's_cmov_b32 s89, 0x33333334                         // / 5 in the last (partial) block',
    's_mul_hi_u32 s88, s88, s89                         // WorkGroup0 = wgSerial / div',
    's_mul_i32 s88, s88, s19', 's_lshl_b32 s88, s88, 6  // WG0 * 64 * K (bytes, < 2^32)',
    's_add_u32 s84, s20, s88', 's_addc_u32 s85, s21, 0  // SRD base = A + tile start',
    's_lshl_b32 s86, s19, 6                             // 64*K records', 's_mov_b32 s87, Srd127_96',
    'v_lshrrev_b32 v184, 6, v0', 's_lshl_b32 s91, s19, 4   // 16*K per wave rowgroup', 'v_mul_lo_u32 v184, s91, v184',
    'v_and_b32 v185, 63, v0', 'v_lshrrev_b32 v186, 4, v185', 'v_lshlrev_b32 v186, 8, v186', 'v_and_b32 v185, 15, v185',
    'v_lshlrev_b32 v185, 4, v185', 'v_add3_u32 v184, v184, v185, v186   // w*16K + 256*g + 16*row',
] + [l for l in removed if l.startswith(('/* DTV A', 'buffer_load_dwordx4 v[1', 's_add_u32 s84', 's_addc_u32 s85'))]
assert sum(l.startswith('buffer_load') for l in early) == 8
out = L[:i_ser + 1] + early + L[i_ser + 1:i_set] + ['/* route512: DTV setup and DTV(0), DTV(1) issued at kernel entry */'] + L[i_d1 + 7:]
open(dst, 'w').write('\n'.join(out))
print(dst, 'moved', len(removed), 'lines to entry')
