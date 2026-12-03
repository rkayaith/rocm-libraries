# shortk status (M=5120 N=32 K=2048, M=5120 N=4 K=2048, M=8192 N=4 K=1280; timing GPU 6 PCI 0000:e8:00.0)

DONE. All three former ties are wins under full rotation (three paired runs, three orders, FlyDSL best from a sweep in every run; [RESULTS.md](RESULTS.md)):

- M=5120 N=32 K=2048: 4.523 vs FlyDSL best 4.639 (−0.114, −0.117 to −0.114); chain: retime48 final (all hazscan rules) 4.614 → `activation-lookahead` (lb=6) −0.073 → `cross-tile-lds-prefetch` (lrp=1) −0.018. Bitwise equal to production.
- M=5120 N=4 K=2048: 3.725 vs 3.866 (−0.144, −0.148 to −0.133); chain: coverage sk8 3.840 → `AIHPBLAS-5999-compact-scales` −0.086 → `register-epilogue` −0.030.
- M=8192 N=4 K=1280: 3.544 vs 3.662 (−0.118, −0.137 to −0.061); same steps (−0.100, −0.004). Per-instance timing bands (3.50 vs 3.60, stable within a run) at this shape only; all nine final instances 3.523–3.614, each beats the FlyDSL best.
- Tried and rejected (Δ in RESULTS.md): 20-row all-CU tile, asymmetric 6+2 split with data-flag exchange, K-order rotation, weight lookahead, loader waves, issue orders, cache policies, gen7 persistent decode, gen3 grids, xpos, XCD grouping off. Attribution: N=4 finals within 0.13 / 0.04 µs of the weights-only stream; N=32 weights 3.74 + activations 0.60 + compute 0.19 µs, thread trace 32% of wave time stalled issuing LDS-DMA loads.
- Container rkayaith-aiter-custom-hipblaslt-image-proto-r7-shortk stopped (docker: finished 2026-12-03T16:20:06Z, Running=false, OOMKilled=false); GPU 6 afterwards 0% busy, 297,766,912 B VRAM (baseline).
- Commit [`c682042dd0f`](https://github.com/rkayaith/rocm-libraries/commit/c682042dd0f) "mxfp8-proto: shortk" pushed on rkayaith/mxfp8-proto.

Working notes:

- Container rkayaith-aiter-custom-hipblaslt-image-proto-r7-shortk (remote round7/shortk, started 2026-12-03 ~15:15Z). results/cap -> /prototypes/round7/retime48/results/cap. Local mirror round8/shortk (sync.sh push / pull).
- Helpers (local /tmp, recreate if lost): /tmp/sk_c.sh MODE TAG SHAPE args (docker exec in.sh; modes check6/neg6 = GPU 6 for unvalidated kernels; RT_STRESS env), /tmp/sk_t.sh TAG SHAPE SAC ORDER args = host-side patches/tm.py (gated paired timing, sacL/sacR flank prod, FlyDSL drift gate 2%).
- Rule learned: unvalidated kernels only on GPU 6 (one trap on GPU 7 at 15:29Z, NOTE sent).
- Base kernels (retime48 = coverage finals): kernels/base/f2_m5120.s (N=32), m5120_n4_r8.s, m8192_n4_r8.s (sk8).
- N=4: gen3 csa=1 (compact scales panel, ds_read_u8) -> kernels/n4/c5.s (M=5120, xpos=2, grid 640) 3.74-3.76 vs FlyDSL best 3.87-3.89; c8.s (M=8192, xpos=1, grid 1024) 3.55-3.56 vs 3.66. xpos sweep done (2 / 1 best). gen7 persistent +0.33, gen3 R=5/R=4 grids worse.
- N=32: fast.py (s5120 emitter) + lb=6 (activation-lookahead) kernels/n32s/p2l4b6.s 4.54 vs FlyDSL best 4.64, bitwise = production. b7 / b6pre same. Sweeps: la>4 worse, pre 2 best, ord interleavings +0.1, wpol/bpol sc0/sc1 +-0, bpol nt +1.65.
- N=32 tried: b20 (20-row all-CU tile) +0.05; asymmetric split xmode=c/p + stitch.py (data-flag exchange) +0.00..+0.07, no-exchange diag -0.15, consumer-only 4.04, producer-only 3.60; krot (K-order rotation) +0.15. Diags: empty 1.88, no loads 3.02, loads only (nomf) 4.42, nomf weights-only 3.75, nomf acts-only 2.42, U4/5/6 g160 3.60/3.81/4.01, U4/5 g256 3.95/4.19.
- Validation done (GPU 6): p2l4b6, c5, c8 strict + 20x det + 300 stress 0 mismatches + neg-scale fails (results/v1-*.json).
- PROGRESS sent ~16:50Z. Next: more N=4 steps (register epilogue, alpha guard), N=32 attribution, then 3 final paired runs per shape with FlyDSL sweep, RESULTS.md, commit, stop container.
