# Stage 4 w1x2 ports on MI355X

The three chains start from the exact combined-branch generated FlyDSL vLLM tiles. The current old-chain final is timed in the same paired sets as a reference only. All three shapes use hipBLASLt M=weight/output rows, N=tokens and K=reduction; PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T.

Physical GPU 7 on smci355-ccs-aus-n15-17.cs-aus.dcgpu is MI355X/gfx950 with 256 CUs and a 1400 W power cap. The task-owned container uses the shared immutable image and the complete read-only ROCm 10.3.0.dev0 prefix at /opt/rocm, CI run 46930039836, TheRock 38faae63e02b7050279a6897528409631a50b700. Torch is 2.16.0a0+rocm10.3.0a20261127, AITER is clean 78f416704fa989cc9db3765bcdccc10f89e8afb8 and FlyDSL is 0.4.0. Every installed native file/symlink and all pinned AITER files passed hash verification.

The generator is ROCm/rocm-libraries users/liu-yiqian/subtile-lsu-odd-wavetile at 0dc576dd7fc. The generated base files are byte-identical to mi355gen D, with no generator change. specs/generation-origin.json records their config, resource counts, source SHA256 and prior strict probe. Every new optimization row has its adjacent parent SHA256, source SHA256, full diff and hazard audit in specs/port-provenance.json. Generated and hand-patched rows are labelled separately.

Validation and timing follow chainset: strict FP32 on every rotated slot, 20 deterministic repetitions, 300 stress launches, head/tail guards on X/SX/W/SW and wrong-scale negative controls. X/SX/W/SW rotate independently across at least 400 MiB for every timed variant, including the plain vLLM-config FlyDSL call. Three distinct rotated orders protect both sides of the production row with sacrificial copies; results are accepted only with zero foreign VRAM/activity growth and FlyDSL drift at most 2%. Sampled power determines standard windows or 3 s sustained windows measured over their last 2 s. Each row delta is the median of paired within-run differences, preserving unrounded values in results.json.

## M=4096 N=32 K=1280

The generated tuned row is MT32x32x256, MIWaveTile [1,2], MIWaveGroup [2,1], two waves. Exact selected FlyDSL vLLM kernel: `flydsl_bmm_mxfp8_mfma_t32x32x256_w1x2_nb6_sk1_bd3_nt_sps`.

| Kernel | Produced by | µs | Paired Δ vs previous row µs |
|---|---|---:|---:|
| [hipBLASLt default (`hipb_mm`)](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/default-32_1280_4096.disasm) | shipped library | 8.569 | — |
| [tuned-kernels: generated FlyDSL vLLM tile MT32x32x256, w1x2](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/generated/m4096n32k1280/kernel.s) | generated (TensileLite) | 5.964 | -2.604 |
| [preshuffle-to-registers + lds-ring](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m4096/dtv.s) | hand-patched assembly | 5.534 | -0.445 |
| [lean-epilogue](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m4096/lean.s) | hand-patched assembly | 5.106 | -0.423 |
| [specialized-prologue](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m4096/special.s) | hand-patched assembly | 4.041 | -1.067 |
| [lds-read-prefetch](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m4096/lr.s) | hand-patched assembly | 4.015 | -0.027 |
| [prologue-trim](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m4096/trim.s) | hand-patched assembly | 3.789 | -0.215 |
| [preload-entry specialization](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m4096/preload.s) | hand-patched assembly | 3.808 | +0.013 |
| [kernarg-preload-loads](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m4096/kernarg.s) | hand-patched assembly | 3.599 | -0.209 |
| [AIHPBLAS-5999-compact-scales](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m4096/compact.s) | hand-patched assembly | 3.576 | -0.023 |
| [scale-preload](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m4096/scales.s) | hand-patched assembly | 3.546 | -0.028 |
| [output-store-hint](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m4096/stores.s) | hand-patched assembly | 3.475 | -0.072 |
| [epilogue-trim](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m4096/epilogue.s) | hand-patched assembly | 3.414 | -0.061 |
| [entry-fill](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m4096/entry.s) | hand-patched assembly | 3.645 | +0.231 |
| [cross-tile-lds-prefetch](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m4096/prefetch.s) | hand-patched assembly | 3.484 | -0.159 |
| [activation-lookahead](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m4096/activation.s) | hand-patched assembly | 3.456 | -0.029 |
| [entry-fill re-tune](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m4096/retune.s) | hand-patched assembly | 3.471 | +0.015 |
| [all-cu-tile](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m4096/allcu.s) | hand-patched assembly | 3.102 | -0.368 |
| [FlyDSL (vLLM config)](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) | AITER shipped config | 3.491 | — |

