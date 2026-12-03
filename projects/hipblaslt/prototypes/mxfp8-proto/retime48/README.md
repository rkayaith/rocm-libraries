# retime48: 48-shape coverage with protected production timing order

The corrected three-order table has **45 wins, 3 ties and 0 losses** against the best of the previously selected named FlyDSL configuration and the tuned production call. Every shape has three accepted paired runs on physical GPU 6, with the same full activation/weight rotation and slot count as coverage. A win is Δ < −0.05 µs, a loss Δ > +0.05 µs, and the remaining shapes are ties. Δ always means ours − FlyDSL best, in µs.

PyTorch `Y[T,H2] = X[T,H1] @ W[H2,H1].T`; hipBLASLt descriptor **M=H2** (weight rows), **N=T** (tokens), **K=H1**. Inputs use MXFP8 E4M3 with UE8M0 scales (1×32 activation blocks, 32×32 weight blocks) and BF16 output. All numbers below are GEMM-only µs. Our rows are hand-written or hand-patched assembly launched with the captured hipBLASLt ABI; the `hipbmm` column is production `hipb_mm` through the directly linked hipBLASLt library.

## Results

Coverage previously reported 38 wins, 3 ties and 7 losses. This table keeps its kernel choice except seven newer requested finals: m1152big at M=1152 N=8192/16384 K=5120, m1792n128 at M=1792 N=128 K=5120, m4096mid at M=4096 N=512/2048 K=1280, and dec25600 at M=25600 N=1/4 K=6144. All other assembly is copied byte-for-byte from coverage's already validated hazard-padded kernels. No kernels were edited.

Losses: none.

Ties: M=5120 N=4 K=2048 (-0.044 µs); M=8192 N=4 K=1280 (-0.021 µs); M=5120 N=32 K=2048 (-0.037 µs).

`Change` is corrected Δ minus old coverage Δ. Old coverage ran on GPU 4 and this table on GPU 6; seven rows also change kernels. Therefore this column is a comparison of paired results across experiments, **not an isolated estimate of timer bias**. For the 41 unchanged kernels, the median change is +0.002 µs (range -19.763 to +4.948).


