# Paired merged-chain measurements

Dimensions are hipBLASLt descriptor M=output features, N=tokens, K=input features; PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T. All measurements use the unchanged complete CI ROCm 10.3.0.dev0 build from run 46930039836 and TheRock torch 2.16.0a0+rocm10.3.0a20261127. Kernels and launch arguments are the frozen casefix versions. FlyDSL uses AITER’s shipped vLLM configuration.

Each shape has one paired run set with all path kernels, hipBLASLt default and FlyDSL sharing the operand buffers. Per-slot X/SX/W/SW rotate at least 400 MiB per variant. Strict FP32 checks on every slot, 20 bitwise repetitions, 300 stress launches, wrong-scale negatives and head/tail guards are required. Three rotated orders are required, rising to six when sacrificial-copy spread exceeds 1 µs. Capped shapes use 3 s sustained windows, measuring the final 2 s. All accepted runs pass foreign-activity and 2% FlyDSL-drift gates. No kernel bytes were edited.

## M=1152 N=32 K=5120

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipBLASLt default (`hipb_mm`) (MT64x64x256, PGR1, StreamK 2-way) | shipped library | 16.570 | — |
| `tuned-kernels`: MT32x32x512, 1 wave, PGR2, NTA4, StreamK, production policy ([kernel](kernels/exact/786a11a2e2a582149b46a67557fc67b7252863e8b59b69582d9b1120538e073d.s)) | TensileLite, existing parameters | 11.291 | -5.278 |
| Chain base, replaces the tuned kernel (`streamk-grid`): MT32x32x256, 1 wave, PGR2, NTA4, grid 144 (4-way split K), uniform summation order off ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/s4096/kernels/d256p2n4.s)) | TensileLite + runtime setting | 11.056 | -0.228 |
| + `last-arrival-splitk`: 4-way split-K reduction ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_reduce.s)) | hand-patched assembly | 9.154 | -1.901 |
| + `early-partial-store` + `parallel-reload`: partials stored right after the last MFMA, all peer partials reloaded at once ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_early.s)) | hand-patched assembly | 8.119 | -1.039 |
| + `xcd-grouping`: a tile's splits on one XCD ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_xcd.s)) | hand-patched assembly | 8.033 | -0.076 |
| + `prologue-trim`: guarded straight-line prologue, first loads issued as soon as their addresses are ready ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_fast.s)) | hand-patched assembly | 7.542 | -0.487 |
| + `lds-ring`: 3-stage LDS ring ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_ring.s)) | hand-patched assembly | 6.824 | -0.718 |
| + `lean-epilogue` ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_lean.s)) | hand-patched assembly | 6.244 | -0.580 |
| + `AIHPBLAS-5998-preshuffle`: preshuffled weights (COL16_4R16) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_p.s)) | hand-patched assembly | 6.179 | -0.060 |
| + `preshuffle-to-registers`: preshuffled weights straight to registers, 4 register buffers ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-m1792_dtv4.s)) | hand-patched assembly | 6.038 | -0.139 |
| + `specialized-prologue` + `direct-epilogue-entry`: launch-guarded fast path at the kernel-argument-preload entry, closed-form tile and split, the 5 K tiles as straight-line code with exact waits, every epilogue address computed in the prologue, partial store right after the last MFMA ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-m1792_sp.s)) | hand-patched assembly | 5.520 | -0.517 |
| + `kernarg-preload-loads` (beyond FlyDSL): first two weight K tiles issued from the preloaded kernel arguments, before the kernel-argument wait ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-m1792_kp.s)) | hand-patched assembly | 5.159 | -0.361 |
| + partial-store-scope + staged-packed-sum + scale-preload + five-way-split-k: plain partial stores, device-scope arrival, staged packed sums, whole scale panels, grid 200 ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1152-s5_s5ds.s)) | hand-patched assembly | 4.608 | -0.558 |
| + `output-store-hint`: plain BF16 output stores instead of non-temporal (partials stay plain) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1152-nt32_d-alt.s)) | hand-patched assembly | 4.614 | +0.006 |
| FlyDSL (vLLM config), [kernel source](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) | AITER shipped config | 5.625 | — |

hipBLASLt default: 16.570 µs. Final vs FlyDSL paired Δ: -1.019 µs. Largest run-to-run spread of paired Δ: 0.156 µs. Accepted orders: 3; sacrificial-copy spread: 0.024 µs.

Exact timed sources:

