# retime48b: all 48 shapes with the newest validated finals

**48 wins / 0 ties / 0 losses** against FlyDSL best, with three accepted gated paired runs per shape, extended to six wherever identical sacrificial copies differ by more than 1 µs. Any shape whose sampled board power reaches 950 W is re-timed with at least one second of GPU timing per variant, or the existing 3-second sustained timer for every capped M=25600 row and every capped row with an eight-wave FlyDSL candidate; the available short-window evidence remains separate. Geometric means: ours 17.994 µs, FlyDSL best 21.115 µs, FlyDSL tuned 21.494 µs, hipbmm 28.642 µs. A win means paired Δ < −0.05 µs, a loss Δ > +0.05 µs; the rest are ties. Δ = ours − FlyDSL best, in µs.

PyTorch `Y[T,H2] = X[T,H1] @ W[H2,H1].T`; hipBLASLt descriptors **M=H2, N=T, K=H1**. MXFP8 E4M3 inputs with UE8M0 scales, BF16 output. Ours are validated prototype assembly kernels with generation/patch provenance in their source studies, launched through the captured hipBLASLt ABI. The hipbmm column replays the unmodified kernel, code object and launch arguments captured from production AITER hipb_mm through directly linked hipBLASLt. These are GEMM-only timings using the captured probe fixture. Results apply to those input bytes on this GPU at its 1000 W cap; the separate datapower study investigates model-data dependence.

The table substitutes the requested finals from bigstore/bigload, xcdbal, widerow, midgap, shortk and shortk2 and retains every other retime48 kernel. No kernel was changed. Exact source study, full commit, historical result/launch specification, assembly SHA256 and slot count are recorded per shape in [manifest.json](specs/manifest.json). 35 rows have different assembly hashes from retime48.

`retime48 Δ` is the previous paired Δ for the same shape; `Change` is this table's paired Δ minus that value. Previous timings used GPU 6; these use GPU 5, and selected rows also replace kernels. Change therefore compares experiments and is not an isolated optimization measurement.

