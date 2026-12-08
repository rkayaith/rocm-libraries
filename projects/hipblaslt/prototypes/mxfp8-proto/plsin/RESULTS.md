# Branch rebuild on MI355X GPU 5

Rebuilt and improved the four-wave PLSIN1 chains for M=5120 N=16384 K=2048 and M=25600 N=8192 K=6144 from branch 0dc576dd7fcbe34f99044e09748805557abd2e05. Each complete chain was measured in one paired run set. Generated rows use recovered configurations and branch default settings; per-row source hashes, immediate parents and exact diffs are in [lineage](specs/final-lineage.json). Investigated rebuilds were excluded by the assigned scope.

hipBLASLt M=weight rows, N=tokens, K=reduction; PyTorch Y[N,M] = X[N,K] @ W[M,K].T.

| M | N | K | Default µs (paired Δ vs FlyDSL) | Tuned µs (paired Δ vs FlyDSL) | Final µs (paired Δ vs FlyDSL) | FlyDSL µs |
|---:|---:|---:|---:|---:|---:|---:|
| 5120 | 16384 | 2048 | 163.989 (+5.883) | — | 150.315 (-7.760) | 158.083 |
| 25600 | 8192 | 6144 | 1052.074 (+66.748) | — | 982.454 (-1.705) | 984.207 |

All final-path rows retain PostLoopStoreInNll=1. PLSIN0 kernels are intermediate references measured against the same buffers and FlyDSL invocation; their sources exactly match rb5. M=25600 N=8192 K=6144 is the target case study. M=5120 N=16384 K=2048 is retained here only as inexpensive secondary evidence and will be dropped from the case studies per user direction.

The [original faulty source](https://github.com/rkayaith/rocm-libraries/blob/93c1b6fa078d6857a2f54f7b8ba097bb976a33e7/projects/hipblaslt/prototypes/mxfp8-proto/rb5/results/default-lean-failure/16384_2048_5120-regen4_dtl_lean.s) exposes an unused ScaleAB pointer-load preamble emitted after the fused NLL initializes SrdD at s60:63. Its s_and_b32 s60, ArgType, 0xff overwrites the low output address word and leads to the retained write fault at an address ending in 00000000. The port removes that unused preamble from the fused store path, retains the generated NGLL coordinate initialization and NLL fused stores, and specializes the remaining optional epilogue paths. Alpha specialization also covers the generic stores; the guarded fused store already requires alpha=1 and contains no identity multiplies.

PostLoopStoreInNll=1 moves output coordinate initialization into NGLL and the full-tile output store into the last K tile NLL. The fused path has 64 final-tile MFMAs and 32 output stores, with its first store after only six MFMAs. This overlaps output work with the last reduction tile and avoids the generic post-loop epilogue and StreamK partial-output handling on the eligible plain full tiles. PLSIN0 drains the reduction before entering its separate epilogue. Static evidence and the paired PLSIN0 references explain why retaining PLSIN1 helps these shapes.

All 615 generator archive hashes match 0dc576dd7fcbe34f99044e09748805557abd2e05 with zero snapshot differences. Every per-row source SHA, parent SHA, config, hand patch and hazard padding is recorded. Consumer rocm-libraries e20e1a01de21200e6f926f13deddd8243dcd2d6c and TheRock 38faae63e02b7050279a6897528409631a50b700 come from complete CI run 46930039836; AITER is clean 78f416704fa989cc9db3765bcdccc10f89e8afb8, Torch 2.16.0a0+rocm10.3.0a20261127 and FlyDSL 0.4.0. The mapped hipBLASLt library and all consumers use /opt/rocm.

Every custom source passed strict FP32 checks in all rotating slots, 20 bitwise repeats, 300 stress launches, wrong-scale negatives, unmapped head/tail guards and independent full hazard audits. Full rotation is at least 400 MiB. The paired runs use 3 s sustained windows, measuring the last 2 s, with three orders expanded to six when sacrificial spread exceeds 1 µs. Foreign memory/activity and FlyDSL drift gates protect accepted runs. The task-owned container is stopped; shared resources remain available.

Earlier investigated families were not rebuilt per the plsin brief. New PLSIN1 final-parent candidates are recorded below in the invretime format. No generator or consumer source was changed; all changes live in the prototype artifacts.


The final output-policy row changes only buffer-store cache flags on the live output SRD; it preserves the PLSIN1 reduction, output layout and conversion path. The added last-tile barrier step removes three workgroup reuse barriers after the final load tile, where no subsequent LDS overwrite exists; all operand completion waits and the preceding NGLL availability barrier remain. Additional priority levels and alternate cache policies were measured below. No further high-value change was supported by these screens.


The target final beats FlyDSL in all six accepted paired orders, with paired median -1.705 µs and final-vs-FlyDSL paired spread 4.796 µs. The sc1/nt output policy is the material additional gain; final-tile barrier removal is a smaller compatible step.

## M=5120 N=16384 K=2048

| Kernel | Produced by | µs | Paired Δ vs previous µs |
|---|---|---:|---:|
| hipBLASLt default (`hipb_mm`) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/kernels/default/16384_2048_5120.disasm)) | shipped library | 163.989 | — |
| Generated control — activation-free re-emission of the four-wave MT256x256x128, PGR2, direct-to-LDS kernel ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/kernels/16384_2048_5120-regen4_dtl.s)) | generated (TensileLite) | 151.171 | -12.786 |
| Specialize the plain output epilogue — remove optional beta, bias and scalar-scale paths ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/kernels/16384_2048_5120-regen4_dtl_lean.s)) | hand-patched assembly | 150.261 | -0.603 |
| Skip identity alpha — remove packed FP32 multiplies for alpha=1 ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/kernels/16384_2048_5120-regen4_dtl_lean_alpha.s)) | hand-patched assembly | 150.315 | +0.054 |
| FlyDSL (vLLM config), [kernel](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) | AITER shipped config | 158.083 | — |

