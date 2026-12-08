# Branch rebuild on MI355X GPU 5

Rebuilt the four-wave chains for M=5120 N=16384 K=2048 and M=25600 N=8192 K=6144 from branch 0dc576dd7fcbe34f99044e09748805557abd2e05. Each complete chain was measured in one paired run set. Generated rows use recovered configurations and branch default settings; per-row source hashes, immediate parents and exact diffs are in [lineage](specs/lineage.json). Investigated rebuilds were excluded by the assigned scope.

hipBLASLt M=weight rows, N=tokens, K=reduction; PyTorch Y[N,M] = X[N,K] @ W[M,K].T.

| M | N | K | Default µs (paired Δ vs FlyDSL) | Tuned µs (paired Δ vs FlyDSL) | Final µs (paired Δ vs FlyDSL) | FlyDSL µs |
|---:|---:|---:|---:|---:|---:|---:|
| 5120 | 16384 | 2048 | 164.800 (+6.346) | — | 157.678 (-0.431) | 158.247 |
| 25600 | 8192 | 6144 | 1053.192 (+70.374) | — | 1010.298 (+27.796) | 983.498 |

All 615 generator archive hashes match the pinned branch, with zero working-tree differences in the audited generator snapshot. Consumer rocm-libraries e20e1a01de21200e6f926f13deddd8243dcd2d6c and TheRock 38faae63e02b7050279a6897528409631a50b700 come from complete CI run 46930039836. All 14,841 AITER source hashes match clean 78f416704fa989cc9db3765bcdccc10f89e8afb8. Torch 2.16.0a0+rocm10.3.0a20261127, FlyDSL 0.4.0 and every consumer use the audited /opt/rocm prefix. Exact installation hashes and mapped-library checks are retained in results/.

Each new kernel passed strict FP32 checks in every distinct rotating slot, 20 bitwise repeats, 300 stress launches, wrong-scale negatives and unmapped head/tail guards. Full rotation is at least 400 MiB. Three paired orders expand to six when sacrificial spread exceeds 1 µs. Both assigned shapes use 3 s sustained windows with the last 2 s measured. Foreign GPU memory/activity, duplicate owned workloads and FlyDSL drift gates protect accepted runs. Every kernel assembled and passed the full hazard scan after separately recorded padding.

Prepared parents and mechanical ports were received in the frozen rb4 large-N handoff before any GPU validation or timing. rb5 corrected obsolete explicit overrides in the copied recipes and attempted lean, alpha and dependent rows on branch defaults before applying the validated fallback described below. rb5 independently verified their hashes and validated and timed every row on physical GPU 5 in its own container. Both bases use PostLoopStoreInNll=True. The shared branch-default lean source faulted in guarded M=5120 N=16384 K=2048 validation; both shapes therefore use the permitted PostLoopStoreInNll=0 lean fallback and port dependent patches onto it. Failure evidence is retained in results/default-lean-failure/. The lean row’s paired delta includes the required change from PostLoopStoreInNll=True to False and cannot be attributed solely to optional-field specialization. The lean step preserves optional-field specialization by regenerating the corresponding lean ProblemType on the same branch, then restoring the original beta-padding alias (sgprBetapad=45; sgprSkPartialIdx=sgprBetapad+0). Alpha specialization removes identity packed multiplies in every generated store path. Subsequent four-wave scheduling patches preserve the branch parent; immediate source hashes and diffs are retained for every step. specs/lineage.json records final timed sources; specs/source-lineage-port.json records scheduling output before hazard padding.

The hipBLASLt default remains the shipped develop-library selection; FlyDSL uses its shipped vLLM configuration. The task-owned container is stopped and shared read-only assets remain available. Eight-wave GPU6 work is outside this task.

## M=5120 N=16384 K=2048