| M | N | K | hipbmm | FlyDSL tuned | FlyDSL best (config) | Ours (kernel) | Δ vs FlyDSL best median (range) | retime48 Δ | Change | Runs / method / window min–max s | Copy spread max | Short ours / best / Δ | Δ long − short |
|---:|---:|---:|---:|---:|---|---|---:|---:|---:|---:|---:|---:|---:|
| 1152 | 1 | 5120 | 5.119 | 4.620 | 4.186 (`t16x16x512_w1x1_nb8_sk1_bd3_nt_sps`) | 2.920 (`shortk2/m1152_n1_3`) | -1.270 (-1.270 to -1.262) | -1.572 | +0.303 | 3 / samples30 / 0.060–0.106 | 0.003 | 2.920 / 4.186 / -1.270 | +0.000 |
| 1792 | 1 | 5120 | 5.207 | 5.441 | 4.380 (`t16x16x512_w1x1_nb8_sk1_bd3_nt_sps`) | 3.226 (`shortk2/m1792_n1_x5`) | -1.158 (-1.167 to -1.145) | -1.939 | +0.781 | 3 / samples30 / 0.043–0.075 | 0.013 | 3.226 / 4.380 / -1.158 | +0.000 |
| 4096 | 1 | 1280 | 4.003 | 2.897 | 2.879 (`t16x16x128_w1x1_nb11_sk1_nt_sps`) | 2.690 (`shortk2/m4096_n1_3`) | -0.186 (-0.189 to -0.181) | -0.116 | -0.070 | 3 / samples30 / 0.063–0.094 | 0.006 | 2.690 / 2.879 / -0.186 | +0.000 |
| 5120 | 1 | 2048 | 4.807 | 3.911 | 3.846 (`t16x32x128_w1x2_nb10_sk1_nt_sps`) | 3.593 (`shortk2/m5120_n1_x1`) | -0.260 (-0.272 to -0.241) | -0.192 | -0.069 | 3 / samples30 / 0.041–0.057 | 0.010 | 3.593 / 3.846 / -0.260 | +0.000 |
| 8192 | 1 | 1280 | 4.595 | 3.659 | 3.659 (`t16x32x128_w1x2_nb9_sk1_nt_sps`) | 3.456 (`shortk2/m8192_n1_3`) | -0.203 (-0.225 to -0.192) | -0.090 | -0.113 | 3 / samples30 / 0.040–0.057 | 0.014 | 3.456 / 3.659 / -0.203 | +0.000 |
| 25600 | 1 | 6144 | 31.720 | 26.340 | 26.340 (`t16x128x512_w1x4_nb5_sk1_bd3_nt_xcd_sps / t16x128x512_w1x4_nb7_sk1_bd3_nt_xcd_sps`) | 25.413 (`dec25600/regepi`) | -0.927 (-1.083 to -0.783) | -1.169 | +0.242 | 3 / sustained3s / 3.000–3.000 | 0.183 | 25.215 / 26.353 / -1.057 | +0.130 |
| 1152 | 4 | 5120 | 5.364 | 4.850 | 4.239 (`t16x16x512_w1x1_nb8_sk1_bd3_nt_sps`) | 3.154 (`shortk2/m1152_n4_x4r`) | -1.085 (-1.085 to -1.082) | -1.425 | +0.340 | 3 / samples30 / 0.065–0.111 | 0.003 | 3.154 / 4.239 / -1.085 | +0.000 |
| 1792 | 4 | 5120 | 5.460 | 4.430 | 4.416 (`t16x16x512_w1x1_nb8_sk1_bd3_nt_sps`) | 3.490 (`shortk2/m1792_n4_3r`) | -0.925 (-0.931 to -0.922) | -0.566 | -0.360 | 3 / samples30 / 0.047–0.074 | 0.047 | 3.490 / 4.416 / -0.925 | +0.000 |
| 4096 | 4 | 1280 | 4.035 | 3.084 | 3.028 (`t16x16x256_w1x1_nb6_sk1_nt_xcd_sps / t16x16x256_w1x1_nb6_sk1_nt_sps / t16x16x128_w1x1_nb11_sk1_nt_sps`) | 2.768 (`shortk2/m4096_n4_3`) | -0.258 (-0.282 to -0.216) | -0.209 | -0.049 | 3 / samples30 / 0.065–0.095 | 0.001 | 2.768 / 3.028 / -0.258 | +0.000 |
| 5120 | 4 | 2048 | 4.924 | 3.902 | 3.882 (`t16x32x128_w1x2_nb9_sk1_nt_sps`) | 3.678 (`shortk2/m5120_n4_3`) | -0.201 (-0.204 to -0.200) | -0.044 | -0.157 | 3 / samples30 / 0.042–0.062 | 0.003 | 3.678 / 3.882 / -0.201 | +0.000 |
| 8192 | 4 | 1280 | 4.699 | 3.673 | 3.666 (`t16x32x128_w1x2_nb8_sk1_nt_sps`) | 3.490 (`shortk2/m8192_n4_3`) | -0.178 (-0.190 to -0.125) | -0.021 | -0.158 | 3 / samples30 / 0.040–0.055 | 0.090 | 3.490 / 3.666 / -0.178 | +0.000 |
| 25600 | 4 | 6144 | 32.190 | 26.685 | 26.659 (`t16x128x512_w1x4_nb5_sk1_bd3_nt_xcd_sps`) | 25.816 (`dec25600/regepi`) | -0.838 (-0.856 to -0.762) | -0.918 | +0.079 | 3 / sustained3s / 3.000–3.000 | 0.067 | 25.628 / 26.562 / -0.959 | +0.121 |
| 1152 | 32 | 5120 | 16.634 | 5.614 | 5.547 (`t32x32x256_w2x2_nb4_sk5_nt_xcd`) | 4.620 (`coverage/s5ds`) | -0.927 (-0.937 to -0.899) | -0.907 | -0.020 | 3 / samples30 / 0.092–0.338 | 0.022 | 4.620 / 5.547 / -0.927 | +0.000 |
| 1792 | 32 | 5120 | 16.633 | 6.116 | 6.111 (`t32x32x256_w2x2_nb4_sk4_nt_xcd_sps`) | 5.159 (`coverage/prsL`) | -0.954 (-1.017 to -0.931) | -0.945 | -0.009 | 3 / samples30 / 0.067–0.220 | 0.099 | 5.159 / 6.111 / -0.954 | +0.000 |
| 4096 | 32 | 1280 | 9.145 | 3.662 | 3.569 (`t32x16x128_w1x1_nb11_sk1_nt_sps`) | 3.289 (`shortk2/m4096_p2d`) | -0.280 (-0.288 to -0.280) | -0.281 | +0.001 | 3 / samples30 / 0.076–0.215 | 0.003 | 3.289 / 3.569 / -0.280 | +0.000 |
| 5120 | 32 | 2048 | 12.039 | 4.665 | 4.626 (`t32x32x512_w1x2_nb4_sk1_bd2_nt_sps`) | 4.503 (`shortk/xlds`) | -0.123 (-0.124 to -0.121) | -0.037 | -0.085 | 3 / samples30 / 0.053–0.141 | 0.005 | 4.503 / 4.626 / -0.123 | +0.000 |
| 8192 | 32 | 1280 | 9.228 | 4.333 | 4.290 (`t32x32x128_w1x2_nb9_sk1_nt_sps`) | 4.068 (`shortk2/m8192_p2c`) | -0.222 (-0.229 to -0.208) | -0.060 | -0.163 | 3 / samples30 / 0.048–0.108 | 0.006 | 4.068 / 4.290 / -0.222 | +0.000 |
| 25600 | 32 | 6144 | 39.826 | 28.232 | 28.179 (`t32x128x256_w1x4_nb8_sk1_bd3_nt_xcd / t32x128x256_w1x4_nb7_sk1_bd3_nt_xcd`) | 27.399 (`coverage/r8y`) | -0.734 (-0.794 to -0.732) | -0.305 | -0.428 | 3 / sustained3s / 3.000–3.000 | 0.093 | 27.087 / 27.633 / -0.547 | -0.186 |
| 1152 | 128 | 5120 | 18.805 | 8.117 | 7.889 (`t64x64x256_w2x2_nb4_sk4_nt`) | 5.674 (`coverage/m128c`) | -2.214 (-2.238 to -2.202) | -2.189 | -0.026 | 3 / samples30 / 0.105–0.357 | 0.003 | 5.674 / 7.889 / -2.214 | +0.000 |
| 1792 | 128 | 5120 | 19.079 | 8.867 | 8.237 (`t64x64x256_w1x4_nb4_sk4_bd1_nt`) | 6.180 (`m1792n128/pq`) | -2.057 (-2.078 to -2.052) | -2.056 | -0.001 | 3 / samples30 / 0.078–0.244 | 0.002 | 6.180 / 8.237 / -2.057 | +0.000 |
| 4096 | 128 | 1280 | 10.169 | 5.131 | 5.114 (`t64x32x128_w2x2_nb6_sk1`) | 4.292 (`coverage/x128`) | -0.821 (-0.826 to -0.818) | -0.818 | -0.003 | 3 / samples30 / 0.098–0.239 | 0.005 | 4.292 / 5.114 / -0.821 | +0.000 |
| 5120 | 128 | 2048 | 12.964 | 7.344 | 7.255 (`t64x64x256_w1x4_nb4_sk1_bd2`) | 6.046 (`midgap/i1`) | -1.206 (-1.220 to -1.187) | -0.428 | -0.778 | 3 / samples30 / 0.069–0.148 | 0.011 | 6.046 / 7.255 / -1.206 | +0.000 |
| 8192 | 128 | 1280 | 10.385 | 6.693 | 6.667 (`t64x64x128_w4x1_nb6_sk1`) | 5.740 (`coverage/g64xb`) | -0.924 (-0.929 to -0.917) | -0.936 | +0.012 | 3 / samples30 / 0.067–0.122 | 0.003 | 5.740 / 6.667 / -0.924 | +0.000 |
| 25600 | 128 | 6144 | 48.138 | 43.536 | 43.214 (`t128x128x128_w1x4_nb4_sk1_bd2_nt`) | 40.155 (`widerow/e3`) | -3.059 (-3.080 to -3.035) | -2.219 | -0.840 | 3 / sustained3s / 3.000–3.000 | 0.152 | 40.649 / 42.062 / -1.858 | -1.202 |
| 1152 | 512 | 5120 | 25.785 | 12.498 | 12.436 (`t48x64x256_w1x4_nb9_sk1_bd2_xcd`) | 10.739 (`widerow/w5c`) | -1.699 (-1.707 to -1.692) | -0.600 | -1.098 | 3 / samples30 / 0.154–0.377 | 0.013 | 10.739 / 12.436 / -1.699 | +0.000 |
| 1792 | 512 | 5120 | 26.121 | 16.084 | 15.984 (`t64x64x256_w1x4_nb4_sk1_bd2`) | 12.676 (`widerow/h2c`) | -3.314 (-3.348 to -3.294) | -2.673 | -0.641 | 3 / window1s / 1.208–2.502 | 0.010 | 12.636 / 15.881 / -3.230 | -0.084 |
| 4096 | 512 | 1280 | 12.289 | 8.381 | 8.381 (`t128x64x128_w1x4_nb5_sk1_bd3`) | 6.356 (`m4096mid/n6`) | -2.020 (-2.038 to -2.009) | -2.032 | +0.012 | 3 / window1s / 1.210–2.386 | 0.005 | 6.280 / 8.378 / -2.097 | +0.077 |
| 5120 | 512 | 2048 | 17.265 | 13.540 | 13.509 (`t128x128x128_w2x4_nb4_sk1 / t128x128x128_w2x4_nb4_sk1_xcd`) | 10.607 (`widerow/ax4`) | -2.905 (-2.945 to -2.873) | -2.085 | -0.820 | 3 / sustained3s / 3.000–3.000 | 0.013 | 10.591 / 13.373 / -2.783 | -0.122 |
| 8192 | 512 | 1280 | 15.613 | 12.871 | 12.751 (`t128x128x128_w4x2_nb4_sk1`) | 9.332 (`widerow/bx6`) | -3.402 (-3.445 to -3.307) | -2.190 | -1.212 | 3 / sustained3s / 3.000–3.000 | 0.008 | 9.285 / 12.436 / -3.139 | -0.263 |
| 25600 | 512 | 6144 | 101.135 | 95.888 | 95.863 (`8w_2x4 / 8w_2x8`) | 86.731 (`coverage/l512`) | -9.104 (-9.267 to -9.049) | -9.300 | +0.196 | 3 / sustained3s / 3.000–3.000 | 0.137 | 85.207 / 94.342 / -9.124 | +0.020 |
| 1152 | 2048 | 5120 | 33.182 | 25.109 | 25.109 (`t96x128x256_w1x4_nb4_sk1_bd2_xcd / t96x128x256_w1x4_nb3_sk1_bd2_xcd`) | 22.080 (`widerow/w1fc`) | -3.029 (-3.046 to -2.880) | -1.702 | -1.327 | 3 / window1s / 1.205–1.854 | 0.066 | 21.718 / 24.652 / -2.933 | -0.095 |
| 1792 | 2048 | 5120 | 37.975 | 32.825 | 32.825 (`t128x128x128_w4x2_nb3_sk1`) | 26.749 (`midgap/r2g`) | -6.087 (-6.105 to -6.026) | -0.618 | -5.469 | 3 / sustained3s / 3.000–3.000 | 0.006 | 26.354 / 32.492 / -6.210 | +0.123 |
| 4096 | 2048 | 1280 | 21.615 | 19.598 | 19.287 (`t128x256x128_w1x4_nb3_sk1_bd2`) | 15.955 (`m4096mid/m7`) | -3.307 (-3.350 to -3.296) | -3.196 | -0.111 | 3 / samples150 / 1.225–1.695 | 0.022 | 15.613 / 18.916 / -3.302 | -0.005 |
| 5120 | 2048 | 2048 | 31.831 | 33.752 | 31.974 (`8w_1x0`) | 27.180 (`bigload/new`) | -4.807 (-4.874 to -4.785) | -6.298 | +1.491 | 3 / sustained3s / 3.000–3.000 | 0.019 | 26.897 / 31.861 / -4.964 | +0.157 |
| 8192 | 2048 | 1280 | 33.225 | 31.028 | 30.839 (`8w_4x4`) | 26.135 (`bigload/new`) | -4.696 (-4.724 to -4.665) | -4.273 | -0.423 | 3 / sustained3s / 3.000–3.000 | 0.040 | 25.831 / 30.349 / -4.542 | -0.154 |
| 25600 | 2048 | 6144 | 376.204 | 359.957 | 348.936 (`8w_3x4`) | 314.039 (`bigload/new`) | -35.253 (-35.661 to -34.636) | -28.961 | -6.292 | 3 / sustained3s / 3.000–3.000 | 0.599 | 310.202 / 345.841 / -35.639 | +0.385 |
| 1152 | 8192 | 5120 | 64.857 | 67.514 | 67.357 (`8w_1x4 / 8w_2x4`) | 56.508 (`m1152big/c8_q`) | -10.850 (-11.123 to -10.849) | -10.474 | -0.377 | 3 / sustained3s / 3.000–3.000 | 0.138 | 56.114 / 66.403 / -10.408 | -0.442 |
| 1792 | 8192 | 5120 | 84.276 | 82.373 | 82.153 (`8w_1x4`) | 74.849 (`bigload/base`) | -7.255 (-7.412 to -7.179) | -6.973 | -0.282 | 3 / sustained3s / 3.000–3.000 | 0.086 | 74.125 / 81.157 / -7.032 | -0.223 |
| 4096 | 8192 | 1280 | 62.571 | 61.195 | 61.195 (`mxpsh_w0_x0_sk1 / mxpsh_w2_x0_sk1`) | 48.945 (`bigload/new`) | -12.249 (-12.349 to -12.152) | -10.862 | -1.388 | 3 / window1s / 1.205–1.568 | 0.091 | 48.357 / 60.377 / -12.020 | -0.229 |
| 5120 | 8192 | 2048 | 117.594 | 105.551 | 105.523 (`mxpsh_w2_x4_sk1`) | 91.229 (`xcdbal/x256`) | -14.305 (-14.318 to -14.136) | -5.830 | -8.474 | 3 / window1s / 1.205–1.580 | 0.133 | 90.101 / 104.807 / -14.706 | +0.401 |
| 8192 | 8192 | 1280 | 121.967 | 118.075 | 118.075 (`mxpsh_w0_x4_sk1`) | 92.528 (`bigload/b3`) | -25.451 (-25.606 to -25.432) | -17.201 | -8.250 | 3 / window1s / 1.208–1.633 | 0.177 | 91.656 / 117.495 / -25.786 | +0.335 |
| 25600 | 8192 | 6144 | 1277.103 | 1219.274 | 1219.227 (`8w_4x4 / 8w_1x4`) | 1089.132 (`xcdbal/dp`) | -130.858 (-134.748 to -127.444) | -90.081 | -40.777 | 6 / sustained3s / 3.000–3.000 | 1.954 | 1093.412 / 1241.200 / -148.560 | +17.702 |
| 1152 | 16384 | 5120 | 127.785 | 125.594 | 123.656 (`t128x192x128_w1x4_nb2_sk1_bd1`) | 100.094 (`widerow/p16s`) | -23.474 (-23.593 to -23.412) | -22.826 | -0.648 | 3 / window1s / 1.186–1.551 | 0.222 | 99.699 / 122.288 / -22.590 | -0.884 |
| 1792 | 16384 | 5120 | 164.172 | 159.980 | 159.914 (`8w_1x4 / 8w_3x4`) | 142.695 (`bigload/new`) | -17.379 (-18.156 to -16.909) | -15.458 | -1.921 | 6 / sustained3s / 3.000–3.000 | 1.730 | 139.742 / 158.374 / -18.716 | +1.338 |
| 4096 | 16384 | 1280 | 122.202 | 117.668 | 117.347 (`mxpsh_w0_x8_sk1`) | 95.436 (`bigload/new`) | -21.900 (-22.025 to -21.878) | -12.076 | -9.824 | 3 / window1s / 1.200–1.558 | 0.152 | 95.466 / 117.278 / -21.900 | -0.000 |
| 5120 | 16384 | 2048 | 208.824 | 197.069 | 197.007 (`8w_2x4 / 8w_1x4`) | 165.214 (`xcdbal/st`) | -31.875 (-31.988 to -31.794) | -32.699 | +0.824 | 3 / sustained3s / 3.000–3.000 | 0.083 | 164.841 / 196.618 / -31.853 | -0.022 |
| 8192 | 16384 | 1280 | 240.060 | 225.002 | 223.668 (`mxpsh_w2_x8_sk1`) | 183.995 (`bigload/new`) | -39.638 (-39.792 to -39.438) | -16.348 | -23.290 | 3 / window1s / 1.216–1.605 | 0.356 | 183.153 / 222.818 / -39.467 | -0.171 |
| 25600 | 16384 | 6144 | 2516.482 | 2439.233 | 2433.353 (`8w_1x8 / 8w_3x8`) | 2152.084 (`xcdbal/dp`) | -284.020 (-289.587 to -270.105) | -258.777 | -25.243 | 6 / sustained3s / 3.000–3.000 | 5.120 | 2159.290 / 2444.339 / -284.733 | +0.714 |