Reference only: [current old-chain final](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/reference/m4096-old-final.s) 3.097 µs; paired Δ vs FlyDSL -0.394 µs. New final minus old final: +0.006 µs. This reference is excluded from the chain and its adjacent-row deltas.

Paired Δ vs FlyDSL: default +5.080 µs; tuned +2.474 µs; final -0.389 µs.

The required current-chain order retains measured positive steps outside their paired-delta spread: preload-entry specialization (+0.013 µs), entry-fill (+0.231 µs), entry-fill re-tune (+0.015 µs). Their costs remain visible in the adjacent-row deltas; later panel loads and entry schedules use these changes.

Run-to-run noise: largest spread of paired Δ values 0.024 µs; final-vs-FlyDSL paired Δ spread 0.008 µs; sacrificial-copy spread 0.002 µs; accepted orders 3. Sampled maximum power 647.0 W; method standard windows.

## M=8192 N=32 K=1280

The generated tuned row is MT32x32x256, MIWaveTile [1,2], MIWaveGroup [2,1], two waves. Exact selected FlyDSL vLLM kernel: `flydsl_bmm_mxfp8_mfma_t32x32x256_w1x2_nb6_sk1_bd3_nt_sps`.

| Kernel | Produced by | µs | Paired Δ vs previous row µs |
|---|---|---:|---:|
| [hipBLASLt default (`hipb_mm`)](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/default-32_1280_8192.disasm) | shipped library | 8.642 | — |
| [tuned-kernels: generated FlyDSL vLLM tile MT32x32x256, w1x2](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/generated/m8192n32k1280/kernel.s) | generated (TensileLite) | 6.162 | -2.481 |
| [preshuffle-to-registers + lds-ring](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m8192/dtv.s) | hand-patched assembly | 6.064 | -0.105 |
| [lean-epilogue](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m8192/lean.s) | hand-patched assembly | 5.632 | -0.407 |
| [specialized-prologue](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m8192/special.s) | hand-patched assembly | 4.720 | -0.918 |
| [lds-read-prefetch](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m8192/lr.s) | hand-patched assembly | 4.693 | -0.027 |
| [prologue-trim](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m8192/trim.s) | hand-patched assembly | 4.386 | -0.301 |
| [preload-entry specialization](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m8192/preload.s) | hand-patched assembly | 4.414 | +0.028 |
| [kernarg-preload-loads](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m8192/kernarg.s) | hand-patched assembly | 4.274 | -0.154 |
| [AIHPBLAS-5999-compact-scales](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m8192/compact.s) | hand-patched assembly | 4.189 | -0.077 |
| [scale-preload](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m8192/scales.s) | hand-patched assembly | 4.136 | -0.050 |
| [output-store-hint](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m8192/stores.s) | hand-patched assembly | 4.133 | -0.005 |
| [epilogue-trim](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m8192/epilogue.s) | hand-patched assembly | 4.078 | -0.054 |
| [entry-fill](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m8192/entry.s) | hand-patched assembly | 4.137 | +0.054 |
| [cross-tile-lds-prefetch](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m8192/prefetch.s) | hand-patched assembly | 3.945 | -0.191 |
| [activation-lookahead](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m8192/activation.s) | hand-patched assembly | 3.939 | -0.004 |
| [entry-fill re-tune](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m8192/retune.s) | hand-patched assembly | 3.855 | -0.086 |
| [FlyDSL (vLLM config)](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) | AITER shipped config | 4.153 | — |

Reference only: [current old-chain final](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/reference/m8192-old-final.s) 3.853 µs; paired Δ vs FlyDSL -0.296 µs. New final minus old final: +0.002 µs. This reference is excluded from the chain and its adjacent-row deltas.

