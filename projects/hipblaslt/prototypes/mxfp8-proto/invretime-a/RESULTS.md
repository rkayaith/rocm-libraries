# invretime-a: investigated candidates on MI355X

Dimensions are hipBLASLt descriptors M=output features, N=tokens, K=input features; PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T. Physical GPU 6 on smci355-ccs-aus-n15-17, BDF 0000:e5:00.0, MI355X gfx950, 256 CUs, 1400 W limit.

Each shape uses one paired run set containing every available candidate family and its exact casefix control, plus the current hipBLASLt default and FlyDSL through plain AITER with its shipped vLLM configuration. All sources and launch settings are frozen from casefix; path relocation is the only spec change. All sources retain their exact SHA256 and no kernel edits were made. Source parent and frozen specs are preserved in specs/source-ledger.json.

Validation: strict FP32 comparison on every full-rotation slot (at least 400 MiB and distinct X/SX/W/SW pointers), 20 bitwise repeats, 300 stress launches, wrong-scale negatives and input head/tail guards. GPU-free builds pass, and all 62 timed source entries have clean hazard scans. The original frozen hazard metadata and shipped-pattern justification are preserved under specs/. The AITER file audit checks all 14,841 pinned files and records working-tree differences.

Environment: immutable image 04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8; complete CI ROCm 10.3.0.dev0 run 46930039836, TheRock 38faae63e02b7050279a6897528409631a50b700, rocm-libraries e20e1a01de21200e6f926f13deddd8243dcd2d6c, torch 2.16.0a0+rocm10.3.0a20261127, AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8, FlyDSL 0.4.0. Consumer prefix /opt/rocm; installed-file and own loaded-library/source audits are retained in results/.

Timing uses three rotated orders, sacrificial copies surrounding the default in both pass directions, standard graph windows unless maximum sampled power reaches 1330 W (95% of 1400 W), then 3 s sustained windows measuring the last 2 s. Six orders are required when sacrificial-copy spread exceeds 1 µs. Foreign VRAM/activity and 2% FlyDSL drift gates pass for accepted runs. Paired Δ is the median of candidate minus control within each accepted order; displayed medians can subtract differently. Noise is the largest spread of family candidate/control paired Δ across accepted orders.

| M | N | K | Candidates + controls + default | Slots | Orders | Default µs | FlyDSL µs | Default Δ vs FlyDSL µs | Maximum sampled W | Window |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1152 | 128 | 5120 | 30 | 64 | 3 | 17.921 | 7.798 | +10.132 | 695.0 | standard |
| 1152 | 512 | 5120 | 26 | 49 | 3 | 19.175 | 12.117 | +7.058 | 996.0 | standard |
| 1152 | 2048 | 5120 | 3 | 26 | 3 | 31.869 | 22.196 | +9.654 | 1269.0 | standard |
| 1792 | 32 | 5120 | 5 | 45 | 3 | 15.851 | 5.869 | +9.982 | 616.0 | standard |
| 1152 | 32 | 5120 | 3 | 70 | 3 | 15.696 | 5.366 | +10.331 | 533.0 | standard |

## Tile shape and work split


### family01

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1152 | 128 | 5120 | Five-way split K with the last-arrival reduction (instead of data-flag exchange) | [6.575](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/766c3dd2439279e7-128_5120_1152-exp_m128b_f5o_25e892.s) | +0.041 | 2 |

family01: casefix case 1, quote 18. Run-to-run noise: 0.158 µs. Best control: `exp_m128b_t1_25e892`.

| Variant | Control | µs | Paired Δ vs control µs | Paired Δ vs FlyDSL µs |
|---|---|---:|---:|---:|
| [exp_m128b_f5_25e892](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/3d5283d231840381-128_5120_1152-exp_m128b_f5_25e892.s) | [exp_m128b_t1_25e892](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/497b410057b15b2e-128_5120_1152-exp_m128b_t1_25e892.s) | 6.621 | +0.062 | -1.110 |
| [exp_m128b_f5o_25e892](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/766c3dd2439279e7-128_5120_1152-exp_m128b_f5o_25e892.s) | [exp_m128b_t1_25e892](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/497b410057b15b2e-128_5120_1152-exp_m128b_t1_25e892.s) | 6.575 | +0.041 | -1.243 |