Paired Δ vs FlyDSL: default +5.883 µs; tuned —; final -7.760 µs.

Run-to-run noise: largest spread of adjacent-chain or default/tuned/final-vs-FlyDSL paired Δ is 1.016 µs; accepted orders 3; sacrificial-copy spread 0.280 µs. Maximum sampled power 1394.0 W. Window method: 3 s sustained, last 2 s measured.

| Intermediate PLSIN0 reference | µs | Paired Δ vs corresponding PLSIN1 µs |
|---|---:|---:|
| Intermediate PLSIN0 reference: regen4_dtl_lean ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/reference/16384_2048_5120-regen4_dtl_lean.s)) | 158.460 | +8.199 |
| Intermediate PLSIN0 reference: regen4_dtl_lean_alpha ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/reference/16384_2048_5120-regen4_dtl_lean_alpha.s)) | 157.561 | +7.065 |

## M=25600 N=8192 K=6144

| Kernel | Produced by | µs | Paired Δ vs previous µs |
|---|---|---:|---:|
| hipBLASLt default (`hipb_mm`) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/kernels/default/8192_6144_25600.disasm)) | shipped library | 1052.074 | — |
| Chain base: activation-free re-emission ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/kernels/8192_6144_25600-regen4_dtl.s)) | generated (TensileLite) | 1001.690 | -49.530 |
| lean-epilogue ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/kernels/8192_6144_25600-regen4_dtl_lean.s)) | hand-patched assembly | 1000.730 | -2.002 |
| epilogue-trim: alpha=1 ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/kernels/8192_6144_25600-regen4_dtl_lean_alpha.s)) | hand-patched assembly | 1000.075 | -0.260 |
| mfma-lds-interleave ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/kernels/8192_6144_25600-mfma_lds_interleave.s)) | hand-patched assembly | 999.808 | -0.413 |
| coalesced-lds-reuse ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/kernels/8192_6144_25600-coalesced_lds_reuse.s)) | hand-patched assembly | 1006.159 | +6.660 |
| cross-tile-lds-prefetch ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/kernels/8192_6144_25600-cross_tile_lds_prefetch.s)) | hand-patched assembly | 995.282 | -10.614 |
| k-loop-unroll4 ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/kernels/8192_6144_25600-k_loop_unroll4.s)) | hand-patched assembly | 992.829 | -2.500 |
| Select sc1/nt output stores ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/kernels/8192_6144_25600-output_sc1nt.s)) | hand-patched assembly | 982.700 | -9.641 |
| Remove redundant LDS reuse barriers from the fused final K tile ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/kernels/8192_6144_25600-output_sc1nt_nll_barriers.s)) | hand-patched assembly | 982.454 | -0.709 |
| FlyDSL (vLLM config), [kernel](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) | AITER shipped config | 984.207 | — |

