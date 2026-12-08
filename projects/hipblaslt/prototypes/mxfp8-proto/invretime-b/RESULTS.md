# MI355X investigated-family remeasurement (invretime-b)

All 16 assigned family rows were remeasured on physical MI355X GPU 7, logical GPU 0, on smci355-ccs-aus-n15-17.cs-aus.dcgpu. Matrix dimensions are hipBLASLt descriptors: M=output features, N=tokens, K=input features; PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T. Every exact variant and original control for each shape shares one accepted paired run set. Comparator is plain AITER [FlyDSL](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/gemm_a8w8_mxfp8.py) with the shipped vLLM configuration. No source substitutions or missing kernel rows.

Kernel source commit: `5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468`. All 65 candidate/control assembly files match the frozen casefix manifest from `3d171b057f` byte for byte; no assembly edits. The exact-source ledger records original paths, launch settings and SHA256s. The repeated gfx950 scan reports zero hazard sites for all 65. ROCm CI run 46930039836, rocm-libraries e20e1a01de21200e6f926f13deddd8243dcd2d6c, TheRock 38faae63e02b7050279a6897528409631a50b700, clean AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8, Torch 2.16.0a0+rocm10.3.0a20261127 and FlyDSL 0.4.0; the complete source/hash and installed-prefix audits are retained. Consumer prefix is /opt/rocm.

## Tile shape and work split

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 4096 | 32 | 1280 | [Applicable chain steps on the one-wave tuned tile](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_1280_4096-exp_s4096b_u_all_d933f1.s) | 3.337 | +0.001 | 1 |
| 4096 | 128 | 1280 | [Four waves on four SIMDs](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/128_1280_4096-m4096n128_t_w2x2.s) | 4.473 | +0.423 | 2 |

M=4096 N=32 K=1280, Applicable chain steps on the one-wave tuned tile: best [`exp_s4096b_u_all_d933f1`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_1280_4096-exp_s4096b_u_all_d933f1.s) paired against its original [`exp_s4096b_u_base_d933f1`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_1280_4096-exp_s4096b_u_base_d933f1.s). Run-to-run noise: 0.0005 µs, the largest spread of the paired differences among this family’s variants. All variant values and controls are in results.json.

M=4096 N=128 K=1280, Four waves on four SIMDs: best [`m4096n128_t_w2x2`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/128_1280_4096-m4096n128_t_w2x2.s) paired against its original [`m4096n128_c12_fin`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/128_1280_4096-m4096n128_c12_fin.s). Run-to-run noise: 0.0159 µs, the largest spread of the paired differences among this family’s variants. All variant values and controls are in results.json.

## Load timing

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 4096 | 32 | 1280 | [Weight K tiles before the kernel-argument wait](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_1280_4096-exp_s4096b_s_p2_b05c3b.s) | 3.322 | -0.031 | 5 |
| 4096 | 128 | 1280 | [Weight K tiles 1–2 behind activation tile 0](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/128_1280_4096-exp_m4096n128_fi1_eac41e.s) | 4.039 | -0.047 | 5 |
| 25600 | 32 | 6144 | [Activation lookahead 3, 4, 5 or 6 K tiles versus 7 (original Quote 12 pairing)](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_6144_25600-exp_s25600b_s24o_5d1873.s) | 26.060 | -0.230 | 4 |
| 25600 | 32 | 6144 | [Weight lookahead 1 or 3 K tiles](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_6144_25600-exp_s25600b_s37f_5d1873.s) | 26.116 | +0.150 | 2 |
| 25600 | 32 | 6144 | [FlyDSL weight-load order](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_6144_25600-exp_s25600b_ford_d8a463.s) | 27.521 | -0.064 | 2 |

M=4096 N=32 K=1280, Weight K tiles before the kernel-argument wait: best [`exp_s4096b_s_p2_b05c3b`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_1280_4096-exp_s4096b_s_p2_b05c3b.s) paired against its original [`exp_s4096b_f1p3csP_b05c3b`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_1280_4096-exp_s4096b_f1p3csP_b05c3b.s). Run-to-run noise: 0.0035 µs, the largest spread of the paired differences among this family’s variants. All variant values and controls are in results.json.

M=4096 N=128 K=1280, Weight K tiles 1–2 behind activation tile 0: best [`exp_m4096n128_fi1_eac41e`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/128_1280_4096-exp_m4096n128_fi1_eac41e.s) paired against its original [`exp_m4096n128_sw_eac41e`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/128_1280_4096-exp_m4096n128_sw_eac41e.s). Run-to-run noise: 0.0135 µs, the largest spread of the paired differences among this family’s variants. All variant values and controls are in results.json.

M=25600 N=32 K=6144, Activation lookahead 3, 4, 5 or 6 K tiles versus 7 (original Quote 12 pairing): best [`exp_s25600b_s24o_5d1873`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_6144_25600-exp_s25600b_s24o_5d1873.s) paired against its original [`exp_s25600b_s27o_5d1873`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_6144_25600-exp_s25600b_s27o_5d1873.s). Run-to-run noise: 0.0610 µs, the largest spread of the paired differences among this family’s variants. All variant values and controls are in results.json.

