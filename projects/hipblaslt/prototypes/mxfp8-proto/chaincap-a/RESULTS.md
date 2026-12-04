# chaincap-a: long-window chain re-timing

All dimensions below are hipBLASLt descriptors: M=25600 weight rows, N=token count, K=6144. PyTorch computes Y[N,25600] = X[N,6144] @ W[25600,6144].T.

Physical GPU 5 on cv350-tnndh2-b04-2, 1000 W cap, probe data, original study kernels and launch settings. Each variant is replayed for 3 s per pass, with the last 2/3 used; each run has forward and reverse passes, and the first three runs use forward, reverse and seeded shuffled variant orders; bindings with copy spread above 1 µs add three shuffled orders. Production is flanked by sacrificial copies of the final kernel. Original captures, assembly and code objects are read in place through the read-only /prototypes mount. Only required hazard-fixed derived sources and code objects are created in the task directory; every fix uses all hazscan rules and rescans to zero sites. Shipped production and TensileLite generated baselines remain unmodified.

Reported times are medians over runs. New step deltas are medians (ranges) of within-run paired differences. LOO rows compare to the final kernel. FlyDSL best is the fastest tested configuration per run, including the tuned call. A sign change means the median has changed sign; a range crossing zero is also flagged. Shared means one activation/scales buffer shared across rotating weight slots; full means every slot has independent activations, activation scales, weights and weight scales. All variants and FlyDSL read the same corresponding input bytes.

The relaxed gate permits idle foreign KFD contexts only when foreign VRAM is zero and accumulated GFX usage does not increase during the run, with GPU idle and baseline VRAM before and after. Runs with foreign activity or tuned FlyDSL drift greater than 2% from the preceding paired median are discarded. Root free space is checked before every shape/binding batch and work pauses below 100 GiB.

## M=25600 N=1 K=6144: decode1, full

Source study commit `ab569e2f`; original input binding full rotation. 4 rotating slots; 3 accepted orders. Identical-copy spread: median 0.015 µs, maximum 0.145 µs. Final: 25.624 µs vs FlyDSL best 26.401 µs; paired delta -0.685 (-1.019 to -0.670) µs.

| Row | Kind | Old Δ µs | New Δ µs (range) | New µs (run range) | Flags |
|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | production as shipped | — | — | 31.859 (31.856 to 32.128) |  |
| Earlier decode kernel (row-slice-packed-mfma, cu-balanced-grid, nontemporal-weights, xcd-local-rows, aligned-slices) (`sk4`) | hand-written assembly | -4.449 | -4.312 (-4.356 to -4.216) | 27.640 (27.547 to 27.772) |  |
| prefetch-across-persistent (`ring`) | hand-written assembly | +2.555 | +1.666 (+1.601 to +1.680) | 29.306 (29.227 to 29.374) |  |
| AIHPBLAS-5999-compact-scales (`csa`) | hand-written assembly | -1.809 | -1.953 (-1.956 to -1.853) | 27.374 (27.350 to 27.421) |  |
| aligned-slices (`align`) | hand-written assembly | -1.299 | -1.193 (-1.227 to -1.128) | 26.156 (26.146 to 26.293) |  |
| row-window-order (`window`) | hand-written assembly | -0.425 | -0.378 (-0.415 to -0.369) | 25.778 (25.777 to 25.878) |  |
| simd-balanced-split (`split`) | hand-written assembly | -0.051 | -0.150 (-0.246 to -0.114) | 25.628 (25.532 to 25.764) |  |
| lean-epilogue (`regepi`) | hand-written assembly | -0.027 | -0.032 (-0.073 to -0.004) | 25.624 (25.458 to 25.731) | within copy spread |
| LOO: expanded scales (`loo_csa`) | hand-written assembly | +0.970 | +0.868 (+0.796 to +0.996) | 26.493 (26.454 to 26.528) |  |
| LOO: plain weight loads (`loo_nt`) | hand-written assembly | +2.000 | +1.972 (+1.946 to +2.077) | 27.596 (27.536 to 27.677) |  |
| LOO: without xcd-local-rows (`loo_xcd`) | hand-written assembly | +0.020 | +0.138 (+0.063 to +0.197) | 25.762 (25.655 to 25.794) | within copy spread |
| LOO: without row-window-order (`loo_win`) | hand-written assembly | +1.100 | +0.881 (+0.864 to +1.132) | 26.590 (26.505 to 26.596) |  |
| FlyDSL tuned; final − this | AITER FlyDSL | — | -0.904 (-1.067 to -0.742) | 26.525 (26.473 to 26.528) | |
| FlyDSL fw0; final − this | AITER FlyDSL | — | -0.771 (-1.103 to -0.670) | 26.401 (26.395 to 26.561) | |
| FlyDSL fw7; final − this | AITER FlyDSL | — | -0.721 (-1.019 to -0.683) | 26.414 (26.346 to 26.477) | |
| FlyDSL fw1; final − this | AITER FlyDSL | — | -0.790 (-1.166 to -0.737) | 26.468 (26.415 to 26.624) | |
| FlyDSL best5; final − this | AITER FlyDSL | — | -0.757 (-1.152 to -0.691) | 26.488 (26.315 to 26.610) | |
| FlyDSL best7; final − this | AITER FlyDSL | — | -0.759 (-1.064 to -0.685) | 26.491 (26.309 to 26.523) | |
| FlyDSL best per run; final − this | AITER FlyDSL | -0.790 | -0.685 (-1.019 to -0.670) | 26.401 (26.309 to 26.477) | |