Paired Δ vs FlyDSL: default +4.489 µs; tuned +2.009 µs; final -0.295 µs.

The required current-chain order retains measured positive steps outside their paired-delta spread: entry-fill (+0.054 µs). Their costs remain visible in the adjacent-row deltas; later panel loads and entry schedules use these changes.

Run-to-run noise: largest spread of paired Δ values 0.136 µs; final-vs-FlyDSL paired Δ spread 0.017 µs; sacrificial-copy spread 0.002 µs; accepted orders 3. Sampled maximum power 765.0 W; method standard windows.

## M=5120 N=32 K=2048

The generated tuned row is MT32x32x512, MIWaveTile [1,2], MIWaveGroup [2,1], two waves. Exact selected FlyDSL vLLM kernel: `flydsl_bmm_mxfp8_mfma_t32x32x512_w1x2_nb5_sk1_bd2_nt`.

| Kernel | Produced by | µs | Paired Δ vs previous row µs |
|---|---|---:|---:|
| [hipBLASLt default (`hipb_mm`)](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/default-32_2048_5120.disasm) | shipped library | 11.274 | — |
| [tuned-kernels: generated FlyDSL vLLM tile MT32x32x512, w1x2](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/generated/m5120n32k2048/kernel.s) | generated (TensileLite) | 6.602 | -4.663 |
| [specialized-prologue + preshuffle-to-registers + lds-ring + lds-read-prefetch + prologue-trim + lean-epilogue](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m5120/fast.s) | hand-patched assembly | 4.963 | -1.635 |
| [kernarg-preload-loads](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m5120/kernarg.s) | hand-patched assembly | 4.723 | -0.240 |
| [AIHPBLAS-5999-compact-scales](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m5120/compact.s) | hand-patched assembly | 4.831 | +0.108 |
| [scale-preload](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m5120/scales.s) | hand-patched assembly | 4.820 | -0.011 |
| [output-store-hint](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m5120/stores.s) | hand-patched assembly | 4.744 | -0.073 |
| [epilogue-trim](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m5120/epilogue.s) | hand-patched assembly | 4.676 | -0.068 |
| [mfma-lds-interleave](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m5120/interleave.s) | hand-patched assembly | 4.566 | -0.109 |
| [prefetch-lookahead](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m5120/lookahead.s) | hand-patched assembly | 4.523 | -0.045 |
| [activation-lookahead](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m5120/activation.s) | hand-patched assembly | 4.429 | -0.091 |
| [cross-tile-lds-prefetch](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/m5120/prefetch.s) | hand-patched assembly | 4.397 | -0.034 |
| [FlyDSL (vLLM config)](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) | AITER shipped config | 4.446 | — |