### family02

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1152 | 512 | 5120 | MT64x64 instead of MT64x48 after xcd-grouping | [16.868](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/b3e2cdf6b18a3371-512_5120_1152-exp_remeasure_f44-xcd_b45804.s) | +1.290 | 1 |

family02: casefix case 2, quote 10. Run-to-run noise: 0.007 µs. Best control: `exp_remeasure_xcd_b45804`.

| Variant | Control | µs | Paired Δ vs control µs | Paired Δ vs FlyDSL µs |
|---|---|---:|---:|---:|
| [exp_remeasure_f44-xcd_b45804](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/b3e2cdf6b18a3371-512_5120_1152-exp_remeasure_f44-xcd_b45804.s) | [exp_remeasure_xcd_b45804](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/92522f12374fda87-512_5120_1152-exp_remeasure_xcd_b45804.s) | 16.868 | +1.290 | +4.760 |


### family03

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1152 | 2048 | 5120 | Stream-K spreading the 198 tiles over all 256 CUs | [24.582](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/a3437b9ddb61f20c-2048_5120_1152-exp_n2048b_sk1_e25ec4.s) | +3.710 | 1 |

family03: casefix case 3, quote 19. Run-to-run noise: 0.018 µs. Best control: `exp_n2048b_e3ws_e25ec4`.

| Variant | Control | µs | Paired Δ vs control µs | Paired Δ vs FlyDSL µs |
|---|---|---:|---:|---:|
| [exp_n2048b_sk1_e25ec4](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/a3437b9ddb61f20c-2048_5120_1152-exp_n2048b_sk1_e25ec4.s) | [exp_n2048b_e3ws_e25ec4](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/7fcee223d58dec16-2048_5120_1152-exp_n2048b_e3ws_e25ec4.s) | 24.582 | +3.710 | +2.385 |


### family04

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1792 | 32 | 5120 | Five-way split K (280 workgroups) | [5.404](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/c7eeb87979cf0dee-32_5120_1792-exp_m32b_s5_18dabd.s) | +0.587 | 1 |

family04: casefix case 4, quote 4. Run-to-run noise: 0.023 µs. Best control: `exp_m32b_pr_18dabd`.

| Variant | Control | µs | Paired Δ vs control µs | Paired Δ vs FlyDSL µs |
|---|---|---:|---:|---:|
| [exp_m32b_s5_18dabd](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/c7eeb87979cf0dee-32_5120_1792-exp_m32b_s5_18dabd.s) | [exp_m32b_pr_18dabd](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/c51533d62f72f28c-32_5120_1792-exp_m32b_pr_18dabd.s) | 5.404 | +0.587 | -0.482 |


## Split-K reduction alternatives


### family05

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1152 | 128 | 5120 | Plain partial stores on the generic split-K path | [7.763](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/108c59257ff0d9fb-128_5120_1152-initm128_plainpartials.s) | +0.014 | 1 |

family05: casefix case 1, quote 7. Run-to-run noise: 0.005 µs. Best control: `initm128_xcd`.

| Variant | Control | µs | Paired Δ vs control µs | Paired Δ vs FlyDSL µs |
|---|---|---:|---:|---:|
| [initm128_plainpartials](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/108c59257ff0d9fb-128_5120_1152-initm128_plainpartials.s) | [initm128_xcd](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/146f0ef6f253f744-128_5120_1152-initm128_xcd.s) | 7.763 | +0.014 | -0.027 |


### family06

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1152 | 128 | 5120 | Distributed reduction with a counter barrier | [6.567](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/a178e15f7c08ca96-128_5120_1152-exp_m128c_drw_564df5.s) | +0.318 | 1 |

family06: casefix case 1, quote 10. Run-to-run noise: 0.016 µs. Best control: `exp_m128c_wd_564df5`.

| Variant | Control | µs | Paired Δ vs control µs | Paired Δ vs FlyDSL µs |
|---|---|---:|---:|---:|
| [exp_m128c_drw_564df5](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/a178e15f7c08ca96-128_5120_1152-exp_m128c_drw_564df5.s) | [exp_m128c_wd_564df5](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/aaa9b0f22539ccef-128_5120_1152-exp_m128c_wd_564df5.s) | 6.567 | +0.318 | -1.170 |