## Geometric means

| Comparator | retime48 | retime48b |
|---|---:|---:|
| hipbmm | 28.346 | 28.642 |
| FlyDSL tuned | 21.273 | 21.494 |
| FlyDSL best | 21.138 | 21.115 |
| Ours | 18.487 | 17.994 |

## Measurement and verification

Host cv350-tnndh2-b04-2.tnn.dcgpu, MI350X gfx950, 256 CUs. Dedicated physical timing GPU 5, PCI 0000:98:00.0, container logical GPU 0. Shared development GPU 7 was not used for compute. Task-owned container rkayaith-aiter-custom-hipblaslt-image-proto-r7-retime48b, remote task workspace round7/retime48b. Initial idle GPU VRAM baseline 297,766,912 B. Clock and power policies were not changed; configured power cap 1000 W.

Immutable round7 image df83b29343f4cb320331a20965bac6567fba98970f3f0f4e941f333ba1f27784; directly linked hipBLASLt develop e20e1a01de21200e6f926f13deddd8243dcd2d6c from TheRock CI, mapped library SHA256 5a87cb012928af4c2d2e089b860deffb256e825fd9a78004048dfe021cb80fdd. The consumer installation prefix is /opt/rocm. AITER materialized revision label 78f416704fa989cc9db3765bcdccc10f89e8afb8, vLLM ef674770b017ce5e59f358e7472fc785aeb329c1, FlyDSL 0.4.0, PyTorch 2.13.0+git733fca1. The task environment audit records exact source-file manifest hashes and zero installation/source mismatches; these hashes identify the exports including working-tree differences.

