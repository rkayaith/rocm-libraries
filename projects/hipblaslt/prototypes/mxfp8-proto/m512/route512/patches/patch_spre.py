#!/usr/bin/env python3
"""route512: scales preloaded once (FlyDSL scale_preload) instead of two LDS-DMA loads per wave per K tile.

usage: patch_spre.py SRC.s DST.s     SRC: r6-spp-like kernel (specialized prologue, tile48 3-stage ring)

 - Before PRELOOP start: each WG loads its whole-K MXSA panel (2 scale groups x 20 K tiles x 256 B = 10 KB) to LDS
   0..10239 and its MXSB panel to 40960..51199 (the unused A regions of ring stages 0 and 1), as 10 + 10
   dwordx4 LDS-DMA wave loads (unit u = 2 K tiles; wave w issues u = w, w+4, w+8 < 10). Panel layout
   [K tile][group][256 B] equals one stage's scale layout with a 512-byte tile stride. SRDs cover 2 groups x K
   (MXSB: one group for the 32-row last token tile WG1 = 10). The PRELOOP's first vmcnt(0) covers these loads.
 - The scale LR offsets start in the panels (v13 - 0x8000, v16 - 0x9000 + 40960) and advance 512 per K tile
   (the ring rotation `v_add_u32 v13/v16, s89, ...` becomes +0x200).
 - Every per-tile MXSA/MXSB LDS-DMA load after PRELOOP start is removed and every vmcnt is recounted with
   patches/vmsim.py (dynamic simulation of the PRELOOP/loop/NGLL/NLL paths for loop counts 15..24; minimum
   over instances; requirements on the kept ops unchanged).
"""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
from vmsim import recount
src, dst = sys.argv[1], sys.argv[2]
L = open(src).read().split('\n')
ip = L.index('/* PRELOOP start */')
pre = ['/* route512: whole-K scale panels to LDS (MXSA @0, MXSB @40960), loaded once */',
       's_mov_b64 s[92:93], s[64:65]', 's_lshl_b32 s94, s19, 1', 's_mov_b32 s95, Srd127_96',
       's_mov_b64 s[96:97], s[68:69]', 's_lshl_b32 s98, s19, 1', 's_cmp_eq_u32 s3, 10', 's_cmov_b32 s98, s19', 's_mov_b32 s99, Srd127_96',
       'v_bfe_u32 v185, v0, 4, 1', 'v_mul_lo_u32 v185, s19, v185      // group * K', 'v_bfe_u32 v186, v0, 5, 1',
       'v_lshl_add_u32 v185, v186, 8, v185  // + K tile (of 2) * 256', 'v_and_b32 v186, 15, v0', 'v_lshl_add_u32 v185, v186, 4, v185',
       'v_readfirstlane_b32 s88, v0', 's_lshr_b32 s88, s88, 6']
for k in range(3):
    pre += [f's_add_u32 s89, s88, {4 * k}', 's_cmp_lt_u32 s89, 10', f's_cbranch_scc0 label_R512_PreSkip{k}',
            's_lshl_b32 s90, s89, 9', 's_lshl_b32 s91, s89, 10',
            's_mov_b32 m0, s91', 's_nop 0', 'buffer_load_dwordx4 v185, s[92:95], s90 offen offset:0 lds',
            's_add_u32 m0, s91, 40960', 's_nop 0', 'buffer_load_dwordx4 v185, s[96:99], s90 offen offset:0 lds',
            f'label_R512_PreSkip{k}:']
pre += ['s_mov_b32 m0, 0x14000', 'v_add_u32 v13, 0xffff8000, v13      // MXSA LR -> panel', 'v_add_u32 v16, 0x1000, v16          // MXSB LR -> panel (0x9000 -> 40960)']
L = L[:ip] + pre + L[ip:]
ip = L.index('/* PRELOOP start */')
rot = 0
for i in range(ip, len(L)):
    c = L[i].split('//')[0].strip()
    if c in ('v_add_u32 v13, s89, v13', 'v_add_u32 v16, s89, v16'):
        L[i] = c.replace('s89', '0x200') + '   // route512: scale panel, next K tile'; rot += 1
rem = {i for i in range(ip, len(L)) if L[i].startswith(('buffer_load_dwordx4 v12, s[sgprSrdMXSA', 'buffer_load_dwordx4 v15, s[sgprSrdMXSB'))}
W = {}
for n in range(15, 25):
    for i, (old, new, k) in recount(L, rem, n).items():
        o, nn = W.get(i, (old, new)); assert o == old; W[i] = (old, min(nn, new))
import re
for i, (old, new) in W.items():
    L[i] = re.sub(r'vmcnt\(\d+\)', f'vmcnt({new})', L[i], count=1) + ('' if old == new else f'   // route512: was vmcnt({old})')
out = [l for i, l in enumerate(L) if i not in rem]
open(dst, 'w').write('\n'.join(out))
from collections import Counter
print(dst, 'removed', len(rem), 'scale loads; rotations', rot, '; waits', sorted(Counter(W.values()).items()))
