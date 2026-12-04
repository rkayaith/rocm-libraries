# Output-store policy on the current widerow and midgap finals

Measured 2026-12-04 UTC. These are paired hand-patched assembly prototype measurements on MI350X gfx950. Only cache-policy tokens on live output D stores change. The starting inputs are the exact finals used by retime48b, including their existing hazard fixes.

## Changes recommended

| hipBLASLt descriptor shape | D policy | Current final, µs | Selected, µs [range] | Paired Δ from final, µs [range] | Paired Δ vs FlyDSL best, µs |
|---|---|---:|---:|---:|---:|
| M=1152 N=2048 K=5120 | plain → nt | 22.349 | 21.183 [21.087, 21.227] | -1.166 [-1.280, -1.106] | -4.428 |
| M=5120 N=512 K=2048 | nt → sc1 | 10.590 | 10.497 [10.489, 10.512] | -0.088 [-0.101, -0.084] | -3.225 |
| M=8192 N=512 K=1280 | nt → sc1 | 9.364 | 9.075 [8.996, 9.103] | -0.289 [-0.312, -0.276] | -3.812 |

The selection rule requires an improvement in every accepted order and a median improvement larger than the median identical-copy spread. The arithmetic, waits, load policies, geometry, partial stores, atomics, flags and fallback instructions remain byte-identical. Numerical outputs remain bitwise equal to both the current final and the captured production replay.

## Other checks and alternatives

| hipBLASLt descriptor shape | Current live D policy | plain Δ µs [range] | nt Δ µs [range] | sc1 Δ µs [range] | Median copy spread, µs | Decision |
|---|---|---:|---:|---:|---:|---|
| M=1152 N=2048 K=5120 | plain | +0.003 [-0.069, +0.017] | -1.166 [-1.280, -1.106] | -0.489 [-0.504, -0.452] | 0.051 | Use nt |
| M=1792 N=2048 K=5120 | nt | +0.686 [+0.627, +0.707] | -0.022 [-0.065, +0.021] | +0.133 [+0.093, +0.185] | 0.055 | Keep nt |
| M=1152 N=512 K=5120 | plain | +0.004 [-0.002, +0.012] | +0.010 [+0.002, +0.022] | +0.001 [-0.003, +0.030] | 0.023 | Keep plain |
| M=1792 N=512 K=5120 | nt | +0.084 [+0.083, +0.105] | -0.012 [-0.057, -0.011] | +0.027 [+0.022, +0.061] | 0.053 | Keep nt |
| M=5120 N=512 K=2048 | nt | +0.371 [+0.360, +0.376] | -0.005 [-0.007, +0.004] | -0.088 [-0.101, -0.084] | 0.009 | Use sc1 |
| M=8192 N=512 K=1280 | nt | +0.587 [+0.561, +0.628] | -0.011 [-0.015, +0.007] | -0.289 [-0.312, -0.276] | 0.017 | Use sc1 |

A same-policy duplicate can have a small nonzero Δ because separate timing positions measure copy noise. These recommendations retune the existing output-store policy; they do not add a duplicate optimization step to a chain. The old ntstores result changed D stores on the older n2048b final. The current `w1fc` input has six plain stores at source lines 2759, 2762, 2765, 2768, 2771 and 2774. The current `w5c` input branches at line 1770 directly to `label_R512_Lean`; its two live D stores at lines 2095 and 2099 are plain. The earlier stores at lines 1999 and 2003 already carry nt, but that block is bypassed on this launch. The other four assigned finals already carry nt on every live D store. [store-audit.json](results/store-audit.json) records each exact before/after line and candidate hash; [stores.py](patches/stores.py) asserts input hashes, site counts and token-only edits.

## Validation and measurement

All six shapes and all three policy variants pass strict FP32 probe checks (relative L2 < 5e-3 and every element within 2^-7|reference| + 2^-10 rms(reference)), twenty-run bitwise determinism, bitwise equality to the current final and 300-launch stress with zero mismatches. The rolled-weight-scale negative control fails for every variant. All policy variants scan clean with the existing gfx950 hazard scanner. These checks cover every rotation slot before timing and strict/determinism checks repeat within every accepted paired run.

| hipBLASLt descriptor shape | Slots | Paired orders | Observed power range, W | Observed GFX clock range, MHz | Strict rel. L2 |
|---|---:|---:|---:|---:|---:|
| M=1152 N=2048 K=5120 | 25 | 3 | 436–1018 | 1780–2201 | 1.660e-03 |
| M=1792 N=2048 K=5120 | 21 | 3 | 452–1025 | 1148–2179 | 1.660e-03 |
| M=1152 N=512 K=5120 | 48 | 3 | 357–970 | 1892–2202 | 1.656e-03 |
| M=1792 N=512 K=5120 | 35 | 3 | 378–1012 | 1851–2196 | 1.657e-03 |
| M=5120 N=512 K=2048 | 36 | 3 | 441–1008 | 1607–2200 | 1.658e-03 |
| M=8192 N=512 K=1280 | 37 | 3 | 484–1015 | 1599–2189 | 1.659e-03 |