- FlyDSL: `aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py` at AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8; SHA256 `d19e95821d1fea6ad6967820f66f0849153f15e2cd45017b44595ad8817169df`.
- `prod`: `prod=plain:prod:0:0`; SHA256 `10df5c1436357d046dc427cb6f548fc598721c4ee34c2d37789ed0af7ef99739`.
- `initm32_tuned`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/786a11a2e2a582149b46a67557fc67b7252863e8b59b69582d9b1120538e073d.s`; SHA256 `786a11a2e2a582149b46a67557fc67b7252863e8b59b69582d9b1120538e073d`.
- `initm32_base`: `projects/hipblaslt/prototypes/mxfp8-proto/s4096/kernels/d256p2n4.s`; SHA256 `36f53c53f7bdd1b72fbd1add57022de6991541e7f832c8cc35310e6c6b1393dc`.
- `initm32_reduce`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_reduce.s`; SHA256 `a253c3c17793af9034747c62428df5d5a7c8c49d83339670ccd973d59d053b3f`.
- `initm32_early`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_early.s`; SHA256 `7b5483008439a5d3b429a2c922ff31dec75a536c0dfb840f3a5ed9a3572c6ac7`.
- `initm32_xcd`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_xcd.s`; SHA256 `a2e38d694e2c719fa07cc8f468acab996ec86f02baf9a5b087ebb926329ce314`.
- `initm32_fast`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_fast.s`; SHA256 `0810d26bc4ebc089cd31dd1cf0f59fe4082d1ea81670dfee44bff015215f7d8d`.
- `initm32_ring`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_ring.s`; SHA256 `dc30ee0854f0de02408ffcd803b5bd84e81f351c2e1dd8da246edbc3221b953e`.
- `initm32_lean`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_lean.s`; SHA256 `587ca02eec7af416e410dd83714a5398f503d22933120b932082173dc65ad326`.
- `initm32_p`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_p.s`; SHA256 `374b692c2362a15ccdca1aa81ba1dc7066804ddd443b88e5b540b66823b9872f`.
- `initm32_dtv4`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-m1792_dtv4.s`; SHA256 `5ea048c180d0655bce20baa8e5e412739ec45ecabe566856a8d1156f4c1f2a43`.
- `m32_sp`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-m1792_sp.s`; SHA256 `9e9d7699ec2e26fa2500e28b9f4e5afd0d03f304e2cccc007fe87f3659829ad1`.
- `m32_kp`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-m1792_kp.s`; SHA256 `5559040fb8a4f0427da34ebadcd04896127e9eadc8a1e1e448085a6fa2c14771`.
- `s5_s5ds`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1152-s5_s5ds.s`; SHA256 `225094d48e5fc011339af0c69b10ae85ec0a9baaad2aef36f3c6219ed4a3fb8c`.
- `nt32_d-alt`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1152-nt32_d-alt.s`; SHA256 `1c170c30489387d831700b251241f56af228b7dd99bebdc5fbe3f1a308d06e59`.

Status-final SHA check: MISMATCH. Chain `1c170c30489387d831700b251241f56af228b7dd99bebdc5fbe3f1a308d06e59`; status `f606d3a82dd2f904c8f6c1bf8f2f4cf935dd2d9f84ae83ff62771e9fd87e30fc`. Executable instructions equal with wait padding removed: `False`.

## M=1152 N=128 K=5120

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipBLASLt default (`hipb_mm`) (MT64x64x256, 4 waves, PGR1) | shipped library | 18.726 | — |
| `tuned-kernels`: MT32x32x512, 1 wave, PGR2, NTA0, WGM1, StreamK ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_tuned.s)) | TensileLite, existing parameters | 11.384 | -7.329 |
| Chain base, replaces the tuned kernel (`streamk-grid`): MT64x64x256, 4 waves, grid 144 (4-way split K), uniform summation order off ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_base.s)) | TensileLite + runtime setting | 14.826 | +3.446 |
| + `lds-ring`: 4-stage LDS ring ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_ring4.s)) | hand-patched assembly | 13.839 | -0.987 |
| + `last-arrival-splitk`: split-K reduction ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_reduce.s)) | hand-patched assembly | 12.167 | -1.768 |
| + `parallel-reload`: all 4 partials reloaded at once ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_parallel.s)) | hand-patched assembly | 11.609 | -0.555 |
| + `prologue-trim`: fewer run-time divisions, scalar XCD remap, address setup after the first loads ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_fast.s)) | hand-patched assembly | 11.343 | -0.266 |
| + `lean-epilogue` ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_lean.s)) | hand-patched assembly | 10.719 | -0.624 |
| + `arrival-signal`: each wave signals its own arrival, with no barrier (FlyDSL waits at a workgroup barrier and signals once per workgroup) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_arrival.s)) | hand-patched assembly | 10.564 | -0.155 |
| + `early-partial-store`: partials stored at loop end, reload overlaps the post-loop setup ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_early.s)) | hand-patched assembly | 10.080 | -0.484 |
| + `prefetch-lookahead`: 2 tiles ahead, 3 LDS stages ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_lookahead2.s)) | hand-patched assembly | 9.613 | -0.463 |
| + `AIHPBLAS-5998-preshuffle`: preshuffled weights (COL16_4R16) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_p.s)) | hand-patched assembly | 9.336 | -0.275 |
| + `specialized-prologue`: compile-time tile/split map, first loads at entry, generic prologue skipped ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_special.s)) | hand-patched assembly | 8.592 | -0.745 |
| + `xcd-grouping`: a tile's splits on one XCD (grid 160) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_xcd.s)) | hand-patched assembly | 8.141 | -0.468 |
| + `direct-epilogue-entry`: the fast path completed: K tiles as straight-line code with exact waits, per-tile scales spread over the 4 waves, every epilogue address computed in the prologue, partial store right after the last MFMA (the `specialized-prologue` row above covered only the prologue) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_sp.s)) | hand-patched assembly | 7.463 | -0.634 |
| + `partial-store-scope`: plain partial stores, device-scope arrival atomic (correct only with a tile's splits on one XCD) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_pss.s)) | hand-patched assembly | 7.281 | -0.162 |
| + `kernarg-preload-loads` (beyond FlyDSL): weight K tiles 0 and 1 before the kernel-argument wait ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_kp.s)) | hand-patched assembly | 7.170 | -0.111 |
| + `entry-fill`: the whole 3-stage ring issued at entry, activations ahead of the third weight tile, then FlyDSL's depth: 4 stages, 3 K tiles ahead, all 4 filled at entry ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_la.s)) | hand-patched assembly | 6.947 | -0.214 |
| + `scale-preload`: each split's scale panels loaded once into LDS ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_spre.s)) | hand-patched assembly | 6.894 | -0.055 |
| + `staged-packed-sum`: FlyDSL's reduction, each partial added as it lands with packed adds ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_pk.s)) | hand-patched assembly | 6.880 | -0.012 |
| + `copy-issue-order`: LDS reads of tile t issued before the refill copies (FlyDSL's step order) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_rbi.s)) | hand-patched assembly | 6.850 | -0.029 |
| + `own-partial-in-registers` (beyond FlyDSL): the last split keeps its own partial in registers and reloads 3 instead of 4 ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_own.s)) | hand-patched assembly | 6.776 | -0.075 |
| + `weight-sharing-xcd-map` (beyond FlyDSL, whose map does the opposite): both token tiles of a weight block and all their splits on one XCD, grid 192 ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_pm.s)) | hand-patched assembly | 6.721 | -0.058 |
| + `wide-output-store`: 16-byte BF16 stores, lanes l and l ^ 16 swap halves ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_wd.s)) | hand-patched assembly | 6.563 | -0.158 |
| + `data-flag-split-exchange` (beyond FlyDSL): no counters or atomics; split j reduces accumulator group j of every wave, the partials carry their own validity (stored as partial + 1, never 0) and readers poll the data ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128c_xf.s)) | hand-patched assembly | 6.067 | -0.497 |
| + `five-way-split-k`: 5 splits, grid 240 (split 4 only stores its partials) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128c_x5.s)) | hand-patched assembly | 5.844 | -0.238 |
| + `output-store-hint`: plain BF16 output stores instead of non-temporal ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128c_po.s)) | hand-patched assembly | 5.695 | -0.143 |
| + `epilogue-trim`: output offsets computed before the K loop ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128c_ed.s)) | hand-patched assembly | 5.692 | -0.007 |
| + `pipelined-polls` (beyond FlyDSL): two poll batches in flight ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128c_pq.s)) | hand-patched assembly | 5.635 | -0.053 |
| FlyDSL (vLLM config), [kernel source](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) | AITER shipped config | 8.065 | — |

hipBLASLt default: 18.726 µs. Final vs FlyDSL paired Δ: -2.430 µs. Largest run-to-run spread of paired Δ: 0.378 µs. Accepted orders: 3; sacrificial-copy spread: 0.005 µs.

Exact timed sources:

- FlyDSL: `aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py` at AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8; SHA256 `d19e95821d1fea6ad6967820f66f0849153f15e2cd45017b44595ad8817169df`.
- `prod`: `prod=plain:prod:0:0`; SHA256 `10df5c1436357d046dc427cb6f548fc598721c4ee34c2d37789ed0af7ef99739`.
- `initm128_tuned`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_tuned.s`; SHA256 `bca12698649e28992304f73e9614449060026b929bf37dc1e39fef6f211898b7`.
- `initm128_base`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_base.s`; SHA256 `96eaf9b7440caa5a45c24ead96b05790237c5152fbed5881d5f6a06a14ff3b69`.
- `initm128_ring4`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_ring4.s`; SHA256 `d5b4651313446b6d3234b11a91db7335a4e725922daa4117dac19c1cc886fa55`.
- `initm128_reduce`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_reduce.s`; SHA256 `b2e7162fa0bd7bfa735a5428bb33bc308b2f454b672c9f94db1d6e14d15a9bc5`.
- `initm128_parallel`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_parallel.s`; SHA256 `1cd02308270dbf1139d94165d679b0d501fa98d5d0b9333f3b73650e3df73e5d`.
- `initm128_fast`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_fast.s`; SHA256 `07d4347b70a462526c90e5e7102bd0139ae4d9fa295aeba0f82a53b340ae7684`.
- `initm128_lean`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_lean.s`; SHA256 `b21fcce54a01ee2370c3ccbd0a07e02c9c8c4d445a600504efb9cbcc7574969a`.
- `initm128_arrival`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_arrival.s`; SHA256 `ba91af2db2fc3fff1258bac9f87dc0ec2bf42fd4f1eca95ea33b0b1b084dfe6d`.
- `initm128_early`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_early.s`; SHA256 `73d466aeaa681d06b8526b3e916f70f4aff6fcdb82a2017bd8f58473c9f93953`.
- `initm128_lookahead2`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_lookahead2.s`; SHA256 `455322bec8d2646c4af6f816f61dca919128973c7310dea68d58f1bfeaf2d225`.
- `initm128_p`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_p.s`; SHA256 `921e60cb9ce0eb904d13f037d15e7812c039476bd6d48b1cadcb162cd14ec9b0`.
- `initm128_special`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-initm128_special.s`; SHA256 `3a4da67ab331d633c93277dcbafd134f5375e35bf9cad63796d968a9fb5d34b8`.
- `initm128_xcd`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_xcd.s`; SHA256 `146f0ef6f253f74483f68ac525dbef0aec0d6493b701304aa56e65bae683d143`.
- `m128b_sp`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_sp.s`; SHA256 `308bbb3bc6f659e47aaaa682a2010189ee4180139d7e35c9af7e699cc944b3e3`.
- `m128b_pss`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_pss.s`; SHA256 `78b45b81c4031f3730ef2ed60cb1454cb9e51978bc5f484ea7c67522a352ff1c`.
- `m128b_kp`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_kp.s`; SHA256 `2954fdec739adbbf9d9b1456e945cc3a2712c09799516747a4f56b6775dfecb4`.
- `m128b_la`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_la.s`; SHA256 `cab0f23817974c29049ca54d969c2d38e0d06c36880db29f44b76317d202fe1f`.
- `m128b_spre`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_spre.s`; SHA256 `e8e681de9a4219d424384ee61b53a49f2506a7be72225d4f2c9091899c48108e`.
- `m128b_pk`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_pk.s`; SHA256 `bea9f5e70461dcb5543b0d3456a0988c6f55c8b35159270350d5f3026fe8ed16`.
- `m128b_rbi`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_rbi.s`; SHA256 `615551cfbb765882aebe433e8db18ee50a5e244b80ad64781bb8df7aeb129e71`.
- `m128b_own`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_own.s`; SHA256 `4fc54886bd87cd66c0820f232c10c0288da6fa5e332d1225619fb18a971952de`.
- `m128b_pm`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_pm.s`; SHA256 `c99a3f4ee2ff74e9d065002dd30ac21d4ec0cd6a822b537ff81c6ef506b89ebb`.
- `m128b_wd`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128b_wd.s`; SHA256 `50988efc5d92ccfa406f59c03ee0e1ef136f89a82181ba3bb29afce29846c328`.
- `m128c_xf`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128c_xf.s`; SHA256 `311089409cfd93848c0419831a166527bda8a7a261a8f0f30fd4dccb58b5a3dd`.
- `m128c_x5`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128c_x5.s`; SHA256 `bab4e4556c63816f53413716196cd77c086f63e50b3b00006b1895332b03c361`.
- `m128c_po`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128c_po.s`; SHA256 `93baf2295d04640335f63c1b1b370c2490b6be293eb70262c239ed47abccd8a6`.
- `m128c_ed`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128c_ed.s`; SHA256 `2133d9821cddf65a9c745ec085438dc33d242d6b4ce9255b0de97e9e44b1e8d1`.
- `m128c_pq`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_5120_1152-m128c_pq.s`; SHA256 `0747325b1689f52a26d8d498dc2db8efc8c8fd5bf1456ca5cf97f6234517c9ea`.

Status-final SHA check: MISMATCH. Chain `0747325b1689f52a26d8d498dc2db8efc8c8fd5bf1456ca5cf97f6234517c9ea`; status `d2fdd854f706bf945c55ac0cc4a132a85e6d9f458efddf3f12c083e35f4b0164`. Executable instructions equal with wait padding removed: `True`.

## M=1152 N=512 K=5120

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipBLASLt default (`hipb_mm`) (Origami: MT64x64x256, 4 waves, PGR1, grid 144, no K split) | shipped library | 25.706 | — |
| `tuned-kernels`: MT32x64x256, 2 waves, PGR2, NTA0, WGM1, StreamK (reference, not in the chain) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/512_5120_1152-initm512_tuned.s)) | TensileLite, existing parameters | 17.832 | -7.876 |
| Chain base: MT64x48x256, 4 waves (`MIWaveTile` [1,3]), no K split: FlyDSL's 48 (token) × 64 (weight) tile ([kernel](kernels/exact/e63cba320d0e458fd4a5cd480e452690686304c75057ed6d2e59f6aff0527c56.s)) | TensileLite + prototype generator fixes, scale bytes realigned at run time | 18.185 | +0.359 |
| + `preshuffle-to-registers` ([kernel](kernels/exact/19a3ca2cef2eadb13871240abd92b6b8056237922923ec8ae7b0eb39c0034f65.s)) | hand-patched assembly | 17.656 | -0.540 |
| + `lean-epilogue` ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/512_5120_1152-exp_remeasure_xcd_b45804.s)) | hand-patched assembly | 16.869 | -0.791 |
| + `lds-ring`: 3-stage activation/scale ring ([kernel](kernels/exact/86a66d5bf226f319d3a3a88fc8d03323a6d23f8775a915a8445ffebcb0827d31.s)) | hand-patched assembly | 16.106 | -0.763 |
| + `prologue-trim`: first two weight K tiles issued at kernel entry, ahead of the generic prologue ([kernel](kernels/exact/ca2883ca9c805550a94cdae0f41b50e2e9f1343cc68d7b8072fa92419baae909.s)) | hand-patched assembly | 15.652 | -0.455 |
| + `wide-output-store`: tile staged in LDS and written as 16-byte chunks of whole 128-byte lines (FlyDSL's epilogue) ([kernel](kernels/exact/d9d76775fa8b0f3bb4194bf6dbde24bcf79c66b483b0e4faf28b65019534cf7b.s)) | hand-patched assembly | 15.490 | -0.162 |
| + `decoupled-weight-waits`: 2 of 4 barriers per K tile removed (write-after-read barriers redundant with the 3-stage ring) ([kernel](kernels/exact/dbcc9d423ec5dbdb878ce632eee77158133c8f4ef2ad098c44dd6c40095f7df9.s)) | hand-patched assembly | 15.150 | -0.331 |
| + loop trim: dead weight-load bookkeeping and merged ring counters (17 SALU instructions per K tile) ([kernel](kernels/exact/a1cf96b7abc5c73bb00d60336e767e37735816490f26c0dd15292e616742a76c.s)) | hand-patched assembly | 15.136 | -0.014 |
| + `specialized-prologue`: generic prologue replaced by closed-form setup for this launch ([kernel](kernels/exact/f5e3524801fbabb5f8170ba72dced1f33facaad46d64c82369dcf84991e7c699.s)) | hand-patched assembly | 14.294 | -0.848 |
| + `direct-epilogue-entry`: direct branch to the lean store, no post-loop path selection or store guards ([kernel](kernels/exact/e0a244d8edd5076734c8c39c77d5fd3f4597cd6b9eb453146c887cb0819c984b.s)) | hand-patched assembly | 14.183 | -0.113 |
| + `scale-preload`: whole-K scale panels loaded into LDS once per workgroup, per-K-tile scale loads removed ([kernel](kernels/exact/bc70f9bc827f3089b1a0a135f6ea8c86f24812dbd2352ba57d8ca1e247edc6a6.s)) | hand-patched assembly | 13.400 | -0.772 |
| From the `scale-preload` row: + `lds-read-prefetch`: K loop re-emitted FlyDSL's way: one barrier per K tile, LDS reads of tile t+1 during tile t into a second register set, 3 activation LDS-DMA loads per wave per K tile with no out-of-range rows; same depth (3 stages, weights 2 ahead) ([kernel](kernels/exact/fa44c06ad41242d16b63fb6e2e9e523749252beae056256c8633a2c69ba42445.s)) | hand-written loop (assembly) | 12.538 | -0.863 |
| + `prefetch-lookahead` (deeper than FlyDSL): 10-stage activation ring, all filled before the loop; weights 3 K tiles ahead in 4 register buffers (FlyDSL tuned: 5 stages, weights 2 ahead) ([kernel](kernels/exact/78f4454b845c2f855b2a046108ac0836b5edbfbb8022a196fd1fc72145bc3da3.s)) | hand-written loop | 11.971 | -0.551 |
| + `copy-issue-order`: per K tile barrier → activation copies → weight refill → LDS reads → MFMAs (FlyDSL issues the weights first) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/512_5120_1152-exp_n512c_c3_25056c.s)) | hand-written loop | 12.131 | +0.142 |
| + `epilogue-trim`: store addresses computed under the last K tile's MFMAs, no `s_nop 15` pair, first staging barrier dropped ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/512_5120_1152-exp_n512c_s10d3eb_69f8a9.s)) | hand-patched assembly | 12.072 | -0.068 |
| + `output-store-hint`: non-temporal output stores ([kernel](kernels/exact/1a705b85b59c7b7b2651ed3969c2cd27b97910862c07ba695786198e839e2068.s)) | hand-patched assembly | 12.022 | -0.050 |
| + `aligned-scale-reads`: each wave reads its weight-scale dword at an aligned address and odd waves shift it right by 8 bits, instead of an unaligned read at byte offset 1 ([kernel](kernels/exact/87655898e5138db4ffc337b6277b9c8908317150d822425f73f52210d10ad1bd.s)) | hand-patched assembly | 11.833 | -0.178 |
| + `grouped-activation-prefetch` (new, beyond FlyDSL): activation K tiles fetched 4 at a time every 4 K tiles into the 10-stage ring (distance 7–10) ([kernel](kernels/exact/1f63eaf2db7989be70259c85d05dced66af9647200e0a6f16c35a5a96ff88478.s)) | hand-written loop | 11.240 | -0.588 |
| + row-complete copies (new): each wave fetches both 128-byte K halves of its 8 rows back to back (the generated layout split the halves over different waves) ([kernel](kernels/exact/3a46337a722effd1fff5afa182a34bc4171b255fecaf90ac546849d64e6378e2.s)) | hand-written loop | 11.215 | -0.023 |
| + `copy-issue-order`: weights first, LDS reads, first MFMA half, then the activation group (FlyDSL's weights-first order) ([kernel](kernels/exact/cd785efe0cd7b6a3ec868b1c1505a4d66f445b0de0b6a25378be677a646303ad.s)) | hand-written loop | 10.889 | -0.327 |
| + `prefetch-lookahead`: 11 activation stages (was 10) ([kernel](kernels/exact/08edd6aafd842a8be3cff60db3c16b7d4c7fdc65f1d504613ed9125a2ef279f7.s)) | hand-written loop | 10.916 | +0.025 |
| + `xcd-grouping` refined: 4 × 2 per-XCD rectangles (weight tiles 5, 5, 4, 4 × token tiles 6, 5), grid 240, idle workgroups exit at entry ([kernel](kernels/exact/21b5dd5a9d2780045baf4674224aaf357904a7abf6d2dd532d688f3d75107fcd.s)) | hand-written loop | 10.835 | -0.086 |
| + `wide-row-activation-copies` (new): each activation LDS-DMA copy covers 4 token rows × the whole 256-byte K tile (3 copies per wave), instead of 8 rows × 128 bytes ([kernel](kernels/exact/be5f0b9e4fc1d81324bf3b9d17dd1caa75e9721b1a1869c5ac93e2f434f6e954.s)) | hand-written loop | 10.734 | -0.103 |
| + `AIHPBLAS-5999-compact-scales`: weight scales from FlyDSL's compact 32×32 tensor (replaces the three expanded scale panels) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/nt2048/base/512_5120_1152.s)) | hand-written loop | 10.705 | -0.031 |
| FlyDSL (vLLM config), [kernel source](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) | AITER shipped config | 12.424 | — |

hipBLASLt default: 25.706 µs. Final vs FlyDSL paired Δ: -1.719 µs. Largest run-to-run spread of paired Δ: 0.043 µs. Accepted orders: 3; sacrificial-copy spread: 0.022 µs.

Exact timed sources:

- FlyDSL: `aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py` at AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8; SHA256 `d19e95821d1fea6ad6967820f66f0849153f15e2cd45017b44595ad8817169df`.
- `prod`: `prod=plain:prod:0:0`; SHA256 `10df5c1436357d046dc427cb6f548fc598721c4ee34c2d37789ed0af7ef99739`.
- `initm512_tuned`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/512_5120_1152-initm512_tuned.s`; SHA256 `8c67e563ccc36e680f39f5daa846bfd7c5407e19c922764da87416fa4caa4032`.
- `b512_c00`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/e63cba320d0e458fd4a5cd480e452690686304c75057ed6d2e59f6aff0527c56.s`; SHA256 `e63cba320d0e458fd4a5cd480e452690686304c75057ed6d2e59f6aff0527c56`.
- `b512_c01`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/19a3ca2cef2eadb13871240abd92b6b8056237922923ec8ae7b0eb39c0034f65.s`; SHA256 `19a3ca2cef2eadb13871240abd92b6b8056237922923ec8ae7b0eb39c0034f65`.
- `b512_c02`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/512_5120_1152-exp_remeasure_xcd_b45804.s`; SHA256 `92522f12374fda878364462819c1dfee9d28474a5c1be0ef5c92cc71e378d766`.
- `b512_c04`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/86a66d5bf226f319d3a3a88fc8d03323a6d23f8775a915a8445ffebcb0827d31.s`; SHA256 `86a66d5bf226f319d3a3a88fc8d03323a6d23f8775a915a8445ffebcb0827d31`.
- `b512_c05`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/ca2883ca9c805550a94cdae0f41b50e2e9f1343cc68d7b8072fa92419baae909.s`; SHA256 `ca2883ca9c805550a94cdae0f41b50e2e9f1343cc68d7b8072fa92419baae909`.
- `b512_c06`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/d9d76775fa8b0f3bb4194bf6dbde24bcf79c66b483b0e4faf28b65019534cf7b.s`; SHA256 `d9d76775fa8b0f3bb4194bf6dbde24bcf79c66b483b0e4faf28b65019534cf7b`.
- `b512_c07`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/dbcc9d423ec5dbdb878ce632eee77158133c8f4ef2ad098c44dd6c40095f7df9.s`; SHA256 `dbcc9d423ec5dbdb878ce632eee77158133c8f4ef2ad098c44dd6c40095f7df9`.
- `b512_c08`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/a1cf96b7abc5c73bb00d60336e767e37735816490f26c0dd15292e616742a76c.s`; SHA256 `a1cf96b7abc5c73bb00d60336e767e37735816490f26c0dd15292e616742a76c`.
- `b512_c09`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/f5e3524801fbabb5f8170ba72dced1f33facaad46d64c82369dcf84991e7c699.s`; SHA256 `f5e3524801fbabb5f8170ba72dced1f33facaad46d64c82369dcf84991e7c699`.
- `b512_c10`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/e0a244d8edd5076734c8c39c77d5fd3f4597cd6b9eb453146c887cb0819c984b.s`; SHA256 `e0a244d8edd5076734c8c39c77d5fd3f4597cd6b9eb453146c887cb0819c984b`.
- `b512_c11`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/bc70f9bc827f3089b1a0a135f6ea8c86f24812dbd2352ba57d8ca1e247edc6a6.s`; SHA256 `bc70f9bc827f3089b1a0a135f6ea8c86f24812dbd2352ba57d8ca1e247edc6a6`.
- `b512_c13`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/fa44c06ad41242d16b63fb6e2e9e523749252beae056256c8633a2c69ba42445.s`; SHA256 `fa44c06ad41242d16b63fb6e2e9e523749252beae056256c8633a2c69ba42445`.
- `b512_c14`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/78f4454b845c2f855b2a046108ac0836b5edbfbb8022a196fd1fc72145bc3da3.s`; SHA256 `78f4454b845c2f855b2a046108ac0836b5edbfbb8022a196fd1fc72145bc3da3`.
- `b512_c15`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/512_5120_1152-exp_n512c_c3_25056c.s`; SHA256 `9ebd2ce08abe34edc50a57458976bd538bc4f01889458291267945a13f69eb7b`.
- `b512_c16`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/512_5120_1152-exp_n512c_s10d3eb_69f8a9.s`; SHA256 `dc7190412f398df21eceec1193956f94bf0c3004052a5c031052be8ad1ec0905`.
- `b512_c17`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/1a705b85b59c7b7b2651ed3969c2cd27b97910862c07ba695786198e839e2068.s`; SHA256 `1a705b85b59c7b7b2651ed3969c2cd27b97910862c07ba695786198e839e2068`.
- `b512_c18`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/87655898e5138db4ffc337b6277b9c8908317150d822425f73f52210d10ad1bd.s`; SHA256 `87655898e5138db4ffc337b6277b9c8908317150d822425f73f52210d10ad1bd`.
- `cont512_a1`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/1f63eaf2db7989be70259c85d05dced66af9647200e0a6f16c35a5a96ff88478.s`; SHA256 `1f63eaf2db7989be70259c85d05dced66af9647200e0a6f16c35a5a96ff88478`.
- `cont512_a2`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/3a46337a722effd1fff5afa182a34bc4171b255fecaf90ac546849d64e6378e2.s`; SHA256 `3a46337a722effd1fff5afa182a34bc4171b255fecaf90ac546849d64e6378e2`.
- `cont512_a3`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/cd785efe0cd7b6a3ec868b1c1505a4d66f445b0de0b6a25378be677a646303ad.s`; SHA256 `cd785efe0cd7b6a3ec868b1c1505a4d66f445b0de0b6a25378be677a646303ad`.
- `cont512_a4`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/08edd6aafd842a8be3cff60db3c16b7d4c7fdc65f1d504613ed9125a2ef279f7.s`; SHA256 `08edd6aafd842a8be3cff60db3c16b7d4c7fdc65f1d504613ed9125a2ef279f7`.
- `cont512_a5`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/21b5dd5a9d2780045baf4674224aaf357904a7abf6d2dd532d688f3d75107fcd.s`; SHA256 `21b5dd5a9d2780045baf4674224aaf357904a7abf6d2dd532d688f3d75107fcd`.
- `cont512_w5`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/be5f0b9e4fc1d81324bf3b9d17dd1caa75e9721b1a1869c5ac93e2f434f6e954.s`; SHA256 `be5f0b9e4fc1d81324bf3b9d17dd1caa75e9721b1a1869c5ac93e2f434f6e954`.
- `cont512_w5c`: `projects/hipblaslt/prototypes/mxfp8-proto/nt2048/base/512_5120_1152.s`; SHA256 `c9fc4db09339fbd2d46298cc8cd31e2b7048c3990a5f1ec486424e87080f55ca`.

Status-final SHA check: matches. Chain `c9fc4db09339fbd2d46298cc8cd31e2b7048c3990a5f1ec486424e87080f55ca`; status `c9fc4db09339fbd2d46298cc8cd31e2b7048c3990a5f1ec486424e87080f55ca`. Executable instructions equal with wait padding removed: `True`.

## M=1152 N=2048 K=5120

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipBLASLt default (`hipb_mm`) (MT96x128x128, 4 waves (`MIWaveGroup` [1,4]), PGR2, StreamK grid 192, no K split) | shipped library | 33.026 | — |
| `tuned-kernels`: FlyDSL's orientation, MT128x96x256, 4 waves (`MIWaveTile` [2,6], `MIWaveGroup` [4,1]), PGR2, grid 198 ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/2048_5120_1152-n2048b-original-chain_base.s)) | TensileLite, existing parameters | 28.441 | -4.579 |
| + `preshuffle-to-registers`: weights one K tile ahead in 2 register buffers (FlyDSL `bd2`: 2 tiles ahead in 3) ([kernel](kernels/exact/9ad401aff30f390922d63e2fa0d4f4b7e81fa56e0d907b74d31f41b2f64c37f8.s)) | hand-patched assembly | 27.357 | -1.084 |
| + `load-spread`: one global load after each MFMA instead of back to back ([kernel](kernels/exact/e4035960296f900743d6da5f357a77f9d5d5379d1626f20e978e43e71d44a204.s)) | hand-patched assembly | 27.771 | +0.415 |
| + `lean-epilogue` ([kernel](kernels/exact/0db9e628f3fde14d735735157fa56934fdcf17143348744c081842341aa2247f.s)) | hand-patched assembly | 27.782 | +0.018 |
| + `wide-output-store`: lane swap (`v_permlane16_swap`) pairs the wave's two 16-row subtiles, 6 × 16-byte stores per lane instead of 12 × 8-byte ([kernel](kernels/exact/2e7d9d57befb8b5b061ceaf48f034b0934508cd06f73f6b11de6bfc559d2bc18.s)) | hand-patched assembly | 27.140 | -0.637 |
| + `direct-epilogue-entry`: lean store entered straight from the last K iteration (no tail-loop, GSU or post-loop path selection, no epilogue kernel-argument loads or guards, alpha = 1 assumed), last token tile clipped by the output buffer bounds ([kernel](kernels/exact/75a91a2bb3f46c508c76caa89dea5b365b1d2ebb10d7c1dd34e79e4a7f0cf679.s)) | hand-patched assembly | 26.771 | -0.355 |
| + `whole-line-output-store` (replaces the lane swap): tile staged in LDS, every store instruction writes 4 whole 256-byte token rows (FlyDSL's `store_tile`) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/2048_5120_1152-exp_n2048b_ds_6c8e48.s)) | hand-patched assembly | 26.547 | -0.245 |
| + `prefetch-lookahead`: K loop re-emitted with one barrier per K tile, weights 2 K tiles ahead in 3 register buffers (FlyDSL `bd2`), activations in a 2-stage LDS ring read one tile ahead, per-tile scales as generated ([kernel](kernels/exact/877dab542bc3abb3e4087599fbfd4c6fa2ac215913b6911ced1344876d5b459c.s)) | hand-written loop (assembly) | 25.080 | -1.449 |
| + `scale-preload`: whole-K scale panels in LDS, per-tile scale loads removed ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/2048_5120_1152-exp_n2048b_e2d_36b36f.s)) | hand-written loop | 24.764 | -0.322 |
| + `lds-ring`: 3 activation stages, loads 3 tiles ahead of the MFMAs (FlyDSL `nb3`) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/2048_5120_1152-exp_n2048b_e3_36b36f.s)) | hand-written loop | 24.656 | -0.108 |
| + `specialized-prologue`: generic prologue (~4030 cycles to the first load) replaced by closed-form setup (~870 cycles), first two weight K tiles issued first ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/2048_5120_1152-exp_n2048b_e3ws_e25ec4.s)) | hand-patched assembly | 23.420 | -1.235 |
| + `lds-ring`: 4 activation stages (was 3); scale panels and output staging moved up, LDS 160 KB ([kernel](kernels/exact/d4b592263589c183bcda788cd520b1b2f9a2d7c525e7a083710b62b7f8ee6394.s)) | hand-written loop | 23.429 | -0.015 |
| + `load-spread` completed: the 14–20 loads of each K tile spread evenly over its 24 MFMAs (was one load per MFMA from the first MFMA) ([kernel](kernels/exact/ae242a046fd817153edbb504034981077e6cbf5c1ca3000228777e8c8561d4ee.s)) | hand-written loop | 23.226 | -0.186 |
| + `wide-row-activation-copies`: 6 copies per wave of 4 token rows × the whole 256-byte K tile, instead of 8 rows × the generated layout's 128-byte K halves ([kernel](kernels/exact/e404e789b457decbf1c76f8b4ff36ad146154010008cf131c6661c94bc572d48.s)) | hand-written loop | 22.910 | -0.328 |
| + `copy-issue-order`: weight loads before the activation copies within the spread (FlyDSL's weights-first order) ([kernel](kernels/exact/d2246c3fa1c143dcd45b7ab6c52ccf7cf730645500801e8004f4eddcf78e81ae.s)) | hand-written loop | 22.659 | -0.244 |
| + `AIHPBLAS-5999-compact-scales`: weight scales from the compact 32×32 tensor ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/nt2048/base/2048_5120_1152.s)) | hand-written loop | 22.326 | -0.333 |
| + `output-store-hint`: non-temporal output stores ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/nt2048/kernels/2048_5120_1152-nt.s)) | hand-written loop | 21.343 | -0.997 |
| FlyDSL (vLLM config), [kernel source](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) | AITER shipped config | 26.024 | — |

hipBLASLt default: 33.026 µs. Final vs FlyDSL paired Δ: -4.681 µs. Largest run-to-run spread of paired Δ: 0.126 µs. Accepted orders: 3; sacrificial-copy spread: 0.064 µs.

Exact timed sources:

- FlyDSL: `aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py` at AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8; SHA256 `d19e95821d1fea6ad6967820f66f0849153f15e2cd45017b44595ad8817169df`.
- `prod`: `prod=plain:prod:0:0`; SHA256 `10df5c1436357d046dc427cb6f548fc598721c4ee34c2d37789ed0af7ef99739`.
- `n2048b-original-chain_base`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/2048_5120_1152-n2048b-original-chain_base.s`; SHA256 `71408f7de5f0fd1cc4d18eb9ace8c47834ceb97221910ad4ac714aebd530e04a`.
- `n2048b-original-chain_Pdtv`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/9ad401aff30f390922d63e2fa0d4f4b7e81fa56e0d907b74d31f41b2f64c37f8.s`; SHA256 `9ad401aff30f390922d63e2fa0d4f4b7e81fa56e0d907b74d31f41b2f64c37f8`.
- `n2048b-original-chain_Psp`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/e4035960296f900743d6da5f357a77f9d5d5379d1626f20e978e43e71d44a204.s`; SHA256 `e4035960296f900743d6da5f357a77f9d5d5379d1626f20e978e43e71d44a204`.
- `n2048b-original-chain_Pspl`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/0db9e628f3fde14d735735157fa56934fdcf17143348744c081842341aa2247f.s`; SHA256 `0db9e628f3fde14d735735157fa56934fdcf17143348744c081842341aa2247f`.
- `n2048b-original-chain_Px4`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/2e7d9d57befb8b5b061ceaf48f034b0934508cd06f73f6b11de6bfc559d2bc18.s`; SHA256 `2e7d9d57befb8b5b061ceaf48f034b0934508cd06f73f6b11de6bfc559d2bc18`.
- `n2048b-final1_d`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/75a91a2bb3f46c508c76caa89dea5b365b1d2ebb10d7c1dd34e79e4a7f0cf679.s`; SHA256 `75a91a2bb3f46c508c76caa89dea5b365b1d2ebb10d7c1dd34e79e4a7f0cf679`.
- `n2048b-final1_ds`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/2048_5120_1152-exp_n2048b_ds_6c8e48.s`; SHA256 `95a22a502bf1d43197e5b2a77eccd3d238ba78953e013414f3ed7426c8de3559`.
- `n2048b-final1_e2t`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/877dab542bc3abb3e4087599fbfd4c6fa2ac215913b6911ced1344876d5b459c.s`; SHA256 `877dab542bc3abb3e4087599fbfd4c6fa2ac215913b6911ced1344876d5b459c`.
- `n2048b-final1_e2d`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/2048_5120_1152-exp_n2048b_e2d_36b36f.s`; SHA256 `a2c6304d6077a5177993f2a09a7e13778ef9cc475ceda1f3ce85ebfa4763682a`.
- `n2048b-final1_e3`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/2048_5120_1152-exp_n2048b_e3_36b36f.s`; SHA256 `18961e867e423d8c310fa7b06324b0b87b1355217cbbb5476f64ba891981d3fb`.
- `n2048b-final1_e3ws`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/2048_5120_1152-exp_n2048b_e3ws_e25ec4.s`; SHA256 `7fcee223d58dec16a2b811e5008b38ea7bbe1724b78db39b01e949d8498a097e`.
- `rotgap-timex1-chain-n2048_b2`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/d4b592263589c183bcda788cd520b1b2f9a2d7c525e7a083710b62b7f8ee6394.s`; SHA256 `d4b592263589c183bcda788cd520b1b2f9a2d7c525e7a083710b62b7f8ee6394`.
- `rotgap-timex1-chain-n2048_c7`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/ae242a046fd817153edbb504034981077e6cbf5c1ca3000228777e8c8561d4ee.s`; SHA256 `ae242a046fd817153edbb504034981077e6cbf5c1ca3000228777e8c8561d4ee`.
- `widerow-JN-fwd_w1`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/e404e789b457decbf1c76f8b4ff36ad146154010008cf131c6661c94bc572d48.s`; SHA256 `e404e789b457decbf1c76f8b4ff36ad146154010008cf131c6661c94bc572d48`.
- `widerow-JN-fwd_w1f`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/d2246c3fa1c143dcd45b7ab6c52ccf7cf730645500801e8004f4eddcf78e81ae.s`; SHA256 `d2246c3fa1c143dcd45b7ab6c52ccf7cf730645500801e8004f4eddcf78e81ae`.
- `widerow-JN-fwd_w1fc`: `projects/hipblaslt/prototypes/mxfp8-proto/nt2048/base/2048_5120_1152.s`; SHA256 `fec54abad15ef6daab4d41132b4d550fded78fa7e7811f6307d339df39944c3c`.
- `nt2048-r1-2048_5120_1152_nt`: `projects/hipblaslt/prototypes/mxfp8-proto/nt2048/kernels/2048_5120_1152-nt.s`; SHA256 `67bf76bab8b1a375c2832a5694924de4b8ee88c18637be2cc08db794fde03140`.