M=25600 N=32 K=6144, Weight lookahead 1 or 3 K tiles: best [`exp_s25600b_s37f_5d1873`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_6144_25600-exp_s25600b_s37f_5d1873.s) paired against its original [`exp_s25600b_s25f_5d1873`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_6144_25600-exp_s25600b_s25f_5d1873.s). Run-to-run noise: 0.1145 µs, the largest spread of the paired differences among this family’s variants. All variant values and controls are in results.json.

M=25600 N=32 K=6144, FlyDSL weight-load order: best [`exp_s25600b_ford_d8a463`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_6144_25600-exp_s25600b_ford_d8a463.s) paired against its original [`exp_s25600b_f7sfe_45458e`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_6144_25600-exp_s25600b_f7sfe_45458e.s). Run-to-run noise: 0.0322 µs, the largest spread of the paired differences among this family’s variants. All variant values and controls are in results.json.

## Output stores and epilogue

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 4096 | 32 | 1280 | [FlyDSL LDS-staged output store](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_1280_4096-exp_s4096b_u_lds_d933f1.s) | 3.368 | +0.031 | 1 |
| 4096 | 128 | 1280 | [FlyDSL LDS-staged whole-row output store](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/128_1280_4096-m4096n128_t_lds.s) | 4.154 | +0.101 | 1 |
| 25600 | 32 | 6144 | [Drop nop padding or compute epilogue addresses in final K iteration](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_6144_25600-exp_s25600b_s25fh_921f8d.s) | 25.917 | -0.043 | 3 |

M=4096 N=32 K=1280, FlyDSL LDS-staged output store: best [`exp_s4096b_u_lds_d933f1`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_1280_4096-exp_s4096b_u_lds_d933f1.s) paired against its original [`exp_s4096b_u_base_d933f1`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_1280_4096-exp_s4096b_u_base_d933f1.s). Run-to-run noise: 0.0013 µs, the largest spread of the paired differences among this family’s variants. All variant values and controls are in results.json.

M=4096 N=128 K=1280, FlyDSL LDS-staged whole-row output store: best [`m4096n128_t_lds`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/128_1280_4096-m4096n128_t_lds.s) paired against its original [`m4096n128_c12_fin`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/128_1280_4096-m4096n128_c12_fin.s). Run-to-run noise: 0.0023 µs, the largest spread of the paired differences among this family’s variants. All variant values and controls are in results.json.

M=25600 N=32 K=6144, Drop nop padding or compute epilogue addresses in final K iteration: best [`exp_s25600b_s25fh_921f8d`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_6144_25600-exp_s25600b_s25fh_921f8d.s) paired against its original [`exp_s25600b_s25f_5d1873`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_6144_25600-exp_s25600b_s25f_5d1873.s). Run-to-run noise: 0.0215 µs, the largest spread of the paired differences among this family’s variants. All variant values and controls are in results.json.

## Weight-load cache hints

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 4096 | 32 | 1280 | [Other weight-load cache policies](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_1280_4096-exp_s4096b_o7_648d2a.s) | 3.180 | -0.122 | 6 |
| 4096 | 128 | 1280 | [Other weight-load cache policies](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/128_1280_4096-exp_m4096n128_w_bs1_f2fe74.s) | 4.050 | -0.001 | 5 |

M=4096 N=32 K=1280, Other weight-load cache policies: best [`exp_s4096b_o7_648d2a`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_1280_4096-exp_s4096b_o7_648d2a.s) paired against its original [`s4096b_c7`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_1280_4096-s4096b_c7.s). Run-to-run noise: 0.0047 µs, the largest spread of the paired differences among this family’s variants. All variant values and controls are in results.json.

M=4096 N=128 K=1280, Other weight-load cache policies: best [`exp_m4096n128_w_bs1_f2fe74`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/128_1280_4096-exp_m4096n128_w_bs1_f2fe74.s) paired against its original [`m4096n128_c12_fin`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/128_1280_4096-m4096n128_c12_fin.s). Run-to-run noise: 0.0146 µs, the largest spread of the paired differences among this family’s variants. All variant values and controls are in results.json.

## Split-K reduction alternatives

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 5120 | 32 | 2048 | [Asymmetric splits with polling consumers](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_2048_5120-exp_s5120_m01_be603a.s) | 4.338 | -0.017 | 5 |
| 5120 | 32 | 2048 | [Idle-CU helper workgroups prefetch weight tiles into L2](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_2048_5120-exp_s5120_hp0_3efa47.s) | 4.476 | +0.139 | 7 |

M=5120 N=32 K=2048, Asymmetric splits with polling consumers: best [`exp_s5120_m01_be603a`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_2048_5120-exp_s5120_m01_be603a.s) paired against its original [`exp_s5120_m00_4e9aa0`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_2048_5120-exp_s5120_m00_4e9aa0.s). Run-to-run noise: 0.0113 µs, the largest spread of the paired differences among this family’s variants. All variant values and controls are in results.json.