| M | N | K | hipbmm | FlyDSL tuned | FlyDSL best (config) | Ours (kernel) | Δ vs FlyDSL best median (range) | Old coverage Δ | Change |
|---:|---:|---:|---:|---:|---|---|---:|---:|---:|
| 1152 | 1 | 5120 | 5.103 | 4.621 | 4.621 (`tuned (production call)`) | 3.050 (`coverage/sk`) | -1.572 (-1.575 to -1.566) | -1.584 | +0.012 |
| 1792 | 1 | 5120 | 5.192 | 5.408 | 5.408 (`tuned (production call)`) | 3.469 (`coverage/sk`) | -1.939 (-1.965 to -1.910) | -2.032 | +0.093 |
| 4096 | 1 | 1280 | 4.005 | 2.896 | 2.896 (`tuned (production call)`) | 2.780 (`coverage/sk`) | -0.116 (-0.122 to -0.113) | -0.117 | +0.002 |
| 5120 | 1 | 2048 | 4.811 | 3.891 | 3.891 (`tuned (production call)`) | 3.702 (`coverage/sk8`) | -0.192 (-0.197 to -0.175) | -0.193 | +0.001 |
| 8192 | 1 | 1280 | 4.577 | 3.641 | 3.641 (`tuned (production call)`) | 3.550 (`coverage/sk8`) | -0.090 (-0.105 to -0.013) | -0.105 | +0.015 |
| 25600 | 1 | 6144 | 30.524 | 26.410 | 26.248 (`t16x128x512_w1x4_nb5_sk1_bd3_nt_xcd_sps`) | 25.079 (`dec25600/regepi`) | -1.169 (-1.261 to -1.090) | +1.148 | -2.317 |
| 1152 | 4 | 5120 | 5.386 | 4.859 | 4.859 (`tuned (production call)`) | 3.434 (`coverage/sk`) | -1.425 (-1.430 to -1.410) | -1.455 | +0.030 |
| 1792 | 4 | 5120 | 5.453 | 4.439 | 4.422 (`t16x16x512_w1x1_nb8_sk1_bd3_nt_sps`) | 3.857 (`coverage/sk`) | -0.566 (-0.567 to -0.559) | -0.493 | -0.072 |
| 4096 | 4 | 1280 | 4.039 | 3.102 | 3.060 (`t16x16x256_w1x1_nb6_sk1_nt_xcd_sps`) | 2.851 (`coverage/sk`) | -0.209 (-0.211 to -0.209) | -0.205 | -0.004 |
| 5120 | 4 | 2048 | 4.977 | 3.893 | 3.883 (`t16x32x128_w1x2_nb9_sk1_nt_sps / tuned (production call)`) | 3.839 (`coverage/sk8`) | -0.044 (-0.050 to -0.035) | -0.021 | -0.023 |
| 8192 | 4 | 1280 | 4.709 | 3.663 | 3.655 (`t16x32x128_w1x2_nb8_sk1_nt_sps`) | 3.633 (`coverage/sk8`) | -0.021 (-0.036 to +0.049) | +0.010 | -0.031 |
| 25600 | 4 | 6144 | 31.670 | 26.357 | 26.348 (`tuned (production call) / t16x128x512_w1x4_nb5_sk1_bd3_nt_xcd_sps`) | 25.391 (`dec25600/regepi`) | -0.918 (-0.998 to -0.782) | +4.693 | -5.611 |
| 1152 | 32 | 5120 | 16.679 | 5.617 | 5.545 (`t32x32x256_w2x2_nb4_sk5_nt_xcd`) | 4.620 (`coverage/s5ds`) | -0.907 (-0.940 to -0.866) | -0.871 | -0.036 |
| 1792 | 32 | 5120 | 16.721 | 6.112 | 6.112 (`tuned (production call)`) | 5.182 (`coverage/prsL`) | -0.945 (-0.996 to -0.907) | -0.957 | +0.012 |
| 4096 | 32 | 1280 | 9.158 | 3.671 | 3.618 (`t32x16x256_w1x1_nb6_sk1_bd3_nt_sps`) | 3.337 (`coverage/q1`) | -0.281 (-0.282 to -0.281) | -0.283 | +0.002 |
| 5120 | 32 | 2048 | 12.059 | 4.675 | 4.644 (`t32x32x512_w1x2_nb4_sk1_bd2_nt_sps`) | 4.607 (`coverage/w2`) | -0.037 (-0.039 to -0.034) | -0.038 | +0.001 |
| 8192 | 32 | 1280 | 9.248 | 4.342 | 4.342 (`tuned (production call)`) | 4.283 (`coverage/q2`) | -0.060 (-0.061 to -0.059) | -0.062 | +0.002 |
| 25600 | 32 | 6144 | 40.068 | 27.548 | 27.548 (`t32x128x256_w1x4_nb7_sk1_bd3_nt_xcd / tuned (production call)`) | 27.088 (`coverage/r8y`) | -0.305 (-0.805 to -0.161) | -0.615 | +0.309 |
| 1152 | 128 | 5120 | 18.710 | 8.100 | 7.884 (`t64x64x256_w2x2_nb4_sk4_nt`) | 5.695 (`coverage/m128c`) | -2.189 (-2.201 to -2.170) | -2.162 | -0.026 |
| 1792 | 128 | 5120 | 19.049 | 8.911 | 8.235 (`t64x64x256_w1x4_nb4_sk4_bd1_nt`) | 6.182 (`m1792n128/pq`) | -2.056 (-2.059 to -2.046) | +4.844 | -6.900 |
| 4096 | 128 | 1280 | 10.154 | 5.128 | 5.105 (`t64x32x128_w2x2_nb6_sk1`) | 4.290 (`coverage/x128`) | -0.818 (-0.820 to -0.813) | -0.816 | -0.002 |
| 5120 | 128 | 2048 | 12.948 | 7.363 | 7.361 (`tuned (production call) / t64x64x128_w2x2_nb5_sk1`) | 6.916 (`coverage/g64xb`) | -0.428 (-0.488 to -0.419) | -0.433 | +0.005 |
| 8192 | 128 | 1280 | 10.389 | 6.714 | 6.676 (`t64x64x128_w4x1_nb6_sk1`) | 5.731 (`coverage/g64xb`) | -0.936 (-0.952 to -0.926) | -0.945 | +0.010 |
| 25600 | 128 | 6144 | 47.226 | 42.676 | 42.422 (`t128x128x128_w1x4_nb4_sk1_bd2_nt / tuned (production call)`) | 40.202 (`coverage/l128`) | -2.219 (-3.414 to -1.629) | -2.438 | +0.218 |
| 1152 | 512 | 5120 | 25.798 | 12.498 | 12.443 (`t48x64x256_w1x4_nb9_sk1_bd2_xcd`) | 11.844 (`coverage/n512c`) | -0.600 (-0.627 to -0.584) | -0.583 | -0.018 |
| 1792 | 512 | 5120 | 26.147 | 15.957 | 15.740 (`t64x64x256_w1x4_nb5_sk1_bd2`) | 13.074 (`coverage/g64xb`) | -2.673 (-2.674 to -2.626) | -2.784 | +0.111 |
| 4096 | 512 | 1280 | 12.295 | 8.388 | 8.388 (`tuned (production call)`) | 6.358 (`m4096mid/n6`) | -2.032 (-2.048 to -2.004) | +0.483 | -2.514 |
| 5120 | 512 | 2048 | 17.276 | 13.365 | 13.365 (`tuned (production call)`) | 11.264 (`coverage/g128xb`) | -2.085 (-2.158 to -2.075) | -2.134 | +0.049 |
| 8192 | 512 | 1280 | 15.508 | 12.348 | 12.348 (`tuned (production call)`) | 10.164 (`coverage/g128xb`) | -2.190 (-2.229 to -2.145) | -2.297 | +0.107 |
| 25600 | 512 | 6144 | 98.984 | 93.230 | 93.230 (`tuned (production call)`) | 83.617 (`coverage/l512`) | -9.300 (-9.672 to -9.231) | -8.244 | -1.056 |
| 1152 | 2048 | 5120 | 33.155 | 24.372 | 24.353 (`t96x128x256_w1x4_nb5_sk1_bd2_xcd / tuned (production call)`) | 22.637 (`coverage/n2048b`) | -1.702 (-1.907 to -1.662) | -2.510 | +0.809 |
| 1792 | 2048 | 5120 | 36.995 | 32.300 | 32.300 (`tuned (production call) / t128x128x128_w4x2_nb3_sk1_xcd`) | 31.648 (`coverage/g128xb`) | -0.618 (-0.655 to -0.260) | -0.990 | +0.372 |
| 4096 | 2048 | 1280 | 21.468 | 18.869 | 18.597 (`t128x256x128_w1x4_nb3_sk1_bd2`) | 15.408 (`m4096mid/m7`) | -3.196 (-3.213 to -3.139) | +0.584 | -3.780 |
| 5120 | 2048 | 2048 | 30.719 | 33.182 | 33.182 (`tuned (production call)`) | 26.901 (`coverage/e8nt`) | -6.298 (-6.339 to -6.272) | -5.635 | -0.663 |
| 8192 | 2048 | 1280 | 32.794 | 30.171 | 30.100 (`tuned (production call) / 8w_4x4`) | 25.835 (`coverage/e8nt`) | -4.273 (-4.396 to -4.241) | -4.395 | +0.122 |
| 25600 | 2048 | 6144 | 361.939 | 351.025 | 341.829 (`8w_3x4`) | 312.629 (`coverage/e8pl`) | -28.961 (-29.394 to -28.262) | -23.325 | -5.636 |
| 1152 | 8192 | 5120 | 64.021 | 66.490 | 65.852 (`8w_2x4`) | 55.344 (`m1152big/c8_q`) | -10.474 (-10.953 to -10.146) | +18.354 | -28.827 |
| 1792 | 8192 | 5120 | 82.090 | 80.926 | 80.399 (`8w_1x4`) | 73.426 (`coverage/e8pl`) | -6.973 (-7.170 to -6.721) | -6.763 | -0.210 |
| 4096 | 8192 | 1280 | 61.441 | 59.793 | 59.793 (`tuned (production call)`) | 48.931 (`coverage/e8pl`) | -10.862 (-10.911 to -10.843) | -11.028 | +0.166 |
| 5120 | 8192 | 2048 | 108.486 | 104.270 | 104.121 (`mxpsh_w2_x4_sk1 / tuned (production call)`) | 98.453 (`coverage/e8pl`) | -5.830 (-5.885 to -5.359) | -4.555 | -1.275 |
| 8192 | 8192 | 1280 | 119.998 | 116.597 | 114.436 (`mxpsh_w2_x8_sk1`) | 96.997 (`coverage/e8pl`) | -17.201 (-17.485 to -16.991) | -17.791 | +0.590 |
| 25600 | 8192 | 6144 | 1264.962 | 1204.589 | 1204.589 (`tuned (production call)`) | 1114.508 (`coverage/e8g3200`) | -90.081 (-91.397 to -86.954) | -92.087 | +2.006 |
| 1152 | 16384 | 5120 | 123.295 | 123.486 | 121.602 (`t128x192x128_w1x4_nb2_sk1_bd1_xcd`) | 98.777 (`m1152big/c16_q`) | -22.826 (-23.051 to -22.156) | +26.443 | -49.268 |
| 1792 | 16384 | 5120 | 160.062 | 155.757 | 155.749 (`8w_4x4 / tuned (production call)`) | 140.291 (`coverage/e8pl`) | -15.458 (-15.847 to -15.356) | -12.533 | -2.925 |
| 4096 | 16384 | 1280 | 120.359 | 115.635 | 115.635 (`tuned (production call)`) | 103.581 (`coverage/e8pl`) | -12.076 (-12.390 to -11.848) | -14.152 | +2.076 |
| 5120 | 16384 | 2048 | 204.025 | 193.935 | 193.863 (`8w_1x4 / tuned (production call)`) | 161.236 (`coverage/big16k`) | -32.699 (-32.711 to -32.279) | -30.899 | -1.799 |
| 8192 | 16384 | 1280 | 236.086 | 221.543 | 220.741 (`mxpsh_w0_x8_sk1`) | 204.393 (`coverage/e8pl`) | -16.348 (-16.435 to -16.203) | -21.296 | +4.948 |
| 25600 | 16384 | 6144 | 2476.959 | 2399.711 | 2397.518 (`tuned (production call) / 8w_1x8`) | 2138.741 (`coverage/e8pl`) | -258.777 (-263.590 to -248.848) | -239.014 | -19.763 |