Ranking changed among chain rows with published original medians: old `regepi < split < window < align < sk4 < csa < ring < prod`; new `regepi < split < window < align < csa < sk4 < ring < prod` (fastest first; LOO rows excluded because their original absolute medians were not published).

Validation: strict probe accepted for all timed rows; all prototype rows passed 20-launch determinism; the 4×4-slice decode rows and all LOO rows share the earlier decode kernel's output hash; the 5×3 packing changes the summation order; wrong-scale negative control rejected. Sampled peak board power 1019.0 W. Each run's code-object hashes, launch fields, input pointer counts, per-variant power/clock samples and relaxed gate are in its JSON artifacts.

## M=25600 N=4 K=6144: decode4, full

Source study commit `ab569e2f`; original input binding full rotation. 4 rotating slots; 3 accepted orders. Identical-copy spread: median 0.054 µs, maximum 0.067 µs. Final: 25.868 µs vs FlyDSL best 26.501 µs; paired delta -0.613 (-0.842 to -0.607) µs.

| Row | Kind | Old Δ µs | New Δ µs (range) | New µs (run range) | Flags |
|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | production as shipped | — | — | 32.156 (32.147 to 32.212) |  |
| Earlier decode kernel (row-slice-packed-mfma, cu-balanced-grid, nontemporal-weights, xcd-local-rows, aligned-slices) (`sk4`) | hand-written assembly | -0.746 | -0.200 (-0.251 to -0.156) | 32.000 (31.896 to 32.012) |  |
| prefetch-across-persistent (`ring`) | hand-written assembly | -1.066 | -1.775 (-1.859 to -1.751) | 30.140 (30.121 to 30.260) |  |
| AIHPBLAS-5999-compact-scales (`csa`) | hand-written assembly | -2.087 | -2.183 (-2.226 to -2.166) | 27.957 (27.955 to 28.034) |  |
| aligned-slices (`align`) | hand-written assembly | -1.453 | -1.466 (-1.496 to -1.426) | 26.530 (26.489 to 26.538) |  |
| row-window-order (`window`) | hand-written assembly | -0.426 | -0.385 (-0.447 to -0.355) | 26.134 (26.083 to 26.153) |  |
| simd-balanced-split (`split`) | hand-written assembly | -0.127 | -0.262 (-0.271 to -0.235) | 25.873 (25.848 to 25.882) |  |
| lean-epilogue (`regepi`) | hand-written assembly | +0.018 | -0.005 (-0.068 to +0.005) | 25.868 (25.779 to 25.887) | sign changed, range crosses zero, within copy spread |
| LOO: expanded scales (`loo_csa`) | hand-written assembly | +1.050 | +1.070 (+1.054 to +1.147) | 26.938 (26.927 to 26.941) |  |
| LOO: plain weight loads (`loo_nt`) | hand-written assembly | +2.410 | +2.122 (+2.113 to +2.230) | 28.009 (27.981 to 28.010) |  |
| LOO: without xcd-local-rows (`loo_xcd`) | hand-written assembly | +0.560 | +0.404 (+0.395 to +0.532) | 26.291 (26.263 to 26.311) |  |
| LOO: without row-window-order (`loo_win`) | hand-written assembly | +1.360 | +1.209 (+1.164 to +1.248) | 27.052 (26.988 to 27.116) |  |
| FlyDSL tuned; final − this | AITER FlyDSL | — | -0.753 (-0.957 to -0.749) | 26.640 (26.617 to 26.736) | |
| FlyDSL fw0; final − this | AITER FlyDSL | — | -0.682 (-0.904 to -0.607) | 26.569 (26.475 to 26.683) | |
| FlyDSL fw7; final − this | AITER FlyDSL | — | -0.638 (-0.842 to -0.632) | 26.519 (26.506 to 26.622) | |
| FlyDSL fw1; final − this | AITER FlyDSL | — | -0.771 (-0.977 to -0.735) | 26.639 (26.622 to 26.757) | |
| FlyDSL best5; final − this | AITER FlyDSL | — | -0.650 (-0.917 to -0.613) | 26.518 (26.501 to 26.697) | |
| FlyDSL best7; final − this | AITER FlyDSL | — | -0.708 (-0.877 to -0.682) | 26.595 (26.550 to 26.657) | |
| FlyDSL best per run; final − this | AITER FlyDSL | -0.650 | -0.613 (-0.842 to -0.607) | 26.501 (26.475 to 26.622) | |

