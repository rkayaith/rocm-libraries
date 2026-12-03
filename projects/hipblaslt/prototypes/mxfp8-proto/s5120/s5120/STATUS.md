# s5120 status (M=5120 N=32 K=2048, timing GPU 6 PCI 0000:e8:00.0, dev GPU 7)

- Container rkayaith-aiter-custom-hipblaslt-image-proto-r7-s5120 (remote round7/s5120; mounts /prototypes = remote root). Local mirror: round8/s5120/patches (sync /tmp/s5sync.sh; helpers /tmp/s5x.sh dev cmd, /tmp/s5t.sh gated paired timing, /tmp/s5g.sh gated cmd).
- Captures (GPU 7): prod (MT64x64x256, grid 64), flydsl (tuned t32x32x512_w1x2_nb5_sk1_bd2_nt), sweep kernels t512n0p1/t512n0p2/t256n0p2/t512n4p2/t256n4p2, 2-wave w2n0/w2n4 (private Equality libraries via mkcap.sh).
- Baseline: prod 11.97, FlyDSL tuned 4.64; FlyDSL sweep of 27 configs: best _sps / _xcd / _xcd_sps / _nb4_sps 4.60-4.62. tuned-kernels: MT32x32x512 PGR2 NTA4 1-wave 7.55; w2n4 8.23.
- fast.py ported from s4096b (size-parametric, compact LDS layout, 8 weight buffers v128-255, strict trap fallback) + options lgp/lrp/lb/preload=12/stamp and diagnostics (brot, xpf, bvg, units/grid, xchg, help).
- Findings: deeper prefetch hurts at this shape; 1-wave +0.33; activations delay tile-0 data 0.68 -> 1.4 us; all-CU diagnostic -0.43 but split exchange +1.37; L2 prefetch helpers +0.09..0.21.
- Final c8_fin (pre=2 la=4 cs sp plain-store epilogue-trim lgp): 4.546 vs FlyDSL best per run 4.602-4.617 (-0.063, -0.072..-0.056), tuned -0.100 (final-r4..r6, gate PASS). Validation chk2 PASS, negatives fail, bitwise = production.
- RESULTS.md written; commit "mxfp8-proto: s5120" pushed (see below); DONE to coordinator.