Every Δ compares variants on the same physical GPU 5, same X/SX and W/SW buffers, and identical slot order. Full rotation uses separate activations and scales in each slot, matching retime48b slot counts and exceeding 256 MiB. FlyDSL reads the same activation and preshuffled weight buffers, with the same logical scales in its required format. Each accepted invocation runs a forward/reverse pair of orders; production is flanked by sacrificial copies in both directions. Three independent comparator orders are used, extending to six if identical sacrificial-copy spread exceeds 1 µs. All variants use three-second sustained replay, and each window reports its final two seconds; graph/event timing is unchanged from retime48b. Values are medians of accepted paired medians, ranges are min–max across pairs, and Δ ranges come from within-pair differences. [summary.json](results/summary.json) also records fresh run-to-run standard deviations and all gates.

The relaxed gate requires zero foreign VRAM and no foreign GFX-time growth during each run, plus baseline VRAM and GFX 0% before/after. Every accepted pair passes; tuned FlyDSL drift is at most 2% against the preceding paired median for that shape. The 1000 W cap is unchanged, clocks are sampled rather than fixed, and GPU 7 is unused.

## Exact sources and reproduction

| hipBLASLt descriptor shape | Final input | Source revision | Assembly SHA-256 |
|---|---|---|---|
| M=1152 N=2048 K=5120 | `kernels/e/w1fc.s` | `72efc2640f2b61553cb3b8b28cb0002cdb8745f4` | `fec54abad15ef6daab4d41132b4d550fded78fa7e7811f6307d339df39944c3c` |
| M=1792 N=2048 K=5120 | `kernels/r2g.s` | `5d1363b848e9fb8a4336e8cdb389c57f170d5364` | `48040daa916b12dc307f93d742a342eaabcc79f20b23050e7443cb7da6e87eb6` |
| M=1152 N=512 K=5120 | `kernels/e/w5c.s` | `72efc2640f2b61553cb3b8b28cb0002cdb8745f4` | `c9fc4db09339fbd2d46298cc8cd31e2b7048c3990a5f1ec486424e87080f55ca` |
| M=1792 N=512 K=5120 | `kernels/e/h2c.s` | `72efc2640f2b61553cb3b8b28cb0002cdb8745f4` | `e3808219f861dc816cee9bb5d87acb131769d3376f7bda349503817e04019189` |
| M=5120 N=512 K=2048 | `kernels/g/ax4.s` | `72efc2640f2b61553cb3b8b28cb0002cdb8745f4` | `d5d493a17b23141b2b3e8a12395b74907010ae883ed7529fcec9659467d4cef1` |
| M=8192 N=512 K=1280 | `kernels/g/bx6.s` | `72efc2640f2b61553cb3b8b28cb0002cdb8745f4` | `55a0ecb8c20e5b1af0379d7b71fbdf95112cbdf3fa5b9685d3ab0aa1ad940954` |

Directly linked hipBLASLt develop e20e1a01de21200e6f926f13deddd8243dcd2d6c, mapped library SHA-256 5a87cb012928af4c2d2e089b860deffb256e825fd9a78004048dfe021cb80fdd, installed under /opt/rocm. All 2055 installation files and exported sources match the immutable reference manifests. AITER materialized revision label 78f416704fa989cc9db3765bcdccc10f89e8afb8, vLLM ef674770b017ce5e59f358e7472fc785aeb329c1, PyTorch 2.13.0+git733fca1, FlyDSL 0.4.0. [environment-audit.json](results/environment-audit.json) identifies materialized AITER, vLLM and benchmark trees by complete file-manifest hashes, including working-tree differences; commit labels alone do not identify these exports. The AMDGPU driver is 6.16.13; host kernel is 6.8.0-38-generic. The immutable image is df83b29343f4cb320331a20965bac6567fba98970f3f0f4e941f333ba1f27784. [final-stop.json](results/final-stop.json) records the stopped task container and idle GPU baseline.

[finals.json](specs/finals.json) gives the selected source file, SHA-256 and launch specification for each shape, including the three replacements. Reuse the round7 immutable image and asmlab inputs in a new task-owned container. Copy the six exact finals and production captures named by [manifest.json](specs/manifest.json); prepare.py checks all input hashes. Run `python3 patches/stores.py`, then the host-side `python3 patches/validate.py`. After all validation passes, run `python3 patches/bench.py --long`, followed by `python3 patches/summarize.py` and `python3 patches/report.py`. Host-side scripts verify task ownership before entering the container. Raw captures are shared immutable setup assets and are not republished here; the input and candidate assembly, diffs, validation, accepted timing JSON, activity samples and gates are preserved.