Ranking changed among chain rows with published original medians: old `split < regepi < window < align < csa < ring < sk4 < prod`; new `regepi < split < window < align < csa < ring < sk4 < prod` (fastest first; LOO rows excluded because their original absolute medians were not published).

Validation: strict probe accepted for all timed rows; all prototype rows passed 20-launch determinism; the 4×4-slice decode rows and all LOO rows share the earlier decode kernel's output hash; the 5×3 packing changes the summation order; wrong-scale negative control rejected. Sampled peak board power 1017.0 W. Each run's code-object hashes, launch fields, input pointer counts, per-variant power/clock samples and relaxed gate are in its JSON artifacts.

## M=25600 N=128 K=6144: l128, shared

Source study commit `dceae011`; original input binding shared activations. 8 rotating slots; 3 accepted orders. Identical-copy spread: median 0.034 µs, maximum 0.074 µs. Final: 40.250 µs vs FlyDSL best 43.191 µs; paired delta -2.941 (-2.974 to -2.754) µs.

| Row | Kind | Old Δ µs | New Δ µs (range) | New µs (run range) | Flags |
|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | production as shipped | — | — | 48.624 (48.336 to 48.693) |  |
| Base: preshuffle-to-registers + specialized-prologue (`c1-hw`) | hand-written assembly | +17.640 | +14.989 (+14.621 to +15.179) | 63.516 (63.313 to 63.613) |  |
| prefetch-lookahead (`c2-pla`) | hand-written assembly | -17.580 | -15.843 (-15.843 to -15.606) | 47.707 (47.673 to 47.771) |  |
| whole-line-output-store (`c3-wl`) | hand-written assembly | -0.240 | -0.975 (-1.147 to -0.956) | 46.718 (46.624 to 46.732) |  |
| whole-row-activation-copies (`c4-arc`) | hand-written assembly | -5.050 | -5.266 (-5.294 to -5.263) | 41.452 (41.329 to 41.469) |  |
| lds-read-prefetch (`c5-lrp`) | hand-written assembly | -0.880 | -0.945 (-0.985 to -0.879) | 40.484 (40.451 to 40.506) |  |
| scale-preload (`c6-sp`) | hand-written assembly | -0.460 | -0.217 (-0.236 to -0.201) | 40.250 (40.249 to 40.289) |  |
| FlyDSL tuned; final − this | AITER FlyDSL | — | -3.248 (-3.261 to -3.207) | 43.497 (43.497 to 43.511) | |
| FlyDSL nb8; final − this | AITER FlyDSL | — | -2.941 (-2.988 to -2.871) | 43.191 (43.120 to 43.278) | |
| FlyDSL xcd; final − this | AITER FlyDSL | — | -3.302 (-3.363 to -3.139) | 43.552 (43.388 to 43.653) | |
| FlyDSL nb4; final − this | AITER FlyDSL | — | -2.957 (-2.974 to -2.754) | 43.207 (43.002 to 43.263) | |
| FlyDSL best per run; final − this | AITER FlyDSL | -3.000 | -2.941 (-2.974 to -2.754) | 43.191 (43.002 to 43.263) | |

Validation: strict probe accepted for all timed rows; all prototype rows passed 20-launch determinism; every chain row bitwise equal to production; wrong-scale negative control rejected. Sampled peak board power 1033.0 W. Each run's code-object hashes, launch fields, input pointer counts, per-variant power/clock samples and relaxed gate are in its JSON artifacts.

## M=25600 N=128 K=6144: l128, full

Source study commit `dceae011`; original input binding shared activations. 8 rotating slots; 3 accepted orders. Identical-copy spread: median 0.114 µs, maximum 0.117 µs. Final: 40.424 µs vs FlyDSL best 43.275 µs; paired delta -2.884 (-3.040 to -2.720) µs.