### family07

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1152 | 128 | 5120 | One workgroup-level arrival counter instead of per-wave signals | [6.239](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/0a5a2acaf1ea27ec-128_5120_1152-exp_m128b_wga_95d7fc.s) | +0.028 | 2 |

family07: casefix case 1, quote 16. Run-to-run noise: 0.035 µs. Best control: `exp_m128b_pmwd_95d7fc`.

| Variant | Control | µs | Paired Δ vs control µs | Paired Δ vs FlyDSL µs |
|---|---|---:|---:|---:|
| [exp_m128b_wga_95d7fc](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/0a5a2acaf1ea27ec-128_5120_1152-exp_m128b_wga_95d7fc.s) | [exp_m128b_pmwd_95d7fc](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/50988efc5d92ccfa-128_5120_1152-exp_m128b_wd_4c59b1.s) | 6.239 | +0.028 | -1.565 |
| [exp_m128b_stg_95d7fc](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/5bd5773d7327a2ac-128_5120_1152-exp_m128b_stg_95d7fc.s) | [exp_m128b_pmwd_95d7fc](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/50988efc5d92ccfa-128_5120_1152-exp_m128b_wd_4c59b1.s) | 6.303 | +0.091 | -1.502 |


### family08

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1152 | 128 | 5120 | A designated reducer workgroup polling the counter | [7.464](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/569d82232cb34e9d-128_5120_1152-exp_m128b_r2_24cd8a.s) | +1.273 | 2 |

family08: casefix case 1, quote 19. Run-to-run noise: 0.286 µs. Best control: `exp_m128b_pmwd_8c71e5`.

| Variant | Control | µs | Paired Δ vs control µs | Paired Δ vs FlyDSL µs |
|---|---|---:|---:|---:|
| [exp_m128b_r1_24cd8a](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/d15264cd39511a36-128_5120_1152-exp_m128b_r1_24cd8a.s) | [exp_m128b_pmwd_8c71e5](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/50988efc5d92ccfa-128_5120_1152-exp_m128b_wd_4c59b1.s) | 7.570 | +1.355 | -0.171 |
| [exp_m128b_r2_24cd8a](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/569d82232cb34e9d-128_5120_1152-exp_m128b_r2_24cd8a.s) | [exp_m128b_pmwd_8c71e5](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/50988efc5d92ccfa-128_5120_1152-exp_m128b_wd_4c59b1.s) | 7.464 | +1.273 | -0.338 |


## AIHPBLAS-5999-compact-scales early in the chain


### family09

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1152 | 32 | 5120 | Compact scales at the preshuffle step | [5.813](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/4099d8470c1e6860-32_5120_1152-initm32_pc.s) | +0.005 | 1 |

family09: casefix case 0, quote 8. Run-to-run noise: 0.044 µs. Best control: `initm32_p`.

| Variant | Control | µs | Paired Δ vs control µs | Paired Δ vs FlyDSL µs |
|---|---|---:|---:|---:|
| [initm32_pc](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/4099d8470c1e6860-32_5120_1152-initm32_pc.s) | [initm32_p](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/374b692c2362a15c-32_5120_1152-initm32_p.s) | 5.813 | +0.005 | +0.440 |


### family10

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1152 | 128 | 5120 | Compact scales at the preshuffle step | [8.880](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/c68535c06f1d5b88-128_5120_1152-initm128_pc.s) | +0.003 | 1 |

family10: casefix case 1, quote 8. Run-to-run noise: 0.028 µs. Best control: `initm128_p`.

| Variant | Control | µs | Paired Δ vs control µs | Paired Δ vs FlyDSL µs |
|---|---|---:|---:|---:|
| [initm128_pc](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/c68535c06f1d5b88-128_5120_1152-initm128_pc.s) | [initm128_p](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/921e60cb9ce0eb90-128_5120_1152-initm128_p.s) | 8.880 | +0.003 | +1.095 |


### family11

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1152 | 512 | 5120 | Compact scales at the preshuffle step (split-K chain) | [13.985](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/e836bb8bcba6c32d-512_5120_1152-initm512_pc.s) | -0.021 | 1 |

family11: casefix case 2, quote 4. Run-to-run noise: 0.017 µs. Best control: `initm512_p`.