## Geometric means

| Measurement | Old coverage | Corrected |
|---|---:|---:|
| hipbmm | 28.636 | 28.346 |
| FlyDSL tuned | 21.543 | 21.273 |
| FlyDSL best | 21.372 | 21.138 |
| Ours | 19.663 | 18.487 |

## Method and validation

Machine `cv350-tnndh2-b04-2.tnn.dcgpu`, MI350X gfx950, 256 CUs. Physical timing GPU 6 (PCI 0000:e8:00.0), container logical GPU 0; shared dev GPU 7 was not used for timing or diagnostic kernels in this task. Task-owned container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-retime48`, remote workspace `round7/retime48`. Hardware metadata: MI350X OAM board `102-G36203-0C`, IFWI `00967317` (`113-M350-01-1K5-010C`), amdgpu driver `6.16.13`, SPX/NPS1 partitions, AUTO performance policy and 1000 W configured/default/maximum package cap; [gpu6-static.json](results/gpu6-static.json) and [gpu6-policy.json](results/gpu6-policy.json) preserve the read-only records. No clock or power controls were changed. Installation prefix `/opt/rocm`; no `CPATH`, `AITER_HIPBLASLT_PATH` or `HIPBLASLT_TENSILE_LIBPATH`.

Environment: immutable round7 image `df83b29343f4cb320331a20965bac6567fba98970f3f0f4e941f333ba1f27784`, hipBLASLt develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c` from TheRock CI, mapped library SHA256 `5a87cb012928af4c2d2e089b860deffb256e825fd9a78004048dfe021cb80fdd`; AITER materialized source revision label `78f416704fa989cc9db3765bcdccc10f89e8afb8`, vLLM `ef674770b017ce5e59f358e7472fc785aeb329c1`, FlyDSL 0.4.0, PyTorch `2.13.0+git733fca1`. The round7 environment manifests identify the exact source exports, including their recorded working-tree differences; see the workspace setup record. Assembly revision labels and exact file SHA256 values are recorded per shape in [manifest.json](specs/manifest.json), so a dirty or generated assembly file is not identified by a commit alone.

