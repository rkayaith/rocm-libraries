"""sx_map.py: check the hipb_mm token-scale (MXSB, shuffled SX) layout against FlyDSL's row-major SX[T, K/32] at
hipBLASLt M=4096 N=128 K=1280. Hypothesis: byte g*K + 256*t + 64*kl + 4*rl + 2*kh + rh holds token 32g + 16rh + rl,
32-K block 8t + 4kh + kl (g: 32-token group, t: 256-K tile)."""
import os
import torch
import fixture
fixture.T, fixture.H2, fixture.H1 = 128, 4096, 1280
os.environ.update(ASMLAB_T='128', ASMLAB_H1='1280', ASMLAB_H2='4096')
fixture.setup_environment()
hip, hroles, href, _ = fixture.build('hipbmm', 'probe', 1)
fly, froles, fref, _ = fixture.build('flydsl', 'probe', 1)
H = hroles(0)['SX'].view(torch.uint8).flatten().cpu()
F = froles(0)['SX'].view(torch.uint8).reshape(128, 40).cpu()
print('shuffled SX bytes', H.numel(), 'row-major', tuple(F.shape), 'distinct values', F.unique().numel())
K = 1280
bad = 0
for g in range(4):
    for t in range(5):
        for kl in range(4):
            for rl in range(16):
                for kh in range(2):
                    for rh in range(2):
                        if H[g * K + 256 * t + 64 * kl + 4 * rl + 2 * kh + rh] != F[32 * g + 16 * rh + rl, 8 * t + 4 * kh + kl]:
                            bad += 1
print('mismatches', bad, 'of', 4 * 5 * 256)