| Kernel | Produced by | µs | Paired Δ vs previous µs |
|---|---|---:|---:|
| hipBLASLt default (`hipb_mm`) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/93c1b6fa078d6857a2f54f7b8ba097bb976a33e7/projects/hipblaslt/prototypes/mxfp8-proto/rb5/kernels/default/16384_2048_5120.disasm)) | shipped library | 164.800 | — |
| Generated control — activation-free re-emission of the four-wave MT256x256x128, PGR2, direct-to-LDS kernel ([kernel](https://github.com/rkayaith/rocm-libraries/blob/93c1b6fa078d6857a2f54f7b8ba097bb976a33e7/projects/hipblaslt/prototypes/mxfp8-proto/rb5/kernels/16384_2048_5120-regen4_dtl.s)) | generated (TensileLite) | 150.741 | -14.151 |
| Specialize the plain output epilogue — remove optional beta, bias and scalar-scale paths ([kernel](https://github.com/rkayaith/rocm-libraries/blob/93c1b6fa078d6857a2f54f7b8ba097bb976a33e7/projects/hipblaslt/prototypes/mxfp8-proto/rb5/kernels/16384_2048_5120-regen4_dtl_lean.s)) | hand-patched assembly | 158.484 | +7.655 |
| Skip identity alpha — remove packed FP32 multiplies for alpha=1 ([kernel](https://github.com/rkayaith/rocm-libraries/blob/93c1b6fa078d6857a2f54f7b8ba097bb976a33e7/projects/hipblaslt/prototypes/mxfp8-proto/rb5/kernels/16384_2048_5120-regen4_dtl_lean_alpha.s)) | hand-patched assembly | 157.678 | -0.865 |
| FlyDSL (vLLM config), [kernel](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) | AITER shipped config | 158.247 | — |

Paired Δ vs FlyDSL: default +6.346 µs; tuned —; final -0.431 µs.

Run-to-run noise: largest spread of adjacent-chain or default/tuned/final-vs-FlyDSL paired Δ is 2.471 µs; accepted orders 3; sacrificial-copy spread 0.225 µs. Maximum sampled power 1397.0 W. Window method: 3 s sustained, last 2 s measured.

## M=25600 N=8192 K=6144

| Kernel | Produced by | µs | Paired Δ vs previous µs |
|---|---|---:|---:|
| hipBLASLt default (`hipb_mm`) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/93c1b6fa078d6857a2f54f7b8ba097bb976a33e7/projects/hipblaslt/prototypes/mxfp8-proto/rb5/kernels/default/8192_6144_25600.disasm)) | shipped library | 1053.192 | — |
| Chain base: activation-free re-emission ([kernel](https://github.com/rkayaith/rocm-libraries/blob/93c1b6fa078d6857a2f54f7b8ba097bb976a33e7/projects/hipblaslt/prototypes/mxfp8-proto/rb5/kernels/8192_6144_25600-regen4_dtl.s)) | generated (TensileLite) | 1002.972 | -50.309 |
| lean-epilogue ([kernel](https://github.com/rkayaith/rocm-libraries/blob/93c1b6fa078d6857a2f54f7b8ba097bb976a33e7/projects/hipblaslt/prototypes/mxfp8-proto/rb5/kernels/8192_6144_25600-regen4_dtl_lean.s)) | hand-patched assembly | 1018.698 | +16.369 |
| epilogue-trim: alpha=1 ([kernel](https://github.com/rkayaith/rocm-libraries/blob/93c1b6fa078d6857a2f54f7b8ba097bb976a33e7/projects/hipblaslt/prototypes/mxfp8-proto/rb5/kernels/8192_6144_25600-regen4_dtl_lean_alpha.s)) | hand-patched assembly | 1016.327 | -2.404 |
| mfma-lds-interleave ([kernel](https://github.com/rkayaith/rocm-libraries/blob/93c1b6fa078d6857a2f54f7b8ba097bb976a33e7/projects/hipblaslt/prototypes/mxfp8-proto/rb5/kernels/8192_6144_25600-mfma_lds_interleave.s)) | hand-patched assembly | 1013.666 | -2.502 |
| coalesced-lds-reuse ([kernel](https://github.com/rkayaith/rocm-libraries/blob/93c1b6fa078d6857a2f54f7b8ba097bb976a33e7/projects/hipblaslt/prototypes/mxfp8-proto/rb5/kernels/8192_6144_25600-coalesced_lds_reuse.s)) | hand-patched assembly | 1019.551 | +6.129 |
| cross-tile-lds-prefetch ([kernel](https://github.com/rkayaith/rocm-libraries/blob/93c1b6fa078d6857a2f54f7b8ba097bb976a33e7/projects/hipblaslt/prototypes/mxfp8-proto/rb5/kernels/8192_6144_25600-cross_tile_lds_prefetch.s)) | hand-patched assembly | 1009.986 | -9.537 |
| k-loop-unroll4 ([kernel](https://github.com/rkayaith/rocm-libraries/blob/93c1b6fa078d6857a2f54f7b8ba097bb976a33e7/projects/hipblaslt/prototypes/mxfp8-proto/rb5/kernels/8192_6144_25600-k_loop_unroll4.s)) | hand-patched assembly | 1010.298 | -0.174 |
| FlyDSL (vLLM config), [kernel](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) | AITER shipped config | 983.498 | — |

Paired Δ vs FlyDSL: default +70.374 µs; tuned —; final +27.796 µs.

Run-to-run noise: largest spread of adjacent-chain or default/tuned/final-vs-FlyDSL paired Δ is 9.583 µs; accepted orders 6; sacrificial-copy spread 2.249 µs. Maximum sampled power 1405.0 W. Window method: 3 s sustained, last 2 s measured.