| Row | Kind | Old Δ µs | New Δ µs (range) | New µs (run range) | Flags |
|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | production as shipped | — | — | 48.337 (48.180 to 48.440) |  |
| Base: preshuffle-to-registers + specialized-prologue (`c1-hw`) | hand-written assembly | +17.640 | +15.280 (+15.008 to +15.519) | 63.616 (63.448 to 63.699) |  |
| prefetch-lookahead (`c2-pla`) | hand-written assembly | -17.580 | -15.783 (-15.842 to -15.399) | 47.857 (47.833 to 48.049) |  |
| whole-line-output-store (`c3-wl`) | hand-written assembly | -0.240 | -1.246 (-1.321 to -1.182) | 46.675 (46.587 to 46.728) |  |
| whole-row-activation-copies (`c4-arc`) | hand-written assembly | -5.050 | -5.039 (-5.084 to -5.036) | 41.639 (41.503 to 41.688) |  |
| lds-read-prefetch (`c5-lrp`) | hand-written assembly | -0.880 | -0.970 (-1.006 to -0.877) | 40.669 (40.626 to 40.682) |  |
| scale-preload (`c6-sp`) | hand-written assembly | -0.460 | -0.236 (-0.245 to -0.162) | 40.424 (40.390 to 40.520) |  |
| FlyDSL tuned; final − this | AITER FlyDSL | — | -3.239 (-3.309 to -3.092) | 43.629 (43.612 to 43.732) | |
| FlyDSL nb8; final − this | AITER FlyDSL | — | -3.040 (-3.080 to -2.874) | 43.464 (43.394 to 43.471) | |
| FlyDSL xcd; final − this | AITER FlyDSL | — | -3.380 (-3.420 to -3.076) | 43.804 (43.596 to 43.811) | |
| FlyDSL nb4; final − this | AITER FlyDSL | — | -2.884 (-3.074 to -2.720) | 43.275 (43.240 to 43.498) | |
| FlyDSL best per run; final − this | AITER FlyDSL | -3.000 | -2.884 (-3.040 to -2.720) | 43.275 (43.240 to 43.464) | |

Validation: strict probe accepted for all timed rows; all prototype rows passed 20-launch determinism; every chain row bitwise equal to production; wrong-scale negative control rejected. Sampled peak board power 1037.0 W. Each run's code-object hashes, launch fields, input pointer counts, per-variant power/clock samples and relaxed gate are in its JSON artifacts.

## M=25600 N=512 K=6144: l512, shared

Source study commit `dc59581e`; original input binding shared activations. 8 rotating slots; 3 accepted orders. Identical-copy spread: median 0.134 µs, maximum 0.140 µs. Final: 86.678 µs vs FlyDSL best 95.755 µs; paired delta -8.965 (-9.384 to -8.801) µs.

| Row | Kind | Old Δ µs | New Δ µs (range) | New µs (run range) | Flags |
|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | production as shipped | — | — | 103.241 (102.594 to 103.463) |  |
| tuned (`tuned`) | TensileLite generated as shipped | -1.550 | -0.534 (-0.886 to -0.451) | 102.707 (101.708 to 103.011) |  |
| Hand-written base (`c1`) | hand-written assembly | — | -7.453 (-7.579 to -7.021) | 95.254 (94.688 to 95.432) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| whole-line-output-store (`c2`) | hand-written assembly | — | -4.344 (-4.473 to -4.307) | 90.781 (90.344 to 91.125) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| instruction-cache-fit (`c3`) | hand-written assembly | — | -1.351 (-2.115 to -1.261) | 89.083 (89.010 to 89.430) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| output-store-hint (`c4`) | hand-written assembly | — | -1.538 (-1.629 to -0.935) | 87.801 (87.545 to 88.075) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| tail-overlap (`c5`) | hand-written assembly | — | -0.191 (-0.231 to -0.009) | 87.792 (87.353 to 87.844) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| nontemporal-weights (`c6`) | hand-written assembly | — | -0.890 (-1.113 to -0.823) | 86.678 (86.530 to 86.954) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| FlyDSL tuned; final − this | AITER FlyDSL | — | -9.314 (-9.647 to -9.230) | 96.184 (95.844 to 96.326) | |
| FlyDSL f3x8; final − this | AITER FlyDSL | — | -9.371 (-9.384 to -9.057) | 96.012 (95.901 to 96.063) | |
| FlyDSL f1x8; final − this | AITER FlyDSL | — | -9.360 (-9.654 to -8.934) | 95.890 (95.888 to 96.333) | |
| FlyDSL f4x4; final − this | AITER FlyDSL | — | -8.965 (-9.490 to -8.801) | 95.755 (95.495 to 96.169) | |
| FlyDSL best per run; final − this | AITER FlyDSL | — | -8.965 (-9.384 to -8.801) | 95.755 (95.495 to 96.063) | |

Validation: strict probe accepted for all timed rows; all prototype rows passed 20-launch determinism; every chain row bitwise equal to production; wrong-scale negative control rejected. Sampled peak board power 1034.0 W. Each run's code-object hashes, launch fields, input pointer counts, per-variant power/clock samples and relaxed gate are in its JSON artifacts.

## M=25600 N=512 K=6144: l512, full

Source study commit `dc59581e`; original input binding shared activations. 8 rotating slots; 3 accepted orders. Identical-copy spread: median 0.089 µs, maximum 0.135 µs. Final: 87.090 µs vs FlyDSL best 96.055 µs; paired delta -9.097 (-9.277 to -8.604) µs.

