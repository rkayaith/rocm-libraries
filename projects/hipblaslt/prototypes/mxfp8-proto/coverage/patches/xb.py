#!/usr/bin/env python3
"""xb.py M N [TILE]: gen64 (TILE 64) / gen128 (TILE 128) TMAP=xb block (XA weight tiles x XB token tiles per XCD) minimizing XA + XB, or 'lin' if none fits."""
import sys
M, N = int(sys.argv[1]), int(sys.argv[2]); TL = int(sys.argv[3]) if len(sys.argv) > 3 else 64; MTL, NTL = M // TL, N // TL; best = None
for mg in (1, 2, 4, 8):
    ng = 8 // mg
    if MTL % mg or NTL % ng: continue
    a, b = MTL // mg, NTL // ng
    if b & (b - 1): continue
    if best is None or a + b < best[0] + best[1]: best = (a, b)
print(f'TMAP=xb XA={best[0]} XB={best[1]}' if best else 'TMAP=lin')