The graph timing and launch-bridge code is byte-identical to retime48. Host orchestration changes task paths, GPU telemetry selection, running decode/N=32 last and bounded idle retries/cooldown; the gate thresholds remain unchanged. RT_XROT=1 and exact retime48 RT_SLOTS preserve full per-slot activation, activation-scale, weight and weight-scale rotation. Three orders rotate the four comparators; a power-capped shape whose identical sacrificial copies differ by more than 1 µs receives three additional orders with the same timer. Two sacrificial copies of the validated candidate flank production as sacL,prod,sacR in every order, protecting both forward and reverse timing passes. Copies are excluded from every table and aggregate. Sample-based invocations use four alternating passes; sustained invocations use the existing forward/reverse pair, with three varied paired orders (six when the copy spread exceeds 1 µs). Sample-based timing uses 30 samples for uncapped shapes or enough samples for at least one second per variant for capped shapes, each × five graph replays, with two traversals of every slot per graph. The capped M=25600 rows and capped rows with eight-wave FlyDSL candidates use three seconds of that rotating graph per variant and report the last two-thirds of each window. Recorded output graphs and source/code-object hashes establish that both sacrificial copies are identical to the selected candidate.

Each paired invocation uses the same activation and preshuffled weight bytes for assembly and FlyDSL, checks every slot against the strict numerical reference, and repeats 20-launch assembly determinism checks. Previously completed negative controls, stress and hazard checks remain the source validation for the byte-identical kernels. FlyDSL best is the fastest of the selected historical named configuration, the tuned production call and the newer decode candidates provided by shortk2 within each run; both run against the same input buffers. This task does not repeat full configuration sweeps. Named configurations and the winning configuration per run are in summary.json.

Method labels `samples30`, `samples150` and `window1s` all use the unchanged graph sample timer; the first two identify fixed sample counts, while the last identifies a rounded count targeting at least one second. `sustained3s` uses the unchanged three-second replay and reports its last two-thirds. The `--num` argument controls sample-based timing only.