| Row | Kind | Old Δ µs | New Δ µs (range) | New µs (run range) | Flags |
|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | production as shipped | — | — | 103.578 (103.146 to 103.666) |  |
| tuned (`tuned`) | TensileLite generated as shipped | -1.550 | -0.648 (-0.651 to -0.516) | 102.927 (102.630 to 103.018) |  |
| Hand-written base (`c1`) | hand-written assembly | — | -7.332 (-7.673 to -7.049) | 95.582 (95.344 to 95.595) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| whole-line-output-store (`c2`) | hand-written assembly | — | -4.216 (-4.357 to -3.612) | 91.379 (91.225 to 91.733) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| instruction-cache-fit (`c3`) | hand-written assembly | — | -2.085 (-2.286 to -2.025) | 89.200 (89.093 to 89.647) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| output-store-hint (`c4`) | hand-written assembly | — | -0.661 (-0.876 to -0.545) | 88.655 (88.432 to 88.772) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| tail-overlap (`c5`) | hand-written assembly | — | -0.305 (-0.327 to +0.209) | 88.350 (88.105 to 88.981) | old hazardous Δ suppressed, all-rule fixed, zero sites, range crosses zero |
| nontemporal-weights (`c6`) | hand-written assembly | — | -1.270 (-1.530 to -1.259) | 87.090 (86.835 to 87.451) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| FlyDSL tuned; final − this | AITER FlyDSL | — | -9.330 (-9.348 to -8.796) | 96.247 (96.183 to 96.421) | |
| FlyDSL f3x8; final − this | AITER FlyDSL | — | -9.273 (-9.489 to -8.604) | 96.108 (96.055 to 96.580) | |
| FlyDSL f1x8; final − this | AITER FlyDSL | — | -9.166 (-9.277 to -8.692) | 96.144 (96.001 to 96.367) | |
| FlyDSL f4x4; final − this | AITER FlyDSL | — | -9.097 (-9.370 to -8.663) | 96.114 (95.932 to 96.460) | |
| FlyDSL best per run; final − this | AITER FlyDSL | — | -9.097 (-9.277 to -8.604) | 96.055 (95.932 to 96.367) | |

Validation: strict probe accepted for all timed rows; all prototype rows passed 20-launch determinism; every chain row bitwise equal to production; wrong-scale negative control rejected. Sampled peak board power 1024.0 W. Each run's code-object hashes, launch fields, input pointer counts, per-variant power/clock samples and relaxed gate are in its JSON artifacts.

## M=25600 N=128 K=6144: l128continued, full

Source study commit `72efc264`; original input binding full rotation. 4 rotating slots; 3 accepted orders. Identical-copy spread: median 0.034 µs, maximum 0.051 µs. Final: 40.020 µs vs FlyDSL best 43.558 µs; paired delta -3.515 (-3.537 to -3.494) µs.

| Row | Kind | Old Δ µs | New Δ µs (range) | New µs (run range) | Flags |
|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | production as shipped | — | — | 48.506 (48.324 to 48.590) |  |
| 48-shape kernel (`c0`) | hand-written assembly | — | — | 40.594 (40.545 to 40.609) |  |
| AIHPBLAS-5999-compact-scales (`e2`) | hand-written assembly | -0.304 | -0.304 (-0.377 to -0.297) | 40.248 (40.217 to 40.305) |  |
| wide-row-activation-copies + weight-refill-spread (`e3`) | hand-written assembly | -0.328 | -0.228 (-0.240 to -0.157) | 40.020 (39.976 to 40.148) |  |
| FlyDSL tuned; final − this | AITER FlyDSL | — | -3.731 (-3.760 to -3.582) | 43.731 (43.708 to 43.781) | |
| FlyDSL fa; final − this | AITER FlyDSL | — | -3.515 (-3.537 to -3.494) | 43.558 (43.471 to 43.663) | |
| FlyDSL fb; final − this | AITER FlyDSL | — | -3.772 (-3.959 to -3.708) | 43.856 (43.748 to 43.980) | |
| FlyDSL best per run; final − this | AITER FlyDSL | -3.514 | -3.515 (-3.537 to -3.494) | 43.558 (43.471 to 43.663) | |

Validation: strict probe accepted for all timed rows; all prototype rows passed 20-launch determinism; every chain row bitwise equal to production; wrong-scale negative control rejected. Sampled peak board power 1043.0 W. Each run's code-object hashes, launch fields, input pointer counts, per-variant power/clock samples and relaxed gate are in its JSON artifacts.

## M=25600 N=8192 K=6144: large8192, full

Source study commit `df1d19b2`; original input binding full rotation. 4 rotating slots; 6 accepted orders. Identical-copy spread: median 0.737 µs, maximum 3.135 µs. Final: 1096.955 µs vs FlyDSL best 1230.568 µs; paired delta -133.957 (-149.363 to -129.531) µs.

