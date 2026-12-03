#!/usr/bin/env python3
"""flymid.py SHAPE [PART]: --flyk list of FlyDSL bmm configs for the midgap shapes (names without the flydsl_bmm_mxfp8_mfma_
prefix; t<tokens>x<weight rows>x<K>). Configs FlyDSL rejects are dropped by rt.py. PART=i/n prints the i-th of n chunks."""
import sys
sh = sys.argv[1]; part = sys.argv[2] if len(sys.argv) > 2 else '0/1'
out = []
if sh == '2048_5120_1792':
    tiles = [('t128x128x128', ['w4x2', 'w2x2', 'w1x4', 'w2x4']), ('t128x128x256', ['w2x2', 'w1x4']), ('t128x256x128', ['w1x4', 'w2x2']),
             ('t256x128x128', ['w1x4', 'w2x2', 'w4x2']), ('t96x128x256', ['w1x4']), ('t128x64x128', ['w1x4']), ('t64x128x128', ['w1x4'])]
    nbs, bds, sks, xs = [2, 3, 4], ['', '_bd2'], [1], ['']
else:
    tiles = [('t64x64x128', ['w2x2', 'w1x4']), ('t64x64x256', ['w2x2', 'w1x4']), ('t128x64x128', ['w1x4', 'w2x2']),
             ('t64x32x128', ['w2x2', 'w1x2']), ('t32x64x128', ['w1x4']), ('t128x32x128', ['w1x4']), ('t128x64x256', ['w1x4'])]
    nbs, bds, sks, xs = [4, 5, 6], ['', '_bd2'], [1, 2], ['']
seen = set()
for t, ws in tiles:
    for w in ws:
        for nb in nbs:
            for sk in sks:
                for bd in bds:
                    for x in xs:
                        n = f'{t}_{w}_nb{nb}_sk{sk}{bd}{x}'
                        if n not in seen:
                            seen.add(n); out.append(n)
i, n = map(int, part.split('/'))
sel = out[i::n]
print(' '.join(f'--flyk w{out.index(x)}={x}' for x in sel))
print(len(out), len(sel), file=sys.stderr)