[bench.py](patches/bench.py) runs each shape sequentially with `RT_XROT=1`, the exact coverage `RT_SLOTS`, 30 timing samples × 5 graph replays, and four alternating forward/reverse passes. Every graph traverses every slot twice. Each slot has its own X/SX/W/SW buffers; paired assembly/FlyDSL reads the same X and preshuffled W bytes, with assertions in every result. Compact-scale kernels use FlyDSL's compact SW layout (`pc` or `plc`). Per-run slot-pointer counts and full-rotation bytes are preserved in the raw JSON.

The three core orders are (hipbmm, ours, named FlyDSL best, tuned), (ours, named best, tuned, hipbmm), and (named best, tuned, hipbmm, ours). Two independently labelled sacrificial copies of the validated candidate flank hipbmm in the actual order: `sacL,prod,sacR`. Thus the next measured variant after production is sacrificial in both forward and reverse passes. The copies use the same assembly and input slots as ours, have separate output graphs, and are excluded from every result and aggregate. [rt.py](patches/rt.py) asserts the six expected labels and preserves all four actual pass orders. Early pilot measurements that used production as the sacrificial copy were discarded before producing this table.

FlyDSL selection: normalize historical labels by their actual kernel name, select the fastest prior named configuration from validated coverage records or the replacement case-study final record, and time it alongside the tuned production call on the same buffers. `FlyDSL best` is the faster of those two within each run. This task does not repeat a full configuration sweep. The full named configurations and per-run winning configuration are in [summary.json](results/summary.json); shortened names in the table remove only the common `flydsl_*` prefixes.