| Row | Kind | Old Δ µs | New Δ µs (range) | New µs (run range) | Flags |
|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | production as shipped | — | — | 1280.640 (1278.019 to 1281.383) |  |
| Starting large-N kernel (`new`) | hand-written assembly | -135.100 | -145.495 (-146.934 to -139.463) | 1134.676 (1134.396 to 1141.863) |  |
| prefetch-across-persistent (uneven split) (`xmu`) | hand-written assembly | -23.110 | -24.930 (-31.615 to -21.618) | 1110.269 (1108.805 to 1112.778) |  |
| dynamic-tile-queues (`dp`) | hand-written assembly | -15.310 | -14.185 (-14.995 to -10.538) | 1096.955 (1094.936 to 1100.149) |  |
| FlyDSL tuned; final − this | AITER FlyDSL | — | -138.883 (-149.363 to -135.106) | 1236.730 (1230.042 to 1245.640) | |
| FlyDSL fs0; final − this | AITER FlyDSL | — | -134.164 (-149.778 to -129.531) | 1230.774 (1227.621 to 1246.054) | |
| FlyDSL fs4; final − this | AITER FlyDSL | — | -137.496 (-153.172 to -134.148) | 1236.387 (1229.735 to 1249.449) | |
| FlyDSL best per run; final − this | AITER FlyDSL | -134.020 | -133.957 (-149.363 to -129.531) | 1230.568 (1227.621 to 1245.640) | |

Validation: strict probe accepted for all timed rows; all prototype rows passed 20-launch determinism; every chain row bitwise equal to production; wrong-scale negative control rejected. Sampled peak board power 1023.0 W. Each run's code-object hashes, launch fields, input pointer counts, per-variant power/clock samples and relaxed gate are in its JSON artifacts.

## M=25600 N=16384 K=6144: large16384, full

Source study commit `df1d19b2`; original input binding full rotation. 4 rotating slots; 6 accepted orders. Identical-copy spread: median 1.768 µs, maximum 4.420 µs. Final: 2165.758 µs vs FlyDSL best 2443.749 µs; paired delta -278.863 (-290.673 to -271.134) µs.

| Row | Kind | Old Δ µs | New Δ µs (range) | New µs (run range) | Flags |
|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | production as shipped | — | — | 2526.348 (2523.613 to 2530.271) |  |
| Starting large-N kernel (`new`) | hand-written assembly | -333.450 | -352.935 (-356.673 to -345.278) | 2175.310 (2169.809 to 2178.621) |  |
| dynamic-tile-queues (`dp`) | hand-written assembly | -14.230 | -11.419 (-14.724 to -6.215) | 2165.758 (2156.329 to 2167.914) |  |
| FlyDSL tuned; final − this | AITER FlyDSL | — | -286.831 (-295.333 to -278.613) | 2448.520 (2446.526 to 2461.403) | |
| FlyDSL fs0; final − this | AITER FlyDSL | — | -285.955 (-298.016 to -271.134) | 2450.842 (2437.540 to 2460.419) | |
| FlyDSL best4; final − this | AITER FlyDSL | — | -281.309 (-292.510 to -274.515) | 2445.443 (2440.586 to 2455.707) | |
| FlyDSL best per run; final − this | AITER FlyDSL | -275.560 | -278.863 (-290.673 to -271.134) | 2443.749 (2437.540 to 2448.435) | |

Validation: strict probe accepted for all timed rows; all prototype rows passed 20-launch determinism; every chain row bitwise equal to production; wrong-scale negative control rejected. Sampled peak board power 1035.0 W. Each run's code-object hashes, launch fields, input pointer counts, per-variant power/clock samples and relaxed gate are in its JSON artifacts.

## M=25600 N=32 K=6144: n32, shared

Source study commit `985dfd12`; original input binding shared activations. 8 rotating slots; 3 accepted orders. Identical-copy spread: median 0.023 µs, maximum 0.029 µs. Final: 27.601 µs vs FlyDSL best 28.272 µs; paired delta -0.688 (-0.706 to -0.645) µs.

