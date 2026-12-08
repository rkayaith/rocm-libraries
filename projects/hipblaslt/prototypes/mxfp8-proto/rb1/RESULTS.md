# rb1 branch-generator main chains

Every generated parent comes from users/liu-yiqian/subtile-lsu-odd-wavetile at 0dc576dd7fcbe34f99044e09748805557abd2e05 with recovered configuration and branch defaults. The shipped hipBLASLt default and FlyDSL vLLM comparator retain the pinned develop CI environment. Exact source hashes, immediate parents and diffs are recorded per row.

All 15 unique kernel, generator-parent and evidence URLs resolved with HTTP 200; the [link audit](results/link-audit.json) records the checks.

Dimensions are hipBLASLt M=weight rows, N=tokens, K=reduction; PyTorch Y[N,M] = X[N,K] @ W[M,K].T.

Generated safety padding is explicit in [the generated hazard audit](https://github.com/rkayaith/rocm-libraries/blob/bb1136a650112c9abe77cde2b6dea9a9de2a02df/projects/hipblaslt/prototypes/mxfp8-proto/rb1/results/generated-hazard-audit.json): only hazard patterns without an identical frozen shipped example receive s_nop padding; recovered configuration and generator settings are unchanged. All hand patches scan clean. Neither generated PLSIN0 fallback nor an algorithm/tuning search was used.

Each shape has one accepted paired run set on physical GPU4 with at least 400 MiB of distinct operand rotation, three rotated orders (six if sacrificial spread exceeds 1 µs), strict FP32 on every slot, 20 deterministic repetitions, 300 stress launches, wrong-scale negatives and head/tail guards. Foreign activity and a maximum of one owned GPU workload are gated. Power at or above 1330 W requires a complete sustained repeat with 3 s windows and the final 2 s measured. Timings replay the kernel selected by fresh hipb_mm captures and exclude host heuristic overhead.

The owned container was stopped after source export; [the stop audit](https://github.com/rkayaith/rocm-libraries/blob/bb1136a650112c9abe77cde2b6dea9a9de2a02df/projects/hipblaslt/prototypes/mxfp8-proto/rb1/results/final-stop-audit.json) records GPU4 idle, no running GPU processes and 380439322624 bytes free on root.

Environment: ROCm 10.3.0.dev0 CI run 46930039836, TheRock 38faae63e02b7050279a6897528409631a50b700, rocm-libraries e20e1a01de21200e6f926f13deddd8243dcd2d6c, Torch 2.16.0a0+rocm10.3.0a20261127, AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8, FlyDSL 0.4.0. All consumers use /opt/rocm; the installed-file and clean AITER audits are preserved. No investigated variants were rebuilt or timed, following the scope change.

## hipBLASLt M=1152 N=32 K=5120

| Kernel | Produced by | µs | Paired Δ vs previous µs (% of Before) |
|---|---|---:|---:|
| hipBLASLt default (`hipb_mm`, selected-kernel replay, MT64x64x256) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/bb1136a650112c9abe77cde2b6dea9a9de2a02df/projects/hipblaslt/prototypes/mxfp8-proto/rb1/kernels/timed/32_5120_1152-prod.disasm)) | shipped library | 15.748 | — |
| `tuned-kernels`: MT32x32x512, 1 wave, PGR2, NTA4, StreamK, production policy ([kernel](https://github.com/rkayaith/rocm-libraries/blob/bb1136a650112c9abe77cde2b6dea9a9de2a02df/projects/hipblaslt/prototypes/mxfp8-proto/rb1/kernels/timed/74a7b646e356f5cc0f245ca9b1b4d873a3239ed3b5acb8a334bf8b23bd1c2ddb.s)) | generated (TensileLite branch defaults) | 10.475 | -5.279 (-33.5%) |
| Chain base, replaces the tuned kernel (`streamk-grid`): MT32x32x256, 1 wave, PGR2, NTA4, grid 144 (4-way split K), uniform summation order off ([kernel](https://github.com/rkayaith/rocm-libraries/blob/bb1136a650112c9abe77cde2b6dea9a9de2a02df/projects/hipblaslt/prototypes/mxfp8-proto/rb1/kernels/timed/535b2e09817739612a7ef957935b83830a8d9e8c3fc69ceb44aa6fae89beb214.s)) | generated (TensileLite branch defaults) | 10.570 | +0.094 (+0.9%) |
| + `last-arrival-splitk`: 4-way split-K reduction ([kernel](https://github.com/rkayaith/rocm-libraries/blob/bb1136a650112c9abe77cde2b6dea9a9de2a02df/projects/hipblaslt/prototypes/mxfp8-proto/rb1/kernels/timed/469d6868e8ffa22f86c2f01e129e042ae18bc928e22e538ebbcaada158580ab3.s)) | hand-patched assembly | 8.791 | -1.772 (-16.8%) |
| FlyDSL (vLLM config), [kernel](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) | AITER shipped configuration | 5.379 | — |

Default vs FlyDSL: +10.372 µs; tuned vs FlyDSL: +5.096 µs; final vs FlyDSL: +3.415 µs.

Run-to-run noise: largest adjacent-chain or default/tuned/final-vs-FlyDSL paired Δ spread is 0.108 µs; largest population SD 0.047 µs. 3 orders, sacrificial-copy spread 0.014 µs. Maximum sampled power 545.0 W; standard windows.

Chain stopped before early_partial_only: The branch-default early-partial port fails strict FP32, determinism and stress validation despite clean hazard padding and explicit cached-state/resource reconciliation; retain the validated last-arrival reduction and stop this chain under rebuild-COMMON.md.

## hipBLASLt M=1792 N=32 K=5120

| Kernel | Produced by | µs | Paired Δ vs previous µs (% of Before) |
|---|---|---:|---:|
| hipBLASLt default (`hipb_mm`, selected-kernel replay, MT64x64x256) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/bb1136a650112c9abe77cde2b6dea9a9de2a02df/projects/hipblaslt/prototypes/mxfp8-proto/rb1/kernels/timed/32_5120_1792-prod.disasm)) | shipped library | 15.773 | — |
| `tuned-kernels`: MT32x32x512, 1 wave, PGR2, NTA4, grid 56 (no K split) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/bb1136a650112c9abe77cde2b6dea9a9de2a02df/projects/hipblaslt/prototypes/mxfp8-proto/rb1/kernels/timed/74a7b646e356f5cc0f245ca9b1b4d873a3239ed3b5acb8a334bf8b23bd1c2ddb.s)) | generated (TensileLite branch defaults) | 10.588 | -5.180 (-32.8%) |
| Chain base, replaces the tuned kernel (`streamk-grid`): MT32x32x256, 1 wave, PGR2, NTA4, grid 224 (4-way split K), uniform summation order off ([kernel](https://github.com/rkayaith/rocm-libraries/blob/bb1136a650112c9abe77cde2b6dea9a9de2a02df/projects/hipblaslt/prototypes/mxfp8-proto/rb1/kernels/timed/535b2e09817739612a7ef957935b83830a8d9e8c3fc69ceb44aa6fae89beb214.s)) | generated (TensileLite branch defaults) | 10.871 | +0.283 (+2.7%) |
| + `last-arrival-splitk`: 4-way split-K reduction ([kernel](https://github.com/rkayaith/rocm-libraries/blob/bb1136a650112c9abe77cde2b6dea9a9de2a02df/projects/hipblaslt/prototypes/mxfp8-proto/rb1/kernels/timed/469d6868e8ffa22f86c2f01e129e042ae18bc928e22e538ebbcaada158580ab3.s)) | hand-patched assembly | 9.022 | -1.849 (-17.0%) |
| FlyDSL (vLLM config), [kernel](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) | AITER shipped configuration | 5.849 | — |

Default vs FlyDSL: +9.925 µs; tuned vs FlyDSL: +4.724 µs; final vs FlyDSL: +3.152 µs.

Run-to-run noise: largest adjacent-chain or default/tuned/final-vs-FlyDSL paired Δ spread is 0.287 µs; largest population SD 0.132 µs. 3 orders, sacrificial-copy spread 0.005 µs. Maximum sampled power 551.0 W; standard windows.

Chain stopped before early_partial_only: The branch-default early-partial port fails strict FP32, determinism and stress validation despite clean hazard padding and explicit cached-state/resource reconciliation; retain the validated last-arrival reduction and stop this chain under rebuild-COMMON.md.

## hipBLASLt M=25600 N=32 K=6144

| Kernel | Produced by | µs | Paired Δ vs previous µs (% of Before) |
|---|---|---:|---:|
| hipBLASLt default (`hipb_mm`, selected-kernel replay, MT128x32x256) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/bb1136a650112c9abe77cde2b6dea9a9de2a02df/projects/hipblaslt/prototypes/mxfp8-proto/rb1/kernels/timed/32_6144_25600-prod.disasm)) | shipped library | 38.496 | — |
| `tuned-kernels`: recovered MT128x32x256, PGR2 configuration regenerated with branch defaults ([kernel](https://github.com/rkayaith/rocm-libraries/blob/bb1136a650112c9abe77cde2b6dea9a9de2a02df/projects/hipblaslt/prototypes/mxfp8-proto/rb1/kernels/timed/793f7a17e825edd46b8456d6601e89083272d6ec9d7d22b241fcd32386061663.s)) | generated (TensileLite branch defaults) | 30.739 | -7.757 (-20.1%) |
| FlyDSL (vLLM config), [kernel](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) | AITER shipped configuration | 26.216 | — |

Default vs FlyDSL: +12.257 µs; tuned vs FlyDSL: +4.509 µs; final vs FlyDSL: +4.509 µs.

Run-to-run noise: largest adjacent-chain or default/tuned/final-vs-FlyDSL paired Δ spread is 0.100 µs; largest population SD 0.044 µs. 3 orders, sacrificial-copy spread 0.005 µs. Maximum sampled power 1115.0 W; standard windows.

Chain stopped before n25600_ring3: The branch-default LDS-ring port fails strict FP32, determinism and 300-launch stress validation after branch/child resource reconciliation and clean hazard padding; stop at the validated generated tuned row under rebuild-COMMON.md.

## Exceptions

- hipBLASLt M=1152 N=32 K=5120: stopped before early_partial_only; last validated row initm32_reduce. The branch-default early-partial port fails strict FP32, determinism and stress validation despite clean hazard padding and explicit cached-state/resource reconciliation; retain the validated last-arrival reduction and stop this chain under rebuild-COMMON.md.
- hipBLASLt M=1792 N=32 K=5120: stopped before early_partial_only; last validated row inits1792_reduce. The branch-default early-partial port fails strict FP32, determinism and stress validation despite clean hazard padding and explicit cached-state/resource reconciliation; retain the validated last-arrival reduction and stop this chain under rebuild-COMMON.md.
- hipBLASLt M=25600 N=32 K=6144: stopped before n25600_ring3; last validated row n25600_tuned. The branch-default LDS-ring port fails strict FP32, determinism and 300-launch stress validation after branch/child resource reconciliation and clean hazard padding; stop at the validated generated tuned row under rebuild-COMMON.md.
