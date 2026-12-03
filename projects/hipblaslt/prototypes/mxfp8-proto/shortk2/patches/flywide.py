#!/usr/bin/env python3
"""flywide.py T H1 H2 : broad FlyDSL decode / N=32 config sweep (rt.py --flyk args; labels fw0..): tile families
t{Ntile}x{16,32}x{128,256,512} (w1x1 / w1x2), stages nb (K-tile count bounded), split-K for K >= 4096, bd 2/3 for K tiles
>= 256, flags nt_sps (+ xcd). Configs FlyDSL rejects are dropped by rt.py."""
import sys
T, H1, H2 = (int(x) for x in sys.argv[1:4])
nt = 16 if T <= 16 else 32
out = []
for tm, w in ((16, 'w1x1'), (32, 'w1x2')):
    for tk in (128, 256, 512):
        kt = H1 // tk
        for sk in ((1, 2, 4) if H1 >= 4096 else (1,)):
            kts = kt // sk
            for nb in sorted({min(kts, x) for x in (4, 7, 10)}):
                if nb < 2: continue
                bds = [''] if tk == 128 else ['', '_bd3']
                for bd in bds:
                    for fl in ('_nt_sps',):
                        out.append(f'flydsl_bmm_mxfp8_mfma_t{nt}x{tm}x{tk}_{w}_nb{nb}_sk{sk}{bd}{fl}')
print(' '.join(f'--flyk fw{i}={n}' for i, n in enumerate(out)))
print(len(out), file=sys.stderr)