Each timing invocation repeats the strict numerical probe and 20-launch determinism check for production, ours and both sacrificial copies. Named/tuned FlyDSL calls pass the same strict reference check. Historical negative-control, stress and hazard-validation records remain the source validation for the byte-identical kernels; no new kernel optimization or validation shortcut was introduced. [summarize.py](patches/summarize.py) checks every accepted activity gate, matching acceptance and invocation log, expected label, pass order, exact assembly/code-object hash, slot count, distinct activation/weight pointers and shared-input assertion before making the table. µs values are medians over three runs; Δ and its range are computed from the three paired per-run differences, rather than subtracting aggregate medians.


Relaxed activity gate: all 144 accepted runs pass. GPU GFX busy must be 0% and total VRAM below 400,000,000 B before and after (initial baseline 297,766,912 B); `amd-smi process -g 6` is sampled every 2 s during each invocation, foreign VRAM is 0 and foreign GFX-time growth is 0. Maximum accepted tuned-FlyDSL drift versus the preceding paired median is 1.983%, below the 2% rejection threshold. Gate results, rejected attempts and telemetry are retained. [drift-note.md](results/drift-note.md) details the order-dependent M=25600 N=32 K=6144 retries; the unchanged 2% gate was applied to every attempt. [gates.json](results/gates.json) collects the acceptance evidence. Power/clock per shape are in [summary.json](results/summary.json); accepted cap readings are 1000–1000 W, power medians 451–1001 W and GFX clock medians 1407–2195 MHz.