| Row | Kind | Old Δ µs | New Δ µs (range) | New µs (run range) | Flags |
|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | production as shipped | — | — | 39.395 (39.377 to 39.404) |  |
| tuned-kernels (`tuned`) | TensileLite generated as shipped | -7.400 | -6.456 (-6.661 to -6.437) | 32.939 (32.743 to 32.940) |  |
| lds-ring (`ring3`) | hand-patched assembly | — | -0.407 (-0.503 to -0.385) | 32.436 (32.357 to 32.534) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| AIHPBLAS-5998-preshuffle (`pre`) | hand-patched assembly | — | -0.295 (-0.319 to -0.244) | 32.192 (32.062 to 32.214) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| preshuffle-to-registers (`dtv3`) | hand-patched assembly | — | -1.023 (-1.127 to -0.975) | 31.087 (31.065 to 31.191) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| lean-epilogue (`lean`) | hand-patched assembly | — | -0.361 (-0.379 to -0.327) | 30.739 (30.726 to 30.812) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| AIHPBLAS-5999-compact-scales (`cs`) | hand-patched assembly | — | -0.483 (-0.493 to -0.482) | 30.257 (30.243 to 30.319) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| decoupled-weight-waits (`dec`) | hand-patched assembly | — | -0.354 (-0.402 to -0.311) | 29.888 (29.855 to 30.008) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| prologue-trim (`early`) | hand-patched assembly | — | -0.211 (-0.337 to -0.110) | 29.677 (29.671 to 29.744) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| scale-preload (`spre`) | hand-patched assembly | — | +0.090 (+0.010 to +0.147) | 29.767 (29.754 to 29.818) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| prefetch-lookahead (`look`) | hand-patched assembly | — | -0.902 (-0.951 to -0.893) | 28.866 (28.803 to 28.925) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| copy-issue-order (`order`) | hand-patched assembly | — | -0.003 (-0.004 to +0.148) | 28.922 (28.862 to 28.951) | old hazardous Δ suppressed, all-rule fixed, zero sites, range crosses zero, within copy spread |
| whole-line-output-store (`wide`) | hand-patched assembly | — | -0.605 (-0.606 to -0.530) | 28.332 (28.317 to 28.344) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| specialized-prologue + direct-epilogue-entry (`spro`) | hand-patched assembly | — | -0.515 (-0.532 to -0.484) | 27.801 (27.800 to 27.860) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| load-spread (`spread`) | hand-patched assembly | — | -0.217 (-0.241 to -0.200) | 27.601 (27.583 to 27.619) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| FlyDSL tuned; final − this | AITER FlyDSL | — | -0.688 (-0.730 to -0.645) | 28.272 (28.264 to 28.331) | |
| FlyDSL fbest; final − this | AITER FlyDSL | — | -0.706 (-0.765 to -0.648) | 28.308 (28.267 to 28.348) | |
| FlyDSL best per run; final − this | AITER FlyDSL | — | -0.688 (-0.706 to -0.645) | 28.272 (28.264 to 28.308) | |

Validation: strict probe accepted for all timed rows; all prototype rows passed 20-launch determinism; every chain row bitwise equal to production; wrong-scale negative control rejected. Sampled peak board power 1029.0 W. Each run's code-object hashes, launch fields, input pointer counts, per-variant power/clock samples and relaxed gate are in its JSON artifacts.

## M=25600 N=32 K=6144: n32, full

Source study commit `985dfd12`; original input binding shared activations. 8 rotating slots; 3 accepted orders. Identical-copy spread: median 0.008 µs, maximum 0.009 µs. Final: 27.690 µs vs FlyDSL best 28.452 µs; paired delta -0.797 (-0.857 to -0.744) µs.

| Row | Kind | Old Δ µs | New Δ µs (range) | New µs (run range) | Flags |
|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | production as shipped | — | — | 39.346 (39.345 to 39.351) |  |
| tuned-kernels (`tuned`) | TensileLite generated as shipped | -7.400 | -6.420 (-6.496 to -6.418) | 32.926 (32.855 to 32.926) |  |
| lds-ring (`ring3`) | hand-patched assembly | — | -0.380 (-0.498 to -0.376) | 32.479 (32.428 to 32.545) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| AIHPBLAS-5998-preshuffle (`pre`) | hand-patched assembly | — | -0.264 (-0.368 to -0.228) | 32.200 (32.177 to 32.215) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| preshuffle-to-registers (`dtv3`) | hand-patched assembly | — | -1.091 (-1.187 to -1.079) | 31.098 (31.013 to 31.124) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| lean-epilogue (`lean`) | hand-patched assembly | — | -0.357 (-0.441 to -0.303) | 30.710 (30.657 to 30.767) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| AIHPBLAS-5999-compact-scales (`cs`) | hand-patched assembly | — | -0.355 (-0.386 to -0.343) | 30.324 (30.313 to 30.413) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| decoupled-weight-waits (`dec`) | hand-patched assembly | — | -0.344 (-0.381 to -0.294) | 29.970 (29.943 to 30.119) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| prologue-trim (`early`) | hand-patched assembly | — | -0.169 (-0.265 to -0.083) | 29.854 (29.801 to 29.860) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| scale-preload (`spre`) | hand-patched assembly | — | +0.079 (+0.046 to +0.120) | 29.906 (29.880 to 29.974) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| prefetch-lookahead (`look`) | hand-patched assembly | — | -0.909 (-0.964 to -0.862) | 28.971 (28.942 to 29.112) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| copy-issue-order (`order`) | hand-patched assembly | — | +0.011 (-0.004 to +0.168) | 29.110 (28.967 to 29.122) | old hazardous Δ suppressed, all-rule fixed, zero sites, range crosses zero |
| whole-line-output-store (`wide`) | hand-patched assembly | — | -0.648 (-0.688 to -0.627) | 28.422 (28.341 to 28.474) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| specialized-prologue + direct-epilogue-entry (`spro`) | hand-patched assembly | — | -0.565 (-0.569 to -0.520) | 27.857 (27.821 to 27.905) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| load-spread (`spread`) | hand-patched assembly | — | -0.195 (-0.226 to -0.167) | 27.690 (27.594 to 27.709) | old hazardous Δ suppressed, all-rule fixed, zero sites |
| FlyDSL tuned; final − this | AITER FlyDSL | — | -0.819 (-0.883 to -0.765) | 28.477 (28.455 to 28.528) | |
| FlyDSL fbest; final − this | AITER FlyDSL | — | -0.797 (-0.857 to -0.744) | 28.452 (28.434 to 28.507) | |
| FlyDSL best per run; final − this | AITER FlyDSL | — | -0.797 (-0.857 to -0.744) | 28.452 (28.434 to 28.507) | |