The table reports medians across all three or six accepted runs as indicated. The maximum absolute sacL − sacR spread is reported as the per-shape observed noise floor. Δ median/range uses all accepted paired differences, not a subtraction of aggregate medians. summarize.py verifies accepted gates and matching raw invocation/acceptance logs, expected comparator labels, sacrificial placement, exact source/code-object hashes, distinct input pointers, slot counts, strict checks and determinism before generating the table.

All 153 accepted runs pass the relaxed gate: 0% GFX and baseline VRAM (<400,000,000 B) before/after, with amd-smi process sampling every two seconds during each invocation. Foreign allocated VRAM and foreign GFX-time growth are zero throughout. Tuned FlyDSL drift against the preceding paired median is at most 1.833%, below the unchanged 2% gate. Rejected runs are retained and excluded. The first runner received SIGTERM after six accepted runs; the container remained healthy and the coordinator confirmed no host OOM. Its interrupted next-shape invocation was preserved and excluded, then the runner resumed from accepted gates. Accepted per-shape clock/power readings are in [summary.json](results/summary.json).

## Capped shapes: short versus long windows

Power classification uses the maximum board-power sample across each shape’s paired runs. A shape reaching 950 W is re-timed with a rounded sample count targeting 1.2 seconds for its fastest candidate (or the unchanged existing 3-second sustained timer for capped M=25600 rows and capped rows with eight-wave FlyDSL candidates), retaining sacrificial flanks and three varied orders (six if the identical-copy spread exceeds 1 µs). Eight-wave selection includes the explicit `_8w_` family and MFMA configurations whose `wAxB` wave product is at least eight; a row is conservatively assigned sustained timing if either named or tuned candidate uses eight waves. The `mxpsh` 128×256 family uses four waves per block (AITER gemm_tune/flydsl_gemm_mxscale_preshuffle_common.py lines 33–34 and 57), and remains eligible for one-second sample windows. Available short-window raw results, gates and invocation/acceptance logs are retained under `results/short-window`. Uncapped rows retain their original 30-sample measurements. The main table’s short-window column gives ours / FlyDSL best / paired Δ; the adjacent column is final paired Δ minus short-window paired Δ.

| M | N | K | Short max W | Short ours | Long ours | Short Fly best | Long Fly best | Short paired Δ median (range) | Long paired Δ | Δ change | Final method / window s | Short runs / copy spread |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---:|
| 25600 | 1 | 6144 | 1019 | 25.215 | 25.413 | 26.353 | 26.340 | -1.057 (-1.239 to -0.992) | -0.927 | +0.130 | sustained3s / 3.000–3.000 | 3 / 0.357 |
| 25600 | 4 | 6144 | 1004 | 25.628 | 25.816 | 26.562 | 26.659 | -0.959 (-1.029 to -0.613) | -0.838 | +0.121 | sustained3s / 3.000–3.000 | 3 / 0.147 |
| 25600 | 32 | 6144 | 1008 | 27.087 | 27.399 | 27.633 | 28.179 | -0.547 (-0.873 to -0.450) | -0.734 | -0.186 | sustained3s / 3.000–3.000 | 3 / 0.625 |
| 25600 | 128 | 6144 | 1037 | 40.649 | 40.155 | 42.062 | 43.214 | -1.858 (-3.349 to +0.783) | -3.059 | -1.202 | sustained3s / 3.000–3.000 | 6 / 2.753 |
| 1792 | 512 | 5120 | 1001 | 12.636 | 12.676 | 15.881 | 15.984 | -3.230 (-3.259 to -3.152) | -3.314 | -0.084 | window1s / 1.208–2.502 | 3 / 0.017 |
| 4096 | 512 | 1280 | 982 | 6.280 | 6.356 | 8.378 | 8.381 | -2.097 (-2.111 to -2.076) | -2.020 | +0.077 | window1s / 1.210–2.386 | 3 / 0.021 |
| 5120 | 512 | 2048 | 997 | 10.591 | 10.607 | 13.373 | 13.509 | -2.783 (-2.876 to -2.767) | -2.905 | -0.122 | sustained3s / 3.000–3.000 | 3 / 0.009 |
| 8192 | 512 | 1280 | 1003 | 9.285 | 9.332 | 12.436 | 12.751 | -3.139 (-3.157 to -3.132) | -3.402 | -0.263 | sustained3s / 3.000–3.000 | 3 / 0.015 |
| 25600 | 512 | 6144 | 1007 | 85.207 | 86.731 | 94.342 | 95.863 | -9.124 (-9.135 to -9.013) | -9.104 | +0.020 | sustained3s / 3.000–3.000 | 3 / 0.271 |
| 1152 | 2048 | 5120 | 1018 | 21.718 | 22.080 | 24.652 | 25.109 | -2.933 (-2.995 to -2.803) | -3.029 | -0.095 | window1s / 1.205–1.854 | 3 / 0.161 |
| 1792 | 2048 | 5120 | 1013 | 26.354 | 26.749 | 32.492 | 32.825 | -6.210 (-6.238 to -6.034) | -6.087 | +0.123 | sustained3s / 3.000–3.000 | 3 / 0.120 |
| 4096 | 2048 | 1280 | 1005 | 15.613 | 15.955 | 18.916 | 19.287 | -3.302 (-3.314 to -3.236) | -3.307 | -0.005 | samples150 / 1.225–1.695 | 3 / 0.042 |
| 5120 | 2048 | 2048 | 1021 | 26.897 | 27.180 | 31.861 | 31.974 | -4.964 (-5.022 to -4.931) | -4.807 | +0.157 | sustained3s / 3.000–3.000 | 3 / 0.023 |
| 8192 | 2048 | 1280 | 1005 | 25.831 | 26.135 | 30.349 | 30.839 | -4.542 (-4.574 to -4.518) | -4.696 | -0.154 | sustained3s / 3.000–3.000 | 3 / 0.065 |
| 25600 | 2048 | 6144 | 1016 | 310.202 | 314.039 | 345.841 | 348.936 | -35.639 (-35.688 to -35.009) | -35.253 | +0.385 | sustained3s / 3.000–3.000 | 3 / 0.286 |
| 1152 | 8192 | 5120 | 1029 | 56.114 | 56.508 | 66.403 | 67.357 | -10.408 (-10.414 to -10.235) | -10.850 | -0.442 | sustained3s / 3.000–3.000 | 3 / 0.210 |
| 1792 | 8192 | 5120 | 1010 | 74.125 | 74.849 | 81.157 | 82.153 | -7.032 (-7.257 to -7.022) | -7.255 | -0.223 | sustained3s / 3.000–3.000 | 3 / 0.174 |
| 4096 | 8192 | 1280 | 1021 | 48.357 | 48.945 | 60.377 | 61.195 | -12.020 (-12.077 to -11.988) | -12.249 | -0.229 | window1s / 1.205–1.568 | 3 / 0.091 |
| 5120 | 8192 | 2048 | 1013 | 90.101 | 91.229 | 104.807 | 105.523 | -14.706 (-14.748 to -14.352) | -14.305 | +0.401 | window1s / 1.205–1.580 | 3 / 0.411 |
| 8192 | 8192 | 1280 | 1020 | 91.656 | 92.528 | 117.495 | 118.075 | -25.786 (-25.838 to -25.515) | -25.451 | +0.335 | window1s / 1.208–1.633 | 3 / 0.261 |
| 25600 | 8192 | 6144 | 1027 | 1093.412 | 1089.132 | 1241.200 | 1219.227 | -148.560 (-162.906 to -136.800) | -130.858 | +17.702 | sustained3s / 3.000–3.000 | 6 / 1.086 |
| 1152 | 16384 | 5120 | 1016 | 99.699 | 100.094 | 122.288 | 123.656 | -22.590 (-24.127 to -21.632) | -23.474 | -0.884 | window1s / 1.186–1.551 | 3 / 0.351 |
| 1792 | 16384 | 5120 | 1025 | 139.742 | 142.695 | 158.374 | 159.914 | -18.716 (-19.042 to -18.334) | -17.379 | +1.338 | sustained3s / 3.000–3.000 | 6 / 1.440 |
| 4096 | 16384 | 1280 | 1019 | 95.466 | 95.436 | 117.278 | 117.347 | -21.900 (-21.930 to -21.812) | -21.900 | -0.000 | window1s / 1.200–1.558 | 3 / 0.069 |
| 5120 | 16384 | 2048 | 1014 | 164.841 | 165.214 | 196.618 | 197.007 | -31.853 (-32.473 to -31.777) | -31.875 | -0.022 | sustained3s / 3.000–3.000 | 3 / 0.207 |
| 8192 | 16384 | 1280 | 1024 | 183.153 | 183.995 | 222.818 | 223.668 | -39.467 (-39.761 to -39.448) | -39.638 | -0.171 | window1s / 1.216–1.605 | 3 / 0.227 |
| 25600 | 16384 | 6144 | 1025 | 2159.290 | 2152.084 | 2444.339 | 2433.353 | -284.733 (-286.234 to -275.600) | -284.020 | +0.714 | sustained3s / 3.000–3.000 | 6 / 2.111 |