| Variant | Control | µs | Paired Δ vs control µs | Paired Δ vs FlyDSL µs |
|---|---|---:|---:|---:|
| [initm512_pc](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/e836bb8bcba6c32d-512_5120_1152-initm512_pc.s) | [initm512_p](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/646969b98fc97af8-512_5120_1152-initm512_p.s) | 13.985 | -0.021 | +1.868 |


### family12

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1792 | 32 | 5120 | Compact scales at the preshuffle step | [6.009](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/4099d8470c1e6860-32_5120_1792-inits1792_pc.s) | -0.019 | 1 |

family12: casefix case 4, quote 3. Run-to-run noise: 0.019 µs. Best control: `inits1792_p`.

| Variant | Control | µs | Paired Δ vs control µs | Paired Δ vs FlyDSL µs |
|---|---|---:|---:|---:|
| [inits1792_pc](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/4099d8470c1e6860-32_5120_1792-inits1792_pc.s) | [inits1792_p](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/374b692c2362a15c-32_5120_1792-inits1792_p.s) | 6.009 | -0.019 | +0.136 |


## preshuffle-to-registers on a split-K tile


### family13

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1152 | 512 | 5120 | Preshuffled weights straight to registers on the MT128x64x128 3-way split-K tile | [15.347](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/734237fd4cccfdf7-512_5120_1152-initm512_dtv.s) | +1.337 | 1 |

family13: casefix case 2, quote 4. Run-to-run noise: 0.100 µs. Best control: `initm512_p`.

| Variant | Control | µs | Paired Δ vs control µs | Paired Δ vs FlyDSL µs |
|---|---|---:|---:|---:|
| [initm512_dtv](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/734237fd4cccfdf7-512_5120_1152-initm512_dtv.s) | [initm512_p](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/646969b98fc97af8-512_5120_1152-initm512_p.s) | 15.347 | +1.337 | +3.230 |


## Load timing


### family14

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1152 | 512 | 5120 | Four-stage activation ring on the generated K loop | — | — | 0 (skipped) |

family14: casefix case 2, quote 28. Exact frozen candidate kernel sources missing



### family15

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1152 | 512 | 5120 | Weights 4–6 K tiles ahead instead of 3 | [11.794](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/bd2032c04a0e9c3d-512_5120_1152-exp_n512c_s11d4_33a5b5.s) | +0.083 | 5 |

family15: casefix case 2, quote 36. Run-to-run noise: 0.033 µs. Best control: `exp_n512c_s10d3_16f4ee`.

| Variant | Control | µs | Paired Δ vs control µs | Paired Δ vs FlyDSL µs |
|---|---|---:|---:|---:|
| [exp_n512c_s10d4_33a5b5](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/26eb1b0fa1f33c58-512_5120_1152-exp_n512c_s10d4_33a5b5.s) | [exp_n512c_s10d3_16f4ee](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/9ebd2ce08abe34ed-512_5120_1152-exp_n512c_c3_25056c.s) | 11.890 | +0.183 | -0.218 |
| [exp_n512c_s10d5_33a5b5](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/d2da59ac9fbbc0ed-512_5120_1152-exp_n512c_s10d5_33a5b5.s) | [exp_n512c_s10d3_16f4ee](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/9ebd2ce08abe34ed-512_5120_1152-exp_n512c_c3_25056c.s) | 12.066 | +0.338 | -0.042 |
| [exp_n512c_s10d6_33a5b5](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/a0d4de0083b51291-512_5120_1152-exp_n512c_s10d6_33a5b5.s) | [exp_n512c_s10d3_16f4ee](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/9ebd2ce08abe34ed-512_5120_1152-exp_n512c_c3_25056c.s) | 12.195 | +0.483 | +0.081 |
| [exp_n512c_s8d4_33a5b5](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/2ec7b9cf4fdefdc6-512_5120_1152-exp_n512c_s8d4_33a5b5.s) | [exp_n512c_s10d3_16f4ee](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/9ebd2ce08abe34ed-512_5120_1152-exp_n512c_c3_25056c.s) | 11.961 | +0.245 | -0.156 |
| [exp_n512c_s11d4_33a5b5](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/bd2032c04a0e9c3d-512_5120_1152-exp_n512c_s11d4_33a5b5.s) | [exp_n512c_s10d3_16f4ee](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/9ebd2ce08abe34ed-512_5120_1152-exp_n512c_c3_25056c.s) | 11.794 | +0.083 | -0.314 |


