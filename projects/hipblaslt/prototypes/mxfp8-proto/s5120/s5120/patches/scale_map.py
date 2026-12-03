"""scale_map.py: derive the expanded weight-scale (MXSA, BLK32_UE8M0_32_8_EXT) byte -> compact 32x32 block mapping
from the probe data (hipBLASLt M=4096 N=32 K=1280)."""
import os
import torch
import fixture
fixture.T, fixture.H2, fixture.H1 = 32, 4096, 1280
os.environ.update(ASMLAB_T='32', ASMLAB_H1='1280', ASMLAB_H2='4096')
fixture.setup_environment()
hip, hroles, href, _ = fixture.build('hipbmm', 'probe', 1)
fly, froles, fref, _ = fixture.build('flydsl', 'probe', 1)
E = hroles(0)['SW'].view(torch.uint8).flatten().cpu()
C = froles(0)['SW'].view(torch.uint8).reshape(4096 // 32, 1280 // 32).cpu()
print('expanded bytes', E.numel(), 'compact', tuple(C.shape))
span = 1280
Et = E.view(128, 5, 256)                       # group, K tile, byte
Ct = C.view(128, 5, 8)                         # group, K tile, 32-K block
mapping = []
for i in range(256):
    cand = [j for j in range(8) if torch.equal(Et[:, :, i], Ct[:, :, j])]
    mapping.append(cand)
assert all(len(c) == 1 for c in mapping), [c for c in mapping if len(c) != 1][:5]
kb = [c[0] for c in mapping]
for l in range(0, 64, 1):
    if l % 16 in (0, 1, 15):
        print('lane', l, 'bytes 0..3 -> K block', kb[4 * l:4 * l + 4])
ok = all(kb[4 * l + j] == kb[4 * (l // 16 * 16) + j] for l in range(64) for j in range(4))
print('depends only on lane/16:', ok)
print('lane-group table (byte j -> block):', [kb[4 * 16 * g:4 * 16 * g + 4] for g in range(4)])