Paired Δ vs FlyDSL: default +66.748 µs; tuned —; final -1.705 µs.

Run-to-run noise: largest spread of adjacent-chain or default/tuned/final-vs-FlyDSL paired Δ is 5.703 µs; accepted orders 6; sacrificial-copy spread 13.014 µs. Maximum sampled power 1405.0 W. Window method: 3 s sustained, last 2 s measured.

| Intermediate PLSIN0 reference | µs | Paired Δ vs corresponding PLSIN1 µs |
|---|---:|---:|
| Intermediate PLSIN0 reference: regen4_dtl_lean ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/reference/8192_6144_25600-regen4_dtl_lean.s)) | 1019.424 | +18.838 |
| Intermediate PLSIN0 reference: regen4_dtl_lean_alpha ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/reference/8192_6144_25600-regen4_dtl_lean_alpha.s)) | 1017.683 | +17.608 |
| Intermediate PLSIN0 reference: mfma_lds_interleave ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/reference/8192_6144_25600-mfma_lds_interleave.s)) | 1014.982 | +15.533 |
| Intermediate PLSIN0 reference: coalesced_lds_reuse ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/reference/8192_6144_25600-coalesced_lds_reuse.s)) | 1020.612 | +14.153 |
| Intermediate PLSIN0 reference: cross_tile_lds_prefetch ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/reference/8192_6144_25600-cross_tile_lds_prefetch.s)) | 1012.003 | +16.579 |
| Intermediate PLSIN0 reference: k_loop_unroll4 ([kernel](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/reference/8192_6144_25600-k_loop_unroll4.s)) | 1013.676 | +20.373 |


## Further PLSIN1 investigations

All candidates use the PLSIN1 k-loop-unroll4 parent, the same rotating buffers and FlyDSL vLLM comparator. Each passes strict, deterministic, stress, wrong-scale, head/tail-guard and hazard checks. Values come from one additional paired run set. These are separate candidate comparisons; they are not adjacent steps of the main chain.

| Technique | Candidate | µs | Paired Δ vs PLSIN1 k-loop-unroll4 µs | Paired noise µs |
|---|---|---:|---:|---:|
| Output cache policy | [output_nt](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/kernels/8192_6144_25600-output_nt.s) | 1010.140 | +18.401 | 2.217 |
| Output cache policy | [output_sc1](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/kernels/8192_6144_25600-output_sc1.s) | 983.288 | -8.491 | 2.690 |
| Output cache policy | [output_sc1nt](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/kernels/8192_6144_25600-output_sc1nt.s) | 982.328 | -9.666 | 1.627 |
| MFMA wave priority | [mfma_priority1](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/kernels/8192_6144_25600-mfma_priority1.s) | 994.461 | +2.326 | 2.513 |
| MFMA wave priority | [mfma_priority2](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/kernels/8192_6144_25600-mfma_priority2.s) | 993.664 | +1.868 | 3.501 |
| Final K tile LDS barriers | [nll_barriers](https://github.com/rkayaith/rocm-libraries/blob/72ea1b3e6fdebfac0c7f248f4395c0f71a563b56/projects/hipblaslt/prototypes/mxfp8-proto/plsin/kernels/8192_6144_25600-nll_barriers.s) | 991.572 | -0.782 | 1.523 |