### family16

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1152 | 512 | 5120 | Filling only part of the 10-stage ring before the loop, catching up inside it | [11.406](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/0c98bdec1739c468-512_5120_1152-exp_n512c_s10f6c2_16f4ee.s) | -0.094 | 6 |

family16: casefix case 2, quote 37. Run-to-run noise: 0.020 µs. Best control: `exp_n512c_s10bwl_69c864`.

| Variant | Control | µs | Paired Δ vs control µs | Paired Δ vs FlyDSL µs |
|---|---|---:|---:|---:|
| [exp_n512c_s10f2c2_16f4ee](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/f16e1ed10faa2e74-512_5120_1152-exp_n512c_s10f2c2_16f4ee.s) | [exp_n512c_s10bwl_69c864](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/78539541ba3e3db6-512_5120_1152-exp_n512c_s10bwl_69c864.s) | 11.770 | +0.265 | -0.338 |
| [exp_n512c_s10f3c2_16f4ee](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/1f488d8126642a5c-512_5120_1152-exp_n512c_s10f3c2_16f4ee.s) | [exp_n512c_s10bwl_69c864](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/78539541ba3e3db6-512_5120_1152-exp_n512c_s10bwl_69c864.s) | 11.693 | +0.199 | -0.415 |
| [exp_n512c_s10f4c2_16f4ee](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/9ed6b84fbda18589-512_5120_1152-exp_n512c_s10f4c2_16f4ee.s) | [exp_n512c_s10bwl_69c864](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/78539541ba3e3db6-512_5120_1152-exp_n512c_s10bwl_69c864.s) | 11.518 | +0.022 | -0.590 |
| [exp_n512c_s10f6c2_16f4ee](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/0c98bdec1739c468-512_5120_1152-exp_n512c_s10f6c2_16f4ee.s) | [exp_n512c_s10bwl_69c864](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/78539541ba3e3db6-512_5120_1152-exp_n512c_s10bwl_69c864.s) | 11.406 | -0.094 | -0.702 |
| [exp_n512c_s10f3c3_16f4ee](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/3cf347d28718f74a-512_5120_1152-exp_n512c_s10f3c3_16f4ee.s) | [exp_n512c_s10bwl_69c864](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/78539541ba3e3db6-512_5120_1152-exp_n512c_s10bwl_69c864.s) | 11.861 | +0.358 | -0.247 |
| [exp_n512c_s10f4c3_16f4ee](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/3019c00bb9866571-512_5120_1152-exp_n512c_s10f4c3_16f4ee.s) | [exp_n512c_s10bwl_69c864](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/78539541ba3e3db6-512_5120_1152-exp_n512c_s10bwl_69c864.s) | 11.746 | +0.249 | -0.363 |


### family17

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1152 | 512 | 5120 | Activation and scale loads issued earlier at entry | [11.585](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/7b0d29dff84fe8d4-512_5120_1152-exp_n512c_s10d3ean_69f8a9.s) | -0.122 | 4 |

family17: casefix case 2, quote 33. Run-to-run noise: 0.024 µs. Best control: `exp_n512c_s10d3_16f4ee`.

| Variant | Control | µs | Paired Δ vs control µs | Paired Δ vs FlyDSL µs |
|---|---|---:|---:|---:|
| [exp_n512c_s10d3e_69f8a9](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/7cc5e3f9a4c07724-512_5120_1152-exp_n512c_s10d3e_69f8a9.s) | [exp_n512c_s10d3_16f4ee](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/9ebd2ce08abe34ed-512_5120_1152-exp_n512c_c3_25056c.s) | 11.661 | -0.053 | -0.447 |
| [exp_n512c_s10d3eb_69f8a9](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/dc7190412f398df2-512_5120_1152-exp_n512c_s10d3eb_69f8a9.s) | [exp_n512c_s10d3_16f4ee](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/9ebd2ce08abe34ed-512_5120_1152-exp_n512c_c3_25056c.s) | 11.642 | -0.060 | -0.473 |
| [exp_n512c_s10d3ea_69f8a9](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/3562ac9c2bcc83bf-512_5120_1152-exp_n512c_s10d3ea_69f8a9.s) | [exp_n512c_s10d3_16f4ee](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/9ebd2ce08abe34ed-512_5120_1152-exp_n512c_c3_25056c.s) | 11.636 | -0.079 | -0.476 |
| [exp_n512c_s10d3ean_69f8a9](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/7b0d29dff84fe8d4-512_5120_1152-exp_n512c_s10d3ean_69f8a9.s) | [exp_n512c_s10d3_16f4ee](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/9ebd2ce08abe34ed-512_5120_1152-exp_n512c_c3_25056c.s) | 11.585 | -0.122 | -0.523 |


