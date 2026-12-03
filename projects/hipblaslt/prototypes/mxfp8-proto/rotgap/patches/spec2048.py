#!/usr/bin/env python3
"""n2048b: specialized prologue (closed-form setup for the measured launch) in front of the emitted K loop.

usage: spec_prologue.py SRC.s DST.s [WGM=8]     SRC: an emit_loop.py kernel (generic prologue + emitted loop + direct store)

Replaces everything from label_Preload_Offset_Start (the preload entry this kernel always takes) to
'/* PRELOOP start */' with straight-line code that sets exactly the registers the emitted loop and the direct
store read: SrdA (s[12:15]) and s28 = K (weight register loads), SrdB (s[76:79]), s57/s58 (32K/64K token-row
offsets), SrdMXSA (s[80:83]), SrdMXSB (s[84:87]), B global-read offset v7, B LDS-read offsets v8/v10, and for the
store WorkGroup0/1 (s2/s3), N (s17), D (s[48:49]), ldd (s52). Values are closed forms of (wg id, wave, lane),
checked against the generic prologue by register dumps (dbg_regs.py) for all 792 waves.
Launch assumed (no fallback): hipBLASLt M=1152 N=2048 K=5120, MT128x96x256, 198 workgroups, kernarg WGM word
0x2008 (WGM 8, WGMXCC 8), one tile per workgroup, ArgType 0, batch 1, preload entry. Preloaded kernarg dwords:
s2..s12 = dw0..dw10 (s6 M, s7 N, s9 K, s[10:11] A, s12 MXSA lo); s13 = workgroup id.
Tile map: WGMXCC 8 remap (198 = 6 x 25 + 2 x 24), tile t -> (t % 9, t / 9), WGM 8 grouping of the 22 token tiles
(2 groups of 8, last group 6).
"""
import sys
src, dst = sys.argv[1], sys.argv[2]
opt = dict(a.split('=', 1) for a in sys.argv[3:])
G = int(opt.get('WGM', 8)); T = 22 % G or G          # WGM group size; size of the last (partial) group
magic = lambda d: (2**32 + d - 1) // d               # exact for the small numerators here
mg, mt = magic(G), magic(T)
for n in range(9 * G):
    assert (n * mg) >> 32 == n // G and (n * mt) >> 32 == n // T
L = open(src).read().split('\n')
i0 = L.index('label_Preload_Offset_Start:')
i1 = L.index('/* PRELOOP start */')
keep = [l for l in L[i0:i1] if l.startswith('.set')]
# labels of the removed generic prologue that dead code still references (never reached)
keep += [l.split('//')[0].strip() for l in L[i0 + 1:i1] if l.startswith('label_') and l.split('//')[0].strip().endswith(':')
         and not l.startswith('label_common_kernel_entry')]
