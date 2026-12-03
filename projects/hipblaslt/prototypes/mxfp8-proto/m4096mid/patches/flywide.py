#!/usr/bin/env python3
"""flywide.py N: --flyk list of FlyDSL bmm configs around the tuned tiles for M=4096 N (tokens) K=1280 (names without the
flydsl_bmm_mxfp8_mfma_ prefix; t<tokens>x<weight rows>x<K>). Configs FlyDSL rejects are dropped by rt.py."""
import sys
N = int(sys.argv[1]); out = []
if N == 512:
    tiles = [('t128x64x128', ['w1x4', 'w2x2']), ('t64x128x128', ['w1x4', 'w2x2']), ('t64x64x128', ['w1x4', 'w2x2']),
             ('t128x64x256', ['w1x4']), ('t64x128x256', ['w1x4']), ('t128x128x128', ['w1x4', 'w2x2']), ('t32x128x128', ['w1x4'])]
    nbs, bds = [4, 5, 6], ['_bd2', '_bd3', '']
else:
    tiles = [('t128x256x128', ['w1x4', 'w2x2']), ('t256x128x128', ['w1x4', 'w2x2']), ('t128x128x128', ['w1x4', 'w2x2']),
             ('t256x256x128', ['w2x2']), ('t64x256x128', ['w1x4'])]
    nbs, bds = [2, 3, 4], ['_bd1', '_bd2', '']
seen = set()
for t, ws in tiles:
    for w in ws:
        for nb in nbs:
            for bd in bds:
                for x in ('',):
                    n = f'{t}_{w}_nb{nb}_sk1{bd}{x}'
                    if n not in seen:
                        seen.add(n); out.append(n)
print(' '.join(f'--flyk w{i}={n}' for i, n in enumerate(out)))
print(len(out), file=sys.stderr)