Status-final SHA check: matches. Chain `67bf76bab8b1a375c2832a5694924de4b8ee88c18637be2cc08db794fde03140`; status `67bf76bab8b1a375c2832a5694924de4b8ee88c18637be2cc08db794fde03140`. Executable instructions equal with wait padding removed: `True`.

## M=1792 N=32 K=5120

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipBLASLt default (`hipb_mm`) (MT64x64x256, PGR1) | shipped library | 16.567 | — |
| `tuned-kernels`: MT32x32x512, 1 wave, PGR2, NTA4, grid 56 (no K split) ([kernel](kernels/exact/786a11a2e2a582149b46a67557fc67b7252863e8b59b69582d9b1120538e073d.s)) | TensileLite, existing parameters | 11.378 | -5.187 |
| Chain base, replaces the tuned kernel (`streamk-grid`): MT32x32x256, 1 wave, PGR2, NTA4, grid 224 (4-way split K), uniform summation order off ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/s4096/kernels/d256p2n4.s)) | TensileLite + runtime setting | 11.194 | -0.183 |
| + `last-arrival-splitk`: 4-way split-K reduction ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_reduce.s)) | hand-patched assembly | 9.350 | -1.855 |
| + `early-partial-store` + `parallel-reload` ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_early.s)) | hand-patched assembly | 8.306 | -1.049 |
| + `xcd-grouping` ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_xcd.s)) | hand-patched assembly | 8.199 | -0.095 |
| + `prologue-trim` ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_fast.s)) | hand-patched assembly | 7.712 | -0.487 |
| + `lds-ring`: 3-stage LDS ring ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_ring.s)) | hand-patched assembly | 6.996 | -0.715 |
| + `lean-epilogue` ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_lean.s)) | hand-patched assembly | 6.439 | -0.554 |
| + `AIHPBLAS-5998-preshuffle`: preshuffled weights (COL16_4R16) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_p.s)) | hand-patched assembly | 6.433 | -0.010 |
| + `preshuffle-to-registers`: 4 register buffers (the M=1152 N=32 K=5120 kernel); timed alongside the rows below, not paired with the row above ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-m1792_dtv4.s)) | hand-patched assembly | 6.322 | -0.113 |
| + `specialized-prologue` + `direct-epilogue-entry` ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-m1792_sp.s)) | hand-patched assembly | 5.770 | -0.552 |
| + `kernarg-preload-loads` (beyond FlyDSL) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-m1792_kp.s)) | hand-patched assembly | 5.468 | -0.311 |
| + partial-store-scope + staged-packed-sum + scale-preload: device-scope arrival, staged sums, scale panels, plain partial stores ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-nt1792_final.s)) | hand-patched assembly | 5.028 | -0.439 |
| + `output-store-hint`: non-temporal partial stores (output stores stay non-temporal) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-nt1792_p-alt.s)) | hand-patched assembly | 5.039 | +0.005 |
| FlyDSL (vLLM config), [kernel source](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) | AITER shipped config | 6.138 | — |