## Finished case-study order audit

The audit reads actual raw timing-pass key order, not command-line argument order: assembly variants are registered before FlyDSL, even when `--flyk` appears first in the command. [order-audit.json](specs/order-audit.json) retains each reported run's production successor in all four passes.

| Case study | First after production in reported runs | Was the reported final first? | Correction |
|---|---|---|---|
| m1152big, M=1152 N=8192/16384 K=5120 | Original u1–u3 chain: c8_m0/c16_m2; follow-up lo1–lo3: c8_q/c16_q | Yes, in follow-up forward passes | Three protected mixed-order measurements of each final in this table |
| m1792n128, M=1792 N=128 K=5120 | Full chain: g64xb; reverse chain: tuned FlyDSL forward, g64xb reverse; subset/LOO omit production | No | Three protected final measurements in the coverage replacement row |
| dec25600, M=25600 N=1/4 K=6144 | r1: sk4; r2: tuned FlyDSL forward, regepi reverse; r3: tuned FlyDSL forward, sk4 reverse | Yes, in r2 reverse passes | Three protected mixed-order measurements of each final in this table |
| big8k, M=8192 N=8192 K=1280 | Forward chain: c1; reversed chain: tuned FlyDSL forward, c1 reverse | No; reported c4 is never first | Re-timed coverage's chosen hazard-padded kernel for this shape |
| big16k, M=5120 N=16384 K=2048 | Forward chain: tw8; reversed chain: FlyDSL (`fly`) forward, tw8 reverse | No; reported c10 is never first | Re-timed coverage's chosen hazard-padded kernel for this shape |
| m4096mid, M=4096 N=512/2048 K=1280 | g1–g3: sac forward; production is last in reverse passes | No, already protected | Three protected final measurements in the coverage replacement rows |

The original full-chain base rows and some FlyDSL rows can still be order-sensitive even when their reported final is not adjacent to production. This audit does not rewrite historical optimization-step tables. All four reported comparators in the corrected 48-shape table avoid production adjacency.


## Corrected finals that were adjacent to production

| M | N | K | Final | Ours | FlyDSL best | Paired Δ median (range) | Runs / slots |
|---:|---:|---:|---|---:|---:|---:|---:|
| 25600 | 1 | 6144 | dec25600/regepi | 25.079 | 26.248 | -1.169 (-1.261 to -1.090) | 3 / 4 |
| 25600 | 4 | 6144 | dec25600/regepi | 25.391 | 26.348 | -0.918 (-0.998 to -0.782) | 3 / 4 |
| 1152 | 8192 | 5120 | m1152big/c8_q | 55.344 | 65.852 | -10.474 (-10.953 to -10.146) | 3 / 9 |
| 1152 | 16384 | 5120 | m1152big/c16_q | 98.777 | 121.602 | -22.826 (-23.051 to -22.156) | 3 / 5 |

Artifacts: [table.csv](results/table.csv), [summary.json](results/summary.json), [aggregate.json](results/aggregate.json), per-run raw JSON and [patches](patches). No kernel files or device-library installation changes are part of this prototype.

Prototype data commit: [`114c83a2023`](https://github.com/rkayaith/rocm-libraries/commit/114c83a2023f3034cf5813342fda47962597ba58) on `rkayaith/mxfp8-proto`, under `projects/hipblaslt/prototypes/mxfp8-proto/retime48/`.