### family18

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1152 | 512 | 5120 | load-spread at 5–8 ring stages | [11.449](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/e8e867cbc68145ab-512_5120_1152-exp_n512c_s8wlb_a194ba.s) | -0.130 | 2 |

family18: casefix case 2, quote 35. Run-to-run noise: 0.006 µs. Best control: `exp_n512c_s5d2_a194ba`.

| Variant | Control | µs | Paired Δ vs control µs | Paired Δ vs FlyDSL µs |
|---|---|---:|---:|---:|
| [exp_n512c_s6wlb_a194ba](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/d2507c94de645f8a-512_5120_1152-exp_n512c_s6wlb_a194ba.s) | [exp_n512c_s5d2_a194ba](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/0baa7e5aaf94999f-512_5120_1152-exp_n512c_s5d2_a194ba.s) | 11.517 | -0.055 | -0.591 |
| [exp_n512c_s8wlb_a194ba](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/e8e867cbc68145ab-512_5120_1152-exp_n512c_s8wlb_a194ba.s) | [exp_n512c_s5d2_a194ba](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/0baa7e5aaf94999f-512_5120_1152-exp_n512c_s5d2_a194ba.s) | 11.449 | -0.130 | -0.663 |


### family19

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1152 | 512 | 5120 | Second weight tile moved after the activation fill | — | — | 0 (skipped) |

family19: casefix case 2, quote 11. Exact frozen candidate kernel sources missing



## Output stores and epilogue


### family20

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1152 | 128 | 5120 | Non-temporal output stores with plain partials (at the wide-output-store row) | [6.241](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/3d4108a073d89090-128_5120_1152-exp_m128b_o0_4c59b1.s) | +0.004 | 4 |

family20: casefix case 1, quote 3. Run-to-run noise: 0.167 µs. Best control: `exp_m128b_wd_4c59b1`.

| Variant | Control | µs | Paired Δ vs control µs | Paired Δ vs FlyDSL µs |
|---|---|---:|---:|---:|
| [exp_m128b_o0_4c59b1](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/3d4108a073d89090-128_5120_1152-exp_m128b_o0_4c59b1.s) | [exp_m128b_wd_4c59b1](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/50988efc5d92ccfa-128_5120_1152-exp_m128b_wd_4c59b1.s) | 6.241 | +0.004 | -1.550 |
| [exp_m128b_o1_4c59b1](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/919eb9a7ff74e697-128_5120_1152-exp_m128b_o1_4c59b1.s) | [exp_m128b_wd_4c59b1](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/50988efc5d92ccfa-128_5120_1152-exp_m128b_wd_4c59b1.s) | 6.538 | +0.283 | -1.260 |
| [exp_m128b_o2_4c59b1](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/0d6ceb4595495560-128_5120_1152-exp_m128b_o2_4c59b1.s) | [exp_m128b_wd_4c59b1](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/50988efc5d92ccfa-128_5120_1152-exp_m128b_wd_4c59b1.s) | 6.515 | +0.279 | -1.253 |
| [exp_m128b_o3_4c59b1](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/4a733ffefd3f7290-128_5120_1152-exp_m128b_o3_4c59b1.s) | [exp_m128b_wd_4c59b1](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/50988efc5d92ccfa-128_5120_1152-exp_m128b_wd_4c59b1.s) | 6.537 | +0.282 | -1.261 |


### family21

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1152 | 128 | 5120 | Further epilogue changes near the end of the chain | [5.435](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/2133d9821cddf65a-128_5120_1152-exp_m128c_ed_f5781f.s) | -0.008 | 6 |

family21: casefix case 1, quote 14. Run-to-run noise: 0.046 µs. Best control: `exp_m128c_po_f5781f`.

