#!/usr/bin/env python3
"""COL16_4R16 (AITER shuffle_weight(W, (16, 16))) weights for the s25600 ring kernel (asm prototype).

Usage: preshuffle.py IN.s OUT.s     IN: ring.py output (MT128x32x256, 4 waves w4x1, MIWaveTile [2,2])
Preshuffled W stores each 16-row x 128-K block as 2048 contiguous MFMA-ready bytes: 16-row group g at
g*16*K, K chunk c at c*2048, lane l's 32 operand bytes at l*16 and 1024 + l*16. Wave w owns row groups
2w, 2w+1 of the tile: per K-tile 4 blocks = 8 lane-linear dwordx4 DTL loads (voffset lane*16 + w*32*K,
soffset 0 or s56 = 16*K, imm c*2048 + {0,1024}) into the stock A LDS slots (wave*4096 + m16*2048 +
khalf*16384, +1024 for the second 16 B). A local reads become lane-linear (v3 = wave*4096 + lane*16,
v5 = v3 + 1024); ds_read immediates are unchanged. A SRD K step 256 -> 4096 B. B, scales unchanged.
"""
import re, sys

src, dst = sys.argv[1], sys.argv[2]
s = open(src).read()
s, n = re.subn(r'(/\* global read addresses: addresses a \*/.*?)(?=/\* global read addresses: addresses mxsa \*/)',
               lambda m: re.sub(r'(s_mul_i32 s\d+, s\[sgprStreamKLocalStart\], )256', r'\g<1>4096', m[0]), s, flags=re.S)
assert n == 1
L = s.split('\n')
h = next(i for i, l in enumerate(L) if l.startswith('/* ===== s25600 ring:'))
e = next(i for i, l in enumerate(L) if l.startswith('/* ===== end s25600 ring'))
# stock m0 offset -> (new m0 offset, imm); DTL imm offsets both global and LDS address
remap = {0: (0, 0), 1024: (0, 1024), 16256: (14336, 2048), 17280: (14336, 3072),
         2048: (2048, 0), 3072: (2048, 1024), 18304: (16384, 2048), 19328: (16384, 3072)}
k = 0
for i in range(h, e):
    m = re.match(r's_add_u32 m0, s90, (\d+)$', L[i])
    if m and L[i + 1].startswith('buffer_load_dwordx4 v'):
        mm = re.match(r'buffer_load_dwordx4 v[12], s\[sgprSrdA:sgprSrdA\+3\], (0|s56) offen offset:(0|128) nt lds', L[i + 1])
        assert mm, L[i + 1]
        m0, imm = remap[int(m.group(1))]
        L[i] = f's_add_u32 m0, s90, {m0} // preshuffle'
        L[i + 1] = f'buffer_load_dwordx4 v1, s[sgprSrdA:sgprSrdA+3], {mm.group(1)} offen offset:{imm} nt lds // preshuffle'
        k += 1
    if L[i].startswith('s_add_u32 s[sgprSrdA], s[sgprSrdA], 256'):
        L[i] = L[i].replace('256', '4096', 1)
assert k % 8 == 0 and k >= 8, k
L[h + 1:h + 1] = ['/* preshuffle: A GR/LR lane-linear */',
                  'v_and_b32 v92, 63, v[vgprSerial]', 'v_lshlrev_b32 v92, 4, v92 // lane*16',
                  'v_lshrrev_b32 v93, 6, v[vgprSerial] // wave', 'v_mul_lo_u32 v94, s[sgprStrideA0I], v93',
                  'v_lshlrev_b32 v94, 5, v94 // w*32*K', 'v_add_u32 v1, v92, v94 // A GR voffset',
                  'v_lshlrev_b32 v94, 12, v93', 'v_add_u32 v3, v92, v94 // A LR: wave*4096 + lane*16',
                  'v_add_u32 v5, 1024, v3']
open(dst, 'w').write('\n'.join(L))
print(f'{dst}: preshuffle, {k} A loads rewritten')