Validation: strict probe accepted for all timed rows; all prototype rows passed 20-launch determinism; every chain row bitwise equal to production; wrong-scale negative control rejected. Sampled peak board power 1029.0 W. Each run's code-object hashes, launch fields, input pointer counts, per-variant power/clock samples and relaxed gate are in its JSON artifacts.

## Rows requiring hazard fixes

| Source | Original sites | Fixed SHA256 |
|---|---:|---|
| `l512/kernels/c1.s` | 384 | `22c4e78199e3c457ef801162ecb4e09ce475302329eb9b276c7dfd293d4ef2db` |
| `l512/kernels/c2.s` | 384 | `f554b6d01edbf222688bec185753a8bc448b0835fc22e7923930d62d64144952` |
| `l512/kernels/c3.s` | 64 | `546382a085a1028ff8e3c9383c08cb341b9c84d8df91faa79acb01d23b68db9b` |
| `l512/kernels/c4.s` | 64 | `c3064a079716e24b61f14747557e572bd8f604f8fff855dddacb4d39f0f48fd7` |
| `l512/kernels/c5.s` | 64 | `f38272c6c9a6144c6088cf4aadd5c37a9fe0fd4ddc627b8e6134581d59c0f3f3` |
| `l512/kernels/c6.s` | 64 | `2b833a55764ba34aa8d938f95043c5aa0491429ebb991e9f1b775ded0d14348a` |
| `s25600b/k/r3.s` | 159 | `53ef75097fa03455349232976a7adf59b65e7d6c6a7490e161e2775ec8c459f8` |
| `s25600b/k/r3p.s` | 159 | `8e44f09fc2d06368304067195be1c44417bd5cee46a432e1e126e82cee637b2b` |
| `s25600b/k/d3.s` | 255 | `13e142a285f6146dfaeb60aa813fd1c2bb81cd7019aa4ab417492a3f911cc85c` |
| `s25600b/k/d3-l.s` | 255 | `4f11c00e068f254068b9d157f33be637326e56297dd5fa31d4139189649c40f8` |
| `s25600b/k/d3c-l.s` | 279 | `5bd8ed26dcb33690610e9d02e7f2df6ba9eb061f7d5f2ad6c179facc5ba609d1` |
| `s25600b/k/d3cds-l.s` | 255 | `74f49aada47db3ce4ecfd35b83f889cf218e3feb3c40b2b3b079157e628c24f1` |
| `s25600b/k8/r8a-l.s` | 255 | `baf17f033a9030ada314dbe47d09c85608bbd466f7d2b0573bc10065e08bd19c` |
| `s25600b/k8/r8b-l.s` | 255 | `8191714e6c27855401708b9fa9f274c22637f22d7c9e28509f482d313bc31693` |
| `s25600b/k8/r8c-l.s` | 255 | `b1e536adb59409c400cc18ee5c4887727a489fcef42033e27364f48b68af408e` |
| `s25600b/k8/r8d-l.s` | 255 | `84d75658ecb49fd698f511bafbee24d206b8c41114e37ae35f0a890c95df86b6` |
| `s25600b/k8/r8e-l.s` | 255 | `dc4abb75a06735e70faf32e7770b04b8ab6c5e6b8089238bad1b990be5f2c5f5` |
| `s25600b/k8/r8f-l.s` | 255 | `641422fb1bb737d10f11a20d9120696cfd7eeada4df08839dc00381095bd4a9b` |
| `s25600b/k8/r8y-l.s` | 255 | `728ae1d43ded942a0cb870f1f1d272b11b1100829da3cf2ab4ba5b0f98ded2e7` |

Acceptance of each fixed row requires strict probe, 20-launch determinism, bitwise equality against the exact unfixed row across all rotation slots, and wrong-scale negative rejection before timing. Historical timing deltas involving hazardous custom sources are suppressed. Sign and ranking comparisons to those invalidated numbers are omitted because the source now also includes required hazard padding. Zero-site rows retain their prior accepted results. Baselines are labelled as shipped. Zero sites means zero findings under the required scanner rules; several N=32 sources retain scanner warnings for computed `s_setpc` targets that its control-flow model does not follow. These warnings are preserved in hazard-audit.json. The 19 exact runtime code objects used for fixed-row timing also scan to zero sites; fixed-binary-scans.json records their SHA256 hashes and verification.json cross-checks every timed binary.

## Coverage and remaining work

All eight experiments and all eleven required bindings have the required three or six accepted orders. No assigned shape was skipped: all M=25600 K=6144 shapes are capped.