hipBLASLt default: 16.567 µs. Final vs FlyDSL paired Δ: -1.098 µs. Largest run-to-run spread of paired Δ: 0.299 µs. Accepted orders: 3; sacrificial-copy spread: 0.010 µs.

Exact timed sources:

- FlyDSL: `aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py` at AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8; SHA256 `d19e95821d1fea6ad6967820f66f0849153f15e2cd45017b44595ad8817169df`.
- `prod`: `prod=plain:prod:0:0`; SHA256 `10df5c1436357d046dc427cb6f548fc598721c4ee34c2d37789ed0af7ef99739`.
- `inits1792_tuned`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/786a11a2e2a582149b46a67557fc67b7252863e8b59b69582d9b1120538e073d.s`; SHA256 `786a11a2e2a582149b46a67557fc67b7252863e8b59b69582d9b1120538e073d`.
- `inits1792_base`: `projects/hipblaslt/prototypes/mxfp8-proto/s4096/kernels/d256p2n4.s`; SHA256 `36f53c53f7bdd1b72fbd1add57022de6991541e7f832c8cc35310e6c6b1393dc`.
- `inits1792_reduce`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_reduce.s`; SHA256 `a253c3c17793af9034747c62428df5d5a7c8c49d83339670ccd973d59d053b3f`.
- `inits1792_early`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_early.s`; SHA256 `7b5483008439a5d3b429a2c922ff31dec75a536c0dfb840f3a5ed9a3572c6ac7`.
- `inits1792_xcd`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_xcd.s`; SHA256 `a2e38d694e2c719fa07cc8f468acab996ec86f02baf9a5b087ebb926329ce314`.
- `inits1792_fast`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_fast.s`; SHA256 `0810d26bc4ebc089cd31dd1cf0f59fe4082d1ea81670dfee44bff015215f7d8d`.
- `inits1792_ring`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_ring.s`; SHA256 `dc30ee0854f0de02408ffcd803b5bd84e81f351c2e1dd8da246edbc3221b953e`.
- `inits1792_lean`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_lean.s`; SHA256 `587ca02eec7af416e410dd83714a5398f503d22933120b932082173dc65ad326`.
- `inits1792_p`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-inits1792_p.s`; SHA256 `374b692c2362a15ccdca1aa81ba1dc7066804ddd443b88e5b540b66823b9872f`.
- `m1792_dtv4`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-m1792_dtv4.s`; SHA256 `5ea048c180d0655bce20baa8e5e412739ec45ecabe566856a8d1156f4c1f2a43`.
- `m1792_sp`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-m1792_sp.s`; SHA256 `9e9d7699ec2e26fa2500e28b9f4e5afd0d03f304e2cccc007fe87f3659829ad1`.
- `m1792_kp`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-m1792_kp.s`; SHA256 `5559040fb8a4f0427da34ebadcd04896127e9eadc8a1e1e448085a6fa2c14771`.
- `nt1792_final`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-nt1792_final.s`; SHA256 `e8d0050d654231e20dc4ccc0364b479243a05422fc60287bd704fe4ce34b8432`.
- `nt1792_p-alt`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_5120_1792-nt1792_p-alt.s`; SHA256 `6dd88f0dde207f32fa1e79093c369c84fd5b7abeea6dfa466017fd138a9ad3ee`.

Status-final SHA check: MISMATCH. Chain `6dd88f0dde207f32fa1e79093c369c84fd5b7abeea6dfa466017fd138a9ad3ee`; status `ce23b7723bd80afe7ce1e145f726825bb7640213cdd8d93faece5e496d24eefc`. Executable instructions equal with wait padding removed: `False`.

Additional status-table kernel r512fix/hazard-finals/32_5120_1792.s: 5.101 µs; paired Δ vs nt1792_final: +0.083 µs. The complete executable difference is retained in results.json.

## M=4096 N=128 K=1280

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipBLASLt default (`hipb_mm`) (MT64x64x256, 4 waves, PGR1, NTA4, grid 128) | shipped library | 10.114 | — |
| `tuned-kernels`: MT32x64x256, 2 waves along tokens (`MIWaveTile` [2,2], `MIWaveGroup` [1,2]), PGR2, NTA4, grid 256 (best of a 32-kernel sweep) | TensileLite, existing parameters | 7.482 | -2.631 |
| Chain base: FlyDSL's 2-wave register-weight tile: MT32x64x256, `MIWaveTile` [1,4], `MIWaveGroup` [2,1], each wave 16 weight rows × 64 tokens, NTA4, grid 256 | TensileLite + even-`MIWaveTile` rule lifted | 7.625 | +0.132 |
| + `specialized-prologue` fast path bundling `preshuffle-to-registers` (3 K tiles ahead), `lds-ring` (all 5 activation/scale K tiles in LDS), `lds-read-prefetch`, `prologue-trim` and `lean-epilogue` (four 8-byte stores per lane) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/bounds-fixed/128_1280_4096-m4096n128_c3_fp.s)) | hand-patched assembly | 5.662 | -1.962 |
| + `kernarg-preload-loads` (beyond FlyDSL): weight K tiles 0–2 issued before the kernel-argument wait ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/bounds-fixed/128_1280_4096-m4096n128_c4_kpl.s)) | hand-patched assembly | 5.370 | -0.297 |
| + `AIHPBLAS-5999-compact-scales`: weight scales from the compact 32×32 tensor FlyDSL reads, one 40-byte LDS panel per wave ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/bounds-fixed/128_1280_4096-m4096n128_c5_cs.s)) | hand-patched assembly | 5.377 | +0.007 |
| + `scale-preload`: whole-K token-scale panels (2 × 1280 B) in LDS ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_1280_4096-m4096n128_c6_sp.s)) | hand-patched assembly | 5.387 | +0.010 |
| + `output-store-hint`: plain BF16 output stores (the generated kernel stores non-temporal; FlyDSL's are plain) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_1280_4096-m4096n128_c7_st.s)) | hand-patched assembly | 5.278 | -0.105 |
| + `epilogue-trim`: alpha = 1 launch guard, accumulators in VGPRs, fewer wait states ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_1280_4096-m4096n128_c8_ep.s)) | hand-patched assembly | 5.178 | -0.103 |
| + `mfma-lds-interleave`: each MFMA waits only for its own LDS operands, scales read first ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_1280_4096-m4096n128_c9_lg.s)) | hand-patched assembly | 5.136 | -0.041 |
| + `weight-sharing-xcd-map`: both 64-token tiles of a 32-row weight block on one XCD (FlyDSL's tuned `_xcd` map does the same; its best config does not) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_1280_4096-m4096n128_c10_xm.s)) | hand-patched assembly | 4.414 | -0.723 |
| + `wide-output-store`: lanes l and l ^ 16 swap halves (`v_permlane16_swap_b32`), 2 × 16-byte stores per lane instead of 4 × 8-byte ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_1280_4096-m4096n128_c11_ws.s)) | hand-patched assembly | 4.320 | -0.092 |
| + `lds-read-interleave` (FlyDSL's form of `lds-read-prefetch`): K tile t+1's LDS reads spread over tile t's MFMAs, one group after each ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_1280_4096-m4096n128_c12_fin.s)) | hand-patched assembly | 4.267 | -0.053 |
| FlyDSL (vLLM config), [kernel source](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) | AITER shipped config | 5.071 | — |

hipBLASLt default: 10.114 µs. Final vs FlyDSL paired Δ: -0.805 µs. Largest run-to-run spread of paired Δ: 0.046 µs. Accepted orders: 3; sacrificial-copy spread: 0.005 µs.

Exact timed sources:

- FlyDSL: `aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py` at AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8; SHA256 `d19e95821d1fea6ad6967820f66f0849153f15e2cd45017b44595ad8817169df`.
- `prod`: `prod=plain:prod:0:0`; SHA256 `10df5c1436357d046dc427cb6f548fc598721c4ee34c2d37789ed0af7ef99739`.
- `m4096n128_gb2d256n4`: `m4096n128_gb2d256n4=plain:prod:0:0:cap=/prototypes/round7/m4096n128/results/cap/gb2d256n4`; SHA256 `f8b3b1e4be8ad62ad5902394dc6ce1c9a30203dc4b48d49d85532a0b101c01c9`.
- `m4096n128_ga2d256n4`: `m4096n128_ga2d256n4=plain:prod:0:0:cap=/prototypes/round7/m4096n128/results/cap/ga2d256n4`; SHA256 `8c3f1dd76ae3f91e7e68f4e10238c9f2d95d5e550fbda41052b3df9a2e15d83d`.
- `m4096n128_c3_fp`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/bounds-fixed/128_1280_4096-m4096n128_c3_fp.s`; SHA256 `cd65de6466383eff1fabef945d6cc3d6c7bb28e1afa357166b113d11f9d38280`.
- `m4096n128_c4_kpl`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/bounds-fixed/128_1280_4096-m4096n128_c4_kpl.s`; SHA256 `5121fa819e1b85d800edd14d21cc167957c24c88b0eafaba20a0eddeab66b900`.
- `m4096n128_c5_cs`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/bounds-fixed/128_1280_4096-m4096n128_c5_cs.s`; SHA256 `5fa7effa54284006f34492b3bafed130526498d32a3c040aecce72c740e267d1`.
- `m4096n128_c6_sp`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_1280_4096-m4096n128_c6_sp.s`; SHA256 `37784fa464fb56ccc767eb9fe9c6c0798b07e600a9a4457c82780fd92ddb0424`.
- `m4096n128_c7_st`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_1280_4096-m4096n128_c7_st.s`; SHA256 `41239f1cd5413921bbefc0b8c118d4f32aaf7184e7faf628426156fdbc349ad8`.
- `m4096n128_c8_ep`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_1280_4096-m4096n128_c8_ep.s`; SHA256 `2904cefd06eb56e99417adee7b560dcdbd9ffc452c3c1bb45a755674fce0825c`.
- `m4096n128_c9_lg`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_1280_4096-m4096n128_c9_lg.s`; SHA256 `938109d57428c3bf5b5d551e16574cd77b133e7509db154b76c5ee782047ba00`.
- `m4096n128_c10_xm`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_1280_4096-m4096n128_c10_xm.s`; SHA256 `cbf405c4ed97d9a21fc4c7fb24ef9c212f87339616e78d9aece2e63a25fed38b`.
- `m4096n128_c11_ws`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_1280_4096-m4096n128_c11_ws.s`; SHA256 `4449d061e6db337d1dfac092fded350d1fecbc40f7e96842834b14fc70e48434`.
- `m4096n128_c12_fin`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/128_1280_4096-m4096n128_c12_fin.s`; SHA256 `b0c2057798878039f7fecad140c4ee975be2d3882d9df162eaf43ba11cef14b9`.

Status-final SHA check: MISMATCH. Chain `b0c2057798878039f7fecad140c4ee975be2d3882d9df162eaf43ba11cef14b9`; status `2e1e488b30678851a04c10713f36cbed07fece0b0a4fe173d16a898bb5017fa8`. Executable instructions equal with wait padding removed: `True`.

## M=5120 N=32 K=2048

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipBLASLt default (`hipb_mm`) (MT64x64x256, 8 waves, grid 64) | shipped library | 11.920 | — |
| `tuned-kernels`: MT32x32x512, 1 wave (`MIWaveTile` [2,2]), PGR2, NTA4, grid 160 (best of a 7-kernel sweep) | TensileLite, existing parameters | 7.638 | -4.280 |
| Chain base: FlyDSL's 2-wave tile (`w1x2`): MT32x32x256, `MIWaveTile` [1,2], `MIWaveGroup` [2,1], NTA4, grid 160 | TensileLite + even-`MIWaveTile` rule lifted | 8.345 | +0.707 |
| + `specialized-prologue` fast path bundling `preshuffle-to-registers` (3 K tiles ahead), `lds-ring` (all 8 activation/scale K tiles in LDS, as FlyDSL's `nb5` of 512-K stages), `lds-read-prefetch`, `prologue-trim` and `lean-epilogue` ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_2048_5120-s5120_c1_fp.s)) | hand-patched assembly | 5.087 | -3.248 |
| + `kernarg-preload-loads` (beyond FlyDSL): 3 weight K tiles issued before the kernel-argument wait ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_2048_5120-s5120_c2_kpl.s)) | hand-patched assembly | 4.880 | -0.208 |
| + `AIHPBLAS-5999-compact-scales`: weight scales from the compact 32×32 tensor, one 64-byte LDS panel per wave ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_2048_5120-s5120_c3_cs.s)) | hand-patched assembly | 4.809 | -0.071 |
| + `scale-preload`: whole-K token-scale panel (2 KB) in two LDS-DMA loads ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_2048_5120-s5120_c4_sp.s)) | hand-patched assembly | 4.772 | -0.041 |
| + `output-store-hint`: plain BF16 output stores (FlyDSL's are plain) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_2048_5120-s5120_c5_st.s)) | hand-patched assembly | 4.723 | -0.049 |
| + `epilogue-trim`: alpha = 1 launch guard, accumulators in VGPRs, fewer wait states ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_2048_5120-s5120_c6_ep.s)) | hand-patched assembly | 4.652 | -0.068 |
| + `mfma-lds-interleave`: one partial `lgkmcnt` wait per MFMA, scales read first ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_2048_5120-s5120_c7_lg.s)) | hand-patched assembly | 4.649 | -0.003 |
| + `prefetch-lookahead`: 2 weight K tiles before the kernel-argument wait, weights 4 K tiles ahead (was 3 and 3; FlyDSL's `bd2` of 512-K tiles also keeps 4 of our tiles ahead) ([kernel](kernels/exact/722ebf7ebad665893408413d6d0569974bb1c23e993b85efb34731c5e9a14a9f.s)) | hand-patched assembly | 4.600 | -0.049 |
| + `activation-lookahead` (beyond FlyDSL): activation K tiles 0–5 in the prologue, tiles 6 and 7 issued at the waits of K tiles 0 and 1 ([kernel](kernels/exact/82cc679d7a382cbf512e088e57983d081bb497744bf34f4953aff1797c126625.s)) | hand-patched assembly | 4.513 | -0.087 |
| + `cross-tile-lds-prefetch`: K tile t+1's `vmcnt` wait, barrier and LDS reads before K tile t's MFMAs ([kernel](kernels/exact/8c839dd30a11d77eb4634f67985848103bec7dd8e57d7c57521d5e0c0cf26667.s)) | hand-patched assembly | 4.494 | -0.019 |
| FlyDSL (vLLM config), [kernel source](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) | AITER shipped config | 4.647 | — |

hipBLASLt default: 11.920 µs. Final vs FlyDSL paired Δ: -0.153 µs. Largest run-to-run spread of paired Δ: 0.158 µs. Accepted orders: 3; sacrificial-copy spread: 0.005 µs.

Exact timed sources:

- FlyDSL: `aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py` at AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8; SHA256 `d19e95821d1fea6ad6967820f66f0849153f15e2cd45017b44595ad8817169df`.
- `prod`: `prod=plain:prod:0:0`; SHA256 `10df5c1436357d046dc427cb6f548fc598721c4ee34c2d37789ed0af7ef99739`.
- `s5120_t512n4p2`: `s5120_t512n4p2=plain:prod:0:0:cap=/prototypes/round7/s5120/results/cap/t512n4p2`; SHA256 `94e7a7d5a7c6b602cea272d89d26d8488c9bf77ff7982baae6e9f3b1c9e03945`.
- `s5120_w2n4`: `s5120_w2n4=plain:prod:0:0:cap=/prototypes/round7/s5120/results/cap/w2n4`; SHA256 `42fde92934575e24c76205854e3ea640d5c89c4e157f6c3bfac9e8ff3dd472cc`.
- `s5120_c1_fp`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_2048_5120-s5120_c1_fp.s`; SHA256 `9b0212a6b99ba2cbdddfbe7d35f287d9f5459b1902c3fc47fa9f26bf392e8789`.
- `s5120_c2_kpl`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_2048_5120-s5120_c2_kpl.s`; SHA256 `d0a1d4a7a0e01c4ce8ed0f1358063d1157f074c011f556694e422f40e3486249`.
- `s5120_c3_cs`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_2048_5120-s5120_c3_cs.s`; SHA256 `7c28c6298c6c2d0cdcb0a1971d4b09335a6a804d09b90076ade130e0d834f3eb`.
- `s5120_c4_sp`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_2048_5120-s5120_c4_sp.s`; SHA256 `19ffb793a557cb365c287d5d2c20c0ed28c3466ea1e1cbde4ea150c376adf93d`.
- `s5120_c5_st`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_2048_5120-s5120_c5_st.s`; SHA256 `b1d784b4a14d6ac3c76136003116ada017c65dba4a4507055a864325cdc2e0ea`.
- `s5120_c6_ep`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_2048_5120-s5120_c6_ep.s`; SHA256 `0e5da94e31dfd19256915ae9e8a191236cf9f52122a05fbe40e85d615c86c4b2`.
- `s5120_c7_lg`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_2048_5120-s5120_c7_lg.s`; SHA256 `5cae34c6a6060ee3f855278857397172855637ea9c4886a5c1e597c4178458ca`.
- `short5120_base`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/722ebf7ebad665893408413d6d0569974bb1c23e993b85efb34731c5e9a14a9f.s`; SHA256 `722ebf7ebad665893408413d6d0569974bb1c23e993b85efb34731c5e9a14a9f`.
- `short5120_alook`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/82cc679d7a382cbf512e088e57983d081bb497744bf34f4953aff1797c126625.s`; SHA256 `82cc679d7a382cbf512e088e57983d081bb497744bf34f4953aff1797c126625`.
- `short5120_xlds`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/8c839dd30a11d77eb4634f67985848103bec7dd8e57d7c57521d5e0c0cf26667.s`; SHA256 `8c839dd30a11d77eb4634f67985848103bec7dd8e57d7c57521d5e0c0cf26667`.

Status-final SHA check: matches. Chain `8c839dd30a11d77eb4634f67985848103bec7dd8e57d7c57521d5e0c0cf26667`; status `8c839dd30a11d77eb4634f67985848103bec7dd8e57d7c57521d5e0c0cf26667`. Executable instructions equal with wait padding removed: `True`.

## M=25600 N=32 K=6144

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipBLASLt default (`hipb_mm`) (Origami: MT128x32x256, 4 waves (`MIWaveTile` [2,2], `MIWaveGroup` [4,1]), PGR1, NTA4, grid 200, no K split) | shipped library | 39.229 | — |
| `tuned-kernels`: same tile, PGR2 (best of a 14-kernel sweep) ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/s25600/kernels/gen-pgr2.s)) | TensileLite, existing parameters | 32.873 | -6.356 |
| + `lds-ring`: 3-stage LDS ring, 2 tiles ahead ([kernel](kernels/exact/53ef75097fa03455349232976a7adf59b65e7d6c6a7490e161e2775ec8c459f8.s)) | hand-patched assembly | 32.388 | -0.511 |
| + `AIHPBLAS-5998-preshuffle`: preshuffled weights (COL16_4R16) through the ring ([kernel](kernels/exact/8e44f09fc2d06368304067195be1c44417bd5cee46a432e1e126e82cee637b2b.s)) | hand-patched assembly | 32.296 | -0.092 |
| + `preshuffle-to-registers`: weights straight to registers 3 K tiles ahead (FlyDSL `bd3`), activations and scales in a 4-stage 16 KB LDS ring ([kernel](kernels/exact/13e142a285f6146dfaeb60aa813fd1c2bb81cd7019aa4ab417492a3f911cc85c.s)) | hand-patched assembly | 31.617 | -0.704 |
| + `lean-epilogue`: BF16 stored from the accumulators right after the last MFMA ([kernel](kernels/exact/4f11c00e068f254068b9d157f33be637326e56297dd5fa31d4139189649c40f8.s)) | hand-patched assembly | 31.287 | -0.353 |
| + `AIHPBLAS-5999-compact-scales`: one 192-byte panel of 32×32 weight scales per wave, loaded into LDS once ([kernel](kernels/exact/5bd8ed26dcb33690610e9d02e7f2df6ba9eb061f7d5f2ad6c179facc5ba609d1.s)) | hand-patched assembly | 30.763 | -0.490 |
| + `decoupled-weight-waits`: the per-tile barrier waits only for the activation tile, each wave waits for its own weights afterwards; activation scales loaded straight to a register ([kernel](kernels/exact/74f49aada47db3ce4ecfd35b83f889cf218e3feb3c40b2b3b079157e628c24f1.s)) | hand-patched assembly | 30.480 | -0.283 |
| + `prologue-trim`: first weight K tiles issued at kernel entry, ahead of the generic prologue ([kernel](kernels/exact/baf17f033a9030ada314dbe47d09c85608bbd466f7d2b0573bc10065e08bd19c.s)) | hand-patched assembly | 30.101 | -0.379 |
| + `scale-preload`: whole-K activation-scale panel (6 KB) loaded once per workgroup ([kernel](kernels/exact/8191714e6c27855401708b9fa9f274c22637f22d7c9e28509f482d313bc31693.s)) | hand-patched assembly | 30.153 | +0.065 |
| + `prefetch-lookahead`: activations 5 K tiles ahead in 6 × 8 KB LDS stages, weights 2 ahead in 3 register buffers (was 3 and 3; FlyDSL `nb8`, `bd3`) ([kernel](kernels/exact/b1e536adb59409c400cc18ee5c4887727a489fcef42033e27364f48b68af408e.s)) | hand-patched assembly | 29.303 | -0.850 |
| + `copy-issue-order`: FlyDSL's per-tile order, weights right after the barrier, activation copies after the LDS reads ([kernel](kernels/exact/84d75658ecb49fd698f511bafbee24d206b8c41114e37ae35f0a890c95df86b6.s)) | hand-patched assembly | 29.260 | -0.031 |
| + `whole-line-output-store`: tile staged in LDS, 16-byte chunks of whole 128-byte lines ([kernel](kernels/exact/dc4abb75a06735e70faf32e7770b04b8ab6c5e6b8089238bad1b990be5f2c5f5.s)) | hand-patched assembly | 28.850 | -0.522 |
| + `specialized-prologue` + `direct-epilogue-entry`: closed-form setup after the early weights, straight to the lean store with no argument guards ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_6144_25600-exp_s25600b_spro_bdf710.s)) | hand-patched assembly | 28.214 | -0.604 |
| + `load-spread`: each weight refill's second K half issued after the first K half's MFMAs ([kernel](https://github.com/rkayaith/rocm-libraries/blob/08f830abbe0aed5a2d584f6152bbde1fd5ba4963/projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_6144_25600-exp_s25600b_spread_11b2f7.s)) | hand-patched assembly | 28.126 | -0.108 |
| FlyDSL (vLLM config), [kernel source](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) | AITER shipped config | 28.522 | — |

hipBLASLt default: 39.229 µs. Final vs FlyDSL paired Δ: -0.397 µs. Largest run-to-run spread of paired Δ: 0.376 µs. Accepted orders: 3; sacrificial-copy spread: 0.091 µs.

Exact timed sources:

- FlyDSL: `aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py` at AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8; SHA256 `d19e95821d1fea6ad6967820f66f0849153f15e2cd45017b44595ad8817169df`.
- `prod`: `prod=plain:prod:0:0`; SHA256 `10df5c1436357d046dc427cb6f548fc598721c4ee34c2d37789ed0af7ef99739`.
- `n25600_tuned`: `projects/hipblaslt/prototypes/mxfp8-proto/s25600/kernels/gen-pgr2.s`; SHA256 `ddeb31ab3ecfc416fbcd357e7db340999e03069a77096fad9de5ef7e65f2f31e`.
- `n25600_ring3`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/53ef75097fa03455349232976a7adf59b65e7d6c6a7490e161e2775ec8c459f8.s`; SHA256 `53ef75097fa03455349232976a7adf59b65e7d6c6a7490e161e2775ec8c459f8`.
- `n25600_pre`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/8e44f09fc2d06368304067195be1c44417bd5cee46a432e1e126e82cee637b2b.s`; SHA256 `8e44f09fc2d06368304067195be1c44417bd5cee46a432e1e126e82cee637b2b`.
- `n25600_dtv3`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/13e142a285f6146dfaeb60aa813fd1c2bb81cd7019aa4ab417492a3f911cc85c.s`; SHA256 `13e142a285f6146dfaeb60aa813fd1c2bb81cd7019aa4ab417492a3f911cc85c`.
- `n25600_lean`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/4f11c00e068f254068b9d157f33be637326e56297dd5fa31d4139189649c40f8.s`; SHA256 `4f11c00e068f254068b9d157f33be637326e56297dd5fa31d4139189649c40f8`.
- `n25600_cs`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/5bd8ed26dcb33690610e9d02e7f2df6ba9eb061f7d5f2ad6c179facc5ba609d1.s`; SHA256 `5bd8ed26dcb33690610e9d02e7f2df6ba9eb061f7d5f2ad6c179facc5ba609d1`.
- `n25600_dec`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/74f49aada47db3ce4ecfd35b83f889cf218e3feb3c40b2b3b079157e628c24f1.s`; SHA256 `74f49aada47db3ce4ecfd35b83f889cf218e3feb3c40b2b3b079157e628c24f1`.
- `n25600_early`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/baf17f033a9030ada314dbe47d09c85608bbd466f7d2b0573bc10065e08bd19c.s`; SHA256 `baf17f033a9030ada314dbe47d09c85608bbd466f7d2b0573bc10065e08bd19c`.
- `n25600_spre`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/8191714e6c27855401708b9fa9f274c22637f22d7c9e28509f482d313bc31693.s`; SHA256 `8191714e6c27855401708b9fa9f274c22637f22d7c9e28509f482d313bc31693`.
- `n25600_look`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/b1e536adb59409c400cc18ee5c4887727a489fcef42033e27364f48b68af408e.s`; SHA256 `b1e536adb59409c400cc18ee5c4887727a489fcef42033e27364f48b68af408e`.
- `n25600_order`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/84d75658ecb49fd698f511bafbee24d206b8c41114e37ae35f0a890c95df86b6.s`; SHA256 `84d75658ecb49fd698f511bafbee24d206b8c41114e37ae35f0a890c95df86b6`.
- `n25600_wide`: `projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/dc4abb75a06735e70faf32e7770b04b8ab6c5e6b8089238bad1b990be5f2c5f5.s`; SHA256 `dc4abb75a06735e70faf32e7770b04b8ab6c5e6b8089238bad1b990be5f2c5f5`.
- `n25600_spro`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_6144_25600-exp_s25600b_spro_bdf710.s`; SHA256 `641422fb1bb737d10f11a20d9120696cfd7eeada4df08839dc00381095bd4a9b`.
- `n25600_spread`: `projects/hipblaslt/prototypes/mxfp8-proto/casefix/kernels/hazard-fixed/32_6144_25600-exp_s25600b_spread_11b2f7.s`; SHA256 `728ae1d43ded942a0cb870f1f1d272b11b1100829da3cf2ab4ba5b0f98ded2e7`.

Status-final SHA check: MISMATCH. Chain `728ae1d43ded942a0cb870f1f1d272b11b1100829da3cf2ab4ba5b0f98ded2e7`; status `efc9cd11d41ca899a43f5e69b56a8c7e37706fc66379fdb1919dacdb4054356d`. Executable instructions equal with wait padding removed: `True`.