M=5120 N=32 K=2048, Idle-CU helper workgroups prefetch weight tiles into L2: best [`exp_s5120_hp0_3efa47`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_2048_5120-exp_s5120_hp0_3efa47.s) paired against its original [`exp_s5120_m01_be603a`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_2048_5120-exp_s5120_m01_be603a.s). Run-to-run noise: 0.0462 µs, the largest spread of the paired differences among this family’s variants. All variant values and controls are in results.json.

## Barriers per K tile

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 25600 | 32 | 6144 | [One barrier per two K tiles](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_6144_25600-exp_s25600b_b24_db548a.s) | 25.797 | +0.052 | 3 |

M=25600 N=32 K=6144, One barrier per two K tiles: best [`exp_s25600b_b24_db548a`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_6144_25600-exp_s25600b_b24_db548a.s) paired against its original [`exp_s25600b_ws_db548a`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_6144_25600-exp_s25600b_ws_db548a.s). Run-to-run noise: 0.0495 µs, the largest spread of the paired differences among this family’s variants. All variant values and controls are in results.json.

## XCD tile maps

| M | N | K | Tried | Best µs | Best Δ µs | Variants |
|---:|---:|---:|---|---:|---:|---:|
| 25600 | 32 | 6144 | [FlyDSL _xcd tile map on final structure](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_6144_25600-exp_s25600b_ws1_35d78c.s) | 25.709 | -0.304 | 2 |

M=25600 N=32 K=6144, FlyDSL _xcd tile map on final structure: best [`exp_s25600b_ws1_35d78c`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_6144_25600-exp_s25600b_ws1_35d78c.s) paired against its original [`exp_s25600b_spro_bdf710`](https://github.com/rkayaith/rocm-libraries/blob/5e47ba53ea33e871aefdb5f8c78b0d4bd20ae468/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/kernels/exact/32_6144_25600-exp_s25600b_spro_bdf710.s). Run-to-run noise: 0.0883 µs, the largest spread of the paired differences among this family’s variants. All variant values and controls are in results.json.

## Measurement and validation

| M | N | K | Orders | Slots | Window | Maximum sampled W | Family noise µs |
|---:|---:|---:|---:|---:|---|---:|---:|
| 4096 | 32 | 1280 | 3 | 80 | standard graph timer | 663.0 | 0.0047 |
| 4096 | 128 | 1280 | 3 | 78 | standard graph timer | 761.0 | 0.0159 |
| 5120 | 32 | 2048 | 3 | 40 | standard graph timer | 738.0 | 0.0462 |
| 25600 | 32 | 6144 | 3 | 4 | standard graph timer | 1205.0 | 0.1145 |

Standard windows were attempted first for every shape. Any shape whose sampled power reaches 1330 W (95% of 1400 W) is repeated with 3 s sustained replay, measuring the last 2 s. All operands rotate at least 400 MiB for every variant, with distinct X, SX, W and SW addresses in each slot. Three orders and forward/reverse passes bracket production with sacrificial copies; six orders are used if identical-copy spread exceeds 1 µs. Every accepted run passes foreign-VRAM/foreign-compute and FlyDSL drift gates.

Strict FP32 validation covers every rotation slot, with 20 deterministic repeats, 300 bitwise stress launches, wrong-scale negative controls and separate head/tail guards on X/SX/W/SW. No memory fault occurred in the guard probes. Guard probes ran separately from timing. Source hashes and complete original launch metadata are checked before acceptance. The raw accepted timing JSONs, gate snapshots and validation records are retained. Per-family best is selected by median whole-kernel time; its paired Δ is the median of its per-order differences from its own control, so displayed medians need not subtract to the displayed Δ.

The activation-lookahead row has a preserved source-association discrepancy: report prose says A3/4/6/7 versus A5, while casefix Quote 12 compares the exact A3/4/5/6 kernels against A7. Assembly LDS stage counts corroborate the latter. This delivery retains the original Quote 12 kernel/control pairs; no substitute A5 control or A7 variant is introduced.

Quote 13 also retains a combined change: P1/A7 s17f is compared with P2/A5 s25f, so that variant changes activation lookahead as well as weight lookahead. P3/A5 s37f against P2/A5 s25f isolates weight lookahead. The paired numbers preserve the original controls and do not isolate the P1 weight-depth effect.

All 16 rows and 54 candidate variants are covered; 65 unique candidate/control assembly sources were validated. Large-N and the other agent’s shapes are outside this assignment. The historical overwritten s25600b spread source is outside the report’s two-variant XCD row; the two exact row variants are both measured.

The task-owned container is stopped, verified by final-stop-audit.json. Root free space at stop was 383.0 GiB, above the 50 GiB floor. M=25600 N=32 K=6144 used standard windows: maximum sampled power was 1205 W, below the 1330 W sustained-window threshold.