| Variant | Control | µs | Paired Δ vs control µs | Paired Δ vs FlyDSL µs |
|---|---|---:|---:|---:|
| [m128c_wd](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/3bfa26ccbd4c6b7c-128_5120_1152-m128c_wd.s) | [exp_m128c_po_f5781f](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/95ec3203ff4c2b79-128_5120_1152-exp_m128c_po_f5781f.s) | 6.243 | +0.797 | -1.538 |
| [exp_m128c_a1_f5781f](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/93baf2295d046403-128_5120_1152-exp_m128c_a1_f5781f.s) | [exp_m128c_po_f5781f](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/95ec3203ff4c2b79-128_5120_1152-exp_m128c_po_f5781f.s) | 5.445 | +0.000 | -2.364 |
| [exp_m128c_ed_f5781f](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/2133d9821cddf65a-128_5120_1152-exp_m128c_ed_f5781f.s) | [exp_m128c_po_f5781f](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/95ec3203ff4c2b79-128_5120_1152-exp_m128c_po_f5781f.s) | 5.435 | -0.008 | -2.364 |
| [exp_m128c_of_f5781f](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/aec46eb7b8313aaf-128_5120_1152-exp_m128c_of_f5781f.s) | [exp_m128c_po_f5781f](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/95ec3203ff4c2b79-128_5120_1152-exp_m128c_po_f5781f.s) | 5.480 | +0.037 | -2.318 |
| [exp_m128c_pp_f5781f](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/479e3a719e7652d4-128_5120_1152-exp_m128c_pp_f5781f.s) | [exp_m128c_po_f5781f](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/95ec3203ff4c2b79-128_5120_1152-exp_m128c_po_f5781f.s) | 5.464 | +0.022 | -2.342 |
| [exp_m128c_pp3_f5781f](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/f269fa90c26175df-128_5120_1152-exp_m128c_pp3_f5781f.s) | [exp_m128c_po_f5781f](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/95ec3203ff4c2b79-128_5120_1152-exp_m128c_po_f5781f.s) | 5.437 | -0.001 | -2.366 |


## Weight-load cache hints


### family22

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 1152 | 128 | 5120 | Weight loads without the non-temporal hint | [6.277](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/7279f9e39ea301eb-128_5120_1152-exp_m128b_np_d73021.s) | +0.077 | 1 |

family22: casefix case 1, quote 22. Run-to-run noise: 0.132 µs. Best control: `exp_m128b_wd_d73021`.

| Variant | Control | µs | Paired Δ vs control µs | Paired Δ vs FlyDSL µs |
|---|---|---:|---:|---:|
| [exp_m128b_np_d73021](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/7279f9e39ea301eb-128_5120_1152-exp_m128b_np_d73021.s) | [exp_m128b_wd_d73021](https://github.com/rkayaith/rocm-libraries/blob/e6de3729da3a37e7a8e672e023c9f98737198977/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/kernels/50988efc5d92ccfa-128_5120_1152-exp_m128b_wd_4c59b1.s) | 6.277 | +0.077 | -1.522 |

## Missing exact kernels

- family14: `exp_r512fix_x_r4_sps`, expected SHA256 `d0e3ab1f32c81c1d43ea5616abcb0e0c45e4119ae7607b32f084028d893fa2bb`. No substitute was timed.
- family14: `exp_r512fix_x_d2r4l_ewb`, expected SHA256 `af3b832c13c05f3d60d44e364731ad9866cc4760339b05b49d94d0ee9b2dc89e`. No substitute was timed.
- family19: `exp_rotgap_a6_2242cb`, expected SHA256 `788b4ac743cdd9b0ccc2f06f3011f2c3875a49d970c29a0d42d5dfe1abd9fb84`. No substitute was timed.
- family19: `exp_rotgap_a7_2242cb`, expected SHA256 `95bffc1bdeeceb249de808becd8cc404c98e212dba3622f41550aa83f2eb1532`. No substitute was timed.
- family19: `exp_rotgap_a8_2242cb`, expected SHA256 `1f65a37cfe22d70a7dfc7c1cb6efc1321abe027b1b2a048bc2c2b66006f12158`. No substitute was timed.

The four-stage generated-loop ring family (two candidates) and second-weight-tile issue-order family (three candidates) are skipped because the exact candidate sources could not be recovered locally or from the prototype branch. Their available controls do not establish measurements for those rows. Large-N rows are outside this task.