The original short raw files for M=25600 N=2048 K=6144 were overwritten by a redundant host scheduling step before the condition was fixed. Its exact original short summary and the rounded per-run accepted times/gates remain available in `results/short-window`; its first one-second-window raw evidence is retained under `results/superseded1s`, and the canonical final runs are independently gated. The short comparison for this row uses that retained summary. A later archive filename-substring bug matched N=16384 while archiving N=4 and overwrote the original short raw archive for M=25600 N=16384 K=6144. Its six-order exact short summary survives in the manifest; the short range and copy spread use rounded statistics retained in a report preview (specs/recover-short16384.json), and the first three rounded original accepted timings/gates survive. The six independent final sustained runs, invocation logs and gates were restored intact. Archive matching now requires exact shape boundaries.

## Intermediate timing windows requiring another re-time

The first long-window rule used 150 samples; the next required one second. Prior results that fail the final duration or eight-wave/M=25600 sustained rule are preserved under `results/intermediate150` and re-timed. Window durations below are the observed range across every comparator and pass, computed by summing raw sample durations. The final report asserts a minimum of one second for every capped sample-based row; sustained rows use a three-second window and its last two-thirds.

| M | N | K | Prior method / window s | Prior ours | Prior Fly best | Prior paired Δ | Final paired Δ | Final method / window s |
|---:|---:|---:|---|---:|---:|---:|---:|---|
| 25600 | 128 | 6144 | samples150 / 0.232–0.296 | 40.234 | 43.164 | -2.929 | -3.059 | sustained3s / 3.000–3.000 |
| 1792 | 512 | 5120 | samples150 / 0.665–1.380 | 12.666 | 15.962 | -3.296 | -3.314 | window1s / 1.208–2.502 |
| 4096 | 512 | 1280 | samples150 / 0.650–1.273 | 6.349 | 8.377 | -2.019 | -2.020 | window1s / 1.210–2.386 |
| 5120 | 512 | 2048 | samples150 / 0.571–0.946 | 10.594 | 13.452 | -2.868 | -2.905 | sustained3s / 3.000–3.000 |
| 8192 | 512 | 1280 | samples150 / 0.513–0.870 | 9.303 | 12.600 | -3.324 | -3.402 | sustained3s / 3.000–3.000 |
| 25600 | 512 | 6144 | samples150 / 0.502–0.609 | 86.428 | 95.674 | -9.246 | -9.104 | sustained3s / 3.000–3.000 |
| 1792 | 2048 | 5120 | window1s / 1.197–1.749 | 26.748 | 32.799 | -6.049 | -6.087 | sustained3s / 3.000–3.000 |
| 5120 | 2048 | 2048 | samples150 / 1.134–1.425 | 27.167 | 32.004 | -4.784 | -4.807 | sustained3s / 3.000–3.000 |
| 8192 | 2048 | 1280 | samples150 / 1.245–1.614 | 26.245 | 31.074 | -4.808 | -4.696 | sustained3s / 3.000–3.000 |
| 25600 | 2048 | 6144 | window1s / 1.193–1.452 | 313.754 | 349.318 | -35.271 | -35.253 | sustained3s / 3.000–3.000 |

## Per-shape source provenance

