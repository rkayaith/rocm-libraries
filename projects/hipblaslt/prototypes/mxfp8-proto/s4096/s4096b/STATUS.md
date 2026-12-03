# s4096b status (M=4096 N=32 K=1280, timing GPU 6 PCI 0000:e8:00.0, dev GPU 7)

- Container rkayaith-aiter-custom-hipblaslt-image-proto-r7-s4096b (remote round7/s4096b; mounts /prototypes = remote root). Local mirror: round8/s4096b/patches (sync with /tmp/s4sync.sh; helpers /tmp/s4x.sh dev cmd, /tmp/s4t.sh gated paired timing, /tmp/s4g.sh gated cmd).
- Harness: m32b paired.py (+ expect_fail negatives, fly_names extra FlyDSL configs on the same buffers, tstamp mode with --graph), mk.py manifest (flags w1, fly, neg, diag), launch_bridge (FlyDSL unnamed args), gate/timed/idle for GPU 6.
- Baseline (base1): round-7 final d3lfehrab 3.862 vs FlyDSL tuned 3.673.
- FlyDSL ablation (flyabl1): best t32x16x256_w1x1_nb6_sk1_bd3_nt_sps 3.570 (tuned t32x32 w1x2 3.670).
- New emitter patches/fast.py (base k/w2/d3.s = round-7 d3: generic prologue + preshuffled schedule as fallback): fast path at the preload entry. Options waves=1|2, pre, la, aw, preload, cs, sp, st, diagnostics.
- t1: kernarg-preload-loads f2p3 3.756 (r7 3.864); 1-wave 256 WGs f1p3 3.677. t6: compact scales f1p3c 3.682, token-scale preload f1p3s 3.662, both 3.667. t7: plain (non-nt) output stores f1p3csP 3.437 vs FlyDSL best 3.572 / tuned 3.668. All bitwise = production, strict/det pass, negatives fail.
- Launch-overhead diagnostics: empty kernels (t3, t4): kernarg preload costs 0.05 + ~0.006/dword us (FlyDSL+preload11 = ours). tstamp (s_memrealtime records, graph replay, ts2/ts3): bodies ours 2460 ns vs FlyDSL 2630; nt output stores add ~280 ns to the gap between kernels (1360 vs 1080-1090 ns) for both kernels.
- Next: repeated paired chain runs + ablations, validation set, remaining ideas (la/pre sweep, LDS-staged 16B stores, VGPR accumulators, ds_read/MFMA interleave, alpha shortcut), ATT/tstamp attribution, RESULTS.md, commit.
- t8–t16: lookahead/order sweeps; epilogue trim (alpha=1 guard −0.02, VGPR acc −0.007, fewer nops −0.02); LDS-staged store +0.037; weight loads without nt +0.33; activation loads nt +0.63; 14-dword preload ±0; issue order P B0 B1 B2 A3 B3 A4 B4 −0.10 (prefetch-lookahead).
- final-r1..3 (chain + leave-one-out + load-removal diagnostics, gate PASS): r7 3.861 -> c8 3.285; FlyDSL best 3.570, tuned 3.667. Final − best −0.284 (−0.286 to −0.284).
- tstamp ts6 (graph): final body 2320 ns vs FlyDSL 2630, gap 1120 vs 1080; phases kernarg 320, weight tile 0 1000, tile 0 1040, tile 4 1680, last MFMA 1840, end 2040. Diagnostics: no loads 2.372, no weights 2.706, no activations 3.084.
- RESULTS.md written. Next: commit to rkayaith/mxfp8-proto, stop container, DONE to coordinator.