Reference only: [current old-chain final](https://github.com/rkayaith/rocm-libraries/blob/7c4e53f377573ea0725c3560cfe5b31b44528cfc/projects/hipblaslt/prototypes/mxfp8-proto/s4w1x2/kernels/reference/m5120-old-final.s) 4.289 µs; paired Δ vs FlyDSL -0.158 µs. New final minus old final: +0.108 µs. This reference is excluded from the chain and its adjacent-row deltas.

Paired Δ vs FlyDSL: default +6.828 µs; tuned +2.156 µs; final -0.050 µs.

The required current-chain order retains measured positive steps outside their paired-delta spread: AIHPBLAS-5999-compact-scales (+0.108 µs). Their costs remain visible in the adjacent-row deltas; later panel loads and entry schedules use these changes.

Run-to-run noise: largest spread of paired Δ values 0.017 µs; final-vs-FlyDSL paired Δ spread 0.007 µs; sacrificial-copy spread 0.001 µs; accepted orders 3. Sampled maximum power 719.0 W; method standard windows.

## Exact generated baseline exception

The mandated generated tuned sources are preserved byte-for-byte. They have 121 scanner sites at DepthU256 and 149 at DepthU512. The shipped-default comparison maps most baseline patterns, but 36 sites across the three baseline rows have two producer/consumer/distance signatures with no exact shipped match: v_readfirstlane_b32 to v_cvt_f32_u32_e32 with one intervening wait state, and v_perm_b32 to an MFMA scale operand with zero intervening wait states. results/shipped-pattern-equivalence.json retains the exact sites and the full comparison; these are baseline-only exceptions, not a claim that their shipped equivalence was proved. Every one of the 41 optimization rows and all old-final references has zero scanner sites. The first patched row removes the inherited baseline sites as well as any sites introduced by the port.

## Port details and changes of meaning

- M=4096 N=32 K=1280 and M=8192 N=32 K=1280 retain the complete current chain order. Cross-tile LDS prefetch precedes activation lookahead, entry-fill retune follows them, and all-CU tile is the last M=4096 step. The combined branch has different generic operand/SRD allocation and no activation argument: the first generic schedule uses generated B/scale offsets; specialized schedules reserve explicit independent fast-path SRDs, cover the complete generated scale-address setup and trap fallback. The preload-entry rows use the guarded parameterized fast path with the new generated kernel body/metadata as parent. M=8192 updates the output tile wrap, guards and token strides.
- M=5120 N=32 K=2048 uses four native DepthU512 stages instead of eight DepthU256 stages. Each stage issues eight weight loads and eight activation LDS-DMA loads, computes eight MFMA instructions and advances expanded scale SRDs by 512 bytes. Its full activation LDS ring is four 36 KiB stages before both panels are compact, then four 16 KiB activation stages plus the panel region. LDS operand reads use two alternating 256-K half-stage buffers to stay within 256 VGPRs; weight register buffers still contain complete 512-K stages.
- M=5120 specialized-prologue retains the current bundled first step: preshuffled weights directly to registers, full-K activation LDS ring, lean epilogue, double-buffered LDS reads and trimmed/guarded entry. Its initial lookahead is three 512-K stages (1536 K elements), rather than the old three 256-K stages (768). Kernarg-preload-loads likewise initially loads three complete 512-K stages before the kernarg wait. These initial choices preserve the old stage count and are explicitly retuned later.
- M=5120 compact scales retain the same logical 64-byte weight-scale row and 2 KiB token-scale panel. The compact weight scale is read in two 8-byte half-stage pieces; expanded scale loading requires 32 lanes and a 512-byte SRD. Output-store-hint and alpha=1/VGPR epilogue trim keep their original meaning; the result lane mapping is unchanged.
- M=5120 MFMA/LDS interleave uses partial lgkm waits for each of the eight MFMAs, with reads/scales issued per 256-K operand half. Prefetch-lookahead changes the initial three-stage window to two complete 512-K stages (1024 K elements), matching the old final four 256-K stages, and reduces early entry loads to one complete 512-K stage, matching the old two 256-K stages. Activation-lookahead loads three 512-K stages (1536 K elements) at entry, matching the old six 256-K stages; the remaining stage issues at tile 0. Cross-tile LDS prefetch crosses native 512-K stage boundaries while also overlapping their half-stage operand reads.
- The second half of a DepthU512 preshuffle tile uses a 4096-byte scalar VMEM offset and 0–3072-byte immediates. Direct 4096–7168-byte immediates silently truncate in the assembler; disassembly exposed this during preflight and the bad versions were excluded. All reported hand-patched sources have zero remaining hazards after static scanning/fixing. The generated tuned rows are exact immutable emitted sources; their existing sites are separately recorded as unchanged generated patterns in results/exact-row-hazard-audit.json. A separate CPU reconstruction regenerated and hazard-fixed all 41 optimization sources and matched every measured source SHA256 (results/reproduction-audit.json).

## Search scope

The tuned rows use only the required generated FlyDSL vLLM tiles; no configuration sweep was performed. The current-chain lookahead retunes and M=4096 all-CU final are retained as specified. specs/search-scope.json records the per-shape tile and the MT/DepthU/PGR/LSU/wave/split-K/WGM/XCD/cache-hint configurations not searched.

## Resource completion

All required GPU work finished within the user-confirmed reservation. The task-owned container is stopped, and its exact identity, mounts, device visibility, image and state are recorded in results/final-stop-audit.json. Shared immutable assets and other task resources are preserved. Root free space remained above 50 GiB at acceptance. Failed preflight probes and the early allocation/offset defects are excluded from all reported results. The report document was not edited.