| M | N | K | Study/kernel | Source commit | Assembly SHA256 |
|---:|---:|---:|---|---|---|
| 1152 | 1 | 5120 | shortk2/m1152_n1_3 | `1295c7ccf325d9b1a815136e204fb6782090e792` | `45a5b58bf14875db6ec71d4f2a7c4130b0e0e7cb0e60c4b90b3fab85294ec0fb` |
| 1792 | 1 | 5120 | shortk2/m1792_n1_x5 | `1295c7ccf325d9b1a815136e204fb6782090e792` | `6c6ce0e64e83b65ae7a2c8b1cad73bddfc59b998f4fbf1f8e5ff0ca3dcb9abc2` |
| 4096 | 1 | 1280 | shortk2/m4096_n1_3 | `1295c7ccf325d9b1a815136e204fb6782090e792` | `923c8aacc4e8c5cc930c317ab0c67338fbae2d891340766c1e018d305e3d2e2e` |
| 5120 | 1 | 2048 | shortk2/m5120_n1_x1 | `1295c7ccf325d9b1a815136e204fb6782090e792` | `b62089f4ccef48b366cb089c2d1d78cce1089d9f2b25c9e2d6bdc8639a89236b` |
| 8192 | 1 | 1280 | shortk2/m8192_n1_3 | `1295c7ccf325d9b1a815136e204fb6782090e792` | `923c8aacc4e8c5cc930c317ab0c67338fbae2d891340766c1e018d305e3d2e2e` |
| 25600 | 1 | 6144 | dec25600/regepi | `ab569e2f048c12f82bef0e9d1b2460a020dff6da` | `3045bb7bd1cd4537dccca9bcabf0ffa3ac901e3a175bf477cd9daeb131be1b73` |
| 1152 | 4 | 5120 | shortk2/m1152_n4_x4r | `1295c7ccf325d9b1a815136e204fb6782090e792` | `cf34005fad8e65deb601359d56cb3a74e364503739eacc184e72e7f3e7582bc9` |
| 1792 | 4 | 5120 | shortk2/m1792_n4_3r | `1295c7ccf325d9b1a815136e204fb6782090e792` | `9fd148e116595f855fc3924a7239c199bd8a59e5d94a75381d544557be93f60b` |
| 4096 | 4 | 1280 | shortk2/m4096_n4_3 | `1295c7ccf325d9b1a815136e204fb6782090e792` | `b95d83b291a592d51b4d5870e77d48fe5639b02afe89175b4e1b8e9bf6f4faa0` |
| 5120 | 4 | 2048 | shortk2/m5120_n4_3 | `1295c7ccf325d9b1a815136e204fb6782090e792` | `1be979a7e4e04baf62b3f5cc5ae64c13394f850b0931eced041322c79ff23855` |
| 8192 | 4 | 1280 | shortk2/m8192_n4_3 | `1295c7ccf325d9b1a815136e204fb6782090e792` | `b95d83b291a592d51b4d5870e77d48fe5639b02afe89175b4e1b8e9bf6f4faa0` |
| 25600 | 4 | 6144 | dec25600/regepi | `ab569e2f048c12f82bef0e9d1b2460a020dff6da` | `3d904ec27ae4eb7aa571adf676d036a1db08dab403b78b329c52018e971694ae` |
| 1152 | 32 | 5120 | coverage/s5ds | `5dc9629fa93e2a037ef211f52e81a96ac3e5a28c` | `535bbf813b5127ae9ae8afee80b0884649e15e94760cd9c31a87d2e059497e7c` |
| 1792 | 32 | 5120 | coverage/prsL | `5dc9629fa93e2a037ef211f52e81a96ac3e5a28c` | `84178cf0600007b784b44bedf8ad0d72d26c29d67be86dc0bfec0dc352ffa387` |
| 4096 | 32 | 1280 | shortk2/m4096_p2d | `1295c7ccf325d9b1a815136e204fb6782090e792` | `0f66b1fcb484f723d43d93e722622407e9e7c0373a1f7b4cc5713905c813242a` |
| 5120 | 32 | 2048 | shortk/xlds | `c682042dd0fddcc87eaf98774851ca279ddc5bc8` | `8c839dd30a11d77eb4634f67985848103bec7dd8e57d7c57521d5e0c0cf26667` |
| 8192 | 32 | 1280 | shortk2/m8192_p2c | `1295c7ccf325d9b1a815136e204fb6782090e792` | `9e03d292f22c2fb1015900df512ec7a5fa44d55fb81f08c38bf3283ca3a12f34` |
| 25600 | 32 | 6144 | coverage/r8y | `5dc9629fa93e2a037ef211f52e81a96ac3e5a28c` | `19d65b28069fee07979b48183201c818c826a746c00ca8a79cc57c607f1bba45` |
| 1152 | 128 | 5120 | coverage/m128c | `5dc9629fa93e2a037ef211f52e81a96ac3e5a28c` | `c2cd5e6ef0fe9a0b040c176fd23b006799aeaa579e675834b93060836eac0f19` |
| 1792 | 128 | 5120 | m1792n128/pq | `48764217543d156a7573a1b7cbd61d71c5ae00b5` | `13324002c03fe04d6071b111c32f7143814a7d5c10a4a0112992176315055abb` |
| 4096 | 128 | 1280 | coverage/x128 | `5dc9629fa93e2a037ef211f52e81a96ac3e5a28c` | `024a83a8d054db3121aa10fc7ca0393198e89fac77be1854fda774a97c24e283` |
| 5120 | 128 | 2048 | midgap/i1 | `5d1363b848e9fb8a4336e8cdb389c57f170d5364` | `10c1624702abe599a3e58b30b6a94808ad3ee05eaf5c489f84c208ec2768c195` |
| 8192 | 128 | 1280 | coverage/g64xb | `5dc9629fa93e2a037ef211f52e81a96ac3e5a28c` | `5f1c7247784897924f6a9c6edea7331add702c51dc48c735f84c8c3443584859` |
| 25600 | 128 | 6144 | widerow/e3 | `72efc2640f2b61553cb3b8b28cb0002cdb8745f4` | `a6d593ba11b21158df1ed12fae27549591c66c4cb59e130a08d2627e00818a2c` |
| 1152 | 512 | 5120 | widerow/w5c | `72efc2640f2b61553cb3b8b28cb0002cdb8745f4` | `c9fc4db09339fbd2d46298cc8cd31e2b7048c3990a5f1ec486424e87080f55ca` |
| 1792 | 512 | 5120 | widerow/h2c | `72efc2640f2b61553cb3b8b28cb0002cdb8745f4` | `e3808219f861dc816cee9bb5d87acb131769d3376f7bda349503817e04019189` |
| 4096 | 512 | 1280 | m4096mid/n6 | `f6362a77562178e0c3b421748f7cf8e492ba9dc7` | `48c87839a4a607eee0f9f246e32ea982ec41d597052f4870190f3f6fab4c018c` |
| 5120 | 512 | 2048 | widerow/ax4 | `72efc2640f2b61553cb3b8b28cb0002cdb8745f4` | `d5d493a17b23141b2b3e8a12395b74907010ae883ed7529fcec9659467d4cef1` |
| 8192 | 512 | 1280 | widerow/bx6 | `72efc2640f2b61553cb3b8b28cb0002cdb8745f4` | `55a0ecb8c20e5b1af0379d7b71fbdf95112cbdf3fa5b9685d3ab0aa1ad940954` |
| 25600 | 512 | 6144 | coverage/l512 | `5dc9629fa93e2a037ef211f52e81a96ac3e5a28c` | `7c419e2c12d6b31c24c83e6039b0c1cf3cd741061d61bac8c0796e9a17f5e553` |
| 1152 | 2048 | 5120 | widerow/w1fc | `72efc2640f2b61553cb3b8b28cb0002cdb8745f4` | `fec54abad15ef6daab4d41132b4d550fded78fa7e7811f6307d339df39944c3c` |
| 1792 | 2048 | 5120 | midgap/r2g | `5d1363b848e9fb8a4336e8cdb389c57f170d5364` | `48040daa916b12dc307f93d742a342eaabcc79f20b23050e7443cb7da6e87eb6` |
| 4096 | 2048 | 1280 | m4096mid/m7 | `f6362a77562178e0c3b421748f7cf8e492ba9dc7` | `072731cff388c091d2d1a84e2c234824034ff6557398d1643a20de04bd49b6b9` |
| 5120 | 2048 | 2048 | bigload/new | `d898e85f63101959d512e584a77739e4d2d9fd09` | `7b3eef73e3ff04676cc77eb94b3d600598b3707f24437df211e280292421f6f5` |
| 8192 | 2048 | 1280 | bigload/new | `d898e85f63101959d512e584a77739e4d2d9fd09` | `a5b3a33c6d1b59855ef743fd3264440432e0e47b6ac360f12a8a8658a60688df` |
| 25600 | 2048 | 6144 | bigload/new | `d898e85f63101959d512e584a77739e4d2d9fd09` | `1d9283b818fb2abfea9e76b7ecd911e8676d43c711bc478bbf9a617aa5e17cc1` |
| 1152 | 8192 | 5120 | m1152big/c8_q | `d19943791fee66ee334f86789c6eea3bc7d06111` | `6f161b5589f91a52ab7c8c0120278f028e4fe90e33916674514bab33180ea5b4` |
| 1792 | 8192 | 5120 | bigload/base | `d898e85f63101959d512e584a77739e4d2d9fd09` | `2b7b8fce34ef665d11bf8fb8d7af2c1ad6073fad71dc9cda58ca04563b058389` |
| 4096 | 8192 | 1280 | bigload/new | `d898e85f63101959d512e584a77739e4d2d9fd09` | `c7702bc0d239511c2478a0b6d2aee0ff1274ff24f376438bcd4d0c1bf7d82c64` |
| 5120 | 8192 | 2048 | xcdbal/x256 | `df1d19b239fd0f3cf6109596581e592bcbbb6959` | `79618b5d962c39ae2ad4c98a68cc584c981ab7a83626e89e463e8330ee956b01` |
| 8192 | 8192 | 1280 | bigload/b3 | `d898e85f63101959d512e584a77739e4d2d9fd09` | `ad017870005315312588213a24cd09eee41d12c1f0c339a9a18e6120d32d8d34` |
| 25600 | 8192 | 6144 | xcdbal/dp | `df1d19b239fd0f3cf6109596581e592bcbbb6959` | `fc71d71477805d70977fa0a72dc9c7526c87498600bb329c7c3b396b9d041be6` |
| 1152 | 16384 | 5120 | widerow/p16s | `72efc2640f2b61553cb3b8b28cb0002cdb8745f4` | `ef2ecc36e81a0f07aa5334525565585cfa5e18020ddbfed2eea8228aa6bf5ff0` |
| 1792 | 16384 | 5120 | bigload/new | `d898e85f63101959d512e584a77739e4d2d9fd09` | `2d23f993a4dfe1c896be09268aecde2b4b8c15f507afbc3a4e33ae20799ef149` |
| 4096 | 16384 | 1280 | bigload/new | `d898e85f63101959d512e584a77739e4d2d9fd09` | `9606d0b997ddb603612e5d3d81c73d14d26a8db46a934ac43816bfd0298484aa` |
| 5120 | 16384 | 2048 | xcdbal/st | `df1d19b239fd0f3cf6109596581e592bcbbb6959` | `0b4e553a76a9621c85f4cce33678f10c5698723208fad839f027258b40657bdc` |
| 8192 | 16384 | 1280 | bigload/new | `d898e85f63101959d512e584a77739e4d2d9fd09` | `23967c6d996d587dc2f958fdbae27ac4687b3b88a7b1b02b3de488d5197319d7` |
| 25600 | 16384 | 6144 | xcdbal/dp | `df1d19b239fd0f3cf6109596581e592bcbbb6959` | `2025b2f48c7c2058b3d8a7a8faa03642a39a718c45f9c05b402415580e30aab4` |

The task-owned container was stopped at 2026-12-04T00:11:55.245077+00:00; Docker reports Running=false, Pid=0 and OOMKilled=false. Physical GPU 5 was idle with 297,766,912 B allocated at the recorded baseline. Final GPU telemetry and process state are retained in [final-stop.json](results/final-stop.json).

Artifacts: [table.csv](results/table.csv), [summary.json](results/summary.json), [aggregate.json](results/aggregate.json), [gates.json](results/gates.json), [manifest.json](specs/manifest.json), raw paired JSON, acceptance/invocation logs and [runner scripts](patches).