P = ['label_Preload_Offset_Start:', 'label_common_kernel_entry:',
     '/* n2048b specialized prologue (launch-specific, see spec_prologue.py) */',
     's_load_dwordx4 s[24:27], s[0:1], 0x2c              // dw11 MXSA hi, dw12-13 B, dw14 MXSB lo',
     's_load_dword s31, s[0:1], 0x3c                    // dw15 MXSB hi',
     's_load_dwordx2 s[48:49], s[0:1], 0x90             // D',
     's_load_dword s52, s[0:1], 0xa0                    // ldd',
     's_mov_b32 s16, s6', 's_mov_b32 s17, s7', 's_mov_b32 s28, s9                                // K',
     's_mov_b64 s[20:21], s[10:11]                      // A', 's_mov_b32 s22, s12                                // MXSA lo',
     # WGMXCC 8: q = wg/8, r = wg%8; tile = q + 25r (r < 6) else q + 6 + 24r
     *(['s_lshr_b32 s90, s13, 3', 's_and_b32 s91, s13, 7', 's_mul_i32 s92, s91, 24', 's_add_u32 s92, s92, s90',
        's_cmp_lt_u32 s91, 6', 's_cselect_b32 s93, s91, 6', 's_add_u32 s92, s92, s93                          // tile']
       if opt.get('XCC', '8') == '8' else ['s_mov_b32 s92, s13                                // tile = wg (no XCD remap)']),
     's_mul_hi_u32 s93, s92, 0x1c71c71d                 // wg1 = tile / 9', 's_mul_i32 s94, s93, 9', 's_sub_u32 s94, s92, s94   // wg0',
     # WGM g over 22 token tiles: block = wg1/g, serial = wg0 + (wg1%g)*9, group = g (full blocks) or 22 % g
     f's_mul_hi_u32 s95, s93, {mg}                    // block = wg1 / {G}', f's_mul_i32 s96, s95, {G}', 's_sub_u32 s96, s93, s96',
     's_mul_i32 s96, s96, 9', 's_add_u32 s96, s96, s94   // serial',
     f's_cmp_lt_u32 s95, {22 // G}', f's_cbranch_scc0 label_N8_GT',
     f's_mul_hi_u32 s2, s96, {mg}', f's_mul_i32 s97, s2, {G}', 's_sub_u32 s3, s96, s97', 's_branch label_N8_GD',
     'label_N8_GT:', f's_mul_hi_u32 s2, s96, {mt}', f's_mul_i32 s97, s2, {T}', 's_sub_u32 s3, s96, s97',
     f'label_N8_GD:', f's_mul_i32 s95, s95, {G}', 's_add_u32 s3, s3, s95                          // WorkGroup1 (token tile)',
     # SrdA for the weight register loads: A + WG0*128*K
     's_mul_i32 s90, s2, s28', 's_lshl_b32 s90, s90, 7', 's_add_u32 s12, s20, s90', 's_addc_u32 s13, s21, 0',
     's_mov_b32 s14, 0x80000000', 's_mov_b32 s15, Srd127_96',
     's_lshl_b32 s57, s28, 5', 's_lshl_b32 s58, s28, 6',
     # lane terms
     'v_and_b32 v1, 63, v0', 'v_lshrrev_b32 v2, 6, v0                          // wave',
     'v_lshrrev_b32 v3, 3, v1                          // r = l / 8', 'v_and_b32 v4, 7, v1',
     'v_bfe_u32 v5, v3, 1, 1', 'v_lshl_or_b32 v5, v5, 2, 0', 'v_xor_b32 v4, v4, v5                          // colIdA',
     'v_and_b32 v5, 1, v2', 'v_lshlrev_b32 v5, 1, v5', 'v_add_u32 v5, v4, v5', 'v_and_b32 v5, 3, v5',
     'v_and_b32 v4, 4, v4', 'v_or_b32 v5, v5, v4                          // colIdB',
     'v_lshl_add_u32 v3, v2, 3, v3                     // 8w + r', 'v_mul_lo_u32 v7, v3, s28', 'v_lshl_add_u32 v7, v5, 4, v7   // B GR offset',
     'v_and_b32 v3, 15, v1                             // l16', 'v_lshrrev_b32 v4, 4, v1     // g',
     'v_lshrrev_b32 v5, 3, v3', 'v_lshl_add_u32 v4, v5, 1, v4', 'v_and_b32 v4, 3, v4',
     'v_bfe_u32 v5, v3, 1, 1', 'v_lshl_or_b32 v4, v5, 2, v4                 // col0',
     'v_lshlrev_b32 v3, 7, v3', 'v_lshl_add_u32 v8, v4, 4, v3', 'v_add_u32 v8, 0x8000, v8',
     'v_xor_b32 v4, 4, v4', 'v_lshl_add_u32 v10, v4, 4, v3', 'v_add_u32 v10, 0x8000, v10',
     's_waitcnt lgkmcnt(0)',
     's_mov_b32 s23, s24', 's_mov_b32 s24, s25', 's_mov_b32 s25, s26', 's_mov_b32 s26, s27', 's_mov_b32 s27, s31   // MXSA/B/MXSB addresses',
     # SrdB: B + WG1*96*K, records (min(96, N - 96 WG1) - 1)*K + 256
     's_mul_i32 s90, s3, 96', 's_mul_i32 s91, s90, s28', 's_add_u32 s76, s24, s91', 's_addc_u32 s77, s25, 0',
     's_sub_u32 s91, s17, s90', 's_min_u32 s91, s91, 96', 's_sub_u32 s91, s91, 1', 's_mul_i32 s91, s91, s28',
     's_add_u32 s78, s91, 256', 's_mov_b32 s79, Srd127_96',
     # SrdMXSA: MXSA + WG0*20480; SrdMXSB: MXSB + WG1*15360 (records set by the panel code)
     's_mul_i32 s90, s2, 20480', 's_add_u32 s80, s22, s90', 's_addc_u32 s81, s23, 0', 's_mov_b32 s82, 20480', 's_mov_b32 s83, Srd127_96',
     's_mul_i32 s90, s3, 15360', 's_add_u32 s84, s26, s90', 's_addc_u32 s85, s27, 0', 's_mov_b32 s86, 15360', 's_mov_b32 s87, Srd127_96',
     's_mov_b32 m0, 0x30000']
out = L[:i0] + P + keep + L[i1:]
open(dst, 'w').write('\n'.join(out))
print(dst, 'specialized prologue:', i1 - i0, 'lines ->', len(P))
